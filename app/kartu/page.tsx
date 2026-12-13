import type { Metadata } from "next";
import { loadCatalogCards } from "@/lib/catalog-store";
import type { CardLevel } from "@/lib/cards";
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
    "208 kana lengkap, 200 kosakata JLPT N5–N4, dan 150 kanji N5–N4 lengkap dengan audio pelafalan. Terbuka tanpa login.",
};

function isTheme(value: string | undefined): value is VocabTheme {
  return value !== undefined && (THEME_ORDER as string[]).includes(value);
}

function isKanjiCategory(value: string | undefined): value is KanjiCategory {
  return value !== undefined && (KANJI_CATEGORY_ORDER as string[]).includes(value);
}

function isLevel(value: string | undefined): value is CardLevel {
  return value === "N5" || value === "N4";
}

export default async function KartuPage({
  searchParams,
}: {
  searchParams: Promise<{ tema?: string; kanji?: string; tab?: string; level?: string }>;
}) {
  const [{ tema, kanji: kanjiParam, tab, level: levelParam }, { cards }] = await Promise.all([
    searchParams,
    loadCatalogCards(),
  ]);

  const activeLevel = isLevel(levelParam) ? levelParam : null;
  const levelFiltered = activeLevel ? cards.filter((c) => c.level === activeLevel) : cards;

  const hiragana = levelFiltered.filter((c) => c.type === "kana" && c.script === "hiragana");
  const katakana = levelFiltered.filter((c) => c.type === "kana" && c.script === "katakana");
  const allVocab = levelFiltered.filter((c) => c.type === "vocab");
  const allKanji = levelFiltered.filter((c) => c.type === "kanji");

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
            Mode tamu: seluruh {cards.length} kartu (JLPT N5–N4) terbuka tanpa login
            dan dilengkapi audio pelafalan. Saring menurut level JLPT, kana, tema
            kosakata, atau kategori kanji.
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
          activeLevel={activeLevel}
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
