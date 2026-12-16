-- Supabase migration: 20261216051219_add_secure_simulation_attempt_review
create or replace function public.get_simulation_attempt_review(p_attempt_id uuid)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_attempt public.simulation_attempts%rowtype;
  v_questions jsonb;
begin
  if auth.uid() is null then
    raise exception 'Autentikasi diperlukan.';
  end if;
  select * into v_attempt from public.simulation_attempts
  where id = p_attempt_id and user_id = auth.uid() for share;
  if not found then
    raise exception 'Percobaan tidak ditemukan atau bukan milik akun ini.';
  end if;
  if v_attempt.status <> 'graded' then
    raise exception 'Pembahasan hanya tersedia setelah simulasi dinilai.';
  end if;
  select coalesce(jsonb_agg(jsonb_build_object(
    'question_id', x.question_id,
    'prompt', x.prompt,
    'options', x.options,
    'explanation', x.explanation,
    'selected_answer', x.selected_answer,
    'correct_answer', x.correct_answer,
    'is_correct', x.is_correct
  ) order by x.step_order, x.question_order), '[]'::jsonb)
  into v_questions
  from (
    select q.id as question_id, q.prompt, q.options, q.explanation,
      a.answer_payload as selected_answer, k.answer_key #>> '{}' as correct_answer,
      coalesce(a.is_correct, false) as is_correct, st.step_order,
      array_position(st.question_ids, q.id) as question_order
    from public.chained_simulation_steps st
    cross join lateral unnest(st.question_ids) as selected(question_id)
    join public.questions q on q.id = selected.question_id
    left join public.simulation_answers a on a.attempt_id = p_attempt_id and a.question_id = q.id
    left join private.question_answer_keys k on k.question_id = q.id
    where st.simulation_id = v_attempt.simulation_id
      and q.is_active = true
      and (q.track_id is null or q.track_id = v_attempt.track_id)
  ) x;
  return jsonb_build_object('attempt_id', p_attempt_id, 'score', v_attempt.total_score, 'questions', v_questions);
end;
$$;
revoke all on function public.get_simulation_attempt_review(uuid) from public, anon;
grant execute on function public.get_simulation_attempt_review(uuid) to authenticated;
