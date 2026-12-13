// Tes integritas dataset v2.2 — logika data murni, tanpa framework.
// Jalankan: npm test  (Node >= 22, type stripping bawaan)
import assert from "node:assert/strict";
import {
  HIRAGANA,
  HIRAGANA_BASIC,
  HIRAGANA_DAKUTEN,
  HIRAGANA_YOUON,
  KATAKANA,
  KATAKANA_BASIC,
  KATAKANA_DAKUTEN,
  KATAKANA_YOUON,
} from "../data/kana.ts";
import { THEME_ORDER, VOCAB_N4, VOCAB_N5 } from "../data/vocab.ts";
import { KANJI_CATEGORY_ORDER, KANJI_N4, KANJI_N5 } from "../data/kanji.ts";
import {
  getAllCards,
  KANJI_CARDS,
  KANJI_N4_CARDS,
  VOCAB_CARDS,
  VOCAB_N4_CARDS,
} from "../lib/cards.ts";

let checks = 0;
function ok(cond: boolean, msg: string) {
  assert.ok(cond, msg);
  checks++;
}

// --- Kana: 46 dasar + 25 dakuten/handakuten + 33 youon = 104 per aksara ---
ok(HIRAGANA_BASIC.length === 46, `hiragana dasar harus 46, dapat ${HIRAGANA_BASIC.length}`);
ok(HIRAGANA_DAKUTEN.length === 25, `hiragana dakuten harus 25, dapat ${HIRAGANA_DAKUTEN.length}`);
ok(HIRAGANA_YOUON.length === 33, `hiragana youon harus 33, dapat ${HIRAGANA_YOUON.length}`);
ok(HIRAGANA.length === 104, `total hiragana harus 104, dapat ${HIRAGANA.length}`);

ok(KATAKANA_BASIC.length === 46, `katakana dasar harus 46, dapat ${KATAKANA_BASIC.length}`);
ok(KATAKANA_DAKUTEN.length === 25, `katakana dakuten harus 25, dapat ${KATAKANA_DAKUTEN.length}`);
ok(KATAKANA_YOUON.length === 33, `katakana youon harus 33, dapat ${KATAKANA_YOUON.length}`);
ok(KATAKANA.length === 104, `total katakana harus 104, dapat ${KATAKANA.length}`);

// --- Kana: tidak ada karakter duplikat di tiap set ---
ok(
  new Set(HIRAGANA.map((k) => k.char)).size === 104,
  "ada karakter hiragana duplikat",
);
ok(
  new Set(KATAKANA.map((k) => k.char)).size === 104,
  "ada karakter katakana duplikat",
);

// --- Kana: romaji hiragana dan katakana sejajar urutannya ---
ok(
  HIRAGANA.every((k, i) => KATAKANA[i].romaji === k.romaji && KATAKANA[i].group === k.group),
  "urutan romaji/grup hiragana dan katakana tidak sejajar",
);

// --- Kana: semua kolom terisi ---
ok(
  HIRAGANA.concat(KATAKANA).every(
    (k) => k.char.length > 0 && k.romaji.length > 0 && k.idSuffix.length > 0,
  ),
  "ada entri kana dengan kolom kosong",
);

// --- Kana: jangkar urutan gojuuon dasar tetap utuh (tidak menggeser index 0..45) ---
ok(HIRAGANA[0].char === "あ" && HIRAGANA[0].romaji === "a", "hiragana[0] harus あ/a");
ok(HIRAGANA[45].char === "ん" && HIRAGANA[45].romaji === "n", "hiragana[45] harus ん/n");
ok(KATAKANA[0].char === "ア" && KATAKANA[45].char === "ン", "katakana dasar harus mulai ア dan berakhir ン");

// --- Kartu gabungan: 558 unik tanpa tabrakan id (208 kana + 200 vocab + 150 kanji) ---
const allCards = getAllCards();
ok(allCards.length === 558, `total kartu harus 558, dapat ${allCards.length}`);
ok(new Set(allCards.map((c) => c.id)).size === 558, "ada Card.id yang bertabrakan");
ok(allCards.some((c) => c.id === "kana-h-a") && allCards.some((c) => c.id === "kana-k-n"), "ID kartu dasar lama harus tetap utuh");
ok(allCards.some((c) => c.id === "vocab-1") && allCards.some((c) => c.id === "kanji-1"), "ID vocab/kanji lama harus tetap utuh");
ok(VOCAB_CARDS.length === 150, `VOCAB_CARDS N5 harus 150, dapat ${VOCAB_CARDS.length}`);
ok(VOCAB_N4_CARDS.length === 50, `VOCAB_N4_CARDS harus 50, dapat ${VOCAB_N4_CARDS.length}`);
ok(KANJI_CARDS.length === 100, `KANJI_CARDS N5 harus 100, dapat ${KANJI_CARDS.length}`);
ok(KANJI_N4_CARDS.length === 50, `KANJI_N4_CARDS harus 50, dapat ${KANJI_N4_CARDS.length}`);
ok(
  VOCAB_N4_CARDS.every((c) => c.id.startsWith("vocab-n4-") && c.level === "N4"),
  "VOCAB_N4_CARDS harus ber-ID vocab-n4-* dan level N4",
);
ok(
  KANJI_N4_CARDS.every((c) => c.id.startsWith("kanji-n4-") && c.level === "N4"),
  "KANJI_N4_CARDS harus ber-ID kanji-n4-* dan level N4",
);

