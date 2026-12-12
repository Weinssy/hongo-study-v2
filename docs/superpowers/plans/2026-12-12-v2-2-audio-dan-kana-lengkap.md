# Hongo Study SRS v2.2 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Menambahkan audio pelafalan MP3 neural (`ja-JP-NanamiNeural`, dengan fallback Web Speech API) untuk seluruh kana, kosakata, dan contoh kalimat, serta memperluas dataset kana dari 92 menjadi 208 kartu (+ Dakuten/Handakuten + Youon).

**Architecture:** Dataset kana (`data/kana.ts`) diperluas dengan kelompok `dakuten` (25+25) dan `youon` (33+33) dengan `id` unik tanpa mengubah ID 92 kana dasar yang sudah ada. Skrip Python/Node (`scripts/generate-audio.py` + `scripts/generate-seed.ts`) menyalin klip yang cocok dari `../Hongo Study/public/audio/`, menghasilkan klip MP3 mono 24 kHz 24 kbps yang kurang ke `public/audio/`, mengisi `data/audio-manifest.json`, dan meregenerasi `supabase/seed.sql` beserta kolom `audio_key`. Pemutaran audio dibungkus dalam helper murni (`lib/audio-helpers.ts`) + controller browser (`lib/audio.ts`) dan komponen tombol `AudioButton.tsx` yang dipakai di `/kartu`, `/belajar`, dan `/kuis` (pasca-jawaban).

**Tech Stack:** Next.js 15, React 19, TypeScript 5.7, Python 3.13 + `edge_tts` + `ffmpeg`, HTML5 `Audio` + `window.speechSynthesis`, Node.js test scripts.

**Spec:** `docs/ROADMAP.md` & `DATA.md`

## Global Constraints

- Anggaran tetap **Rp0**: audio disimpan sebagai aset statis lokal di `public/audio/` (total < 3 MB agar sangat ringan di Vercel Hobby).
- ID kartu lama (`kana-h-a` .. `kana-h-n`, `kana-k-a` .. `kana-k-n`, `vocab-1` .. `vocab-100`) tidak boleh berubah agar progres pengguna di `localStorage` dan UUID `cards.id` di Supabase tetap utuh.
- Duplikasi romaji pada dakuten (`じ`/`ぢ` = `ji`, `ず`/`づ` = `zu`) wajib memiliki `Card.id` yang berbeda agar tidak bentrok di peta progres maupun kunci unik DB `(type, front, script)`.
- Lencana **Kana Tuntas** tetap mempertahankan ambang `92` kana untuk menjaga pencapaian pengguna lama, dan ditambah lencana ke-5 **Kana Lengkap** (`>= 208`).
- `DATA.md` wajib mencatat sumber & metode pembuatan audio sebelum rilis.
- Semua tes di `npm test` dan `npm run build` wajib lolos tanpa error.

## Review Focus

1. **Tabrakan ID `じ`/`ぢ` dan `ず`/`づ`**: kedua pasangan memiliki romaji Hepburn sama (`ji`, `zu`), jadi ID kartu harus memakai pengenal disambiguasi (mis. `kana-h-ji` vs `kana-h-di`, `kana-h-zu` vs `kana-h-du`) sementara `romaji` tetap `ji` / `zu`.
2. **Audio tidak tumpang tindih atau memblokir UI**: mengklik tombol putar kedua kalinya atau berpindah kartu harus menghentikan klip sebelumnya, dan kegagalan load MP3 harus jatuh aman ke Web Speech API tanpa crash di browser tanpa dukungan audio.
3. **Kuis tidak membocorkan jawaban lewat audio**: tombol audio di `/kuis` hanya tampil setelah pengguna menjawab soal (`feedback !== null`).
4. **Filter sub-kelompok kana di katalog & kompatibilitas Supabase**: `mapDbCardRows` harus mewarnai `kanaGroup` (`dasar` | `dakuten` | `youon`) meski database hanya menyimpan `(type, front, script)` + `audio_key`.
5. **Integritas manifes audio**: setiap entri di `data/audio-manifest.json` dan setiap `card.audioKey` (serta `v.example`) harus menunjuk file `.mp3` yang benar-benar ada dan valid (`> 200` byte) di `public/audio/`.

---

### Task 1: Ekspansi Dataset Kana (`data/kana.ts`) + `kanaGroup` di `lib/cards.ts` + Audit `DATA.md`

**Files:**
- Modify: `data/kana.ts`
- Modify: `lib/cards.ts`
- Modify: `lib/sync-helpers.ts`
- Modify: `lib/progress-stats.ts`
- Modify: `DATA.md`
- Modify: `tests/data.test.ts`, `tests/progress.test.ts`

