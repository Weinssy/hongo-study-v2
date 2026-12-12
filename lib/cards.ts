import { AUDIO_MANIFEST } from "../data/audio-manifest.ts";
import { HIRAGANA, KATAKANA, type KanaGroup } from "../data/kana.ts";
import { VOCAB_N5, type VocabTheme } from "../data/vocab.ts";
import { resolveAudioFile } from "./audio-helpers.ts";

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
  reading?: string;
  example?: string;
  exampleId?: string;
  script?: KanaScript;
  kanaGroup?: KanaGroup;
  theme?: VocabTheme;
  level: CardLevel;
  audioKey?: string | null;
  sortOrder: number;
}

export const HIRAGANA_CARDS: Card[] = HIRAGANA.map((k, i) => ({
  id: `kana-h-${k.idSuffix}`,
  type: "kana",
  front: k.char,
  back: k.romaji,
  romaji: k.romaji,
  reading: k.char,
  script: "hiragana",
  kanaGroup: k.group,
  level: "N5",
  audioKey: resolveAudioFile(k.char, AUDIO_MANIFEST),
  sortOrder: i,
}));

export const KATAKANA_CARDS: Card[] = KATAKANA.map((k, i) => ({
  id: `kana-k-${k.idSuffix}`,
  type: "kana",
  front: k.char,
  back: k.romaji,
  romaji: k.romaji,
  reading: k.char,
  script: "katakana",
  kanaGroup: k.group,
  level: "N5",
  audioKey: resolveAudioFile(k.char, AUDIO_MANIFEST),
  sortOrder: i,
}));

export const VOCAB_CARDS: Card[] = VOCAB_N5.map((v, i) => ({
  id: `vocab-${i + 1}`,
  type: "vocab",
  front: v.japanese,
  back: v.meaningId,
  romaji: v.romaji,
  reading: v.reading,
  example: v.example,
  exampleId: v.exampleId,
  theme: v.theme,
  level: "N5",
  audioKey: resolveAudioFile(v.reading, AUDIO_MANIFEST),
  sortOrder: i,
}));

export function getAllCards(): Card[] {
  return [...HIRAGANA_CARDS, ...KATAKANA_CARDS, ...VOCAB_CARDS];
}
