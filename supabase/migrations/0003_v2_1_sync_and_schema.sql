-- Hongo Study SRS: migrasi 0003 (v2.1 — sinkronisasi penuh & kesiapan skema kanji/level/audio)
-- Jalankan di Supabase SQL Editor SETELAH 0001_init.sql dan 0002_fase3_4.sql.
-- Setelah file ini dijalankan, jalankan ulang supabase/seed.sql agar kolom
-- theme dan level pada 192 kartu lama terisi tanpa mengubah UUID cards.id.

-- ---------------------------------------------------------------------------
-- 1. cards: tambah theme, level (default 'N5'), audio_key (nullable),
--    serta perluas constraint type agar siap menerima 'kanji' di v2.3.
-- ---------------------------------------------------------------------------
alter table public.cards
  add column if not exists theme text;

alter table public.cards
  add column if not exists level text not null default 'N5';

alter table public.cards
  drop constraint if exists cards_level_check;

alter table public.cards
  add constraint cards_level_check check (level in ('N5', 'N4'));

alter table public.cards
  add column if not exists audio_key text;

alter table public.cards
  drop constraint if exists cards_type_check;

alter table public.cards
  add constraint cards_type_check check (type in ('kana', 'vocab', 'kanji'));

-- Backfill eksplisit untuk baris lama (aman dijalankan berulang, tidak menyentuh id).
update public.cards
set level = 'N5'
where level is null;

create index if not exists cards_type_level_theme_idx
  on public.cards (type, level, theme);

-- ---------------------------------------------------------------------------
-- 2. profiles: sinkronisasi target harian per akun (1..100, default 10).
-- ---------------------------------------------------------------------------
alter table public.profiles
  add column if not exists daily_goal int not null default 10;

alter table public.profiles
  drop constraint if exists profiles_daily_goal_check;

alter table public.profiles
  add constraint profiles_daily_goal_check check (daily_goal between 1 and 100);

-- ---------------------------------------------------------------------------
-- 3. handle_new_user: dukung metadata nama dari Google OAuth (full_name / name)
--    selain display_name dari pendaftaran email + kata sandi.
-- ---------------------------------------------------------------------------
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (id, display_name)
  values (
    new.id,
    coalesce(
      nullif(new.raw_user_meta_data ->> 'display_name', ''),
      nullif(new.raw_user_meta_data ->> 'full_name', ''),
      nullif(new.raw_user_meta_data ->> 'name', '')
    )
  )
  on conflict (id) do nothing;
  return new;
end;
$$;
