// Generator supabase/seed.sql dari dataset lokal (data/kana.ts, data/vocab.ts).
// Jalankan: node scripts/generate-seed.ts
// File hasil generate ini dijalankan di SQL Editor Supabase SETELAH migrasi
// 0001_init.sql, 0002_fase3_4.sql, 0003_v2_1_sync_and_schema.sql, dan 0004_grant_api_roles.sql.
// Jangan edit seed.sql dengan tangan; ubah dataset lalu jalankan ulang generator ini.

import { writeFileSync } from "node:fs";
import { AUDIO_MANIFEST } from "../data/audio-manifest.ts";
import { HIRAGANA, KATAKANA } from "../data/kana.ts";
import { KANJI_N4, KANJI_N5 } from "../data/kanji.ts";
import { VOCAB_N4, VOCAB_N5 } from "../data/vocab.ts";
import { resolveAudioFile } from "../lib/audio-helpers.ts";

function sqlText(value: string | null): string {
  if (value === null) return "null";
  return `'${value.replace(/'/g, "''")}'`;
}

function upsertStatements(
  type: "kana" | "vocab" | "kanji",
  front: string,
  back: string,
  romaji: string,
  example: string | null,
  exampleId: string | null,
  script: "hiragana" | "katakana" | null,
  theme: string | null,
  level: "N5" | "N4",
  audioKey: string | null,
  sortOrder: number,
): string {
  const guardScript =
    script === null ? "c.script is null" : `c.script = ${sqlText(script)}`;
  const matchScript =
    script === null ? "script is null" : `script = ${sqlText(script)}`;

  return [
    "insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)",
    `select ${sqlText(type)}, ${sqlText(front)}, ${sqlText(back)}, ${sqlText(romaji)}, ${sqlText(example)}, ${sqlText(exampleId)}, ${sqlText(script)}, ${sqlText(theme)}, ${sqlText(level)}, ${sqlText(audioKey)}, ${sortOrder}`,
    `where not exists (select 1 from public.cards c where c.type = ${sqlText(type)} and c.front = ${sqlText(front)} and ${guardScript});`,
    `update public.cards set back = ${sqlText(back)}, romaji = ${sqlText(romaji)}, example = ${sqlText(example)}, example_id = ${sqlText(exampleId)}, theme = ${sqlText(theme)}, level = ${sqlText(level)}, audio_key = coalesce(${sqlText(audioKey)}, audio_key), sort_order = ${sortOrder}`,
    `where type = ${sqlText(type)} and front = ${sqlText(front)} and ${matchScript};`,
  ].join("\n");
}

const totalCount =
  HIRAGANA.length +
  KATAKANA.length +
  VOCAB_N5.length +
  VOCAB_N4.length +
  KANJI_N5.length +
  KANJI_N4.length;
const lines: string[] = [
  "-- Hongo Study SRS: seed katalog kartu (dihasilkan oleh scripts/generate-seed.ts)",
  "-- Jalankan di Supabase SQL Editor SETELAH 0001..0004.",
  "-- Aman dijalankan berulang: insert dijaga where not exists, update hanya mem-backfill metadata tanpa mengubah cards.id.",
  `-- Isi: ${HIRAGANA.length} hiragana + ${KATAKANA.length} katakana + ${VOCAB_N5.length} kosakata N5 + ${VOCAB_N4.length} kosakata N4 + ${KANJI_N5.length} kanji N5 + ${KANJI_N4.length} kanji N4 = ${totalCount} kartu.`,
  "",
];

HIRAGANA.forEach((k, i) => {
  lines.push(
    upsertStatements(
      "kana",
      k.char,
      k.romaji,
      k.romaji,
      null,
      null,
      "hiragana",
      null,
      "N5",
      resolveAudioFile(k.char, AUDIO_MANIFEST),
      i,
    ),
  );
});
KATAKANA.forEach((k, i) => {
  lines.push(
    upsertStatements(
      "kana",
      k.char,
      k.romaji,
      k.romaji,
      null,
      null,
      "katakana",
      null,
      "N5",
      resolveAudioFile(k.char, AUDIO_MANIFEST),
      i,
    ),
  );
});
VOCAB_N5.forEach((v, i) => {
  lines.push(
    upsertStatements(
      "vocab",
      v.japanese,
      v.meaningId,
      v.romaji,
      v.example,
      v.exampleId,
      null,
      v.theme,
      "N5",
      resolveAudioFile(v.reading, AUDIO_MANIFEST),
      i,
    ),
  );
});
VOCAB_N4.forEach((v, i) => {
  lines.push(
    upsertStatements(
      "vocab",
      v.japanese,
      v.meaningId,
      v.romaji,
      v.example,
      v.exampleId,
      null,
      v.theme,
      "N4",
      resolveAudioFile(v.reading, AUDIO_MANIFEST),
      VOCAB_N5.length + i,
    ),
  );
});
KANJI_N5.forEach((k, i) => {
  lines.push(
    upsertStatements(
      "kanji",
      k.kanji,
      k.meaningId,
      k.romaji,
      k.example,
      k.exampleMeaningId,
      null,
      k.category,
      "N5",
      resolveAudioFile(k.exampleReading, AUDIO_MANIFEST),
      i,
    ),
  );
});
KANJI_N4.forEach((k, i) => {
  lines.push(
    upsertStatements(
      "kanji",
      k.kanji,
      k.meaningId,
      k.romaji,
      k.example,
      k.exampleMeaningId,
      null,
      k.category,
      "N4",
      resolveAudioFile(k.exampleReading, AUDIO_MANIFEST),
      KANJI_N5.length + i,
    ),
  );
});

lines.push("");
const out = new URL("../supabase/seed.sql", import.meta.url);
writeFileSync(out, lines.join("\n"), "utf8");
console.log(`seed.sql ditulis: ${totalCount} kartu (insert + backfill)`);
