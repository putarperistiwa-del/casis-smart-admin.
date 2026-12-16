-- Supabase migration 20261216053953_revoke_legacy_practice_answer_rpc
-- The legacy RPC returned answer keys without requiring a tracked practice session.
-- New Latihan Mandiri uses session-scoped RPCs with ownership checks.
revoke all on function public.submit_practice_answer(uuid,text,integer) from public,anon,authenticated;
