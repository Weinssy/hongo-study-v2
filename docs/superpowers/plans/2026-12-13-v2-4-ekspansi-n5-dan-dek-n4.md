# Hongo Study SRS v2.4 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Memperluas kosakata N5 menjadi **150 kata**, menambahkan dek **JLPT N4** (**50 kosakata N4 + 50 kanji N4**), melengkapi audio MP3 neural untuk seluruh **558 kartu**, serta menambahkan filter level **JLPT (`Semua` | `N5` | `N4`)** di `/kartu`, `/belajar`, dan `/kuis` beserta lencana ke-7 **Penjelajah N4**.

**Architecture:** `data/vocab.ts` diperluas dengan `VOCAB_N5` (150 entri berurutan dengan ID lama `vocab-1..100` tetap utuh, tambahan `vocab-101..150`) dan `VOCAB_N4` (50 entri, ID `vocab-n4-1..50`). `data/kanji.ts` diperluas dengan `KANJI_N4` (50 karakter Kanji N4 unik di luar 100 Kanji N5, ID `kanji-n4-1..50`). `lib/cards.ts` mengekspor `VOCAB_N4_CARDS`, `KANJI_N4_CARDS`, dan `getAllCards()` (`558` kartu). `scripts/generate-audio.ts` menyalin klip cocok dari v1 dan membangkitkan MP3 yang kurang via `edge_tts` + `ffmpeg`, sementara `scripts/generate-seed.ts` memperbarui `supabase/seed.sql` dengan nilai `level` (`N5` / `N4`) tanpa mengubah `cards.id` lama.

**Tech Stack:** Next.js 15, React 19, TypeScript 5.7, Python 3.13 + `edge_tts` + `ffmpeg`, Supabase Postgres, Node.js test scripts.

**Spec:** `docs/ROADMAP.md` & `DATA.md`

## Global Constraints

- Anggaran tetap **Rp0**: hanya aset statis `public/audio/` lokal (total < 5 MB di Vercel Hobby).
- ID dan urutan 408 kartu lama (`kana-*`, `vocab-1..100`, `kanji-1..100`) tidak boleh berubah.
- Tidak ada karakter `japanese` ganda pada `vocab` maupun karakter `kanji` ganda pada `kanji` karena kunci unik Postgres adalah `(type, front, script)`.
- Skema Supabase `0003` sudah memiliki `cards.level check (level in ('N5', 'N4'))`, jadi tidak membutuhkan migrasi SQL tambahan — cukup jalankan ulang `supabase/seed.sql`.
- `DATA.md` wajib mencatat audit dan sumber penambahan kosakata N5 & dek N4.
- Semua tes di `npm test` dan `npm run build` wajib lolos bersih.

## Review Focus

1. **Keunikan kunci unik DB `(type, front, script)`**: tidak boleh ada `japanese` yang sama antara `VOCAB_N5` dan `VOCAB_N4`, maupun `kanji` yang sama antara `KANJI_N5` dan `KANJI_N4`.
2. **Filter level JLPT tidak mengembalikan kolam kosong**: di `/kuis` ketika memilih `mode !== "kana"` + `level = "N4"` + suatu tema/kategori yang tidak punya item N4 (atau kombinasi tertentu), atau di `/kartu?level=N4`, tampilan menampilkan state kosong yang ramah beserta tombol reset filter (atau memastikan semua tema vocab & kategori kanji terisi).
3. **Label level dinamis di flashcard & daftar kartu**: kartu N4 di `/belajar`, `/kartu`, dan `/kuis` wajib menampilkan label `N4` (bukan hardcoded `"Kosakata N5"` atau `"Kanji N5"`).
4. **Kana tetap di N5 saat filter N4**: pada `/kuis`, pemilihan level JLPT disembunyikan/tidak berlaku saat mode `Kana saja`; pada `/belajar`, memilih level `N4` menyaring hanya kartu `level === "N4"`.
5. **Integritas audio 558 kartu**: seluruh 558 kartu + contoh kalimat vocab + contoh kata kanji wajib memiliki file `.mp3` valid > 200 byte di `public/audio/`.

---

### Task 1: Ekspansi Kosakata N5 (150), Dek Kosakata N4 (50), & Dek Kanji N4 (50) + Tes Data/Sync/Badge

- [ ] **Step 1: Perbarui `tests/data.test.ts`, `tests/progress.test.ts`, dan `tests/sync.test.ts` (RED)**
  Memverifikasi 150 `VOCAB_N5`, 50 `VOCAB_N4`, 100 `KANJI_N5`, 50 `KANJI_N4`, 558 total kartu dengan `id` & kunci `(type, front, script)` unik, seluruh 10 tema & 7 kategori terisi termasuk di N4, serta lencana ke-7 `n4-mulai` (`>= 25` kartu N4 dinilai).
- [ ] **Step 2: Jalankan tes untuk verifikasi RED**
- [ ] **Step 3: Perbarui `data/vocab.ts`, `data/kanji.ts`, `lib/cards.ts`, `lib/progress-stats.ts`, dan `DATA.md`**
- [ ] **Step 4: Jalankan tes data/progress/sync untuk verifikasi GREEN**

---

### Task 2: Audio MP3 Pack Lengkap & Regenerasi `supabase/seed.sql` (558 Kartu)

- [ ] **Step 1: Perbarui `tests/audio.test.ts` dan `tests/seed.test.ts` untuk 558 kartu + distribusi `level = 'N4'` (RED)**
- [ ] **Step 2: Perbarui `scripts/generate-audio.ts` dan `scripts/generate-seed.ts` untuk mencakup `VOCAB_N4` dan `KANJI_N4`**
- [ ] **Step 3: Jalankan `node scripts/generate-audio.ts && node scripts/generate-seed.ts && npm test` (GREEN)**

---

### Task 3: Filter Level JLPT (`Semua` | `N5` | `N4`) & Pembaruan UI (`/kartu`, `/belajar`, `/kuis`, `/dashboard`, Beranda, `/tentang`, `README.md`)

- [ ] **Step 1: Tambahkan filter level JLPT (`Semua level`, `N5`, `N4`) di `/kartu` (`page.tsx` + `KartuTabsClient.tsx`), `/belajar` (`BelajarClient.tsx`), dan `/kuis` (`KuisClient.tsx`), serta `n4Reviewed` di `DashboardClient.tsx`**
- [ ] **Step 2: Perbarui label dinamis `N5`/`N4` pada flashcard `/belajar`, badge level pada `/kartu`, ringkasan beranda (`app/page.tsx`), `/tentang`, `app/layout.tsx`, dan `README.md`**
- [ ] **Step 3: Jalankan `npm test` dan `npm run build`, commit, push, dan deploy `vercel --prod`**