**Interfaces:**
- Produces:
  - `data/kana.ts`: `KanaGroup = "dasar" | "dakuten" | "youon"`, `KanaEntry` (`char`, `romaji`, `idSuffix`, `group`), `HIRAGANA` (104), `KATAKANA` (104), `HIRAGANA_BASIC` (46), `HIRAGANA_DAKUTEN` (25), `HIRAGANA_YOUON` (33), `KANA_GROUP_LABELS`, `KANA_GROUP_ORDER`.
  - `lib/cards.ts`: `Card.kanaGroup?: KanaGroup`, total kartu = 308 (104 hiragana + 104 katakana + 100 vocab).
  - `lib/progress-stats.ts`: tambah lencana ke-5 `kana-lengkap` (`kanaReviewed >= 208`).

- [ ] **Step 1: Perbarui `tests/data.test.ts` dan `tests/progress.test.ts` untuk memverifikasi 104+104 kana (46 dasar + 25 dakuten + 33 youon), keunikan seluruh ID & karakter, serta 5 lencana**
- [ ] **Step 2: Jalankan `npm test` dan pastikan RED pada tes data/progress**
- [ ] **Step 3: Implementasi `data/kana.ts`, `lib/cards.ts`, `lib/sync-helpers.ts`, `lib/progress-stats.ts`, dan perbarui `DATA.md`**
- [ ] **Step 4: Jalankan `npm test` dan pastikan GREEN**

---

### Task 2: Generator & Bundel Audio MP3 Neural + `seed.sql` Berisi `audio_key`

**Files:**
- Create: `scripts/generate-audio.mjs` atau `scripts/generate-audio.py`
- Create: `public/audio/*.mp3`
- Create: `data/audio-manifest.json`
- Modify: `lib/cards.ts` (isi `audioKey` dari manifest)
- Modify: `scripts/generate-seed.ts` & regenerate `supabase/seed.sql`
- Create: `lib/audio-helpers.ts`
- Create: `tests/audio.test.ts`
- Modify: `package.json`

**Interfaces:**
- Produces:
  - `data/audio-manifest.json`: `Record<string, string>` memetakan teks Jepang (`reading` untuk kosakata/kana & `example` untuk contoh kalimat) -> nama berkas `<sha1-10>.mp3`.
  - `lib/audio-helpers.ts`: `resolveAudioFile(textOrReading: string, manifest: Record<string, string>, fallbackKey?: string | null): string | null`, `audioPublicPath(fileName: string): string`.

- [ ] **Step 1: Jalankan skrip generator audio untuk menyalin 35 klip cocok dari v1 dan menghasilkan klip yang kurang untuk seluruh 104 bunyi kana, 100 kata, dan 100 contoh kalimat; tulis `data/audio-manifest.json`**
- [ ] **Step 2: Tulis failing test `tests/audio.test.ts` yang memverifikasi setiap kartu (308 kartu) memiliki `audioKey` yang ada di `public/audio/`, setiap `example` kosakata memiliki audio di manifest, dan semua file MP3 > 200 byte**
- [ ] **Step 3: Implementasi `lib/audio-helpers.ts`, hubungkan `audioKey` di `lib/cards.ts` & `scripts/generate-seed.ts`, lalu regenerasi `supabase/seed.sql`**
- [ ] **Step 4: Jalankan `node tests/audio.test.ts` dan `npm test` — pastikan GREEN**

---

### Task 3: Pemutar Audio Browser + UI Audio & Filter Kana di `/kartu`, `/belajar`, `/kuis`, Beranda

**Files:**
- Create: `lib/audio.ts`
- Create: `app/components/AudioButton.tsx`
- Modify: `app/kartu/KartuTabsClient.tsx`
- Modify: `app/belajar/BelajarClient.tsx`
- Modify: `app/kuis/KuisClient.tsx`
- Modify: `app/page.tsx`, `app/tentang/page.tsx`, `app/kartu/page.tsx`, `app/layout.tsx`, `README.md`
- Modify: `app/globals.css`

**Interfaces:**
- Consumes: `resolveAudioFile`, `audioPublicPath` dari `lib/audio-helpers.ts`, `data/audio-manifest.json`.
- Produces:
  - `lib/audio.ts`: `playJapaneseAudio(text: string, audioKey?: string | null): Promise<"mp3" | "tts" | "none">`, `stopJapaneseAudio(): void`.
  - `app/components/AudioButton.tsx`: tombol aksesibel dengan ikon speaker + indikator sedang diputar.

- [ ] **Step 1: Implementasi `lib/audio.ts` (single active `Audio` + fallback `speechSynthesis` `ja-JP`) dan `AudioButton.tsx`**
- [ ] **Step 2: Tambahkan tombol putar suara & chip sub-kelompok kana (`Semua`, `Dasar (46)`, `Dakuten & Handakuten (25)`, `Youon (33)`) di `/kartu`**
- [ ] **Step 3: Tambahkan tombol putar suara pada kartu `/belajar` (depan/belakang + contoh kalimat) dan pasca-jawaban di `/kuis`, plus mode filter kuis kana/kosakata tetap bekerja dengan 208 kana**
- [ ] **Step 4: Perbarui statistik dataset di beranda (`app/page.tsx`), `/tentang`, `layout.tsx`, dan `README.md`**
- [ ] **Step 5: Jalankan `npm test`, `npm run build`, serta verifikasi migrasi `seed.sql` dan deploy produksi**
