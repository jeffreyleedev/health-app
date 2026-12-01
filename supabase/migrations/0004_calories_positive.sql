-- Calorie entries must be at least 1 (0 used to be allowed).
--
-- Matches MIN_CALORIES in src/lib/entry-validation.ts (checked by
-- schema.guard.test.ts). The app refuses 0 too; this makes sure nothing can
-- store a value the app would refuse.
--
-- 0001 created the check inline as `calories >= 0`, which Postgres named
-- calorie_entries_calories_check. It's replaced by a named check.
--
-- NOT VALID: new and changed rows are checked, but rows already in the table
-- aren't, so this runs even if someone has logged a 0. Nothing is deleted.
-- To find those rows, and once they're fixed or removed, check them too:
--
--   select id, owner_id, date from public.calorie_entries where calories = 0;
--   alter table public.calorie_entries validate constraint calorie_entries_calories_positive;

alter table public.calorie_entries
  drop constraint if exists calorie_entries_calories_check,
  add constraint calorie_entries_calories_positive check (calories > 0) not valid;
