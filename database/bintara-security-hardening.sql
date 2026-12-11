-- BINTARA SMART security hardening
-- Applied to Supabase project vcbhaxpbzhrqznqzwnsi on 2026-12-12.
-- This is an audit/replay reference. Review against the live schema before reapplying.

revoke all on table private.question_answer_keys from anon, authenticated;

create or replace function private.admin_get_question_answer_key(p_question_id uuid)
returns jsonb language plpgsql security definer set search_path = ''
as $function$
begin
  if auth.uid() is null or not private.is_admin() then
    raise exception 'Akses admin diperlukan.';
  end if;
  return (select q.answer_key from private.question_answer_keys q where q.question_id = p_question_id);
end;
$function$;

create or replace function private.admin_save_question_answer_key(p_question_id uuid, p_answer_key jsonb)
returns void language plpgsql security definer set search_path = ''
as $function$
begin
  if auth.uid() is null or not private.is_admin() then
    raise exception 'Akses admin diperlukan.';
  end if;
  insert into private.question_answer_keys(question_id, answer_key, updated_at)
  values (p_question_id, coalesce(p_answer_key, '{}'::jsonb), now())
  on conflict (question_id) do update
    set answer_key = excluded.answer_key, updated_at = now();
end;
$function$;

revoke all on function private.admin_get_question_answer_key(uuid) from public, anon;
revoke all on function private.admin_save_question_answer_key(uuid,jsonb) from public, anon;
grant execute on function private.admin_get_question_answer_key(uuid) to authenticated;
grant execute on function private.admin_save_question_answer_key(uuid,jsonb) to authenticated;

create or replace function public.admin_get_question_answer_key(p_question_id uuid)
returns jsonb language sql set search_path = ''
as $function$ select private.admin_get_question_answer_key(p_question_id); $function$;

create or replace function public.admin_save_question_answer_key(p_question_id uuid, p_answer_key jsonb)
returns void language sql set search_path = ''
as $function$ select private.admin_save_question_answer_key(p_question_id, p_answer_key); $function$;

revoke all on function public.admin_get_question_answer_key(uuid) from public, anon;
revoke all on function public.admin_save_question_answer_key(uuid,jsonb) from public, anon;
grant execute on function public.admin_get_question_answer_key(uuid) to authenticated;
grant execute on function public.admin_save_question_answer_key(uuid,jsonb) to authenticated;

drop policy if exists "insert answers to own attempts" on public.simulation_answers;
create policy "insert answers to own attempts" on public.simulation_answers
for insert to authenticated
with check (
  is_correct is null and points_awarded is null
  and exists (
    select 1 from public.simulation_attempts a
    join public.questions q on q.id = simulation_answers.question_id
    where a.id = simulation_answers.attempt_id
      and a.user_id = (select auth.uid()) and a.status = 'in_progress'
      and q.is_active = true and (q.track_id is null or q.track_id = a.track_id)
      and exists (
        select 1 from public.chained_simulation_steps st
        where st.simulation_id = a.simulation_id
          and simulation_answers.question_id = any(st.question_ids)
      )
  )
);

drop policy if exists "update answers to own attempts" on public.simulation_answers;
create policy "update answers to own attempts" on public.simulation_answers
for update to authenticated
using (
  exists (
    select 1 from public.simulation_attempts a
    where a.id = simulation_answers.attempt_id
      and a.user_id = (select auth.uid()) and a.status = 'in_progress'
  )
)
with check (
  is_correct is null and points_awarded is null
  and exists (
    select 1 from public.simulation_attempts a
    join public.questions q on q.id = simulation_answers.question_id
    where a.id = simulation_answers.attempt_id
      and a.user_id = (select auth.uid()) and a.status = 'in_progress'
      and q.is_active = true and (q.track_id is null or q.track_id = a.track_id)
      and exists (
        select 1 from public.chained_simulation_steps st
        where st.simulation_id = a.simulation_id
          and simulation_answers.question_id = any(st.question_ids)
      )
  )
);
