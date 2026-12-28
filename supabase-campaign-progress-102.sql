-- Migrazione: consente di salvare la campagna oltre la missione 50.
-- Eseguire una sola volta nel SQL Editor di Supabase.
alter table public.game_saves drop constraint if exists game_saves_campaign_round_check;
alter table public.game_saves add constraint game_saves_campaign_round_check check (campaign_round between 0 and 500);
