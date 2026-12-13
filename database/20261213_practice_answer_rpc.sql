-- BINTARA SMART: secure immediate feedback for standalone practice.
-- Only active BINTARA questions with normalized A-E option values are accepted.
-- Answer keys remain in private.question_answer_keys and are never selected by the browser.

create or replace function public.submit_practice_answer(
  p_question_id uuid,
  p_selected_answer text,
  p_duration_seconds integer default null
)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $function$
declare
  v_user_id uuid := auth.uid();
  v_tier text;
  v_question public.questions%rowtype;
  v_answer_key text;
  v_is_correct boolean;
  v_today_count integer;
  v_daily_limit constant integer := 30;
begin
  if v_user_id is null then
    raise exception 'Autentikasi diperlukan.';
  end if;

  if p_question_id is null or p_selected_answer is null
     or p_selected_answer not in ('A','B','C','D','E') then
    raise exception 'Soal atau pilihan jawaban tidak valid.';
  end if;

  if p_duration_seconds is not null and (p_duration_seconds < 0 or p_duration_seconds > 3600) then
    raise exception 'Durasi jawaban tidak valid.';
  end if;

  -- Serialize this user's submissions so concurrent requests cannot bypass the daily quota.
  select u.subscription_tier into v_tier
  from public.users u
  where u.id = v_user_id and u.is_active = true
  for update;

  if not found then
    raise exception 'Akun tidak aktif atau tidak ditemukan.';
  end if;

  if coalesce(v_tier, 'GRATIS') = 'GRATIS' then
    select count(*)::integer into v_today_count
    from public.user_question_practice p
    where p.user_id = v_user_id
      and (p.practiced_at at time zone 'Asia/Jakarta')::date =
          (now() at time zone 'Asia/Jakarta')::date;

    if v_today_count >= v_daily_limit then
      raise exception 'Kuota latihan Gratis hari ini telah habis.';
    end if;
  else
    v_today_count := 0;
  end if;

  select q.* into v_question
  from public.questions q
  where q.id = p_question_id and q.track_id = 'BINTARA' and q.is_active = true;

  if not found then
    raise exception 'Soal tidak tersedia untuk jalur Bintara.';
  end if;

  if jsonb_typeof(v_question.options) <> 'array'
     or jsonb_array_length(v_question.options) not between 4 and 5
     or (select count(*) from jsonb_array_elements(v_question.options) e
         where e->>'value' in ('A','B','C','D','E')) <> jsonb_array_length(v_question.options)
     or (select count(distinct e->>'value') from jsonb_array_elements(v_question.options) e)
         <> jsonb_array_length(v_question.options) then
    raise exception 'Format pilihan soal belum valid. Soal perlu diperbaiki Admin.';
  end if;

  select k.answer_key #>> '{}' into v_answer_key
  from private.question_answer_keys k
  where k.question_id = p_question_id;

  if v_answer_key is null
     or v_answer_key not in ('A','B','C','D','E')
     or not (v_question.options @> jsonb_build_array(jsonb_build_object('value', v_answer_key))) then
    raise exception 'Kunci jawaban belum valid. Soal perlu diperiksa Admin.';
  end if;

  if not (v_question.options @> jsonb_build_array(jsonb_build_object('value', p_selected_answer))) then
    raise exception 'Pilihan jawaban tidak tersedia untuk soal ini.';
  end if;

  v_is_correct := p_selected_answer = v_answer_key;

  insert into public.user_question_practice
    (user_id, question_id, selected_answer, is_correct, duration_seconds)
  values
    (v_user_id, p_question_id, to_jsonb(p_selected_answer), v_is_correct, p_duration_seconds);

  if coalesce(v_tier, 'GRATIS') = 'GRATIS' then
    v_today_count := v_today_count + 1;
  end if;

  return jsonb_build_object(
    'question_id', p_question_id,
    'is_correct', v_is_correct,
    'correct_answer', v_answer_key,
    'explanation', v_question.explanation,
    'daily_limit', case when coalesce(v_tier, 'GRATIS') = 'GRATIS' then v_daily_limit else null end,
    'daily_used', case when coalesce(v_tier, 'GRATIS') = 'GRATIS' then v_today_count else null end,
    'daily_remaining', case when coalesce(v_tier, 'GRATIS') = 'GRATIS' then greatest(v_daily_limit-v_today_count,0) else null end
  );
end;
$function$;

revoke all on function public.submit_practice_answer(uuid, text, integer) from public;
revoke all on function public.submit_practice_answer(uuid, text, integer) from anon;
grant execute on function public.submit_practice_answer(uuid, text, integer) to authenticated;
