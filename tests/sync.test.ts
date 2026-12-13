// Tes logika sinkronisasi v2.1 (murni, tanpa jaringan/browser):
// clampDailyTarget, aggregateReviewEvents, mapQuizResultRows, mapDbCardRows,
// dan mergeCatalogWithFallback.
import assert from "node:assert/strict";
import {
  aggregateReviewEvents,
  clampDailyTarget,
  mapDbCardRows,
  mapQuizResultRows,
  mergeCatalogWithFallback,
} from "../lib/sync-helpers.ts";

let checks = 0;
function ok(cond: boolean, msg: string) {
  assert.ok(cond, msg);
  checks++;
}
function eq<T>(actual: T, expected: T, msg: string) {
  assert.equal(actual, expected, `${msg} (dapat ${String(actual)}, mau ${String(expected)})`);
  checks++;
}

// --- clampDailyTarget ---
eq(clampDailyTarget(10), 10, "nilai valid 10 dipertahankan");
eq(clampDailyTarget(1), 1, "batas bawah 1 valid");
eq(clampDailyTarget(100), 100, "batas atas 100 valid");
eq(clampDailyTarget(0), 1, "0 di-clamp ke 1");
eq(clampDailyTarget(-15), 1, "negatif di-clamp ke 1");
eq(clampDailyTarget(250), 100, "di atas 100 di-clamp ke 100");
eq(clampDailyTarget(14.9), 14, "pecahan dibulatkan ke bawah");
eq(clampDailyTarget("25"), 25, "string angka valid dikonversi");
eq(clampDailyTarget(null), 10, "null jatuh ke default 10");
eq(clampDailyTarget(undefined), 10, "undefined jatuh ke default 10");
eq(clampDailyTarget("abc"), 10, "string bukan angka jatuh ke default 10");
eq(clampDailyTarget(Number.NaN), 10, "NaN jatuh ke default 10");

// --- aggregateReviewEvents (murni server, lintas perangkat) ---
{
  eq(aggregateReviewEvents([]).length, 0, "array kosong menghasilkan array kosong");

  const agg = aggregateReviewEvents([
    { reviewed_on: "2026-12-12" },
    { reviewed_on: "2026-12-10" },
    { reviewed_on: "2026-12-12" },
    { reviewed_on: "2026-12-12" },
    { reviewed_on: "2026-12-11" },
    { reviewed_on: null },
    { reviewed_on: "" },
    { reviewed_on: "tidak-valid" },
  ]);
  eq(agg.length, 3, "hanya tanggal YYYY-MM-DD valid yang diagregasi");
  eq(agg[0].date, "2026-12-10", "urutan kronologis menaik");
  eq(agg[0].count, 1, "jumlah 2026-12-10 = 1");
  eq(agg[1].date, "2026-12-11", "urutan kedua 2026-12-11");
  eq(agg[1].count, 1, "jumlah 2026-12-11 = 1");
  eq(agg[2].date, "2026-12-12", "urutan ketiga 2026-12-12");
  eq(agg[2].count, 3, "semua review_events di tanggal sama dijumlahkan eksak");
}

// --- mapQuizResultRows ---
{
  const mapped = mapQuizResultRows([
    { created_at: "2026-12-12T10:00:00Z", mode: "Campuran", total: 10, correct: 8 },
    { created_at: "2026-12-11T09:00:00Z", mode: "Kosakata saja, tema Waktu", total: 10, correct: 9 },
  ]);
  eq(mapped.length, 2, "memetakan semua baris valid");
  eq(mapped[0].at, "2026-12-12T10:00:00Z", "created_at dipetakan ke at");
  eq(mapped[0].mode, "Campuran", "mode terjaga");
  eq(mapped[0].total, 10, "total terjaga");
  eq(mapped[0].correct, 8, "correct terjaga");
}

