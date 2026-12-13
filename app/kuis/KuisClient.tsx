"use client";

import { useEffect, useRef, useState, type FormEvent } from "react";
import Link from "next/link";
import { getAllCards, type Card, type CardLevel } from "@/lib/cards";
import { KANA_GROUP_LABELS, KANA_GROUP_ORDER, type KanaGroup } from "@/data/kana";
import {
  KANJI_CATEGORY_LABELS,
  KANJI_CATEGORY_ORDER,
  type KanjiCategory,
} from "@/data/kanji";
import { THEME_LABELS, THEME_ORDER, type VocabTheme } from "@/data/vocab";
import { stopJapaneseAudio } from "@/lib/audio";
import AudioButton from "@/app/components/AudioButton";
import {
  buildMultipleChoice,
  buildRomajiQuestion,
  checkRomaji,
  mulberry32,
  pickQuizCards,
  type QuizPoolItem,
  type QuizQuestion,
} from "@/lib/quiz";
import {
  loadProgress,
  loadQuizHistory,
  saveQuizResult,
  type QuizHistoryEntry,
} from "@/lib/progress-store";
import { useAuth } from "@/lib/auth";
import { StudioProgress } from "@/app/components/StudioControls";
import { showStudioToast } from "@/app/components/StudioToastHost";

const QUESTION_COUNT = 10;
const CHOICE_LABELS = ["A", "B", "C", "D"];

type QuizMode = "campuran" | "kana" | "kosakata" | "kanji";
type Phase = "setup" | "playing" | "done";

const MODE_LABELS: Record<QuizMode, string> = {
  campuran: "Campuran",
  kana: "Kana saja",
  kosakata: "Kosakata saja",
  kanji: "Kanji saja",
};

function toPoolItem(card: Card): QuizPoolItem {
  return {
    id: card.id,
    kind: card.type,
    front: card.front,
    back: card.back,
    romaji: card.romaji,
    acceptedRomaji: card.acceptedRomaji,
  };
}

