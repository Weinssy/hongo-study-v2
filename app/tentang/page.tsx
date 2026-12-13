import type { Metadata } from "next";
import Link from "next/link";
import { COMPANION_URL, SITE_NAME } from "@/lib/site";

export const metadata: Metadata = {
  title: `Tentang: ${SITE_NAME}`,
  description:
    "Peran Hongo Study SRS dalam ekosistem Hongo Study, cara memakai latihan terjadwal SM-2, dan rencana konten berikutnya.",
};

export default function TentangPage() {
  return (
    <>
      <section className="workspace-aura aura-surface">
        <div className="workspace-aura-inner">
          <h1>Tentang {SITE_NAME}</h1>
          <p className="page-lead">
            {SITE_NAME} adalah platform latihan hafalan bahasa Jepang berbasis
            pengulangan terjadwal (SM-2) dan akun tersinkron — pendamping resmi
            dari portal referensi{" "}
            <a href={COMPANION_URL} target="_blank" rel="noopener noreferrer">
              Hongo Study ↗
            </a>
            .
          </p>
        </div>
      </section>

      <div className="page-shell">
        <article className="article-sheet">
          <section className="article-section">
            <h2>Dua pendamping dalam satu ekosistem</h2>
            <p>
              <strong>Hongo Study</strong> (
              <a href={COMPANION_URL} target="_blank" rel="noopener noreferrer">
                hongo-study.vercel.app ↗
              </a>
              ) berfokus sebagai portal referensi dan eksplorasi offline —
              termasuk kamus pola tata bahasa, simulasi roleplay percakapan, lab
              visual 3D, dan aplikasi Android offline.
            </p>
            <p>
              <strong>{SITE_NAME}</strong> berfokus sebagai mesin hafalan harian
              yang mengingat progresmu lintas perangkat: kartu jatuh tempo SM-2,
              kuis adaptif berdasarkan kartu terlemah, target harian, serta
              streak dan lencana yang tersinkron ke akun.
            </p>
          </section>

          <section className="article-section">
            <h2>Cara pakai</h2>
            <p>
              <Link href="/belajar">Sesi Belajar</Link> menampilkan kartu yang
              sudah jatuh tempo, lalu kartu baru. Setelah melihat jawaban, nilai
              ingatanmu dengan empat pilihan: Lupa, Sulit, Bisa, atau Gampang.
              Jadwal ulangan berikutnya dihitung dengan algoritma SM-2.
            </p>
            <p>
              <Link href="/kuis">Kuis</Link> berisi 10 soal pilihan ganda dan
              ketik romaji. Bila kamu masuk dengan akun, soal diprioritaskan
              dari kartu yang paling lemah menurut data ulanganmu. Kosakata juga
              bisa disaring per tema di <Link href="/kartu">daftar kartu</Link>.
            </p>
            <p>
              <Link href="/dashboard">Dashboard</Link> merangkum streak harian,
              kartu yang sudah dikuasai, grafik aktivitas 7 atau 30 hari, target
              harian, dan lencana pencapaian.
            </p>
            <p>
              Mode tamu memungkinkan seluruh materi dan latihan dipakai tanpa
              akun (tersimpan di perangkat).{" "}
              <Link href="/masuk">Masuk dengan Google atau email</Link> untuk
              menyinkronkan progres, riwayat kuis, streak, dan target harian
              lintas perangkat.
            </p>
          </section>

          <section className="article-section">
            <h2>Cakupan materi saat ini</h2>
            <p>
              Saat ini {SITE_NAME} mencakup 104 hiragana (46 dasar gojuuon, 25
              dakuten/handakuten, 33 youon), 104 katakana, 200 kosakata bertema
              (150 JLPT N5 + 50 JLPT N4), serta 150 Kanji dalam 7 kategori (100
              JLPT N5 + 50 JLPT N4) — total 558 kartu lengkap dengan audio
              pelafalan neural (fallback suara perangkat) dan penyaring level
              JLPT N5/N4. Materi tata bahasa panjang, roleplay percakapan, dan
              lab visual 3D tetap hidup di portal pendamping{" "}
              <a href={COMPANION_URL} target="_blank" rel="noopener noreferrer">
                Hongo Study ↗
              </a>
              .
            </p>
          </section>
        </article>
      </div>
    </>
  );
}
