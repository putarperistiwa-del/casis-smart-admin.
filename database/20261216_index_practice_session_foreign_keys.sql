-- Cover the two foreign keys reported by the database performance advisor.
CREATE INDEX IF NOT EXISTS practice_sessions_category_id_idx
  ON public.practice_sessions (category_id);
CREATE INDEX IF NOT EXISTS practice_sessions_source_session_id_idx
  ON public.practice_sessions (source_session_id);
