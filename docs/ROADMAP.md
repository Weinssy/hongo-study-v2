# Peta Jalan Ekosistem Hongo Study

Dokumen ini mencatat keputusan arah pengembangan jangka panjang untuk dua repositori yang berjalan berdampingan secara permanen:

- **Hongo Study** (`Weinssy/Hongo-Study` — [hongo-study.vercel.app](https://hongo-study.vercel.app))
- **Hongo Study SRS** (`Weinssy/hongo-study-v2` — [hongo-study-v2.vercel.app](https://hongo-study-v2.vercel.app))

## 1. Keputusan Ekosistem (Dua Pendamping Permanen)

Kedua proyek tidak digabung dan tidak saling menggantikan. Pemisahan peran ditentukan berdasarkan **cara belajar**:

| Aspek | **Hongo Study** (Portal & Android) | **Hongo Study SRS** (Platform SRS) |
| :--- | :--- | :--- |
| **Peran** | Portal referensi, eksplorasi materi, dan aplikasi Android offline | Mesin hafalan & latihan terjadwal (SM-2) berbasis akun |
| **Cakupan Utama** | Kamus & Pola Tata Bahasa, Roleplay Percakapan, Lab Visual 3D, serta seluruh modul latihan offline untuk pengguna Android tanpa internet | Kana lengkap (+ dakuten/youon), Kosakata N5–N4, Kanji, Audio pelafalan, SM-2 SRS, Kuis Adaptif, Dashboard lintas perangkat |
| **Batas Tegas** | Tidak membangun akun/backend atau SRS berbasis waktu | Tidak menyerap Tata Bahasa panjang, Roleplay, atau Lab 3D |
| **Mobile** | Capacitor Android (APK/AAB, 100% offline) | Mobile-first Web / PWA ringan (tanpa Capacitor) |
| **Ritme Kerja** | Mode **stabil + fokus keunggulan** (tautan pendamping, bugfix/rilis Android, update Tata Bahasa/Roleplay bila perlu) | Fokus pengembangan aktif bertahap (v2.1 → v2.4) |

## 2. Kebijakan Teknis & Biaya Rp0

- **Anggaran Rp0**: berjalan di Vercel Hobby + Supabase Free + GitHub Free tanpa ketergantungan layanan berbayar.
- **Autentikasi**: **Google OAuth** sebagai metode masuk utama di Supabase Auth, dengan **email + kata sandi** tetap aktif sebagai fallback agar terhindar dari batas SMTP bawaan Supabase Free.
- **Dua Repo Independen**: tanpa monorepo/submodule. Aset dari repo *Hongo Study* (seperti ~100 Kanji N5 di `src/js/data/kanji-data.js` dan klip audio MP3 neural di `src/js/data/audio-manifest.json`) diaudit dan di-port selektif ke format `hongo-study-v2` sesuai kebijakan lisensi di `DATA.md` serta kestabilan ID kartu Supabase.
- **Kestabilan ID Kartu**: migrasi dan pembaruan seed tidak boleh mengubah `cards.id` (UUID) yang sudah ada agar `user_card_progress` dan `review_events` pengguna tidak terputus.

## 3. Peta Jalan Rilis `hongo-study-v2`

### v2.1 — Fondasi, Sinkronisasi Penuh & Live Produksi
1. **Migrasi DB `0003`**:
   - Tabel `cards`: tambah kolom `theme` (nullable), `level` (`'N5' | 'N4'`, default `'N5'`), `audio_key` (nullable), perluas constraint `type` agar siap menerima `'kanji'`, dan indeks `(type, level, theme)`.
   - Tabel `profiles`: tambah `daily_goal` (`1..100`, default `10`).
   - Fungsi `handle_new_user()`: baca `display_name`, lalu fallback ke `full_name` / `name` dari Google OAuth.
   - Generator seed idempoten: `INSERT ... WHERE NOT EXISTS` + `UPDATE` metadata (`theme`, `level`, dll.) tanpa mengubah `id`.
2. **Penutupan 4 Celah Sinkronisasi**:
   - Filter tema `/kartu` membaca dari tabel `cards` Supabase saat terhubung (fallback mulus ke dataset lokal bila belum terhubung/belum di-seed).
   - Target harian (`daily_goal`) tersinkron ke tabel `profiles` untuk `/dashboard` dan `/belajar`.
   - Riwayat kuis di `/kuis` dan hitungan sesi kuis di `/dashboard` dibaca dari `quiz_results` untuk pengguna login.
   - Streak & grafik aktivitas pengguna login dihitung murni dari `review_events` (dengan `reviewed_on` memakai tanggal lokal perangkat, menghapus heuristik `max(server, local)`).
3. **Google OAuth + Fallback Email/Kata Sandi**:
   - Tombol utama *Lanjutkan dengan Google* di `/masuk`, penanganan error/batal OAuth yang jujur, serta redirect aman pasca-login.
4. **Rebrand & Tautan Pendamping**:
   - Nama tampilan menjadi **Hongo Study SRS**, tautan pendamping ke **Hongo Study** di header/beranda/footer/`/tentang`, serta revisi `docs/pengumuman-situs-lama.html` menjadi banner pendamping dua arah.

### v2.2 — Audio Pelafalan & Kana Lengkap
- Port klip audio neural MP3 yang cocok + lengkapi kartu v2 yang belum punya klip (fallback Web Speech API), audit sumber di `DATA.md`.
- Tambah Kana Dakuten, Handakuten, dan Youon.

### v2.3 — Dek Kanji N5
- Audit dan port ~100 Kanji N5 ke tipe kartu `'kanji'` (onyomi, kunyomi, arti, contoh kata + bacaan).

### v2.4 — Ekspansi Kosakata N5 & Dek N4
- Perluas kosakata N5 bertema dan mulai dek N4 beserta filter level JLPT di `/kartu`, `/belajar`, dan `/kuis`.

## 4. Gate Rilis Produksi v2.1 (Checklist Operasional)

Sebelum v2.1 dinyatakan live penuh:
- [ ] Cek proyek Supabase Free `hongo-study-v2` dan **unpause** bila masih terjeda (terakhir tercatat pause 3 Des 2026).
- [ ] Jalankan SQL berurutan di Supabase SQL Editor: `0001_init.sql` (jika baru), `0002_fase3_4.sql`, `0003_v2_1_sync_and_schema.sql`, lalu `seed.sql` (mem-backfill `theme` dan `level` tanpa mengubah `cards.id`).
- [ ] Aktifkan provider **Google** di Supabase Authentication → Providers dan daftarkan callback URL lokal (`http://localhost:3000/masuk`) + produksi (`https://hongo-study-v2.vercel.app/masuk`).
- [ ] Pasang `NEXT_PUBLIC_SUPABASE_URL` dan `NEXT_PUBLIC_SUPABASE_ANON_KEY` di Vercel Production.
- [ ] **Uji klik akun sungguhan di situs live**:
  - Daftar/masuk dengan akun lama email + kata sandi tetap bekerja.
  - Masuk dengan Google OAuth (termasuk uji perilaku akun Google yang memakai email sama dan uji skenario batal login).
  - Ubah `daily_goal`, selesaikan 1 sesi belajar dan 1 kuis, lalu buka di browser/perangkat kedua untuk memverifikasi sinkronisasi penuh.
