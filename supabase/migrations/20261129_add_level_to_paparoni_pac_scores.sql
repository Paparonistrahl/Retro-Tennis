-- PaparoniManiac: persist the reached level for every online highscore.
-- Safe for existing installations; existing rows remain NULL until their level is backfilled.
alter table public.paparoni_pac_scores
  add column if not exists level integer;

alter table public.paparoni_pac_scores
  drop constraint if exists paparoni_pac_scores_level_check;

alter table public.paparoni_pac_scores
  add constraint paparoni_pac_scores_level_check
  check (level is null or level between 1 and 999);
