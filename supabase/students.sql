-- Students who created an account, newest first.
-- Run in Supabase → SQL Editor. Only the project owner can see this; the
-- website itself never reads it. Name and college are what each student typed
-- on the Create account form.
select
  u.raw_user_meta_data->>'full_name'                as name,
  u.raw_user_meta_data->>'college'                  as college,
  u.email,
  u.created_at::date                                as joined,
  (u.email_confirmed_at is not null)                as email_confirmed,
  u.last_sign_in_at                                 as last_sign_in,
  coalesce(jsonb_array_length(p.state->'tests'),0)  as mock_tests_taken,
  p.updated_at                                      as last_progress_saved
from auth.users u
left join public.progress p on p.user_id = u.id
order by u.created_at desc;
