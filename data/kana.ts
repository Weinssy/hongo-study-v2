// Dataset kana lengkap — 46 dasar (gojuuon) + 25 dakuten/handakuten + 33 youon = 104 per aksara.
// Karakter kana adalah fakta dasar bahasa (domain publik); romaji memakai
// sistem Hepburn standar. Lihat DATA.md untuk catatan sumber & lisensi.

export type KanaGroup = "dasar" | "dakuten" | "youon";

export const KANA_GROUP_ORDER: KanaGroup[] = ["dasar", "dakuten", "youon"];

export const KANA_GROUP_LABELS: Record<KanaGroup, string> = {
  dasar: "Dasar (46)",
  dakuten: "Dakuten & Handakuten (25)",
  youon: "Youon (33)",
};

export interface KanaEntry {
  char: string;
  romaji: string;
  idSuffix: string;
  group: KanaGroup;
}

type KanaRow = readonly [hiragana: string, katakana: string, romaji: string, idSuffix?: string];

const BASIC_ROWS: ReadonlyArray<KanaRow> = [
  // [hiragana, katakana, romaji] — urutan gojuuon standar (46)
  ["あ", "ア", "a"], ["い", "イ", "i"], ["う", "ウ", "u"], ["え", "エ", "e"], ["お", "オ", "o"],
  ["か", "カ", "ka"], ["き", "キ", "ki"], ["く", "ク", "ku"], ["け", "ケ", "ke"], ["こ", "コ", "ko"],
  ["さ", "サ", "sa"], ["し", "シ", "shi"], ["す", "ス", "su"], ["せ", "セ", "se"], ["そ", "ソ", "so"],
  ["た", "タ", "ta"], ["ち", "チ", "chi"], ["つ", "ツ", "tsu"], ["て", "テ", "te"], ["と", "ト", "to"],
  ["な", "ナ", "na"], ["に", "ニ", "ni"], ["ぬ", "ヌ", "nu"], ["ね", "ネ", "ne"], ["の", "ノ", "no"],
  ["は", "ハ", "ha"], ["ひ", "ヒ", "hi"], ["ふ", "フ", "fu"], ["へ", "ヘ", "he"], ["ほ", "ホ", "ho"],
  ["ま", "マ", "ma"], ["み", "ミ", "mi"], ["む", "ム", "mu"], ["め", "メ", "me"], ["も", "モ", "mo"],
  ["や", "ヤ", "ya"], ["ゆ", "ユ", "yu"], ["よ", "ヨ", "yo"],
  ["ら", "ラ", "ra"], ["り", "リ", "ri"], ["る", "ル", "ru"], ["れ", "レ", "re"], ["ろ", "ロ", "ro"],
  ["わ", "ワ", "wa"], ["を", "ヲ", "wo"], ["ん", "ン", "n"],
];

const DAKUTEN_ROWS: ReadonlyArray<KanaRow> = [
  // Dakuten & Handakuten (25). じ/ぢ dan ず/づ berbagi romaji Hepburn (ji/zu)
  // namun memakai idSuffix terpisah (di/du) agar Card.id tetap unik.
  ["が", "ガ", "ga"], ["ぎ", "ギ", "gi"], ["ぐ", "グ", "gu"], ["げ", "ゲ", "ge"], ["ご", "ゴ", "go"],
  ["ざ", "ザ", "za"], ["じ", "ジ", "ji"], ["ず", "ズ", "zu"], ["ぜ", "ゼ", "ze"], ["ぞ", "ゾ", "zo"],
  ["だ", "ダ", "da"], ["ぢ", "ヂ", "ji", "di"], ["づ", "ヅ", "zu", "du"], ["で", "デ", "de"], ["ど", "ド", "do"],
  ["ば", "バ", "ba"], ["び", "ビ", "bi"], ["ぶ", "ブ", "bu"], ["べ", "ベ", "be"], ["ぼ", "ボ", "bo"],
  ["ぱ", "パ", "pa"], ["ぴ", "ピ", "pi"], ["ぷ", "プ", "pu"], ["ぺ", "ペ", "pe"], ["ぽ", "ポ", "po"],
];

const YOUON_ROWS: ReadonlyArray<KanaRow> = [
  // Youon kombinasi (33)
  ["きゃ", "キャ", "kya"], ["きゅ", "キュ", "kyu"], ["きょ", "キョ", "kyo"],
  ["しゃ", "シャ", "sha"], ["しゅ", "シュ", "shu"], ["しょ", "ショ", "sho"],
  ["ちゃ", "チャ", "cha"], ["ちゅ", "チュ", "chu"], ["ちょ", "チョ", "cho"],
  ["にゃ", "ニャ", "nya"], ["にゅ", "ニュ", "nyu"], ["にょ", "ニョ", "nyo"],
  ["ひゃ", "ヒャ", "hya"], ["ひゅ", "ヒュ", "hyu"], ["ひょ", "ヒョ", "hyo"],
  ["みゃ", "ミャ", "mya"], ["みゅ", "ミュ", "myu"], ["みょ", "ミョ", "myo"],
  ["りゃ", "リャ", "rya"], ["りゅ", "リュ", "ryu"], ["りょ", "リョ", "ryo"],
  ["ぎゃ", "ギャ", "gya"], ["ぎゅ", "ギュ", "gyu"], ["ぎょ", "ギョ", "gyo"],
  ["じゃ", "ジャ", "ja"], ["じゅ", "ジュ", "ju"], ["じょ", "ジョ", "jo"],
  ["びゃ", "ビャ", "bya"], ["びゅ", "ビュ", "byu"], ["びょ", "ビョ", "byo"],
  ["ぴゃ", "ピャ", "pya"], ["ぴゅ", "ピュ", "pyu"], ["ぴょ", "ピョ", "pyo"],
];

function buildScript(scriptIndex: 0 | 1): {
  basic: KanaEntry[];
  dakuten: KanaEntry[];
  youon: KanaEntry[];
  all: KanaEntry[];
} {
  const toEntries = (rows: ReadonlyArray<KanaRow>, group: KanaGroup): KanaEntry[] =>
    rows.map((row) => ({
      char: row[scriptIndex],
      romaji: row[2],
      idSuffix: row[3] ?? row[2],
      group,
    }));

  const basic = toEntries(BASIC_ROWS, "dasar");
  const dakuten = toEntries(DAKUTEN_ROWS, "dakuten");
  const youon = toEntries(YOUON_ROWS, "youon");
  return { basic, dakuten, youon, all: [...basic, ...dakuten, ...youon] };
}

const HIRA = buildScript(0);
const KATA = buildScript(1);

export const HIRAGANA_BASIC: KanaEntry[] = HIRA.basic;
export const HIRAGANA_DAKUTEN: KanaEntry[] = HIRA.dakuten;
export const HIRAGANA_YOUON: KanaEntry[] = HIRA.youon;
export const HIRAGANA: KanaEntry[] = HIRA.all;

export const KATAKANA_BASIC: KanaEntry[] = KATA.basic;
export const KATAKANA_DAKUTEN: KanaEntry[] = KATA.dakuten;
export const KATAKANA_YOUON: KanaEntry[] = KATA.youon;
export const KATAKANA: KanaEntry[] = KATA.all;
