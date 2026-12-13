// Tes migrasi 0003 dan integritas seed v2.1 — memastikan skema siap kanji/level/audio,
// profiles.daily_goal tersedia, dan seed mem-backfill metadata tanpa mengubah cards.id.
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { HIRAGANA, KATAKANA } from "../data/kana.ts";
import { KANJI_N4, KANJI_N5 } from "../data/kanji.ts";
import { VOCAB_N4, VOCAB_N5 } from "../data/vocab.ts";

let checks = 0;
function ok(cond: boolean, msg: string) {
  assert.ok(cond, msg);
  checks++;
}

const migrationPath = new URL("../supabase/migrations/0003_v2_1_sync_and_schema.sql", import.meta.url);
const migrationSql = readFileSync(migrationPath, "utf8");

// --- 0003: kolom cards siap tema, level, audio_key nullable, dan tipe kanji ---
ok(/add column if not exists theme text/i.test(migrationSql), "0003 harus menambah kolom cards.theme");
ok(
  /add column if not exists level text not null default 'N5'/i.test(migrationSql),
  "0003 harus menambah kolom cards.level default 'N5'",
);
ok(/check\s*\(\s*level in \('N5',\s*'N4'\)\s*\)/i.test(migrationSql), "0003 harus membatasi level ke N5/N4");
ok(/add column if not exists audio_key text/i.test(migrationSql), "0003 harus menambah kolom cards.audio_key nullable");
ok(!/audio_key text not null/i.test(migrationSql), "audio_key harus nullable agar dek lama tidak pecah");
ok(
  /check\s*\(\s*type in \('kana',\s*'vocab',\s*'kanji'\)\s*\)/i.test(migrationSql),
  "0003 harus memperluas check cards.type agar menerima 'kanji'",
);

// --- 0003: kolom profiles.daily_goal + trigger handle_new_user mendukung Google OAuth ---
ok(
  /add column if not exists daily_goal int not null default 10/i.test(migrationSql),
  "0003 harus menambah kolom profiles.daily_goal default 10",
);
ok(/daily_goal between 1 and 100/i.test(migrationSql), "daily_goal harus dibatasi 1..100");
ok(/full_name/i.test(migrationSql), "handle_new_user harus mendukung metadata full_name dari Google OAuth");

// --- 0003: tidak pernah menghapus/mengganti tabel cards atau mengubah id ---
ok(!/drop table/i.test(migrationSql), "0003 tidak boleh men-drop tabel apa pun");
ok(!/set\s+id\s*=/i.test(migrationSql), "0003 tidak boleh mengubah cards.id");

// --- seed.sql: idempoten (INSERT + UPDATE backfill tanpa menyentuh id) ---
const seedPath = new URL("../supabase/seed.sql", import.meta.url);
const seedSql = readFileSync(seedPath, "utf8");
const expectedTotal =
  HIRAGANA.length +
  KATAKANA.length +
  VOCAB_N5.length +
  VOCAB_N4.length +
  KANJI_N5.length +
  KANJI_N4.length;

const insertMatches = seedSql.match(/^insert into public\.cards\b/gim) ?? [];
const updateMatches = seedSql.match(/^update public\.cards\b/gim) ?? [];
ok(
  insertMatches.length === expectedTotal,
  `seed.sql harus punya ${expectedTotal} insert, dapat ${insertMatches.length}`,
);
ok(
  updateMatches.length === expectedTotal,
  `seed.sql harus punya ${expectedTotal} update backfill, dapat ${updateMatches.length}`,
);
ok(/insert into public\.cards \(type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order\)/i.test(seedSql), "insert seed harus menyertakan theme, level, audio_key");
ok(/\.mp3'/i.test(seedSql), "seed.sql harus mengisi audio_key (.mp3) pada v2.2");
ok(!/set\s+id\s*=/i.test(seedSql), "seed.sql tidak boleh mengubah cards.id");

// Pastikan seluruh tema kosakata muncul di seed.sql
for (const v of [...VOCAB_N5, ...VOCAB_N4]) {
  const escapedFront = v.japanese.replace(/'/g, "''");
  ok(
    seedSql.includes(`'${escapedFront}'`) && seedSql.includes(`theme = '${v.theme}'`),
    `seed.sql harus mengisi theme '${v.theme}' untuk '${v.japanese}'`,
  );
}

for (const k of [...KANJI_N5, ...KANJI_N4]) {
  ok(
    seedSql.includes(`'${k.kanji}'`) && seedSql.includes(`theme = '${k.category}'`),
    `seed.sql harus mengisi theme '${k.category}' untuk kanji '${k.kanji}'`,
  );
}

const n4UpdateMatches = seedSql.match(/level = 'N4'/g) ?? [];
ok(
  n4UpdateMatches.length === VOCAB_N4.length + KANJI_N4.length,
  `seed.sql harus memiliki ${VOCAB_N4.length + KANJI_N4.length} backfill level N4, dapat ${n4UpdateMatches.length}`,
);

// --- 0004: grant eksplisit role Data API agar project baru tidak kena 42501 ---
const grantPath = new URL("../supabase/migrations/0004_grant_api_roles.sql", import.meta.url);
const grantSql = readFileSync(grantPath, "utf8");
ok(/grant select on public\.cards to anon,\s*authenticated/i.test(grantSql), "0004 harus memberi SELECT cards ke anon & authenticated");
ok(/grant select, insert, update, delete on public\.profiles to authenticated/i.test(grantSql), "0004 harus memberi akses profiles ke authenticated");
ok(/grant select, insert, update, delete on public\.user_card_progress to authenticated/i.test(grantSql), "0004 harus memberi akses user_card_progress ke authenticated");
ok(/grant select, insert, update, delete on public\.review_events to authenticated/i.test(grantSql), "0004 harus memberi akses review_events ke authenticated");
ok(/grant select, insert, update, delete on public\.quiz_results to authenticated/i.test(grantSql), "0004 harus memberi akses quiz_results ke authenticated");
ok(!/to anon\b/i.test(grantSql.replace(/grant usage on schema public to anon, authenticated;/i, "").replace(/grant select on public\.cards to anon, authenticated;/i, "")), "tabel pengguna tidak boleh di-grant ke anon");

console.log(`PASS: ${checks} kelompok assertion lolos (migrasi 0003, 0004 + seed idempoten)`);
