-- Hongo Study SRS: seed katalog kartu (dihasilkan oleh scripts/generate-seed.ts)
-- Jalankan di Supabase SQL Editor SETELAH 0001_init.sql, 0002_fase3_4.sql, dan 0003_v2_1_sync_and_schema.sql.
-- Aman dijalankan berulang: insert dijaga where not exists, update hanya mem-backfill metadata tanpa mengubah cards.id.
-- Isi: 46 hiragana + 46 katakana + 100 kosakata JLPT N5 = 192 kartu.

insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'あ', 'a', 'a', null, null, 'hiragana', null, 'N5', null, 0
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'あ' and c.script = 'hiragana');
update public.cards set back = 'a', romaji = 'a', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 0
where type = 'kana' and front = 'あ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'い', 'i', 'i', null, null, 'hiragana', null, 'N5', null, 1
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'い' and c.script = 'hiragana');
update public.cards set back = 'i', romaji = 'i', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 1
where type = 'kana' and front = 'い' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'う', 'u', 'u', null, null, 'hiragana', null, 'N5', null, 2
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'う' and c.script = 'hiragana');
update public.cards set back = 'u', romaji = 'u', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 2
where type = 'kana' and front = 'う' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'え', 'e', 'e', null, null, 'hiragana', null, 'N5', null, 3
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'え' and c.script = 'hiragana');
update public.cards set back = 'e', romaji = 'e', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 3
where type = 'kana' and front = 'え' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'お', 'o', 'o', null, null, 'hiragana', null, 'N5', null, 4
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'お' and c.script = 'hiragana');
update public.cards set back = 'o', romaji = 'o', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 4
where type = 'kana' and front = 'お' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'か', 'ka', 'ka', null, null, 'hiragana', null, 'N5', null, 5
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'か' and c.script = 'hiragana');
update public.cards set back = 'ka', romaji = 'ka', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 5
where type = 'kana' and front = 'か' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'き', 'ki', 'ki', null, null, 'hiragana', null, 'N5', null, 6
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'き' and c.script = 'hiragana');
update public.cards set back = 'ki', romaji = 'ki', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 6
where type = 'kana' and front = 'き' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'く', 'ku', 'ku', null, null, 'hiragana', null, 'N5', null, 7
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'く' and c.script = 'hiragana');
update public.cards set back = 'ku', romaji = 'ku', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 7
where type = 'kana' and front = 'く' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'け', 'ke', 'ke', null, null, 'hiragana', null, 'N5', null, 8
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'け' and c.script = 'hiragana');
update public.cards set back = 'ke', romaji = 'ke', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 8
where type = 'kana' and front = 'け' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'こ', 'ko', 'ko', null, null, 'hiragana', null, 'N5', null, 9
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'こ' and c.script = 'hiragana');
update public.cards set back = 'ko', romaji = 'ko', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 9
where type = 'kana' and front = 'こ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'さ', 'sa', 'sa', null, null, 'hiragana', null, 'N5', null, 10
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'さ' and c.script = 'hiragana');
update public.cards set back = 'sa', romaji = 'sa', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 10
where type = 'kana' and front = 'さ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'し', 'shi', 'shi', null, null, 'hiragana', null, 'N5', null, 11
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'し' and c.script = 'hiragana');
update public.cards set back = 'shi', romaji = 'shi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 11
where type = 'kana' and front = 'し' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'す', 'su', 'su', null, null, 'hiragana', null, 'N5', null, 12
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'す' and c.script = 'hiragana');
update public.cards set back = 'su', romaji = 'su', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 12
where type = 'kana' and front = 'す' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'せ', 'se', 'se', null, null, 'hiragana', null, 'N5', null, 13
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'せ' and c.script = 'hiragana');
update public.cards set back = 'se', romaji = 'se', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 13
where type = 'kana' and front = 'せ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'そ', 'so', 'so', null, null, 'hiragana', null, 'N5', null, 14
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'そ' and c.script = 'hiragana');
update public.cards set back = 'so', romaji = 'so', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 14
where type = 'kana' and front = 'そ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'た', 'ta', 'ta', null, null, 'hiragana', null, 'N5', null, 15
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'た' and c.script = 'hiragana');
update public.cards set back = 'ta', romaji = 'ta', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 15
where type = 'kana' and front = 'た' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ち', 'chi', 'chi', null, null, 'hiragana', null, 'N5', null, 16
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ち' and c.script = 'hiragana');
update public.cards set back = 'chi', romaji = 'chi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 16
where type = 'kana' and front = 'ち' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'つ', 'tsu', 'tsu', null, null, 'hiragana', null, 'N5', null, 17
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'つ' and c.script = 'hiragana');
update public.cards set back = 'tsu', romaji = 'tsu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 17
where type = 'kana' and front = 'つ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'て', 'te', 'te', null, null, 'hiragana', null, 'N5', null, 18
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'て' and c.script = 'hiragana');
update public.cards set back = 'te', romaji = 'te', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 18
where type = 'kana' and front = 'て' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'と', 'to', 'to', null, null, 'hiragana', null, 'N5', null, 19
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'と' and c.script = 'hiragana');
update public.cards set back = 'to', romaji = 'to', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 19
where type = 'kana' and front = 'と' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'な', 'na', 'na', null, null, 'hiragana', null, 'N5', null, 20
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'な' and c.script = 'hiragana');
update public.cards set back = 'na', romaji = 'na', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 20
where type = 'kana' and front = 'な' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'に', 'ni', 'ni', null, null, 'hiragana', null, 'N5', null, 21
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'に' and c.script = 'hiragana');
update public.cards set back = 'ni', romaji = 'ni', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 21
where type = 'kana' and front = 'に' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぬ', 'nu', 'nu', null, null, 'hiragana', null, 'N5', null, 22
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぬ' and c.script = 'hiragana');
update public.cards set back = 'nu', romaji = 'nu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 22
where type = 'kana' and front = 'ぬ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ね', 'ne', 'ne', null, null, 'hiragana', null, 'N5', null, 23
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ね' and c.script = 'hiragana');
update public.cards set back = 'ne', romaji = 'ne', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 23
where type = 'kana' and front = 'ね' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'の', 'no', 'no', null, null, 'hiragana', null, 'N5', null, 24
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'の' and c.script = 'hiragana');
update public.cards set back = 'no', romaji = 'no', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 24
where type = 'kana' and front = 'の' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'は', 'ha', 'ha', null, null, 'hiragana', null, 'N5', null, 25
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'は' and c.script = 'hiragana');
update public.cards set back = 'ha', romaji = 'ha', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 25
where type = 'kana' and front = 'は' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ひ', 'hi', 'hi', null, null, 'hiragana', null, 'N5', null, 26
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ひ' and c.script = 'hiragana');
update public.cards set back = 'hi', romaji = 'hi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 26
where type = 'kana' and front = 'ひ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ふ', 'fu', 'fu', null, null, 'hiragana', null, 'N5', null, 27
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ふ' and c.script = 'hiragana');
update public.cards set back = 'fu', romaji = 'fu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 27
where type = 'kana' and front = 'ふ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'へ', 'he', 'he', null, null, 'hiragana', null, 'N5', null, 28
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'へ' and c.script = 'hiragana');
update public.cards set back = 'he', romaji = 'he', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 28
where type = 'kana' and front = 'へ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ほ', 'ho', 'ho', null, null, 'hiragana', null, 'N5', null, 29
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ほ' and c.script = 'hiragana');
update public.cards set back = 'ho', romaji = 'ho', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 29
where type = 'kana' and front = 'ほ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ま', 'ma', 'ma', null, null, 'hiragana', null, 'N5', null, 30
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ま' and c.script = 'hiragana');
update public.cards set back = 'ma', romaji = 'ma', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 30
where type = 'kana' and front = 'ま' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'み', 'mi', 'mi', null, null, 'hiragana', null, 'N5', null, 31
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'み' and c.script = 'hiragana');
update public.cards set back = 'mi', romaji = 'mi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 31
where type = 'kana' and front = 'み' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'む', 'mu', 'mu', null, null, 'hiragana', null, 'N5', null, 32
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'む' and c.script = 'hiragana');
update public.cards set back = 'mu', romaji = 'mu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 32
where type = 'kana' and front = 'む' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'め', 'me', 'me', null, null, 'hiragana', null, 'N5', null, 33
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'め' and c.script = 'hiragana');
update public.cards set back = 'me', romaji = 'me', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 33
where type = 'kana' and front = 'め' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'も', 'mo', 'mo', null, null, 'hiragana', null, 'N5', null, 34
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'も' and c.script = 'hiragana');
update public.cards set back = 'mo', romaji = 'mo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 34
where type = 'kana' and front = 'も' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'や', 'ya', 'ya', null, null, 'hiragana', null, 'N5', null, 35
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'や' and c.script = 'hiragana');
update public.cards set back = 'ya', romaji = 'ya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 35
where type = 'kana' and front = 'や' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ゆ', 'yu', 'yu', null, null, 'hiragana', null, 'N5', null, 36
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ゆ' and c.script = 'hiragana');
update public.cards set back = 'yu', romaji = 'yu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 36
where type = 'kana' and front = 'ゆ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'よ', 'yo', 'yo', null, null, 'hiragana', null, 'N5', null, 37
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'よ' and c.script = 'hiragana');
update public.cards set back = 'yo', romaji = 'yo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 37
where type = 'kana' and front = 'よ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ら', 'ra', 'ra', null, null, 'hiragana', null, 'N5', null, 38
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ら' and c.script = 'hiragana');
update public.cards set back = 'ra', romaji = 'ra', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 38
where type = 'kana' and front = 'ら' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'り', 'ri', 'ri', null, null, 'hiragana', null, 'N5', null, 39
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'り' and c.script = 'hiragana');
update public.cards set back = 'ri', romaji = 'ri', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 39
where type = 'kana' and front = 'り' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'る', 'ru', 'ru', null, null, 'hiragana', null, 'N5', null, 40
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'る' and c.script = 'hiragana');
update public.cards set back = 'ru', romaji = 'ru', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 40
where type = 'kana' and front = 'る' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'れ', 're', 're', null, null, 'hiragana', null, 'N5', null, 41
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'れ' and c.script = 'hiragana');
update public.cards set back = 're', romaji = 're', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 41
where type = 'kana' and front = 'れ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ろ', 'ro', 'ro', null, null, 'hiragana', null, 'N5', null, 42
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ろ' and c.script = 'hiragana');
update public.cards set back = 'ro', romaji = 'ro', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 42
where type = 'kana' and front = 'ろ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'わ', 'wa', 'wa', null, null, 'hiragana', null, 'N5', null, 43
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'わ' and c.script = 'hiragana');
update public.cards set back = 'wa', romaji = 'wa', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 43
where type = 'kana' and front = 'わ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'を', 'wo', 'wo', null, null, 'hiragana', null, 'N5', null, 44
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'を' and c.script = 'hiragana');
update public.cards set back = 'wo', romaji = 'wo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 44
where type = 'kana' and front = 'を' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ん', 'n', 'n', null, null, 'hiragana', null, 'N5', null, 45
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ん' and c.script = 'hiragana');
update public.cards set back = 'n', romaji = 'n', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 45
where type = 'kana' and front = 'ん' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ア', 'a', 'a', null, null, 'katakana', null, 'N5', null, 0
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ア' and c.script = 'katakana');
update public.cards set back = 'a', romaji = 'a', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 0
where type = 'kana' and front = 'ア' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'イ', 'i', 'i', null, null, 'katakana', null, 'N5', null, 1
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'イ' and c.script = 'katakana');
update public.cards set back = 'i', romaji = 'i', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 1
where type = 'kana' and front = 'イ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ウ', 'u', 'u', null, null, 'katakana', null, 'N5', null, 2
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ウ' and c.script = 'katakana');
update public.cards set back = 'u', romaji = 'u', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 2
where type = 'kana' and front = 'ウ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'エ', 'e', 'e', null, null, 'katakana', null, 'N5', null, 3
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'エ' and c.script = 'katakana');
update public.cards set back = 'e', romaji = 'e', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 3
where type = 'kana' and front = 'エ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'オ', 'o', 'o', null, null, 'katakana', null, 'N5', null, 4
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'オ' and c.script = 'katakana');
update public.cards set back = 'o', romaji = 'o', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 4
where type = 'kana' and front = 'オ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'カ', 'ka', 'ka', null, null, 'katakana', null, 'N5', null, 5
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'カ' and c.script = 'katakana');
update public.cards set back = 'ka', romaji = 'ka', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 5
where type = 'kana' and front = 'カ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'キ', 'ki', 'ki', null, null, 'katakana', null, 'N5', null, 6
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'キ' and c.script = 'katakana');
update public.cards set back = 'ki', romaji = 'ki', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 6
where type = 'kana' and front = 'キ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ク', 'ku', 'ku', null, null, 'katakana', null, 'N5', null, 7
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ク' and c.script = 'katakana');
update public.cards set back = 'ku', romaji = 'ku', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 7
where type = 'kana' and front = 'ク' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ケ', 'ke', 'ke', null, null, 'katakana', null, 'N5', null, 8
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ケ' and c.script = 'katakana');
update public.cards set back = 'ke', romaji = 'ke', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 8
where type = 'kana' and front = 'ケ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'コ', 'ko', 'ko', null, null, 'katakana', null, 'N5', null, 9
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'コ' and c.script = 'katakana');
update public.cards set back = 'ko', romaji = 'ko', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 9
where type = 'kana' and front = 'コ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'サ', 'sa', 'sa', null, null, 'katakana', null, 'N5', null, 10
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'サ' and c.script = 'katakana');
update public.cards set back = 'sa', romaji = 'sa', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 10
where type = 'kana' and front = 'サ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'シ', 'shi', 'shi', null, null, 'katakana', null, 'N5', null, 11
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'シ' and c.script = 'katakana');
update public.cards set back = 'shi', romaji = 'shi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 11
where type = 'kana' and front = 'シ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ス', 'su', 'su', null, null, 'katakana', null, 'N5', null, 12
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ス' and c.script = 'katakana');
update public.cards set back = 'su', romaji = 'su', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 12
where type = 'kana' and front = 'ス' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'セ', 'se', 'se', null, null, 'katakana', null, 'N5', null, 13
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'セ' and c.script = 'katakana');
update public.cards set back = 'se', romaji = 'se', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 13
where type = 'kana' and front = 'セ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ソ', 'so', 'so', null, null, 'katakana', null, 'N5', null, 14
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ソ' and c.script = 'katakana');
update public.cards set back = 'so', romaji = 'so', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 14
where type = 'kana' and front = 'ソ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'タ', 'ta', 'ta', null, null, 'katakana', null, 'N5', null, 15
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'タ' and c.script = 'katakana');
update public.cards set back = 'ta', romaji = 'ta', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 15
where type = 'kana' and front = 'タ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'チ', 'chi', 'chi', null, null, 'katakana', null, 'N5', null, 16
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'チ' and c.script = 'katakana');
update public.cards set back = 'chi', romaji = 'chi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 16
where type = 'kana' and front = 'チ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ツ', 'tsu', 'tsu', null, null, 'katakana', null, 'N5', null, 17
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ツ' and c.script = 'katakana');
update public.cards set back = 'tsu', romaji = 'tsu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 17
where type = 'kana' and front = 'ツ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'テ', 'te', 'te', null, null, 'katakana', null, 'N5', null, 18
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'テ' and c.script = 'katakana');
update public.cards set back = 'te', romaji = 'te', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 18
where type = 'kana' and front = 'テ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ト', 'to', 'to', null, null, 'katakana', null, 'N5', null, 19
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ト' and c.script = 'katakana');
update public.cards set back = 'to', romaji = 'to', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 19
where type = 'kana' and front = 'ト' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ナ', 'na', 'na', null, null, 'katakana', null, 'N5', null, 20
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ナ' and c.script = 'katakana');
update public.cards set back = 'na', romaji = 'na', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 20
where type = 'kana' and front = 'ナ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ニ', 'ni', 'ni', null, null, 'katakana', null, 'N5', null, 21
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ニ' and c.script = 'katakana');
update public.cards set back = 'ni', romaji = 'ni', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 21
where type = 'kana' and front = 'ニ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヌ', 'nu', 'nu', null, null, 'katakana', null, 'N5', null, 22
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヌ' and c.script = 'katakana');
update public.cards set back = 'nu', romaji = 'nu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 22
where type = 'kana' and front = 'ヌ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ネ', 'ne', 'ne', null, null, 'katakana', null, 'N5', null, 23
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ネ' and c.script = 'katakana');
update public.cards set back = 'ne', romaji = 'ne', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 23
where type = 'kana' and front = 'ネ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ノ', 'no', 'no', null, null, 'katakana', null, 'N5', null, 24
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ノ' and c.script = 'katakana');
update public.cards set back = 'no', romaji = 'no', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 24
where type = 'kana' and front = 'ノ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ハ', 'ha', 'ha', null, null, 'katakana', null, 'N5', null, 25
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ハ' and c.script = 'katakana');
update public.cards set back = 'ha', romaji = 'ha', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 25
where type = 'kana' and front = 'ハ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヒ', 'hi', 'hi', null, null, 'katakana', null, 'N5', null, 26
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヒ' and c.script = 'katakana');
update public.cards set back = 'hi', romaji = 'hi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 26
where type = 'kana' and front = 'ヒ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'フ', 'fu', 'fu', null, null, 'katakana', null, 'N5', null, 27
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'フ' and c.script = 'katakana');
update public.cards set back = 'fu', romaji = 'fu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 27
where type = 'kana' and front = 'フ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヘ', 'he', 'he', null, null, 'katakana', null, 'N5', null, 28
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヘ' and c.script = 'katakana');
update public.cards set back = 'he', romaji = 'he', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 28
where type = 'kana' and front = 'ヘ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ホ', 'ho', 'ho', null, null, 'katakana', null, 'N5', null, 29
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ホ' and c.script = 'katakana');
update public.cards set back = 'ho', romaji = 'ho', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 29
where type = 'kana' and front = 'ホ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'マ', 'ma', 'ma', null, null, 'katakana', null, 'N5', null, 30
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'マ' and c.script = 'katakana');
update public.cards set back = 'ma', romaji = 'ma', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 30
where type = 'kana' and front = 'マ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ミ', 'mi', 'mi', null, null, 'katakana', null, 'N5', null, 31
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ミ' and c.script = 'katakana');
update public.cards set back = 'mi', romaji = 'mi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 31
where type = 'kana' and front = 'ミ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ム', 'mu', 'mu', null, null, 'katakana', null, 'N5', null, 32
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ム' and c.script = 'katakana');
update public.cards set back = 'mu', romaji = 'mu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 32
where type = 'kana' and front = 'ム' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'メ', 'me', 'me', null, null, 'katakana', null, 'N5', null, 33
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'メ' and c.script = 'katakana');
update public.cards set back = 'me', romaji = 'me', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 33
where type = 'kana' and front = 'メ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'モ', 'mo', 'mo', null, null, 'katakana', null, 'N5', null, 34
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'モ' and c.script = 'katakana');
update public.cards set back = 'mo', romaji = 'mo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 34
where type = 'kana' and front = 'モ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヤ', 'ya', 'ya', null, null, 'katakana', null, 'N5', null, 35
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヤ' and c.script = 'katakana');
update public.cards set back = 'ya', romaji = 'ya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 35
where type = 'kana' and front = 'ヤ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ユ', 'yu', 'yu', null, null, 'katakana', null, 'N5', null, 36
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ユ' and c.script = 'katakana');
update public.cards set back = 'yu', romaji = 'yu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 36
where type = 'kana' and front = 'ユ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヨ', 'yo', 'yo', null, null, 'katakana', null, 'N5', null, 37
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヨ' and c.script = 'katakana');
update public.cards set back = 'yo', romaji = 'yo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 37
where type = 'kana' and front = 'ヨ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ラ', 'ra', 'ra', null, null, 'katakana', null, 'N5', null, 38
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ラ' and c.script = 'katakana');
update public.cards set back = 'ra', romaji = 'ra', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 38
where type = 'kana' and front = 'ラ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'リ', 'ri', 'ri', null, null, 'katakana', null, 'N5', null, 39
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'リ' and c.script = 'katakana');
update public.cards set back = 'ri', romaji = 'ri', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 39
where type = 'kana' and front = 'リ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ル', 'ru', 'ru', null, null, 'katakana', null, 'N5', null, 40
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ル' and c.script = 'katakana');
update public.cards set back = 'ru', romaji = 'ru', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 40
where type = 'kana' and front = 'ル' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'レ', 're', 're', null, null, 'katakana', null, 'N5', null, 41
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'レ' and c.script = 'katakana');
update public.cards set back = 're', romaji = 're', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 41
where type = 'kana' and front = 'レ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ロ', 'ro', 'ro', null, null, 'katakana', null, 'N5', null, 42
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ロ' and c.script = 'katakana');
update public.cards set back = 'ro', romaji = 'ro', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 42
where type = 'kana' and front = 'ロ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ワ', 'wa', 'wa', null, null, 'katakana', null, 'N5', null, 43
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ワ' and c.script = 'katakana');
update public.cards set back = 'wa', romaji = 'wa', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 43
where type = 'kana' and front = 'ワ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヲ', 'wo', 'wo', null, null, 'katakana', null, 'N5', null, 44
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヲ' and c.script = 'katakana');
update public.cards set back = 'wo', romaji = 'wo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 44
where type = 'kana' and front = 'ヲ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ン', 'n', 'n', null, null, 'katakana', null, 'N5', null, 45
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ン' and c.script = 'katakana');
update public.cards set back = 'n', romaji = 'n', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 45
where type = 'kana' and front = 'ン' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '私', 'saya', 'watashi', '私は学生です。', 'Saya seorang pelajar.', null, 'orang', 'N5', null, 0
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '私' and c.script is null);
update public.cards set back = 'saya', romaji = 'watashi', example = '私は学生です。', example_id = 'Saya seorang pelajar.', theme = 'orang', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 0
where type = 'vocab' and front = '私' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'あなた', 'kamu; Anda', 'anata', 'あなたは学生ですか。', 'Apakah kamu pelajar?', null, 'orang', 'N5', null, 1
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'あなた' and c.script is null);
update public.cards set back = 'kamu; Anda', romaji = 'anata', example = 'あなたは学生ですか。', example_id = 'Apakah kamu pelajar?', theme = 'orang', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 1
where type = 'vocab' and front = 'あなた' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '人', 'orang', 'hito', 'あの人は学生です。', 'Orang itu pelajar.', null, 'orang', 'N5', null, 2
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '人' and c.script is null);
update public.cards set back = 'orang', romaji = 'hito', example = 'あの人は学生です。', example_id = 'Orang itu pelajar.', theme = 'orang', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 2
where type = 'vocab' and front = '人' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '学生', 'pelajar; mahasiswa', 'gakusei', '私は学生です。', 'Saya pelajar.', null, 'orang', 'N5', null, 3
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '学生' and c.script is null);
update public.cards set back = 'pelajar; mahasiswa', romaji = 'gakusei', example = '私は学生です。', example_id = 'Saya pelajar.', theme = 'orang', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 3
where type = 'vocab' and front = '学生' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '先生', 'guru', 'sensei', '私の先生です。', 'Itu guru saya.', null, 'orang', 'N5', null, 4
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '先生' and c.script is null);
update public.cards set back = 'guru', romaji = 'sensei', example = '私の先生です。', example_id = 'Itu guru saya.', theme = 'orang', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 4
where type = 'vocab' and front = '先生' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '学校', 'sekolah', 'gakkou', '学校は近いです。', 'Sekolahnya dekat.', null, 'tempat', 'N5', null, 5
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '学校' and c.script is null);
update public.cards set back = 'sekolah', romaji = 'gakkou', example = '学校は近いです。', example_id = 'Sekolahnya dekat.', theme = 'tempat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 5
where type = 'vocab' and front = '学校' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '大学', 'universitas', 'daigaku', '大学で勉強します。', 'Saya belajar di universitas.', null, 'tempat', 'N5', null, 6
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '大学' and c.script is null);
update public.cards set back = 'universitas', romaji = 'daigaku', example = '大学で勉強します。', example_id = 'Saya belajar di universitas.', theme = 'tempat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 6
where type = 'vocab' and front = '大学' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '家族', 'keluarga', 'kazoku', '家族は五人です。', 'Keluarga saya lima orang.', null, 'orang', 'N5', null, 7
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '家族' and c.script is null);
update public.cards set back = 'keluarga', romaji = 'kazoku', example = '家族は五人です。', example_id = 'Keluarga saya lima orang.', theme = 'orang', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 7
where type = 'vocab' and front = '家族' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '会社', 'perusahaan', 'kaisha', '父は会社員です。', 'Ayah saya karyawan perusahaan.', null, 'tempat', 'N5', null, 8
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '会社' and c.script is null);
update public.cards set back = 'perusahaan', romaji = 'kaisha', example = '父は会社員です。', example_id = 'Ayah saya karyawan perusahaan.', theme = 'tempat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 8
where type = 'vocab' and front = '会社' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '車', 'mobil', 'kuruma', '車で来ます。', 'Saya datang naik mobil.', null, 'benda', 'N5', null, 9
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '車' and c.script is null);
update public.cards set back = 'mobil', romaji = 'kuruma', example = '車で来ます。', example_id = 'Saya datang naik mobil.', theme = 'benda', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 9
where type = 'vocab' and front = '車' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '自転車', 'sepeda', 'jitensha', '自転車で学校へ行きます。', 'Saya pergi ke sekolah naik sepeda.', null, 'benda', 'N5', null, 10
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '自転車' and c.script is null);
update public.cards set back = 'sepeda', romaji = 'jitensha', example = '自転車で学校へ行きます。', example_id = 'Saya pergi ke sekolah naik sepeda.', theme = 'benda', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 10
where type = 'vocab' and front = '自転車' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '電車', 'kereta listrik', 'densha', '電車で行きます。', 'Saya pergi naik kereta.', null, 'benda', 'N5', null, 11
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '電車' and c.script is null);
update public.cards set back = 'kereta listrik', romaji = 'densha', example = '電車で行きます。', example_id = 'Saya pergi naik kereta.', theme = 'benda', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 11
where type = 'vocab' and front = '電車' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '駅', 'stasiun', 'eki', '駅は近いです。', 'Stasiunnya dekat.', null, 'tempat', 'N5', null, 12
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '駅' and c.script is null);
update public.cards set back = 'stasiun', romaji = 'eki', example = '駅は近いです。', example_id = 'Stasiunnya dekat.', theme = 'tempat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 12
where type = 'vocab' and front = '駅' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '空港', 'bandara', 'kuukou', '空港へ行きます。', 'Saya pergi ke bandara.', null, 'tempat', 'N5', null, 13
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '空港' and c.script is null);
update public.cards set back = 'bandara', romaji = 'kuukou', example = '空港へ行きます。', example_id = 'Saya pergi ke bandara.', theme = 'tempat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 13
where type = 'vocab' and front = '空港' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '病院', 'rumah sakit', 'byouin', '病院へ行きます。', 'Saya pergi ke rumah sakit.', null, 'tempat', 'N5', null, 14
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '病院' and c.script is null);
update public.cards set back = 'rumah sakit', romaji = 'byouin', example = '病院へ行きます。', example_id = 'Saya pergi ke rumah sakit.', theme = 'tempat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 14
where type = 'vocab' and front = '病院' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '銀行', 'bank', 'ginkou', '銀行は三時までです。', 'Bank buka sampai jam tiga.', null, 'tempat', 'N5', null, 15
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '銀行' and c.script is null);
update public.cards set back = 'bank', romaji = 'ginkou', example = '銀行は三時までです。', example_id = 'Bank buka sampai jam tiga.', theme = 'tempat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 15
where type = 'vocab' and front = '銀行' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '図書館', 'perpustakaan', 'toshokan', '図書館で勉強します。', 'Saya belajar di perpustakaan.', null, 'tempat', 'N5', null, 16
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '図書館' and c.script is null);
update public.cards set back = 'perpustakaan', romaji = 'toshokan', example = '図書館で勉強します。', example_id = 'Saya belajar di perpustakaan.', theme = 'tempat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 16
where type = 'vocab' and front = '図書館' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '公園', 'taman', 'kouen', '公園を散歩します。', 'Saya jalan-jalan di taman.', null, 'tempat', 'N5', null, 17
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '公園' and c.script is null);
update public.cards set back = 'taman', romaji = 'kouen', example = '公園を散歩します。', example_id = 'Saya jalan-jalan di taman.', theme = 'tempat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 17
where type = 'vocab' and front = '公園' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '本', 'buku', 'hon', '本を読みます。', 'Saya membaca buku.', null, 'benda', 'N5', null, 18
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '本' and c.script is null);
update public.cards set back = 'buku', romaji = 'hon', example = '本を読みます。', example_id = 'Saya membaca buku.', theme = 'benda', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 18
where type = 'vocab' and front = '本' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '新聞', 'koran', 'shinbun', '朝、新聞を読みます。', 'Pagi hari saya membaca koran.', null, 'benda', 'N5', null, 19
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '新聞' and c.script is null);
update public.cards set back = 'koran', romaji = 'shinbun', example = '朝、新聞を読みます。', example_id = 'Pagi hari saya membaca koran.', theme = 'benda', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 19
where type = 'vocab' and front = '新聞' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '電話', 'telepon', 'denwa', '電話をかけます。', 'Saya menelepon.', null, 'benda', 'N5', null, 20
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '電話' and c.script is null);
update public.cards set back = 'telepon', romaji = 'denwa', example = '電話をかけます。', example_id = 'Saya menelepon.', theme = 'benda', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 20
where type = 'vocab' and front = '電話' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '時計', 'jam (arloji/dinding)', 'tokei', '時計を見ます。', 'Saya melihat jam.', null, 'waktu', 'N5', null, 21
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '時計' and c.script is null);
update public.cards set back = 'jam (arloji/dinding)', romaji = 'tokei', example = '時計を見ます。', example_id = 'Saya melihat jam.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 21
where type = 'vocab' and front = '時計' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '鍵', 'kunci', 'kagi', '鍵をかけます。', 'Saya mengunci (pintu).', null, 'benda', 'N5', null, 22
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '鍵' and c.script is null);
update public.cards set back = 'kunci', romaji = 'kagi', example = '鍵をかけます。', example_id = 'Saya mengunci (pintu).', theme = 'benda', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 22
where type = 'vocab' and front = '鍵' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '部屋', 'kamar', 'heya', '部屋は広いです。', 'Kamarnya luas.', null, 'tempat', 'N5', null, 23
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '部屋' and c.script is null);
update public.cards set back = 'kamar', romaji = 'heya', example = '部屋は広いです。', example_id = 'Kamarnya luas.', theme = 'tempat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 23
where type = 'vocab' and front = '部屋' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '家', 'rumah', 'ie', '家へ帰ります。', 'Saya pulang ke rumah.', null, 'tempat', 'N5', null, 24
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '家' and c.script is null);
update public.cards set back = 'rumah', romaji = 'ie', example = '家へ帰ります。', example_id = 'Saya pulang ke rumah.', theme = 'tempat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 24
where type = 'vocab' and front = '家' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '店', 'toko', 'mise', '店は近いです。', 'Tokonya dekat.', null, 'tempat', 'N5', null, 25
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '店' and c.script is null);
update public.cards set back = 'toko', romaji = 'mise', example = '店は近いです。', example_id = 'Tokonya dekat.', theme = 'tempat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 25
where type = 'vocab' and front = '店' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '犬', 'anjing', 'inu', '犬が好きです。', 'Saya suka anjing.', null, 'alam', 'N5', null, 26
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '犬' and c.script is null);
update public.cards set back = 'anjing', romaji = 'inu', example = '犬が好きです。', example_id = 'Saya suka anjing.', theme = 'alam', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 26
where type = 'vocab' and front = '犬' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '猫', 'kucing', 'neko', '猫は小さいです。', 'Kucingnya kecil.', null, 'alam', 'N5', null, 27
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '猫' and c.script is null);
update public.cards set back = 'kucing', romaji = 'neko', example = '猫は小さいです。', example_id = 'Kucingnya kecil.', theme = 'alam', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 27
where type = 'vocab' and front = '猫' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '鳥', 'burung', 'tori', '鳥が空を飛びます。', 'Burung terbang di langit.', null, 'alam', 'N5', null, 28
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '鳥' and c.script is null);
update public.cards set back = 'burung', romaji = 'tori', example = '鳥が空を飛びます。', example_id = 'Burung terbang di langit.', theme = 'alam', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 28
where type = 'vocab' and front = '鳥' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '魚', 'ikan', 'sakana', '魚を食べます。', 'Saya makan ikan.', null, 'alam', 'N5', null, 29
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '魚' and c.script is null);
update public.cards set back = 'ikan', romaji = 'sakana', example = '魚を食べます。', example_id = 'Saya makan ikan.', theme = 'alam', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 29
where type = 'vocab' and front = '魚' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '山', 'gunung', 'yama', '山に登ります。', 'Saya mendaki gunung.', null, 'alam', 'N5', null, 30
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '山' and c.script is null);
update public.cards set back = 'gunung', romaji = 'yama', example = '山に登ります。', example_id = 'Saya mendaki gunung.', theme = 'alam', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 30
where type = 'vocab' and front = '山' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '川', 'sungai', 'kawa', '川で泳ぎます。', 'Saya berenang di sungai.', null, 'alam', 'N5', null, 31
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '川' and c.script is null);
update public.cards set back = 'sungai', romaji = 'kawa', example = '川で泳ぎます。', example_id = 'Saya berenang di sungai.', theme = 'alam', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 31
where type = 'vocab' and front = '川' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '海', 'laut', 'umi', '海は広いです。', 'Laut itu luas.', null, 'alam', 'N5', null, 32
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '海' and c.script is null);
update public.cards set back = 'laut', romaji = 'umi', example = '海は広いです。', example_id = 'Laut itu luas.', theme = 'alam', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 32
where type = 'vocab' and front = '海' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '空', 'langit', 'sora', '空は青いです。', 'Langitnya biru.', null, 'alam', 'N5', null, 33
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '空' and c.script is null);
update public.cards set back = 'langit', romaji = 'sora', example = '空は青いです。', example_id = 'Langitnya biru.', theme = 'alam', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 33
where type = 'vocab' and front = '空' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '雨', 'hujan', 'ame', '雨が降っています。', 'Sedang turun hujan.', null, 'alam', 'N5', null, 34
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '雨' and c.script is null);
update public.cards set back = 'hujan', romaji = 'ame', example = '雨が降っています。', example_id = 'Sedang turun hujan.', theme = 'alam', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 34
where type = 'vocab' and front = '雨' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '雪', 'salju', 'yuki', '雪が降ります。', 'Salju turun.', null, 'alam', 'N5', null, 35
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '雪' and c.script is null);
update public.cards set back = 'salju', romaji = 'yuki', example = '雪が降ります。', example_id = 'Salju turun.', theme = 'alam', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 35
where type = 'vocab' and front = '雪' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '風', 'angin', 'kaze', '風が強いです。', 'Anginnya kencang.', null, 'alam', 'N5', null, 36
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '風' and c.script is null);
update public.cards set back = 'angin', romaji = 'kaze', example = '風が強いです。', example_id = 'Anginnya kencang.', theme = 'alam', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 36
where type = 'vocab' and front = '風' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '花', 'bunga', 'hana', '花がきれいです。', 'Bunganya cantik.', null, 'alam', 'N5', null, 37
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '花' and c.script is null);
update public.cards set back = 'bunga', romaji = 'hana', example = '花がきれいです。', example_id = 'Bunganya cantik.', theme = 'alam', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 37
where type = 'vocab' and front = '花' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '木', 'pohon', 'ki', '木の下にいます。', 'Saya di bawah pohon.', null, 'alam', 'N5', null, 38
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '木' and c.script is null);
update public.cards set back = 'pohon', romaji = 'ki', example = '木の下にいます。', example_id = 'Saya di bawah pohon.', theme = 'alam', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 38
where type = 'vocab' and front = '木' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '水', 'air', 'mizu', '水を飲みます。', 'Saya minum air.', null, 'makanan', 'N5', null, 39
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '水' and c.script is null);
update public.cards set back = 'air', romaji = 'mizu', example = '水を飲みます。', example_id = 'Saya minum air.', theme = 'makanan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 39
where type = 'vocab' and front = '水' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'お茶', 'teh', 'ocha', 'お茶をください。', 'Tolong tehnya.', null, 'makanan', 'N5', null, 40
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'お茶' and c.script is null);
update public.cards set back = 'teh', romaji = 'ocha', example = 'お茶をください。', example_id = 'Tolong tehnya.', theme = 'makanan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 40
where type = 'vocab' and front = 'お茶' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'ご飯', 'nasi; makanan', 'gohan', 'ご飯を食べます。', 'Saya makan nasi.', null, 'makanan', 'N5', null, 41
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'ご飯' and c.script is null);
update public.cards set back = 'nasi; makanan', romaji = 'gohan', example = 'ご飯を食べます。', example_id = 'Saya makan nasi.', theme = 'makanan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 41
where type = 'vocab' and front = 'ご飯' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'パン', 'roti', 'pan', 'パンが好きです。', 'Saya suka roti.', null, 'makanan', 'N5', null, 42
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'パン' and c.script is null);
update public.cards set back = 'roti', romaji = 'pan', example = 'パンが好きです。', example_id = 'Saya suka roti.', theme = 'makanan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 42
where type = 'vocab' and front = 'パン' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '肉', 'daging', 'niku', '肉を買います。', 'Saya membeli daging.', null, 'makanan', 'N5', null, 43
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '肉' and c.script is null);
update public.cards set back = 'daging', romaji = 'niku', example = '肉を買います。', example_id = 'Saya membeli daging.', theme = 'makanan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 43
where type = 'vocab' and front = '肉' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '牛乳', 'susu', 'gyuunyuu', '牛乳を飲みます。', 'Saya minum susu.', null, 'makanan', 'N5', null, 44
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '牛乳' and c.script is null);
update public.cards set back = 'susu', romaji = 'gyuunyuu', example = '牛乳を飲みます。', example_id = 'Saya minum susu.', theme = 'makanan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 44
where type = 'vocab' and front = '牛乳' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '卵', 'telur', 'tamago', '卵を食べます。', 'Saya makan telur.', null, 'makanan', 'N5', null, 45
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '卵' and c.script is null);
update public.cards set back = 'telur', romaji = 'tamago', example = '卵を食べます。', example_id = 'Saya makan telur.', theme = 'makanan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 45
where type = 'vocab' and front = '卵' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '果物', 'buah-buahan', 'kudamono', '果物が好きです。', 'Saya suka buah.', null, 'makanan', 'N5', null, 46
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '果物' and c.script is null);
update public.cards set back = 'buah-buahan', romaji = 'kudamono', example = '果物が好きです。', example_id = 'Saya suka buah.', theme = 'makanan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 46
where type = 'vocab' and front = '果物' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'りんご', 'apel', 'ringo', 'りんごは赤いです。', 'Apelnya merah.', null, 'makanan', 'N5', null, 47
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'りんご' and c.script is null);
update public.cards set back = 'apel', romaji = 'ringo', example = 'りんごは赤いです。', example_id = 'Apelnya merah.', theme = 'makanan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 47
where type = 'vocab' and front = 'りんご' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'みかん', 'jeruk', 'mikan', 'みかんを食べます。', 'Saya makan jeruk.', null, 'makanan', 'N5', null, 48
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'みかん' and c.script is null);
update public.cards set back = 'jeruk', romaji = 'mikan', example = 'みかんを食べます。', example_id = 'Saya makan jeruk.', theme = 'makanan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 48
where type = 'vocab' and front = 'みかん' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'お金', 'uang', 'okane', 'お金がありません。', 'Saya tidak punya uang.', null, 'benda', 'N5', null, 49
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'お金' and c.script is null);
update public.cards set back = 'uang', romaji = 'okane', example = 'お金がありません。', example_id = 'Saya tidak punya uang.', theme = 'benda', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 49
where type = 'vocab' and front = 'お金' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '辞書', 'kamus', 'jisho', '辞書を使います。', 'Saya memakai kamus.', null, 'benda', 'N5', null, 50
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '辞書' and c.script is null);
update public.cards set back = 'kamus', romaji = 'jisho', example = '辞書を使います。', example_id = 'Saya memakai kamus.', theme = 'benda', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 50
where type = 'vocab' and front = '辞書' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '映画', 'film', 'eiga', '映画を見ます。', 'Saya menonton film.', null, 'benda', 'N5', null, 51
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '映画' and c.script is null);
update public.cards set back = 'film', romaji = 'eiga', example = '映画を見ます。', example_id = 'Saya menonton film.', theme = 'benda', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 51
where type = 'vocab' and front = '映画' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '今日', 'hari ini', 'kyou', '今日は暑いです。', 'Hari ini panas.', null, 'waktu', 'N5', null, 52
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '今日' and c.script is null);
update public.cards set back = 'hari ini', romaji = 'kyou', example = '今日は暑いです。', example_id = 'Hari ini panas.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 52
where type = 'vocab' and front = '今日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '明日', 'besok', 'ashita', '明日来ます。', 'Saya datang besok.', null, 'waktu', 'N5', null, 53
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '明日' and c.script is null);
update public.cards set back = 'besok', romaji = 'ashita', example = '明日来ます。', example_id = 'Saya datang besok.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 53
where type = 'vocab' and front = '明日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '昨日', 'kemarin', 'kinou', '昨日は雨でした。', 'Kemarin hujan.', null, 'waktu', 'N5', null, 54
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '昨日' and c.script is null);
update public.cards set back = 'kemarin', romaji = 'kinou', example = '昨日は雨でした。', example_id = 'Kemarin hujan.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 54
where type = 'vocab' and front = '昨日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '朝', 'pagi', 'asa', '朝ご飯を食べます。', 'Saya sarapan.', null, 'waktu', 'N5', null, 55
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '朝' and c.script is null);
update public.cards set back = 'pagi', romaji = 'asa', example = '朝ご飯を食べます。', example_id = 'Saya sarapan.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 55
where type = 'vocab' and front = '朝' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '夜', 'malam', 'yoru', '夜は静かです。', 'Malam hari tenang.', null, 'waktu', 'N5', null, 56
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '夜' and c.script is null);
update public.cards set back = 'malam', romaji = 'yoru', example = '夜は静かです。', example_id = 'Malam hari tenang.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 56
where type = 'vocab' and front = '夜' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '今晩', 'malam ini', 'konban', '今晩、勉強します。', 'Malam ini saya belajar.', null, 'waktu', 'N5', null, 57
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '今晩' and c.script is null);
update public.cards set back = 'malam ini', romaji = 'konban', example = '今晩、勉強します。', example_id = 'Malam ini saya belajar.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 57
where type = 'vocab' and front = '今晩' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '午前', 'pagi (AM)', 'gozen', '午前九時に起きます。', 'Saya bangun jam 9 pagi.', null, 'waktu', 'N5', null, 58
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '午前' and c.script is null);
update public.cards set back = 'pagi (AM)', romaji = 'gozen', example = '午前九時に起きます。', example_id = 'Saya bangun jam 9 pagi.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 58
where type = 'vocab' and front = '午前' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '午後', 'siang/sore (PM)', 'gogo', '午後三時に会います。', 'Kita bertemu jam 3 sore.', null, 'waktu', 'N5', null, 59
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '午後' and c.script is null);
update public.cards set back = 'siang/sore (PM)', romaji = 'gogo', example = '午後三時に会います。', example_id = 'Kita bertemu jam 3 sore.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 59
where type = 'vocab' and front = '午後' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '毎日', 'setiap hari', 'mainichi', '毎日勉強します。', 'Saya belajar setiap hari.', null, 'waktu', 'N5', null, 60
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '毎日' and c.script is null);
update public.cards set back = 'setiap hari', romaji = 'mainichi', example = '毎日勉強します。', example_id = 'Saya belajar setiap hari.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 60
where type = 'vocab' and front = '毎日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '月曜日', 'Senin', 'getsuyoubi', '月曜日に学校へ行きます。', 'Hari Senin saya pergi ke sekolah.', null, 'waktu', 'N5', null, 61
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '月曜日' and c.script is null);
update public.cards set back = 'Senin', romaji = 'getsuyoubi', example = '月曜日に学校へ行きます。', example_id = 'Hari Senin saya pergi ke sekolah.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 61
where type = 'vocab' and front = '月曜日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '火曜日', 'Selasa', 'kayoubi', '火曜日は休みです。', 'Hari Selasa libur.', null, 'waktu', 'N5', null, 62
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '火曜日' and c.script is null);
update public.cards set back = 'Selasa', romaji = 'kayoubi', example = '火曜日は休みです。', example_id = 'Hari Selasa libur.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 62
where type = 'vocab' and front = '火曜日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '水曜日', 'Rabu', 'suiyoubi', '水曜日に会います。', 'Kita bertemu hari Rabu.', null, 'waktu', 'N5', null, 63
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '水曜日' and c.script is null);
update public.cards set back = 'Rabu', romaji = 'suiyoubi', example = '水曜日に会います。', example_id = 'Kita bertemu hari Rabu.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 63
where type = 'vocab' and front = '水曜日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '木曜日', 'Kamis', 'mokuyoubi', '木曜日はテストです。', 'Hari Kamis ada tes.', null, 'waktu', 'N5', null, 64
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '木曜日' and c.script is null);
update public.cards set back = 'Kamis', romaji = 'mokuyoubi', example = '木曜日はテストです。', example_id = 'Hari Kamis ada tes.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 64
where type = 'vocab' and front = '木曜日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '金曜日', 'Jumat', 'kinyoubi', '金曜日に映画を見ます。', 'Hari Jumat saya menonton film.', null, 'waktu', 'N5', null, 65
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '金曜日' and c.script is null);
update public.cards set back = 'Jumat', romaji = 'kinyoubi', example = '金曜日に映画を見ます。', example_id = 'Hari Jumat saya menonton film.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 65
where type = 'vocab' and front = '金曜日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '土曜日', 'Sabtu', 'doyoubi', '土曜日は休みます。', 'Hari Sabtu saya istirahat.', null, 'waktu', 'N5', null, 66
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '土曜日' and c.script is null);
update public.cards set back = 'Sabtu', romaji = 'doyoubi', example = '土曜日は休みます。', example_id = 'Hari Sabtu saya istirahat.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 66
where type = 'vocab' and front = '土曜日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '日曜日', 'Minggu', 'nichiyoubi', '日曜日に公園へ行きます。', 'Hari Minggu saya pergi ke taman.', null, 'waktu', 'N5', null, 67
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '日曜日' and c.script is null);
update public.cards set back = 'Minggu', romaji = 'nichiyoubi', example = '日曜日に公園へ行きます。', example_id = 'Hari Minggu saya pergi ke taman.', theme = 'waktu', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 67
where type = 'vocab' and front = '日曜日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '誰', 'siapa', 'dare', 'あの人は誰ですか。', 'Orang itu siapa?', null, 'tanya', 'N5', null, 68
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '誰' and c.script is null);
update public.cards set back = 'siapa', romaji = 'dare', example = 'あの人は誰ですか。', example_id = 'Orang itu siapa?', theme = 'tanya', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 68
where type = 'vocab' and front = '誰' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '何', 'apa', 'nani', 'これは何ですか。', 'Ini apa?', null, 'tanya', 'N5', null, 69
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '何' and c.script is null);
update public.cards set back = 'apa', romaji = 'nani', example = 'これは何ですか。', example_id = 'Ini apa?', theme = 'tanya', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 69
where type = 'vocab' and front = '何' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'ここ', 'di sini', 'koko', 'ここに座ります。', 'Saya duduk di sini.', null, 'tanya', 'N5', null, 70
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'ここ' and c.script is null);
update public.cards set back = 'di sini', romaji = 'koko', example = 'ここに座ります。', example_id = 'Saya duduk di sini.', theme = 'tanya', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 70
where type = 'vocab' and front = 'ここ' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'そこ', 'di situ', 'soko', 'そこに本があります。', 'Di situ ada buku.', null, 'tanya', 'N5', null, 71
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'そこ' and c.script is null);
update public.cards set back = 'di situ', romaji = 'soko', example = 'そこに本があります。', example_id = 'Di situ ada buku.', theme = 'tanya', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 71
where type = 'vocab' and front = 'そこ' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'あそこ', 'di sana', 'asoko', 'あそこは駅です。', 'Di sana itu stasiun.', null, 'tanya', 'N5', null, 72
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'あそこ' and c.script is null);
update public.cards set back = 'di sana', romaji = 'asoko', example = 'あそこは駅です。', example_id = 'Di sana itu stasiun.', theme = 'tanya', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 72
where type = 'vocab' and front = 'あそこ' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '右', 'kanan', 'migi', '右を見ます。', 'Saya melihat ke kanan.', null, 'posisi', 'N5', null, 73
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '右' and c.script is null);
update public.cards set back = 'kanan', romaji = 'migi', example = '右を見ます。', example_id = 'Saya melihat ke kanan.', theme = 'posisi', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 73
where type = 'vocab' and front = '右' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '左', 'kiri', 'hidari', '左に曲がります。', 'Saya belok kiri.', null, 'posisi', 'N5', null, 74
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '左' and c.script is null);
update public.cards set back = 'kiri', romaji = 'hidari', example = '左に曲がります。', example_id = 'Saya belok kiri.', theme = 'posisi', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 74
where type = 'vocab' and front = '左' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '上', 'atas', 'ue', '机の上に本があります。', 'Di atas meja ada buku.', null, 'posisi', 'N5', null, 75
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '上' and c.script is null);
update public.cards set back = 'atas', romaji = 'ue', example = '机の上に本があります。', example_id = 'Di atas meja ada buku.', theme = 'posisi', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 75
where type = 'vocab' and front = '上' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '下', 'bawah', 'shita', '猫は椅子の下にいます。', 'Kucing ada di bawah kursi.', null, 'posisi', 'N5', null, 76
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '下' and c.script is null);
update public.cards set back = 'bawah', romaji = 'shita', example = '猫は椅子の下にいます。', example_id = 'Kucing ada di bawah kursi.', theme = 'posisi', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 76
where type = 'vocab' and front = '下' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '前', 'depan', 'mae', '駅の前にいます。', 'Saya di depan stasiun.', null, 'posisi', 'N5', null, 77
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '前' and c.script is null);
update public.cards set back = 'depan', romaji = 'mae', example = '駅の前にいます。', example_id = 'Saya di depan stasiun.', theme = 'posisi', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 77
where type = 'vocab' and front = '前' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '大きい', 'besar', 'ookii', 'この家は大きいです。', 'Rumah ini besar.', null, 'sifat', 'N5', null, 78
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '大きい' and c.script is null);
update public.cards set back = 'besar', romaji = 'ookii', example = 'この家は大きいです。', example_id = 'Rumah ini besar.', theme = 'sifat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 78
where type = 'vocab' and front = '大きい' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '小さい', 'kecil', 'chiisai', '部屋は小さいです。', 'Kamarnya kecil.', null, 'sifat', 'N5', null, 79
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '小さい' and c.script is null);
update public.cards set back = 'kecil', romaji = 'chiisai', example = '部屋は小さいです。', example_id = 'Kamarnya kecil.', theme = 'sifat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 79
where type = 'vocab' and front = '小さい' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '新しい', 'baru', 'atarashii', '新しい車です。', 'Ini mobil baru.', null, 'sifat', 'N5', null, 80
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '新しい' and c.script is null);
update public.cards set back = 'baru', romaji = 'atarashii', example = '新しい車です。', example_id = 'Ini mobil baru.', theme = 'sifat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 80
where type = 'vocab' and front = '新しい' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '古い', 'lama; tua (benda)', 'furui', '古い本です。', 'Ini buku lama.', null, 'sifat', 'N5', null, 81
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '古い' and c.script is null);
update public.cards set back = 'lama; tua (benda)', romaji = 'furui', example = '古い本です。', example_id = 'Ini buku lama.', theme = 'sifat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 81
where type = 'vocab' and front = '古い' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '高い', 'mahal; tinggi', 'takai', 'この時計は高いです。', 'Jam ini mahal.', null, 'sifat', 'N5', null, 82
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '高い' and c.script is null);
update public.cards set back = 'mahal; tinggi', romaji = 'takai', example = 'この時計は高いです。', example_id = 'Jam ini mahal.', theme = 'sifat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 82
where type = 'vocab' and front = '高い' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '安い', 'murah', 'yasui', 'この傘は安いです。', 'Payung ini murah.', null, 'sifat', 'N5', null, 83
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '安い' and c.script is null);
update public.cards set back = 'murah', romaji = 'yasui', example = 'この傘は安いです。', example_id = 'Payung ini murah.', theme = 'sifat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 83
where type = 'vocab' and front = '安い' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '暑い', 'panas (cuaca)', 'atsui', '今日は暑いです。', 'Hari ini panas.', null, 'sifat', 'N5', null, 84
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '暑い' and c.script is null);
update public.cards set back = 'panas (cuaca)', romaji = 'atsui', example = '今日は暑いです。', example_id = 'Hari ini panas.', theme = 'sifat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 84
where type = 'vocab' and front = '暑い' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '寒い', 'dingin (cuaca)', 'samui', '今日は寒いです。', 'Hari ini dingin.', null, 'sifat', 'N5', null, 85
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '寒い' and c.script is null);
update public.cards set back = 'dingin (cuaca)', romaji = 'samui', example = '今日は寒いです。', example_id = 'Hari ini dingin.', theme = 'sifat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 85
where type = 'vocab' and front = '寒い' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '忙しい', 'sibuk', 'isogashii', '今日は忙しいです。', 'Hari ini saya sibuk.', null, 'sifat', 'N5', null, 86
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '忙しい' and c.script is null);
update public.cards set back = 'sibuk', romaji = 'isogashii', example = '今日は忙しいです。', example_id = 'Hari ini saya sibuk.', theme = 'sifat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 86
where type = 'vocab' and front = '忙しい' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '楽しい', 'menyenangkan', 'tanoshii', 'パーティーは楽しかったです。', 'Pestanya menyenangkan.', null, 'sifat', 'N5', null, 87
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '楽しい' and c.script is null);
update public.cards set back = 'menyenangkan', romaji = 'tanoshii', example = 'パーティーは楽しかったです。', example_id = 'Pestanya menyenangkan.', theme = 'sifat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 87
where type = 'vocab' and front = '楽しい' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'おいしい', 'enak', 'oishii', 'このケーキはおいしいです。', 'Kue ini enak.', null, 'makanan', 'N5', null, 88
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'おいしい' and c.script is null);
update public.cards set back = 'enak', romaji = 'oishii', example = 'このケーキはおいしいです。', example_id = 'Kue ini enak.', theme = 'makanan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 88
where type = 'vocab' and front = 'おいしい' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '近い', 'dekat', 'chikai', '駅は近いです。', 'Stasiunnya dekat.', null, 'sifat', 'N5', null, 89
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '近い' and c.script is null);
update public.cards set back = 'dekat', romaji = 'chikai', example = '駅は近いです。', example_id = 'Stasiunnya dekat.', theme = 'sifat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 89
where type = 'vocab' and front = '近い' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '遠い', 'jauh', 'tooi', '学校は遠いです。', 'Sekolahnya jauh.', null, 'sifat', 'N5', null, 90
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '遠い' and c.script is null);
update public.cards set back = 'jauh', romaji = 'tooi', example = '学校は遠いです。', example_id = 'Sekolahnya jauh.', theme = 'sifat', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 90
where type = 'vocab' and front = '遠い' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '行く', 'pergi', 'iku', '学校へ行きます。', 'Saya pergi ke sekolah.', null, 'kegiatan', 'N5', null, 91
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '行く' and c.script is null);
update public.cards set back = 'pergi', romaji = 'iku', example = '学校へ行きます。', example_id = 'Saya pergi ke sekolah.', theme = 'kegiatan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 91
where type = 'vocab' and front = '行く' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '来る', 'datang', 'kuru', '友達が来ます。', 'Teman saya datang.', null, 'kegiatan', 'N5', null, 92
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '来る' and c.script is null);
update public.cards set back = 'datang', romaji = 'kuru', example = '友達が来ます。', example_id = 'Teman saya datang.', theme = 'kegiatan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 92
where type = 'vocab' and front = '来る' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '帰る', 'pulang', 'kaeru', '家へ帰ります。', 'Saya pulang ke rumah.', null, 'kegiatan', 'N5', null, 93
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '帰る' and c.script is null);
update public.cards set back = 'pulang', romaji = 'kaeru', example = '家へ帰ります。', example_id = 'Saya pulang ke rumah.', theme = 'kegiatan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 93
where type = 'vocab' and front = '帰る' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '食べる', 'makan', 'taberu', 'パンを食べます。', 'Saya makan roti.', null, 'kegiatan', 'N5', null, 94
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '食べる' and c.script is null);
update public.cards set back = 'makan', romaji = 'taberu', example = 'パンを食べます。', example_id = 'Saya makan roti.', theme = 'kegiatan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 94
where type = 'vocab' and front = '食べる' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '飲む', 'minum', 'nomu', '水を飲みます。', 'Saya minum air.', null, 'kegiatan', 'N5', null, 95
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '飲む' and c.script is null);
update public.cards set back = 'minum', romaji = 'nomu', example = '水を飲みます。', example_id = 'Saya minum air.', theme = 'kegiatan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 95
where type = 'vocab' and front = '飲む' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '見る', 'melihat', 'miru', 'テレビを見ます。', 'Saya menonton TV.', null, 'kegiatan', 'N5', null, 96
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '見る' and c.script is null);
update public.cards set back = 'melihat', romaji = 'miru', example = 'テレビを見ます。', example_id = 'Saya menonton TV.', theme = 'kegiatan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 96
where type = 'vocab' and front = '見る' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '聞く', 'mendengar; bertanya', 'kiku', '音楽を聞きます。', 'Saya mendengarkan musik.', null, 'kegiatan', 'N5', null, 97
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '聞く' and c.script is null);
update public.cards set back = 'mendengar; bertanya', romaji = 'kiku', example = '音楽を聞きます。', example_id = 'Saya mendengarkan musik.', theme = 'kegiatan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 97
where type = 'vocab' and front = '聞く' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '話す', 'berbicara', 'hanasu', '日本語を話します。', 'Saya berbicara bahasa Jepang.', null, 'kegiatan', 'N5', null, 98
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '話す' and c.script is null);
update public.cards set back = 'berbicara', romaji = 'hanasu', example = '日本語を話します。', example_id = 'Saya berbicara bahasa Jepang.', theme = 'kegiatan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 98
where type = 'vocab' and front = '話す' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '買う', 'membeli', 'kau', '本を買います。', 'Saya membeli buku.', null, 'kegiatan', 'N5', null, 99
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '買う' and c.script is null);
update public.cards set back = 'membeli', romaji = 'kau', example = '本を買います。', example_id = 'Saya membeli buku.', theme = 'kegiatan', level = 'N5', audio_key = coalesce(audio_key, null), sort_order = 99
where type = 'vocab' and front = '買う' and script is null;
