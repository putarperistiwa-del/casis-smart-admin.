-- Restore the least-privilege grants required by the participant CAT frontend.
-- RLS policies remain responsible for enforcing ownership and attempt state.
GRANT INSERT (simulation_id, track_id)
  ON TABLE public.simulation_attempts TO authenticated;

GRANT INSERT (attempt_id, question_id, answer_payload, response_time_ms),
      UPDATE (attempt_id, question_id, answer_payload, response_time_ms)
  ON TABLE public.simulation_answers TO authenticated;
