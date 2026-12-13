// Fungsi murni untuk sinkronisasi v2.1 (tanpa dependensi browser/jaringan)
// agar dapat diuji langsung di Node.

import { KANJI_CATEGORY_ORDER, type KanjiCategory } from "../data/kanji.ts";
import { THEME_ORDER, type VocabTheme } from "../data/vocab.ts";
import type { Card, CardLevel, CardType, KanaScript } from "./cards.ts";
import type { ActivityEntry, QuizHistoryEntry } from "./local-store.ts";

const DEFAULT_TARGET = 10;
const ISO_DATE_RE = /^\d{4}-\d{2}-\d{2}$/;
const VALID_THEMES = new Set<string>(THEME_ORDER);
const VALID_KANJI_CATEGORIES = new Set<string>(KANJI_CATEGORY_ORDER);

export interface DbCardRow {
  id: string;
  type: string;
  front: string;
  back: string;
  romaji: string | null;
  example: string | null;
  example_id: string | null;
  script: string | null;
  theme?: string | null;
  level?: string | null;
  audio_key?: string | null;
  sort_order: number | null;
}

export interface DbQuizResultRow {
  created_at: string;
  mode: string;
  total: number;
  correct: number;
}

export function clampDailyTarget(value: unknown): number {
  if (value === null || value === undefined || value === "") {
    return DEFAULT_TARGET;
  }
  const n = typeof value === "number" ? value : Number(value);
  if (!Number.isFinite(n)) return DEFAULT_TARGET;
  return Math.min(100, Math.max(1, Math.floor(n)));
}

export function aggregateReviewEvents(
  rows: Array<{ reviewed_on?: string | null }>,
): ActivityEntry[] {
  const byDate = new Map<string, number>();
  for (const row of rows) {
    const date = row.reviewed_on;
    if (!date || !ISO_DATE_RE.test(date)) continue;
    byDate.set(date, (byDate.get(date) ?? 0) + 1);
  }
  return [...byDate.entries()]
    .map(([date, count]) => ({ date, count }))
    .sort((a, b) => a.date.localeCompare(b.date));
}

export function mapQuizResultRows(rows: DbQuizResultRow[]): QuizHistoryEntry[] {
  const result: QuizHistoryEntry[] = [];
  for (const row of rows) {
    if (!row.created_at || typeof row.mode !== "string") continue;
    result.push({
      at: row.created_at,
      mode: row.mode,
      total: Number.isFinite(row.total) ? Math.max(0, Math.floor(row.total)) : 0,
      correct: Number.isFinite(row.correct) ? Math.max(0, Math.floor(row.correct)) : 0,
    });
  }
  return result;
}

function cardLookupKey(type: string, front: string, script: string | null | undefined): string {
  return `${type}|${script ?? ""}|${front}`;
}

function isCardType(value: string): value is CardType {
  return value === "kana" || value === "vocab" || value === "kanji";
}

function isKanaScript(value: string | null): value is KanaScript {
  return value === "hiragana" || value === "katakana";
}

function isCardLevel(value: string | null | undefined): value is CardLevel {
  return value === "N5" || value === "N4";
}

function toVocabTheme(value: string | null | undefined): VocabTheme | undefined {
  return value && VALID_THEMES.has(value) ? (value as VocabTheme) : undefined;
}

function toKanjiCategory(value: string | null | undefined): KanjiCategory | undefined {
  return value && VALID_KANJI_CATEGORIES.has(value) ? (value as KanjiCategory) : undefined;
}

export function mapDbCardRows(rows: DbCardRow[], localCards: Card[]): Card[] {
  const localByKey = new Map<string, Card>();
  for (const card of localCards) {
    localByKey.set(cardLookupKey(card.type, card.front, card.script ?? null), card);
  }

  const mapped: Card[] = [];
  for (const row of rows) {
    if (!isCardType(row.type)) continue;
    const script = isKanaScript(row.script) ? row.script : undefined;
    const localCard = localByKey.get(cardLookupKey(row.type, row.front, script ?? null));
    mapped.push({
      id: localCard?.id ?? row.id,
      type: row.type,
      front: row.front,
      back: row.back,
      romaji: row.romaji ?? "",
      reading: localCard?.reading,
      onyomi: localCard?.onyomi,
      kunyomi: localCard?.kunyomi,
      example: row.example ?? undefined,
      exampleReading: localCard?.exampleReading,
      exampleId: row.example_id ?? undefined,
      acceptedRomaji: localCard?.acceptedRomaji,
      script,
      kanaGroup: localCard?.kanaGroup,
      theme: row.type === "vocab" ? toVocabTheme(row.theme) : undefined,
      kanjiCategory:
        row.type === "kanji"
          ? (toKanjiCategory(row.theme) ?? localCard?.kanjiCategory)
          : undefined,
      level: isCardLevel(row.level) ? row.level : "N5",
      audioKey: row.audio_key ?? localCard?.audioKey ?? null,
      sortOrder: typeof row.sort_order === "number" ? row.sort_order : 0,
    });
  }
  return mapped.sort((a, b) => a.sortOrder - b.sortOrder);
}

/**
 * Memakai katalog dari Supabase hanya bila seluruh kartu terisi dan kartu
 * kosakata/kanji sudah memiliki metadata `theme` (pasca-migrasi 0003 + seed).
 * Jika DB kosong, parsial, atau masih pra-0003, jatuh aman ke katalog lokal.
 */
export function mergeCatalogWithFallback(
  dbCards: Card[] | null,
  localCards: Card[],
): { cards: Card[]; source: "supabase" | "local" } {
  if (!dbCards || dbCards.length < localCards.length) {
    return { cards: localCards, source: "local" };
  }
  const dbVocab = dbCards.filter((c) => c.type === "vocab");
  const hasAnyThemedVocab = dbVocab.length > 0 && dbVocab.every((c) => Boolean(c.theme));
  if (!hasAnyThemedVocab) {
    return { cards: localCards, source: "local" };
  }
  if (localCards.some((c) => c.type === "kanji")) {
    const dbKanji = dbCards.filter((c) => c.type === "kanji");
    if (dbKanji.length === 0 || !dbKanji.every((c) => Boolean(c.kanjiCategory))) {
      return { cards: localCards, source: "local" };
    }
  }
  return { cards: dbCards, source: "supabase" };
}
