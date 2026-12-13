// Generator bundel audio MP3 (public/audio/*.mp3) + data/audio-manifest.json.
// Jalankan: node scripts/generate-audio.ts
// 1. Menyalin klip identik yang sudah tersedia dari ../Hongo Study/public/audio/
// 2. Menghasilkan klip yang kurang via scripts/generate-audio.py (edge_tts + ffmpeg)
// 3. Menulis data/audio-manifest.json dengan kunci untuk kana, kosakata, dan contoh kalimat.

import { createHash } from "node:crypto";
import { spawnSync } from "node:child_process";
import {
  copyFileSync,
  existsSync,
  mkdirSync,
  readFileSync,
  rmSync,
  statSync,
  writeFileSync,
} from "node:fs";
import { resolve } from "node:path";
import { HIRAGANA, KATAKANA } from "../data/kana.ts";
import { KANJI_N4, KANJI_N5 } from "../data/kanji.ts";
import { VOCAB_N4, VOCAB_N5 } from "../data/vocab.ts";

const ROOT = resolve(import.meta.dirname, "..");
const AUDIO_DIR = resolve(ROOT, "public/audio");
const MANIFEST_PATH = resolve(ROOT, "data/audio-manifest.json");
const MANIFEST_TS_PATH = resolve(ROOT, "data/audio-manifest.ts");
const V1_ROOT = resolve(ROOT, "../Hongo Study");
const V1_MANIFEST_PATH = resolve(V1_ROOT, "src/js/data/audio-manifest.json");
const V1_AUDIO_DIR = resolve(V1_ROOT, "public/audio");

function hashFileName(text: string): string {
  const hex = createHash("sha1").update(text, "utf8").digest("hex").slice(0, 10);
  return `${hex}.mp3`;
}

// Untuk kana 'は' dan 'へ', pakai katakana 'ハ'/'ヘ' sebagai input TTS agar
// mesin TTS tidak salah membacanya sebagai partikel ('wa'/'e').
const KANA_TTS_OVERRIDE: Record<string, string> = {
  "は": "ハ",
  "へ": "ヘ",
};

const v1Manifest: Record<string, string> = existsSync(V1_MANIFEST_PATH)
  ? (JSON.parse(readFileSync(V1_MANIFEST_PATH, "utf8")) as Record<string, string>)
  : {};

mkdirSync(AUDIO_DIR, { recursive: true });

const targetsByFile = new Map<string, { ttsText: string; v1File?: string }>();
const manifest: Record<string, string> = {};

function registerClip(
  ttsText: string,
  manifestKeys: string[],
  preferredV1Keys: string[] = [],
) {
  let fileName: string | undefined;
  let v1File: string | undefined;
  for (const k of preferredV1Keys) {
    const candidate = v1Manifest[k];
    if (candidate && existsSync(resolve(V1_AUDIO_DIR, candidate))) {
      fileName = candidate;
      v1File = candidate;
      break;
    }
  }
  if (!fileName) {
    fileName = hashFileName(ttsText);
  }
  if (!targetsByFile.has(fileName)) {
    targetsByFile.set(fileName, { ttsText, v1File });
  }
  for (const key of manifestKeys) {
    if (key) manifest[key] = fileName;
  }
}

// 1. 104 bunyi kana (hiragana + katakana berbagi satu klip per silabel)
HIRAGANA.forEach((h, i) => {
  const k = KATAKANA[i];
  const ttsText = KANA_TTS_OVERRIDE[h.char] ?? h.char;
  registerClip(ttsText, [h.char, k.char], [h.char, k.char]);
});

// 2. 200 kosakata N5 & N4 (pakai katakana asli untuk kata serapan atau reading kana) + contoh kalimat
for (const v of [...VOCAB_N5, ...VOCAB_N4]) {
  const ttsWord = /^[\u30A0-\u30FFー]+$/.test(v.japanese) ? v.japanese : v.reading;
  registerClip(ttsWord, [v.reading, v.japanese], [v.reading, v.japanese]);
  registerClip(v.example, [v.example], [v.example]);
}

// 3. 150 contoh kata majemuk Kanji N5 & N4 (memakai bacaan kana & kata majemuknya)
for (const k of [...KANJI_N5, ...KANJI_N4]) {
  registerClip(
    k.exampleReading,
    [k.exampleReading, k.example],
    [k.exampleReading, k.example],
  );
}

let copiedFromV1 = 0;
const missingTargets: Array<{ ttsText: string; fileName: string }> = [];

for (const [fileName, info] of targetsByFile.entries()) {
  const dest = resolve(AUDIO_DIR, fileName);
  if (existsSync(dest) && statSync(dest).size > 200) continue;
  if (info.v1File) {
    const src = resolve(V1_AUDIO_DIR, info.v1File);
    if (existsSync(src) && statSync(src).size > 200) {
      copyFileSync(src, dest);
      copiedFromV1++;
      continue;
    }
  }
  missingTargets.push({ ttsText: info.ttsText, fileName });
}

console.log(
  `Target unik: ${targetsByFile.size} klip (${copiedFromV1} disalin dari v1, ${missingTargets.length} perlu dibuat).`,
);

if (missingTargets.length > 0) {
  const tmpTargets = resolve(ROOT, "scripts/.audio-targets.tmp.json");
  writeFileSync(tmpTargets, JSON.stringify(missingTargets), "utf8");
  const res = spawnSync(
    "python",
    [resolve(ROOT, "scripts/generate-audio.py"), tmpTargets, AUDIO_DIR],
    { stdio: "inherit" },
  );
  rmSync(tmpTargets, { force: true });
  if (res.status !== 0) {
    process.exit(res.status ?? 1);
  }
}

const sortedManifest = Object.fromEntries(
  Object.entries(manifest).sort(([a], [b]) => a.localeCompare(b)),
);
writeFileSync(MANIFEST_PATH, JSON.stringify(sortedManifest, null, 2) + "\n", "utf8");
writeFileSync(
  MANIFEST_TS_PATH,
  `// Dihasilkan otomatis oleh scripts/generate-audio.ts — jangan edit manual.\nexport const AUDIO_MANIFEST: Readonly<Record<string, string>> = ${JSON.stringify(sortedManifest, null, 2)};\n`,
  "utf8",
);
console.log(
  `Selesai: ${Object.keys(sortedManifest).length} kunci ditulis ke data/audio-manifest.json dan data/audio-manifest.ts.`,
);
