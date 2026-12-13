// Tes audio pelafalan v2.2: helper resolusi berkas + integritas seluruh MP3 di public/audio/.
import assert from "node:assert/strict";
import { existsSync, readFileSync, statSync } from "node:fs";
import { resolve } from "node:path";
import { fileURLToPath } from "node:url";
import { VOCAB_N4, VOCAB_N5 } from "../data/vocab.ts";
import { KANJI_N4, KANJI_N5 } from "../data/kanji.ts";
import { getAllCards } from "../lib/cards.ts";
import { audioPublicPath, resolveAudioFile } from "../lib/audio-helpers.ts";

let checks = 0;
function ok(cond: boolean, msg: string) {
  assert.ok(cond, msg);
  checks++;
}
function eq<T>(actual: T, expected: T, msg: string) {
  assert.equal(actual, expected, `${msg} (dapat ${String(actual)}, mau ${String(expected)})`);
  checks++;
}

// --- Helper murni ---
{
  const sample = { "あ": "abc123.mp3", "みず": "mizu99.mp3" };
  eq(resolveAudioFile("あ", sample), "abc123.mp3", "cocokkan kunci teks langsung");
  eq(resolveAudioFile("水", sample, "mizu99.mp3"), "mizu99.mp3", "pakai fallbackKey bila teks tidak ada di manifes");
  eq(resolveAudioFile("  あ  ", sample), "abc123.mp3", "trim spasi sebelum mencocokkan");
  eq(resolveAudioFile("", sample, null), null, "string kosong tanpa fallback kembali null");
  eq(audioPublicPath("abc123.mp3"), "/audio/abc123.mp3", "path publik diawali /audio/");
  eq(audioPublicPath("/audio/abc123.mp3"), "/audio/abc123.mp3", "tidak menggandakan prefix /audio/");
}

// --- Integritas manifes & berkas MP3 ---
const manifestPath = new URL("../data/audio-manifest.json", import.meta.url);
ok(existsSync(manifestPath), "data/audio-manifest.json harus ada");
const manifest = JSON.parse(readFileSync(manifestPath, "utf8")) as Record<string, string>;

const audioDir = fileURLToPath(new URL("../public/audio", import.meta.url));
const seenFiles = new Set<string>();
let totalBytes = 0;

function checkAudioFile(fileName: string | null | undefined, label: string) {
  ok(Boolean(fileName && fileName.endsWith(".mp3")), `${label} harus memiliki nama berkas .mp3`);
  if (!fileName) return;
  const full = resolve(audioDir, fileName);
  ok(existsSync(full), `Berkas audio ${fileName} untuk ${label} harus ada di public/audio/`);
  const size = statSync(full).size;
  ok(size > 200, `Berkas audio ${fileName} terlalu kecil (${size} byte)`);
  if (!seenFiles.has(fileName)) {
    seenFiles.add(fileName);
    totalBytes += size;
  }
}

const allCards = getAllCards();
eq(allCards.length, 558, "harus menguji 558 kartu");
for (const card of allCards) {
  checkAudioFile(card.audioKey, `kartu ${card.id}`);
  const resolved = resolveAudioFile(card.reading ?? card.front, manifest, card.audioKey);
  ok(Boolean(resolved), `resolveAudioFile harus menemukan audio untuk ${card.id}`);
}

for (const v of [...VOCAB_N5, ...VOCAB_N4]) {
  const exFile = resolveAudioFile(v.example, manifest);
  checkAudioFile(exFile, `contoh kalimat '${v.japanese}'`);
}

for (const k of [...KANJI_N5, ...KANJI_N4]) {
  const exFile = resolveAudioFile(k.exampleReading, manifest);
  checkAudioFile(exFile, `contoh kata kanji '${k.kanji}' (${k.example})`);
}

ok(totalBytes > 0 && totalBytes < 5_000_000, `total ukuran audio (${totalBytes} byte) harus wajar (< 5 MB)`);

console.log(`PASS: ${checks} kelompok assertion lolos (${seenFiles.size} file MP3, ${(totalBytes / 1024 / 1024).toFixed(2)} MB)`);
