-- Kid Lane (คิดเล่น) online leaderboard, version 2: daily stars + 3-month seasons
-- Run once in Supabase: SQL Editor → New query → paste all → Run. Safe to run again.
--
-- How scoring works (matches the app):
--   Every day (Thailand time) a kid can earn up to 10 stars:
--     Memory Master: item 'm:<story>:<question>'  = 0.5 star each, max 10 items a day (5 stars)
--     Color Hunter:  item 'c:<colour>'            = 0.5 star each, max 10 items a day (5 stars)
--                    (before 2026-12-06 it was 1 star each, max 5 a day; old days keep that rule)
--   The leaderboard adds up all days in the season: Jan–Mar, Apr–Jun, Jul–Sep, Oct–Dec.
--   Nothing is deleted at season end; each season is simply counted on its own.

-- Clean up version 1 objects, if you ran the earlier script
drop function if exists public.leaderboard(text, text, int);
drop function if exists public.leaderboard(text, text, text, int);
drop table if exists public.kid_stars;
drop table if exists public.star_keys;

-- 1. Children shown on the boards (owned by the signed-in parent)
create table if not exists public.kids (
  id          uuid primary key default gen_random_uuid(),
  parent_id   uuid not null default auth.uid() references auth.users(id) on delete cascade,
  nickname    text not null check (nickname ~ '^[0-9]{1,2}-[0-9]{1,3}$'),  -- generated "adjective-number" code, no free text
  avatar      smallint not null check (avatar between 0 and 9),
  country     char(2) not null default 'TH' check (country ~ '^[A-Z]{2}$'),
  province    text check (province is null or (country = 'TH' and char_length(province) <= 40)),
  created_at  timestamptz not null default now()
);
create index if not exists kids_parent_idx on public.kids(parent_id);
create index if not exists kids_place_idx  on public.kids(country, province);

-- 2. What each kid earned, per day. One row per item per day.
create table if not exists public.kid_points (
  kid_id    uuid not null references public.kids(id) on delete cascade,
  day       date not null,
  item      text not null,
  earned_at timestamptz not null default now(),
  primary key (kid_id, day, item)
);
create index if not exists kid_points_day_idx on public.kid_points(day);

-- allowed items (re-created so running this file again adds the new colours)
alter table public.kid_points drop constraint if exists kid_points_item_check;
alter table public.kid_points add constraint kid_points_item_check
  check (item ~ '^(m:[0-9]{1,5}:[01]|c:(red|orange|yellow|green|blue|purple|pink|brown|beige|white|grey|black))$');

-- Thailand "today", used for the daily rules
create or replace function public.bkk_today() returns date
language sql stable as $$ select (now() at time zone 'Asia/Bangkok')::date $$;

-- 3. Row Level Security: parents see and change only their own kids.
alter table public.kids       enable row level security;
alter table public.kid_points enable row level security;

drop policy if exists "own kids" on public.kids;
create policy "own kids" on public.kids
  for all to authenticated
  using (parent_id = auth.uid()) with check (parent_id = auth.uid());

drop policy if exists "own points read" on public.kid_points;
create policy "own points read" on public.kid_points
  for select to authenticated
  using (exists (select 1 from public.kids k where k.id = kid_id and k.parent_id = auth.uid()));

-- Points can only be added for today or the 2 days before (lets a phone that was offline catch up),
-- and never for the future. No update/delete policy: points can't be edited.
drop policy if exists "own points add" on public.kid_points;
create policy "own points add" on public.kid_points
  for insert to authenticated
  with check (
    exists (select 1 from public.kids k where k.id = kid_id and k.parent_id = auth.uid())
    and day between public.bkk_today() - 2 and public.bkk_today()
  );

-- 4. Public leaderboard. Returns only nickname code, avatar, place and stars.
--    p_days:   3, 7 or 30 = the last N days (Thailand time, today included)
--    p_season: 'YYYY-Qn' (e.g. '2026-Q4'), used when p_days is null; null = the current season.
create or replace function public.leaderboard(
  p_country  text default null,
  p_province text default null,
  p_season   text default null,
  p_days     int  default null,
  p_limit    int  default 50
) returns table (rank bigint, kid_id uuid, nickname text, avatar smallint,
                 country text, province text, stars numeric)
language sql stable security definer set search_path = public as $$
  with q as (
    select case when p_season ~ '^[0-9]{4}-Q[1-4]$'
                then make_date(left(p_season, 4)::int, (right(p_season, 1)::int - 1) * 3 + 1, 1)
                else date_trunc('quarter', public.bkk_today())::date end as qs
  ),
  b as (                       -- [s, e) date range to count
    select case when p_days between 1 and 92 then public.bkk_today() - (p_days - 1) else qs end as s,
           case when p_days between 1 and 92 then public.bkk_today() + 1 else (qs + interval '3 months')::date end as e
    from q
  ),
  d as (                       -- stars per kid per day, with the daily caps
    select kp.kid_id,
           least(count(*) filter (where kp.item like 'm:%'), 10) * 0.5
         + case when kp.day < date '2026-12-06'
                then least(count(*) filter (where kp.item like 'c:%'), 5)
                else least(count(*) filter (where kp.item like 'c:%'), 10) * 0.5 end as pts,
           max(kp.earned_at) as last_at
    from public.kid_points kp, b
    where kp.day >= b.s and kp.day < b.e
    group by kp.kid_id, kp.day
  ),
  t as (
    select k.id, k.nickname, k.avatar, k.country::text as country, k.province,
           sum(d.pts) as stars, max(d.last_at) as last_at
    from public.kids k join d on d.kid_id = k.id
    where (p_country  is null or k.country  = p_country)
      and (p_province is null or k.province = p_province)
    group by k.id
  )
  select rank() over (order by stars desc), id, nickname, avatar, country, province, stars
  from t
  order by stars desc, last_at asc       -- ties: whoever got there first is listed first
  limit least(greatest(p_limit, 1), 100);
$$;

revoke all on function public.leaderboard(text, text, text, int, int) from public;
grant execute on function public.leaderboard(text, text, text, int, int) to anon, authenticated;
grant execute on function public.bkk_today() to anon, authenticated;
