import { HIRAGANA, KATAKANA } from "@/data/kana";
import { VOCAB_N5, type VocabTheme } from "@/data/vocab";

export type CardType = "kana" | "vocab" | "kanji";
export type KanaScript = "hiragana" | "katakana";
export type CardLevel = "N5" | "N4";

/**
 * Bentuk kartu gabungan — mencerminkan kolom tabel Supabase `cards`
 * (lihat supabase/migrations/0001_init.sql & 0003_v2_1_sync_and_schema.sql).
 */
export interface Card {
  id: string;
  type: CardType;
  front: string;
  back: string;
  romaji: string;
  example?: string;
  exampleId?: string;
  script?: KanaScript;
  theme?: VocabTheme;
  level: CardLevel;
  audioKey?: string | null;
  sortOrder: number;
}

export const HIRAGANA_CARDS: Card[] = HIRAGANA.map((k, i) => ({
  id: `kana-h-${k.romaji}`,
  type: "kana",
  front: k.char,
  back: k.romaji,
  romaji: k.romaji,
  script: "hiragana",
  level: "N5",
  audioKey: null,
  sortOrder: i,
}));

export const KATAKANA_CARDS: Card[] = KATAKANA.map((k, i) => ({
  id: `kana-k-${k.romaji}`,
  type: "kana",
  front: k.char,
  back: k.romaji,
  romaji: k.romaji,
  script: "katakana",
  level: "N5",
  audioKey: null,
  sortOrder: i,
}));

export const VOCAB_CARDS: Card[] = VOCAB_N5.map((v, i) => ({
  id: `vocab-${i + 1}`,
  type: "vocab",
  front: v.japanese,
  back: v.meaningId,
  romaji: v.romaji,
  example: v.example,
  exampleId: v.exampleId,
  theme: v.theme,
  level: "N5",
  audioKey: null,
  sortOrder: i,
}));

export function getAllCards(): Card[] {
  return [...HIRAGANA_CARDS, ...KATAKANA_CARDS, ...VOCAB_CARDS];
}