// --- mapDbCardRows & mergeCatalogWithFallback ---
{
  const localCards = [
    {
      id: "kana-h-a",
      type: "kana" as const,
      front: "あ",
      back: "a",
      romaji: "a",
      script: "hiragana" as const,
      level: "N5" as const,
      audioKey: null,
      sortOrder: 0,
    },
    {
      id: "vocab-1",
      type: "vocab" as const,
      front: "みず",
      back: "air",
      romaji: "mizu",
      theme: "makanan" as const,
      level: "N5" as const,
      audioKey: null,
      sortOrder: 0,
    },
  ];

  // 1. DB null / kosong -> fallback lokal
  const emptyRes = mergeCatalogWithFallback(null, localCards);
  eq(emptyRes.source, "local", "db null jatuh ke katalog lokal");
  eq(emptyRes.cards.length, 2, "katalog lokal utuh");

  const zeroRes = mergeCatalogWithFallback([], localCards);
  eq(zeroRes.source, "local", "db kosong jatuh ke katalog lokal");

  const partialRes = mergeCatalogWithFallback(
    [
      {
        id: "vocab-1",
        type: "vocab" as const,
        front: "みず",
        back: "air",
        romaji: "mizu",
        theme: "makanan" as const,
        level: "N5" as const,
        audioKey: null,
        sortOrder: 0,
      },
    ],
    localCards,
  );
  eq(partialRes.source, "local", "DB yang belum di-seed lengkap jatuh aman ke katalog lokal");

  // 2. DB pra-0003 (vocab tanpa theme) -> fallback lokal agar filter tema tidak rusak
  const pre0003 = mapDbCardRows(
    [
      {
        id: "uuid-1",
        type: "kana",
        front: "あ",
        back: "a",
        romaji: "a",
        example: null,
        example_id: null,
        script: "hiragana",
        theme: null,
        level: null,
        audio_key: null,
        sort_order: 0,
      },
      {
        id: "uuid-2",
        type: "vocab",
        front: "みず",
        back: "air",
        romaji: "mizu",
        example: null,
        example_id: null,
        script: null,
        theme: null,
        level: null,
        audio_key: null,
        sort_order: 0,
      },
    ],
    localCards,
  );
  const preRes = mergeCatalogWithFallback(pre0003, localCards);
  eq(preRes.source, "local", "DB tanpa kolom theme pada vocab harus fallback ke lokal");

  // 3. DB pasca-0003 dengan theme valid -> pakai Supabase & pertahankan localId map
  const post0003 = mapDbCardRows(
    [
      {
        id: "uuid-1",
        type: "kana",
        front: "あ",
        back: "a",
        romaji: "a",
        example: null,
        example_id: null,
        script: "hiragana",
        theme: null,
        level: "N5",
        audio_key: null,
        sort_order: 0,
      },
      {
        id: "uuid-2",
        type: "vocab",
        front: "みず",
        back: "air minum",
        romaji: "mizu",
        example: "みずをのみます。",
        example_id: "Minum air.",
        script: null,
        theme: "makanan",
        level: "N5",
        audio_key: "mizu.mp3",
        sort_order: 0,
      },
    ],
    localCards,
  );
  const okRes = mergeCatalogWithFallback(post0003, localCards);
  eq(okRes.source, "supabase", "DB pasca-0003 lengkap dipakai sebagai sumber katalog");
  eq(okRes.cards[1].id, "vocab-1", "id lokal tetap dipetakan dari (type, front, script)");
  eq(okRes.cards[1].theme, "makanan", "tema dibaca dari baris Supabase");
  eq(okRes.cards[1].back, "air minum", "arti dibaca dari baris Supabase");
  eq(okRes.cards[1].audioKey, "mizu.mp3", "audioKey dibaca dari baris Supabase");
  ok(okRes.cards[0].level === "N5", "level default N5 terjaga");

  // 4. Kanji dari DB pasca-0003 membawa kanjiCategory dan metadata lokal
  const localWithKanji = [
    ...localCards,
    {
      id: "kanji-1",
      type: "kanji" as const,
      front: "一",
      back: "Satu",
      romaji: "ichi",
      onyomi: "イチ",
      kunyomi: "ひと(つ)",
      example: "一人",
      exampleReading: "ひとり",
      exampleId: "satu orang",
      acceptedRomaji: ["ichi", "hitotsu"],
      kanjiCategory: "angka" as const,
      level: "N5" as const,
      audioKey: "kanji1.mp3",
      sortOrder: 0,
    },
  ];
  const dbWithKanji = mapDbCardRows(
    [
      {
        id: "uuid-1",
        type: "kana",
        front: "あ",
        back: "a",
        romaji: "a",
        example: null,
        example_id: null,
        script: "hiragana",
        theme: null,
        level: "N5",
        audio_key: null,
        sort_order: 0,
      },
      {
        id: "uuid-2",
        type: "vocab",
        front: "みず",
        back: "air",
        romaji: "mizu",
        example: null,
        example_id: null,
        script: null,
        theme: "makanan",
        level: "N5",
        audio_key: null,
        sort_order: 0,
      },
      {
        id: "uuid-3",
        type: "kanji",
        front: "一",
        back: "Satu",
        romaji: "ichi",
        example: "一人",
        example_id: "satu orang",
        script: null,
        theme: "angka",
        level: "N5",
        audio_key: "kanji1.mp3",
        sort_order: 0,
      },
    ],
    localWithKanji,
  );
  const kanjiRes = mergeCatalogWithFallback(dbWithKanji, localWithKanji);
  eq(kanjiRes.source, "supabase", "katalog DB berisi kanji & vocab bertema diterima");
  eq(kanjiRes.cards[2].id, "kanji-1", "kanji id lokal dipetakan");
  eq(kanjiRes.cards[2].kanjiCategory, "angka", "kategori kanji dibaca dari theme DB");
  eq(kanjiRes.cards[2].onyomi, "イチ", "onyomi kanji dipasangkan dari metadata lokal");

  // 5. Level N4 dari DB dipertahankan
  const n4Mapped = mapDbCardRows(
    [
      {
        id: "uuid-n4",
        type: "vocab",
        front: "準備",
        back: "persiapan",
        romaji: "junbi",
        example: "旅行の準備をします。",
        example_id: "Saya menyiapkan perjalanan.",
        script: null,
        theme: "kegiatan",
        level: "N4",
        audio_key: "junbi.mp3",
        sort_order: 0,
      },
    ],
    localWithKanji,
  );
  eq(n4Mapped[0].level, "N4", "level N4 dipertahankan dari DB");
}

console.log(`PASS: ${checks} kelompok assertion lolos (sinkronisasi v2.1)`);
