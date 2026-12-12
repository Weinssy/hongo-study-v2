// Lapisan penyimpanan progres: memilih localStorage (tamu) atau Supabase
// (login) di balik satu antarmuka, supaya halaman tidak perlu tahu sumbernya.
//
// Pemetaan kartu lokal <-> baris tabel `cards` memakai kunci unik skema
// 0001: (type, front, script). Untuk kosakata script bernilai NULL.
//
// Sinkronisasi v2.1:
// - Pengguna login membaca & menulis progres, review_events (dengan tanggal
//   lokal `reviewed_on`), quiz_results, dan profiles.daily_goal langsung ke
//   Supabase tanpa mencampurkan heuristik localStorage.
// - Bila tabel/kolom baru belum dimigrasi (0002/0003 belum dijalankan),
//   setiap fungsi jatuh dengan aman ke penyimpanan lokal agar sesi tetap jalan.

import type { User } from "@supabase/supabase-js";
import { getAllCards, type Card } from "./cards";
import { getSupabaseClient } from "./supabase/client";
import type { SrsResult } from "./srs";
import {
  addLocalActivity,
  addLocalQuizResult,
  loadLocalActivity,
  loadLocalProgress,
  loadLocalQuizHistory,
  loadSettings,
  saveLocalProgress,
  saveSettings,
  todayLocal,
  type ActivityEntry,
  type CardProgress,
  type ProgressMap,
  type QuizHistoryEntry,
  type UserSettings,
} from "./local-store";
import {
  aggregateReviewEvents,
  clampDailyTarget,
  mapQuizResultRows,
  type DbQuizResultRow,
} from "./sync-helpers";

function dbKey(type: string, front: string, script: string | null): string {
  return `${type}|${script ?? ""}|${front}`;
}

interface DbCardMaps {
  localToDb: Map<string, string>;
  dbToLocal: Map<string, string>;
}

let dbMapsPromise: Promise<DbCardMaps | null> | null = null;

function getDbCardMaps(): Promise<DbCardMaps | null> {
  if (!dbMapsPromise) {
    dbMapsPromise = (async () => {
      const client = getSupabaseClient();
      if (!client) return null;
      const { data, error } = await client
        .from("cards")
        .select("id, type, front, script");
      if (error || !data) return null;
      const byKey = new Map<string, string>();
      for (const row of data as Array<{ id: string; type: string; front: string; script: string | null }>) {
        byKey.set(dbKey(row.type, row.front, row.script), row.id);
      }
      const localToDb = new Map<string, string>();
      const dbToLocal = new Map<string, string>();
      for (const card of getAllCards()) {
        const dbId = byKey.get(dbKey(card.type, card.front, card.script ?? null));
        if (dbId) {
          localToDb.set(card.id, dbId);
          dbToLocal.set(dbId, card.id);
        }
      }
      return { localToDb, dbToLocal };
    })();
  }
  return dbMapsPromise;
}

// ---------------------------------------------------------------------------
// Progres per kartu
// ---------------------------------------------------------------------------

export async function loadProgress(user: User | null): Promise<ProgressMap> {
  const client = getSupabaseClient();
  if (!user || !client) return loadLocalProgress();

  const maps = await getDbCardMaps();
  if (!maps) return loadLocalProgress();

  const { data, error } = await client
    .from("user_card_progress")
    .select("card_id, ease, interval_days, repetitions, due_date, last_grade, updated_at")
    .eq("user_id", user.id);
  if (error) throw new Error(`Gagal memuat progres dari Supabase: ${error.message}`);

  const map: ProgressMap = {};
  for (const row of (data ?? []) as Array<{
    card_id: string;
    ease: number;
    interval_days: number;
    repetitions: number;
    due_date: string;
    last_grade: number | null;
    updated_at: string;
  }>) {
    const localId = maps.dbToLocal.get(row.card_id);
    if (!localId) continue;
    map[localId] = {
      ease: Number(row.ease),
      intervalDays: row.interval_days,
      repetitions: row.repetitions,
      dueDate: row.due_date,
      lastGrade: row.last_grade,
      updatedAt: row.updated_at,
    };
  }
  return map;
}

