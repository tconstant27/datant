-- Site consultable sans connexion : lecture seule des données SoloQ.
-- Restent réservés aux membres : scrims/officiels, objectifs du coach, notes de scouting,
-- liste des membres, et toute écriture (import, objectifs).
create policy "public lecture" on teams for select to anon using (true);
create policy "public lecture" on players for select to anon using (true);
create policy "public lecture" on matches for select to anon using (source = 'soloq');
create policy "public lecture" on match_participants for select to anon
  using (exists (select 1 from matches m where m.id = match_id and m.source = 'soloq'));
create policy "public lecture" on match_teams for select to anon
  using (exists (select 1 from matches m where m.id = match_id and m.source = 'soloq'));
create policy "public lecture" on match_timelines for select to anon
  using (exists (select 1 from matches m where m.id = match_id and m.source = 'soloq'));
grant select on teams, players, matches, match_participants, match_teams, match_timelines, v_player_games to anon;
revoke insert, update, delete, truncate on all tables in schema public from anon;
