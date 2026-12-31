-- Kjor i Supabase: SQL Editor -> New query -> Run
create table if not exists public.leagues (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 2 and 28),
  code text not null unique check (char_length(code) = 6),
  created_by text not null,
  created_at timestamptz not null default now()
);
create table if not exists public.league_members (
  league_id uuid not null references public.leagues(id) on delete cascade,
  player_id text not null,
  nickname text not null check (char_length(nickname) between 2 and 18),
  joined_at timestamptz not null default now(),
  primary key (league_id, player_id)
);
create table if not exists public.league_scores (
  id bigint generated always as identity primary key,
  league_id uuid not null references public.leagues(id) on delete cascade,
  player_id text not null,
  nickname text not null,
  score integer not null check (score >= 0 and score <= 10000000),
  created_at timestamptz not null default now()
);
create index if not exists league_scores_lookup on public.league_scores(league_id, score desc);

alter table public.leagues enable row level security;
alter table public.league_members enable row level security;
alter table public.league_scores enable row level security;

-- Public game: league codes are shared with friends. Scores are client-submitted;
-- this is suitable for a casual friends league, not a cheat-proof ranked service.
create policy "leagues can be created" on public.leagues for insert to anon with check (true);
create policy "leagues can be found by code" on public.leagues for select to anon using (true);
create policy "members can join" on public.league_members for insert to anon with check (true);
create policy "members can be viewed" on public.league_members for select to anon using (true);
create policy "scores can be submitted" on public.league_scores for insert to anon with check (true);
create policy "scores can be viewed" on public.league_scores for select to anon using (true);
create policy "members can update their nickname row" on public.league_members for update to anon using (true) with check (true);
