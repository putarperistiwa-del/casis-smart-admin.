-- Supabase migration: 20261216051410_move_cat_review_key_access_to_private_schema
-- Keep the privileged answer-key lookup outside the exposed public API schema.
alter function public.get_simulation_attempt_review(uuid) set schema private;
revoke all on function private.get_simulation_attempt_review(uuid) from public, anon;
grant usage on schema private to authenticated;
grant execute on function private.get_simulation_attempt_review(uuid) to authenticated;

create or replace function public.get_simulation_attempt_review(p_attempt_id uuid)
returns jsonb
language sql
security invoker
set search_path = ''
as $$
  select private.get_simulation_attempt_review(p_attempt_id);
$$;
revoke all on function public.get_simulation_attempt_review(uuid) from public, anon;
grant execute on function public.get_simulation_attempt_review(uuid) to authenticated;
