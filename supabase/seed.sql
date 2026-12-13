-- Hongo Study SRS: seed katalog kartu (dihasilkan oleh scripts/generate-seed.ts)
-- Jalankan di Supabase SQL Editor SETELAH 0001..0004.
-- Aman dijalankan berulang: insert dijaga where not exists, update hanya mem-backfill metadata tanpa mengubah cards.id.
-- Isi: 104 hiragana + 104 katakana + 150 kosakata N5 + 50 kosakata N4 + 100 kanji N5 + 50 kanji N4 = 558 kartu.

insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'あ', 'a', 'a', null, null, 'hiragana', null, 'N5', '98fdfc0a74.mp3', 0
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'あ' and c.script = 'hiragana');
update public.cards set back = 'a', romaji = 'a', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('98fdfc0a74.mp3', audio_key), sort_order = 0
where type = 'kana' and front = 'あ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'い', 'i', 'i', null, null, 'hiragana', null, 'N5', '3c01c77f19.mp3', 1
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'い' and c.script = 'hiragana');
update public.cards set back = 'i', romaji = 'i', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('3c01c77f19.mp3', audio_key), sort_order = 1
where type = 'kana' and front = 'い' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'う', 'u', 'u', null, null, 'hiragana', null, 'N5', 'af2b29a995.mp3', 2
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'う' and c.script = 'hiragana');
update public.cards set back = 'u', romaji = 'u', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('af2b29a995.mp3', audio_key), sort_order = 2
where type = 'kana' and front = 'う' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'え', 'e', 'e', null, null, 'hiragana', null, 'N5', 'a60311a2fc.mp3', 3
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'え' and c.script = 'hiragana');
update public.cards set back = 'e', romaji = 'e', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('a60311a2fc.mp3', audio_key), sort_order = 3
where type = 'kana' and front = 'え' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'お', 'o', 'o', null, null, 'hiragana', null, 'N5', 'ac6bc7de71.mp3', 4
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'お' and c.script = 'hiragana');
update public.cards set back = 'o', romaji = 'o', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('ac6bc7de71.mp3', audio_key), sort_order = 4
where type = 'kana' and front = 'お' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'か', 'ka', 'ka', null, null, 'hiragana', null, 'N5', '288c9e0771.mp3', 5
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'か' and c.script = 'hiragana');
update public.cards set back = 'ka', romaji = 'ka', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('288c9e0771.mp3', audio_key), sort_order = 5
where type = 'kana' and front = 'か' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'き', 'ki', 'ki', null, null, 'hiragana', null, 'N5', '27acc76c00.mp3', 6
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'き' and c.script = 'hiragana');
update public.cards set back = 'ki', romaji = 'ki', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('27acc76c00.mp3', audio_key), sort_order = 6
where type = 'kana' and front = 'き' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'く', 'ku', 'ku', null, null, 'hiragana', null, 'N5', 'ac94e11218.mp3', 7
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'く' and c.script = 'hiragana');
update public.cards set back = 'ku', romaji = 'ku', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('ac94e11218.mp3', audio_key), sort_order = 7
where type = 'kana' and front = 'く' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'け', 'ke', 'ke', null, null, 'hiragana', null, 'N5', 'd32afeb0ab.mp3', 8
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'け' and c.script = 'hiragana');
update public.cards set back = 'ke', romaji = 'ke', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('d32afeb0ab.mp3', audio_key), sort_order = 8
where type = 'kana' and front = 'け' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'こ', 'ko', 'ko', null, null, 'hiragana', null, 'N5', '91714b00e5.mp3', 9
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'こ' and c.script = 'hiragana');
update public.cards set back = 'ko', romaji = 'ko', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('91714b00e5.mp3', audio_key), sort_order = 9
where type = 'kana' and front = 'こ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'さ', 'sa', 'sa', null, null, 'hiragana', null, 'N5', '7a4faed063.mp3', 10
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'さ' and c.script = 'hiragana');
update public.cards set back = 'sa', romaji = 'sa', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('7a4faed063.mp3', audio_key), sort_order = 10
where type = 'kana' and front = 'さ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'し', 'shi', 'shi', null, null, 'hiragana', null, 'N5', '812f45bfcf.mp3', 11
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'し' and c.script = 'hiragana');
update public.cards set back = 'shi', romaji = 'shi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('812f45bfcf.mp3', audio_key), sort_order = 11
where type = 'kana' and front = 'し' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'す', 'su', 'su', null, null, 'hiragana', null, 'N5', '5b8252a1e9.mp3', 12
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'す' and c.script = 'hiragana');
update public.cards set back = 'su', romaji = 'su', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('5b8252a1e9.mp3', audio_key), sort_order = 12
where type = 'kana' and front = 'す' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'せ', 'se', 'se', null, null, 'hiragana', null, 'N5', 'e1c730bd83.mp3', 13
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'せ' and c.script = 'hiragana');
update public.cards set back = 'se', romaji = 'se', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('e1c730bd83.mp3', audio_key), sort_order = 13
where type = 'kana' and front = 'せ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'そ', 'so', 'so', null, null, 'hiragana', null, 'N5', 'b345d8cc83.mp3', 14
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'そ' and c.script = 'hiragana');
update public.cards set back = 'so', romaji = 'so', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('b345d8cc83.mp3', audio_key), sort_order = 14
where type = 'kana' and front = 'そ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'た', 'ta', 'ta', null, null, 'hiragana', null, 'N5', 'cf4d17f99d.mp3', 15
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'た' and c.script = 'hiragana');
update public.cards set back = 'ta', romaji = 'ta', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('cf4d17f99d.mp3', audio_key), sort_order = 15
where type = 'kana' and front = 'た' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ち', 'chi', 'chi', null, null, 'hiragana', null, 'N5', 'e022bea2e9.mp3', 16
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ち' and c.script = 'hiragana');
update public.cards set back = 'chi', romaji = 'chi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('e022bea2e9.mp3', audio_key), sort_order = 16
where type = 'kana' and front = 'ち' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'つ', 'tsu', 'tsu', null, null, 'hiragana', null, 'N5', '0c414c812b.mp3', 17
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'つ' and c.script = 'hiragana');
update public.cards set back = 'tsu', romaji = 'tsu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('0c414c812b.mp3', audio_key), sort_order = 17
where type = 'kana' and front = 'つ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'て', 'te', 'te', null, null, 'hiragana', null, 'N5', 'e2d9706115.mp3', 18
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'て' and c.script = 'hiragana');
update public.cards set back = 'te', romaji = 'te', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('e2d9706115.mp3', audio_key), sort_order = 18
where type = 'kana' and front = 'て' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'と', 'to', 'to', null, null, 'hiragana', null, 'N5', 'a986a7bc9e.mp3', 19
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'と' and c.script = 'hiragana');
update public.cards set back = 'to', romaji = 'to', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('a986a7bc9e.mp3', audio_key), sort_order = 19
where type = 'kana' and front = 'と' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'な', 'na', 'na', null, null, 'hiragana', null, 'N5', '478d2f9eb1.mp3', 20
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'な' and c.script = 'hiragana');
update public.cards set back = 'na', romaji = 'na', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('478d2f9eb1.mp3', audio_key), sort_order = 20
where type = 'kana' and front = 'な' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'に', 'ni', 'ni', null, null, 'hiragana', null, 'N5', 'de3d1ecc94.mp3', 21
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'に' and c.script = 'hiragana');
update public.cards set back = 'ni', romaji = 'ni', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('de3d1ecc94.mp3', audio_key), sort_order = 21
where type = 'kana' and front = 'に' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぬ', 'nu', 'nu', null, null, 'hiragana', null, 'N5', 'ad142ed057.mp3', 22
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぬ' and c.script = 'hiragana');
update public.cards set back = 'nu', romaji = 'nu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('ad142ed057.mp3', audio_key), sort_order = 22
where type = 'kana' and front = 'ぬ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ね', 'ne', 'ne', null, null, 'hiragana', null, 'N5', '3a104bbe56.mp3', 23
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ね' and c.script = 'hiragana');
update public.cards set back = 'ne', romaji = 'ne', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('3a104bbe56.mp3', audio_key), sort_order = 23
where type = 'kana' and front = 'ね' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'の', 'no', 'no', null, null, 'hiragana', null, 'N5', '56377d14d4.mp3', 24
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'の' and c.script = 'hiragana');
update public.cards set back = 'no', romaji = 'no', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('56377d14d4.mp3', audio_key), sort_order = 24
where type = 'kana' and front = 'の' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'は', 'ha', 'ha', null, null, 'hiragana', null, 'N5', '35104655d4.mp3', 25
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'は' and c.script = 'hiragana');
update public.cards set back = 'ha', romaji = 'ha', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('35104655d4.mp3', audio_key), sort_order = 25
where type = 'kana' and front = 'は' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ひ', 'hi', 'hi', null, null, 'hiragana', null, 'N5', '469e92c9cf.mp3', 26
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ひ' and c.script = 'hiragana');
update public.cards set back = 'hi', romaji = 'hi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('469e92c9cf.mp3', audio_key), sort_order = 26
where type = 'kana' and front = 'ひ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ふ', 'fu', 'fu', null, null, 'hiragana', null, 'N5', '382a438fd4.mp3', 27
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ふ' and c.script = 'hiragana');
update public.cards set back = 'fu', romaji = 'fu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('382a438fd4.mp3', audio_key), sort_order = 27
where type = 'kana' and front = 'ふ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'へ', 'he', 'he', null, null, 'hiragana', null, 'N5', '5cf428be44.mp3', 28
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'へ' and c.script = 'hiragana');
update public.cards set back = 'he', romaji = 'he', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('5cf428be44.mp3', audio_key), sort_order = 28
where type = 'kana' and front = 'へ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ほ', 'ho', 'ho', null, null, 'hiragana', null, 'N5', '5a340fe475.mp3', 29
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ほ' and c.script = 'hiragana');
update public.cards set back = 'ho', romaji = 'ho', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('5a340fe475.mp3', audio_key), sort_order = 29
where type = 'kana' and front = 'ほ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ま', 'ma', 'ma', null, null, 'hiragana', null, 'N5', '400805e5a9.mp3', 30
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ま' and c.script = 'hiragana');
update public.cards set back = 'ma', romaji = 'ma', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('400805e5a9.mp3', audio_key), sort_order = 30
where type = 'kana' and front = 'ま' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'み', 'mi', 'mi', null, null, 'hiragana', null, 'N5', '1c5425dae8.mp3', 31
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'み' and c.script = 'hiragana');
update public.cards set back = 'mi', romaji = 'mi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('1c5425dae8.mp3', audio_key), sort_order = 31
where type = 'kana' and front = 'み' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'む', 'mu', 'mu', null, null, 'hiragana', null, 'N5', '50029791cb.mp3', 32
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'む' and c.script = 'hiragana');
update public.cards set back = 'mu', romaji = 'mu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('50029791cb.mp3', audio_key), sort_order = 32
where type = 'kana' and front = 'む' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'め', 'me', 'me', null, null, 'hiragana', null, 'N5', '634540f05d.mp3', 33
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'め' and c.script = 'hiragana');
update public.cards set back = 'me', romaji = 'me', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('634540f05d.mp3', audio_key), sort_order = 33
where type = 'kana' and front = 'め' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'も', 'mo', 'mo', null, null, 'hiragana', null, 'N5', '3c6945772d.mp3', 34
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'も' and c.script = 'hiragana');
update public.cards set back = 'mo', romaji = 'mo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('3c6945772d.mp3', audio_key), sort_order = 34
where type = 'kana' and front = 'も' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'や', 'ya', 'ya', null, null, 'hiragana', null, 'N5', 'bdab1b1739.mp3', 35
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'や' and c.script = 'hiragana');
update public.cards set back = 'ya', romaji = 'ya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('bdab1b1739.mp3', audio_key), sort_order = 35
where type = 'kana' and front = 'や' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ゆ', 'yu', 'yu', null, null, 'hiragana', null, 'N5', '44567171f3.mp3', 36
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ゆ' and c.script = 'hiragana');
update public.cards set back = 'yu', romaji = 'yu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('44567171f3.mp3', audio_key), sort_order = 36
where type = 'kana' and front = 'ゆ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'よ', 'yo', 'yo', null, null, 'hiragana', null, 'N5', '6f46f7d4a2.mp3', 37
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'よ' and c.script = 'hiragana');
update public.cards set back = 'yo', romaji = 'yo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('6f46f7d4a2.mp3', audio_key), sort_order = 37
where type = 'kana' and front = 'よ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ら', 'ra', 'ra', null, null, 'hiragana', null, 'N5', 'ba7526a5c0.mp3', 38
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ら' and c.script = 'hiragana');
update public.cards set back = 'ra', romaji = 'ra', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('ba7526a5c0.mp3', audio_key), sort_order = 38
where type = 'kana' and front = 'ら' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'り', 'ri', 'ri', null, null, 'hiragana', null, 'N5', '71d1c63e50.mp3', 39
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'り' and c.script = 'hiragana');
update public.cards set back = 'ri', romaji = 'ri', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('71d1c63e50.mp3', audio_key), sort_order = 39
where type = 'kana' and front = 'り' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'る', 'ru', 'ru', null, null, 'hiragana', null, 'N5', 'ffab9d02a3.mp3', 40
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'る' and c.script = 'hiragana');
update public.cards set back = 'ru', romaji = 'ru', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('ffab9d02a3.mp3', audio_key), sort_order = 40
where type = 'kana' and front = 'る' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'れ', 're', 're', null, null, 'hiragana', null, 'N5', 'df82f999c7.mp3', 41
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'れ' and c.script = 'hiragana');
update public.cards set back = 're', romaji = 're', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('df82f999c7.mp3', audio_key), sort_order = 41
where type = 'kana' and front = 'れ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ろ', 'ro', 'ro', null, null, 'hiragana', null, 'N5', 'eb766006ab.mp3', 42
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ろ' and c.script = 'hiragana');
update public.cards set back = 'ro', romaji = 'ro', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('eb766006ab.mp3', audio_key), sort_order = 42
where type = 'kana' and front = 'ろ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'わ', 'wa', 'wa', null, null, 'hiragana', null, 'N5', 'dedb707d83.mp3', 43
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'わ' and c.script = 'hiragana');
update public.cards set back = 'wa', romaji = 'wa', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('dedb707d83.mp3', audio_key), sort_order = 43
where type = 'kana' and front = 'わ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'を', 'wo', 'wo', null, null, 'hiragana', null, 'N5', 'eba95ba0c6.mp3', 44
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'を' and c.script = 'hiragana');
update public.cards set back = 'wo', romaji = 'wo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('eba95ba0c6.mp3', audio_key), sort_order = 44
where type = 'kana' and front = 'を' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ん', 'n', 'n', null, null, 'hiragana', null, 'N5', '48a866bfda.mp3', 45
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ん' and c.script = 'hiragana');
update public.cards set back = 'n', romaji = 'n', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('48a866bfda.mp3', audio_key), sort_order = 45
where type = 'kana' and front = 'ん' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'が', 'ga', 'ga', null, null, 'hiragana', null, 'N5', 'a142816563.mp3', 46
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'が' and c.script = 'hiragana');
update public.cards set back = 'ga', romaji = 'ga', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('a142816563.mp3', audio_key), sort_order = 46
where type = 'kana' and front = 'が' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぎ', 'gi', 'gi', null, null, 'hiragana', null, 'N5', '9a77c2df49.mp3', 47
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぎ' and c.script = 'hiragana');
update public.cards set back = 'gi', romaji = 'gi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('9a77c2df49.mp3', audio_key), sort_order = 47
where type = 'kana' and front = 'ぎ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぐ', 'gu', 'gu', null, null, 'hiragana', null, 'N5', '6e159a91b7.mp3', 48
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぐ' and c.script = 'hiragana');
update public.cards set back = 'gu', romaji = 'gu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('6e159a91b7.mp3', audio_key), sort_order = 48
where type = 'kana' and front = 'ぐ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'げ', 'ge', 'ge', null, null, 'hiragana', null, 'N5', '9167af511d.mp3', 49
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'げ' and c.script = 'hiragana');
update public.cards set back = 'ge', romaji = 'ge', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('9167af511d.mp3', audio_key), sort_order = 49
where type = 'kana' and front = 'げ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ご', 'go', 'go', null, null, 'hiragana', null, 'N5', '27a87259d9.mp3', 50
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ご' and c.script = 'hiragana');
update public.cards set back = 'go', romaji = 'go', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('27a87259d9.mp3', audio_key), sort_order = 50
where type = 'kana' and front = 'ご' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ざ', 'za', 'za', null, null, 'hiragana', null, 'N5', 'd08b423295.mp3', 51
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ざ' and c.script = 'hiragana');
update public.cards set back = 'za', romaji = 'za', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('d08b423295.mp3', audio_key), sort_order = 51
where type = 'kana' and front = 'ざ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'じ', 'ji', 'ji', null, null, 'hiragana', null, 'N5', '41f11fe610.mp3', 52
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'じ' and c.script = 'hiragana');
update public.cards set back = 'ji', romaji = 'ji', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('41f11fe610.mp3', audio_key), sort_order = 52
where type = 'kana' and front = 'じ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ず', 'zu', 'zu', null, null, 'hiragana', null, 'N5', 'e77eb4831e.mp3', 53
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ず' and c.script = 'hiragana');
update public.cards set back = 'zu', romaji = 'zu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('e77eb4831e.mp3', audio_key), sort_order = 53
where type = 'kana' and front = 'ず' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぜ', 'ze', 'ze', null, null, 'hiragana', null, 'N5', '8759dfeb91.mp3', 54
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぜ' and c.script = 'hiragana');
update public.cards set back = 'ze', romaji = 'ze', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('8759dfeb91.mp3', audio_key), sort_order = 54
where type = 'kana' and front = 'ぜ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぞ', 'zo', 'zo', null, null, 'hiragana', null, 'N5', 'bad314622d.mp3', 55
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぞ' and c.script = 'hiragana');
update public.cards set back = 'zo', romaji = 'zo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('bad314622d.mp3', audio_key), sort_order = 55
where type = 'kana' and front = 'ぞ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'だ', 'da', 'da', null, null, 'hiragana', null, 'N5', 'b3d236275f.mp3', 56
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'だ' and c.script = 'hiragana');
update public.cards set back = 'da', romaji = 'da', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('b3d236275f.mp3', audio_key), sort_order = 56
where type = 'kana' and front = 'だ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぢ', 'ji', 'ji', null, null, 'hiragana', null, 'N5', '139b8c6e1d.mp3', 57
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぢ' and c.script = 'hiragana');
update public.cards set back = 'ji', romaji = 'ji', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('139b8c6e1d.mp3', audio_key), sort_order = 57
where type = 'kana' and front = 'ぢ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'づ', 'zu', 'zu', null, null, 'hiragana', null, 'N5', '600f5ab1c0.mp3', 58
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'づ' and c.script = 'hiragana');
update public.cards set back = 'zu', romaji = 'zu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('600f5ab1c0.mp3', audio_key), sort_order = 58
where type = 'kana' and front = 'づ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'で', 'de', 'de', null, null, 'hiragana', null, 'N5', '7350618fce.mp3', 59
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'で' and c.script = 'hiragana');
update public.cards set back = 'de', romaji = 'de', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('7350618fce.mp3', audio_key), sort_order = 59
where type = 'kana' and front = 'で' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ど', 'do', 'do', null, null, 'hiragana', null, 'N5', '76504d6136.mp3', 60
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ど' and c.script = 'hiragana');
update public.cards set back = 'do', romaji = 'do', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('76504d6136.mp3', audio_key), sort_order = 60
where type = 'kana' and front = 'ど' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ば', 'ba', 'ba', null, null, 'hiragana', null, 'N5', 'd8c158e0a2.mp3', 61
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ば' and c.script = 'hiragana');
update public.cards set back = 'ba', romaji = 'ba', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('d8c158e0a2.mp3', audio_key), sort_order = 61
where type = 'kana' and front = 'ば' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'び', 'bi', 'bi', null, null, 'hiragana', null, 'N5', '5fb5aba499.mp3', 62
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'び' and c.script = 'hiragana');
update public.cards set back = 'bi', romaji = 'bi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('5fb5aba499.mp3', audio_key), sort_order = 62
where type = 'kana' and front = 'び' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぶ', 'bu', 'bu', null, null, 'hiragana', null, 'N5', '82b3fbb771.mp3', 63
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぶ' and c.script = 'hiragana');
update public.cards set back = 'bu', romaji = 'bu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('82b3fbb771.mp3', audio_key), sort_order = 63
where type = 'kana' and front = 'ぶ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'べ', 'be', 'be', null, null, 'hiragana', null, 'N5', 'eefc5770b9.mp3', 64
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'べ' and c.script = 'hiragana');
update public.cards set back = 'be', romaji = 'be', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('eefc5770b9.mp3', audio_key), sort_order = 64
where type = 'kana' and front = 'べ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぼ', 'bo', 'bo', null, null, 'hiragana', null, 'N5', '7ebddc8507.mp3', 65
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぼ' and c.script = 'hiragana');
update public.cards set back = 'bo', romaji = 'bo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('7ebddc8507.mp3', audio_key), sort_order = 65
where type = 'kana' and front = 'ぼ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぱ', 'pa', 'pa', null, null, 'hiragana', null, 'N5', '81223f8ee5.mp3', 66
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぱ' and c.script = 'hiragana');
update public.cards set back = 'pa', romaji = 'pa', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('81223f8ee5.mp3', audio_key), sort_order = 66
where type = 'kana' and front = 'ぱ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぴ', 'pi', 'pi', null, null, 'hiragana', null, 'N5', '749766f43a.mp3', 67
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぴ' and c.script = 'hiragana');
update public.cards set back = 'pi', romaji = 'pi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('749766f43a.mp3', audio_key), sort_order = 67
where type = 'kana' and front = 'ぴ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぷ', 'pu', 'pu', null, null, 'hiragana', null, 'N5', '224fecb162.mp3', 68
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぷ' and c.script = 'hiragana');
update public.cards set back = 'pu', romaji = 'pu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('224fecb162.mp3', audio_key), sort_order = 68
where type = 'kana' and front = 'ぷ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぺ', 'pe', 'pe', null, null, 'hiragana', null, 'N5', 'bd1d804433.mp3', 69
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぺ' and c.script = 'hiragana');
update public.cards set back = 'pe', romaji = 'pe', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('bd1d804433.mp3', audio_key), sort_order = 69
where type = 'kana' and front = 'ぺ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぽ', 'po', 'po', null, null, 'hiragana', null, 'N5', '06b58547dc.mp3', 70
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぽ' and c.script = 'hiragana');
update public.cards set back = 'po', romaji = 'po', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('06b58547dc.mp3', audio_key), sort_order = 70
where type = 'kana' and front = 'ぽ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'きゃ', 'kya', 'kya', null, null, 'hiragana', null, 'N5', 'b2b7e45bf3.mp3', 71
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'きゃ' and c.script = 'hiragana');
update public.cards set back = 'kya', romaji = 'kya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('b2b7e45bf3.mp3', audio_key), sort_order = 71
where type = 'kana' and front = 'きゃ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'きゅ', 'kyu', 'kyu', null, null, 'hiragana', null, 'N5', '298ab383a4.mp3', 72
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'きゅ' and c.script = 'hiragana');
update public.cards set back = 'kyu', romaji = 'kyu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('298ab383a4.mp3', audio_key), sort_order = 72
where type = 'kana' and front = 'きゅ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'きょ', 'kyo', 'kyo', null, null, 'hiragana', null, 'N5', 'd9ee3c16a6.mp3', 73
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'きょ' and c.script = 'hiragana');
update public.cards set back = 'kyo', romaji = 'kyo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('d9ee3c16a6.mp3', audio_key), sort_order = 73
where type = 'kana' and front = 'きょ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'しゃ', 'sha', 'sha', null, null, 'hiragana', null, 'N5', 'b6e3f9666c.mp3', 74
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'しゃ' and c.script = 'hiragana');
update public.cards set back = 'sha', romaji = 'sha', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('b6e3f9666c.mp3', audio_key), sort_order = 74
where type = 'kana' and front = 'しゃ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'しゅ', 'shu', 'shu', null, null, 'hiragana', null, 'N5', '64d0737038.mp3', 75
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'しゅ' and c.script = 'hiragana');
update public.cards set back = 'shu', romaji = 'shu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('64d0737038.mp3', audio_key), sort_order = 75
where type = 'kana' and front = 'しゅ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'しょ', 'sho', 'sho', null, null, 'hiragana', null, 'N5', '7a5aea5515.mp3', 76
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'しょ' and c.script = 'hiragana');
update public.cards set back = 'sho', romaji = 'sho', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('7a5aea5515.mp3', audio_key), sort_order = 76
where type = 'kana' and front = 'しょ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ちゃ', 'cha', 'cha', null, null, 'hiragana', null, 'N5', '062957be36.mp3', 77
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ちゃ' and c.script = 'hiragana');
update public.cards set back = 'cha', romaji = 'cha', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('062957be36.mp3', audio_key), sort_order = 77
where type = 'kana' and front = 'ちゃ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ちゅ', 'chu', 'chu', null, null, 'hiragana', null, 'N5', '619fdc4f93.mp3', 78
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ちゅ' and c.script = 'hiragana');
update public.cards set back = 'chu', romaji = 'chu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('619fdc4f93.mp3', audio_key), sort_order = 78
where type = 'kana' and front = 'ちゅ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ちょ', 'cho', 'cho', null, null, 'hiragana', null, 'N5', '4def51326a.mp3', 79
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ちょ' and c.script = 'hiragana');
update public.cards set back = 'cho', romaji = 'cho', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('4def51326a.mp3', audio_key), sort_order = 79
where type = 'kana' and front = 'ちょ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'にゃ', 'nya', 'nya', null, null, 'hiragana', null, 'N5', 'be4c29664d.mp3', 80
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'にゃ' and c.script = 'hiragana');
update public.cards set back = 'nya', romaji = 'nya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('be4c29664d.mp3', audio_key), sort_order = 80
where type = 'kana' and front = 'にゃ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'にゅ', 'nyu', 'nyu', null, null, 'hiragana', null, 'N5', '658da3d97e.mp3', 81
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'にゅ' and c.script = 'hiragana');
update public.cards set back = 'nyu', romaji = 'nyu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('658da3d97e.mp3', audio_key), sort_order = 81
where type = 'kana' and front = 'にゅ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'にょ', 'nyo', 'nyo', null, null, 'hiragana', null, 'N5', '0954bcc575.mp3', 82
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'にょ' and c.script = 'hiragana');
update public.cards set back = 'nyo', romaji = 'nyo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('0954bcc575.mp3', audio_key), sort_order = 82
where type = 'kana' and front = 'にょ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ひゃ', 'hya', 'hya', null, null, 'hiragana', null, 'N5', 'f28cd0be88.mp3', 83
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ひゃ' and c.script = 'hiragana');
update public.cards set back = 'hya', romaji = 'hya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('f28cd0be88.mp3', audio_key), sort_order = 83
where type = 'kana' and front = 'ひゃ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ひゅ', 'hyu', 'hyu', null, null, 'hiragana', null, 'N5', 'e0e6bdfbd6.mp3', 84
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ひゅ' and c.script = 'hiragana');
update public.cards set back = 'hyu', romaji = 'hyu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('e0e6bdfbd6.mp3', audio_key), sort_order = 84
where type = 'kana' and front = 'ひゅ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ひょ', 'hyo', 'hyo', null, null, 'hiragana', null, 'N5', '0627f89093.mp3', 85
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ひょ' and c.script = 'hiragana');
update public.cards set back = 'hyo', romaji = 'hyo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('0627f89093.mp3', audio_key), sort_order = 85
where type = 'kana' and front = 'ひょ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'みゃ', 'mya', 'mya', null, null, 'hiragana', null, 'N5', '0eb0633f6c.mp3', 86
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'みゃ' and c.script = 'hiragana');
update public.cards set back = 'mya', romaji = 'mya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('0eb0633f6c.mp3', audio_key), sort_order = 86
where type = 'kana' and front = 'みゃ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'みゅ', 'myu', 'myu', null, null, 'hiragana', null, 'N5', '5bd384349a.mp3', 87
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'みゅ' and c.script = 'hiragana');
update public.cards set back = 'myu', romaji = 'myu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('5bd384349a.mp3', audio_key), sort_order = 87
where type = 'kana' and front = 'みゅ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'みょ', 'myo', 'myo', null, null, 'hiragana', null, 'N5', '6617e33d95.mp3', 88
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'みょ' and c.script = 'hiragana');
update public.cards set back = 'myo', romaji = 'myo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('6617e33d95.mp3', audio_key), sort_order = 88
where type = 'kana' and front = 'みょ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'りゃ', 'rya', 'rya', null, null, 'hiragana', null, 'N5', 'f58558332c.mp3', 89
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'りゃ' and c.script = 'hiragana');
update public.cards set back = 'rya', romaji = 'rya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('f58558332c.mp3', audio_key), sort_order = 89
where type = 'kana' and front = 'りゃ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'りゅ', 'ryu', 'ryu', null, null, 'hiragana', null, 'N5', '73c41f0e48.mp3', 90
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'りゅ' and c.script = 'hiragana');
update public.cards set back = 'ryu', romaji = 'ryu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('73c41f0e48.mp3', audio_key), sort_order = 90
where type = 'kana' and front = 'りゅ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'りょ', 'ryo', 'ryo', null, null, 'hiragana', null, 'N5', '1ab62bb6d7.mp3', 91
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'りょ' and c.script = 'hiragana');
update public.cards set back = 'ryo', romaji = 'ryo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('1ab62bb6d7.mp3', audio_key), sort_order = 91
where type = 'kana' and front = 'りょ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぎゃ', 'gya', 'gya', null, null, 'hiragana', null, 'N5', '95e3d0ad8f.mp3', 92
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぎゃ' and c.script = 'hiragana');
update public.cards set back = 'gya', romaji = 'gya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('95e3d0ad8f.mp3', audio_key), sort_order = 92
where type = 'kana' and front = 'ぎゃ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぎゅ', 'gyu', 'gyu', null, null, 'hiragana', null, 'N5', '81a5e9e8a0.mp3', 93
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぎゅ' and c.script = 'hiragana');
update public.cards set back = 'gyu', romaji = 'gyu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('81a5e9e8a0.mp3', audio_key), sort_order = 93
where type = 'kana' and front = 'ぎゅ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぎょ', 'gyo', 'gyo', null, null, 'hiragana', null, 'N5', '08831cb24c.mp3', 94
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぎょ' and c.script = 'hiragana');
update public.cards set back = 'gyo', romaji = 'gyo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('08831cb24c.mp3', audio_key), sort_order = 94
where type = 'kana' and front = 'ぎょ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'じゃ', 'ja', 'ja', null, null, 'hiragana', null, 'N5', 'd91490197b.mp3', 95
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'じゃ' and c.script = 'hiragana');
update public.cards set back = 'ja', romaji = 'ja', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('d91490197b.mp3', audio_key), sort_order = 95
where type = 'kana' and front = 'じゃ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'じゅ', 'ju', 'ju', null, null, 'hiragana', null, 'N5', '567ca1db79.mp3', 96
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'じゅ' and c.script = 'hiragana');
update public.cards set back = 'ju', romaji = 'ju', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('567ca1db79.mp3', audio_key), sort_order = 96
where type = 'kana' and front = 'じゅ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'じょ', 'jo', 'jo', null, null, 'hiragana', null, 'N5', '1157598384.mp3', 97
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'じょ' and c.script = 'hiragana');
update public.cards set back = 'jo', romaji = 'jo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('1157598384.mp3', audio_key), sort_order = 97
where type = 'kana' and front = 'じょ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'びゃ', 'bya', 'bya', null, null, 'hiragana', null, 'N5', '4d8780b09f.mp3', 98
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'びゃ' and c.script = 'hiragana');
update public.cards set back = 'bya', romaji = 'bya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('4d8780b09f.mp3', audio_key), sort_order = 98
where type = 'kana' and front = 'びゃ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'びゅ', 'byu', 'byu', null, null, 'hiragana', null, 'N5', '747dbd8ebc.mp3', 99
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'びゅ' and c.script = 'hiragana');
update public.cards set back = 'byu', romaji = 'byu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('747dbd8ebc.mp3', audio_key), sort_order = 99
where type = 'kana' and front = 'びゅ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'びょ', 'byo', 'byo', null, null, 'hiragana', null, 'N5', '0a1cc845fa.mp3', 100
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'びょ' and c.script = 'hiragana');
update public.cards set back = 'byo', romaji = 'byo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('0a1cc845fa.mp3', audio_key), sort_order = 100
where type = 'kana' and front = 'びょ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぴゃ', 'pya', 'pya', null, null, 'hiragana', null, 'N5', 'ef826d2af5.mp3', 101
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぴゃ' and c.script = 'hiragana');
update public.cards set back = 'pya', romaji = 'pya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('ef826d2af5.mp3', audio_key), sort_order = 101
where type = 'kana' and front = 'ぴゃ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぴゅ', 'pyu', 'pyu', null, null, 'hiragana', null, 'N5', '984576b5ce.mp3', 102
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぴゅ' and c.script = 'hiragana');
update public.cards set back = 'pyu', romaji = 'pyu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('984576b5ce.mp3', audio_key), sort_order = 102
where type = 'kana' and front = 'ぴゅ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ぴょ', 'pyo', 'pyo', null, null, 'hiragana', null, 'N5', '220216f18a.mp3', 103
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ぴょ' and c.script = 'hiragana');
update public.cards set back = 'pyo', romaji = 'pyo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('220216f18a.mp3', audio_key), sort_order = 103
where type = 'kana' and front = 'ぴょ' and script = 'hiragana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ア', 'a', 'a', null, null, 'katakana', null, 'N5', '98fdfc0a74.mp3', 0
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ア' and c.script = 'katakana');
update public.cards set back = 'a', romaji = 'a', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('98fdfc0a74.mp3', audio_key), sort_order = 0
where type = 'kana' and front = 'ア' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'イ', 'i', 'i', null, null, 'katakana', null, 'N5', '3c01c77f19.mp3', 1
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'イ' and c.script = 'katakana');
update public.cards set back = 'i', romaji = 'i', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('3c01c77f19.mp3', audio_key), sort_order = 1
where type = 'kana' and front = 'イ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ウ', 'u', 'u', null, null, 'katakana', null, 'N5', 'af2b29a995.mp3', 2
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ウ' and c.script = 'katakana');
update public.cards set back = 'u', romaji = 'u', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('af2b29a995.mp3', audio_key), sort_order = 2
where type = 'kana' and front = 'ウ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'エ', 'e', 'e', null, null, 'katakana', null, 'N5', 'a60311a2fc.mp3', 3
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'エ' and c.script = 'katakana');
update public.cards set back = 'e', romaji = 'e', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('a60311a2fc.mp3', audio_key), sort_order = 3
where type = 'kana' and front = 'エ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'オ', 'o', 'o', null, null, 'katakana', null, 'N5', 'ac6bc7de71.mp3', 4
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'オ' and c.script = 'katakana');
update public.cards set back = 'o', romaji = 'o', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('ac6bc7de71.mp3', audio_key), sort_order = 4
where type = 'kana' and front = 'オ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'カ', 'ka', 'ka', null, null, 'katakana', null, 'N5', '288c9e0771.mp3', 5
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'カ' and c.script = 'katakana');
update public.cards set back = 'ka', romaji = 'ka', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('288c9e0771.mp3', audio_key), sort_order = 5
where type = 'kana' and front = 'カ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'キ', 'ki', 'ki', null, null, 'katakana', null, 'N5', '27acc76c00.mp3', 6
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'キ' and c.script = 'katakana');
update public.cards set back = 'ki', romaji = 'ki', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('27acc76c00.mp3', audio_key), sort_order = 6
where type = 'kana' and front = 'キ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ク', 'ku', 'ku', null, null, 'katakana', null, 'N5', 'ac94e11218.mp3', 7
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ク' and c.script = 'katakana');
update public.cards set back = 'ku', romaji = 'ku', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('ac94e11218.mp3', audio_key), sort_order = 7
where type = 'kana' and front = 'ク' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ケ', 'ke', 'ke', null, null, 'katakana', null, 'N5', 'd32afeb0ab.mp3', 8
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ケ' and c.script = 'katakana');
update public.cards set back = 'ke', romaji = 'ke', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('d32afeb0ab.mp3', audio_key), sort_order = 8
where type = 'kana' and front = 'ケ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'コ', 'ko', 'ko', null, null, 'katakana', null, 'N5', '91714b00e5.mp3', 9
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'コ' and c.script = 'katakana');
update public.cards set back = 'ko', romaji = 'ko', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('91714b00e5.mp3', audio_key), sort_order = 9
where type = 'kana' and front = 'コ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'サ', 'sa', 'sa', null, null, 'katakana', null, 'N5', '7a4faed063.mp3', 10
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'サ' and c.script = 'katakana');
update public.cards set back = 'sa', romaji = 'sa', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('7a4faed063.mp3', audio_key), sort_order = 10
where type = 'kana' and front = 'サ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'シ', 'shi', 'shi', null, null, 'katakana', null, 'N5', '812f45bfcf.mp3', 11
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'シ' and c.script = 'katakana');
update public.cards set back = 'shi', romaji = 'shi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('812f45bfcf.mp3', audio_key), sort_order = 11
where type = 'kana' and front = 'シ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ス', 'su', 'su', null, null, 'katakana', null, 'N5', '5b8252a1e9.mp3', 12
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ス' and c.script = 'katakana');
update public.cards set back = 'su', romaji = 'su', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('5b8252a1e9.mp3', audio_key), sort_order = 12
where type = 'kana' and front = 'ス' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'セ', 'se', 'se', null, null, 'katakana', null, 'N5', 'e1c730bd83.mp3', 13
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'セ' and c.script = 'katakana');
update public.cards set back = 'se', romaji = 'se', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('e1c730bd83.mp3', audio_key), sort_order = 13
where type = 'kana' and front = 'セ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ソ', 'so', 'so', null, null, 'katakana', null, 'N5', 'b345d8cc83.mp3', 14
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ソ' and c.script = 'katakana');
update public.cards set back = 'so', romaji = 'so', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('b345d8cc83.mp3', audio_key), sort_order = 14
where type = 'kana' and front = 'ソ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'タ', 'ta', 'ta', null, null, 'katakana', null, 'N5', 'cf4d17f99d.mp3', 15
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'タ' and c.script = 'katakana');
update public.cards set back = 'ta', romaji = 'ta', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('cf4d17f99d.mp3', audio_key), sort_order = 15
where type = 'kana' and front = 'タ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'チ', 'chi', 'chi', null, null, 'katakana', null, 'N5', 'e022bea2e9.mp3', 16
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'チ' and c.script = 'katakana');
update public.cards set back = 'chi', romaji = 'chi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('e022bea2e9.mp3', audio_key), sort_order = 16
where type = 'kana' and front = 'チ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ツ', 'tsu', 'tsu', null, null, 'katakana', null, 'N5', '0c414c812b.mp3', 17
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ツ' and c.script = 'katakana');
update public.cards set back = 'tsu', romaji = 'tsu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('0c414c812b.mp3', audio_key), sort_order = 17
where type = 'kana' and front = 'ツ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'テ', 'te', 'te', null, null, 'katakana', null, 'N5', 'e2d9706115.mp3', 18
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'テ' and c.script = 'katakana');
update public.cards set back = 'te', romaji = 'te', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('e2d9706115.mp3', audio_key), sort_order = 18
where type = 'kana' and front = 'テ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ト', 'to', 'to', null, null, 'katakana', null, 'N5', 'a986a7bc9e.mp3', 19
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ト' and c.script = 'katakana');
update public.cards set back = 'to', romaji = 'to', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('a986a7bc9e.mp3', audio_key), sort_order = 19
where type = 'kana' and front = 'ト' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ナ', 'na', 'na', null, null, 'katakana', null, 'N5', '478d2f9eb1.mp3', 20
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ナ' and c.script = 'katakana');
update public.cards set back = 'na', romaji = 'na', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('478d2f9eb1.mp3', audio_key), sort_order = 20
where type = 'kana' and front = 'ナ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ニ', 'ni', 'ni', null, null, 'katakana', null, 'N5', 'de3d1ecc94.mp3', 21
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ニ' and c.script = 'katakana');
update public.cards set back = 'ni', romaji = 'ni', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('de3d1ecc94.mp3', audio_key), sort_order = 21
where type = 'kana' and front = 'ニ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヌ', 'nu', 'nu', null, null, 'katakana', null, 'N5', 'ad142ed057.mp3', 22
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヌ' and c.script = 'katakana');
update public.cards set back = 'nu', romaji = 'nu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('ad142ed057.mp3', audio_key), sort_order = 22
where type = 'kana' and front = 'ヌ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ネ', 'ne', 'ne', null, null, 'katakana', null, 'N5', '3a104bbe56.mp3', 23
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ネ' and c.script = 'katakana');
update public.cards set back = 'ne', romaji = 'ne', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('3a104bbe56.mp3', audio_key), sort_order = 23
where type = 'kana' and front = 'ネ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ノ', 'no', 'no', null, null, 'katakana', null, 'N5', '56377d14d4.mp3', 24
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ノ' and c.script = 'katakana');
update public.cards set back = 'no', romaji = 'no', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('56377d14d4.mp3', audio_key), sort_order = 24
where type = 'kana' and front = 'ノ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ハ', 'ha', 'ha', null, null, 'katakana', null, 'N5', '35104655d4.mp3', 25
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ハ' and c.script = 'katakana');
update public.cards set back = 'ha', romaji = 'ha', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('35104655d4.mp3', audio_key), sort_order = 25
where type = 'kana' and front = 'ハ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヒ', 'hi', 'hi', null, null, 'katakana', null, 'N5', '469e92c9cf.mp3', 26
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヒ' and c.script = 'katakana');
update public.cards set back = 'hi', romaji = 'hi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('469e92c9cf.mp3', audio_key), sort_order = 26
where type = 'kana' and front = 'ヒ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'フ', 'fu', 'fu', null, null, 'katakana', null, 'N5', '382a438fd4.mp3', 27
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'フ' and c.script = 'katakana');
update public.cards set back = 'fu', romaji = 'fu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('382a438fd4.mp3', audio_key), sort_order = 27
where type = 'kana' and front = 'フ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヘ', 'he', 'he', null, null, 'katakana', null, 'N5', '5cf428be44.mp3', 28
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヘ' and c.script = 'katakana');
update public.cards set back = 'he', romaji = 'he', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('5cf428be44.mp3', audio_key), sort_order = 28
where type = 'kana' and front = 'ヘ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ホ', 'ho', 'ho', null, null, 'katakana', null, 'N5', '5a340fe475.mp3', 29
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ホ' and c.script = 'katakana');
update public.cards set back = 'ho', romaji = 'ho', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('5a340fe475.mp3', audio_key), sort_order = 29
where type = 'kana' and front = 'ホ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'マ', 'ma', 'ma', null, null, 'katakana', null, 'N5', '400805e5a9.mp3', 30
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'マ' and c.script = 'katakana');
update public.cards set back = 'ma', romaji = 'ma', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('400805e5a9.mp3', audio_key), sort_order = 30
where type = 'kana' and front = 'マ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ミ', 'mi', 'mi', null, null, 'katakana', null, 'N5', '1c5425dae8.mp3', 31
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ミ' and c.script = 'katakana');
update public.cards set back = 'mi', romaji = 'mi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('1c5425dae8.mp3', audio_key), sort_order = 31
where type = 'kana' and front = 'ミ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ム', 'mu', 'mu', null, null, 'katakana', null, 'N5', '50029791cb.mp3', 32
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ム' and c.script = 'katakana');
update public.cards set back = 'mu', romaji = 'mu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('50029791cb.mp3', audio_key), sort_order = 32
where type = 'kana' and front = 'ム' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'メ', 'me', 'me', null, null, 'katakana', null, 'N5', '634540f05d.mp3', 33
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'メ' and c.script = 'katakana');
update public.cards set back = 'me', romaji = 'me', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('634540f05d.mp3', audio_key), sort_order = 33
where type = 'kana' and front = 'メ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'モ', 'mo', 'mo', null, null, 'katakana', null, 'N5', '3c6945772d.mp3', 34
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'モ' and c.script = 'katakana');
update public.cards set back = 'mo', romaji = 'mo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('3c6945772d.mp3', audio_key), sort_order = 34
where type = 'kana' and front = 'モ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヤ', 'ya', 'ya', null, null, 'katakana', null, 'N5', 'bdab1b1739.mp3', 35
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヤ' and c.script = 'katakana');
update public.cards set back = 'ya', romaji = 'ya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('bdab1b1739.mp3', audio_key), sort_order = 35
where type = 'kana' and front = 'ヤ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ユ', 'yu', 'yu', null, null, 'katakana', null, 'N5', '44567171f3.mp3', 36
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ユ' and c.script = 'katakana');
update public.cards set back = 'yu', romaji = 'yu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('44567171f3.mp3', audio_key), sort_order = 36
where type = 'kana' and front = 'ユ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヨ', 'yo', 'yo', null, null, 'katakana', null, 'N5', '6f46f7d4a2.mp3', 37
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヨ' and c.script = 'katakana');
update public.cards set back = 'yo', romaji = 'yo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('6f46f7d4a2.mp3', audio_key), sort_order = 37
where type = 'kana' and front = 'ヨ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ラ', 'ra', 'ra', null, null, 'katakana', null, 'N5', 'ba7526a5c0.mp3', 38
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ラ' and c.script = 'katakana');
update public.cards set back = 'ra', romaji = 'ra', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('ba7526a5c0.mp3', audio_key), sort_order = 38
where type = 'kana' and front = 'ラ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'リ', 'ri', 'ri', null, null, 'katakana', null, 'N5', '71d1c63e50.mp3', 39
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'リ' and c.script = 'katakana');
update public.cards set back = 'ri', romaji = 'ri', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('71d1c63e50.mp3', audio_key), sort_order = 39
where type = 'kana' and front = 'リ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ル', 'ru', 'ru', null, null, 'katakana', null, 'N5', 'ffab9d02a3.mp3', 40
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ル' and c.script = 'katakana');
update public.cards set back = 'ru', romaji = 'ru', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('ffab9d02a3.mp3', audio_key), sort_order = 40
where type = 'kana' and front = 'ル' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'レ', 're', 're', null, null, 'katakana', null, 'N5', 'df82f999c7.mp3', 41
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'レ' and c.script = 'katakana');
update public.cards set back = 're', romaji = 're', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('df82f999c7.mp3', audio_key), sort_order = 41
where type = 'kana' and front = 'レ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ロ', 'ro', 'ro', null, null, 'katakana', null, 'N5', 'eb766006ab.mp3', 42
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ロ' and c.script = 'katakana');
update public.cards set back = 'ro', romaji = 'ro', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('eb766006ab.mp3', audio_key), sort_order = 42
where type = 'kana' and front = 'ロ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ワ', 'wa', 'wa', null, null, 'katakana', null, 'N5', 'dedb707d83.mp3', 43
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ワ' and c.script = 'katakana');
update public.cards set back = 'wa', romaji = 'wa', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('dedb707d83.mp3', audio_key), sort_order = 43
where type = 'kana' and front = 'ワ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヲ', 'wo', 'wo', null, null, 'katakana', null, 'N5', 'eba95ba0c6.mp3', 44
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヲ' and c.script = 'katakana');
update public.cards set back = 'wo', romaji = 'wo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('eba95ba0c6.mp3', audio_key), sort_order = 44
where type = 'kana' and front = 'ヲ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ン', 'n', 'n', null, null, 'katakana', null, 'N5', '48a866bfda.mp3', 45
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ン' and c.script = 'katakana');
update public.cards set back = 'n', romaji = 'n', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('48a866bfda.mp3', audio_key), sort_order = 45
where type = 'kana' and front = 'ン' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ガ', 'ga', 'ga', null, null, 'katakana', null, 'N5', 'a142816563.mp3', 46
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ガ' and c.script = 'katakana');
update public.cards set back = 'ga', romaji = 'ga', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('a142816563.mp3', audio_key), sort_order = 46
where type = 'kana' and front = 'ガ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ギ', 'gi', 'gi', null, null, 'katakana', null, 'N5', '9a77c2df49.mp3', 47
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ギ' and c.script = 'katakana');
update public.cards set back = 'gi', romaji = 'gi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('9a77c2df49.mp3', audio_key), sort_order = 47
where type = 'kana' and front = 'ギ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'グ', 'gu', 'gu', null, null, 'katakana', null, 'N5', '6e159a91b7.mp3', 48
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'グ' and c.script = 'katakana');
update public.cards set back = 'gu', romaji = 'gu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('6e159a91b7.mp3', audio_key), sort_order = 48
where type = 'kana' and front = 'グ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ゲ', 'ge', 'ge', null, null, 'katakana', null, 'N5', '9167af511d.mp3', 49
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ゲ' and c.script = 'katakana');
update public.cards set back = 'ge', romaji = 'ge', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('9167af511d.mp3', audio_key), sort_order = 49
where type = 'kana' and front = 'ゲ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ゴ', 'go', 'go', null, null, 'katakana', null, 'N5', '27a87259d9.mp3', 50
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ゴ' and c.script = 'katakana');
update public.cards set back = 'go', romaji = 'go', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('27a87259d9.mp3', audio_key), sort_order = 50
where type = 'kana' and front = 'ゴ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ザ', 'za', 'za', null, null, 'katakana', null, 'N5', 'd08b423295.mp3', 51
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ザ' and c.script = 'katakana');
update public.cards set back = 'za', romaji = 'za', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('d08b423295.mp3', audio_key), sort_order = 51
where type = 'kana' and front = 'ザ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ジ', 'ji', 'ji', null, null, 'katakana', null, 'N5', '41f11fe610.mp3', 52
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ジ' and c.script = 'katakana');
update public.cards set back = 'ji', romaji = 'ji', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('41f11fe610.mp3', audio_key), sort_order = 52
where type = 'kana' and front = 'ジ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ズ', 'zu', 'zu', null, null, 'katakana', null, 'N5', 'e77eb4831e.mp3', 53
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ズ' and c.script = 'katakana');
update public.cards set back = 'zu', romaji = 'zu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('e77eb4831e.mp3', audio_key), sort_order = 53
where type = 'kana' and front = 'ズ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ゼ', 'ze', 'ze', null, null, 'katakana', null, 'N5', '8759dfeb91.mp3', 54
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ゼ' and c.script = 'katakana');
update public.cards set back = 'ze', romaji = 'ze', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('8759dfeb91.mp3', audio_key), sort_order = 54
where type = 'kana' and front = 'ゼ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ゾ', 'zo', 'zo', null, null, 'katakana', null, 'N5', 'bad314622d.mp3', 55
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ゾ' and c.script = 'katakana');
update public.cards set back = 'zo', romaji = 'zo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('bad314622d.mp3', audio_key), sort_order = 55
where type = 'kana' and front = 'ゾ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ダ', 'da', 'da', null, null, 'katakana', null, 'N5', 'b3d236275f.mp3', 56
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ダ' and c.script = 'katakana');
update public.cards set back = 'da', romaji = 'da', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('b3d236275f.mp3', audio_key), sort_order = 56
where type = 'kana' and front = 'ダ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヂ', 'ji', 'ji', null, null, 'katakana', null, 'N5', '139b8c6e1d.mp3', 57
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヂ' and c.script = 'katakana');
update public.cards set back = 'ji', romaji = 'ji', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('139b8c6e1d.mp3', audio_key), sort_order = 57
where type = 'kana' and front = 'ヂ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヅ', 'zu', 'zu', null, null, 'katakana', null, 'N5', '600f5ab1c0.mp3', 58
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヅ' and c.script = 'katakana');
update public.cards set back = 'zu', romaji = 'zu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('600f5ab1c0.mp3', audio_key), sort_order = 58
where type = 'kana' and front = 'ヅ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'デ', 'de', 'de', null, null, 'katakana', null, 'N5', '7350618fce.mp3', 59
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'デ' and c.script = 'katakana');
update public.cards set back = 'de', romaji = 'de', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('7350618fce.mp3', audio_key), sort_order = 59
where type = 'kana' and front = 'デ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ド', 'do', 'do', null, null, 'katakana', null, 'N5', '76504d6136.mp3', 60
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ド' and c.script = 'katakana');
update public.cards set back = 'do', romaji = 'do', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('76504d6136.mp3', audio_key), sort_order = 60
where type = 'kana' and front = 'ド' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'バ', 'ba', 'ba', null, null, 'katakana', null, 'N5', 'd8c158e0a2.mp3', 61
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'バ' and c.script = 'katakana');
update public.cards set back = 'ba', romaji = 'ba', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('d8c158e0a2.mp3', audio_key), sort_order = 61
where type = 'kana' and front = 'バ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ビ', 'bi', 'bi', null, null, 'katakana', null, 'N5', '5fb5aba499.mp3', 62
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ビ' and c.script = 'katakana');
update public.cards set back = 'bi', romaji = 'bi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('5fb5aba499.mp3', audio_key), sort_order = 62
where type = 'kana' and front = 'ビ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ブ', 'bu', 'bu', null, null, 'katakana', null, 'N5', '82b3fbb771.mp3', 63
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ブ' and c.script = 'katakana');
update public.cards set back = 'bu', romaji = 'bu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('82b3fbb771.mp3', audio_key), sort_order = 63
where type = 'kana' and front = 'ブ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ベ', 'be', 'be', null, null, 'katakana', null, 'N5', 'eefc5770b9.mp3', 64
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ベ' and c.script = 'katakana');
update public.cards set back = 'be', romaji = 'be', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('eefc5770b9.mp3', audio_key), sort_order = 64
where type = 'kana' and front = 'ベ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ボ', 'bo', 'bo', null, null, 'katakana', null, 'N5', '7ebddc8507.mp3', 65
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ボ' and c.script = 'katakana');
update public.cards set back = 'bo', romaji = 'bo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('7ebddc8507.mp3', audio_key), sort_order = 65
where type = 'kana' and front = 'ボ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'パ', 'pa', 'pa', null, null, 'katakana', null, 'N5', '81223f8ee5.mp3', 66
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'パ' and c.script = 'katakana');
update public.cards set back = 'pa', romaji = 'pa', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('81223f8ee5.mp3', audio_key), sort_order = 66
where type = 'kana' and front = 'パ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ピ', 'pi', 'pi', null, null, 'katakana', null, 'N5', '749766f43a.mp3', 67
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ピ' and c.script = 'katakana');
update public.cards set back = 'pi', romaji = 'pi', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('749766f43a.mp3', audio_key), sort_order = 67
where type = 'kana' and front = 'ピ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'プ', 'pu', 'pu', null, null, 'katakana', null, 'N5', '224fecb162.mp3', 68
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'プ' and c.script = 'katakana');
update public.cards set back = 'pu', romaji = 'pu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('224fecb162.mp3', audio_key), sort_order = 68
where type = 'kana' and front = 'プ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ペ', 'pe', 'pe', null, null, 'katakana', null, 'N5', 'bd1d804433.mp3', 69
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ペ' and c.script = 'katakana');
update public.cards set back = 'pe', romaji = 'pe', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('bd1d804433.mp3', audio_key), sort_order = 69
where type = 'kana' and front = 'ペ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ポ', 'po', 'po', null, null, 'katakana', null, 'N5', '06b58547dc.mp3', 70
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ポ' and c.script = 'katakana');
update public.cards set back = 'po', romaji = 'po', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('06b58547dc.mp3', audio_key), sort_order = 70
where type = 'kana' and front = 'ポ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'キャ', 'kya', 'kya', null, null, 'katakana', null, 'N5', 'b2b7e45bf3.mp3', 71
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'キャ' and c.script = 'katakana');
update public.cards set back = 'kya', romaji = 'kya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('b2b7e45bf3.mp3', audio_key), sort_order = 71
where type = 'kana' and front = 'キャ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'キュ', 'kyu', 'kyu', null, null, 'katakana', null, 'N5', '298ab383a4.mp3', 72
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'キュ' and c.script = 'katakana');
update public.cards set back = 'kyu', romaji = 'kyu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('298ab383a4.mp3', audio_key), sort_order = 72
where type = 'kana' and front = 'キュ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'キョ', 'kyo', 'kyo', null, null, 'katakana', null, 'N5', 'd9ee3c16a6.mp3', 73
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'キョ' and c.script = 'katakana');
update public.cards set back = 'kyo', romaji = 'kyo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('d9ee3c16a6.mp3', audio_key), sort_order = 73
where type = 'kana' and front = 'キョ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'シャ', 'sha', 'sha', null, null, 'katakana', null, 'N5', 'b6e3f9666c.mp3', 74
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'シャ' and c.script = 'katakana');
update public.cards set back = 'sha', romaji = 'sha', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('b6e3f9666c.mp3', audio_key), sort_order = 74
where type = 'kana' and front = 'シャ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'シュ', 'shu', 'shu', null, null, 'katakana', null, 'N5', '64d0737038.mp3', 75
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'シュ' and c.script = 'katakana');
update public.cards set back = 'shu', romaji = 'shu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('64d0737038.mp3', audio_key), sort_order = 75
where type = 'kana' and front = 'シュ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ショ', 'sho', 'sho', null, null, 'katakana', null, 'N5', '7a5aea5515.mp3', 76
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ショ' and c.script = 'katakana');
update public.cards set back = 'sho', romaji = 'sho', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('7a5aea5515.mp3', audio_key), sort_order = 76
where type = 'kana' and front = 'ショ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'チャ', 'cha', 'cha', null, null, 'katakana', null, 'N5', '062957be36.mp3', 77
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'チャ' and c.script = 'katakana');
update public.cards set back = 'cha', romaji = 'cha', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('062957be36.mp3', audio_key), sort_order = 77
where type = 'kana' and front = 'チャ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'チュ', 'chu', 'chu', null, null, 'katakana', null, 'N5', '619fdc4f93.mp3', 78
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'チュ' and c.script = 'katakana');
update public.cards set back = 'chu', romaji = 'chu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('619fdc4f93.mp3', audio_key), sort_order = 78
where type = 'kana' and front = 'チュ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'チョ', 'cho', 'cho', null, null, 'katakana', null, 'N5', '4def51326a.mp3', 79
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'チョ' and c.script = 'katakana');
update public.cards set back = 'cho', romaji = 'cho', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('4def51326a.mp3', audio_key), sort_order = 79
where type = 'kana' and front = 'チョ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ニャ', 'nya', 'nya', null, null, 'katakana', null, 'N5', 'be4c29664d.mp3', 80
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ニャ' and c.script = 'katakana');
update public.cards set back = 'nya', romaji = 'nya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('be4c29664d.mp3', audio_key), sort_order = 80
where type = 'kana' and front = 'ニャ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ニュ', 'nyu', 'nyu', null, null, 'katakana', null, 'N5', '658da3d97e.mp3', 81
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ニュ' and c.script = 'katakana');
update public.cards set back = 'nyu', romaji = 'nyu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('658da3d97e.mp3', audio_key), sort_order = 81
where type = 'kana' and front = 'ニュ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ニョ', 'nyo', 'nyo', null, null, 'katakana', null, 'N5', '0954bcc575.mp3', 82
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ニョ' and c.script = 'katakana');
update public.cards set back = 'nyo', romaji = 'nyo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('0954bcc575.mp3', audio_key), sort_order = 82
where type = 'kana' and front = 'ニョ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヒャ', 'hya', 'hya', null, null, 'katakana', null, 'N5', 'f28cd0be88.mp3', 83
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヒャ' and c.script = 'katakana');
update public.cards set back = 'hya', romaji = 'hya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('f28cd0be88.mp3', audio_key), sort_order = 83
where type = 'kana' and front = 'ヒャ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヒュ', 'hyu', 'hyu', null, null, 'katakana', null, 'N5', 'e0e6bdfbd6.mp3', 84
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヒュ' and c.script = 'katakana');
update public.cards set back = 'hyu', romaji = 'hyu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('e0e6bdfbd6.mp3', audio_key), sort_order = 84
where type = 'kana' and front = 'ヒュ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ヒョ', 'hyo', 'hyo', null, null, 'katakana', null, 'N5', '0627f89093.mp3', 85
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ヒョ' and c.script = 'katakana');
update public.cards set back = 'hyo', romaji = 'hyo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('0627f89093.mp3', audio_key), sort_order = 85
where type = 'kana' and front = 'ヒョ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ミャ', 'mya', 'mya', null, null, 'katakana', null, 'N5', '0eb0633f6c.mp3', 86
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ミャ' and c.script = 'katakana');
update public.cards set back = 'mya', romaji = 'mya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('0eb0633f6c.mp3', audio_key), sort_order = 86
where type = 'kana' and front = 'ミャ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ミュ', 'myu', 'myu', null, null, 'katakana', null, 'N5', '5bd384349a.mp3', 87
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ミュ' and c.script = 'katakana');
update public.cards set back = 'myu', romaji = 'myu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('5bd384349a.mp3', audio_key), sort_order = 87
where type = 'kana' and front = 'ミュ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ミョ', 'myo', 'myo', null, null, 'katakana', null, 'N5', '6617e33d95.mp3', 88
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ミョ' and c.script = 'katakana');
update public.cards set back = 'myo', romaji = 'myo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('6617e33d95.mp3', audio_key), sort_order = 88
where type = 'kana' and front = 'ミョ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'リャ', 'rya', 'rya', null, null, 'katakana', null, 'N5', 'f58558332c.mp3', 89
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'リャ' and c.script = 'katakana');
update public.cards set back = 'rya', romaji = 'rya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('f58558332c.mp3', audio_key), sort_order = 89
where type = 'kana' and front = 'リャ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'リュ', 'ryu', 'ryu', null, null, 'katakana', null, 'N5', '73c41f0e48.mp3', 90
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'リュ' and c.script = 'katakana');
update public.cards set back = 'ryu', romaji = 'ryu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('73c41f0e48.mp3', audio_key), sort_order = 90
where type = 'kana' and front = 'リュ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'リョ', 'ryo', 'ryo', null, null, 'katakana', null, 'N5', '1ab62bb6d7.mp3', 91
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'リョ' and c.script = 'katakana');
update public.cards set back = 'ryo', romaji = 'ryo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('1ab62bb6d7.mp3', audio_key), sort_order = 91
where type = 'kana' and front = 'リョ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ギャ', 'gya', 'gya', null, null, 'katakana', null, 'N5', '95e3d0ad8f.mp3', 92
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ギャ' and c.script = 'katakana');
update public.cards set back = 'gya', romaji = 'gya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('95e3d0ad8f.mp3', audio_key), sort_order = 92
where type = 'kana' and front = 'ギャ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ギュ', 'gyu', 'gyu', null, null, 'katakana', null, 'N5', '81a5e9e8a0.mp3', 93
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ギュ' and c.script = 'katakana');
update public.cards set back = 'gyu', romaji = 'gyu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('81a5e9e8a0.mp3', audio_key), sort_order = 93
where type = 'kana' and front = 'ギュ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ギョ', 'gyo', 'gyo', null, null, 'katakana', null, 'N5', '08831cb24c.mp3', 94
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ギョ' and c.script = 'katakana');
update public.cards set back = 'gyo', romaji = 'gyo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('08831cb24c.mp3', audio_key), sort_order = 94
where type = 'kana' and front = 'ギョ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ジャ', 'ja', 'ja', null, null, 'katakana', null, 'N5', 'd91490197b.mp3', 95
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ジャ' and c.script = 'katakana');
update public.cards set back = 'ja', romaji = 'ja', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('d91490197b.mp3', audio_key), sort_order = 95
where type = 'kana' and front = 'ジャ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ジュ', 'ju', 'ju', null, null, 'katakana', null, 'N5', '567ca1db79.mp3', 96
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ジュ' and c.script = 'katakana');
update public.cards set back = 'ju', romaji = 'ju', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('567ca1db79.mp3', audio_key), sort_order = 96
where type = 'kana' and front = 'ジュ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ジョ', 'jo', 'jo', null, null, 'katakana', null, 'N5', '1157598384.mp3', 97
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ジョ' and c.script = 'katakana');
update public.cards set back = 'jo', romaji = 'jo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('1157598384.mp3', audio_key), sort_order = 97
where type = 'kana' and front = 'ジョ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ビャ', 'bya', 'bya', null, null, 'katakana', null, 'N5', '4d8780b09f.mp3', 98
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ビャ' and c.script = 'katakana');
update public.cards set back = 'bya', romaji = 'bya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('4d8780b09f.mp3', audio_key), sort_order = 98
where type = 'kana' and front = 'ビャ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ビュ', 'byu', 'byu', null, null, 'katakana', null, 'N5', '747dbd8ebc.mp3', 99
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ビュ' and c.script = 'katakana');
update public.cards set back = 'byu', romaji = 'byu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('747dbd8ebc.mp3', audio_key), sort_order = 99
where type = 'kana' and front = 'ビュ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ビョ', 'byo', 'byo', null, null, 'katakana', null, 'N5', '0a1cc845fa.mp3', 100
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ビョ' and c.script = 'katakana');
update public.cards set back = 'byo', romaji = 'byo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('0a1cc845fa.mp3', audio_key), sort_order = 100
where type = 'kana' and front = 'ビョ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ピャ', 'pya', 'pya', null, null, 'katakana', null, 'N5', 'ef826d2af5.mp3', 101
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ピャ' and c.script = 'katakana');
update public.cards set back = 'pya', romaji = 'pya', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('ef826d2af5.mp3', audio_key), sort_order = 101
where type = 'kana' and front = 'ピャ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ピュ', 'pyu', 'pyu', null, null, 'katakana', null, 'N5', '984576b5ce.mp3', 102
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ピュ' and c.script = 'katakana');
update public.cards set back = 'pyu', romaji = 'pyu', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('984576b5ce.mp3', audio_key), sort_order = 102
where type = 'kana' and front = 'ピュ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kana', 'ピョ', 'pyo', 'pyo', null, null, 'katakana', null, 'N5', '220216f18a.mp3', 103
where not exists (select 1 from public.cards c where c.type = 'kana' and c.front = 'ピョ' and c.script = 'katakana');
update public.cards set back = 'pyo', romaji = 'pyo', example = null, example_id = null, theme = null, level = 'N5', audio_key = coalesce('220216f18a.mp3', audio_key), sort_order = 103
where type = 'kana' and front = 'ピョ' and script = 'katakana';
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '私', 'saya', 'watashi', '私は学生です。', 'Saya seorang pelajar.', null, 'orang', 'N5', 'b8020da03a.mp3', 0
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '私' and c.script is null);
update public.cards set back = 'saya', romaji = 'watashi', example = '私は学生です。', example_id = 'Saya seorang pelajar.', theme = 'orang', level = 'N5', audio_key = coalesce('b8020da03a.mp3', audio_key), sort_order = 0
where type = 'vocab' and front = '私' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'あなた', 'kamu; Anda', 'anata', 'あなたは学生ですか。', 'Apakah kamu pelajar?', null, 'orang', 'N5', '91cb527661.mp3', 1
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'あなた' and c.script is null);
update public.cards set back = 'kamu; Anda', romaji = 'anata', example = 'あなたは学生ですか。', example_id = 'Apakah kamu pelajar?', theme = 'orang', level = 'N5', audio_key = coalesce('91cb527661.mp3', audio_key), sort_order = 1
where type = 'vocab' and front = 'あなた' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '人', 'orang', 'hito', 'あの人は学生です。', 'Orang itu pelajar.', null, 'orang', 'N5', '2fb460b795.mp3', 2
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '人' and c.script is null);
update public.cards set back = 'orang', romaji = 'hito', example = 'あの人は学生です。', example_id = 'Orang itu pelajar.', theme = 'orang', level = 'N5', audio_key = coalesce('2fb460b795.mp3', audio_key), sort_order = 2
where type = 'vocab' and front = '人' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '学生', 'pelajar; mahasiswa', 'gakusei', '私は学生です。', 'Saya pelajar.', null, 'orang', 'N5', '58f16b7e12.mp3', 3
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '学生' and c.script is null);
update public.cards set back = 'pelajar; mahasiswa', romaji = 'gakusei', example = '私は学生です。', example_id = 'Saya pelajar.', theme = 'orang', level = 'N5', audio_key = coalesce('58f16b7e12.mp3', audio_key), sort_order = 3
where type = 'vocab' and front = '学生' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '先生', 'guru', 'sensei', '私の先生です。', 'Itu guru saya.', null, 'orang', 'N5', '4ca0d0546b.mp3', 4
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '先生' and c.script is null);
update public.cards set back = 'guru', romaji = 'sensei', example = '私の先生です。', example_id = 'Itu guru saya.', theme = 'orang', level = 'N5', audio_key = coalesce('4ca0d0546b.mp3', audio_key), sort_order = 4
where type = 'vocab' and front = '先生' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '学校', 'sekolah', 'gakkou', '学校は近いです。', 'Sekolahnya dekat.', null, 'tempat', 'N5', 'd969bf3c11.mp3', 5
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '学校' and c.script is null);
update public.cards set back = 'sekolah', romaji = 'gakkou', example = '学校は近いです。', example_id = 'Sekolahnya dekat.', theme = 'tempat', level = 'N5', audio_key = coalesce('d969bf3c11.mp3', audio_key), sort_order = 5
where type = 'vocab' and front = '学校' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '大学', 'universitas', 'daigaku', '大学で勉強します。', 'Saya belajar di universitas.', null, 'tempat', 'N5', '04d5f579ed.mp3', 6
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '大学' and c.script is null);
update public.cards set back = 'universitas', romaji = 'daigaku', example = '大学で勉強します。', example_id = 'Saya belajar di universitas.', theme = 'tempat', level = 'N5', audio_key = coalesce('04d5f579ed.mp3', audio_key), sort_order = 6
where type = 'vocab' and front = '大学' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '家族', 'keluarga', 'kazoku', '家族は五人です。', 'Keluarga saya lima orang.', null, 'orang', 'N5', '710a4d550b.mp3', 7
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '家族' and c.script is null);
update public.cards set back = 'keluarga', romaji = 'kazoku', example = '家族は五人です。', example_id = 'Keluarga saya lima orang.', theme = 'orang', level = 'N5', audio_key = coalesce('710a4d550b.mp3', audio_key), sort_order = 7
where type = 'vocab' and front = '家族' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '会社', 'perusahaan', 'kaisha', '父は会社員です。', 'Ayah saya karyawan perusahaan.', null, 'tempat', 'N5', '605cbfae56.mp3', 8
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '会社' and c.script is null);
update public.cards set back = 'perusahaan', romaji = 'kaisha', example = '父は会社員です。', example_id = 'Ayah saya karyawan perusahaan.', theme = 'tempat', level = 'N5', audio_key = coalesce('605cbfae56.mp3', audio_key), sort_order = 8
where type = 'vocab' and front = '会社' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '車', 'mobil', 'kuruma', '車で来ます。', 'Saya datang naik mobil.', null, 'benda', 'N5', 'd4af6eb1cc.mp3', 9
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '車' and c.script is null);
update public.cards set back = 'mobil', romaji = 'kuruma', example = '車で来ます。', example_id = 'Saya datang naik mobil.', theme = 'benda', level = 'N5', audio_key = coalesce('d4af6eb1cc.mp3', audio_key), sort_order = 9
where type = 'vocab' and front = '車' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '自転車', 'sepeda', 'jitensha', '自転車で学校へ行きます。', 'Saya pergi ke sekolah naik sepeda.', null, 'benda', 'N5', '211dddf921.mp3', 10
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '自転車' and c.script is null);
update public.cards set back = 'sepeda', romaji = 'jitensha', example = '自転車で学校へ行きます。', example_id = 'Saya pergi ke sekolah naik sepeda.', theme = 'benda', level = 'N5', audio_key = coalesce('211dddf921.mp3', audio_key), sort_order = 10
where type = 'vocab' and front = '自転車' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '電車', 'kereta listrik', 'densha', '電車で行きます。', 'Saya pergi naik kereta.', null, 'benda', 'N5', 'c5b48d951d.mp3', 11
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '電車' and c.script is null);
update public.cards set back = 'kereta listrik', romaji = 'densha', example = '電車で行きます。', example_id = 'Saya pergi naik kereta.', theme = 'benda', level = 'N5', audio_key = coalesce('c5b48d951d.mp3', audio_key), sort_order = 11
where type = 'vocab' and front = '電車' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '駅', 'stasiun', 'eki', '駅は近いです。', 'Stasiunnya dekat.', null, 'tempat', 'N5', '1f819272ac.mp3', 12
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '駅' and c.script is null);
update public.cards set back = 'stasiun', romaji = 'eki', example = '駅は近いです。', example_id = 'Stasiunnya dekat.', theme = 'tempat', level = 'N5', audio_key = coalesce('1f819272ac.mp3', audio_key), sort_order = 12
where type = 'vocab' and front = '駅' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '空港', 'bandara', 'kuukou', '空港へ行きます。', 'Saya pergi ke bandara.', null, 'tempat', 'N5', 'b61d3a1d51.mp3', 13
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '空港' and c.script is null);
update public.cards set back = 'bandara', romaji = 'kuukou', example = '空港へ行きます。', example_id = 'Saya pergi ke bandara.', theme = 'tempat', level = 'N5', audio_key = coalesce('b61d3a1d51.mp3', audio_key), sort_order = 13
where type = 'vocab' and front = '空港' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '病院', 'rumah sakit', 'byouin', '病院へ行きます。', 'Saya pergi ke rumah sakit.', null, 'tempat', 'N5', '0cad0571d4.mp3', 14
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '病院' and c.script is null);
update public.cards set back = 'rumah sakit', romaji = 'byouin', example = '病院へ行きます。', example_id = 'Saya pergi ke rumah sakit.', theme = 'tempat', level = 'N5', audio_key = coalesce('0cad0571d4.mp3', audio_key), sort_order = 14
where type = 'vocab' and front = '病院' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '銀行', 'bank', 'ginkou', '銀行は三時までです。', 'Bank buka sampai jam tiga.', null, 'tempat', 'N5', '8ea2b1a28d.mp3', 15
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '銀行' and c.script is null);
update public.cards set back = 'bank', romaji = 'ginkou', example = '銀行は三時までです。', example_id = 'Bank buka sampai jam tiga.', theme = 'tempat', level = 'N5', audio_key = coalesce('8ea2b1a28d.mp3', audio_key), sort_order = 15
where type = 'vocab' and front = '銀行' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '図書館', 'perpustakaan', 'toshokan', '図書館で勉強します。', 'Saya belajar di perpustakaan.', null, 'tempat', 'N5', '36f9f83211.mp3', 16
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '図書館' and c.script is null);
update public.cards set back = 'perpustakaan', romaji = 'toshokan', example = '図書館で勉強します。', example_id = 'Saya belajar di perpustakaan.', theme = 'tempat', level = 'N5', audio_key = coalesce('36f9f83211.mp3', audio_key), sort_order = 16
where type = 'vocab' and front = '図書館' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '公園', 'taman', 'kouen', '公園を散歩します。', 'Saya jalan-jalan di taman.', null, 'tempat', 'N5', '89db362627.mp3', 17
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '公園' and c.script is null);
update public.cards set back = 'taman', romaji = 'kouen', example = '公園を散歩します。', example_id = 'Saya jalan-jalan di taman.', theme = 'tempat', level = 'N5', audio_key = coalesce('89db362627.mp3', audio_key), sort_order = 17
where type = 'vocab' and front = '公園' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '本', 'buku', 'hon', '本を読みます。', 'Saya membaca buku.', null, 'benda', 'N5', '85e03a8cd4.mp3', 18
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '本' and c.script is null);
update public.cards set back = 'buku', romaji = 'hon', example = '本を読みます。', example_id = 'Saya membaca buku.', theme = 'benda', level = 'N5', audio_key = coalesce('85e03a8cd4.mp3', audio_key), sort_order = 18
where type = 'vocab' and front = '本' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '新聞', 'koran', 'shinbun', '朝、新聞を読みます。', 'Pagi hari saya membaca koran.', null, 'benda', 'N5', '4c1993fed8.mp3', 19
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '新聞' and c.script is null);
update public.cards set back = 'koran', romaji = 'shinbun', example = '朝、新聞を読みます。', example_id = 'Pagi hari saya membaca koran.', theme = 'benda', level = 'N5', audio_key = coalesce('4c1993fed8.mp3', audio_key), sort_order = 19
where type = 'vocab' and front = '新聞' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '電話', 'telepon', 'denwa', '電話をかけます。', 'Saya menelepon.', null, 'benda', 'N5', '78b47ae41b.mp3', 20
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '電話' and c.script is null);
update public.cards set back = 'telepon', romaji = 'denwa', example = '電話をかけます。', example_id = 'Saya menelepon.', theme = 'benda', level = 'N5', audio_key = coalesce('78b47ae41b.mp3', audio_key), sort_order = 20
where type = 'vocab' and front = '電話' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '時計', 'jam (arloji/dinding)', 'tokei', '時計を見ます。', 'Saya melihat jam.', null, 'waktu', 'N5', '554662dab3.mp3', 21
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '時計' and c.script is null);
update public.cards set back = 'jam (arloji/dinding)', romaji = 'tokei', example = '時計を見ます。', example_id = 'Saya melihat jam.', theme = 'waktu', level = 'N5', audio_key = coalesce('554662dab3.mp3', audio_key), sort_order = 21
where type = 'vocab' and front = '時計' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '鍵', 'kunci', 'kagi', '鍵をかけます。', 'Saya mengunci (pintu).', null, 'benda', 'N5', '2aa878d72a.mp3', 22
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '鍵' and c.script is null);
update public.cards set back = 'kunci', romaji = 'kagi', example = '鍵をかけます。', example_id = 'Saya mengunci (pintu).', theme = 'benda', level = 'N5', audio_key = coalesce('2aa878d72a.mp3', audio_key), sort_order = 22
where type = 'vocab' and front = '鍵' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '部屋', 'kamar', 'heya', '部屋は広いです。', 'Kamarnya luas.', null, 'tempat', 'N5', '3cf1c4713c.mp3', 23
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '部屋' and c.script is null);
update public.cards set back = 'kamar', romaji = 'heya', example = '部屋は広いです。', example_id = 'Kamarnya luas.', theme = 'tempat', level = 'N5', audio_key = coalesce('3cf1c4713c.mp3', audio_key), sort_order = 23
where type = 'vocab' and front = '部屋' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '家', 'rumah', 'ie', '家へ帰ります。', 'Saya pulang ke rumah.', null, 'tempat', 'N5', 'bf4e36ec42.mp3', 24
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '家' and c.script is null);
update public.cards set back = 'rumah', romaji = 'ie', example = '家へ帰ります。', example_id = 'Saya pulang ke rumah.', theme = 'tempat', level = 'N5', audio_key = coalesce('bf4e36ec42.mp3', audio_key), sort_order = 24
where type = 'vocab' and front = '家' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '店', 'toko', 'mise', '店は近いです。', 'Tokonya dekat.', null, 'tempat', 'N5', '6b25a3bc26.mp3', 25
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '店' and c.script is null);
update public.cards set back = 'toko', romaji = 'mise', example = '店は近いです。', example_id = 'Tokonya dekat.', theme = 'tempat', level = 'N5', audio_key = coalesce('6b25a3bc26.mp3', audio_key), sort_order = 25
where type = 'vocab' and front = '店' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '犬', 'anjing', 'inu', '犬が好きです。', 'Saya suka anjing.', null, 'alam', 'N5', '7269c3d529.mp3', 26
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '犬' and c.script is null);
update public.cards set back = 'anjing', romaji = 'inu', example = '犬が好きです。', example_id = 'Saya suka anjing.', theme = 'alam', level = 'N5', audio_key = coalesce('7269c3d529.mp3', audio_key), sort_order = 26
where type = 'vocab' and front = '犬' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '猫', 'kucing', 'neko', '猫は小さいです。', 'Kucingnya kecil.', null, 'alam', 'N5', 'd1ca85a1f5.mp3', 27
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '猫' and c.script is null);
update public.cards set back = 'kucing', romaji = 'neko', example = '猫は小さいです。', example_id = 'Kucingnya kecil.', theme = 'alam', level = 'N5', audio_key = coalesce('d1ca85a1f5.mp3', audio_key), sort_order = 27
where type = 'vocab' and front = '猫' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '鳥', 'burung', 'tori', '鳥が空を飛びます。', 'Burung terbang di langit.', null, 'alam', 'N5', '519b726bec.mp3', 28
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '鳥' and c.script is null);
update public.cards set back = 'burung', romaji = 'tori', example = '鳥が空を飛びます。', example_id = 'Burung terbang di langit.', theme = 'alam', level = 'N5', audio_key = coalesce('519b726bec.mp3', audio_key), sort_order = 28
where type = 'vocab' and front = '鳥' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '魚', 'ikan', 'sakana', '魚を食べます。', 'Saya makan ikan.', null, 'alam', 'N5', 'c9a3ad83d0.mp3', 29
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '魚' and c.script is null);
update public.cards set back = 'ikan', romaji = 'sakana', example = '魚を食べます。', example_id = 'Saya makan ikan.', theme = 'alam', level = 'N5', audio_key = coalesce('c9a3ad83d0.mp3', audio_key), sort_order = 29
where type = 'vocab' and front = '魚' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '山', 'gunung', 'yama', '山に登ります。', 'Saya mendaki gunung.', null, 'alam', 'N5', '5abad1d33b.mp3', 30
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '山' and c.script is null);
update public.cards set back = 'gunung', romaji = 'yama', example = '山に登ります。', example_id = 'Saya mendaki gunung.', theme = 'alam', level = 'N5', audio_key = coalesce('5abad1d33b.mp3', audio_key), sort_order = 30
where type = 'vocab' and front = '山' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '川', 'sungai', 'kawa', '川で泳ぎます。', 'Saya berenang di sungai.', null, 'alam', 'N5', '1d9015bd0f.mp3', 31
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '川' and c.script is null);
update public.cards set back = 'sungai', romaji = 'kawa', example = '川で泳ぎます。', example_id = 'Saya berenang di sungai.', theme = 'alam', level = 'N5', audio_key = coalesce('1d9015bd0f.mp3', audio_key), sort_order = 31
where type = 'vocab' and front = '川' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '海', 'laut', 'umi', '海は広いです。', 'Laut itu luas.', null, 'alam', 'N5', '20efa2e0e4.mp3', 32
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '海' and c.script is null);
update public.cards set back = 'laut', romaji = 'umi', example = '海は広いです。', example_id = 'Laut itu luas.', theme = 'alam', level = 'N5', audio_key = coalesce('20efa2e0e4.mp3', audio_key), sort_order = 32
where type = 'vocab' and front = '海' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '空', 'langit', 'sora', '空は青いです。', 'Langitnya biru.', null, 'alam', 'N5', '9ea4233c32.mp3', 33
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '空' and c.script is null);
update public.cards set back = 'langit', romaji = 'sora', example = '空は青いです。', example_id = 'Langitnya biru.', theme = 'alam', level = 'N5', audio_key = coalesce('9ea4233c32.mp3', audio_key), sort_order = 33
where type = 'vocab' and front = '空' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '雨', 'hujan', 'ame', '雨が降っています。', 'Sedang turun hujan.', null, 'alam', 'N5', 'd81b856426.mp3', 34
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '雨' and c.script is null);
update public.cards set back = 'hujan', romaji = 'ame', example = '雨が降っています。', example_id = 'Sedang turun hujan.', theme = 'alam', level = 'N5', audio_key = coalesce('d81b856426.mp3', audio_key), sort_order = 34
where type = 'vocab' and front = '雨' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '雪', 'salju', 'yuki', '雪が降ります。', 'Salju turun.', null, 'alam', 'N5', 'fa6dfc8e60.mp3', 35
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '雪' and c.script is null);
update public.cards set back = 'salju', romaji = 'yuki', example = '雪が降ります。', example_id = 'Salju turun.', theme = 'alam', level = 'N5', audio_key = coalesce('fa6dfc8e60.mp3', audio_key), sort_order = 35
where type = 'vocab' and front = '雪' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '風', 'angin', 'kaze', '風が強いです。', 'Anginnya kencang.', null, 'alam', 'N5', 'eeae999e9a.mp3', 36
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '風' and c.script is null);
update public.cards set back = 'angin', romaji = 'kaze', example = '風が強いです。', example_id = 'Anginnya kencang.', theme = 'alam', level = 'N5', audio_key = coalesce('eeae999e9a.mp3', audio_key), sort_order = 36
where type = 'vocab' and front = '風' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '花', 'bunga', 'hana', '花がきれいです。', 'Bunganya cantik.', null, 'alam', 'N5', 'e37121deba.mp3', 37
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '花' and c.script is null);
update public.cards set back = 'bunga', romaji = 'hana', example = '花がきれいです。', example_id = 'Bunganya cantik.', theme = 'alam', level = 'N5', audio_key = coalesce('e37121deba.mp3', audio_key), sort_order = 37
where type = 'vocab' and front = '花' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '木', 'pohon', 'ki', '木の下にいます。', 'Saya di bawah pohon.', null, 'alam', 'N5', '27acc76c00.mp3', 38
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '木' and c.script is null);
update public.cards set back = 'pohon', romaji = 'ki', example = '木の下にいます。', example_id = 'Saya di bawah pohon.', theme = 'alam', level = 'N5', audio_key = coalesce('27acc76c00.mp3', audio_key), sort_order = 38
where type = 'vocab' and front = '木' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '水', 'air', 'mizu', '水を飲みます。', 'Saya minum air.', null, 'makanan', 'N5', '1a3d0aa360.mp3', 39
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '水' and c.script is null);
update public.cards set back = 'air', romaji = 'mizu', example = '水を飲みます。', example_id = 'Saya minum air.', theme = 'makanan', level = 'N5', audio_key = coalesce('1a3d0aa360.mp3', audio_key), sort_order = 39
where type = 'vocab' and front = '水' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'お茶', 'teh', 'ocha', 'お茶をください。', 'Tolong tehnya.', null, 'makanan', 'N5', '23d07bd2dd.mp3', 40
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'お茶' and c.script is null);
update public.cards set back = 'teh', romaji = 'ocha', example = 'お茶をください。', example_id = 'Tolong tehnya.', theme = 'makanan', level = 'N5', audio_key = coalesce('23d07bd2dd.mp3', audio_key), sort_order = 40
where type = 'vocab' and front = 'お茶' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'ご飯', 'nasi; makanan', 'gohan', 'ご飯を食べます。', 'Saya makan nasi.', null, 'makanan', 'N5', '35206e7899.mp3', 41
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'ご飯' and c.script is null);
update public.cards set back = 'nasi; makanan', romaji = 'gohan', example = 'ご飯を食べます。', example_id = 'Saya makan nasi.', theme = 'makanan', level = 'N5', audio_key = coalesce('35206e7899.mp3', audio_key), sort_order = 41
where type = 'vocab' and front = 'ご飯' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'パン', 'roti', 'pan', 'パンが好きです。', 'Saya suka roti.', null, 'makanan', 'N5', '7fc267f6fb.mp3', 42
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'パン' and c.script is null);
update public.cards set back = 'roti', romaji = 'pan', example = 'パンが好きです。', example_id = 'Saya suka roti.', theme = 'makanan', level = 'N5', audio_key = coalesce('7fc267f6fb.mp3', audio_key), sort_order = 42
where type = 'vocab' and front = 'パン' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '肉', 'daging', 'niku', '肉を買います。', 'Saya membeli daging.', null, 'makanan', 'N5', '03fbadfbb0.mp3', 43
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '肉' and c.script is null);
update public.cards set back = 'daging', romaji = 'niku', example = '肉を買います。', example_id = 'Saya membeli daging.', theme = 'makanan', level = 'N5', audio_key = coalesce('03fbadfbb0.mp3', audio_key), sort_order = 43
where type = 'vocab' and front = '肉' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '牛乳', 'susu', 'gyuunyuu', '牛乳を飲みます。', 'Saya minum susu.', null, 'makanan', 'N5', '309edf148b.mp3', 44
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '牛乳' and c.script is null);
update public.cards set back = 'susu', romaji = 'gyuunyuu', example = '牛乳を飲みます。', example_id = 'Saya minum susu.', theme = 'makanan', level = 'N5', audio_key = coalesce('309edf148b.mp3', audio_key), sort_order = 44
where type = 'vocab' and front = '牛乳' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '卵', 'telur', 'tamago', '卵を食べます。', 'Saya makan telur.', null, 'makanan', 'N5', '7446c97eea.mp3', 45
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '卵' and c.script is null);
update public.cards set back = 'telur', romaji = 'tamago', example = '卵を食べます。', example_id = 'Saya makan telur.', theme = 'makanan', level = 'N5', audio_key = coalesce('7446c97eea.mp3', audio_key), sort_order = 45
where type = 'vocab' and front = '卵' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '果物', 'buah-buahan', 'kudamono', '果物が好きです。', 'Saya suka buah.', null, 'makanan', 'N5', 'f5a2cde1bf.mp3', 46
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '果物' and c.script is null);
update public.cards set back = 'buah-buahan', romaji = 'kudamono', example = '果物が好きです。', example_id = 'Saya suka buah.', theme = 'makanan', level = 'N5', audio_key = coalesce('f5a2cde1bf.mp3', audio_key), sort_order = 46
where type = 'vocab' and front = '果物' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'りんご', 'apel', 'ringo', 'りんごは赤いです。', 'Apelnya merah.', null, 'makanan', 'N5', 'f1810d35b9.mp3', 47
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'りんご' and c.script is null);
update public.cards set back = 'apel', romaji = 'ringo', example = 'りんごは赤いです。', example_id = 'Apelnya merah.', theme = 'makanan', level = 'N5', audio_key = coalesce('f1810d35b9.mp3', audio_key), sort_order = 47
where type = 'vocab' and front = 'りんご' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'みかん', 'jeruk', 'mikan', 'みかんを食べます。', 'Saya makan jeruk.', null, 'makanan', 'N5', 'ce1ed3cf06.mp3', 48
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'みかん' and c.script is null);
update public.cards set back = 'jeruk', romaji = 'mikan', example = 'みかんを食べます。', example_id = 'Saya makan jeruk.', theme = 'makanan', level = 'N5', audio_key = coalesce('ce1ed3cf06.mp3', audio_key), sort_order = 48
where type = 'vocab' and front = 'みかん' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'お金', 'uang', 'okane', 'お金がありません。', 'Saya tidak punya uang.', null, 'benda', 'N5', '9fadedc0ca.mp3', 49
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'お金' and c.script is null);
update public.cards set back = 'uang', romaji = 'okane', example = 'お金がありません。', example_id = 'Saya tidak punya uang.', theme = 'benda', level = 'N5', audio_key = coalesce('9fadedc0ca.mp3', audio_key), sort_order = 49
where type = 'vocab' and front = 'お金' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '辞書', 'kamus', 'jisho', '辞書を使います。', 'Saya memakai kamus.', null, 'benda', 'N5', '97666def0e.mp3', 50
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '辞書' and c.script is null);
update public.cards set back = 'kamus', romaji = 'jisho', example = '辞書を使います。', example_id = 'Saya memakai kamus.', theme = 'benda', level = 'N5', audio_key = coalesce('97666def0e.mp3', audio_key), sort_order = 50
where type = 'vocab' and front = '辞書' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '映画', 'film', 'eiga', '映画を見ます。', 'Saya menonton film.', null, 'benda', 'N5', 'e29f00262e.mp3', 51
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '映画' and c.script is null);
update public.cards set back = 'film', romaji = 'eiga', example = '映画を見ます。', example_id = 'Saya menonton film.', theme = 'benda', level = 'N5', audio_key = coalesce('e29f00262e.mp3', audio_key), sort_order = 51
where type = 'vocab' and front = '映画' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '今日', 'hari ini', 'kyou', '今日は暑いです。', 'Hari ini panas.', null, 'waktu', 'N5', '858a1996f8.mp3', 52
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '今日' and c.script is null);
update public.cards set back = 'hari ini', romaji = 'kyou', example = '今日は暑いです。', example_id = 'Hari ini panas.', theme = 'waktu', level = 'N5', audio_key = coalesce('858a1996f8.mp3', audio_key), sort_order = 52
where type = 'vocab' and front = '今日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '明日', 'besok', 'ashita', '明日来ます。', 'Saya datang besok.', null, 'waktu', 'N5', '542cc28807.mp3', 53
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '明日' and c.script is null);
update public.cards set back = 'besok', romaji = 'ashita', example = '明日来ます。', example_id = 'Saya datang besok.', theme = 'waktu', level = 'N5', audio_key = coalesce('542cc28807.mp3', audio_key), sort_order = 53
where type = 'vocab' and front = '明日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '昨日', 'kemarin', 'kinou', '昨日は雨でした。', 'Kemarin hujan.', null, 'waktu', 'N5', 'c1da837034.mp3', 54
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '昨日' and c.script is null);
update public.cards set back = 'kemarin', romaji = 'kinou', example = '昨日は雨でした。', example_id = 'Kemarin hujan.', theme = 'waktu', level = 'N5', audio_key = coalesce('c1da837034.mp3', audio_key), sort_order = 54
where type = 'vocab' and front = '昨日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '朝', 'pagi', 'asa', '朝ご飯を食べます。', 'Saya sarapan.', null, 'waktu', 'N5', '4dcc6bc4aa.mp3', 55
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '朝' and c.script is null);
update public.cards set back = 'pagi', romaji = 'asa', example = '朝ご飯を食べます。', example_id = 'Saya sarapan.', theme = 'waktu', level = 'N5', audio_key = coalesce('4dcc6bc4aa.mp3', audio_key), sort_order = 55
where type = 'vocab' and front = '朝' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '夜', 'malam', 'yoru', '夜は静かです。', 'Malam hari tenang.', null, 'waktu', 'N5', 'fdf618195b.mp3', 56
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '夜' and c.script is null);
update public.cards set back = 'malam', romaji = 'yoru', example = '夜は静かです。', example_id = 'Malam hari tenang.', theme = 'waktu', level = 'N5', audio_key = coalesce('fdf618195b.mp3', audio_key), sort_order = 56
where type = 'vocab' and front = '夜' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '今晩', 'malam ini', 'konban', '今晩、勉強します。', 'Malam ini saya belajar.', null, 'waktu', 'N5', 'a94007a0a9.mp3', 57
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '今晩' and c.script is null);
update public.cards set back = 'malam ini', romaji = 'konban', example = '今晩、勉強します。', example_id = 'Malam ini saya belajar.', theme = 'waktu', level = 'N5', audio_key = coalesce('a94007a0a9.mp3', audio_key), sort_order = 57
where type = 'vocab' and front = '今晩' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '午前', 'pagi (AM)', 'gozen', '午前九時に起きます。', 'Saya bangun jam 9 pagi.', null, 'waktu', 'N5', '172aebba3b.mp3', 58
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '午前' and c.script is null);
update public.cards set back = 'pagi (AM)', romaji = 'gozen', example = '午前九時に起きます。', example_id = 'Saya bangun jam 9 pagi.', theme = 'waktu', level = 'N5', audio_key = coalesce('172aebba3b.mp3', audio_key), sort_order = 58
where type = 'vocab' and front = '午前' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '午後', 'siang/sore (PM)', 'gogo', '午後三時に会います。', 'Kita bertemu jam 3 sore.', null, 'waktu', 'N5', '8338e52c2a.mp3', 59
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '午後' and c.script is null);
update public.cards set back = 'siang/sore (PM)', romaji = 'gogo', example = '午後三時に会います。', example_id = 'Kita bertemu jam 3 sore.', theme = 'waktu', level = 'N5', audio_key = coalesce('8338e52c2a.mp3', audio_key), sort_order = 59
where type = 'vocab' and front = '午後' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '毎日', 'setiap hari', 'mainichi', '毎日勉強します。', 'Saya belajar setiap hari.', null, 'waktu', 'N5', 'aa5d184403.mp3', 60
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '毎日' and c.script is null);
update public.cards set back = 'setiap hari', romaji = 'mainichi', example = '毎日勉強します。', example_id = 'Saya belajar setiap hari.', theme = 'waktu', level = 'N5', audio_key = coalesce('aa5d184403.mp3', audio_key), sort_order = 60
where type = 'vocab' and front = '毎日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '月曜日', 'Senin', 'getsuyoubi', '月曜日に学校へ行きます。', 'Hari Senin saya pergi ke sekolah.', null, 'waktu', 'N5', '13856bbf7c.mp3', 61
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '月曜日' and c.script is null);
update public.cards set back = 'Senin', romaji = 'getsuyoubi', example = '月曜日に学校へ行きます。', example_id = 'Hari Senin saya pergi ke sekolah.', theme = 'waktu', level = 'N5', audio_key = coalesce('13856bbf7c.mp3', audio_key), sort_order = 61
where type = 'vocab' and front = '月曜日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '火曜日', 'Selasa', 'kayoubi', '火曜日は休みです。', 'Hari Selasa libur.', null, 'waktu', 'N5', 'f99c2b5c53.mp3', 62
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '火曜日' and c.script is null);
update public.cards set back = 'Selasa', romaji = 'kayoubi', example = '火曜日は休みです。', example_id = 'Hari Selasa libur.', theme = 'waktu', level = 'N5', audio_key = coalesce('f99c2b5c53.mp3', audio_key), sort_order = 62
where type = 'vocab' and front = '火曜日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '水曜日', 'Rabu', 'suiyoubi', '水曜日に会います。', 'Kita bertemu hari Rabu.', null, 'waktu', 'N5', '18d9cd747a.mp3', 63
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '水曜日' and c.script is null);
update public.cards set back = 'Rabu', romaji = 'suiyoubi', example = '水曜日に会います。', example_id = 'Kita bertemu hari Rabu.', theme = 'waktu', level = 'N5', audio_key = coalesce('18d9cd747a.mp3', audio_key), sort_order = 63
where type = 'vocab' and front = '水曜日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '木曜日', 'Kamis', 'mokuyoubi', '木曜日はテストです。', 'Hari Kamis ada tes.', null, 'waktu', 'N5', '561867c6f7.mp3', 64
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '木曜日' and c.script is null);
update public.cards set back = 'Kamis', romaji = 'mokuyoubi', example = '木曜日はテストです。', example_id = 'Hari Kamis ada tes.', theme = 'waktu', level = 'N5', audio_key = coalesce('561867c6f7.mp3', audio_key), sort_order = 64
where type = 'vocab' and front = '木曜日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '金曜日', 'Jumat', 'kinyoubi', '金曜日に映画を見ます。', 'Hari Jumat saya menonton film.', null, 'waktu', 'N5', '0cbed1b755.mp3', 65
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '金曜日' and c.script is null);
update public.cards set back = 'Jumat', romaji = 'kinyoubi', example = '金曜日に映画を見ます。', example_id = 'Hari Jumat saya menonton film.', theme = 'waktu', level = 'N5', audio_key = coalesce('0cbed1b755.mp3', audio_key), sort_order = 65
where type = 'vocab' and front = '金曜日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '土曜日', 'Sabtu', 'doyoubi', '土曜日は休みます。', 'Hari Sabtu saya istirahat.', null, 'waktu', 'N5', 'd9ccde3f8f.mp3', 66
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '土曜日' and c.script is null);
update public.cards set back = 'Sabtu', romaji = 'doyoubi', example = '土曜日は休みます。', example_id = 'Hari Sabtu saya istirahat.', theme = 'waktu', level = 'N5', audio_key = coalesce('d9ccde3f8f.mp3', audio_key), sort_order = 66
where type = 'vocab' and front = '土曜日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '日曜日', 'Minggu', 'nichiyoubi', '日曜日に公園へ行きます。', 'Hari Minggu saya pergi ke taman.', null, 'waktu', 'N5', '8254487a7b.mp3', 67
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '日曜日' and c.script is null);
update public.cards set back = 'Minggu', romaji = 'nichiyoubi', example = '日曜日に公園へ行きます。', example_id = 'Hari Minggu saya pergi ke taman.', theme = 'waktu', level = 'N5', audio_key = coalesce('8254487a7b.mp3', audio_key), sort_order = 67
where type = 'vocab' and front = '日曜日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '誰', 'siapa', 'dare', 'あの人は誰ですか。', 'Orang itu siapa?', null, 'tanya', 'N5', '2fb84bb825.mp3', 68
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '誰' and c.script is null);
update public.cards set back = 'siapa', romaji = 'dare', example = 'あの人は誰ですか。', example_id = 'Orang itu siapa?', theme = 'tanya', level = 'N5', audio_key = coalesce('2fb84bb825.mp3', audio_key), sort_order = 68
where type = 'vocab' and front = '誰' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '何', 'apa', 'nani', 'これは何ですか。', 'Ini apa?', null, 'tanya', 'N5', '8d9d9a9c7f.mp3', 69
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '何' and c.script is null);
update public.cards set back = 'apa', romaji = 'nani', example = 'これは何ですか。', example_id = 'Ini apa?', theme = 'tanya', level = 'N5', audio_key = coalesce('8d9d9a9c7f.mp3', audio_key), sort_order = 69
where type = 'vocab' and front = '何' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'ここ', 'di sini', 'koko', 'ここに座ります。', 'Saya duduk di sini.', null, 'tanya', 'N5', 'c92a9d33a6.mp3', 70
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'ここ' and c.script is null);
update public.cards set back = 'di sini', romaji = 'koko', example = 'ここに座ります。', example_id = 'Saya duduk di sini.', theme = 'tanya', level = 'N5', audio_key = coalesce('c92a9d33a6.mp3', audio_key), sort_order = 70
where type = 'vocab' and front = 'ここ' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'そこ', 'di situ', 'soko', 'そこに本があります。', 'Di situ ada buku.', null, 'tanya', 'N5', '4114d1351d.mp3', 71
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'そこ' and c.script is null);
update public.cards set back = 'di situ', romaji = 'soko', example = 'そこに本があります。', example_id = 'Di situ ada buku.', theme = 'tanya', level = 'N5', audio_key = coalesce('4114d1351d.mp3', audio_key), sort_order = 71
where type = 'vocab' and front = 'そこ' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'あそこ', 'di sana', 'asoko', 'あそこは駅です。', 'Di sana itu stasiun.', null, 'tanya', 'N5', 'b1f9df0f30.mp3', 72
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'あそこ' and c.script is null);
update public.cards set back = 'di sana', romaji = 'asoko', example = 'あそこは駅です。', example_id = 'Di sana itu stasiun.', theme = 'tanya', level = 'N5', audio_key = coalesce('b1f9df0f30.mp3', audio_key), sort_order = 72
where type = 'vocab' and front = 'あそこ' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '右', 'kanan', 'migi', '右を見ます。', 'Saya melihat ke kanan.', null, 'posisi', 'N5', '85780a204d.mp3', 73
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '右' and c.script is null);
update public.cards set back = 'kanan', romaji = 'migi', example = '右を見ます。', example_id = 'Saya melihat ke kanan.', theme = 'posisi', level = 'N5', audio_key = coalesce('85780a204d.mp3', audio_key), sort_order = 73
where type = 'vocab' and front = '右' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '左', 'kiri', 'hidari', '左に曲がります。', 'Saya belok kiri.', null, 'posisi', 'N5', '162849cc94.mp3', 74
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '左' and c.script is null);
update public.cards set back = 'kiri', romaji = 'hidari', example = '左に曲がります。', example_id = 'Saya belok kiri.', theme = 'posisi', level = 'N5', audio_key = coalesce('162849cc94.mp3', audio_key), sort_order = 74
where type = 'vocab' and front = '左' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '上', 'atas', 'ue', '机の上に本があります。', 'Di atas meja ada buku.', null, 'posisi', 'N5', 'bae8a4bd8e.mp3', 75
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '上' and c.script is null);
update public.cards set back = 'atas', romaji = 'ue', example = '机の上に本があります。', example_id = 'Di atas meja ada buku.', theme = 'posisi', level = 'N5', audio_key = coalesce('bae8a4bd8e.mp3', audio_key), sort_order = 75
where type = 'vocab' and front = '上' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '下', 'bawah', 'shita', '猫は椅子の下にいます。', 'Kucing ada di bawah kursi.', null, 'posisi', 'N5', '98502b1443.mp3', 76
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '下' and c.script is null);
update public.cards set back = 'bawah', romaji = 'shita', example = '猫は椅子の下にいます。', example_id = 'Kucing ada di bawah kursi.', theme = 'posisi', level = 'N5', audio_key = coalesce('98502b1443.mp3', audio_key), sort_order = 76
where type = 'vocab' and front = '下' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '前', 'depan', 'mae', '駅の前にいます。', 'Saya di depan stasiun.', null, 'posisi', 'N5', '10de514f75.mp3', 77
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '前' and c.script is null);
update public.cards set back = 'depan', romaji = 'mae', example = '駅の前にいます。', example_id = 'Saya di depan stasiun.', theme = 'posisi', level = 'N5', audio_key = coalesce('10de514f75.mp3', audio_key), sort_order = 77
where type = 'vocab' and front = '前' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '大きい', 'besar', 'ookii', 'この家は大きいです。', 'Rumah ini besar.', null, 'sifat', 'N5', '8638ff4445.mp3', 78
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '大きい' and c.script is null);
update public.cards set back = 'besar', romaji = 'ookii', example = 'この家は大きいです。', example_id = 'Rumah ini besar.', theme = 'sifat', level = 'N5', audio_key = coalesce('8638ff4445.mp3', audio_key), sort_order = 78
where type = 'vocab' and front = '大きい' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '小さい', 'kecil', 'chiisai', '部屋は小さいです。', 'Kamarnya kecil.', null, 'sifat', 'N5', 'c8584afcd2.mp3', 79
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '小さい' and c.script is null);
update public.cards set back = 'kecil', romaji = 'chiisai', example = '部屋は小さいです。', example_id = 'Kamarnya kecil.', theme = 'sifat', level = 'N5', audio_key = coalesce('c8584afcd2.mp3', audio_key), sort_order = 79
where type = 'vocab' and front = '小さい' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '新しい', 'baru', 'atarashii', '新しい車です。', 'Ini mobil baru.', null, 'sifat', 'N5', '51073ad2e4.mp3', 80
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '新しい' and c.script is null);
update public.cards set back = 'baru', romaji = 'atarashii', example = '新しい車です。', example_id = 'Ini mobil baru.', theme = 'sifat', level = 'N5', audio_key = coalesce('51073ad2e4.mp3', audio_key), sort_order = 80
where type = 'vocab' and front = '新しい' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '古い', 'lama; tua (benda)', 'furui', '古い本です。', 'Ini buku lama.', null, 'sifat', 'N5', '0bb21d384d.mp3', 81
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '古い' and c.script is null);
update public.cards set back = 'lama; tua (benda)', romaji = 'furui', example = '古い本です。', example_id = 'Ini buku lama.', theme = 'sifat', level = 'N5', audio_key = coalesce('0bb21d384d.mp3', audio_key), sort_order = 81
where type = 'vocab' and front = '古い' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '高い', 'mahal; tinggi', 'takai', 'この時計は高いです。', 'Jam ini mahal.', null, 'sifat', 'N5', '3b4cc3f02f.mp3', 82
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '高い' and c.script is null);
update public.cards set back = 'mahal; tinggi', romaji = 'takai', example = 'この時計は高いです。', example_id = 'Jam ini mahal.', theme = 'sifat', level = 'N5', audio_key = coalesce('3b4cc3f02f.mp3', audio_key), sort_order = 82
where type = 'vocab' and front = '高い' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '安い', 'murah', 'yasui', 'この傘は安いです。', 'Payung ini murah.', null, 'sifat', 'N5', 'ae7eb22455.mp3', 83
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '安い' and c.script is null);
update public.cards set back = 'murah', romaji = 'yasui', example = 'この傘は安いです。', example_id = 'Payung ini murah.', theme = 'sifat', level = 'N5', audio_key = coalesce('ae7eb22455.mp3', audio_key), sort_order = 83
where type = 'vocab' and front = '安い' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '暑い', 'panas (cuaca)', 'atsui', '今日は暑いです。', 'Hari ini panas.', null, 'sifat', 'N5', 'f2bb1e2a7a.mp3', 84
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '暑い' and c.script is null);
update public.cards set back = 'panas (cuaca)', romaji = 'atsui', example = '今日は暑いです。', example_id = 'Hari ini panas.', theme = 'sifat', level = 'N5', audio_key = coalesce('f2bb1e2a7a.mp3', audio_key), sort_order = 84
where type = 'vocab' and front = '暑い' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '寒い', 'dingin (cuaca)', 'samui', '今日は寒いです。', 'Hari ini dingin.', null, 'sifat', 'N5', '5ff1c21752.mp3', 85
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '寒い' and c.script is null);
update public.cards set back = 'dingin (cuaca)', romaji = 'samui', example = '今日は寒いです。', example_id = 'Hari ini dingin.', theme = 'sifat', level = 'N5', audio_key = coalesce('5ff1c21752.mp3', audio_key), sort_order = 85
where type = 'vocab' and front = '寒い' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '忙しい', 'sibuk', 'isogashii', '今日は忙しいです。', 'Hari ini saya sibuk.', null, 'sifat', 'N5', '2b241e099e.mp3', 86
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '忙しい' and c.script is null);
update public.cards set back = 'sibuk', romaji = 'isogashii', example = '今日は忙しいです。', example_id = 'Hari ini saya sibuk.', theme = 'sifat', level = 'N5', audio_key = coalesce('2b241e099e.mp3', audio_key), sort_order = 86
where type = 'vocab' and front = '忙しい' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '楽しい', 'menyenangkan', 'tanoshii', 'パーティーは楽しかったです。', 'Pestanya menyenangkan.', null, 'sifat', 'N5', 'e2ed223cac.mp3', 87
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '楽しい' and c.script is null);
update public.cards set back = 'menyenangkan', romaji = 'tanoshii', example = 'パーティーは楽しかったです。', example_id = 'Pestanya menyenangkan.', theme = 'sifat', level = 'N5', audio_key = coalesce('e2ed223cac.mp3', audio_key), sort_order = 87
where type = 'vocab' and front = '楽しい' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'おいしい', 'enak', 'oishii', 'このケーキはおいしいです。', 'Kue ini enak.', null, 'makanan', 'N5', 'ac15ff1452.mp3', 88
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'おいしい' and c.script is null);
update public.cards set back = 'enak', romaji = 'oishii', example = 'このケーキはおいしいです。', example_id = 'Kue ini enak.', theme = 'makanan', level = 'N5', audio_key = coalesce('ac15ff1452.mp3', audio_key), sort_order = 88
where type = 'vocab' and front = 'おいしい' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '近い', 'dekat', 'chikai', '駅は近いです。', 'Stasiunnya dekat.', null, 'sifat', 'N5', '49c98b6f70.mp3', 89
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '近い' and c.script is null);
update public.cards set back = 'dekat', romaji = 'chikai', example = '駅は近いです。', example_id = 'Stasiunnya dekat.', theme = 'sifat', level = 'N5', audio_key = coalesce('49c98b6f70.mp3', audio_key), sort_order = 89
where type = 'vocab' and front = '近い' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '遠い', 'jauh', 'tooi', '学校は遠いです。', 'Sekolahnya jauh.', null, 'sifat', 'N5', '429a9494df.mp3', 90
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '遠い' and c.script is null);
update public.cards set back = 'jauh', romaji = 'tooi', example = '学校は遠いです。', example_id = 'Sekolahnya jauh.', theme = 'sifat', level = 'N5', audio_key = coalesce('429a9494df.mp3', audio_key), sort_order = 90
where type = 'vocab' and front = '遠い' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '行く', 'pergi', 'iku', '学校へ行きます。', 'Saya pergi ke sekolah.', null, 'kegiatan', 'N5', '3bfd96ad5e.mp3', 91
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '行く' and c.script is null);
update public.cards set back = 'pergi', romaji = 'iku', example = '学校へ行きます。', example_id = 'Saya pergi ke sekolah.', theme = 'kegiatan', level = 'N5', audio_key = coalesce('3bfd96ad5e.mp3', audio_key), sort_order = 91
where type = 'vocab' and front = '行く' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '来る', 'datang', 'kuru', '友達が来ます。', 'Teman saya datang.', null, 'kegiatan', 'N5', 'f9d2806efb.mp3', 92
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '来る' and c.script is null);
update public.cards set back = 'datang', romaji = 'kuru', example = '友達が来ます。', example_id = 'Teman saya datang.', theme = 'kegiatan', level = 'N5', audio_key = coalesce('f9d2806efb.mp3', audio_key), sort_order = 92
where type = 'vocab' and front = '来る' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '帰る', 'pulang', 'kaeru', '家へ帰ります。', 'Saya pulang ke rumah.', null, 'kegiatan', 'N5', 'f979a1270d.mp3', 93
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '帰る' and c.script is null);
update public.cards set back = 'pulang', romaji = 'kaeru', example = '家へ帰ります。', example_id = 'Saya pulang ke rumah.', theme = 'kegiatan', level = 'N5', audio_key = coalesce('f979a1270d.mp3', audio_key), sort_order = 93
where type = 'vocab' and front = '帰る' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '食べる', 'makan', 'taberu', 'パンを食べます。', 'Saya makan roti.', null, 'kegiatan', 'N5', '2e65baf82e.mp3', 94
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '食べる' and c.script is null);
update public.cards set back = 'makan', romaji = 'taberu', example = 'パンを食べます。', example_id = 'Saya makan roti.', theme = 'kegiatan', level = 'N5', audio_key = coalesce('2e65baf82e.mp3', audio_key), sort_order = 94
where type = 'vocab' and front = '食べる' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '飲む', 'minum', 'nomu', '水を飲みます。', 'Saya minum air.', null, 'kegiatan', 'N5', '12bf65896f.mp3', 95
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '飲む' and c.script is null);
update public.cards set back = 'minum', romaji = 'nomu', example = '水を飲みます。', example_id = 'Saya minum air.', theme = 'kegiatan', level = 'N5', audio_key = coalesce('12bf65896f.mp3', audio_key), sort_order = 95
where type = 'vocab' and front = '飲む' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '見る', 'melihat', 'miru', 'テレビを見ます。', 'Saya menonton TV.', null, 'kegiatan', 'N5', 'f9d31780d7.mp3', 96
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '見る' and c.script is null);
update public.cards set back = 'melihat', romaji = 'miru', example = 'テレビを見ます。', example_id = 'Saya menonton TV.', theme = 'kegiatan', level = 'N5', audio_key = coalesce('f9d31780d7.mp3', audio_key), sort_order = 96
where type = 'vocab' and front = '見る' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '聞く', 'mendengar; bertanya', 'kiku', '音楽を聞きます。', 'Saya mendengarkan musik.', null, 'kegiatan', 'N5', '1114ac602d.mp3', 97
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '聞く' and c.script is null);
update public.cards set back = 'mendengar; bertanya', romaji = 'kiku', example = '音楽を聞きます。', example_id = 'Saya mendengarkan musik.', theme = 'kegiatan', level = 'N5', audio_key = coalesce('1114ac602d.mp3', audio_key), sort_order = 97
where type = 'vocab' and front = '聞く' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '話す', 'berbicara', 'hanasu', '日本語を話します。', 'Saya berbicara bahasa Jepang.', null, 'kegiatan', 'N5', '9910ed03a6.mp3', 98
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '話す' and c.script is null);
update public.cards set back = 'berbicara', romaji = 'hanasu', example = '日本語を話します。', example_id = 'Saya berbicara bahasa Jepang.', theme = 'kegiatan', level = 'N5', audio_key = coalesce('9910ed03a6.mp3', audio_key), sort_order = 98
where type = 'vocab' and front = '話す' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '買う', 'membeli', 'kau', '本を買います。', 'Saya membeli buku.', null, 'kegiatan', 'N5', 'ba7fcc21bc.mp3', 99
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '買う' and c.script is null);
update public.cards set back = 'membeli', romaji = 'kau', example = '本を買います。', example_id = 'Saya membeli buku.', theme = 'kegiatan', level = 'N5', audio_key = coalesce('ba7fcc21bc.mp3', audio_key), sort_order = 99
where type = 'vocab' and front = '買う' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '友達', 'teman', 'tomodachi', '友達と話します。', 'Saya berbicara dengan teman.', null, 'orang', 'N5', 'fa04cb341f.mp3', 100
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '友達' and c.script is null);
update public.cards set back = 'teman', romaji = 'tomodachi', example = '友達と話します。', example_id = 'Saya berbicara dengan teman.', theme = 'orang', level = 'N5', audio_key = coalesce('fa04cb341f.mp3', audio_key), sort_order = 100
where type = 'vocab' and front = '友達' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '男の人', 'laki-laki; pria', 'otokonohito', 'あの男の人は先生です。', 'Pria itu adalah guru.', null, 'orang', 'N5', 'c643186df1.mp3', 101
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '男の人' and c.script is null);
update public.cards set back = 'laki-laki; pria', romaji = 'otokonohito', example = 'あの男の人は先生です。', example_id = 'Pria itu adalah guru.', theme = 'orang', level = 'N5', audio_key = coalesce('c643186df1.mp3', audio_key), sort_order = 101
where type = 'vocab' and front = '男の人' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '女の人', 'perempuan; wanita', 'onnanohito', 'あの女の人は親切です。', 'Wanita itu ramah.', null, 'orang', 'N5', '928429adb5.mp3', 102
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '女の人' and c.script is null);
update public.cards set back = 'perempuan; wanita', romaji = 'onnanohito', example = 'あの女の人は親切です。', example_id = 'Wanita itu ramah.', theme = 'orang', level = 'N5', audio_key = coalesce('928429adb5.mp3', audio_key), sort_order = 102
where type = 'vocab' and front = '女の人' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '子ども', 'anak-anak', 'kodomo', '公園に子どもがいます。', 'Di taman ada anak-anak.', null, 'orang', 'N5', 'bd26a67039.mp3', 103
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '子ども' and c.script is null);
update public.cards set back = 'anak-anak', romaji = 'kodomo', example = '公園に子どもがいます。', example_id = 'Di taman ada anak-anak.', theme = 'orang', level = 'N5', audio_key = coalesce('bd26a67039.mp3', audio_key), sort_order = 103
where type = 'vocab' and front = '子ども' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '父', 'ayah (sendiri)', 'chichi', '父は会社員です。', 'Ayah saya karyawan perusahaan.', null, 'orang', 'N5', '2d59d2ea91.mp3', 104
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '父' and c.script is null);
update public.cards set back = 'ayah (sendiri)', romaji = 'chichi', example = '父は会社員です。', example_id = 'Ayah saya karyawan perusahaan.', theme = 'orang', level = 'N5', audio_key = coalesce('2d59d2ea91.mp3', audio_key), sort_order = 104
where type = 'vocab' and front = '父' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '母', 'ibu (sendiri)', 'haha', '母は料理が上手です。', 'Ibu saya pandai memasak.', null, 'orang', 'N5', '0ef29b925c.mp3', 105
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '母' and c.script is null);
update public.cards set back = 'ibu (sendiri)', romaji = 'haha', example = '母は料理が上手です。', example_id = 'Ibu saya pandai memasak.', theme = 'orang', level = 'N5', audio_key = coalesce('0ef29b925c.mp3', audio_key), sort_order = 105
where type = 'vocab' and front = '母' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '医者', 'dokter', 'isha', '姉は医者です。', 'Kakak perempuan saya dokter.', null, 'orang', 'N5', 'b68960b205.mp3', 106
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '医者' and c.script is null);
update public.cards set back = 'dokter', romaji = 'isha', example = '姉は医者です。', example_id = 'Kakak perempuan saya dokter.', theme = 'orang', level = 'N5', audio_key = coalesce('b68960b205.mp3', audio_key), sort_order = 106
where type = 'vocab' and front = '医者' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '教室', 'ruang kelas', 'kyoushitsu', '教室に机があります。', 'Di ruang kelas ada meja.', null, 'tempat', 'N5', '7e12821a5b.mp3', 107
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '教室' and c.script is null);
update public.cards set back = 'ruang kelas', romaji = 'kyoushitsu', example = '教室に机があります。', example_id = 'Di ruang kelas ada meja.', theme = 'tempat', level = 'N5', audio_key = coalesce('7e12821a5b.mp3', audio_key), sort_order = 107
where type = 'vocab' and front = '教室' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '食堂', 'kantin; ruang makan', 'shokudou', '食堂で昼ご飯を食べます。', 'Saya makan siang di kantin.', null, 'tempat', 'N5', '813a882206.mp3', 108
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '食堂' and c.script is null);
update public.cards set back = 'kantin; ruang makan', romaji = 'shokudou', example = '食堂で昼ご飯を食べます。', example_id = 'Saya makan siang di kantin.', theme = 'tempat', level = 'N5', audio_key = coalesce('813a882206.mp3', audio_key), sort_order = 108
where type = 'vocab' and front = '食堂' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'トイレ', 'toilet; kamar kecil', 'toire', 'トイレはどこですか。', 'Toilet ada di mana?', null, 'tempat', 'N5', '4bdd080a82.mp3', 109
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'トイレ' and c.script is null);
update public.cards set back = 'toilet; kamar kecil', romaji = 'toire', example = 'トイレはどこですか。', example_id = 'Toilet ada di mana?', theme = 'tempat', level = 'N5', audio_key = coalesce('4bdd080a82.mp3', audio_key), sort_order = 109
where type = 'vocab' and front = 'トイレ' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '郵便局', 'kantor pos', 'yuubinkyoku', '銀行の隣に郵便局があります。', 'Di sebelah bank ada kantor pos.', null, 'tempat', 'N5', '022b7bdd18.mp3', 110
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '郵便局' and c.script is null);
update public.cards set back = 'kantor pos', romaji = 'yuubinkyoku', example = '銀行の隣に郵便局があります。', example_id = 'Di sebelah bank ada kantor pos.', theme = 'tempat', level = 'N5', audio_key = coalesce('022b7bdd18.mp3', audio_key), sort_order = 110
where type = 'vocab' and front = '郵便局' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'レストラン', 'restoran', 'resutoran', '駅前のレストランへ行きます。', 'Saya pergi ke restoran depan stasiun.', null, 'tempat', 'N5', 'a4e764301c.mp3', 111
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'レストラン' and c.script is null);
update public.cards set back = 'restoran', romaji = 'resutoran', example = '駅前のレストランへ行きます。', example_id = 'Saya pergi ke restoran depan stasiun.', theme = 'tempat', level = 'N5', audio_key = coalesce('a4e764301c.mp3', audio_key), sort_order = 111
where type = 'vocab' and front = 'レストラン' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '机', 'meja', 'tsukue', '机の上に辞書があります。', 'Di atas meja ada kamus.', null, 'benda', 'N5', '5e03737abb.mp3', 112
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '机' and c.script is null);
update public.cards set back = 'meja', romaji = 'tsukue', example = '机の上に辞書があります。', example_id = 'Di atas meja ada kamus.', theme = 'benda', level = 'N5', audio_key = coalesce('5e03737abb.mp3', audio_key), sort_order = 112
where type = 'vocab' and front = '机' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '椅子', 'kursi', 'isu', '椅子に座ります。', 'Saya duduk di kursi.', null, 'benda', 'N5', 'c5197e8401.mp3', 113
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '椅子' and c.script is null);
update public.cards set back = 'kursi', romaji = 'isu', example = '椅子に座ります。', example_id = 'Saya duduk di kursi.', theme = 'benda', level = 'N5', audio_key = coalesce('c5197e8401.mp3', audio_key), sort_order = 113
where type = 'vocab' and front = '椅子' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '鉛筆', 'pensil', 'enpitsu', '鉛筆で名前を書きます。', 'Saya menulis nama dengan pensil.', null, 'benda', 'N5', 'd3d3e4e3d1.mp3', 114
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '鉛筆' and c.script is null);
update public.cards set back = 'pensil', romaji = 'enpitsu', example = '鉛筆で名前を書きます。', example_id = 'Saya menulis nama dengan pensil.', theme = 'benda', level = 'N5', audio_key = coalesce('d3d3e4e3d1.mp3', audio_key), sort_order = 114
where type = 'vocab' and front = '鉛筆' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '傘', 'payung', 'kasa', '雨ですから傘を持ちます。', 'Karena hujan saya membawa payung.', null, 'benda', 'N5', '4eb7b7e8dd.mp3', 115
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '傘' and c.script is null);
update public.cards set back = 'payung', romaji = 'kasa', example = '雨ですから傘を持ちます。', example_id = 'Karena hujan saya membawa payung.', theme = 'benda', level = 'N5', audio_key = coalesce('4eb7b7e8dd.mp3', audio_key), sort_order = 115
where type = 'vocab' and front = '傘' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '鞄', 'tas', 'kaban', '鞄の中に鍵があります。', 'Di dalam tas ada kunci.', null, 'benda', 'N5', '090c4c1158.mp3', 116
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '鞄' and c.script is null);
update public.cards set back = 'tas', romaji = 'kaban', example = '鞄の中に鍵があります。', example_id = 'Di dalam tas ada kunci.', theme = 'benda', level = 'N5', audio_key = coalesce('090c4c1158.mp3', audio_key), sort_order = 116
where type = 'vocab' and front = '鞄' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '靴', 'sepatu', 'kutsu', '新しい靴を買いました。', 'Saya membeli sepatu baru.', null, 'benda', 'N5', '412905de62.mp3', 117
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '靴' and c.script is null);
update public.cards set back = 'sepatu', romaji = 'kutsu', example = '新しい靴を買いました。', example_id = 'Saya membeli sepatu baru.', theme = 'benda', level = 'N5', audio_key = coalesce('412905de62.mp3', audio_key), sort_order = 117
where type = 'vocab' and front = '靴' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '眼鏡', 'kacamata', 'megane', '眼鏡をかけて本を読みます。', 'Saya memakai kacamata lalu membaca buku.', null, 'benda', 'N5', '5254014950.mp3', 118
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '眼鏡' and c.script is null);
update public.cards set back = 'kacamata', romaji = 'megane', example = '眼鏡をかけて本を読みます。', example_id = 'Saya memakai kacamata lalu membaca buku.', theme = 'benda', level = 'N5', audio_key = coalesce('5254014950.mp3', audio_key), sort_order = 118
where type = 'vocab' and front = '眼鏡' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '春', 'musim semi', 'haru', '春に桜が咲きます。', 'Pada musim semi bunga sakura mekar.', null, 'alam', 'N5', '3f2dd2588d.mp3', 119
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '春' and c.script is null);
update public.cards set back = 'musim semi', romaji = 'haru', example = '春に桜が咲きます。', example_id = 'Pada musim semi bunga sakura mekar.', theme = 'alam', level = 'N5', audio_key = coalesce('3f2dd2588d.mp3', audio_key), sort_order = 119
where type = 'vocab' and front = '春' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '夏', 'musim panas', 'natsu', '夏はとても暑いです。', 'Musim panas sangat terik.', null, 'alam', 'N5', '52663976e0.mp3', 120
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '夏' and c.script is null);
update public.cards set back = 'musim panas', romaji = 'natsu', example = '夏はとても暑いです。', example_id = 'Musim panas sangat terik.', theme = 'alam', level = 'N5', audio_key = coalesce('52663976e0.mp3', audio_key), sort_order = 120
where type = 'vocab' and front = '夏' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '冬', 'musim dingin', 'fuyu', '冬に雪が降ります。', 'Pada musim dingin turun salju.', null, 'alam', 'N5', 'f7e47c223e.mp3', 121
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '冬' and c.script is null);
update public.cards set back = 'musim dingin', romaji = 'fuyu', example = '冬に雪が降ります。', example_id = 'Pada musim dingin turun salju.', theme = 'alam', level = 'N5', audio_key = coalesce('f7e47c223e.mp3', audio_key), sort_order = 121
where type = 'vocab' and front = '冬' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '野菜', 'sayuran', 'yasai', '毎日野菜を食べます。', 'Setiap hari saya makan sayur.', null, 'makanan', 'N5', '33fb5c3a81.mp3', 122
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '野菜' and c.script is null);
update public.cards set back = 'sayuran', romaji = 'yasai', example = '毎日野菜を食べます。', example_id = 'Setiap hari saya makan sayur.', theme = 'makanan', level = 'N5', audio_key = coalesce('33fb5c3a81.mp3', audio_key), sort_order = 122
where type = 'vocab' and front = '野菜' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'コーヒー', 'kopi', 'koohii', '朝、コーヒーを飲みます。', 'Pagi hari saya minum kopi.', null, 'makanan', 'N5', 'cab9ec7ba2.mp3', 123
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'コーヒー' and c.script is null);
update public.cards set back = 'kopi', romaji = 'koohii', example = '朝、コーヒーを飲みます。', example_id = 'Pagi hari saya minum kopi.', theme = 'makanan', level = 'N5', audio_key = coalesce('cab9ec7ba2.mp3', audio_key), sort_order = 123
where type = 'vocab' and front = 'コーヒー' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '紅茶', 'teh hitam', 'koucha', '午後は紅茶を飲みます。', 'Sore hari saya minum teh hitam.', null, 'makanan', 'N5', 'e1b97f478a.mp3', 124
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '紅茶' and c.script is null);
update public.cards set back = 'teh hitam', romaji = 'koucha', example = '午後は紅茶を飲みます。', example_id = 'Sore hari saya minum teh hitam.', theme = 'makanan', level = 'N5', audio_key = coalesce('e1b97f478a.mp3', audio_key), sort_order = 124
where type = 'vocab' and front = '紅茶' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '朝ご飯', 'sarapan', 'asagohan', '七時に朝ご飯を食べます。', 'Saya sarapan jam tujuh.', null, 'makanan', 'N5', '4d59411a11.mp3', 125
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '朝ご飯' and c.script is null);
update public.cards set back = 'sarapan', romaji = 'asagohan', example = '七時に朝ご飯を食べます。', example_id = 'Saya sarapan jam tujuh.', theme = 'makanan', level = 'N5', audio_key = coalesce('4d59411a11.mp3', audio_key), sort_order = 125
where type = 'vocab' and front = '朝ご飯' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '晩ご飯', 'makan malam', 'bangohan', '家族と晩ご飯を食べます。', 'Saya makan malam bersama keluarga.', null, 'makanan', 'N5', '4486b10e4f.mp3', 126
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '晩ご飯' and c.script is null);
update public.cards set back = 'makan malam', romaji = 'bangohan', example = '家族と晩ご飯を食べます。', example_id = 'Saya makan malam bersama keluarga.', theme = 'makanan', level = 'N5', audio_key = coalesce('4486b10e4f.mp3', audio_key), sort_order = 126
where type = 'vocab' and front = '晩ご飯' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '先週', 'minggu lalu', 'senshuu', '先週、映画を見ました。', 'Minggu lalu saya menonton film.', null, 'waktu', 'N5', '815d3b8775.mp3', 127
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '先週' and c.script is null);
update public.cards set back = 'minggu lalu', romaji = 'senshuu', example = '先週、映画を見ました。', example_id = 'Minggu lalu saya menonton film.', theme = 'waktu', level = 'N5', audio_key = coalesce('815d3b8775.mp3', audio_key), sort_order = 127
where type = 'vocab' and front = '先週' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '今週', 'minggu ini', 'konshuu', '今週は試験があります。', 'Minggu ini ada ujian.', null, 'waktu', 'N5', 'c7f92dac1d.mp3', 128
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '今週' and c.script is null);
update public.cards set back = 'minggu ini', romaji = 'konshuu', example = '今週は試験があります。', example_id = 'Minggu ini ada ujian.', theme = 'waktu', level = 'N5', audio_key = coalesce('c7f92dac1d.mp3', audio_key), sort_order = 128
where type = 'vocab' and front = '今週' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '来週', 'minggu depan', 'raishuu', '来週、東京へ行きます。', 'Minggu depan saya pergi ke Tokyo.', null, 'waktu', 'N5', '9d52e34237.mp3', 129
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '来週' and c.script is null);
update public.cards set back = 'minggu depan', romaji = 'raishuu', example = '来週、東京へ行きます。', example_id = 'Minggu depan saya pergi ke Tokyo.', theme = 'waktu', level = 'N5', audio_key = coalesce('9d52e34237.mp3', audio_key), sort_order = 129
where type = 'vocab' and front = '来週' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '去年', 'tahun lalu', 'kyonen', '去年、日本へ来ました。', 'Tahun lalu saya datang ke Jepang.', null, 'waktu', 'N5', '9f810066c7.mp3', 130
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '去年' and c.script is null);
update public.cards set back = 'tahun lalu', romaji = 'kyonen', example = '去年、日本へ来ました。', example_id = 'Tahun lalu saya datang ke Jepang.', theme = 'waktu', level = 'N5', audio_key = coalesce('9f810066c7.mp3', audio_key), sort_order = 130
where type = 'vocab' and front = '去年' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '今年', 'tahun ini', 'kotoshi', '今年、大学に入ります。', 'Tahun ini saya masuk universitas.', null, 'waktu', 'N5', '137570996a.mp3', 131
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '今年' and c.script is null);
update public.cards set back = 'tahun ini', romaji = 'kotoshi', example = '今年、大学に入ります。', example_id = 'Tahun ini saya masuk universitas.', theme = 'waktu', level = 'N5', audio_key = coalesce('137570996a.mp3', audio_key), sort_order = 131
where type = 'vocab' and front = '今年' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '来年', 'tahun depan', 'rainen', '来年、卒業します。', 'Tahun depan saya lulus.', null, 'waktu', 'N5', '1ecc559ba6.mp3', 132
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '来年' and c.script is null);
update public.cards set back = 'tahun depan', romaji = 'rainen', example = '来年、卒業します。', example_id = 'Tahun depan saya lulus.', theme = 'waktu', level = 'N5', audio_key = coalesce('1ecc559ba6.mp3', audio_key), sort_order = 132
where type = 'vocab' and front = '来年' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'どこ', 'di mana', 'doko', '駅はどこですか。', 'Stasiunnya di mana?', null, 'tanya', 'N5', '27b6a68a33.mp3', 133
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'どこ' and c.script is null);
update public.cards set back = 'di mana', romaji = 'doko', example = '駅はどこですか。', example_id = 'Stasiunnya di mana?', theme = 'tanya', level = 'N5', audio_key = coalesce('27b6a68a33.mp3', audio_key), sort_order = 133
where type = 'vocab' and front = 'どこ' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'いつ', 'kapan', 'itsu', 'いつ日本へ行きますか。', 'Kapan pergi ke Jepang?', null, 'tanya', 'N5', '2d6221baa7.mp3', 134
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'いつ' and c.script is null);
update public.cards set back = 'kapan', romaji = 'itsu', example = 'いつ日本へ行きますか。', example_id = 'Kapan pergi ke Jepang?', theme = 'tanya', level = 'N5', audio_key = coalesce('2d6221baa7.mp3', audio_key), sort_order = 134
where type = 'vocab' and front = 'いつ' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'いくら', 'berapa harga', 'ikura', 'この本はいくらですか。', 'Buku ini harganya berapa?', null, 'tanya', 'N5', 'b90e2e1a94.mp3', 135
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'いくら' and c.script is null);
update public.cards set back = 'berapa harga', romaji = 'ikura', example = 'この本はいくらですか。', example_id = 'Buku ini harganya berapa?', theme = 'tanya', level = 'N5', audio_key = coalesce('b90e2e1a94.mp3', audio_key), sort_order = 135
where type = 'vocab' and front = 'いくら' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'どう', 'bagaimana', 'dou', '日本の生活はどうですか。', 'Bagaimana kehidupan di Jepang?', null, 'tanya', 'N5', '95f7d9ec06.mp3', 136
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'どう' and c.script is null);
update public.cards set back = 'bagaimana', romaji = 'dou', example = '日本の生活はどうですか。', example_id = 'Bagaimana kehidupan di Jepang?', theme = 'tanya', level = 'N5', audio_key = coalesce('95f7d9ec06.mp3', audio_key), sort_order = 136
where type = 'vocab' and front = 'どう' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '後ろ', 'belakang', 'ushiro', '家の後ろに木があります。', 'Di belakang rumah ada pohon.', null, 'posisi', 'N5', '8ee358d887.mp3', 137
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '後ろ' and c.script is null);
update public.cards set back = 'belakang', romaji = 'ushiro', example = '家の後ろに木があります。', example_id = 'Di belakang rumah ada pohon.', theme = 'posisi', level = 'N5', audio_key = coalesce('8ee358d887.mp3', audio_key), sort_order = 137
where type = 'vocab' and front = '後ろ' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '中', 'dalam', 'naka', '部屋の中に猫がいます。', 'Di dalam kamar ada kucing.', null, 'posisi', 'N5', 'ba6a92ca9a.mp3', 138
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '中' and c.script is null);
update public.cards set back = 'dalam', romaji = 'naka', example = '部屋の中に猫がいます。', example_id = 'Di dalam kamar ada kucing.', theme = 'posisi', level = 'N5', audio_key = coalesce('ba6a92ca9a.mp3', audio_key), sort_order = 138
where type = 'vocab' and front = '中' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '外', 'luar', 'soto', '外は少し寒いです。', 'Di luar agak dingin.', null, 'posisi', 'N5', 'a8f7560f87.mp3', 139
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '外' and c.script is null);
update public.cards set back = 'luar', romaji = 'soto', example = '外は少し寒いです。', example_id = 'Di luar agak dingin.', theme = 'posisi', level = 'N5', audio_key = coalesce('a8f7560f87.mp3', audio_key), sort_order = 139
where type = 'vocab' and front = '外' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '隣', 'sebelah', 'tonari', '銀行の隣に店があります。', 'Di sebelah bank ada toko.', null, 'posisi', 'N5', '2d67074e11.mp3', 140
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '隣' and c.script is null);
update public.cards set back = 'sebelah', romaji = 'tonari', example = '銀行の隣に店があります。', example_id = 'Di sebelah bank ada toko.', theme = 'posisi', level = 'N5', audio_key = coalesce('2d67074e11.mp3', audio_key), sort_order = 140
where type = 'vocab' and front = '隣' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '好き', 'suka', 'suki', '私は音楽が好きです。', 'Saya suka musik.', null, 'sifat', 'N5', '01f5cef4b0.mp3', 141
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '好き' and c.script is null);
update public.cards set back = 'suka', romaji = 'suki', example = '私は音楽が好きです。', example_id = 'Saya suka musik.', theme = 'sifat', level = 'N5', audio_key = coalesce('01f5cef4b0.mp3', audio_key), sort_order = 141
where type = 'vocab' and front = '好き' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '静か', 'tenang; sepi', 'shizuka', '図書館はとても静かです。', 'Perpustakaan sangat tenang.', null, 'sifat', 'N5', '75d440e93b.mp3', 142
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '静か' and c.script is null);
update public.cards set back = 'tenang; sepi', romaji = 'shizuka', example = '図書館はとても静かです。', example_id = 'Perpustakaan sangat tenang.', theme = 'sifat', level = 'N5', audio_key = coalesce('75d440e93b.mp3', audio_key), sort_order = 142
where type = 'vocab' and front = '静か' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '元気', 'sehat; bersemangat', 'genki', '毎日元気です。', 'Setiap hari saya sehat.', null, 'sifat', 'N5', '8ae3597576.mp3', 143
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '元気' and c.script is null);
update public.cards set back = 'sehat; bersemangat', romaji = 'genki', example = '毎日元気です。', example_id = 'Setiap hari saya sehat.', theme = 'sifat', level = 'N5', audio_key = coalesce('8ae3597576.mp3', audio_key), sort_order = 143
where type = 'vocab' and front = '元気' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '難しい', 'sulit', 'muzukashii', '漢字は少し難しいです。', 'Kanji agak sulit.', null, 'sifat', 'N5', 'a5ccde9361.mp3', 144
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '難しい' and c.script is null);
update public.cards set back = 'sulit', romaji = 'muzukashii', example = '漢字は少し難しいです。', example_id = 'Kanji agak sulit.', theme = 'sifat', level = 'N5', audio_key = coalesce('a5ccde9361.mp3', audio_key), sort_order = 144
where type = 'vocab' and front = '難しい' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '勉強', 'belajar', 'benkyou', '毎日日本語を勉強します。', 'Setiap hari saya belajar bahasa Jepang.', null, 'kegiatan', 'N5', 'e8abf361a8.mp3', 145
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '勉強' and c.script is null);
update public.cards set back = 'belajar', romaji = 'benkyou', example = '毎日日本語を勉強します。', example_id = 'Setiap hari saya belajar bahasa Jepang.', theme = 'kegiatan', level = 'N5', audio_key = coalesce('e8abf361a8.mp3', audio_key), sort_order = 145
where type = 'vocab' and front = '勉強' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '書く', 'menulis', 'kaku', '手紙を書きます。', 'Saya menulis surat.', null, 'kegiatan', 'N5', 'f3e764dadf.mp3', 146
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '書く' and c.script is null);
update public.cards set back = 'menulis', romaji = 'kaku', example = '手紙を書きます。', example_id = 'Saya menulis surat.', theme = 'kegiatan', level = 'N5', audio_key = coalesce('f3e764dadf.mp3', audio_key), sort_order = 146
where type = 'vocab' and front = '書く' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '読む', 'membaca', 'yomu', '朝、新聞を読みます。', 'Pagi hari saya membaca koran.', null, 'kegiatan', 'N5', 'c9f65b24e9.mp3', 147
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '読む' and c.script is null);
update public.cards set back = 'membaca', romaji = 'yomu', example = '朝、新聞を読みます。', example_id = 'Pagi hari saya membaca koran.', theme = 'kegiatan', level = 'N5', audio_key = coalesce('c9f65b24e9.mp3', audio_key), sort_order = 147
where type = 'vocab' and front = '読む' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '休む', 'beristirahat; libur', 'yasumu', '日曜日はゆっくり休みます。', 'Hari Minggu saya beristirahat santai.', null, 'kegiatan', 'N5', 'd1e61f2de9.mp3', 148
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '休む' and c.script is null);
update public.cards set back = 'beristirahat; libur', romaji = 'yasumu', example = '日曜日はゆっくり休みます。', example_id = 'Hari Minggu saya beristirahat santai.', theme = 'kegiatan', level = 'N5', audio_key = coalesce('d1e61f2de9.mp3', audio_key), sort_order = 148
where type = 'vocab' and front = '休む' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '起きる', 'bangun tidur', 'okiru', '毎朝六時に起きます。', 'Setiap pagi saya bangun jam enam.', null, 'kegiatan', 'N5', '92bd468284.mp3', 149
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '起きる' and c.script is null);
update public.cards set back = 'bangun tidur', romaji = 'okiru', example = '毎朝六時に起きます。', example_id = 'Setiap pagi saya bangun jam enam.', theme = 'kegiatan', level = 'N5', audio_key = coalesce('92bd468284.mp3', audio_key), sort_order = 149
where type = 'vocab' and front = '起きる' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '先輩', 'senior', 'senpai', '先輩に相談しました。', 'Saya berkonsultasi dengan senior.', null, 'orang', 'N4', '67f74db943.mp3', 150
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '先輩' and c.script is null);
update public.cards set back = 'senior', romaji = 'senpai', example = '先輩に相談しました。', example_id = 'Saya berkonsultasi dengan senior.', theme = 'orang', level = 'N4', audio_key = coalesce('67f74db943.mp3', audio_key), sort_order = 150
where type = 'vocab' and front = '先輩' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '後輩', 'junior', 'kouhai', '後輩に仕事を教えます。', 'Saya mengajari pekerjaan kepada junior.', null, 'orang', 'N4', '08f5297108.mp3', 151
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '後輩' and c.script is null);
update public.cards set back = 'junior', romaji = 'kouhai', example = '後輩に仕事を教えます。', example_id = 'Saya mengajari pekerjaan kepada junior.', theme = 'orang', level = 'N4', audio_key = coalesce('08f5297108.mp3', audio_key), sort_order = 151
where type = 'vocab' and front = '後輩' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '両親', 'kedua orang tua', 'ryoushin', '週末に両親と会います。', 'Akhir pekan saya bertemu kedua orang tua.', null, 'orang', 'N4', '6d01d02cd7.mp3', 152
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '両親' and c.script is null);
update public.cards set back = 'kedua orang tua', romaji = 'ryoushin', example = '週末に両親と会います。', example_id = 'Akhir pekan saya bertemu kedua orang tua.', theme = 'orang', level = 'N4', audio_key = coalesce('6d01d02cd7.mp3', audio_key), sort_order = 152
where type = 'vocab' and front = '両親' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '看護師', 'perawat', 'kangoshi', '母は病院の看護師です。', 'Ibu saya perawat di rumah sakit.', null, 'orang', 'N4', '0ee831a038.mp3', 153
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '看護師' and c.script is null);
update public.cards set back = 'perawat', romaji = 'kangoshi', example = '母は病院の看護師です。', example_id = 'Ibu saya perawat di rumah sakit.', theme = 'orang', level = 'N4', audio_key = coalesce('0ee831a038.mp3', audio_key), sort_order = 153
where type = 'vocab' and front = '看護師' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '運転手', 'pengemudi; sopir', 'untenshu', 'バスの運転手は丁寧です。', 'Sopir bus itu sangat sopan.', null, 'orang', 'N4', '6e7893f41d.mp3', 154
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '運転手' and c.script is null);
update public.cards set back = 'pengemudi; sopir', romaji = 'untenshu', example = 'バスの運転手は丁寧です。', example_id = 'Sopir bus itu sangat sopan.', theme = 'orang', level = 'N4', audio_key = coalesce('6e7893f41d.mp3', audio_key), sort_order = 154
where type = 'vocab' and front = '運転手' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'どうして', 'mengapa', 'doushite', 'どうして遅れましたか。', 'Mengapa kamu terlambat?', null, 'tanya', 'N4', '0dfa61bfb6.mp3', 155
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'どうして' and c.script is null);
update public.cards set back = 'mengapa', romaji = 'doushite', example = 'どうして遅れましたか。', example_id = 'Mengapa kamu terlambat?', theme = 'tanya', level = 'N4', audio_key = coalesce('0dfa61bfb6.mp3', audio_key), sort_order = 155
where type = 'vocab' and front = 'どうして' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'どんな', 'yang seperti apa', 'donna', 'どんな音楽が好きですか。', 'Musik seperti apa yang kamu suka?', null, 'tanya', 'N4', '3b11d8fbf1.mp3', 156
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'どんな' and c.script is null);
update public.cards set back = 'yang seperti apa', romaji = 'donna', example = 'どんな音楽が好きですか。', example_id = 'Musik seperti apa yang kamu suka?', theme = 'tanya', level = 'N4', audio_key = coalesce('3b11d8fbf1.mp3', audio_key), sort_order = 156
where type = 'vocab' and front = 'どんな' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'どちら', 'yang mana; sebelah mana', 'dochira', 'お国はどちらですか。', 'Berasal dari negara mana?', null, 'tanya', 'N4', '92e9d13dac.mp3', 157
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'どちら' and c.script is null);
update public.cards set back = 'yang mana; sebelah mana', romaji = 'dochira', example = 'お国はどちらですか。', example_id = 'Berasal dari negara mana?', theme = 'tanya', level = 'N4', audio_key = coalesce('92e9d13dac.mp3', audio_key), sort_order = 157
where type = 'vocab' and front = 'どちら' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '周り', 'sekitar; sekeliling', 'mawari', '学校の周りは静かです。', 'Sekitar sekolah suasananya tenang.', null, 'posisi', 'N4', '3c307a266b.mp3', 158
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '周り' and c.script is null);
update public.cards set back = 'sekitar; sekeliling', romaji = 'mawari', example = '学校の周りは静かです。', example_id = 'Sekitar sekolah suasananya tenang.', theme = 'posisi', level = 'N4', audio_key = coalesce('3c307a266b.mp3', audio_key), sort_order = 158
where type = 'vocab' and front = '周り' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '奥', 'bagian dalam; belakang', 'oku', '部屋の奥に本棚があります。', 'Di bagian dalam kamar ada rak buku.', null, 'posisi', 'N4', 'b3d739ce48.mp3', 159
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '奥' and c.script is null);
update public.cards set back = 'bagian dalam; belakang', romaji = 'oku', example = '部屋の奥に本棚があります。', example_id = 'Di bagian dalam kamar ada rak buku.', theme = 'posisi', level = 'N4', audio_key = coalesce('b3d739ce48.mp3', audio_key), sort_order = 159
where type = 'vocab' and front = '奥' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '真ん中', 'tengah-tengah', 'mannaka', '机の真ん中に花があります。', 'Di tengah meja ada bunga.', null, 'posisi', 'N4', '6e25409c2c.mp3', 160
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '真ん中' and c.script is null);
update public.cards set back = 'tengah-tengah', romaji = 'mannaka', example = '机の真ん中に花があります。', example_id = 'Di tengah meja ada bunga.', theme = 'posisi', level = 'N4', audio_key = coalesce('6e25409c2c.mp3', audio_key), sort_order = 160
where type = 'vocab' and front = '真ん中' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '体育館', 'gedung olahraga', 'taiikukan', '体育館でバスケットをします。', 'Kami bermain basket di gedung olahraga.', null, 'tempat', 'N4', 'a72aa5b32d.mp3', 161
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '体育館' and c.script is null);
update public.cards set back = 'gedung olahraga', romaji = 'taiikukan', example = '体育館でバスケットをします。', example_id = 'Kami bermain basket di gedung olahraga.', theme = 'tempat', level = 'N4', audio_key = coalesce('a72aa5b32d.mp3', audio_key), sort_order = 161
where type = 'vocab' and front = '体育館' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '工場', 'pabrik', 'koujou', '兄は自動車工場で働きます。', 'Kakak saya bekerja di pabrik mobil.', null, 'tempat', 'N4', '4ae6e4a88c.mp3', 162
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '工場' and c.script is null);
update public.cards set back = 'pabrik', romaji = 'koujou', example = '兄は自動車工場で働きます。', example_id = 'Kakak saya bekerja di pabrik mobil.', theme = 'tempat', level = 'N4', audio_key = coalesce('4ae6e4a88c.mp3', audio_key), sort_order = 162
where type = 'vocab' and front = '工場' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '神社', 'kuil Shinto', 'jinja', '正月に神社へ行きます。', 'Saat Tahun Baru kami pergi ke kuil Shinto.', null, 'tempat', 'N4', '2877048059.mp3', 163
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '神社' and c.script is null);
update public.cards set back = 'kuil Shinto', romaji = 'jinja', example = '正月に神社へ行きます。', example_id = 'Saat Tahun Baru kami pergi ke kuil Shinto.', theme = 'tempat', level = 'N4', audio_key = coalesce('2877048059.mp3', audio_key), sort_order = 163
where type = 'vocab' and front = '神社' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '美術館', 'museum seni', 'bijutsukan', '週末に美術館を見学します。', 'Akhir pekan saya berkunjung ke museum seni.', null, 'tempat', 'N4', '3596bbcf54.mp3', 164
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '美術館' and c.script is null);
update public.cards set back = 'museum seni', romaji = 'bijutsukan', example = '週末に美術館を見学します。', example_id = 'Akhir pekan saya berkunjung ke museum seni.', theme = 'tempat', level = 'N4', audio_key = coalesce('3596bbcf54.mp3', audio_key), sort_order = 164
where type = 'vocab' and front = '美術館' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '港', 'pelabuhan', 'minato', '港に大きな船が泊まっています。', 'Kapal besar bersandar di pelabuhan.', null, 'tempat', 'N4', '70f02f79db.mp3', 165
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '港' and c.script is null);
update public.cards set back = 'pelabuhan', romaji = 'minato', example = '港に大きな船が泊まっています。', example_id = 'Kapal besar bersandar di pelabuhan.', theme = 'tempat', level = 'N4', audio_key = coalesce('70f02f79db.mp3', audio_key), sort_order = 165
where type = 'vocab' and front = '港' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '星', 'bintang', 'hoshi', '今夜は星がきれいです。', 'Malam ini bintang-bintang terlihat indah.', null, 'alam', 'N4', '0a63d58c29.mp3', 166
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '星' and c.script is null);
update public.cards set back = 'bintang', romaji = 'hoshi', example = '今夜は星がきれいです。', example_id = 'Malam ini bintang-bintang terlihat indah.', theme = 'alam', level = 'N4', audio_key = coalesce('0a63d58c29.mp3', audio_key), sort_order = 166
where type = 'vocab' and front = '星' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '森', 'hutan', 'mori', '山の森を歩きます。', 'Saya berjalan di hutan gunung.', null, 'alam', 'N4', '398c81fd46.mp3', 167
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '森' and c.script is null);
update public.cards set back = 'hutan', romaji = 'mori', example = '山の森を歩きます。', example_id = 'Saya berjalan di hutan gunung.', theme = 'alam', level = 'N4', audio_key = coalesce('398c81fd46.mp3', audio_key), sort_order = 167
where type = 'vocab' and front = '森' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '島', 'pulau', 'shima', '夏休みに小さい島へ行きます。', 'Libur musim panas saya pergi ke pulau kecil.', null, 'alam', 'N4', 'b65547640e.mp3', 168
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '島' and c.script is null);
update public.cards set back = 'pulau', romaji = 'shima', example = '夏休みに小さい島へ行きます。', example_id = 'Libur musim panas saya pergi ke pulau kecil.', theme = 'alam', level = 'N4', audio_key = coalesce('b65547640e.mp3', audio_key), sort_order = 168
where type = 'vocab' and front = '島' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '雲', 'awan', 'kumo', '空に白い雲が浮かんでいます。', 'Di langit tampak awan putih.', null, 'alam', 'N4', '118f5b0b62.mp3', 169
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '雲' and c.script is null);
update public.cards set back = 'awan', romaji = 'kumo', example = '空に白い雲が浮かんでいます。', example_id = 'Di langit tampak awan putih.', theme = 'alam', level = 'N4', audio_key = coalesce('118f5b0b62.mp3', audio_key), sort_order = 169
where type = 'vocab' and front = '雲' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '地震', 'gempa bumi', 'jishin', '昨日の夜、地震がありました。', 'Tadi malam terjadi gempa bumi.', null, 'alam', 'N4', '1ba1296da6.mp3', 170
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '地震' and c.script is null);
update public.cards set back = 'gempa bumi', romaji = 'jishin', example = '昨日の夜、地震がありました。', example_id = 'Tadi malam terjadi gempa bumi.', theme = 'alam', level = 'N4', audio_key = coalesce('1ba1296da6.mp3', audio_key), sort_order = 170
where type = 'vocab' and front = '地震' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '料理', 'masakan', 'ryouri', '日本の料理を作ります。', 'Saya membuat masakan Jepang.', null, 'makanan', 'N4', 'e437be4fbe.mp3', 171
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '料理' and c.script is null);
update public.cards set back = 'masakan', romaji = 'ryouri', example = '日本の料理を作ります。', example_id = 'Saya membuat masakan Jepang.', theme = 'makanan', level = 'N4', audio_key = coalesce('e437be4fbe.mp3', audio_key), sort_order = 171
where type = 'vocab' and front = '料理' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '味噌汁', 'sup miso', 'misoshiru', '朝ご飯に味噌汁を飲みます。', 'Saya minum sup miso saat sarapan.', null, 'makanan', 'N4', '2f624801ed.mp3', 172
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '味噌汁' and c.script is null);
update public.cards set back = 'sup miso', romaji = 'misoshiru', example = '朝ご飯に味噌汁を飲みます。', example_id = 'Saya minum sup miso saat sarapan.', theme = 'makanan', level = 'N4', audio_key = coalesce('2f624801ed.mp3', audio_key), sort_order = 172
where type = 'vocab' and front = '味噌汁' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '砂糖', 'gula', 'satou', 'コーヒーに砂糖を入れます。', 'Saya memasukkan gula ke dalam kopi.', null, 'makanan', 'N4', 'e546ed0adf.mp3', 173
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '砂糖' and c.script is null);
update public.cards set back = 'gula', romaji = 'satou', example = 'コーヒーに砂糖を入れます。', example_id = 'Saya memasukkan gula ke dalam kopi.', theme = 'makanan', level = 'N4', audio_key = coalesce('e546ed0adf.mp3', audio_key), sort_order = 173
where type = 'vocab' and front = '砂糖' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '塩', 'garam', 'shio', 'スープに少し塩を入れます。', 'Saya menambahkan sedikit garam ke sup.', null, 'makanan', 'N4', 'b369d1f355.mp3', 174
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '塩' and c.script is null);
update public.cards set back = 'garam', romaji = 'shio', example = 'スープに少し塩を入れます。', example_id = 'Saya menambahkan sedikit garam ke sup.', theme = 'makanan', level = 'N4', audio_key = coalesce('b369d1f355.mp3', audio_key), sort_order = 174
where type = 'vocab' and front = '塩' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '最近', 'akhir-akhir ini', 'saikin', '最近は毎日涼しいです。', 'Akhir-akhir ini setiap hari sejuk.', null, 'waktu', 'N4', '746e2dac67.mp3', 175
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '最近' and c.script is null);
update public.cards set back = 'akhir-akhir ini', romaji = 'saikin', example = '最近は毎日涼しいです。', example_id = 'Akhir-akhir ini setiap hari sejuk.', theme = 'waktu', level = 'N4', audio_key = coalesce('746e2dac67.mp3', audio_key), sort_order = 175
where type = 'vocab' and front = '最近' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '将来', 'masa depan', 'shourai', '将来は日本で働きたいです。', 'Di masa depan saya ingin bekerja di Jepang.', null, 'waktu', 'N4', '9d201c071a.mp3', 176
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '将来' and c.script is null);
update public.cards set back = 'masa depan', romaji = 'shourai', example = '将来は日本で働きたいです。', example_id = 'Di masa depan saya ingin bekerja di Jepang.', theme = 'waktu', level = 'N4', audio_key = coalesce('9d201c071a.mp3', audio_key), sort_order = 176
where type = 'vocab' and front = '将来' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '昔', 'zaman dahulu', 'mukashi', '昔、ここに大きい木がありました。', 'Dahulu di sini ada pohon besar.', null, 'waktu', 'N4', 'd618bd088d.mp3', 177
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '昔' and c.script is null);
update public.cards set back = 'zaman dahulu', romaji = 'mukashi', example = '昔、ここに大きい木がありました。', example_id = 'Dahulu di sini ada pohon besar.', theme = 'waktu', level = 'N4', audio_key = coalesce('d618bd088d.mp3', audio_key), sort_order = 177
where type = 'vocab' and front = '昔' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '最初', 'awal; pertama', 'saisho', '最初は少し難しかったです。', 'Pada awalnya memang agak sulit.', null, 'waktu', 'N4', 'c8ebc9e62e.mp3', 178
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '最初' and c.script is null);
update public.cards set back = 'awal; pertama', romaji = 'saisho', example = '最初は少し難しかったです。', example_id = 'Pada awalnya memang agak sulit.', theme = 'waktu', level = 'N4', audio_key = coalesce('c8ebc9e62e.mp3', audio_key), sort_order = 178
where type = 'vocab' and front = '最初' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '最後', 'akhir; terakhir', 'saigo', '最後まで諦めません。', 'Saya tidak menyerah sampai akhir.', null, 'waktu', 'N4', '384487d729.mp3', 179
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '最後' and c.script is null);
update public.cards set back = 'akhir; terakhir', romaji = 'saigo', example = '最後まで諦めません。', example_id = 'Saya tidak menyerah sampai akhir.', theme = 'waktu', level = 'N4', audio_key = coalesce('384487d729.mp3', audio_key), sort_order = 179
where type = 'vocab' and front = '最後' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '道具', 'alat; perkakas', 'dougu', '料理の道具を片付けます。', 'Saya merapikan peralatan masak.', null, 'benda', 'N4', '28ff689ec9.mp3', 180
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '道具' and c.script is null);
update public.cards set back = 'alat; perkakas', romaji = 'dougu', example = '料理の道具を片付けます。', example_id = 'Saya merapikan peralatan masak.', theme = 'benda', level = 'N4', audio_key = coalesce('28ff689ec9.mp3', audio_key), sort_order = 180
where type = 'vocab' and front = '道具' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '鏡', 'cermin', 'kagami', '毎朝、鏡を見ます。', 'Setiap pagi saya melihat cermin.', null, 'benda', 'N4', '2e317a57ff.mp3', 181
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '鏡' and c.script is null);
update public.cards set back = 'cermin', romaji = 'kagami', example = '毎朝、鏡を見ます。', example_id = 'Setiap pagi saya melihat cermin.', theme = 'benda', level = 'N4', audio_key = coalesce('2e317a57ff.mp3', audio_key), sort_order = 181
where type = 'vocab' and front = '鏡' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '荷物', 'barang bawaan', 'nimotsu', 'この荷物はとても重いです。', 'Barang bawaan ini sangat berat.', null, 'benda', 'N4', 'ff4f9f849a.mp3', 182
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '荷物' and c.script is null);
update public.cards set back = 'barang bawaan', romaji = 'nimotsu', example = 'この荷物はとても重いです。', example_id = 'Barang bawaan ini sangat berat.', theme = 'benda', level = 'N4', audio_key = coalesce('ff4f9f849a.mp3', audio_key), sort_order = 182
where type = 'vocab' and front = '荷物' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '手袋', 'sarung tangan', 'tebukuro', '寒いので手袋をします。', 'Karena dingin saya memakai sarung tangan.', null, 'benda', 'N4', '69c7667f29.mp3', 183
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '手袋' and c.script is null);
update public.cards set back = 'sarung tangan', romaji = 'tebukuro', example = '寒いので手袋をします。', example_id = 'Karena dingin saya memakai sarung tangan.', theme = 'benda', level = 'N4', audio_key = coalesce('69c7667f29.mp3', audio_key), sort_order = 183
where type = 'vocab' and front = '手袋' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', 'パソコン', 'komputer; laptop', 'pasokon', 'パソコンでレポートを書きます。', 'Saya menulis laporan dengan komputer.', null, 'benda', 'N4', '8082c61fad.mp3', 184
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = 'パソコン' and c.script is null);
update public.cards set back = 'komputer; laptop', romaji = 'pasokon', example = 'パソコンでレポートを書きます。', example_id = 'Saya menulis laporan dengan komputer.', theme = 'benda', level = 'N4', audio_key = coalesce('8082c61fad.mp3', audio_key), sort_order = 184
where type = 'vocab' and front = 'パソコン' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '親切', 'ramah; baik hati', 'shinsetsu', '駅の人が親切に教えてくれました。', 'Petugas stasiun memberi tahu dengan ramah.', null, 'sifat', 'N4', '016a1142ef.mp3', 185
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '親切' and c.script is null);
update public.cards set back = 'ramah; baik hati', romaji = 'shinsetsu', example = '駅の人が親切に教えてくれました。', example_id = 'Petugas stasiun memberi tahu dengan ramah.', theme = 'sifat', level = 'N4', audio_key = coalesce('016a1142ef.mp3', audio_key), sort_order = 185
where type = 'vocab' and front = '親切' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '丁寧', 'sopan; teliti', 'teinei', '先生の説明はとても丁寧です。', 'Penjelasan guru sangat teliti.', null, 'sifat', 'N4', '6c09c4231c.mp3', 186
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '丁寧' and c.script is null);
update public.cards set back = 'sopan; teliti', romaji = 'teinei', example = '先生の説明はとても丁寧です。', example_id = 'Penjelasan guru sangat teliti.', theme = 'sifat', level = 'N4', audio_key = coalesce('6c09c4231c.mp3', audio_key), sort_order = 186
where type = 'vocab' and front = '丁寧' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '安全', 'aman', 'anzen', 'この町はとても安全です。', 'Kota ini sangat aman.', null, 'sifat', 'N4', '79a35ec4bd.mp3', 187
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '安全' and c.script is null);
update public.cards set back = 'aman', romaji = 'anzen', example = 'この町はとても安全です。', example_id = 'Kota ini sangat aman.', theme = 'sifat', level = 'N4', audio_key = coalesce('79a35ec4bd.mp3', audio_key), sort_order = 187
where type = 'vocab' and front = '安全' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '危険', 'berbahaya', 'kiken', '夜の山道は危険です。', 'Jalan gunung di malam hari berbahaya.', null, 'sifat', 'N4', '07f0dc914c.mp3', 188
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '危険' and c.script is null);
update public.cards set back = 'berbahaya', romaji = 'kiken', example = '夜の山道は危険です。', example_id = 'Jalan gunung di malam hari berbahaya.', theme = 'sifat', level = 'N4', audio_key = coalesce('07f0dc914c.mp3', audio_key), sort_order = 188
where type = 'vocab' and front = '危険' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '自由', 'bebas', 'jiyuu', '休みの日は自由に過ごします。', 'Di hari libur saya menghabiskan waktu dengan bebas.', null, 'sifat', 'N4', 'bb1f06039b.mp3', 189
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '自由' and c.script is null);
update public.cards set back = 'bebas', romaji = 'jiyuu', example = '休みの日は自由に過ごします。', example_id = 'Di hari libur saya menghabiskan waktu dengan bebas.', theme = 'sifat', level = 'N4', audio_key = coalesce('bb1f06039b.mp3', audio_key), sort_order = 189
where type = 'vocab' and front = '自由' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '優しい', 'baik hati; lembut', 'yasashii', '友達はみんな優しいです。', 'Teman-teman saya semuanya baik hati.', null, 'sifat', 'N4', 'c8368ca482.mp3', 190
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '優しい' and c.script is null);
update public.cards set back = 'baik hati; lembut', romaji = 'yasashii', example = '友達はみんな優しいです。', example_id = 'Teman-teman saya semuanya baik hati.', theme = 'sifat', level = 'N4', audio_key = coalesce('c8368ca482.mp3', audio_key), sort_order = 190
where type = 'vocab' and front = '優しい' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '厳しい', 'tegas; ketat', 'kibishii', '練習は厳しいですが楽しいです。', 'Latihannya ketat tetapi menyenangkan.', null, 'sifat', 'N4', '9611af8c2e.mp3', 191
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '厳しい' and c.script is null);
update public.cards set back = 'tegas; ketat', romaji = 'kibishii', example = '練習は厳しいですが楽しいです。', example_id = 'Latihannya ketat tetapi menyenangkan.', theme = 'sifat', level = 'N4', audio_key = coalesce('9611af8c2e.mp3', audio_key), sort_order = 191
where type = 'vocab' and front = '厳しい' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '準備', 'persiapan', 'junbi', '旅行の準備を始めます。', 'Saya mulai menyiapkan perjalanan.', null, 'kegiatan', 'N4', '3cbcddb86b.mp3', 192
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '準備' and c.script is null);
update public.cards set back = 'persiapan', romaji = 'junbi', example = '旅行の準備を始めます。', example_id = 'Saya mulai menyiapkan perjalanan.', theme = 'kegiatan', level = 'N4', audio_key = coalesce('3cbcddb86b.mp3', audio_key), sort_order = 192
where type = 'vocab' and front = '準備' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '予約', 'reservasi; memesan', 'yoyaku', 'ホテルを予約しました。', 'Saya sudah memesan hotel.', null, 'kegiatan', 'N4', 'ec696f59dd.mp3', 193
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '予約' and c.script is null);
update public.cards set back = 'reservasi; memesan', romaji = 'yoyaku', example = 'ホテルを予約しました。', example_id = 'Saya sudah memesan hotel.', theme = 'kegiatan', level = 'N4', audio_key = coalesce('ec696f59dd.mp3', audio_key), sort_order = 193
where type = 'vocab' and front = '予約' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '説明', 'menjelaskan', 'setsumei', '使い方を説明します。', 'Saya akan menjelaskan cara pakainya.', null, 'kegiatan', 'N4', '1b95d5dbc4.mp3', 194
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '説明' and c.script is null);
update public.cards set back = 'menjelaskan', romaji = 'setsumei', example = '使い方を説明します。', example_id = 'Saya akan menjelaskan cara pakainya.', theme = 'kegiatan', level = 'N4', audio_key = coalesce('1b95d5dbc4.mp3', audio_key), sort_order = 194
where type = 'vocab' and front = '説明' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '相談', 'berkonsultasi', 'soudan', '先生に将来のことを相談します。', 'Saya berkonsultasi dengan guru soal masa depan.', null, 'kegiatan', 'N4', 'bdab1a0128.mp3', 195
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '相談' and c.script is null);
update public.cards set back = 'berkonsultasi', romaji = 'soudan', example = '先生に将来のことを相談します。', example_id = 'Saya berkonsultasi dengan guru soal masa depan.', theme = 'kegiatan', level = 'N4', audio_key = coalesce('bdab1a0128.mp3', audio_key), sort_order = 195
where type = 'vocab' and front = '相談' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '約束', 'janji', 'yakusoku', '友達との約束を守ります。', 'Saya menepati janji dengan teman.', null, 'kegiatan', 'N4', '63b69307de.mp3', 196
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '約束' and c.script is null);
update public.cards set back = 'janji', romaji = 'yakusoku', example = '友達との約束を守ります。', example_id = 'Saya menepati janji dengan teman.', theme = 'kegiatan', level = 'N4', audio_key = coalesce('63b69307de.mp3', audio_key), sort_order = 196
where type = 'vocab' and front = '約束' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '探す', 'mencari', 'sagasu', 'なくした鍵を探しています。', 'Saya sedang mencari kunci yang hilang.', null, 'kegiatan', 'N4', 'c1affca2de.mp3', 197
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '探す' and c.script is null);
update public.cards set back = 'mencari', romaji = 'sagasu', example = 'なくした鍵を探しています。', example_id = 'Saya sedang mencari kunci yang hilang.', theme = 'kegiatan', level = 'N4', audio_key = coalesce('c1affca2de.mp3', audio_key), sort_order = 197
where type = 'vocab' and front = '探す' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '見つける', 'menemukan', 'mitsukeru', 'いい辞書を見つけました。', 'Saya menemukan kamus yang bagus.', null, 'kegiatan', 'N4', 'fd7f3bdccf.mp3', 198
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '見つける' and c.script is null);
update public.cards set back = 'menemukan', romaji = 'mitsukeru', example = 'いい辞書を見つけました。', example_id = 'Saya menemukan kamus yang bagus.', theme = 'kegiatan', level = 'N4', audio_key = coalesce('fd7f3bdccf.mp3', audio_key), sort_order = 198
where type = 'vocab' and front = '見つける' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'vocab', '決める', 'memutuskan', 'kimeru', '出発の日を決めました。', 'Saya sudah memutuskan hari keberangkatan.', null, 'kegiatan', 'N4', 'd3fcc350a4.mp3', 199
where not exists (select 1 from public.cards c where c.type = 'vocab' and c.front = '決める' and c.script is null);
update public.cards set back = 'memutuskan', romaji = 'kimeru', example = '出発の日を決めました。', example_id = 'Saya sudah memutuskan hari keberangkatan.', theme = 'kegiatan', level = 'N4', audio_key = coalesce('d3fcc350a4.mp3', audio_key), sort_order = 199
where type = 'vocab' and front = '決める' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '一', 'Satu', 'ichi', '一人', 'satu orang', null, 'angka', 'N5', 'a724db40a0.mp3', 0
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '一' and c.script is null);
update public.cards set back = 'Satu', romaji = 'ichi', example = '一人', example_id = 'satu orang', theme = 'angka', level = 'N5', audio_key = coalesce('a724db40a0.mp3', audio_key), sort_order = 0
where type = 'kanji' and front = '一' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '二', 'Dua', 'ni', '二月', 'Februari', null, 'angka', 'N5', 'aab2ac2d93.mp3', 1
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '二' and c.script is null);
update public.cards set back = 'Dua', romaji = 'ni', example = '二月', example_id = 'Februari', theme = 'angka', level = 'N5', audio_key = coalesce('aab2ac2d93.mp3', audio_key), sort_order = 1
where type = 'kanji' and front = '二' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '三', 'Tiga', 'san', '三日', 'tanggal 3', null, 'angka', 'N5', '94fae99f7c.mp3', 2
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '三' and c.script is null);
update public.cards set back = 'Tiga', romaji = 'san', example = '三日', example_id = 'tanggal 3', theme = 'angka', level = 'N5', audio_key = coalesce('94fae99f7c.mp3', audio_key), sort_order = 2
where type = 'kanji' and front = '三' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '四', 'Empat', 'shi', '四時', 'jam 4', null, 'angka', 'N5', 'c4f7d845e2.mp3', 3
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '四' and c.script is null);
update public.cards set back = 'Empat', romaji = 'shi', example = '四時', example_id = 'jam 4', theme = 'angka', level = 'N5', audio_key = coalesce('c4f7d845e2.mp3', audio_key), sort_order = 3
where type = 'kanji' and front = '四' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '五', 'Lima', 'go', '五月', 'Mei', null, 'angka', 'N5', '57ea2d449b.mp3', 4
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '五' and c.script is null);
update public.cards set back = 'Lima', romaji = 'go', example = '五月', example_id = 'Mei', theme = 'angka', level = 'N5', audio_key = coalesce('57ea2d449b.mp3', audio_key), sort_order = 4
where type = 'kanji' and front = '五' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '六', 'Enam', 'roku', '六百', '600', null, 'angka', 'N5', '0f768bb161.mp3', 5
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '六' and c.script is null);
update public.cards set back = 'Enam', romaji = 'roku', example = '六百', example_id = '600', theme = 'angka', level = 'N5', audio_key = coalesce('0f768bb161.mp3', audio_key), sort_order = 5
where type = 'kanji' and front = '六' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '七', 'Tujuh', 'shichi', '七時', 'jam 7', null, 'angka', 'N5', 'cd1583669d.mp3', 6
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '七' and c.script is null);
update public.cards set back = 'Tujuh', romaji = 'shichi', example = '七時', example_id = 'jam 7', theme = 'angka', level = 'N5', audio_key = coalesce('cd1583669d.mp3', audio_key), sort_order = 6
where type = 'kanji' and front = '七' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '八', 'Delapan', 'hachi', '八日', 'tanggal 8', null, 'angka', 'N5', 'fd475f5913.mp3', 7
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '八' and c.script is null);
update public.cards set back = 'Delapan', romaji = 'hachi', example = '八日', example_id = 'tanggal 8', theme = 'angka', level = 'N5', audio_key = coalesce('fd475f5913.mp3', audio_key), sort_order = 7
where type = 'kanji' and front = '八' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '九', 'Sembilan', 'kyuu', '九時', 'jam 9', null, 'angka', 'N5', '7d77eb0b8a.mp3', 8
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '九' and c.script is null);
update public.cards set back = 'Sembilan', romaji = 'kyuu', example = '九時', example_id = 'jam 9', theme = 'angka', level = 'N5', audio_key = coalesce('7d77eb0b8a.mp3', audio_key), sort_order = 8
where type = 'kanji' and front = '九' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '十', 'Sepuluh', 'juu', '十分', '10 menit', null, 'angka', 'N5', 'f149751bbf.mp3', 9
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '十' and c.script is null);
update public.cards set back = 'Sepuluh', romaji = 'juu', example = '十分', example_id = '10 menit', theme = 'angka', level = 'N5', audio_key = coalesce('f149751bbf.mp3', audio_key), sort_order = 9
where type = 'kanji' and front = '十' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '百', 'Seratus', 'hyaku', '三百', '300', null, 'angka', 'N5', '62a35da52b.mp3', 10
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '百' and c.script is null);
update public.cards set back = 'Seratus', romaji = 'hyaku', example = '三百', example_id = '300', theme = 'angka', level = 'N5', audio_key = coalesce('62a35da52b.mp3', audio_key), sort_order = 10
where type = 'kanji' and front = '百' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '千', 'Seribu', 'sen', '千円', '1.000 yen', null, 'angka', 'N5', '8a4823cfe5.mp3', 11
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '千' and c.script is null);
update public.cards set back = 'Seribu', romaji = 'sen', example = '千円', example_id = '1.000 yen', theme = 'angka', level = 'N5', audio_key = coalesce('8a4823cfe5.mp3', audio_key), sort_order = 11
where type = 'kanji' and front = '千' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '万', 'Sepuluh ribu', 'man', '一万', '10.000', null, 'angka', 'N5', 'c9f06a6312.mp3', 12
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '万' and c.script is null);
update public.cards set back = 'Sepuluh ribu', romaji = 'man', example = '一万', example_id = '10.000', theme = 'angka', level = 'N5', audio_key = coalesce('c9f06a6312.mp3', audio_key), sort_order = 12
where type = 'kanji' and front = '万' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '円', 'Yen / Bulat', 'en', '百円', '100 yen', null, 'angka', 'N5', 'db8abbce5b.mp3', 13
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '円' and c.script is null);
update public.cards set back = 'Yen / Bulat', romaji = 'en', example = '百円', example_id = '100 yen', theme = 'angka', level = 'N5', audio_key = coalesce('db8abbce5b.mp3', audio_key), sort_order = 13
where type = 'kanji' and front = '円' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '日', 'Hari / Matahari', 'nichi', '毎日', 'setiap hari', null, 'waktu', 'N5', 'aa5d184403.mp3', 14
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '日' and c.script is null);
update public.cards set back = 'Hari / Matahari', romaji = 'nichi', example = '毎日', example_id = 'setiap hari', theme = 'waktu', level = 'N5', audio_key = coalesce('aa5d184403.mp3', audio_key), sort_order = 14
where type = 'kanji' and front = '日' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '月', 'Bulan', 'getsu', '今月', 'bulan ini', null, 'waktu', 'N5', '81b989c177.mp3', 15
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '月' and c.script is null);
update public.cards set back = 'Bulan', romaji = 'getsu', example = '今月', example_id = 'bulan ini', theme = 'waktu', level = 'N5', audio_key = coalesce('81b989c177.mp3', audio_key), sort_order = 15
where type = 'kanji' and front = '月' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '火', 'Api / Selasa', 'ka', '火曜日', 'hari Selasa', null, 'waktu', 'N5', 'f99c2b5c53.mp3', 16
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '火' and c.script is null);
update public.cards set back = 'Api / Selasa', romaji = 'ka', example = '火曜日', example_id = 'hari Selasa', theme = 'waktu', level = 'N5', audio_key = coalesce('f99c2b5c53.mp3', audio_key), sort_order = 16
where type = 'kanji' and front = '火' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '水', 'Air / Rabu', 'sui', '水曜日', 'hari Rabu', null, 'waktu', 'N5', '18d9cd747a.mp3', 17
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '水' and c.script is null);
update public.cards set back = 'Air / Rabu', romaji = 'sui', example = '水曜日', example_id = 'hari Rabu', theme = 'waktu', level = 'N5', audio_key = coalesce('18d9cd747a.mp3', audio_key), sort_order = 17
where type = 'kanji' and front = '水' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '木', 'Pohon / Kamis', 'moku', '木曜日', 'hari Kamis', null, 'waktu', 'N5', '561867c6f7.mp3', 18
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '木' and c.script is null);
update public.cards set back = 'Pohon / Kamis', romaji = 'moku', example = '木曜日', example_id = 'hari Kamis', theme = 'waktu', level = 'N5', audio_key = coalesce('561867c6f7.mp3', audio_key), sort_order = 18
where type = 'kanji' and front = '木' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '金', 'Emas / Uang / Jumat', 'kin', 'お金', 'uang', null, 'waktu', 'N5', '9fadedc0ca.mp3', 19
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '金' and c.script is null);
update public.cards set back = 'Emas / Uang / Jumat', romaji = 'kin', example = 'お金', example_id = 'uang', theme = 'waktu', level = 'N5', audio_key = coalesce('9fadedc0ca.mp3', audio_key), sort_order = 19
where type = 'kanji' and front = '金' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '土', 'Tanah / Sabtu', 'do', '土曜日', 'hari Sabtu', null, 'waktu', 'N5', 'd9ccde3f8f.mp3', 20
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '土' and c.script is null);
update public.cards set back = 'Tanah / Sabtu', romaji = 'do', example = '土曜日', example_id = 'hari Sabtu', theme = 'waktu', level = 'N5', audio_key = coalesce('d9ccde3f8f.mp3', audio_key), sort_order = 20
where type = 'kanji' and front = '土' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '年', 'Tahun', 'nen', '今年', 'tahun ini', null, 'waktu', 'N5', '137570996a.mp3', 21
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '年' and c.script is null);
update public.cards set back = 'Tahun', romaji = 'nen', example = '今年', example_id = 'tahun ini', theme = 'waktu', level = 'N5', audio_key = coalesce('137570996a.mp3', audio_key), sort_order = 21
where type = 'kanji' and front = '年' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '時', 'Jam / Waktu', 'ji', '時間', 'waktu / durasi', null, 'waktu', 'N5', '4352828545.mp3', 22
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '時' and c.script is null);
update public.cards set back = 'Jam / Waktu', romaji = 'ji', example = '時間', example_id = 'waktu / durasi', theme = 'waktu', level = 'N5', audio_key = coalesce('4352828545.mp3', audio_key), sort_order = 22
where type = 'kanji' and front = '時' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '分', 'Menit / Mengerti', 'fun', '五分', '5 menit', null, 'waktu', 'N5', '593100bf1c.mp3', 23
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '分' and c.script is null);
update public.cards set back = 'Menit / Mengerti', romaji = 'fun', example = '五分', example_id = '5 menit', theme = 'waktu', level = 'N5', audio_key = coalesce('593100bf1c.mp3', audio_key), sort_order = 23
where type = 'kanji' and front = '分' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '間', 'Antara / Selama', 'kan', '一時間', '1 jam', null, 'waktu', 'N5', 'b38c7fcb77.mp3', 24
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '間' and c.script is null);
update public.cards set back = 'Antara / Selama', romaji = 'kan', example = '一時間', example_id = '1 jam', theme = 'waktu', level = 'N5', audio_key = coalesce('b38c7fcb77.mp3', audio_key), sort_order = 24
where type = 'kanji' and front = '間' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '半', 'Setengah', 'han', '三時半', 'jam 3.30', null, 'waktu', 'N5', '77986000a3.mp3', 25
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '半' and c.script is null);
update public.cards set back = 'Setengah', romaji = 'han', example = '三時半', example_id = 'jam 3.30', theme = 'waktu', level = 'N5', audio_key = coalesce('77986000a3.mp3', audio_key), sort_order = 25
where type = 'kanji' and front = '半' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '人', 'Orang', 'jin', '日本人', 'orang Jepang', null, 'orang', 'N5', 'd13a0fc29c.mp3', 26
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '人' and c.script is null);
update public.cards set back = 'Orang', romaji = 'jin', example = '日本人', example_id = 'orang Jepang', theme = 'orang', level = 'N5', audio_key = coalesce('d13a0fc29c.mp3', audio_key), sort_order = 26
where type = 'kanji' and front = '人' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '男', 'Laki-laki', 'dan', '男の子', 'anak laki-laki', null, 'orang', 'N5', 'e06d5c5fd1.mp3', 27
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '男' and c.script is null);
update public.cards set back = 'Laki-laki', romaji = 'dan', example = '男の子', example_id = 'anak laki-laki', theme = 'orang', level = 'N5', audio_key = coalesce('e06d5c5fd1.mp3', audio_key), sort_order = 27
where type = 'kanji' and front = '男' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '女', 'Perempuan', 'jo', '女の子', 'anak perempuan', null, 'orang', 'N5', '1efb98c7ba.mp3', 28
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '女' and c.script is null);
update public.cards set back = 'Perempuan', romaji = 'jo', example = '女の子', example_id = 'anak perempuan', theme = 'orang', level = 'N5', audio_key = coalesce('1efb98c7ba.mp3', audio_key), sort_order = 28
where type = 'kanji' and front = '女' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '子', 'Anak', 'shi', '子ども', 'anak-anak', null, 'orang', 'N5', 'bd26a67039.mp3', 29
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '子' and c.script is null);
update public.cards set back = 'Anak', romaji = 'shi', example = '子ども', example_id = 'anak-anak', theme = 'orang', level = 'N5', audio_key = coalesce('bd26a67039.mp3', audio_key), sort_order = 29
where type = 'kanji' and front = '子' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '父', 'Ayah', 'fu', 'お父さん', 'ayah (sopan)', null, 'orang', 'N5', '35e78f55d0.mp3', 30
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '父' and c.script is null);
update public.cards set back = 'Ayah', romaji = 'fu', example = 'お父さん', example_id = 'ayah (sopan)', theme = 'orang', level = 'N5', audio_key = coalesce('35e78f55d0.mp3', audio_key), sort_order = 30
where type = 'kanji' and front = '父' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '母', 'Ibu', 'bo', 'お母さん', 'ibu (sopan)', null, 'orang', 'N5', 'a2a755f4c0.mp3', 31
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '母' and c.script is null);
update public.cards set back = 'Ibu', romaji = 'bo', example = 'お母さん', example_id = 'ibu (sopan)', theme = 'orang', level = 'N5', audio_key = coalesce('a2a755f4c0.mp3', audio_key), sort_order = 31
where type = 'kanji' and front = '母' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '友', 'Teman', 'yuu', '友達', 'teman', null, 'orang', 'N5', 'fa04cb341f.mp3', 32
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '友' and c.script is null);
update public.cards set back = 'Teman', romaji = 'yuu', example = '友達', example_id = 'teman', theme = 'orang', level = 'N5', audio_key = coalesce('fa04cb341f.mp3', audio_key), sort_order = 32
where type = 'kanji' and front = '友' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '先', 'Sebelumnya / Depan', 'sen', '先生', 'guru', null, 'orang', 'N5', '4ca0d0546b.mp3', 33
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '先' and c.script is null);
update public.cards set back = 'Sebelumnya / Depan', romaji = 'sen', example = '先生', example_id = 'guru', theme = 'orang', level = 'N5', audio_key = coalesce('4ca0d0546b.mp3', audio_key), sort_order = 33
where type = 'kanji' and front = '先' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '学', 'Belajar', 'gaku', '学生', 'pelajar / mahasiswa', null, 'orang', 'N5', '58f16b7e12.mp3', 34
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '学' and c.script is null);
update public.cards set back = 'Belajar', romaji = 'gaku', example = '学生', example_id = 'pelajar / mahasiswa', theme = 'orang', level = 'N5', audio_key = coalesce('58f16b7e12.mp3', audio_key), sort_order = 34
where type = 'kanji' and front = '学' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '生', 'Hidup / Lahir', 'sei', '生活', 'kehidupan sehari-hari', null, 'orang', 'N5', '58bff0a992.mp3', 35
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '生' and c.script is null);
update public.cards set back = 'Hidup / Lahir', romaji = 'sei', example = '生活', example_id = 'kehidupan sehari-hari', theme = 'orang', level = 'N5', audio_key = coalesce('58bff0a992.mp3', audio_key), sort_order = 35
where type = 'kanji' and front = '生' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '何', 'Apa / Berapa', 'ka', '何時', 'jam berapa', null, 'orang', 'N5', '8acf078cd9.mp3', 36
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '何' and c.script is null);
update public.cards set back = 'Apa / Berapa', romaji = 'ka', example = '何時', example_id = 'jam berapa', theme = 'orang', level = 'N5', audio_key = coalesce('8acf078cd9.mp3', audio_key), sort_order = 36
where type = 'kanji' and front = '何' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '名', 'Nama', 'mei', '名前', 'nama', null, 'orang', 'N5', '17d0cfcdf5.mp3', 37
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '名' and c.script is null);
update public.cards set back = 'Nama', romaji = 'mei', example = '名前', example_id = 'nama', theme = 'orang', level = 'N5', audio_key = coalesce('17d0cfcdf5.mp3', audio_key), sort_order = 37
where type = 'kanji' and front = '名' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '口', 'Mulut / Pintu', 'kou', '入口', 'pintu masuk', null, 'tubuh', 'N5', '43c0172ad9.mp3', 38
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '口' and c.script is null);
update public.cards set back = 'Mulut / Pintu', romaji = 'kou', example = '入口', example_id = 'pintu masuk', theme = 'tubuh', level = 'N5', audio_key = coalesce('43c0172ad9.mp3', audio_key), sort_order = 38
where type = 'kanji' and front = '口' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '目', 'Mata', 'moku', '目薬', 'obat tetes mata', null, 'tubuh', 'N5', '69f8bb59c2.mp3', 39
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '目' and c.script is null);
update public.cards set back = 'Mata', romaji = 'moku', example = '目薬', example_id = 'obat tetes mata', theme = 'tubuh', level = 'N5', audio_key = coalesce('69f8bb59c2.mp3', audio_key), sort_order = 39
where type = 'kanji' and front = '目' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '耳', 'Telinga', 'ji', '耳', 'telinga', null, 'tubuh', 'N5', 'ff4b349265.mp3', 40
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '耳' and c.script is null);
update public.cards set back = 'Telinga', romaji = 'ji', example = '耳', example_id = 'telinga', theme = 'tubuh', level = 'N5', audio_key = coalesce('ff4b349265.mp3', audio_key), sort_order = 40
where type = 'kanji' and front = '耳' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '手', 'Tangan', 'shu', '手紙', 'surat', null, 'tubuh', 'N5', '150b0dab8a.mp3', 41
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '手' and c.script is null);
update public.cards set back = 'Tangan', romaji = 'shu', example = '手紙', example_id = 'surat', theme = 'tubuh', level = 'N5', audio_key = coalesce('150b0dab8a.mp3', audio_key), sort_order = 41
where type = 'kanji' and front = '手' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '足', 'Kaki / Cukup', 'soku', '足', 'kaki', null, 'tubuh', 'N5', '07edf881b7.mp3', 42
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '足' and c.script is null);
update public.cards set back = 'Kaki / Cukup', romaji = 'soku', example = '足', example_id = 'kaki', theme = 'tubuh', level = 'N5', audio_key = coalesce('07edf881b7.mp3', audio_key), sort_order = 42
where type = 'kanji' and front = '足' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '力', 'Tenaga / Kekuatan', 'ryoku', '力', 'kekuatan', null, 'tubuh', 'N5', 'b8f21fbe43.mp3', 43
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '力' and c.script is null);
update public.cards set back = 'Tenaga / Kekuatan', romaji = 'ryoku', example = '力', example_id = 'kekuatan', theme = 'tubuh', level = 'N5', audio_key = coalesce('b8f21fbe43.mp3', audio_key), sort_order = 43
where type = 'kanji' and front = '力' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '山', 'Gunung', 'san', '富士山', 'Gunung Fuji', null, 'tubuh', 'N5', '52e59e9d27.mp3', 44
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '山' and c.script is null);
update public.cards set back = 'Gunung', romaji = 'san', example = '富士山', example_id = 'Gunung Fuji', theme = 'tubuh', level = 'N5', audio_key = coalesce('52e59e9d27.mp3', audio_key), sort_order = 44
where type = 'kanji' and front = '山' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '川', 'Sungai', 'sen', '川', 'sungai', null, 'tubuh', 'N5', '1d9015bd0f.mp3', 45
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '川' and c.script is null);
update public.cards set back = 'Sungai', romaji = 'sen', example = '川', example_id = 'sungai', theme = 'tubuh', level = 'N5', audio_key = coalesce('1d9015bd0f.mp3', audio_key), sort_order = 45
where type = 'kanji' and front = '川' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '田', 'Sawah', 'den', '山田', 'Yamada (marga)', null, 'tubuh', 'N5', 'a95ec0aaca.mp3', 46
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '田' and c.script is null);
update public.cards set back = 'Sawah', romaji = 'den', example = '山田', example_id = 'Yamada (marga)', theme = 'tubuh', level = 'N5', audio_key = coalesce('a95ec0aaca.mp3', audio_key), sort_order = 46
where type = 'kanji' and front = '田' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '天', 'Langit / Surga', 'ten', '天気', 'cuaca', null, 'tubuh', 'N5', '8171cbe9a4.mp3', 47
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '天' and c.script is null);
update public.cards set back = 'Langit / Surga', romaji = 'ten', example = '天気', example_id = 'cuaca', theme = 'tubuh', level = 'N5', audio_key = coalesce('8171cbe9a4.mp3', audio_key), sort_order = 47
where type = 'kanji' and front = '天' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '雨', 'Hujan', 'u', '大雨', 'hujan deras', null, 'tubuh', 'N5', '592d2bea71.mp3', 48
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '雨' and c.script is null);
update public.cards set back = 'Hujan', romaji = 'u', example = '大雨', example_id = 'hujan deras', theme = 'tubuh', level = 'N5', audio_key = coalesce('592d2bea71.mp3', audio_key), sort_order = 48
where type = 'kanji' and front = '雨' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '電', 'Listrik', 'den', '電車', 'kereta listrik', null, 'tubuh', 'N5', 'c5b48d951d.mp3', 49
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '電' and c.script is null);
update public.cards set back = 'Listrik', romaji = 'den', example = '電車', example_id = 'kereta listrik', theme = 'tubuh', level = 'N5', audio_key = coalesce('c5b48d951d.mp3', audio_key), sort_order = 49
where type = 'kanji' and front = '電' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '花', 'Bunga', 'ka', '花見', 'melihat bunga sakura', null, 'tubuh', 'N5', '4758e4c304.mp3', 50
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '花' and c.script is null);
update public.cards set back = 'Bunga', romaji = 'ka', example = '花見', example_id = 'melihat bunga sakura', theme = 'tubuh', level = 'N5', audio_key = coalesce('4758e4c304.mp3', audio_key), sort_order = 50
where type = 'kanji' and front = '花' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '気', 'Semangat / Udara', 'ki', '元気', 'sehat / bersemangat', null, 'tubuh', 'N5', '8ae3597576.mp3', 51
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '気' and c.script is null);
update public.cards set back = 'Semangat / Udara', romaji = 'ki', example = '元気', example_id = 'sehat / bersemangat', theme = 'tubuh', level = 'N5', audio_key = coalesce('8ae3597576.mp3', audio_key), sort_order = 51
where type = 'kanji' and front = '気' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '上', 'Atas / Naik', 'jou', '上手', 'mahir', null, 'arah', 'N5', '5a563cde3c.mp3', 52
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '上' and c.script is null);
update public.cards set back = 'Atas / Naik', romaji = 'jou', example = '上手', example_id = 'mahir', theme = 'arah', level = 'N5', audio_key = coalesce('5a563cde3c.mp3', audio_key), sort_order = 52
where type = 'kanji' and front = '上' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '下', 'Bawah / Turun', 'ka', '地下鉄', 'kereta bawah tanah', null, 'arah', 'N5', '42062237a6.mp3', 53
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '下' and c.script is null);
update public.cards set back = 'Bawah / Turun', romaji = 'ka', example = '地下鉄', example_id = 'kereta bawah tanah', theme = 'arah', level = 'N5', audio_key = coalesce('42062237a6.mp3', audio_key), sort_order = 53
where type = 'kanji' and front = '下' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '左', 'Kiri', 'sa', '左側', 'sisi kiri', null, 'arah', 'N5', '81b358e5bc.mp3', 54
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '左' and c.script is null);
update public.cards set back = 'Kiri', romaji = 'sa', example = '左側', example_id = 'sisi kiri', theme = 'arah', level = 'N5', audio_key = coalesce('81b358e5bc.mp3', audio_key), sort_order = 54
where type = 'kanji' and front = '左' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '右', 'Kanan', 'u', '右側', 'sisi kanan', null, 'arah', 'N5', 'e93bd074c9.mp3', 55
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '右' and c.script is null);
update public.cards set back = 'Kanan', romaji = 'u', example = '右側', example_id = 'sisi kanan', theme = 'arah', level = 'N5', audio_key = coalesce('e93bd074c9.mp3', audio_key), sort_order = 55
where type = 'kanji' and front = '右' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '中', 'Tengah / Dalam', 'chuu', '中学校', 'SMP', null, 'arah', 'N5', '7a726a6b02.mp3', 56
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '中' and c.script is null);
update public.cards set back = 'Tengah / Dalam', romaji = 'chuu', example = '中学校', example_id = 'SMP', theme = 'arah', level = 'N5', audio_key = coalesce('7a726a6b02.mp3', audio_key), sort_order = 56
where type = 'kanji' and front = '中' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '外', 'Luar', 'gai', '外国', 'luar negeri', null, 'arah', 'N5', '7892548ea0.mp3', 57
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '外' and c.script is null);
update public.cards set back = 'Luar', romaji = 'gai', example = '外国', example_id = 'luar negeri', theme = 'arah', level = 'N5', audio_key = coalesce('7892548ea0.mp3', audio_key), sort_order = 57
where type = 'kanji' and front = '外' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '前', 'Depan / Sebelum', 'zen', '午前', 'pagi (AM)', null, 'arah', 'N5', '172aebba3b.mp3', 58
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '前' and c.script is null);
update public.cards set back = 'Depan / Sebelum', romaji = 'zen', example = '午前', example_id = 'pagi (AM)', theme = 'arah', level = 'N5', audio_key = coalesce('172aebba3b.mp3', audio_key), sort_order = 58
where type = 'kanji' and front = '前' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '後', 'Belakang / Sesudah', 'go', '午後', 'siang/sore (PM)', null, 'arah', 'N5', '8338e52c2a.mp3', 59
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '後' and c.script is null);
update public.cards set back = 'Belakang / Sesudah', romaji = 'go', example = '午後', example_id = 'siang/sore (PM)', theme = 'arah', level = 'N5', audio_key = coalesce('8338e52c2a.mp3', audio_key), sort_order = 59
where type = 'kanji' and front = '後' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '東', 'Timur', 'tou', '東京', 'Tokyo', null, 'arah', 'N5', '058b6f147d.mp3', 60
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '東' and c.script is null);
update public.cards set back = 'Timur', romaji = 'tou', example = '東京', example_id = 'Tokyo', theme = 'arah', level = 'N5', audio_key = coalesce('058b6f147d.mp3', audio_key), sort_order = 60
where type = 'kanji' and front = '東' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '西', 'Barat', 'sei', '西口', 'pintu barat', null, 'arah', 'N5', '542bb0932f.mp3', 61
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '西' and c.script is null);
update public.cards set back = 'Barat', romaji = 'sei', example = '西口', example_id = 'pintu barat', theme = 'arah', level = 'N5', audio_key = coalesce('542bb0932f.mp3', audio_key), sort_order = 61
where type = 'kanji' and front = '西' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '南', 'Selatan', 'nan', '南口', 'pintu selatan', null, 'arah', 'N5', 'b19662b708.mp3', 62
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '南' and c.script is null);
update public.cards set back = 'Selatan', romaji = 'nan', example = '南口', example_id = 'pintu selatan', theme = 'arah', level = 'N5', audio_key = coalesce('b19662b708.mp3', audio_key), sort_order = 62
where type = 'kanji' and front = '南' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '北', 'Utara', 'hoku', '北口', 'pintu utara', null, 'arah', 'N5', '6b9dd05b0f.mp3', 63
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '北' and c.script is null);
update public.cards set back = 'Utara', romaji = 'hoku', example = '北口', example_id = 'pintu utara', theme = 'arah', level = 'N5', audio_key = coalesce('6b9dd05b0f.mp3', audio_key), sort_order = 63
where type = 'kanji' and front = '北' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '国', 'Negara', 'koku', '中国', 'Tiongkok', null, 'tempat', 'N5', '66fde06ecd.mp3', 64
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '国' and c.script is null);
update public.cards set back = 'Negara', romaji = 'koku', example = '中国', example_id = 'Tiongkok', theme = 'tempat', level = 'N5', audio_key = coalesce('66fde06ecd.mp3', audio_key), sort_order = 64
where type = 'kanji' and front = '国' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '校', 'Sekolah', 'kou', '学校', 'sekolah', null, 'tempat', 'N5', 'd969bf3c11.mp3', 65
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '校' and c.script is null);
update public.cards set back = 'Sekolah', romaji = 'kou', example = '学校', example_id = 'sekolah', theme = 'tempat', level = 'N5', audio_key = coalesce('d969bf3c11.mp3', audio_key), sort_order = 65
where type = 'kanji' and front = '校' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '駅', 'Stasiun', 'eki', '駅前', 'depan stasiun', null, 'tempat', 'N5', 'f26f2e4293.mp3', 66
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '駅' and c.script is null);
update public.cards set back = 'Stasiun', romaji = 'eki', example = '駅前', example_id = 'depan stasiun', theme = 'tempat', level = 'N5', audio_key = coalesce('f26f2e4293.mp3', audio_key), sort_order = 66
where type = 'kanji' and front = '駅' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '店', 'Toko', 'ten', '喫茶店', 'kedai kopi', null, 'tempat', 'N5', '8755c0574f.mp3', 67
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '店' and c.script is null);
update public.cards set back = 'Toko', romaji = 'ten', example = '喫茶店', example_id = 'kedai kopi', theme = 'tempat', level = 'N5', audio_key = coalesce('8755c0574f.mp3', audio_key), sort_order = 67
where type = 'kanji' and front = '店' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '社', 'Perusahaan / Kuil', 'sha', '会社', 'perusahaan', null, 'tempat', 'N5', '605cbfae56.mp3', 68
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '社' and c.script is null);
update public.cards set back = 'Perusahaan / Kuil', romaji = 'sha', example = '会社', example_id = 'perusahaan', theme = 'tempat', level = 'N5', audio_key = coalesce('605cbfae56.mp3', audio_key), sort_order = 68
where type = 'kanji' and front = '社' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '道', 'Jalan / Cara', 'dou', '道路', 'jalan raya', null, 'tempat', 'N5', 'e6605cf601.mp3', 69
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '道' and c.script is null);
update public.cards set back = 'Jalan / Cara', romaji = 'dou', example = '道路', example_id = 'jalan raya', theme = 'tempat', level = 'N5', audio_key = coalesce('e6605cf601.mp3', audio_key), sort_order = 69
where type = 'kanji' and front = '道' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '車', 'Mobil / Kendaraan', 'sha', '自転車', 'sepeda', null, 'tempat', 'N5', '211dddf921.mp3', 70
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '車' and c.script is null);
update public.cards set back = 'Mobil / Kendaraan', romaji = 'sha', example = '自転車', example_id = 'sepeda', theme = 'tempat', level = 'N5', audio_key = coalesce('211dddf921.mp3', audio_key), sort_order = 70
where type = 'kanji' and front = '車' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '本', 'Buku / Asal', 'hon', '日本', 'Jepang', null, 'tempat', 'N5', '01b64b5814.mp3', 71
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '本' and c.script is null);
update public.cards set back = 'Buku / Asal', romaji = 'hon', example = '日本', example_id = 'Jepang', theme = 'tempat', level = 'N5', audio_key = coalesce('01b64b5814.mp3', audio_key), sort_order = 71
where type = 'kanji' and front = '本' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '語', 'Bahasa', 'go', '日本語', 'bahasa Jepang', null, 'tempat', 'N5', 'f31040750b.mp3', 72
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '語' and c.script is null);
update public.cards set back = 'Bahasa', romaji = 'go', example = '日本語', example_id = 'bahasa Jepang', theme = 'tempat', level = 'N5', audio_key = coalesce('f31040750b.mp3', audio_key), sort_order = 72
where type = 'kanji' and front = '語' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '書', 'Menulis / Buku', 'sho', '辞書', 'kamus', null, 'tempat', 'N5', '97666def0e.mp3', 73
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '書' and c.script is null);
update public.cards set back = 'Menulis / Buku', romaji = 'sho', example = '辞書', example_id = 'kamus', theme = 'tempat', level = 'N5', audio_key = coalesce('97666def0e.mp3', audio_key), sort_order = 73
where type = 'kanji' and front = '書' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '文', 'Kalimat / Tulisan', 'bun', '作文', 'karangan', null, 'tempat', 'N5', 'b0b1f1ee87.mp3', 74
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '文' and c.script is null);
update public.cards set back = 'Kalimat / Tulisan', romaji = 'bun', example = '作文', example_id = 'karangan', theme = 'tempat', level = 'N5', audio_key = coalesce('b0b1f1ee87.mp3', audio_key), sort_order = 74
where type = 'kanji' and front = '文' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '今', 'Sekarang', 'kon', '今日', 'hari ini', null, 'tempat', 'N5', '858a1996f8.mp3', 75
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '今' and c.script is null);
update public.cards set back = 'Sekarang', romaji = 'kon', example = '今日', example_id = 'hari ini', theme = 'tempat', level = 'N5', audio_key = coalesce('858a1996f8.mp3', audio_key), sort_order = 75
where type = 'kanji' and front = '今' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '午', 'Tengah hari', 'go', '午前中', 'sepanjang pagi', null, 'tempat', 'N5', '2010ea0ae8.mp3', 76
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '午' and c.script is null);
update public.cards set back = 'Tengah hari', romaji = 'go', example = '午前中', example_id = 'sepanjang pagi', theme = 'tempat', level = 'N5', audio_key = coalesce('2010ea0ae8.mp3', audio_key), sort_order = 76
where type = 'kanji' and front = '午' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '毎', 'Setiap', 'mai', '毎週', 'setiap minggu', null, 'tempat', 'N5', 'e11df8f795.mp3', 77
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '毎' and c.script is null);
update public.cards set back = 'Setiap', romaji = 'mai', example = '毎週', example_id = 'setiap minggu', theme = 'tempat', level = 'N5', audio_key = coalesce('e11df8f795.mp3', audio_key), sort_order = 77
where type = 'kanji' and front = '毎' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '行', 'Pergi', 'kou', '銀行', 'bank', null, 'aksi', 'N5', '8ea2b1a28d.mp3', 78
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '行' and c.script is null);
update public.cards set back = 'Pergi', romaji = 'kou', example = '銀行', example_id = 'bank', theme = 'aksi', level = 'N5', audio_key = coalesce('8ea2b1a28d.mp3', audio_key), sort_order = 78
where type = 'kanji' and front = '行' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '来', 'Datang', 'rai', '来週', 'minggu depan', null, 'aksi', 'N5', '9d52e34237.mp3', 79
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '来' and c.script is null);
update public.cards set back = 'Datang', romaji = 'rai', example = '来週', example_id = 'minggu depan', theme = 'aksi', level = 'N5', audio_key = coalesce('9d52e34237.mp3', audio_key), sort_order = 79
where type = 'kanji' and front = '来' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '帰', 'Pulang', 'ki', '帰国', 'pulang ke negara asal', null, 'aksi', 'N5', '8e57c31ddf.mp3', 80
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '帰' and c.script is null);
update public.cards set back = 'Pulang', romaji = 'ki', example = '帰国', example_id = 'pulang ke negara asal', theme = 'aksi', level = 'N5', audio_key = coalesce('8e57c31ddf.mp3', audio_key), sort_order = 80
where type = 'kanji' and front = '帰' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '見', 'Melihat', 'ken', '見学', 'kunjungan belajar', null, 'aksi', 'N5', 'cb8c99887a.mp3', 81
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '見' and c.script is null);
update public.cards set back = 'Melihat', romaji = 'ken', example = '見学', example_id = 'kunjungan belajar', theme = 'aksi', level = 'N5', audio_key = coalesce('cb8c99887a.mp3', audio_key), sort_order = 81
where type = 'kanji' and front = '見' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '聞', 'Mendengar / Bertanya', 'bun', '新聞', 'koran', null, 'aksi', 'N5', '4c1993fed8.mp3', 82
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '聞' and c.script is null);
update public.cards set back = 'Mendengar / Bertanya', romaji = 'bun', example = '新聞', example_id = 'koran', theme = 'aksi', level = 'N5', audio_key = coalesce('4c1993fed8.mp3', audio_key), sort_order = 82
where type = 'kanji' and front = '聞' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '食', 'Makan', 'shoku', '食堂', 'kantin', null, 'aksi', 'N5', '813a882206.mp3', 83
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '食' and c.script is null);
update public.cards set back = 'Makan', romaji = 'shoku', example = '食堂', example_id = 'kantin', theme = 'aksi', level = 'N5', audio_key = coalesce('813a882206.mp3', audio_key), sort_order = 83
where type = 'kanji' and front = '食' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '飲', 'Minum', 'in', '飲み物', 'minuman', null, 'aksi', 'N5', 'ff998bd5e8.mp3', 84
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '飲' and c.script is null);
update public.cards set back = 'Minum', romaji = 'in', example = '飲み物', example_id = 'minuman', theme = 'aksi', level = 'N5', audio_key = coalesce('ff998bd5e8.mp3', audio_key), sort_order = 84
where type = 'kanji' and front = '飲' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '話', 'Berbicara / Cerita', 'wa', '電話', 'telepon', null, 'aksi', 'N5', '78b47ae41b.mp3', 85
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '話' and c.script is null);
update public.cards set back = 'Berbicara / Cerita', romaji = 'wa', example = '電話', example_id = 'telepon', theme = 'aksi', level = 'N5', audio_key = coalesce('78b47ae41b.mp3', audio_key), sort_order = 85
where type = 'kanji' and front = '話' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '読', 'Membaca', 'doku', '読書', 'membaca buku', null, 'aksi', 'N5', 'c74c0bcb54.mp3', 86
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '読' and c.script is null);
update public.cards set back = 'Membaca', romaji = 'doku', example = '読書', example_id = 'membaca buku', theme = 'aksi', level = 'N5', audio_key = coalesce('c74c0bcb54.mp3', audio_key), sort_order = 86
where type = 'kanji' and front = '読' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '立', 'Berdiri', 'ritsu', '立つ', 'berdiri', null, 'aksi', 'N5', '0b60a07fb4.mp3', 87
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '立' and c.script is null);
update public.cards set back = 'Berdiri', romaji = 'ritsu', example = '立つ', example_id = 'berdiri', theme = 'aksi', level = 'N5', audio_key = coalesce('0b60a07fb4.mp3', audio_key), sort_order = 87
where type = 'kanji' and front = '立' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '休', 'Istirahat / Libur', 'kyuu', '休み', 'hari libur', null, 'aksi', 'N5', 'c1765bab9e.mp3', 88
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '休' and c.script is null);
update public.cards set back = 'Istirahat / Libur', romaji = 'kyuu', example = '休み', example_id = 'hari libur', theme = 'aksi', level = 'N5', audio_key = coalesce('c1765bab9e.mp3', audio_key), sort_order = 88
where type = 'kanji' and front = '休' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '入', 'Masuk / Memasukkan', 'nyuu', '入学', 'masuk sekolah', null, 'aksi', 'N5', 'eab27f4ac8.mp3', 89
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '入' and c.script is null);
update public.cards set back = 'Masuk / Memasukkan', romaji = 'nyuu', example = '入学', example_id = 'masuk sekolah', theme = 'aksi', level = 'N5', audio_key = coalesce('eab27f4ac8.mp3', audio_key), sort_order = 89
where type = 'kanji' and front = '入' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '出', 'Keluar / Mengeluarkan', 'shutsu', '出口', 'pintu keluar', null, 'aksi', 'N5', '3ca6e73dde.mp3', 90
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '出' and c.script is null);
update public.cards set back = 'Keluar / Mengeluarkan', romaji = 'shutsu', example = '出口', example_id = 'pintu keluar', theme = 'aksi', level = 'N5', audio_key = coalesce('3ca6e73dde.mp3', audio_key), sort_order = 90
where type = 'kanji' and front = '出' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '大', 'Besar', 'dai', '大学', 'universitas', null, 'aksi', 'N5', '04d5f579ed.mp3', 91
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '大' and c.script is null);
update public.cards set back = 'Besar', romaji = 'dai', example = '大学', example_id = 'universitas', theme = 'aksi', level = 'N5', audio_key = coalesce('04d5f579ed.mp3', audio_key), sort_order = 91
where type = 'kanji' and front = '大' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '小', 'Kecil', 'shou', '小学校', 'SD', null, 'aksi', 'N5', '394a1eb06c.mp3', 92
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '小' and c.script is null);
update public.cards set back = 'Kecil', romaji = 'shou', example = '小学校', example_id = 'SD', theme = 'aksi', level = 'N5', audio_key = coalesce('394a1eb06c.mp3', audio_key), sort_order = 92
where type = 'kanji' and front = '小' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '高', 'Tinggi / Mahal', 'kou', '高校', 'SMA', null, 'aksi', 'N5', 'c53c9bc9de.mp3', 93
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '高' and c.script is null);
update public.cards set back = 'Tinggi / Mahal', romaji = 'kou', example = '高校', example_id = 'SMA', theme = 'aksi', level = 'N5', audio_key = coalesce('c53c9bc9de.mp3', audio_key), sort_order = 93
where type = 'kanji' and front = '高' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '安', 'Murah / Aman', 'an', '安心', 'lega / tenang', null, 'aksi', 'N5', '23f85837b5.mp3', 94
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '安' and c.script is null);
update public.cards set back = 'Murah / Aman', romaji = 'an', example = '安心', example_id = 'lega / tenang', theme = 'aksi', level = 'N5', audio_key = coalesce('23f85837b5.mp3', audio_key), sort_order = 94
where type = 'kanji' and front = '安' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '新', 'Baru', 'shin', '新しい', 'baru', null, 'aksi', 'N5', '51073ad2e4.mp3', 95
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '新' and c.script is null);
update public.cards set back = 'Baru', romaji = 'shin', example = '新しい', example_id = 'baru', theme = 'aksi', level = 'N5', audio_key = coalesce('51073ad2e4.mp3', audio_key), sort_order = 95
where type = 'kanji' and front = '新' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '古', 'Lama / Tua', 'ko', '古い', 'lama / kuno', null, 'aksi', 'N5', '0bb21d384d.mp3', 96
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '古' and c.script is null);
update public.cards set back = 'Lama / Tua', romaji = 'ko', example = '古い', example_id = 'lama / kuno', theme = 'aksi', level = 'N5', audio_key = coalesce('0bb21d384d.mp3', audio_key), sort_order = 96
where type = 'kanji' and front = '古' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '白', 'Putih', 'haku', '白い', 'putih', null, 'aksi', 'N5', 'b9be63dcb4.mp3', 97
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '白' and c.script is null);
update public.cards set back = 'Putih', romaji = 'haku', example = '白い', example_id = 'putih', theme = 'aksi', level = 'N5', audio_key = coalesce('b9be63dcb4.mp3', audio_key), sort_order = 97
where type = 'kanji' and front = '白' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '長', 'Panjang / Kepala', 'chou', '校長', 'kepala sekolah', null, 'aksi', 'N5', '5932c57396.mp3', 98
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '長' and c.script is null);
update public.cards set back = 'Panjang / Kepala', romaji = 'chou', example = '校長', example_id = 'kepala sekolah', theme = 'aksi', level = 'N5', audio_key = coalesce('5932c57396.mp3', audio_key), sort_order = 98
where type = 'kanji' and front = '長' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '多', 'Banyak', 'ta', '多い', 'banyak', null, 'aksi', 'N5', '5ab8b66eb8.mp3', 99
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '多' and c.script is null);
update public.cards set back = 'Banyak', romaji = 'ta', example = '多い', example_id = 'banyak', theme = 'aksi', level = 'N5', audio_key = coalesce('5ab8b66eb8.mp3', audio_key), sort_order = 99
where type = 'kanji' and front = '多' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '回', 'Putaran / Kali', 'kai', '今回', 'kali ini', null, 'angka', 'N4', '98381ca5d3.mp3', 100
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '回' and c.script is null);
update public.cards set back = 'Putaran / Kali', romaji = 'kai', example = '今回', example_id = 'kali ini', theme = 'angka', level = 'N4', audio_key = coalesce('98381ca5d3.mp3', audio_key), sort_order = 100
where type = 'kanji' and front = '回' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '度', 'Derajat / Kali', 'do', '今度', 'lain kali', null, 'angka', 'N4', '6badb30428.mp3', 101
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '度' and c.script is null);
update public.cards set back = 'Derajat / Kali', romaji = 'do', example = '今度', example_id = 'lain kali', theme = 'angka', level = 'N4', audio_key = coalesce('6badb30428.mp3', audio_key), sort_order = 101
where type = 'kanji' and front = '度' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '番', 'Nomor / Giliran', 'ban', '一番', 'nomor satu / paling', null, 'angka', 'N4', '419d11f5e0.mp3', 102
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '番' and c.script is null);
update public.cards set back = 'Nomor / Giliran', romaji = 'ban', example = '一番', example_id = 'nomor satu / paling', theme = 'angka', level = 'N4', audio_key = coalesce('419d11f5e0.mp3', audio_key), sort_order = 102
where type = 'kanji' and front = '番' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '倍', 'Kali lipat', 'bai', '二倍', 'dua kali lipat', null, 'angka', 'N4', 'b667efcd4e.mp3', 103
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '倍' and c.script is null);
update public.cards set back = 'Kali lipat', romaji = 'bai', example = '二倍', example_id = 'dua kali lipat', theme = 'angka', level = 'N4', audio_key = coalesce('b667efcd4e.mp3', audio_key), sort_order = 103
where type = 'kanji' and front = '倍' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '朝', 'Pagi', 'chou', '今朝', 'pagi ini', null, 'waktu', 'N4', 'a070399dbf.mp3', 104
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '朝' and c.script is null);
update public.cards set back = 'Pagi', romaji = 'chou', example = '今朝', example_id = 'pagi ini', theme = 'waktu', level = 'N4', audio_key = coalesce('a070399dbf.mp3', audio_key), sort_order = 104
where type = 'kanji' and front = '朝' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '昼', 'Siang', 'chuu', '昼ご飯', 'makan siang', null, 'waktu', 'N4', '396b000ef1.mp3', 105
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '昼' and c.script is null);
update public.cards set back = 'Siang', romaji = 'chuu', example = '昼ご飯', example_id = 'makan siang', theme = 'waktu', level = 'N4', audio_key = coalesce('396b000ef1.mp3', audio_key), sort_order = 105
where type = 'kanji' and front = '昼' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '夜', 'Malam', 'ya', '今夜', 'malam ini', null, 'waktu', 'N4', '78af1c00ff.mp3', 106
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '夜' and c.script is null);
update public.cards set back = 'Malam', romaji = 'ya', example = '今夜', example_id = 'malam ini', theme = 'waktu', level = 'N4', audio_key = coalesce('78af1c00ff.mp3', audio_key), sort_order = 106
where type = 'kanji' and front = '夜' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '春', 'Musim semi', 'shun', '春休み', 'libur musim semi', null, 'waktu', 'N4', '8c2f728807.mp3', 107
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '春' and c.script is null);
update public.cards set back = 'Musim semi', romaji = 'shun', example = '春休み', example_id = 'libur musim semi', theme = 'waktu', level = 'N4', audio_key = coalesce('8c2f728807.mp3', audio_key), sort_order = 107
where type = 'kanji' and front = '春' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '夏', 'Musim panas', 'ka', '夏休み', 'libur musim panas', null, 'waktu', 'N4', '1a5e855446.mp3', 108
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '夏' and c.script is null);
update public.cards set back = 'Musim panas', romaji = 'ka', example = '夏休み', example_id = 'libur musim panas', theme = 'waktu', level = 'N4', audio_key = coalesce('1a5e855446.mp3', audio_key), sort_order = 108
where type = 'kanji' and front = '夏' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '秋', 'Musim gugur', 'shuu', '秋風', 'angin musim gugur', null, 'waktu', 'N4', '21b6bcf4dc.mp3', 109
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '秋' and c.script is null);
update public.cards set back = 'Musim gugur', romaji = 'shuu', example = '秋風', example_id = 'angin musim gugur', theme = 'waktu', level = 'N4', audio_key = coalesce('21b6bcf4dc.mp3', audio_key), sort_order = 109
where type = 'kanji' and front = '秋' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '冬', 'Musim dingin', 'tou', '冬休み', 'libur musim dingin', null, 'waktu', 'N4', '9a00001d9f.mp3', 110
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '冬' and c.script is null);
update public.cards set back = 'Musim dingin', romaji = 'tou', example = '冬休み', example_id = 'libur musim dingin', theme = 'waktu', level = 'N4', audio_key = coalesce('9a00001d9f.mp3', audio_key), sort_order = 110
where type = 'kanji' and front = '冬' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '家', 'Rumah / Keluarga', 'ka', '家族', 'keluarga', null, 'orang', 'N4', '710a4d550b.mp3', 111
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '家' and c.script is null);
update public.cards set back = 'Rumah / Keluarga', romaji = 'ka', example = '家族', example_id = 'keluarga', theme = 'orang', level = 'N4', audio_key = coalesce('710a4d550b.mp3', audio_key), sort_order = 111
where type = 'kanji' and front = '家' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '族', 'Suku / Keluarga', 'zoku', '親族', 'kerabat', null, 'orang', 'N4', 'e96a371402.mp3', 112
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '族' and c.script is null);
update public.cards set back = 'Suku / Keluarga', romaji = 'zoku', example = '親族', example_id = 'kerabat', theme = 'orang', level = 'N4', audio_key = coalesce('e96a371402.mp3', audio_key), sort_order = 112
where type = 'kanji' and front = '族' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '兄', 'Kakak laki-laki', 'kei', 'お兄さん', 'kakak laki-laki (sopan)', null, 'orang', 'N4', 'ecaf215b03.mp3', 113
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '兄' and c.script is null);
update public.cards set back = 'Kakak laki-laki', romaji = 'kei', example = 'お兄さん', example_id = 'kakak laki-laki (sopan)', theme = 'orang', level = 'N4', audio_key = coalesce('ecaf215b03.mp3', audio_key), sort_order = 113
where type = 'kanji' and front = '兄' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '姉', 'Kakak perempuan', 'shi', 'お姉さん', 'kakak perempuan (sopan)', null, 'orang', 'N4', '8cf44fafbf.mp3', 114
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '姉' and c.script is null);
update public.cards set back = 'Kakak perempuan', romaji = 'shi', example = 'お姉さん', example_id = 'kakak perempuan (sopan)', theme = 'orang', level = 'N4', audio_key = coalesce('8cf44fafbf.mp3', audio_key), sort_order = 114
where type = 'kanji' and front = '姉' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '弟', 'Adik laki-laki', 'tei', '兄弟', 'saudara kandung', null, 'orang', 'N4', '8a0c119f72.mp3', 115
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '弟' and c.script is null);
update public.cards set back = 'Adik laki-laki', romaji = 'tei', example = '兄弟', example_id = 'saudara kandung', theme = 'orang', level = 'N4', audio_key = coalesce('8a0c119f72.mp3', audio_key), sort_order = 115
where type = 'kanji' and front = '弟' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '妹', 'Adik perempuan', 'mai', '姉妹', 'saudara perempuan', null, 'orang', 'N4', '09e56db934.mp3', 116
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '妹' and c.script is null);
update public.cards set back = 'Adik perempuan', romaji = 'mai', example = '姉妹', example_id = 'saudara perempuan', theme = 'orang', level = 'N4', audio_key = coalesce('09e56db934.mp3', audio_key), sort_order = 116
where type = 'kanji' and front = '妹' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '医', 'Dokter / Medis', 'i', '医者', 'dokter', null, 'orang', 'N4', 'b68960b205.mp3', 117
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '医' and c.script is null);
update public.cards set back = 'Dokter / Medis', romaji = 'i', example = '医者', example_id = 'dokter', theme = 'orang', level = 'N4', audio_key = coalesce('b68960b205.mp3', audio_key), sort_order = 117
where type = 'kanji' and front = '医' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '体', 'Tubuh / Badan', 'tai', '体育', 'pendidikan jasmani', null, 'tubuh', 'N4', '3f8db64ebe.mp3', 118
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '体' and c.script is null);
update public.cards set back = 'Tubuh / Badan', romaji = 'tai', example = '体育', example_id = 'pendidikan jasmani', theme = 'tubuh', level = 'N4', audio_key = coalesce('3f8db64ebe.mp3', audio_key), sort_order = 118
where type = 'kanji' and front = '体' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '頭', 'Kepala', 'tou', '頭痛', 'sakit kepala', null, 'tubuh', 'N4', 'cccc822ca7.mp3', 119
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '頭' and c.script is null);
update public.cards set back = 'Kepala', romaji = 'tou', example = '頭痛', example_id = 'sakit kepala', theme = 'tubuh', level = 'N4', audio_key = coalesce('cccc822ca7.mp3', audio_key), sort_order = 119
where type = 'kanji' and front = '頭' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '顔', 'Wajah', 'gan', '笑顔', 'wajah tersenyum', null, 'tubuh', 'N4', '6658229944.mp3', 120
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '顔' and c.script is null);
update public.cards set back = 'Wajah', romaji = 'gan', example = '笑顔', example_id = 'wajah tersenyum', theme = 'tubuh', level = 'N4', audio_key = coalesce('6658229944.mp3', audio_key), sort_order = 120
where type = 'kanji' and front = '顔' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '心', 'Hati / Pikiran', 'shin', '安心', 'tenang / lega', null, 'tubuh', 'N4', '23f85837b5.mp3', 121
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '心' and c.script is null);
update public.cards set back = 'Hati / Pikiran', romaji = 'shin', example = '安心', example_id = 'tenang / lega', theme = 'tubuh', level = 'N4', audio_key = coalesce('23f85837b5.mp3', audio_key), sort_order = 121
where type = 'kanji' and front = '心' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '声', 'Suara', 'sei', '大声', 'suara keras', null, 'tubuh', 'N4', '58677cb9f0.mp3', 122
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '声' and c.script is null);
update public.cards set back = 'Suara', romaji = 'sei', example = '大声', example_id = 'suara keras', theme = 'tubuh', level = 'N4', audio_key = coalesce('58677cb9f0.mp3', audio_key), sort_order = 122
where type = 'kanji' and front = '声' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '海', 'Laut', 'kai', '海外', 'luar negeri', null, 'tubuh', 'N4', 'b0ae76253e.mp3', 123
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '海' and c.script is null);
update public.cards set back = 'Laut', romaji = 'kai', example = '海外', example_id = 'luar negeri', theme = 'tubuh', level = 'N4', audio_key = coalesce('b0ae76253e.mp3', audio_key), sort_order = 123
where type = 'kanji' and front = '海' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '風', 'Angin / Gaya', 'fuu', '台風', 'angin topan', null, 'tubuh', 'N4', 'e0c90900fc.mp3', 124
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '風' and c.script is null);
update public.cards set back = 'Angin / Gaya', romaji = 'fuu', example = '台風', example_id = 'angin topan', theme = 'tubuh', level = 'N4', audio_key = coalesce('e0c90900fc.mp3', audio_key), sort_order = 124
where type = 'kanji' and front = '風' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '近', 'Dekat', 'kin', '最近', 'akhir-akhir ini', null, 'arah', 'N4', '746e2dac67.mp3', 125
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '近' and c.script is null);
update public.cards set back = 'Dekat', romaji = 'kin', example = '最近', example_id = 'akhir-akhir ini', theme = 'arah', level = 'N4', audio_key = coalesce('746e2dac67.mp3', audio_key), sort_order = 125
where type = 'kanji' and front = '近' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '遠', 'Jauh', 'en', '遠足', 'karyawisata', null, 'arah', 'N4', '5dadf7b451.mp3', 126
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '遠' and c.script is null);
update public.cards set back = 'Jauh', romaji = 'en', example = '遠足', example_id = 'karyawisata', theme = 'arah', level = 'N4', audio_key = coalesce('5dadf7b451.mp3', audio_key), sort_order = 126
where type = 'kanji' and front = '遠' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '広', 'Luas', 'kou', '広場', 'lapangan / alun-alun', null, 'arah', 'N4', '05abb16ab5.mp3', 127
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '広' and c.script is null);
update public.cards set back = 'Luas', romaji = 'kou', example = '広場', example_id = 'lapangan / alun-alun', theme = 'arah', level = 'N4', audio_key = coalesce('05abb16ab5.mp3', audio_key), sort_order = 127
where type = 'kanji' and front = '広' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '通', 'Melewati / Rutin', 'tsuu', '交通', 'lalu lintas', null, 'arah', 'N4', '369e23f6e7.mp3', 128
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '通' and c.script is null);
update public.cards set back = 'Melewati / Rutin', romaji = 'tsuu', example = '交通', example_id = 'lalu lintas', theme = 'arah', level = 'N4', audio_key = coalesce('369e23f6e7.mp3', audio_key), sort_order = 128
where type = 'kanji' and front = '通' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '強', 'Kuat', 'kyou', '勉強', 'belajar', null, 'arah', 'N4', 'e8abf361a8.mp3', 129
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '強' and c.script is null);
update public.cards set back = 'Kuat', romaji = 'kyou', example = '勉強', example_id = 'belajar', theme = 'arah', level = 'N4', audio_key = coalesce('e8abf361a8.mp3', audio_key), sort_order = 129
where type = 'kanji' and front = '強' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '重', 'Berat / Bertumpuk', 'juu', '重要', 'penting', null, 'arah', 'N4', 'cbc94230c5.mp3', 130
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '重' and c.script is null);
update public.cards set back = 'Berat / Bertumpuk', romaji = 'juu', example = '重要', example_id = 'penting', theme = 'arah', level = 'N4', audio_key = coalesce('cbc94230c5.mp3', audio_key), sort_order = 130
where type = 'kanji' and front = '重' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '室', 'Ruangan', 'shitsu', '教室', 'ruang kelas', null, 'tempat', 'N4', '7e12821a5b.mp3', 131
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '室' and c.script is null);
update public.cards set back = 'Ruangan', romaji = 'shitsu', example = '教室', example_id = 'ruang kelas', theme = 'tempat', level = 'N4', audio_key = coalesce('7e12821a5b.mp3', audio_key), sort_order = 131
where type = 'kanji' and front = '室' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '館', 'Gedung', 'kan', '図書館', 'perpustakaan', null, 'tempat', 'N4', '36f9f83211.mp3', 132
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '館' and c.script is null);
update public.cards set back = 'Gedung', romaji = 'kan', example = '図書館', example_id = 'perpustakaan', theme = 'tempat', level = 'N4', audio_key = coalesce('36f9f83211.mp3', audio_key), sort_order = 132
where type = 'kanji' and front = '館' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '院', 'Lembaga / RS', 'in', '病院', 'rumah sakit', null, 'tempat', 'N4', '0cad0571d4.mp3', 133
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '院' and c.script is null);
update public.cards set back = 'Lembaga / RS', romaji = 'in', example = '病院', example_id = 'rumah sakit', theme = 'tempat', level = 'N4', audio_key = coalesce('0cad0571d4.mp3', audio_key), sort_order = 133
where type = 'kanji' and front = '院' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '町', 'Kota kecil', 'chou', '町中', 'pusat kota', null, 'tempat', 'N4', 'd5107181ec.mp3', 134
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '町' and c.script is null);
update public.cards set back = 'Kota kecil', romaji = 'chou', example = '町中', example_id = 'pusat kota', theme = 'tempat', level = 'N4', audio_key = coalesce('d5107181ec.mp3', audio_key), sort_order = 134
where type = 'kanji' and front = '町' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '村', 'Desa', 'son', '村人', 'penduduk desa', null, 'tempat', 'N4', 'c410e22140.mp3', 135
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '村' and c.script is null);
update public.cards set back = 'Desa', romaji = 'son', example = '村人', example_id = 'penduduk desa', theme = 'tempat', level = 'N4', audio_key = coalesce('c410e22140.mp3', audio_key), sort_order = 135
where type = 'kanji' and front = '村' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '京', 'Ibu kota', 'kyou', '京都', 'Kyoto', null, 'tempat', 'N4', '3fe44e06f2.mp3', 136
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '京' and c.script is null);
update public.cards set back = 'Ibu kota', romaji = 'kyou', example = '京都', example_id = 'Kyoto', theme = 'tempat', level = 'N4', audio_key = coalesce('3fe44e06f2.mp3', audio_key), sort_order = 136
where type = 'kanji' and front = '京' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '都', 'Metropolis / Ibu kota', 'to', '都合', 'keadaan / jadwal', null, 'tempat', 'N4', 'f5a6ca0abe.mp3', 137
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '都' and c.script is null);
update public.cards set back = 'Metropolis / Ibu kota', romaji = 'to', example = '都合', example_id = 'keadaan / jadwal', theme = 'tempat', level = 'N4', audio_key = coalesce('f5a6ca0abe.mp3', audio_key), sort_order = 137
where type = 'kanji' and front = '都' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '思', 'Berpikir / Merasa', 'shi', '思い出', 'kenangan', null, 'aksi', 'N4', '1a1f8b9160.mp3', 138
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '思' and c.script is null);
update public.cards set back = 'Berpikir / Merasa', romaji = 'shi', example = '思い出', example_id = 'kenangan', theme = 'aksi', level = 'N4', audio_key = coalesce('1a1f8b9160.mp3', audio_key), sort_order = 138
where type = 'kanji' and front = '思' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '知', 'Mengetahui', 'chi', '知識', 'pengetahuan', null, 'aksi', 'N4', '00488d4f41.mp3', 139
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '知' and c.script is null);
update public.cards set back = 'Mengetahui', romaji = 'chi', example = '知識', example_id = 'pengetahuan', theme = 'aksi', level = 'N4', audio_key = coalesce('00488d4f41.mp3', audio_key), sort_order = 139
where type = 'kanji' and front = '知' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '考', 'Memikirkan', 'kou', '考え', 'gagasan / pikiran', null, 'aksi', 'N4', '79bc6d8302.mp3', 140
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '考' and c.script is null);
update public.cards set back = 'Memikirkan', romaji = 'kou', example = '考え', example_id = 'gagasan / pikiran', theme = 'aksi', level = 'N4', audio_key = coalesce('79bc6d8302.mp3', audio_key), sort_order = 140
where type = 'kanji' and front = '考' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '教', 'Mengajar', 'kyou', '教師', 'guru', null, 'aksi', 'N4', '13fa57977a.mp3', 141
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '教' and c.script is null);
update public.cards set back = 'Mengajar', romaji = 'kyou', example = '教師', example_id = 'guru', theme = 'aksi', level = 'N4', audio_key = coalesce('13fa57977a.mp3', audio_key), sort_order = 141
where type = 'kanji' and front = '教' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '作', 'Membuat', 'saku', '作文', 'karangan', null, 'aksi', 'N4', 'b0b1f1ee87.mp3', 142
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '作' and c.script is null);
update public.cards set back = 'Membuat', romaji = 'saku', example = '作文', example_id = 'karangan', theme = 'aksi', level = 'N4', audio_key = coalesce('b0b1f1ee87.mp3', audio_key), sort_order = 142
where type = 'kanji' and front = '作' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '使', 'Menggunakan', 'shi', '大使館', 'kedutaan besar', null, 'aksi', 'N4', 'da2d097a23.mp3', 143
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '使' and c.script is null);
update public.cards set back = 'Menggunakan', romaji = 'shi', example = '大使館', example_id = 'kedutaan besar', theme = 'aksi', level = 'N4', audio_key = coalesce('da2d097a23.mp3', audio_key), sort_order = 143
where type = 'kanji' and front = '使' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '待', 'Menunggu', 'tai', '招待', 'undangan', null, 'aksi', 'N4', '0ee95a5974.mp3', 144
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '待' and c.script is null);
update public.cards set back = 'Menunggu', romaji = 'tai', example = '招待', example_id = 'undangan', theme = 'aksi', level = 'N4', audio_key = coalesce('0ee95a5974.mp3', audio_key), sort_order = 144
where type = 'kanji' and front = '待' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '歩', 'Berjalan kaki', 'ho', '散歩', 'jalan-jalan', null, 'aksi', 'N4', 'b2a2c7fef2.mp3', 145
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '歩' and c.script is null);
update public.cards set back = 'Berjalan kaki', romaji = 'ho', example = '散歩', example_id = 'jalan-jalan', theme = 'aksi', level = 'N4', audio_key = coalesce('b2a2c7fef2.mp3', audio_key), sort_order = 145
where type = 'kanji' and front = '歩' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '走', 'Berlari', 'sou', '競走', 'lomba lari', null, 'aksi', 'N4', '0893b8fa23.mp3', 146
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '走' and c.script is null);
update public.cards set back = 'Berlari', romaji = 'sou', example = '競走', example_id = 'lomba lari', theme = 'aksi', level = 'N4', audio_key = coalesce('0893b8fa23.mp3', audio_key), sort_order = 146
where type = 'kanji' and front = '走' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '起', 'Bangun / Terjadi', 'ki', '早起き', 'bangun pagi', null, 'aksi', 'N4', 'a5a6553364.mp3', 147
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '起' and c.script is null);
update public.cards set back = 'Bangun / Terjadi', romaji = 'ki', example = '早起き', example_id = 'bangun pagi', theme = 'aksi', level = 'N4', audio_key = coalesce('a5a6553364.mp3', audio_key), sort_order = 147
where type = 'kanji' and front = '起' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '買', 'Membeli', 'bai', '買い物', 'belanja', null, 'aksi', 'N4', 'd5e991c5fe.mp3', 148
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '買' and c.script is null);
update public.cards set back = 'Membeli', romaji = 'bai', example = '買い物', example_id = 'belanja', theme = 'aksi', level = 'N4', audio_key = coalesce('d5e991c5fe.mp3', audio_key), sort_order = 148
where type = 'kanji' and front = '買' and script is null;
insert into public.cards (type, front, back, romaji, example, example_id, script, theme, level, audio_key, sort_order)
select 'kanji', '開', 'Membuka', 'kai', '開始', 'mulai / pembukaan', null, 'aksi', 'N4', '11c4c23c0a.mp3', 149
where not exists (select 1 from public.cards c where c.type = 'kanji' and c.front = '開' and c.script is null);
update public.cards set back = 'Membuka', romaji = 'kai', example = '開始', example_id = 'mulai / pembukaan', theme = 'aksi', level = 'N4', audio_key = coalesce('11c4c23c0a.mp3', audio_key), sort_order = 149
where type = 'kanji' and front = '開' and script is null;
