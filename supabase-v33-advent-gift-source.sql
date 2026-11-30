-- v33 (30/11/2026) : la liste « Cadeaux de Noël à remettre » (équipe) indique
-- si le cadeau vient d'une case du calendrier ou de la roue.
-- Seul changement : gifts_pending renvoie en plus 'kind' et 'case_day' (ajout pur).
-- Retour arrière : rejouer la définition de admin_advent_overview de supabase-v29-avent.sql.

create or replace function public.admin_advent_overview(p_pin text)
 returns jsonb
 language plpgsql
 security definer
 set search_path to 'public'
as $function$
declare
  c advent_config%rowtype;
  spent numeric;
begin
  if not is_admin_pin(p_pin) then
    raise exception 'Code admin incorrect';
  end if;
  select * into c from advent_config where id = 1;
  select coalesce(sum(value), 0) into spent from advent_plays where prize_type = 'gift';
  return jsonb_build_object(
    'enabled', c.enabled,
    'start_date', c.start_date,
    'end_date', c.end_date,
    'budget', c.budget,
    'spent', spent,
    'plays', (select count(*) from advent_plays),
    'points_given', (select coalesce(sum(points), 0) from advent_plays),
    'gifts_pending', coalesce((
      select jsonb_agg(jsonb_build_object(
        'id', p.id, 'label', p.label, 'value', p.value, 'created_at', p.created_at,
        'kind', p.kind, 'case_day', p.case_day,
        'member_name', trim(coalesce(m.first_name, '') || ' ' || coalesce(m.last_name, '')), 'member_code', m.code
      ) order by p.created_at)
      from advent_plays p join members m on m.id = p.member_id
      where p.prize_type = 'gift' and p.used_at is null
    ), '[]'::jsonb),
    'gifts_used', (select count(*) from advent_plays where prize_type = 'gift' and used_at is not null)
  );
end;
$function$;
