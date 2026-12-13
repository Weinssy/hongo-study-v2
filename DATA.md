# Catatan Sumber & Lisensi Dataset

Dataset v2 hidup di `data/kana.ts`, `data/vocab.ts`, `data/kanji.ts`, dan manifes audio `data/audio-manifest.json`. File ini mencatat dari mana isinya berasal dan dasar lisensinya.

## Kana (`data/kana.ts`)

- Isi: **104 hiragana + 104 katakana** = **208 kartu kana** (46 kana dasar gojuuon + 25 dakuten/handakuten + 33 youon per aksara), dengan romaji Hepburn standar.
- Sifat: karakter kana, tabel gojuuon, dakuten/handakuten, dan youon adalah **fakta dasar bahasa** (domain publik) — bukan karya berhak cipta.
- Acuan silang bentuk & urutan: tabel kana standar dan buku teks pengajaran bahasa Jepang pemula.

## Kosakata N5 & N4 (`data/vocab.ts`)

- Isi: **150 kosakata JLPT N5** + **50 kosakata JLPT N4** = **200 kata inti** bertema lengkap di seluruh 10 tema (`orang`, `tanya`, `posisi`, `tempat`, `alam`, `makanan`, `waktu`, `benda`, `sifat`, `kegiatan`).
- Catatan lisensi penting: JLPT diselenggarakan Japan Foundation/JEES dan **tidak ada daftar kosakata N5/N4 resmi yang diterbitkan** — daftar "N5/N4" yang beredar adalah kompilasi pihak ketiga. Kata-kata itu sendiri adalah fakta bahasa (satu kata + bacaan + arti tidak dilindungi hak cipta).
- Yang ditulis sendiri untuk project ini: seluruh arti Bahasa Indonesia dan seluruh contoh kalimat + terjemahannya (bukan salinan dari situs daftar kosakata mana pun), dengan sebagian butir kosakata teraudit dari proyek pendamping `Weinssy/Hongo-Study`.

## Kanji N5 & N4 (`data/kanji.ts`)

- Isi: **100 Kanji N5** (di-port dan diaudit dari `Weinssy/Hongo-Study` `src/js/data/kanji-data.js`) + **50 Kanji N4** pilihan inti, seluruhnya dikelompokkan dalam 7 kategori (`angka`, `waktu`, `orang`, `tubuh`, `arah`, `tempat`, `aksi`), masing-masing dilengkapi bacaan *onyomi*, *kunyomi*, arti Bahasa Indonesia, serta contoh kata majemuk (`example`, `exampleReading`, `exampleMeaningId`).
- Sebagaimana kana dan kata tunggal, karakter kanji, bacaan, serta padanan artinya merupakan fakta dasar bahasa (domain publik), dengan seluruh keterangan arti dan contoh Bahasa Indonesia ditulis/diaudit untuk ekosistem Hongo Study.

## Tema & Level JLPT

Setiap kosakata (`orang..kegiatan`) dan kanji (`angka..aksi`) menyimpan kategorinya pada kolom `cards.theme`, sementara kolom `cards.level` memisahkan materi `'N5'` dan `'N4'` di Supabase.

## Audio Pelafalan (`public/audio/` & `data/audio-manifest.json`)

- Isi: klip audio MP3 mono (24 kHz, 24 kbps) untuk seluruh **104 bunyi kana** (dibagi bersama antara hiragana & katakana sesuai bunyinya), **200 kosakata N5/N4**, **200 contoh kalimat kosakata**, dan **150 contoh kata Kanji N5/N4**.
- Sumber & pembuatan:
  - Klip identik yang sudah tersedia di proyek pendamping `Weinssy/Hongo-Study` (`public/audio/` & `src/js/data/audio-manifest.json`) diaudit kesesuaian bacaannya dan disalin ulang.
  - Sisa klip untuk kana, kosakata N5/N4, dan contoh kalimat/kata yang ditulis sendiri dihasilkan melalui skrip `scripts/generate-audio.py` menggunakan sintesis suara neural `edge_tts` (`ja-JP-NanamiNeural`, rate `-6%`) dan pemangkasan hening `ffmpeg`.
  - Fallback di browser: bila file MP3 gagal dimuat atau sedang tidak tersedia, pemutar jatuh aman ke **Web Speech API (`speechSynthesis`, bahasa `ja-JP`)** bawaan perangkat pengguna.

## Aturan ke depan

- Jangan menyalin contoh kalimat, definisi panjang, atau audio dari situs kompilasi komersial ke dataset ini.
- Bila nanti mengimpor dataset besar (mis. dari JMdict/EDICT, CC BY-SA, atau Tatoeba, CC BY), catat sumber + lisensinya di file ini sebelum impor.
