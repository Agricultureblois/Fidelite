-- v35 (05/12/2026) : le calendrier de l'Avent est ouvert le samedi.
-- Seul le dimanche reste fermé (pas de case ce jour-là).
-- Retour arrière : update advent_config set closed_dow = '{0,6}' where id = 1;
update advent_config set closed_dow = '{0}' where id = 1;
