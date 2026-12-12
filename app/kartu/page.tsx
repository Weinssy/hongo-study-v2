import type { Metadata } from "next";
import { loadCatalogCards } from "@/lib/catalog-store";
import { THEME_LABELS, THEME_ORDER, type VocabTheme } from "@/data/vocab";
import KartuTabsClient from "./KartuTabsClient";

export const metadata: Metadata = {
  title: "Daftar Kartu: Hongo Study SRS",
  description:
    "104 hiragana, 104 katakana, dan 100 kosakata JLPT N5 lengkap dengan audio pelafalan. Terbuka tanpa login.",
};

function isTheme(value: string | undefined): value is VocabTheme {
  return value !== undefined && (THEME_ORDER as string[]).includes(value);
}

export default async function KartuPage({
  searchParams,
}: {
  searchParams: Promise<{ tema?: string }>;
}) {
  const [{ tema }, { cards }] = await Promise.all([searchParams, loadCatalogCards()]);
  const hiragana = cards.filter((c) => c.type === "kana" && c.script === "hiragana");
  const katakana = cards.filter((c) => c.type === "kana" && c.script === "katakana");
  const allVocab = cards.filter((c) => c.type === "vocab");
  const activeTheme = isTheme(tema) ? tema : null;
  const vocab = activeTheme
    ? allVocab.filter((c) => c.theme === activeTheme)
    : allVocab;

  return (
    <>
      <section className="workspace-aura aura-surface">
        <div className="workspace-aura-inner">
          <h1>Daftar Kartu</h1>
          <p className="page-lead">
            Mode tamu: semua {cards.length} kartu terbuka tanpa login dan dilengkapi
            audio pelafalan. Saring kana per kelompok atau kosakata menurut tema.
          </p>
        </div>
      </section>

      <div className="page-shell">
        <KartuTabsClient
          hiragana={hiragana}
          katakana={katakana}
          vocab={vocab}
          totalVocabCount={allVocab.length}
          activeTheme={activeTheme}
          themeOrder={THEME_ORDER}
          themeLabels={THEME_LABELS}
          initialTab={activeTheme ? "kosakata" : "semua"}
        />
      </div>
    </>
  );
}
