-- Supabase migration 20261216052232_include_subcategory_in_practice_review
-- Include subcategory labels so the client can calculate weakness analysis.
CREATE OR REPLACE FUNCTION private.get_practice_session_review(p_session_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  v_user_id uuid := auth.uid();
  v_session public.practice_sessions%rowtype;
  v_questions jsonb;
begin
  if v_user_id is null then raise exception 'Autentikasi diperlukan.'; end if;
  select * into v_session from public.practice_sessions
  where id=p_session_id and user_id=v_user_id for share;
  if not found or v_session.status <> 'completed' then
    raise exception 'Riwayat latihan tidak ditemukan atau belum selesai.';
  end if;

  select coalesce(jsonb_agg(jsonb_build_object(
    'question_id',x.question_id,'prompt',x.prompt,'options',x.options,'subcategory',x.subcategory,
    'explanation',x.explanation,'selected_answer',x.selected_answer,
    'correct_answer',x.correct_answer,'is_correct',x.is_correct
  ) order by x.question_order),'[]'::jsonb)
  into v_questions
  from (
    select q.id as question_id,q.prompt,q.options,q.explanation,q.subcategory,
      a.selected_answer,a.is_correct,k.answer_key #>> '{}' as correct_answer,
      array_position(v_session.question_ids,q.id) as question_order
    from unnest(v_session.question_ids) qid
    join public.questions q on q.id=qid
    left join public.user_question_practice a
      on a.session_id=p_session_id and a.question_id=q.id
    left join private.question_answer_keys k on k.question_id=q.id
  ) x;

  return jsonb_build_object(
    'session_id',v_session.id,'material_title',v_session.material_title,
    'score',v_session.score,'correct',v_session.correct_count,
    'wrong',v_session.wrong_count,'unanswered',v_session.unanswered_count,
    'total',cardinality(v_session.question_ids),'questions',v_questions
  );
end;
$function$

