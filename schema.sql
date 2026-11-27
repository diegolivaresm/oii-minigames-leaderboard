-- Krillion & Fermi Club: run this once in Supabase → SQL Editor → New query → Run

create table if not exists public.players (
  id         uuid primary key references auth.users (id) on delete cascade,
  name       text not null check (char_length(name) between 1 and 40),
  created_at timestamptz not null default now()
);

create table if not exists public.scores (
  player_id  uuid not null references public.players (id) on delete cascade,
  day        date not null,
  krillion   integer check (krillion between 0 and 700),
  fermi      numeric,
  updated_at timestamptz not null default now(),
  primary key (player_id, day),
  check (krillion is not null or fermi is not null)
);

-- Row level security: everyone can read, people can only write their own rows
alter table public.players enable row level security;
alter table public.scores  enable row level security;

drop policy if exists "players are public"   on public.players;
drop policy if exists "join as yourself"     on public.players;
drop policy if exists "rename yourself"      on public.players;
drop policy if exists "scores are public"    on public.scores;
drop policy if exists "add own scores"       on public.scores;
drop policy if exists "edit own scores"      on public.scores;
drop policy if exists "delete own scores"    on public.scores;

create policy "players are public" on public.players for select to anon, authenticated using (true);
create policy "join as yourself"   on public.players for insert to authenticated with check (auth.uid() = id);
create policy "rename yourself"    on public.players for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);

create policy "scores are public"  on public.scores for select to anon, authenticated using (true);
create policy "add own scores"     on public.scores for insert to authenticated with check (auth.uid() = player_id);
create policy "edit own scores"    on public.scores for update to authenticated using (auth.uid() = player_id) with check (auth.uid() = player_id);
create policy "delete own scores"  on public.scores for delete to authenticated using (auth.uid() = player_id);

grant select on public.players, public.scores to anon, authenticated;
grant insert, update on public.players to authenticated;
grant insert, update, delete on public.scores to authenticated;
