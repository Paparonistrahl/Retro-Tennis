-- PaparoniManiac: ensure level storage exists and restore the known Level 6
-- for the second online leaderboard row shown in the 2026-11-29 screenshot.
alter table public.paparoni_pac_scores
  add column if not exists level integer;

alter table public.paparoni_pac_scores
  drop constraint if exists paparoni_pac_scores_level_check;

alter table public.paparoni_pac_scores
  add constraint paparoni_pac_scores_level_check
  check (level is null or level between 1 and 999);

-- Screenshot identifies rank 2 as PAPARONI with 53,700 points.
-- Target one exact matching row; do not modify any other leaderboard entry.
update public.paparoni_pac_scores
set level = 6
where id = (
  select id
  from public.paparoni_pac_scores
  where upper(player_name) = 'PAPARONI'
    and score = 53700
  order by created_at asc, id asc
  limit 1
);
