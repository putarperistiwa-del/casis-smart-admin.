-- Supabase migration: 20261216051316_count_only_nonblank_cat_answers
-- Empty answer rows are retained for safe upsert semantics, but count as unanswered.
create or replace function private.grade_simulation_attempt(p_attempt_id uuid)
returns jsonb
language plpgsql
security definer
set search_path to ''
as $function$
declare
  v_attempt public.simulation_attempts%rowtype;
  v_total integer;
  v_answered integer;
  v_correct integer;
  v_score numeric(7,2);
  v_result jsonb;
begin
  if auth.uid() is null then raise exception 'Autentikasi diperlukan.'; end if;
  select * into v_attempt from public.simulation_attempts
  where id = p_attempt_id and user_id = auth.uid() for update;
  if not found then raise exception 'Percobaan tidak ditemukan atau bukan milik akun ini.'; end if;
  if v_attempt.status <> 'in_progress' then raise exception 'Percobaan sudah dikirim atau tidak lagi aktif.'; end if;
  if not exists (select 1 from public.chained_simulations s where s.id = v_attempt.simulation_id and s.is_published = true) then
    raise exception 'Simulasi tidak tersedia.';
  end if;
  select count(distinct q.id)::integer into v_total
  from public.chained_simulation_steps st
  cross join lateral unnest(st.question_ids) as selected(question_id)
  join public.questions q on q.id = selected.question_id
  where st.simulation_id = v_attempt.simulation_id and q.is_active = true
    and (q.track_id is null or q.track_id = v_attempt.track_id);
  if coalesce(v_total,0) = 0 then raise exception 'Simulasi belum memiliki soal aktif yang sesuai jalur.'; end if;
  with evaluated as (
    select a.id, coalesce(a.answer_payload = k.answer_key, false) as correct
    from public.simulation_answers a
    left join private.question_answer_keys k on k.question_id = a.question_id
    where a.attempt_id = p_attempt_id
  )
  update public.simulation_answers a
  set is_correct = e.correct, points_awarded = case when e.correct then 1 else 0 end
  from evaluated e where a.id = e.id;
  select count(*)::integer into v_answered from public.simulation_answers
  where attempt_id = p_attempt_id and answer_payload is not null;
  select count(*)::integer into v_correct from public.simulation_answers
  where attempt_id = p_attempt_id and answer_payload is not null and is_correct = true;
  v_score := round((coalesce(v_correct,0)::numeric / v_total::numeric) * 100, 2);
  v_result := jsonb_build_object(
    'total_questions', v_total, 'answered', coalesce(v_answered,0),
    'correct', coalesce(v_correct,0),
    'incorrect', greatest(coalesce(v_answered,0)-coalesce(v_correct,0),0),
    'unanswered', greatest(v_total-coalesce(v_answered,0),0), 'score', v_score
  );
  update public.simulation_attempts set status='graded', total_score=v_score,
    score_breakdown=v_result, submitted_at=now(), graded_at=now()
  where id=p_attempt_id and user_id=auth.uid();
  return v_result;
end;
$function$;
