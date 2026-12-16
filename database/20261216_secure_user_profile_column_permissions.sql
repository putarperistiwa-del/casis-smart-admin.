-- Prevent authenticated participants from inserting or updating privileged account fields.
-- Participant signup continues to insert only id and full_name; database defaults set
-- role='peserta', subscription_tier='GRATIS', is_active=true.
REVOKE INSERT, UPDATE ON TABLE public.users FROM authenticated;
REVOKE INSERT (id, full_name, phone, avatar_url, role, subscription_tier, selected_track_id, is_active, created_at, updated_at)
  ON TABLE public.users FROM authenticated;
REVOKE UPDATE (id, full_name, phone, avatar_url, role, subscription_tier, selected_track_id, is_active, created_at, updated_at)
  ON TABLE public.users FROM authenticated;
GRANT INSERT (id, full_name) ON TABLE public.users TO authenticated;
GRANT UPDATE (full_name, phone, avatar_url, selected_track_id, updated_at)
  ON TABLE public.users TO authenticated;
