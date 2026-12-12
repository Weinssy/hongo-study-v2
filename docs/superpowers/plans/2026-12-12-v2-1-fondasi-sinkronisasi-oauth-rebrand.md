# Hongo Study SRS v2.1 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Menyelesaikan fondasi produksi v2.1 untuk **Hongo Study SRS** — migrasi skema `0003` yang siap kanji/level/audio tanpa mengubah ID kartu lama, penutupan 4 celah sinkronisasi Supabase, Google OAuth sebagai login utama dengan fallback email/kata sandi, serta rebrand dan tautan pendamping dua arah dengan portal **Hongo Study**.

**Architecture:** Logika pemetaan, normalisasi, dan fallback sinkronisasi dipisahkan ke modul murni (`lib/sync-helpers.ts`, `lib/auth-helpers.ts`, `lib/site.ts`) agar dapat diuji penuh dengan runner `node` bawaan tanpa browser/jaringan. Lapisan penyimpanan (`lib/catalog-store.ts`, `lib/progress-store.ts`, `lib/auth.tsx`) tetap mempertahankan mode tamu (`localStorage` + dataset lokal) apabila variabel lingkungan Supabase kosong atau tabel baru belum dimigrasi.

**Tech Stack:** Next.js 15 (App Router), React 19, TypeScript 5.7, `@supabase/supabase-js` 2.49, Node.js >= 22 native test runner (`node --test` / assert scripts).

**Spec:** `docs/ROADMAP.md`

## Global Constraints

- Anggaran wajib **Rp0**: hanya memakai Vercel Hobby + Supabase Free, tanpa dependensi npm baru.
- Mode tamu wajib tetap berjalan penuh saat `.env.local` tidak tersedia (`npm run build` harus lolos tanpa env Supabase).
- ID kartu (`cards.id` UUID) di Supabase tidak boleh berubah saat menjalankan `0003` maupun `seed.sql` berulang kali.
- `audio_key` wajib nullable; backfill `theme` dan `level` eksplisit untuk kartu lama.
- Nama tampilan resmi adalah **Hongo Study SRS** (pendamping **Hongo Study** di `https://hongo-study.vercel.app`), bukan "pengganti versi 1".
- Semua tes di `npm test`, pemeriksaan tipe `npx tsc --noEmit`, dan `npm run build` wajib lolos tanpa error.

## Review Focus

1. **ID kartu & idempotensi seed**: menjalankan `seed.sql` kedua kali pada database yang sudah berisi 192 kartu tidak boleh menggandakan baris kosakata (`script IS NULL`) ataupun mengubah UUID `cards.id` yang dirujuk `user_card_progress`.
2. **Beda zona waktu (WIB vs UTC) pada `review_events`**: menulis `reviewed_on` dengan tanggal lokal (`todayLocal()`) mencegah streak meleset satu hari antara pukul 00:00–07:00 WIB.
3. **Kontaminasi data lokal antar-akun**: pengguna login tidak boleh mewarisi aktivitas/riwayat kuis tamu di `localStorage`, dan harus membaca sumber kebenaran dari Supabase (`review_events`, `quiz_results`, `profiles.daily_goal`) dengan fallback aman bila tabel/kolom belum dimigrasi.
4. **Open-redirect & pembatalan Google OAuth**: parameter `?next=` dari URL wajib disanitasi (hanya path relatif satu slash seperti `/belajar`), dan pembatalan login Google (`?error=access_denied`) harus tampil sebagai pesan Bahasa Indonesia yang jelas tanpa membuat progres palsu.
5. **Fallback katalog pra-0003**: bila Supabase sudah aktif dengan skema lama (belum ada kolom `theme` atau tabel `cards` kosong), `/kartu` harus tetap menampilkan semua kartu beserta filter tema dari dataset lokal tanpa crash.

---

### Task 1: Migrasi DB `0003`, Tipe Kartu Siap-Kanji/Level, dan Seed Idempoten

**Files:**
- Create: `supabase/migrations/0003_v2_1_sync_and_schema.sql`
- Modify: `lib/cards.ts`
- Modify: `scripts/generate-seed.ts`
- Regenerate: `supabase/seed.sql`
- Create: `tests/seed.test.ts`
- Modify: `package.json` (tambahkan `tests/seed.test.ts` ke skrip `test`)

