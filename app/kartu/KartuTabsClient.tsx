"use client";

import { useMemo, useState } from "react";
import Link from "next/link";
import type { Card, CardLevel } from "@/lib/cards";
import { KANA_GROUP_LABELS, KANA_GROUP_ORDER, type KanaGroup } from "@/data/kana";
import type { KanjiCategory } from "@/data/kanji";
import type { VocabTheme } from "@/data/vocab";
import { playJapaneseAudio } from "@/lib/audio";
import AudioButton from "@/app/components/AudioButton";
import { StudioTabs } from "@/app/components/StudioControls";

type CardTab = "semua" | "kana" | "kosakata" | "kanji";

function buildKartuHref(opts: {
  level?: CardLevel | null;
  tema?: VocabTheme | null;
  kanji?: KanjiCategory | null;
  tab?: CardTab;
}): string {
  const params = new URLSearchParams();
  if (opts.level) params.set("level", opts.level);
  if (opts.tema) params.set("tema", opts.tema);
  if (opts.kanji) params.set("kanji", opts.kanji);
  if (opts.tab && opts.tab !== "semua" && !opts.tema && !opts.kanji) {
    params.set("tab", opts.tab);
  }
  const qs = params.toString();
  return qs ? `/kartu?${qs}` : "/kartu";
}

function KanaCellButton({ card }: { card: Card }) {
  const [playing, setPlaying] = useState(false);

  async function handlePlay() {
    setPlaying(true);
    try {
      await playJapaneseAudio(card.reading ?? card.front, card.audioKey);
    } finally {
      setPlaying(false);
    }
  }

  return (
    <button
      type="button"
      className={`kana-cell kana-cell-btn${playing ? " is-playing" : ""}`}
      aria-label={`Dengar pelafalan ${card.front} (${card.romaji})`}
      aria-busy={playing}
      onClick={() => void handlePlay()}
    >
      <svg
        className="kana-cell-speaker"
        width="13"
        height="13"
        viewBox="0 0 24 24"
        fill="none"
        stroke="currentColor"
        strokeWidth="2.1"
        strokeLinecap="round"
        strokeLinejoin="round"
        aria-hidden="true"
      >
        <polygon points="11 5 6 9 2 9 2 15 6 15 11 19 11 5" />
        <path d="M15.54 8.46a5 5 0 0 1 0 7.07" />
      </svg>
      <span className="char" lang="ja">
        {card.front}
      </span>
      <span className="romaji">{card.romaji}</span>
    </button>
  );
}

