import { getAllCards, type Card } from "./cards";
import { getSupabaseClient } from "./supabase/client";
import { mapDbCardRows, mergeCatalogWithFallback, type DbCardRow } from "./sync-helpers";

/**
 * Memuat katalog kartu dari tabel `cards` Supabase (termasuk kolom `theme` dan `level`
 * pasca-migrasi 0003), dengan fallback otomatis ke dataset lokal bila Supabase belum
 * terhubung, belum di-seed, atau masih memakai skema lama pra-0003.
 */
export async function loadCatalogCards(): Promise<{
  cards: Card[];
  source: "supabase" | "local";
}> {
  const localCards = getAllCards();
  const client = getSupabaseClient();
  if (!client) {
    return { cards: localCards, source: "local" };
  }

  try {
    const { data, error } = await client
      .from("cards")
      .select(
        "id, type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order",
      )
      .order("sort_order", { ascending: true });

    if (error || !data) {
      return { cards: localCards, source: "local" };
    }

    const mapped = mapDbCardRows(data as DbCardRow[], localCards);
    return mergeCatalogWithFallback(mapped, localCards);
  } catch {
    return { cards: localCards, source: "local" };
  }
}
