-- Avengers: Doomsday - salvataggi cloud per account Supabase
create table if not exists public.game_saves (
  user_id uuid primary key references auth.users(id) on delete cascade,
  hero_id text not null default 'thor',
  campaign_round integer not null default 0 check (campaign_round between 0 and 500),
  campaign_active boolean not null default false,
  arena_id text not null default 'original',
  updated_at timestamptz not null default now()
);
alter table public.game_saves enable row level security;
drop policy if exists "Users can read their own game save" on public.game_saves;
create policy "Users can read their own game save" on public.game_saves
  for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Users can insert their own game save" on public.game_saves;
create policy "Users can insert their own game save" on public.game_saves
  for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Users can update their own game save" on public.game_saves;
create policy "Users can update their own game save" on public.game_saves
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update on public.game_saves to authenticated;
