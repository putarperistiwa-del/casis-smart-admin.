-- Supabase migration 20261216051630_add_practice_session_workflow
create table public.practice_sessions (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 track_id text not null default 'BINTARA',
 category_id uuid references public.learning_categories(id) on delete set null,
 subcategory text,
 difficulty text not null default 'all',
 material_key text not null,
 material_title text not null,
 question_ids uuid[] not null,
 session_kind text not null default 'regular' check(session_kind in ('regular','wrong_repeat')),
 source_session_id uuid references public.practice_sessions(id) on delete set null,
 status text not null default 'in_progress' check(status in ('in_progress','completed')),
 score numeric(7,2),
 correct_count integer not null default 0,
 wrong_count integer not null default 0,
 unanswered_count integer not null default 0,
 started_at timestamptz not null default now(),
 completed_at timestamptz,
 last_activity_at timestamptz not null default now(),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(),
 constraint practice_sessions_question_count_check check(cardinality(question_ids) between 1 and 30),
 constraint practice_sessions_completion_check check(
  (status='in_progress' and completed_at is null) or
  (status='completed' and completed_at is not null)
 )
);
create index practice_sessions_user_status_activity_idx on public.practice_sessions(user_id,status,last_activity_at desc);
create index practice_sessions_user_completed_idx on public.practice_sessions(user_id,completed_at desc) where status='completed';
alter table public.practice_sessions enable row level security;
create policy "participants read own practice sessions" on public.practice_sessions
 for select to authenticated using(user_id=(select auth.uid()));
create policy "participants delete own unfinished practice sessions" on public.practice_sessions
 for delete to authenticated using(user_id=(select auth.uid()) and status='in_progress');
grant select,delete on public.practice_sessions to authenticated;

alter table public.user_question_practice add column session_id uuid references public.practice_sessions(id) on delete cascade;
create index user_question_practice_session_idx on public.user_question_practice(session_id,practiced_at);
create unique index user_question_practice_session_question_uidx on public.user_question_practice(session_id,question_id) where session_id is not null;