export default function KartuTabsClient({
  hiragana,
  katakana,
  vocab,
  totalVocabCount,
  kanji,
  totalKanjiCount,
  activeLevel,
  activeTheme,
  themeOrder,
  themeLabels,
  activeKanjiCategory,
  kanjiCategoryOrder,
  kanjiCategoryLabels,
  initialTab = "semua",
}: {
  hiragana: Card[];
  katakana: Card[];
  vocab: Card[];
  totalVocabCount: number;
  kanji: Card[];
  totalKanjiCount: number;
  activeLevel: CardLevel | null;
  activeTheme: VocabTheme | null;
  themeOrder: VocabTheme[];
  themeLabels: Record<VocabTheme, string>;
  activeKanjiCategory: KanjiCategory | null;
  kanjiCategoryOrder: KanjiCategory[];
  kanjiCategoryLabels: Record<KanjiCategory, string>;
  initialTab?: CardTab;
}) {
  const initialIndex =
    initialTab === "kana" ? 1 : initialTab === "kosakata" ? 2 : initialTab === "kanji" ? 3 : 0;
  const [tabIndex, setTabIndex] = useState(initialIndex);
  const [kanaGroup, setKanaGroup] = useState<KanaGroup | "all">("all");
  const [query, setQuery] = useState("");

  const trimmed = query.trim().toLowerCase();

  const filteredHiragana = useMemo(() => {
    return hiragana.filter((c) => {
      if (kanaGroup !== "all" && c.kanaGroup !== kanaGroup) return false;
      if (!trimmed) return true;
      return c.front.includes(trimmed) || c.romaji.toLowerCase().includes(trimmed);
    });
  }, [hiragana, kanaGroup, trimmed]);

  const filteredKatakana = useMemo(() => {
    return katakana.filter((c) => {
      if (kanaGroup !== "all" && c.kanaGroup !== kanaGroup) return false;
      if (!trimmed) return true;
      return c.front.includes(trimmed) || c.romaji.toLowerCase().includes(trimmed);
    });
  }, [katakana, kanaGroup, trimmed]);

  const filteredVocab = useMemo(() => {
    if (!trimmed) return vocab;
    return vocab.filter(
      (c) =>
        c.front.toLowerCase().includes(trimmed) ||
        (c.reading?.toLowerCase().includes(trimmed) ?? false) ||
        c.romaji.toLowerCase().includes(trimmed) ||
        c.back.toLowerCase().includes(trimmed) ||
        (c.example?.toLowerCase().includes(trimmed) ?? false),
    );
  }, [vocab, trimmed]);

  const filteredKanji = useMemo(() => {
    if (!trimmed) return kanji;
    return kanji.filter(
      (c) =>
        c.front.toLowerCase().includes(trimmed) ||
        c.back.toLowerCase().includes(trimmed) ||
        c.romaji.toLowerCase().includes(trimmed) ||
        (c.onyomi?.toLowerCase().includes(trimmed) ?? false) ||
        (c.kunyomi?.toLowerCase().includes(trimmed) ?? false) ||
        (c.acceptedRomaji?.some((r) => r.includes(trimmed)) ?? false) ||
        (c.example?.toLowerCase().includes(trimmed) ?? false) ||
        (c.exampleReading?.toLowerCase().includes(trimmed) ?? false) ||
        (c.exampleId?.toLowerCase().includes(trimmed) ?? false),
    );
  }, [kanji, trimmed]);

  const kanaCount = filteredHiragana.length + filteredKatakana.length;
  const vocabCount = filteredVocab.length;
  const kanjiCount = filteredKanji.length;
  const totalCount = kanaCount + vocabCount + kanjiCount;

  const showKana = (tabIndex === 0 || tabIndex === 1) && (activeLevel !== "N4" || kanaCount > 0);
  const showVocab = tabIndex === 0 || tabIndex === 2;
  const showKanji = tabIndex === 0 || tabIndex === 3;
  const isEmpty =
    (tabIndex === 0 && totalCount === 0) ||
    (tabIndex === 1 && kanaCount === 0) ||
    (tabIndex === 2 && vocabCount === 0) ||
    (tabIndex === 3 && kanjiCount === 0);

  return (
    <>
      <div className="kartu-toolbar">
        <search className="field search-box">
          <label htmlFor="cari-kartu">Cari kana, kanji, kosakata, romaji, atau arti</label>
          <input
            id="cari-kartu"
            type="search"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Mis. kya, 学, 準備, atau ramah"
            autoComplete="off"
          />
        </search>

        <nav className="theme-chips" aria-label="Saring berdasarkan level JLPT">
          <Link
            href={buildKartuHref({ tema: activeTheme, kanji: activeKanjiCategory })}
            className={activeLevel === null ? "chip active" : "chip"}
            aria-current={activeLevel === null ? "page" : undefined}
          >
            Semua level
          </Link>
          {(["N5", "N4"] as const).map((lvl) => (
            <Link
              key={lvl}
              href={buildKartuHref({
                level: lvl,
                tema: activeTheme,
                kanji: activeKanjiCategory,
              })}
              className={activeLevel === lvl ? "chip active" : "chip"}
              aria-current={activeLevel === lvl ? "page" : undefined}
            >
              JLPT {lvl}
            </Link>
          ))}
        </nav>

        <StudioTabs
          label="Tampilan kartu"
          selected={tabIndex}
          options={[
            { value: "semua", label: `Semua (${totalCount})` },
            { value: "kana", label: `Kana (${kanaCount})` },
            { value: "kosakata", label: `Kosakata (${vocabCount})` },
            { value: "kanji", label: `Kanji (${kanjiCount})` },
          ]}
          onChange={(idx) => setTabIndex(idx)}
        />
      </div>

      <div role="tabpanel" aria-label="Daftar kartu terpilih">
        {isEmpty ? (
          <div className="panel">
            <p>
              {tabIndex === 1 && activeLevel === "N4" ? (
                "Materi huruf kana seluruhnya masuk di level JLPT N5."
              ) : (
                <>
                  Tidak ada kartu yang cocok dengan filter{" "}
                  {query.trim() ? (
                    <>
                      kata kunci <strong>{query.trim()}</strong>
                    </>
                  ) : (
                    "saat ini"
                  )}
                  .
                </>
              )}
            </p>
            <div className="session-actions">
              {query.trim() ? (
                <button type="button" className="btn" onClick={() => setQuery("")}>
                  Hapus kata kunci
                </button>
              ) : null}
              {kanaGroup !== "all" ? (
                <button type="button" className="btn" onClick={() => setKanaGroup("all")}>
                  Tampilkan semua kana
                </button>
              ) : null}
              {activeLevel || activeTheme || activeKanjiCategory ? (
                <Link href="/kartu" className="btn">
                  Reset semua filter
                </Link>
              ) : null}
            </div>
          </div>
        ) : null}

        {showKana ? (
          <section aria-label="Kana lengkap">
            <div className="kana-section-head">
              <h2>Kana ({kanaCount})</h2>
              <span className="meta-note">Ketuk huruf mana saja untuk mendengar pelafalan</span>
            </div>

            <div className="theme-chips" role="group" aria-label="Saring kelompok kana">
              <button
                type="button"
                className={kanaGroup === "all" ? "chip active" : "chip"}
                aria-pressed={kanaGroup === "all"}
                onClick={() => setKanaGroup("all")}
              >
                Semua kelompok
              </button>
              {KANA_GROUP_ORDER.map((group) => (
                <button
                  key={group}
                  type="button"
                  className={kanaGroup === group ? "chip active" : "chip"}
                  aria-pressed={kanaGroup === group}
                  onClick={() => setKanaGroup(group)}
                >
                  {KANA_GROUP_LABELS[group]}
                </button>
              ))}
            </div>

            {filteredHiragana.length > 0 ? (
              <>
                <div className="kana-section-head">
                  <h3>Hiragana ({filteredHiragana.length})</h3>
                </div>
                <div className="kana-grid">
                  {filteredHiragana.map((c) => (
                    <KanaCellButton key={c.id} card={c} />
                  ))}
                </div>
              </>
            ) : null}

            {filteredKatakana.length > 0 ? (
              <>
                <div className="kana-section-head">
                  <h3>Katakana ({filteredKatakana.length})</h3>
                </div>
                <div className="kana-grid">
                  {filteredKatakana.map((c) => (
                    <KanaCellButton key={c.id} card={c} />
                  ))}
                </div>
              </>
            ) : null}
          </section>
        ) : null}

        {showVocab ? (
          <section aria-label="Kosakata JLPT">
            <div className="kana-section-head">
              <h2>
                Kosakata {activeLevel ? `JLPT ${activeLevel}` : "N5–N4"} ({filteredVocab.length}
                {activeTheme ? ` dari ${totalVocabCount}` : ""})
              </h2>
            </div>

            <nav className="theme-chips" aria-label="Saring kosakata per tema">
              <Link
                href={buildKartuHref({ level: activeLevel, tab: "kosakata" })}
                className={activeTheme === null ? "chip active" : "chip"}
              >
                Semua tema
              </Link>
              {themeOrder.map((t) => (
                <Link
                  key={t}
                  href={buildKartuHref({ level: activeLevel, tema: t })}
                  className={activeTheme === t ? "chip active" : "chip"}
                  aria-current={activeTheme === t ? "page" : undefined}
                >
                  {themeLabels[t]}
                </Link>
              ))}
            </nav>

            {filteredVocab.length > 0 ? (
              <div className="vocab-list">
                {filteredVocab.map((c) => (
                  <article key={c.id} className="vocab-item">
                    <div className="vocab-top">
                      <div className="vocab-word">
                        <span className="jp" lang="ja">
                          {c.front}
                        </span>
                        {c.reading && c.reading !== c.front ? (
                          <span className="meta-note" lang="ja">
                            ({c.reading})
                          </span>
                        ) : null}
                        <span className="reading">{c.romaji}</span>
                      </div>
                      <div className="audio-row">
                        <span
                          className={`level-tag${c.level === "N4" ? " level-tag-n4" : ""}`}
                        >
                          {c.level}
                        </span>
                        {c.theme ? (
                          <span className="theme-tag">{themeLabels[c.theme]}</span>
                        ) : null}
                        <AudioButton
                          text={c.reading ?? c.front}
                          audioKey={c.audioKey}
                          label="Dengar"
                          ariaLabel={`Dengar pelafalan ${c.front} (${c.romaji})`}
                          compact
                        />
                      </div>
                    </div>
                    <span className="meaning">{c.back}</span>
                    {c.example ? (
                      <div className="vocab-example-row">
                        <span className="example">
                          <span lang="ja">{c.example}</span> ({c.exampleId})
                        </span>
                        <AudioButton
                          text={c.example}
                          label="Contoh"
                          ariaLabel={`Dengar contoh kalimat ${c.example}`}
                          compact
                        />
                      </div>
                    ) : null}
                  </article>
                ))}
              </div>
            ) : null}
          </section>
        ) : null}

        {showKanji ? (
          <section aria-label="Kanji JLPT">
            <div className="kana-section-head">
              <h2>
                Kanji {activeLevel ? `JLPT ${activeLevel}` : "N5–N4"} ({filteredKanji.length}
                {activeKanjiCategory ? ` dari ${totalKanjiCount}` : ""})
              </h2>
            </div>

            <nav className="theme-chips" aria-label="Saring kanji per kategori">
              <Link
                href={buildKartuHref({ level: activeLevel, tab: "kanji" })}
                className={activeKanjiCategory === null ? "chip active" : "chip"}
              >
                Semua kategori
              </Link>
              {kanjiCategoryOrder.map((cat) => (
                <Link
                  key={cat}
                  href={buildKartuHref({ level: activeLevel, kanji: cat })}
                  className={activeKanjiCategory === cat ? "chip active" : "chip"}
                  aria-current={activeKanjiCategory === cat ? "page" : undefined}
                >
                  {kanjiCategoryLabels[cat]}
                </Link>
              ))}
            </nav>

            {filteredKanji.length > 0 ? (
              <div className="vocab-list">
                {filteredKanji.map((c) => (
                  <article key={c.id} className="vocab-item">
                    <div className="vocab-top">
                      <div className="kanji-card-head">
                        <span className="kanji-glyph" lang="ja">
                          {c.front}
                        </span>
                        <div>
                          <div className="meaning">{c.back}</div>
                          <div className="kanji-readings">
                            <span>
                              <strong>On:</strong> <span lang="ja">{c.onyomi}</span>
                            </span>
                            <span>
                              <strong>Kun:</strong> <span lang="ja">{c.kunyomi}</span>
                            </span>
                          </div>
                        </div>
                      </div>
                      <div className="audio-row">
                        <span
                          className={`level-tag${c.level === "N4" ? " level-tag-n4" : ""}`}
                        >
                          {c.level}
                        </span>
                        {c.kanjiCategory ? (
                          <span className="theme-tag">{kanjiCategoryLabels[c.kanjiCategory]}</span>
                        ) : null}
                      </div>
                    </div>
                    {c.example ? (
                      <div className="vocab-example-row">
                        <span className="example">
                          <span lang="ja">
                            {c.example}
                            {c.exampleReading ? ` (${c.exampleReading})` : ""}
                          </span>{" "}
                          — {c.exampleId}
                        </span>
                        <AudioButton
                          text={c.exampleReading ?? c.example}
                          audioKey={c.audioKey}
                          label="Contoh"
                          ariaLabel={`Dengar contoh kata ${c.example}`}
                          compact
                        />
                      </div>
                    ) : null}
                  </article>
                ))}
              </div>
            ) : null}
          </section>
        ) : null}
      </div>
    </>
  );
}