export default function KuisClient() {
  const { user, loading: authLoading } = useAuth();
  const [phase, setPhase] = useState<Phase>("setup");
  const [mode, setMode] = useState<QuizMode>("campuran");
  const [levelFilter, setLevelFilter] = useState<"" | CardLevel>("");
  const [kanaGroup, setKanaGroup] = useState<"" | KanaGroup>("");
  const [kanjiCategory, setKanjiCategory] = useState<"" | KanjiCategory>("");
  const [theme, setTheme] = useState<string>("");
  const [questions, setQuestions] = useState<QuizQuestion[]>([]);
  const [index, setIndex] = useState(0);
  const [correctCount, setCorrectCount] = useState(0);
  const [feedback, setFeedback] = useState<{ correct: boolean; text: string } | null>(null);
  const [romajiInput, setRomajiInput] = useState("");
  const [history, setHistory] = useState<QuizHistoryEntry[]>([]);
  const [startError, setStartError] = useState<string | null>(null);
  const savedRef = useRef(false);
  const cardByIdRef = useRef<Map<string, Card>>(new Map());

  useEffect(() => {
    if (authLoading) return;
    let active = true;
    void loadQuizHistory(user, 5).then((rows) => {
      if (active) setHistory(rows);
    });
    return () => {
      active = false;
    };
  }, [user, authLoading, phase]);

  async function startQuiz() {
    setStartError(null);
    const all = getAllCards();
    cardByIdRef.current = new Map(all.map((c) => [c.id, c]));
    let cards = all;
    if (mode === "kana") {
      cards = all.filter((c) => c.type === "kana");
      if (kanaGroup) cards = cards.filter((c) => c.kanaGroup === kanaGroup);
    } else {
      if (levelFilter) cards = cards.filter((c) => c.level === levelFilter);
      if (mode === "kosakata") cards = cards.filter((c) => c.type === "vocab");
      if (mode === "kanji") {
        cards = cards.filter((c) => c.type === "kanji");
        if (kanjiCategory) cards = cards.filter((c) => c.kanjiCategory === kanjiCategory);
      }
      if ((mode === "campuran" || mode === "kosakata") && theme) {
        const t = theme as VocabTheme;
        cards = cards.filter((c) => c.type !== "vocab" || c.theme === t);
        if (mode === "kosakata") cards = cards.filter((c) => c.theme === t);
      }
    }
    const pool = cards.map(toPoolItem);
    if (pool.length === 0) {
      setStartError("Tidak ada kartu untuk kombinasi mode dan tema ini.");
      return;
    }
    const rng = mulberry32((Math.random() * 1_000_000_000) | 0);
    let progress = null;
    if (user) {
      try {
        progress = await loadProgress(user);
      } catch {
        progress = null;
      }
    }
    const picked = pickQuizCards(pool, progress, QUESTION_COUNT, rng);
    const built = picked.map((item, i) =>
      i % 2 === 0
        ? buildMultipleChoice(item, pool.filter((p) => p.kind === item.kind), rng)
        : buildRomajiQuestion(item),
    );
    setQuestions(built);
    setIndex(0);
    setCorrectCount(0);
    setFeedback(null);
    setRomajiInput("");
    savedRef.current = false;
    setPhase("playing");
  }

  const current = questions[index];

  function correctAnswerText(q: QuizQuestion): string {
    return q.kind === "mc" ? q.choices[q.answerIndex] : q.expected;
  }

  function answerMc(choiceIdx: number) {
    if (!current || current.kind !== "mc" || feedback) return;
    const correct = choiceIdx === current.answerIndex;
    if (correct) {
      setCorrectCount((n) => n + 1);
      showStudioToast("Benar!");
    }
    setFeedback({
      correct,
      text: correct
        ? "Benar."
        : `Belum tepat. Jawaban yang benar: ${correctAnswerText(current)}.`,
    });
  }

  function answerRomaji(event: FormEvent) {
    event.preventDefault();
    if (!current || current.kind !== "romaji" || feedback) return;
    const correct = checkRomaji(romajiInput, current.expected, current.accepted);
    if (correct) {
      setCorrectCount((n) => n + 1);
      showStudioToast("Benar!");
    }
    setFeedback({
      correct,
      text: correct
        ? "Benar."
        : `Belum tepat. Romaji yang benar: ${current.expected}.`,
    });
  }

  async function nextQuestion() {
    stopJapaneseAudio();
    if (index + 1 >= questions.length) {
      setPhase("done");
      showStudioToast(`Skor akhir: ${correctCount}/${questions.length}`);
      if (!savedRef.current) {
        savedRef.current = true;
        const label =
          MODE_LABELS[mode] +
          (mode !== "kana" && levelFilter ? ` (${levelFilter})` : "") +
          (mode === "kana" && kanaGroup ? `, ${KANA_GROUP_LABELS[kanaGroup]}` : "") +
          (mode === "kanji" && kanjiCategory ? `, ${KANJI_CATEGORY_LABELS[kanjiCategory]}` : "") +
          ((mode === "campuran" || mode === "kosakata") && theme
            ? `, tema ${THEME_LABELS[theme as VocabTheme]}`
            : "");
        await saveQuizResult(user, {
          at: new Date().toISOString(),
          mode: label,
          total: questions.length,
          correct: correctCount,
        });
      }
      return;
    }
    setIndex(index + 1);
    setFeedback(null);
    setRomajiInput("");
  }

  if (phase === "playing" || phase === "done") {
    const progressValue =
      questions.length > 0
        ? phase === "done"
          ? 1
          : (index + (feedback ? 1 : 0)) / questions.length
        : 0;

    return (
      <>
        <section className="workspace-aura aura-surface">
          <div className="workspace-aura-inner">
            <h1>{phase === "done" ? "Hasil Kuis" : "Kuis"}</h1>

            {phase === "playing" && current ? (
              <p className="page-lead num-tabular">
                Soal {index + 1} dari {questions.length}. Skor sementara:{" "}
                {correctCount} benar.
              </p>
            ) : null}
          </div>
        </section>

        <div className="page-shell">

        {questions.length > 0 ? (
          <StudioProgress
            value={progressValue}
            label={`Progres kuis: ${phase === "done" ? questions.length : index + 1} dari ${questions.length}`}
            caption={
              phase === "done"
                ? `${questions.length} soal selesai`
                : `Soal ${index + 1} dari ${questions.length}`
            }
          />
        ) : null}

        {phase === "done" ? (
          <div className="panel">
            <p>
              Skor kamu{" "}
              <strong className="num-tabular">
                {correctCount} dari {questions.length}
              </strong>
              . Hasil ini tersimpan di riwayat kuis perangkat ini
              {user ? " dan dikirim ke akunmu" : ""}.
            </p>
            <div className="session-actions">
              <button
                type="button"
                className="btn btn-primary"
                onClick={() => setPhase("setup")}
              >
                Atur kuis baru
              </button>
              <Link href="/belajar" className="btn">
                Lanjut sesi belajar
              </Link>
              <Link href="/dashboard" className="btn">
                Lihat dashboard
              </Link>
            </div>
          </div>
        ) : current ? (
          <div className="study-stage">
            <div className="flashcard-card study-frame">
              <span className="flashcard-kind">
                {current.kind === "mc" ? "Pilihan ganda" : "Ketik romaji"}
              </span>
              <span className="flashcard-front" lang="ja">
                {current.prompt}
              </span>
            </div>

            {current.kind === "mc" ? (
              <div className="quiz-choices" role="group" aria-label="Pilihan jawaban">
                {current.choices.map((choice, i) => (
                  <button
                    key={`${choice}-${i}`}
                    type="button"
                    className="quiz-choice"
                    disabled={feedback !== null}
                    onClick={() => answerMc(i)}
                  >
                    <span className="choice-index" aria-hidden="true">
                      {CHOICE_LABELS[i] ?? i + 1}
                    </span>
                    <span>{choice}</span>
                  </button>
                ))}
              </div>
            ) : (
              <form onSubmit={answerRomaji} className="stack-form">
                <div className="field">
                  <label htmlFor="romaji-answer">Romaji untuk kartu di atas</label>
                  <span id="romaji-hint" className="field-hint">
                    {cardByIdRef.current.get(current.cardId)?.type === "kanji"
                      ? "Untuk Kanji, ketik salah satu bacaan onyomi atau kunyomi (mis. gaku atau manabu)."
                      : "Ketik huruf latin tanpa spasi atau tanda baca, mis. watashi."}
                  </span>
                  <input
                    id="romaji-answer"
                    name="romajiAnswer"
                    type="text"
                    aria-describedby="romaji-hint"
                    autoComplete="off"
                    autoCorrect="off"
                    autoCapitalize="none"
                    spellCheck={false}
                    enterKeyHint="done"
                    disabled={feedback !== null}
                    value={romajiInput}
                    onChange={(e) => setRomajiInput(e.target.value)}
                    onKeyDown={(e) => {
                      if (e.key === "Enter" && e.nativeEvent.isComposing) {
                        e.preventDefault();
                      }
                    }}
                    placeholder="mis. watashi"
                  />
                </div>
                <div>
                  <button
                    type="submit"
                    className="btn btn-primary"
                    disabled={feedback !== null}
                  >
                    Periksa jawaban
                  </button>
                </div>
              </form>
            )}

            {feedback ? (
              <div className="stack-form" role="status">
                <p className={feedback.correct ? "form-notice" : "form-error"}>
                  <span aria-hidden="true">{feedback.correct ? "✓" : "✕"}</span>
                  <span>{feedback.text}</span>
                </p>
                {(() => {
                  const answeredCard = cardByIdRef.current.get(current.cardId);
                  if (!answeredCard) return null;
                  return (
                    <div className="stack-form">
                      {answeredCard.type === "kanji" ? (
                        <p className="meta-note">
                          Arti: <strong>{answeredCard.back}</strong> · On:{" "}
                          <span lang="ja">{answeredCard.onyomi}</span> · Kun:{" "}
                          <span lang="ja">{answeredCard.kunyomi}</span>
                          {answeredCard.example ? (
                            <>
                              {" "}
                              · Contoh: <span lang="ja">{answeredCard.example}</span> (
                              {answeredCard.exampleReading}) — {answeredCard.exampleId}
                            </>
                          ) : null}
                        </p>
                      ) : null}
                      <div className="audio-row" style={{ justifyContent: "flex-start" }}>
                        <AudioButton
                          text={
                            answeredCard.type === "kanji"
                              ? (answeredCard.exampleReading ?? answeredCard.front)
                              : (answeredCard.reading ?? answeredCard.front)
                          }
                          audioKey={answeredCard.audioKey}
                          label={answeredCard.type === "kanji" ? "Dengar contoh" : "Dengar pelafalan"}
                          ariaLabel={`Dengar pelafalan ${answeredCard.front}`}
                          compact
                        />
                        {answeredCard.type !== "kanji" && answeredCard.example ? (
                          <AudioButton
                            text={answeredCard.example}
                            label="Dengar contoh"
                            ariaLabel={`Dengar contoh kalimat ${answeredCard.example}`}
                            compact
                          />
                        ) : null}
                      </div>
                    </div>
                  );
                })()}
                <div>
                  <button
                    type="button"
                    className="btn btn-primary"
                    onClick={() => void nextQuestion()}
                  >
                    {index + 1 >= questions.length ? "Lihat hasil" : "Soal berikutnya"}
                  </button>
                </div>
              </div>
            ) : null}
          </div>
        ) : null}
        </div>
      </>
    );
  }

  return (
    <>
      <section className="workspace-aura aura-surface">
        <div className="workspace-aura-inner">
          <h1>Kuis</h1>
          <p className="page-lead">
            Sepuluh soal bergantian pilihan ganda dan ketik romaji.
            {user
              ? " Karena kamu masuk, soal diambil dari kartu yang paling lemah menurut data SRS-mu."
              : " Sebagai tamu, soal dipilih acak. Masuk agar soal menyesuaikan kartu yang paling lemah menurut data SRS-mu."}
          </p>
        </div>
      </section>

      <div className="page-shell">

      <div className="panel stack-form">
        <fieldset className="quiz-fieldset">
          <legend>Mode kuis</legend>
          <div className="radio-group">
            {(Object.keys(MODE_LABELS) as QuizMode[]).map((m) => (
              <label key={m} className="radio-card">
                <input
                  type="radio"
                  name="quiz-mode"
                  value={m}
                  checked={mode === m}
                  onChange={() => setMode(m)}
                />
                <span>{MODE_LABELS[m]}</span>
              </label>
            ))}
          </div>
        </fieldset>

        {mode === "kana" ? (
          <div className="field">
            <label htmlFor="quiz-kana-group">Kelompok kana</label>
            <select
              id="quiz-kana-group"
              value={kanaGroup}
              onChange={(e) => setKanaGroup(e.target.value as "" | KanaGroup)}
            >
              <option value="">Semua kana (dasar, dakuten, youon)</option>
              {KANA_GROUP_ORDER.map((g) => (
                <option key={g} value={g}>
                  {KANA_GROUP_LABELS[g]}
                </option>
              ))}
            </select>
          </div>
        ) : (
          <>
            <div className="field">
              <label htmlFor="quiz-level">Level JLPT</label>
              <select
                id="quiz-level"
                value={levelFilter}
                onChange={(e) => setLevelFilter(e.target.value as "" | CardLevel)}
              >
                <option value="">Semua level (N5 + N4)</option>
                <option value="N5">JLPT N5 saja</option>
                <option value="N4">JLPT N4 saja</option>
              </select>
            </div>
            {mode === "kanji" ? (
              <div className="field">
                <label htmlFor="quiz-kanji-cat">Kategori kanji</label>
                <select
                  id="quiz-kanji-cat"
                  value={kanjiCategory}
                  onChange={(e) => setKanjiCategory(e.target.value as "" | KanjiCategory)}
                >
                  <option value="">Semua kategori Kanji</option>
                  {KANJI_CATEGORY_ORDER.map((cat) => (
                    <option key={cat} value={cat}>
                      {KANJI_CATEGORY_LABELS[cat]}
                    </option>
                  ))}
                </select>
              </div>
            ) : (
              <div className="field">
                <label htmlFor="quiz-theme">Tema kosakata</label>
                <select
                  id="quiz-theme"
                  value={theme}
                  onChange={(e) => setTheme(e.target.value)}
                >
                  <option value="">Semua tema</option>
                  {THEME_ORDER.map((t) => (
                    <option key={t} value={t}>
                      {THEME_LABELS[t]}
                    </option>
                  ))}
                </select>
              </div>
            )}
          </>
        )}

        {startError ? (
          <p className="form-error" role="alert">
            {startError}
          </p>
        ) : null}

        <div>
          <button
            type="button"
            className="btn btn-primary"
            onClick={() => void startQuiz()}
          >
            Mulai kuis 10 soal
          </button>
        </div>
      </div>

      {history.length > 0 ? (
        <section className="quiz-history-section" aria-labelledby="riwayat-kuis">
          <h2 id="riwayat-kuis">Riwayat kuis terakhir</h2>
          <ul className="quiz-history">
            {history.map((h, i) => (
              <li key={`${h.at}-${i}`} className="num-tabular">
                {new Date(h.at).toLocaleDateString("id-ID")}: {h.mode}, skor{" "}
                {h.correct}/{h.total}
              </li>
            ))}
          </ul>
        </section>
      ) : null}
      </div>
    </>
  );
}
