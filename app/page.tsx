import Link from "next/link";
import {
  HIRAGANA_CARDS,
  KANJI_CARDS,
  KANJI_N4_CARDS,
  KATAKANA_CARDS,
  VOCAB_CARDS,
  VOCAB_N4_CARDS,
} from "@/lib/cards";
import { COMPANION_URL } from "@/lib/site";
import HomeSpecimenCard from "./components/HomeSpecimenCard";

export default function HomePage() {
  const sampleCards = [
    HIRAGANA_CARDS[0],
    KATAKANA_CARDS[0],
    VOCAB_CARDS[0],
    KANJI_CARDS[0],
  ].filter(Boolean);
  const totalVocab = VOCAB_CARDS.length + VOCAB_N4_CARDS.length;
  const totalKanji = KANJI_CARDS.length + KANJI_N4_CARDS.length;
  const totalCards =
    HIRAGANA_CARDS.length + KATAKANA_CARDS.length + totalVocab + totalKanji;

  return (
    <>
      <section className="home-stage aura-surface">
        <div className="home-opening">
          <div className="home-opening-copy aura-copy">
            <h1>Belajar huruf, kosakata, dan kanji Jepang sampai hafal.</h1>
            <p className="home-opening-lead">
              {HIRAGANA_CARDS.length} hiragana, {KATAKANA_CARDS.length} katakana,{" "}
              {totalVocab} kosakata JLPT N5–N4, dan {totalKanji} kanji N5–N4
              lengkap dengan audio pelafalan dan jadwal ulangan SM-2.
            </p>
            <div className="home-opening-actions">
              <Link href="/belajar" className="btn btn-aura">
                Mulai sesi belajar
              </Link>
              <Link href="/kartu" className="text-action-link">
                Jelajahi {totalCards} kartu
              </Link>
            </div>
          </div>

          <HomeSpecimenCard samples={sampleCards} />
        </div>
      </section>

      <section className="curriculum-band" aria-labelledby="kurikulum-judul">
        <div className="curriculum-inner">
          <h2 id="kurikulum-judul">Isi dataset yang siap kamu pelajari</h2>
          <div className="curriculum-grid">
            <Link href="/kartu?tab=kana" className="curriculum-cell">
              <span className="curriculum-num">{HIRAGANA_CARDS.length}</span>
              <span className="curriculum-label">Hiragana lengkap</span>
              <span className="meta-note">
                46 huruf dasar gojuuon, 25 dakuten/handakuten, dan 33 youon + audio.
              </span>
            </Link>
            <Link href="/kartu?tab=kana" className="curriculum-cell">
              <span className="curriculum-num">{KATAKANA_CARDS.length}</span>
              <span className="curriculum-label">Katakana lengkap</span>
              <span className="meta-note">
                Pasangan katakana sejajar untuk kata serapan, lengkap dengan suara.
              </span>
            </Link>
            <Link href="/kartu?tema=kegiatan" className="curriculum-cell">
              <span className="curriculum-num">{totalVocab}</span>
              <span className="curriculum-label">Kosakata N5 &amp; N4</span>
              <span className="meta-note">
                {VOCAB_CARDS.length} kata N5 + {VOCAB_N4_CARDS.length} kata N4 dalam 10 tema lengkap dengan audio.
              </span>
            </Link>
            <Link href="/kartu?tab=kanji" className="curriculum-cell">
              <span className="curriculum-num">{totalKanji}</span>
              <span className="curriculum-label">Kanji N5 &amp; N4</span>
              <span className="meta-note">
                {KANJI_CARDS.length} Kanji N5 + {KANJI_N4_CARDS.length} Kanji N4 dengan onyomi, kunyomi, dan audio.
              </span>
            </Link>
          </div>
        </div>
      </section>

      <section className="workflow-section" aria-labelledby="alur-judul">
        <div className="workflow-intro">
          <h2 id="alur-judul">Tiga langkah latihan harian</h2>
          <p className="page-lead">
            Setiap bagian terhubung ke penyimpanan progres yang sama, baik di
            mode tamu pada perangkat ini maupun saat tersambung ke akun.
          </p>
        </div>

        <div className="workflow-list">
          <div className="workflow-row workflow-row-lead">
            <div className="workflow-row-body">
              <h3>Sesi Belajar Terjadwal</h3>
              <p>
                Kartu yang jatuh tempo muncul lebih dulu, lalu kartu baru. Saring
                fokus menurut level JLPT (N5 atau N4) dan jenis dek lalu nilai
                ingatanmu dengan SM-2.
              </p>
            </div>
            <Link href="/belajar" className="btn btn-primary">
              Buka sesi belajar
            </Link>
          </div>

          <div className="workflow-row">
            <div className="workflow-row-body">
              <h3>Kuis Adaptif 10 Soal</h3>
              <p>
                Pilihan ganda dan ketik romaji bergantian (termasuk dukungan
                multi-bacaan onyomi/kunyomi Kanji serta filter level N5/N4).
                Saat masuk akun, soal memprioritaskan kartu terlemah.
              </p>
            </div>
            <Link href="/kuis" className="btn">
              Ikuti kuis 10 soal
            </Link>
          </div>

          <div className="workflow-row">
            <div className="workflow-row-body">
              <h3>Dashboard Progres</h3>
              <p>
                Pantau streak harian, kartu yang sudah dikuasai, grafik
                aktivitas 7 atau 30 hari, serta atur target kartu per sesi.
              </p>
            </div>
            <Link href="/dashboard" className="btn">
              Lihat progres saya
            </Link>
          </div>
        </div>
      </section>

      <section className="closing-band" aria-labelledby="tamu-judul">
        <div className="closing-ledger">
          <div>
            <h2 id="tamu-judul">Mulai langsung tanpa wajib mendaftar</h2>
            <p className="page-lead">
              Seluruh {totalCards} kartu terbuka di mode tamu dan progres tersimpan
              di perangkat ini. Masuk dengan Google atau email kapan saja untuk
              menyinkronkan ulangan lintas perangkat. Butuh kamus tata bahasa,
              roleplay percakapan, lab 3D, atau aplikasi Android offline? Buka
              portal pendamping Hongo Study.
            </p>
          </div>
          <div className="closing-actions">
            <a
              href={COMPANION_URL}
              target="_blank"
              rel="noopener noreferrer"
              className="btn"
            >
              Buka Portal Hongo Study ↗
            </a>
            <Link href="/kartu?level=N4" className="btn">
              Jelajahi materi N4
            </Link>
            <Link href="/masuk" className="btn btn-primary">
              Masuk atau daftar
            </Link>
          </div>
        </div>
      </section>
    </>
  );
}
