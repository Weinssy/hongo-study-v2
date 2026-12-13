import type { Metadata } from "next";
import type { ReactNode } from "react";
import { Noto_Sans_JP, Plus_Jakarta_Sans } from "next/font/google";
import Link from "next/link";
import { AuthProvider } from "@/lib/auth";
import { COMPANION_URL, SITE_NAME } from "@/lib/site";
import SiteHeader from "./components/SiteHeader";
import StudioToastHost from "./components/StudioToastHost";
import "./globals.css";

const plusJakartaSans = Plus_Jakarta_Sans({
  subsets: ["latin"],
  variable: "--font-sans",
  display: "swap",
});

const notoSansJp = Noto_Sans_JP({
  subsets: ["latin"],
  weight: ["400", "500", "700"],
  variable: "--font-jp",
  display: "swap",
});

export const metadata: Metadata = {
  title: `${SITE_NAME}: Latihan Bahasa Jepang Terjadwal`,
  description:
    "Platform latihan hafalan bahasa Jepang (208 kana lengkap, 200 kosakata N5–N4, 150 kanji N5–N4, audio pelafalan) dengan pengulangan terjadwal SM-2, kuis adaptif, dan dashboard progres — pendamping resmi portal Hongo Study.",
};

const COLOR_SCHEME_INIT = `try{var s=localStorage.getItem("hongo-color-scheme");if(s==="light"||s==="dark"){var m=document.querySelector('meta[name="color-scheme"]');if(m)m.setAttribute("content",s);}}catch(e){}`;

export default function RootLayout({ children }: { children: ReactNode }) {
  return (
    <html
      lang="id"
      className={`${plusJakartaSans.variable} ${notoSansJp.variable}`}
      suppressHydrationWarning
    >
      <head>
        <meta name="color-scheme" content="light dark" />
        <script dangerouslySetInnerHTML={{ __html: COLOR_SCHEME_INIT }} />
      </head>
      <body>
        <a href="#konten-utama" className="skip-link visually-hidden">
          Langsung ke konten utama
        </a>
        <AuthProvider>
          <SiteHeader />
          <main id="konten-utama" className="site-main" tabIndex={-1}>
            {children}
          </main>
          <footer className="site-footer">
            <div className="footer-inner">
              <span>
                {SITE_NAME} — pendamping latihan terjadwal SM-2 untuk portal Hongo Study.
              </span>
              <nav className="footer-links" aria-label="Tautan kaki halaman">
                <Link href="/kartu">Daftar kartu</Link>
                <Link href="/belajar">Sesi belajar</Link>
                <Link href="/kuis">Kuis</Link>
                <Link href="/tentang">Tentang</Link>
                <a href={COMPANION_URL} target="_blank" rel="noopener noreferrer">
                  Hongo Study (Portal &amp; Android) ↗
                </a>
              </nav>
            </div>
          </footer>
          <StudioToastHost />
        </AuthProvider>
      </body>
    </html>
  );
}