export async function saveReview(
  user: User | null,
  card: Card,
  result: SrsResult,
  quality: number,
): Promise<void> {
  const today = todayLocal();
  const entry: CardProgress = {
    ease: result.ease,
    intervalDays: result.intervalDays,
    repetitions: result.repetitions,
    dueDate: result.dueDate,
    lastGrade: quality,
    updatedAt: new Date().toISOString(),
  };

  const client = getSupabaseClient();
  if (!user || !client) {
    addLocalActivity(today, 1);
    const map = loadLocalProgress();
    map[card.id] = entry;
    saveLocalProgress(map);
    return;
  }

  const maps = await getDbCardMaps();
  const dbId = maps?.localToDb.get(card.id);
  if (!dbId) {
    console.warn(
      `Kartu ${card.id} tidak ditemukan di tabel cards Supabase; progres disimpan lokal. Jalankan supabase/seed.sql.`,
    );
    addLocalActivity(today, 1);
    const map = loadLocalProgress();
    map[card.id] = entry;
    saveLocalProgress(map);
    return;
  }

  const { error } = await client.from("user_card_progress").upsert(
    {
      user_id: user.id,
      card_id: dbId,
      ease: entry.ease,
      interval_days: entry.intervalDays,
      repetitions: entry.repetitions,
      due_date: entry.dueDate,
      last_grade: quality,
      updated_at: entry.updatedAt,
    },
    { onConflict: "user_id,card_id" },
  );
  if (error) throw new Error(`Gagal menyimpan progres ke Supabase: ${error.message}`);

  // Catat peristiwa ulangan dengan tanggal lokal perangkat agar streak akurat lintas zona waktu.
  const { error: eventErr } = await client
    .from("review_events")
    .insert({ user_id: user.id, card_id: dbId, grade: quality, reviewed_on: today });
  if (eventErr) {
    addLocalActivity(today, 1);
  }
}

// ---------------------------------------------------------------------------
// Aktivitas harian (streak dan grafik dashboard)
// ---------------------------------------------------------------------------

export async function loadActivity(user: User | null): Promise<ActivityEntry[]> {
  const client = getSupabaseClient();
  if (!user || !client) return loadLocalActivity();

  const { data, error } = await client
    .from("review_events")
    .select("reviewed_on")
    .eq("user_id", user.id)
    .limit(5000);
  if (error || !data) return loadLocalActivity();

  return aggregateReviewEvents(data as Array<{ reviewed_on?: string | null }>);
}

// ---------------------------------------------------------------------------
// Hasil & riwayat kuis
// ---------------------------------------------------------------------------

export async function loadQuizHistory(
  user: User | null,
  limit = 50,
): Promise<QuizHistoryEntry[]> {
  const client = getSupabaseClient();
  if (!user || !client) {
    return loadLocalQuizHistory().slice(-limit).reverse();
  }

  const { data, error } = await client
    .from("quiz_results")
    .select("created_at, mode, total, correct")
    .eq("user_id", user.id)
    .order("created_at", { ascending: false })
    .limit(limit);

  if (error || !data) {
    return loadLocalQuizHistory().slice(-limit).reverse();
  }
  return mapQuizResultRows(data as DbQuizResultRow[]);
}

export async function saveQuizResult(user: User | null, entry: QuizHistoryEntry): Promise<void> {
  const client = getSupabaseClient();
  if (!user || !client) {
    addLocalQuizResult(entry);
    return;
  }

  const { error } = await client
    .from("quiz_results")
    .insert({ user_id: user.id, mode: entry.mode, total: entry.total, correct: entry.correct });
  if (error) {
    addLocalQuizResult(entry);
  }
}

// ---------------------------------------------------------------------------
// Pengaturan pengguna (target harian tersinkron ke profiles.daily_goal)
// ---------------------------------------------------------------------------

export async function loadUserSettings(user: User | null): Promise<UserSettings> {
  const client = getSupabaseClient();
  if (!user || !client) return loadSettings();

  const { data, error } = await client
    .from("profiles")
    .select("daily_goal")
    .eq("id", user.id)
    .maybeSingle();

  if (error || !data) return loadSettings();
  return { dailyTarget: clampDailyTarget((data as { daily_goal?: number | null }).daily_goal) };
}

export async function saveUserSettings(
  user: User | null,
  settings: UserSettings,
): Promise<UserSettings> {
  const normalized: UserSettings = { dailyTarget: clampDailyTarget(settings.dailyTarget) };
  const client = getSupabaseClient();
  if (!user || !client) {
    saveSettings(normalized);
    return normalized;
  }

  const { error } = await client
    .from("profiles")
    .upsert({ id: user.id, daily_goal: normalized.dailyTarget }, { onConflict: "id" });
  if (error) {
    saveSettings(normalized);
  }
  return normalized;
}

export type { CardProgress, ProgressMap, ActivityEntry, QuizHistoryEntry, UserSettings };
