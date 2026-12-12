"use client";

import { useState } from "react";
import { playJapaneseAudio } from "@/lib/audio";

export default function AudioButton({
  text,
  audioKey,
  label = "Dengar",
  ariaLabel,
  compact = false,
}: {
  text: string;
  audioKey?: string | null;
  label?: string;
  ariaLabel?: string;
  compact?: boolean;
}) {
  const [playing, setPlaying] = useState(false);

  async function handleClick() {
    setPlaying(true);
    try {
      await playJapaneseAudio(text, audioKey);
    } finally {
      setPlaying(false);
    }
  }

  return (
    <button
      type="button"
      className={`audio-btn${compact ? " audio-btn-compact" : ""}${playing ? " is-playing" : ""}`}
      aria-label={ariaLabel ?? `Putar pelafalan ${text}`}
      aria-busy={playing}
      onClick={() => void handleClick()}
    >
      <svg
        width="15"
        height="15"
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
        <path d="M19.07 4.93a10 10 0 0 1 0 14.14" />
      </svg>
      <span>{label}</span>
    </button>
  );
}
