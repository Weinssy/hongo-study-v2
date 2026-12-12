-- Hongo Study SRS: migrasi 0004 (izin akses tabel Data API untuk anon & authenticated)
-- Jalankan di Supabase SQL Editor SETELAH 0001_init.sql, 0002_fase3_4.sql,
-- dan 0003_v2_1_sync_and_schema.sql.
--
-- Pada project Supabase baru, tabel yang dibuat via SQL belum tentu otomatis
-- mendapat GRANT ke role anon/authenticated sehingga REST API mengembalikan
-- 42501 permission denied meskipun policy RLS sudah terpasang.
--
-- Batas hak akses minimal (RLS pada 0001 & 0002 tetap membatasi kepemilikan baris):
-- - cards: read-only (SELECT) untuk anon & authenticated
-- - profiles, user_card_progress, review_events, quiz_results: hanya authenticated

grant usage on schema public to anon, authenticated;

grant select on public.cards to anon, authenticated;

grant select, insert, update, delete on public.profiles to authenticated;
grant select, insert, update, delete on public.user_card_progress to authenticated;
grant select, insert, update, delete on public.review_events to authenticated;
grant select, insert, update, delete on public.quiz_results to authenticated;
