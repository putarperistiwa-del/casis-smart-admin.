-- Supabase migration 20261216051813_allow_practice_answer_updates_and_resume_feedback
CREATE OR REPLACE FUNCTION private.submit_practice_session_answer(p_session_id uuid, p_question_id uuid, p_selected_answer text, p_duration_seconds integer DEFAULT NULL::integer)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  v_user_id uuid := auth.uid();
  v_session public.practice_sessions%rowtype;
  v_tier text;
  v_question public.questions%rowtype;
  v_answer_key text;
  v_today_count integer;
  v_daily_limit constant integer := 30;
  v_is_correct boolean;
  v_existing boolean;
begin
  if v_user_id is null then raise exception 'Autentikasi diperlukan.'; end if;
  if p_selected_answer is null or p_selected_answer not in ('A','B','C','D','E') then
    raise exception 'Pilihan jawaban tidak valid.';
  end if;
  if p_duration_seconds is not null and (p_duration_seconds < 0 or p_duration_seconds > 3600) then
    raise exception 'Durasi jawaban tidak valid.';
  end if;

  select * into v_session
  from public.practice_sessions
  where id=p_session_id and user_id=v_user_id
  for update;
  if not found or v_session.status <> 'in_progress' then
    raise exception 'Sesi latihan tidak ditemukan atau sudah selesai.';
  end if;
  if not (p_question_id = any(v_session.question_ids)) then
    raise exception 'Soal tidak termasuk dalam sesi latihan ini.';
  end if;

  select exists(
    select 1 from public.user_question_practice a
    where a.session_id=p_session_id and a.question_id=p_question_id
  ) into v_existing;

  select u.subscription_tier into v_tier
  from public.users u where u.id=v_user_id and u.is_active=true;
  if not found then raise exception 'Akun tidak aktif atau tidak ditemukan.'; end if;

  if coalesce(v_tier,'GRATIS')='GRATIS' then
    select count(*)::integer into v_today_count
    from public.user_question_practice a
    where a.user_id=v_user_id
      and (a.practiced_at at time zone 'Asia/Jakarta')::date =
          (now() at time zone 'Asia/Jakarta')::date;
    if not v_existing and v_today_count>=v_daily_limit then
      raise exception 'Kuota latihan Gratis hari ini telah habis.';
    end if;
  else
    v_today_count:=0;
  end if;

  select q.* into v_question from public.questions q
  where q.id=p_question_id and q.track_id='BINTARA' and q.is_active=true;
  if not found then raise exception 'Soal tidak tersedia.'; end if;

  if jsonb_typeof(v_question.options)<>'array'
     or jsonb_array_length(v_question.options) not between 4 and 5
     or (select count(*) from jsonb_array_elements(v_question.options) e where e->>'value' in ('A','B','C','D','E'))<>jsonb_array_length(v_question.options)
     or (select count(distinct e->>'value') from jsonb_array_elements(v_question.options) e)<>jsonb_array_length(v_question.options) then
    raise exception 'Format pilihan soal belum valid. Soal perlu diperbaiki Admin.';
  end if;

  select k.answer_key #>> '{}' into v_answer_key
  from private.question_answer_keys k where k.question_id=p_question_id;
  if v_answer_key is null or v_answer_key not in ('A','B','C','D','E')
     or not (v_question.options @> jsonb_build_array(jsonb_build_object('value',v_answer_key))) then
    raise exception 'Kunci jawaban belum valid. Soal perlu diperiksa Admin.';
  end if;
  if not (v_question.options @> jsonb_build_array(jsonb_build_object('value',p_selected_answer))) then
    raise exception 'Pilihan jawaban tidak tersedia untuk soal ini.';
  end if;

  v_is_correct:=p_selected_answer=v_answer_key;
  insert into public.user_question_practice(
    user_id,question_id,selected_answer,is_correct,duration_seconds,session_id
  ) values (
    v_user_id,p_question_id,to_jsonb(p_selected_answer),v_is_correct,p_duration_seconds,p_session_id
  )
  on conflict (session_id,question_id) where session_id is not null
  do update set selected_answer=excluded.selected_answer,
    is_correct=excluded.is_correct,
    duration_seconds=excluded.duration_seconds,
    practiced_at=now();

  update public.practice_sessions
  set last_activity_at=now(),updated_at=now()
  where id=p_session_id and user_id=v_user_id;

  if coalesce(v_tier,'GRATIS')='GRATIS' then
    v_today_count:=v_today_count+case when v_existing then 0 else 1 end;
  end if;

  return jsonb_build_object(
    'question_id',p_question_id,'selected_answer',p_selected_answer,
    'is_correct',v_is_correct,'correct_answer',v_answer_key,
    'explanation',v_question.explanation,
    'daily_limit',case when coalesce(v_tier,'GRATIS')='GRATIS' then v_daily_limit else null end,
    'daily_used',case when coalesce(v_tier,'GRATIS')='GRATIS' then v_today_count else null end,
    'daily_remaining',case when coalesce(v_tier,'GRATIS')='GRATIS' then greatest(v_daily_limit-v_today_count,0) else null end
  );
end;
$function$

CREATE OR REPLACE FUNCTION private.get_practice_session_progress(p_session_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  v_user_id uuid := auth.uid();
  v_session public.practice_sessions%rowtype;
  v_answers jsonb;
begin
  if v_user_id is null then raise exception 'Autentikasi diperlukan.'; end if;
  select * into v_session from public.practice_sessions
  where id=p_session_id and user_id=v_user_id for share;
  if not found or v_session.status <> 'in_progress' then
    raise exception 'Sesi latihan aktif tidak ditemukan.';
  end if;

  select coalesce(jsonb_agg(jsonb_build_object(
    'question_id',a.question_id,
    'selected_answer',a.selected_answer,
    'is_correct',a.is_correct,
    'correct_answer',k.answer_key #>> '{}',
    'explanation',q.explanation
  ) order by array_position(v_session.question_ids,a.question_id)),'[]'::jsonb)
  into v_answers
  from public.user_question_practice a
  join public.questions q on q.id=a.question_id
  left join private.question_answer_keys k on k.question_id=a.question_id
  where a.session_id=p_session_id and a.user_id=v_user_id;

  return jsonb_build_object('session_id',p_session_id,'answers',v_answers);
end;
$function$

CREATE OR REPLACE FUNCTION public.get_practice_session_progress(p_session_id uuid)
 RETURNS jsonb
 LANGUAGE sql
 SET search_path TO ''
AS $function$ select private.get_practice_session_progress(p_session_id); $function$

revoke all on function private.get_practice_session_progress(uuid) from public,anon;
grant execute on function private.get_practice_session_progress(uuid) to authenticated;
revoke all on function public.get_practice_session_progress(uuid) from public,anon;
grant execute on function public.get_practice_session_progress(uuid) to authenticated;
