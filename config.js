// Gate Metallurgy Hub site settings. Fill in the two values from your Supabase project
// (Project Settings > API Keys). Both are meant to be public; your data is
// protected by the row-level security rules in supabase/schema.sql.
// NEVER put the secret key or the service_role key here.
window.GMH_CONFIG = {
  supabaseUrl: 'https://edjhorbtckrniayqvxlc.supabase.co',
  supabaseAnonKey: 'sb_publishable_c3Lir4pgS9K-TXzz08F7wQ_i_EuN3ft',
  // true: visitors sign in before any test or Check answer, and for results, progress and revision.
  // false: everything is open and sign-in is optional.
  requireLogin: true
};