**Interfaces:**
- Produces:
  - `lib/cards.ts`: `CardType = "kana" | "vocab" | "kanji"`, `CardLevel = "N5" | "N4"`, `Card` dengan `level: CardLevel` dan `audioKey?: string | null`.
  - `supabase/migrations/0003_v2_1_sync_and_schema.sql`: migrasi idempoten menambah `cards.theme`, `cards.level`, `cards.audio_key`, memperluas check `cards.type` untuk `'kanji'`, menambah `profiles.daily_goal`, dan memperbarui `handle_new_user()` agar mendukung metadata Google OAuth (`full_name`/`name`).
  - `supabase/seed.sql`: berisi 192 `INSERT ... WHERE NOT EXISTS` dan 192 `UPDATE public.cards` untuk backfill metadata tanpa menyentuh `id`.

- [ ] **Step 1: Tulis failing test `tests/seed.test.ts`**
  Memverifikasi keberadaan dan isi kunci `0003_v2_1_sync_and_schema.sql` (`theme`, `level`, `audio_key`, `'kanji'`, `daily_goal`, `full_name`) serta `supabase/seed.sql` (192 insert + 192 update backfill `theme` & `level`, tidak pernah mengubah `id`, dan setiap `Card` di `getAllCards()` memiliki `level === "N5"`).
- [ ] **Step 2: Jalankan `node tests/seed.test.ts` dan pastikan gagal (RED)**
- [ ] **Step 3: Implementasi `0003_v2_1_sync_and_schema.sql`, perbarui `lib/cards.ts` dan `scripts/generate-seed.ts`, lalu jalankan `node scripts/generate-seed.ts`**
- [ ] **Step 4: Jalankan `node tests/seed.test.ts` dan `npm test` — pastikan PASS (GREEN)**

---

### Task 2: Tutup 4 Celah Sinkronisasi Supabase (Tema DB, Target Harian, Riwayat Kuis, Streak Murni Server)

**Files:**
- Create: `lib/sync-helpers.ts`
- Create: `lib/catalog-store.ts`
- Modify: `lib/progress-store.ts`
- Modify: `app/kartu/page.tsx`
- Modify: `app/dashboard/DashboardClient.tsx`
- Modify: `app/belajar/BelajarClient.tsx`
- Modify: `app/kuis/KuisClient.tsx`
- Create: `tests/sync.test.ts`
- Modify: `package.json` (tambahkan `tests/sync.test.ts` ke skrip `test`)

**Interfaces:**
- Consumes: `Card`, `CardType`, `CardLevel`, `getAllCards()` dari `lib/cards.ts`.
- Produces:
  - `lib/sync-helpers.ts`:
    - `clampDailyTarget(value: unknown): number`
    - `aggregateReviewEvents(rows: Array<{ reviewed_on?: string | null }>): ActivityEntry[]`
    - `mapQuizResultRows(rows: Array<{ created_at: string; mode: string; total: number; correct: number }>): QuizHistoryEntry[]`
    - `mapDbCardRows(rows: DbCardRow[]): Card[]`
    - `mergeCatalogWithFallback(dbCards: Card[] | null, localCards: Card[]): { cards: Card[]; source: "supabase" | "local" }`
  - `lib/catalog-store.ts`: `loadCatalogCards(): Promise<{ cards: Card[]; source: "supabase" | "local" }>`
  - `lib/progress-store.ts`:
    - `loadActivity(user)` (murni `review_events` untuk login; fallback lokal hanya bila error)
    - `saveReview(user, card, result, quality)` (kirim `reviewed_on: todayLocal()` ke `review_events`; tidak mencemari aktivitas lokal saat login berhasil)
    - `loadQuizHistory(user, limit?)` & `saveQuizResult(user, entry)`
    - `loadUserSettings(user)` & `saveUserSettings(user, settings)`

- [ ] **Step 1: Tulis failing test `tests/sync.test.ts`**
  Menguji seluruh fungsi murni `lib/sync-helpers.ts` termasuk 5 kasus Review Focus (clamp batas 1..100 & NaN, agregasi lintas perangkat di tanggal sama, filter baris invalid, pemetaan `quiz_results`, fallback saat DB kosong atau belum punya kolom `theme` untuk vocab, dan pemakaian data Supabase saat `theme` lengkap).
