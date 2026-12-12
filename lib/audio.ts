"use client";

import { AUDIO_MANIFEST } from "@/data/audio-manifest";
import { audioPublicPath, resolveAudioFile } from "./audio-helpers";

let activeAudio: HTMLAudioElement | null = null;
let activeId = 0;

export function stopJapaneseAudio(): void {
  activeId++;
  if (activeAudio) {
    try {
      activeAudio.pause();
      activeAudio.currentTime = 0;
    } catch {
      // abaikan error kontrol audio
    }
  }
  if (typeof window !== "undefined" && "speechSynthesis" in window) {
    try {
      window.speechSynthesis.cancel();
    } catch {
      // abaikan error speechSynthesis
    }
  }
}

function speakWithWebSpeech(text: string, token: number): Promise<"tts" | "none"> {
  if (typeof window === "undefined" || !("speechSynthesis" in window)) {
    return Promise.resolve("none");
  }
  const clean = text.trim();
  if (!clean) return Promise.resolve("none");

  return new Promise((resolve) => {
    try {
      const synth = window.speechSynthesis;
      synth.cancel();
      const utterance = new SpeechSynthesisUtterance(clean);
      utterance.lang = "ja-JP";
      utterance.rate = 0.92;
      const done = () => resolve(activeId === token ? "tts" : "none");
      utterance.onend = done;
      utterance.onerror = () => resolve("none");
      synth.speak(utterance);
      window.setTimeout(done, 4500);
    } catch {
      resolve("none");
    }
  });
}

export async function playJapaneseAudio(
  text: string,
  audioKey?: string | null,
): Promise<"mp3" | "tts" | "none"> {
  stopJapaneseAudio();
  const token = activeId;
  const fileName = resolveAudioFile(text, AUDIO_MANIFEST, audioKey);

  if (fileName && typeof Audio !== "undefined") {
    try {
      if (!activeAudio) {
        activeAudio = new Audio();
        activeAudio.preload = "auto";
      }
      const audio = activeAudio;
      const played = await new Promise<boolean>((resolve) => {
        let settled = false;
        const finish = (ok: boolean) => {
          if (settled) return;
          settled = true;
          audio.onended = null;
          audio.onerror = null;
          resolve(ok);
        };
        audio.onended = () => finish(true);
        audio.onerror = () => finish(false);
        audio.src = audioPublicPath(fileName);
        audio.currentTime = 0;
        const p = audio.play();
        if (p && typeof p.then === "function") {
          p.catch(() => finish(false));
        }
        window.setTimeout(() => finish(true), 6000);
      });
      if (played) {
        return activeId === token ? "mp3" : "none";
      }
    } catch {
      // Lanjut ke fallback Web Speech API
    }
  }

  if (activeId !== token) return "none";
  return speakWithWebSpeech(text, token);
}
