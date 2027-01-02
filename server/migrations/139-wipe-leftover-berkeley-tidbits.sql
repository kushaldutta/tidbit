-- Migration 139: Wipe leftover tidbits for older Berkeley preset decks that already have full cards.
-- Study UI reads cards. Leftover tidbits make the Table Editor look like the deck was never rebuilt.

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'cs70');

DELETE FROM public.tidbits
WHERE category_id = 'cs70';

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'data100');

DELETE FROM public.tidbits
WHERE category_id = 'data100';

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'bio1a');

DELETE FROM public.tidbits
WHERE category_id = 'bio1a';

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'bio1b');

DELETE FROM public.tidbits
WHERE category_id = 'bio1b';

DELETE FROM public.saved_tidbits
WHERE tidbit_id IN (SELECT id FROM public.tidbits WHERE category_id = 'chem1a');

DELETE FROM public.tidbits
WHERE category_id = 'chem1a';
