# Hongo Study SRS (`hongo-study-v2`)

Platform web latihan hafalan bahasa Jepang berbasis pengulangan terjadwal (SM-2), kuis adaptif, akun tersinkron, dan dashboard progres — pendamping resmi dari portal referensi & aplikasi Android offline **[Hongo Study](https://hongo-study.vercel.app)**.

- Situs live: https://hongo-study-v2.vercel.app
- Portal pendamping (Tata Bahasa, Roleplay, Lab 3D, Android): https://hongo-study.vercel.app
- Repo: https://github.com/Weinssy/hongo-study-v2
- Peta jalan ekosistem: [docs/ROADMAP.md](docs/ROADMAP.md)

## Status: v2.1 siap rilis produksi

| Tahap | Isi | Keadaan |
| --- | --- | --- |
| Fase 1 | Fondasi Next.js, dataset kana + kosakata, skema Supabase, mode tamu | Live di Vercel |
| Fase 2–5 | Akun Supabase, mesin SRS SM-2, tema kosakata, kuis adaptif, dashboard, redesign Editorial Studio Kyoto | Selesai di lokal |
| **v2.1** | Migrasi `0003` (tema/level/audio_key/siap-kanji + `profiles.daily_goal`), penutupan 4 celah sinkronisasi, Google OAuth + fallback email/sandi, rebrand **Hongo Study SRS** & tautan pendamping | Selesai di lokal, siap push + migrasi produksi |

Rencana tertulis tiap tahap ada di `docs/superpowers/plans/`.

## Halaman

- `/` halaman utama dan pintu masuk latihan SRS
- `/kartu` daftar kartu lengkap (terbuka tanpa login; membaca tabel `cards` Supabase termasuk `theme` saat terhubung, dengan fallback otomatis ke dataset lokal)
- `/belajar` sesi belajar SRS: kartu jatuh tempo, penilaian Lupa/Sulit/Bisa/Gampang, mengikuti `daily_goal` tersinkron
- `/kuis` kuis 10 soal adaptif + riwayat kuis tersinkron dari `quiz_results`
- `/dashboard` streak murni dari `review_events` (tanggal lokal), kartu dikuasai, grafik aktivitas 7/30 hari, target harian tersinkron ke `profiles.daily_goal`, lencana
- `/masuk` masuk utama dengan **Google OAuth** + fallback email & kata sandi
- `/tentang` penjelasan peran dua pendamping (*Hongo Study* ↔ *Hongo Study SRS*) dan cakupan materi

Mode tamu berjalan penuh tanpa akun dan tanpa env Supabase: progres tersimpan di `localStorage` perangkat.

## Jalan lokal

```bash
npm install
npm run dev        # http://localhost:3000
npm test           # 7 berkas tes logika murni (data, SM-2, kuis, statistik, seed, sinkronisasi, OAuth)
npx tsc --noEmit   # cek tipe TypeScript
npm run build      # build produksi; lolos juga tanpa .env.local
```

## Supabase (Urutan Migrasi & Google OAuth)

Salin `.env.example` menjadi `.env.local` dan isi `NEXT_PUBLIC_SUPABASE_URL` + `NEXT_PUBLIC_SUPABASE_ANON_KEY`. Jika memakai paket Supabase Free, pastikan proyek dalam keadaan aktif (tidak *paused*).

Jalankan file SQL berikut di SQL Editor Supabase secara berurutan:

1. `supabase/migrations/0001_init.sql` (tabel `profiles`, `cards`, `user_card_progress` + RLS)
2. `supabase/migrations/0002_fase3_4.sql` (tabel `review_events` dan `quiz_results` + RLS)
3. `supabase/migrations/0003_v2_1_sync_and_schema.sql` (kolom `cards.theme`, `cards.level`, `cards.audio_key` nullable, dukungan tipe `'kanji'`, `profiles.daily_goal`, dan `handle_new_user` untuk metadata Google OAuth)
4. `supabase/migrations/0004_grant_api_roles.sql` (izin `GRANT` eksplisit role `anon`/`authenticated` untuk Data API agar project Supabase baru tidak mengembalikan error `42501`)
5. `supabase/seed.sql` (192 kartu + backfill `theme` & `level` secara idempoten tanpa mengubah UUID `cards.id`)

`supabase/seed.sql` dihasilkan oleh `node scripts/generate-seed.ts` dari `data/`; jangan edit `seed.sql` dengan tangan.

Untuk mengaktifkan **Google OAuth**:
- Buka Supabase Dashboard → Authentication → Providers → **Google**, masukkan Client ID & Secret dari Google Cloud Console.
- Tambahkan Redirect URL lokal (`http://localhost:3000/masuk`) dan produksi (`https://hongo-study-v2.vercel.app/masuk`) pada Authentication → URL Configuration.

## Struktur

```
app/                  halaman (App Router): /, /kartu, /belajar, /kuis, /dashboard, /masuk, /tentang
app/components/       header sadar sesi + tautan pendamping, kontrol studio, toast
data/                 dataset murni: kana.ts, vocab.ts (dengan tema)
lib/cards.ts          gabungan dataset menjadi bentuk Card (siap kanji/level/audio)
lib/catalog-store.ts  pembaca katalog dari Supabase `cards` dengan fallback lokal
lib/sync-helpers.ts   logika murni sinkronisasi (agregasi event, clamp target, fallback katalog)
lib/auth-helpers.ts   sanitasi redirect & pesan error Google OAuth (murni)
lib/srs.ts            algoritma SM-2 murni
lib/quiz.ts           logika kuis adaptif murni
lib/progress-stats.ts streak, seri aktivitas, lencana (murni)
lib/local-store.ts    persistensi localStorage (mode tamu)
lib/progress-store.ts jembatan penyimpanan: lokal atau Supabase penuh
lib/auth.tsx          konteks auth Supabase (Google OAuth + email/kata sandi)
lib/site.ts           konstanta identitas ekosistem Hongo Study ↔ Hongo Study SRS
supabase/migrations/  skema SQL (0001, 0002, 0003, 0004)
supabase/seed.sql     seed + backfill idempoten katalog kartu
scripts/              generator seed
tests/                7 berkas tes logika murni (Node, tanpa framework)
docs/ROADMAP.md       keputusan ekosistem dua jalur & peta jalan v2.1–v2.4
docs/pengumuman-situs-lama.html  snippet banner pendamping untuk portal Hongo Study
DATA.md               sumber & lisensi dataset
```

## Cakupan konten berikutnya (lihat `docs/ROADMAP.md`)

- **v2.2**: Audio pelafalan neural MP3 + kana dakuten/handakuten/youon
- **v2.3**: Dek Kanji N5 (~100 kanji dari audit dataset)
- **v2.4**: Ekspansi kosakata N5 & dek N4 + filter level JLPT

## Dataset & lisensi

Lihat `DATA.md`. Singkatnya: kana adalah fakta dasar bahasa (domain publik); 100 kata N5 adalah kata inti pilihan sendiri dengan arti dan contoh yang ditulis sendiri. JLPT tidak menerbitkan daftar kosakata resmi.