- [ ] **Step 2: Jalankan `node tests/sync.test.ts` — pastikan FAIL (RED)**
- [ ] **Step 3: Implementasi `lib/sync-helpers.ts`, `lib/catalog-store.ts`, perbarui `lib/progress-store.ts`, dan sambungkan ke `app/kartu/page.tsx`, `app/dashboard/DashboardClient.tsx`, `app/belajar/BelajarClient.tsx`, `app/kuis/KuisClient.tsx`**
- [ ] **Step 4: Jalankan `node tests/sync.test.ts` dan `npm test` — pastikan PASS (GREEN)**

---

### Task 3: Google OAuth sebagai Utama + Fallback Email/Kata Sandi

**Files:**
- Create: `lib/auth-helpers.ts`
- Modify: `lib/auth.tsx`
- Modify: `app/masuk/MasukForm.tsx`
- Modify: `app/globals.css` (gaya tombol Google & pembatas `.auth-divider` selaras Editorial Studio Kyoto)
- Create: `tests/auth.test.ts`
- Modify: `package.json` (tambahkan `tests/auth.test.ts` ke skrip `test`)

**Interfaces:**
- Produces:
  - `lib/auth-helpers.ts`:
    - `sanitizeNextPath(nextPath: string | null | undefined, fallback?: string): string`
    - `buildOAuthRedirectUrl(origin: string, nextPath?: string | null): string`
    - `parseOAuthCallbackError(search: string | URLSearchParams): string | null`
  - `lib/auth.tsx`: menambah `signInWithGoogle(nextPath?: string): Promise<{ error: string | null }>` pada `AuthContextValue`.

- [ ] **Step 1: Tulis failing test `tests/auth.test.ts`**
  Menguji `sanitizeNextPath` (path valid `/dashboard`, null/kosong → `/belajar`, open-redirect `//evil.com` & `https://evil.com` → `/belajar`), `buildOAuthRedirectUrl`, dan `parseOAuthCallbackError` (`access_denied`, error generik, dan string kosong).
- [ ] **Step 2: Jalankan `node tests/auth.test.ts` — pastikan FAIL (RED)**
- [ ] **Step 3: Implementasi `lib/auth-helpers.ts`, perbarui `lib/auth.tsx`, `app/masuk/MasukForm.tsx`, dan `app/globals.css`**
- [ ] **Step 4: Jalankan `node tests/auth.test.ts` dan `npm test` — pastikan PASS (GREEN)**

---

### Task 4: Rebrand "Hongo Study SRS", Tautan Pendamping Dua Arah & Dokumentasi

**Files:**
- Create: `lib/site.ts`
- Modify: `app/components/SiteHeader.tsx`
- Modify: `app/layout.tsx`
- Modify: `app/page.tsx`
- Modify: `app/tentang/page.tsx`
- Modify: `app/kartu/page.tsx`, `app/belajar/page.tsx`, `app/kuis/page.tsx`, `app/dashboard/page.tsx`, `app/masuk/page.tsx` (metadata title/description)
- Modify: `docs/pengumuman-situs-lama.html`
- Modify: `README.md`

**Interfaces:**
- Produces: `lib/site.ts` (`SITE_NAME`, `COMPANION_NAME`, `COMPANION_URL`, `SRS_URL`).

- [ ] **Step 1: Buat `lib/site.ts` dengan konstanta ekosistem resmi**
- [ ] **Step 2: Perbarui `SiteHeader.tsx`, `layout.tsx`, `page.tsx`, `tentang/page.tsx`, dan metadata semua halaman dari "Hongo Study v2" menjadi "Hongo Study SRS" serta tambahkan tautan pendamping ke portal "Hongo Study"**
- [ ] **Step 3: Tulis ulang `docs/pengumuman-situs-lama.html` menjadi banner pendamping (bukan "pindah ke versi 2") dan perbarui `README.md`**
- [ ] **Step 4: Jalankan verifikasi penuh (`npm test`, `npx tsc --noEmit`, `npm run build`) dan pastikan semuanya lolos bersih**