CREATE OR REPLACE FUNCTION private.create_practice_session(p_question_ids uuid[], p_category_id uuid DEFAULT NULL::uuid, p_subcategory text DEFAULT NULL::text, p_difficulty text DEFAULT 'all'::text, p_session_kind text DEFAULT 'regular'::text, p_source_session_id uuid DEFAULT NULL::uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  v_user_id uuid := auth.uid();
  v_tier text;
  v_active_count integer;
  v_question_count integer;
  v_category_name text;
  v_material_key text;
  v_material_title text;
  v_source public.practice_sessions%rowtype;
  v_session public.practice_sessions%rowtype;
begin
  if v_user_id is null then raise exception 'Autentikasi diperlukan.'; end if;
  if p_question_ids is null or cardinality(p_question_ids) not between 1 and 30 then
    raise exception 'Jumlah soal latihan harus antara 1 dan 30.';
  end if;
  if (select count(distinct qid) from unnest(p_question_ids) qid) <> cardinality(p_question_ids) then
    raise exception 'Daftar soal tidak boleh berisi duplikasi.';
  end if;
  if p_session_kind not in ('regular','wrong_repeat') then
    raise exception 'Jenis latihan tidak valid.';
  end if;
  if p_difficulty not in ('all','easy','medium','hard') then
    raise exception 'Tingkat kesulitan tidak valid.';
  end if;

  select u.subscription_tier into v_tier
  from public.users u where u.id = v_user_id and u.is_active = true;
  if not found then raise exception 'Akun tidak aktif atau tidak ditemukan.'; end if;

  select count(*)::integer into v_active_count
  from public.practice_sessions
  where user_id = v_user_id and status = 'in_progress';
  if v_active_count >= 10 then
    raise exception 'Batas 10 latihan aktif tercapai. Selesaikan atau hapus latihan yang belum selesai.';
  end if;

  select count(*)::integer into v_question_count
  from public.questions q
  where q.id = any(p_question_ids)
    and q.track_id = 'BINTARA'
    and q.is_active = true
    and (p_category_id is null or q.category_id = p_category_id)
    and (nullif(trim(coalesce(p_subcategory,'')),'') is null or q.subcategory = trim(p_subcategory))
    and (p_difficulty = 'all' or q.difficulty = p_difficulty);
  if v_question_count <> cardinality(p_question_ids) then
    raise exception 'Sebagian soal tidak aktif atau tidak sesuai filter materi.';
  end if;

  if p_session_kind = 'wrong_repeat' then
    select * into v_source
    from public.practice_sessions
    where id = p_source_session_id and user_id = v_user_id and status = 'completed'
    for share;
    if not found then raise exception 'Sesi sumber tidak ditemukan.'; end if;
    if exists (
      select 1 from unnest(p_question_ids) qid
      where not (qid = any(v_source.question_ids))
         or exists (
           select 1 from public.user_question_practice a
           where a.session_id = v_source.id and a.question_id = qid
             and a.is_correct = true
         )
    ) then
      raise exception 'Latihan ulang hanya boleh berisi soal salah atau tidak dijawab dari sesi sumber.';
    end if;
    v_material_key := v_source.material_key;
    v_material_title := v_source.material_title;
  else
    select c.name into v_category_name
    from public.learning_categories c where c.id = p_category_id;
    v_material_key := coalesce(p_category_id::text,'all') || '|' ||
      coalesce(nullif(trim(p_subcategory),''),'all');
    v_material_title := coalesce(v_category_name,'Semua Kategori') ||
      case when nullif(trim(p_subcategory),'') is null then '' else ' · ' || trim(p_subcategory) end;
  end if;

  insert into public.practice_sessions(
    user_id, track_id, category_id, subcategory, difficulty,
    material_key, material_title, question_ids, session_kind, source_session_id
  ) values (
    v_user_id, 'BINTARA', p_category_id, nullif(trim(coalesce(p_subcategory,'')),''),
    p_difficulty, v_material_key, v_material_title, p_question_ids,
    p_session_kind, case when p_session_kind='wrong_repeat' then p_source_session_id else null end
  )
  returning * into v_session;

  return jsonb_build_object(
    'session_id', v_session.id,
    'material_key', v_session.material_key,
    'material_title', v_session.material_title,
    'question_count', cardinality(v_session.question_ids),
    'session_kind', v_session.session_kind
  );
end;
$function$


CREATE OR REPLACE FUNCTION private.complete_practice_session(p_session_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  v_user_id uuid := auth.uid();
  v_session public.practice_sessions%rowtype;
  v_total integer;
  v_answered integer;
  v_correct integer;
  v_wrong integer;
  v_unanswered integer;
  v_score numeric(7,2);
begin
  if v_user_id is null then raise exception 'Autentikasi diperlukan.'; end if;
  select * into v_session from public.practice_sessions
  where id=p_session_id and user_id=v_user_id for update;
  if not found then raise exception 'Sesi latihan tidak ditemukan.'; end if;
  if v_session.status='completed' then
    return jsonb_build_object('session_id',v_session.id,'score',v_session.score,
      'correct',v_session.correct_count,'wrong',v_session.wrong_count,
      'unanswered',v_session.unanswered_count,'total',cardinality(v_session.question_ids));
  end if;

  v_total := cardinality(v_session.question_ids);
  select count(*)::integer into v_answered
  from public.user_question_practice a
  where a.session_id=p_session_id and a.selected_answer is not null;
  select count(*)::integer into v_correct
  from public.user_question_practice a
  where a.session_id=p_session_id and a.is_correct=true;
  v_wrong := greatest(v_answered-v_correct,0);
  v_unanswered := greatest(v_total-v_answered,0);
  v_score := round((coalesce(v_correct,0)::numeric/greatest(v_total,1)::numeric)*100,2);

  update public.practice_sessions
  set status='completed',score=v_score,correct_count=coalesce(v_correct,0),
      wrong_count=v_wrong,unanswered_count=v_unanswered,
      completed_at=now(),last_activity_at=now(),updated_at=now()
  where id=p_session_id and user_id=v_user_id;

  return jsonb_build_object('session_id',p_session_id,'score',v_score,
    'correct',coalesce(v_correct,0),'wrong',v_wrong,'unanswered',v_unanswered,'total',v_total);
end;
$function$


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
    'question_id',x.question_id,'prompt',x.prompt,'options',x.options,
    'explanation',x.explanation,'selected_answer',x.selected_answer,
    'correct_answer',x.correct_answer,'is_correct',x.is_correct
  ) order by x.question_order),'[]'::jsonb)
  into v_questions
  from (
    select q.id as question_id,q.prompt,q.options,q.explanation,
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

CREATE OR REPLACE FUNCTION public.create_practice_session(p_question_ids uuid[], p_category_id uuid DEFAULT NULL::uuid, p_subcategory text DEFAULT NULL::text, p_difficulty text DEFAULT 'all'::text, p_session_kind text DEFAULT 'regular'::text, p_source_session_id uuid DEFAULT NULL::uuid)
 RETURNS jsonb
 LANGUAGE sql
 SET search_path TO ''
AS $function$ select private.create_practice_session(p_question_ids,p_category_id,p_subcategory,p_difficulty,p_session_kind,p_source_session_id); $function$


CREATE OR REPLACE FUNCTION public.complete_practice_session(p_session_id uuid)
 RETURNS jsonb
 LANGUAGE sql
 SET search_path TO ''
AS $function$ select private.complete_practice_session(p_session_id); $function$


CREATE OR REPLACE FUNCTION public.get_practice_session_review(p_session_id uuid)
 RETURNS jsonb
 LANGUAGE sql
 SET search_path TO ''
AS $function$ select private.get_practice_session_review(p_session_id); $function$


CREATE OR REPLACE FUNCTION public.submit_practice_session_answer(p_session_id uuid, p_question_id uuid, p_selected_answer text, p_duration_seconds integer DEFAULT NULL::integer)
 RETURNS jsonb
 LANGUAGE sql
 SET search_path TO ''
AS $function$ select private.submit_practice_session_answer(p_session_id,p_question_id,p_selected_answer,p_duration_seconds); $function$


grant usage on schema private to authenticated;
revoke all on function private.create_practice_session(uuid[],uuid,text,text,text,uuid) from public,anon;
revoke all on function private.submit_practice_session_answer(uuid,uuid,text,integer) from public,anon;
revoke all on function private.complete_practice_session(uuid) from public,anon;
revoke all on function private.get_practice_session_review(uuid) from public,anon;
grant execute on function private.create_practice_session(uuid[],uuid,text,text,text,uuid) to authenticated;
grant execute on function private.submit_practice_session_answer(uuid,uuid,text,integer) to authenticated;
grant execute on function private.complete_practice_session(uuid) to authenticated;
grant execute on function private.get_practice_session_review(uuid) to authenticated;
revoke all on function public.create_practice_session(uuid[],uuid,text,text,text,uuid) from public,anon;
revoke all on function public.submit_practice_session_answer(uuid,uuid,text,integer) from public,anon;
revoke all on function public.complete_practice_session(uuid) from public,anon;
revoke all on function public.get_practice_session_review(uuid) from public,anon;
grant execute on function public.create_practice_session(uuid[],uuid,text,text,text,uuid) to authenticated;
grant execute on function public.submit_practice_session_answer(uuid,uuid,text,integer) to authenticated;
grant execute on function public.complete_practice_session(uuid) to authenticated;
grant execute on function public.get_practice_session_review(uuid) to authenticated;
