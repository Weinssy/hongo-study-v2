// Generator supabase/seed.sql dari dataset lokal (data/kana.ts, data/vocab.ts).
// Jalankan: node scripts/generate-seed.ts
// File hasil generate ini dijalankan di SQL Editor Supabase SETELAH migrasi
// 0001_init.sql, 0002_fase3_4.sql, dan 0003_v2_1_sync_and_schema.sql.
// Jangan edit seed.sql dengan tangan; ubah dataset lalu jalankan ulang generator ini.
//
// Kenapa INSERT ... WHERE NOT EXISTS diikuti UPDATE (bukan ON CONFLICT):
// - Constraint unik 0001 adalah (type, front, script) dan script bernilai NULL
//   untuk kosakata. Postgres memperlakukan NULL tidak pernah sama pada ON CONFLICT.
// - Pasangan INSERT WHERE NOT EXISTS + UPDATE dengan pencocokan eksplisit
//   `script is null` membuat seed idempoten sekaligus mem-backfill kolom theme
//   dan level pada kartu lama TANPA mengubah UUID `cards.id`.

import { writeFileSync } from "node:fs";
import { HIRAGANA, KATAKANA } from "../data/kana.ts";
import { VOCAB_N5 } from "../data/vocab.ts";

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
    `update public.cards set back = ${sqlText(back)}, romaji = ${sqlText(romaji)}, example = ${sqlText(example)}, example_id = ${sqlText(exampleId)}, theme = ${sqlText(theme)}, level = ${sqlText(level)}, audio_key = coalesce(audio_key, ${sqlText(audioKey)}), sort_order = ${sortOrder}`,
    `where type = ${sqlText(type)} and front = ${sqlText(front)} and ${matchScript};`,
  ].join("\n");
}

const lines: string[] = [
  "-- Hongo Study SRS: seed katalog kartu (dihasilkan oleh scripts/generate-seed.ts)",
  "-- Jalankan di Supabase SQL Editor SETELAH 0001_init.sql, 0002_fase3_4.sql, dan 0003_v2_1_sync_and_schema.sql.",
  "-- Aman dijalankan berulang: insert dijaga where not exists, update hanya mem-backfill metadata tanpa mengubah cards.id.",
  "-- Isi: 46 hiragana + 46 katakana + 100 kosakata JLPT N5 = 192 kartu.",
  "",
];

HIRAGANA.forEach((k, i) => {
  lines.push(
    upsertStatements("kana", k.char, k.romaji, k.romaji, null, null, "hiragana", null, "N5", null, i),
  );
});
KATAKANA.forEach((k, i) => {
  lines.push(
    upsertStatements("kana", k.char, k.romaji, k.romaji, null, null, "katakana", null, "N5", null, i),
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
      null,
      i,
    ),
  );
});

lines.push("");
const out = new URL("../supabase/seed.sql", import.meta.url);
writeFileSync(out, lines.join("\n"), "utf8");
console.log(`seed.sql ditulis: ${HIRAGANA.length + KATAKANA.length + VOCAB_N5.length} kartu (insert + backfill)`);
