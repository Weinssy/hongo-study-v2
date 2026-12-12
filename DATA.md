# Catatan Sumber & Lisensi Dataset

Dataset v2 hidup di `data/kana.ts`, `data/vocab.ts`, dan manifes audio `data/audio-manifest.json`. File ini mencatat dari mana isinya berasal dan dasar lisensinya.

## Kana (`data/kana.ts`)

- Isi: **104 hiragana + 104 katakana** = **208 kartu kana** (46 kana dasar gojuuon + 25 dakuten/handakuten + 33 youon per aksara), dengan romaji Hepburn standar.
- Sifat: karakter kana, tabel gojuuon, dakuten/handakuten, dan youon adalah **fakta dasar bahasa** (domain publik) — bukan karya berhak cipta.
- Acuan silang bentuk & urutan: tabel kana standar dan buku teks pengajaran bahasa Jepang pemula.

## Kosakata N5 (`data/vocab.ts`)

- Isi: 100 kata inti yang umum muncul di daftar kosakata JLPT N5 (kata benda tempat/benda/alam/waktu, kata sifat dasar, kata kerja dasar). Ini **pilihan 100 kata inti**, bukan seluruh daftar N5 (±800 kata).
- Catatan lisensi penting: JLPT diselenggarakan Japan Foundation/JEES dan **tidak ada daftar kosakata N5 resmi yang diterbitkan** — daftar "N5" yang beredar adalah kompilasi pihak ketiga. Kata-kata itu sendiri adalah fakta bahasa (satu kata + bacaan + arti tidak dilindungi hak cipta).
- Yang ditulis sendiri untuk project ini: seluruh arti Bahasa Indonesia dan seluruh contoh kalimat + terjemahannya (bukan salinan dari situs daftar kosakata mana pun).
- Acuan silang pemilihan kata: kompilasi kosakata N5 yang umum dipakai pembelajar — dipakai hanya untuk memastikan kata yang dipilih memang lazim di level N5, bukan untuk menyalin teksnya.

## Tema kosakata

Setiap kosakata memiliki field `theme` (`orang`, `tanya`, `posisi`, `tempat`, `alam`, `makanan`, `waktu`, `benda`, `sifat`, `kegiatan`) yang juga disinkronkan ke kolom `cards.theme` di Supabase sejak v2.1.

## Audio Pelafalan (`public/audio/` & `data/audio-manifest.json`)

- Isi: klip audio MP3 mono (24 kHz, 24 kbps) untuk seluruh **104 bunyi kana** (dibagi bersama antara hiragana & katakana sesuai bunyinya), **100 kosakata N5**, dan **100 contoh kalimat**.
- Sumber & pembuatan:
  - Klip identik yang sudah tersedia di proyek pendamping `Weinssy/Hongo-Study` (`public/audio/` & `src/js/data/audio-manifest.json`) diaudit kesesuaian teks/bacaannya dan disalin ulang.
  - Sisa klip untuk kana dasar/dakuten/youon, kosakata N5, dan contoh kalimat yang ditulis sendiri dihasilkan melalui skrip `scripts/generate-audio.py` menggunakan sintesis suara neural `edge_tts` (`ja-JP-NanamiNeural`, rate `-6%`) dan pemangkasan hening `ffmpeg`.
  - Fallback di browser: bila file MP3 gagal dimuat atau sedang tidak tersedia, pemutar jatuh aman ke **Web Speech API (`speechSynthesis`, bahasa `ja-JP`)** bawaan perangkat pengguna.

## Aturan ke depan

- Jangan menyalin contoh kalimat, definisi panjang, atau audio dari situs kompilasi komersial ke dataset ini.
- Bila nanti mengimpor dataset besar (mis. dari JMdict/EDICT, CC BY-SA, atau Tatoeba, CC BY), catat sumber + lisensinya di file ini sebelum impor.