const jiCards = allCards.filter((c) => c.type === "kana" && c.script === "hiragana" && c.romaji === "ji");
ok(jiCards.length === 2 && new Set(jiCards.map((c) => c.id)).size === 2, "じ dan ぢ harus sama romaji 'ji' tapi ID berbeda");

const zuCards = allCards.filter((c) => c.type === "kana" && c.script === "hiragana" && c.romaji === "zu");
ok(zuCards.length === 2 && new Set(zuCards.map((c) => c.id)).size === 2, "ず dan づ harus sama romaji 'zu' tapi ID berbeda");

// --- Kosakata: 150 N5 + 50 N4 = 200 unik, semua tema terisi di kedua level ---
ok(VOCAB_N5.length === 150, `kosakata N5 harus 150, dapat ${VOCAB_N5.length}`);
ok(VOCAB_N4.length === 50, `kosakata N4 harus 50, dapat ${VOCAB_N4.length}`);

const allVocabEntries = [...VOCAB_N5, ...VOCAB_N4];
ok(
  new Set(allVocabEntries.map((v) => v.japanese)).size === 200,
  "ada kosakata japanese duplikat di antara N5 dan N4",
);
ok(
  THEME_ORDER.every((t) => VOCAB_N5.some((v) => v.theme === t)),
  "setiap tema harus terisi di VOCAB_N5",
);
ok(
  THEME_ORDER.every((t) => VOCAB_N4.some((v) => v.theme === t)),
  "setiap tema harus terisi di VOCAB_N4",
);

ok(
  allVocabEntries.every(
    (v) =>
      v.japanese.length > 0 &&
      v.reading.length > 0 &&
      v.romaji.length > 0 &&
      v.meaningId.length > 0 &&
      v.example.length > 0 &&
      v.exampleId.length > 0,
  ),
  "ada entri kosakata dengan kolom kosong",
);

ok(
  allVocabEntries.every((v) => /^[a-z']+$/.test(v.romaji)),
  "ada romaji kosakata dengan karakter tak terduga",
);

// --- Kanji: 100 N5 + 50 N4 = 150 unik, 7 kategori terisi di kedua level ---
ok(KANJI_N5.length === 100, `kanji N5 harus 100, dapat ${KANJI_N5.length}`);
ok(KANJI_N4.length === 50, `kanji N4 harus 50, dapat ${KANJI_N4.length}`);
const allKanjiEntries = [...KANJI_N5, ...KANJI_N4];
ok(new Set(allKanjiEntries.map((k) => k.kanji)).size === 150, "ada karakter kanji duplikat di antara N5 dan N4");
ok(KANJI_CATEGORY_ORDER.length === 7, "harus ada 7 kategori kanji");
ok(
  KANJI_CATEGORY_ORDER.every((cat) => KANJI_N4.some((k) => k.category === cat)),
  "setiap kategori kanji harus terisi di KANJI_N4",
);
{
  const validCats = new Set<string>(KANJI_CATEGORY_ORDER);
  const seenCats = new Set<string>();
  for (const k of allKanjiEntries) {
    ok(validCats.has(k.category), `kategori kanji tidak dikenal: ${k.category}`);
    seenCats.add(k.category);
    ok(
      k.kanji.length > 0 &&
        k.onyomi.length > 0 &&
        k.kunyomi.length > 0 &&
        k.meaningId.length > 0 &&
        k.example.length > 0 &&
        k.exampleReading.length > 0 &&
        k.exampleMeaningId.length > 0,
      `kolom wajib kanji '${k.kanji}' kosong`,
    );
    ok(/^[a-z]+$/.test(k.romaji), `romaji kanji '${k.kanji}' tidak valid: '${k.romaji}'`);
    ok(
      k.acceptedRomaji.length >= 1 && k.acceptedRomaji.every((r) => /^[a-z]+$/.test(r)),
      `acceptedRomaji kanji '${k.kanji}' tidak valid: ${k.acceptedRomaji.join(",")}`,
    );
    ok(
      k.acceptedRomaji.includes(k.romaji),
      `acceptedRomaji kanji '${k.kanji}' harus memuat romaji utama '${k.romaji}'`,
    );
  }
  ok(seenCats.size === 7, "semua 7 kategori kanji harus terisi");
}

console.log(`PASS — ${checks} kelompok assertion lolos (kana 104+104, kosakata 150+50, kanji 100+50)`);
