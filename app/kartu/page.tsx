import type { Metadata } from "next";
import { loadCatalogCards } from "@/lib/catalog-store";
import {
  KANJI_CATEGORY_LABELS,
  KANJI_CATEGORY_ORDER,
  type KanjiCategory,
} from "@/data/kanji";
import { THEME_LABELS, THEME_ORDER, type VocabTheme } from "@/data/vocab";
import KartuTabsClient from "./KartuTabsClient";

export const metadata: Metadata = {
  title: "Daftar Kartu: Hongo Study SRS",
  description:
    "104 hiragana, 104 katakana, 100 kosakata JLPT N5, dan 100 kanji N5 lengkap dengan audio pelafalan. Terbuka tanpa login.",
};

function isTheme(value: string | undefined): value is VocabTheme {
  return value !== undefined && (THEME_ORDER as string[]).includes(value);
}

function isKanjiCategory(value: string | undefined): value is KanjiCategory {
  return value !== undefined && (KANJI_CATEGORY_ORDER as string[]).includes(value);
}

export default async function KartuPage({
  searchParams,
}: {
  searchParams: Promise<{ tema?: string; kanji?: string; tab?: string }>;
}) {
  const [{ tema, kanji: kanjiParam, tab }, { cards }] = await Promise.all([
    searchParams,
    loadCatalogCards(),
  ]);
  const hiragana = cards.filter((c) => c.type === "kana" && c.script === "hiragana");
  const katakana = cards.filter((c) => c.type === "kana" && c.script === "katakana");
  const allVocab = cards.filter((c) => c.type === "vocab");
  const allKanji = cards.filter((c) => c.type === "kanji");

  const activeTheme = isTheme(tema) ? tema : null;
  const activeKanjiCategory = isKanjiCategory(kanjiParam) ? kanjiParam : null;
  const vocab = activeTheme
    ? allVocab.filter((c) => c.theme === activeTheme)
    : allVocab;
  const kanji = activeKanjiCategory
    ? allKanji.filter((c) => c.kanjiCategory === activeKanjiCategory)
    : allKanji;

  const initialTab = activeTheme
    ? "kosakata"
    : activeKanjiCategory || tab === "kanji"
      ? "kanji"
      : tab === "kana"
        ? "kana"
        : "semua";

  return (
    <>
      <section className="workspace-aura aura-surface">
        <div className="workspace-aura-inner">
          <h1>Daftar Kartu</h1>
          <p className="page-lead">
            Mode tamu: semua {cards.length} kartu terbuka tanpa login dan dilengkapi
            audio pelafalan. Saring kana, tema kosakata, atau kategori kanji.
          </p>
        </div>
      </section>

      <div className="page-shell">
        <KartuTabsClient
          hiragana={hiragana}
          katakana={katakana}
          vocab={vocab}
          totalVocabCount={allVocab.length}
          kanji={kanji}
          totalKanjiCount={allKanji.length}
          activeTheme={activeTheme}
          themeOrder={THEME_ORDER}
          themeLabels={THEME_LABELS}
          activeKanjiCategory={activeKanjiCategory}
          kanjiCategoryOrder={KANJI_CATEGORY_ORDER}
          kanjiCategoryLabels={KANJI_CATEGORY_LABELS}
          initialTab={initialTab}
        />
      </div>
    </>
  );
}
