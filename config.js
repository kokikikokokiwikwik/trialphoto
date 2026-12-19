// Fill in the two Supabase values, then commit this file with the rest of the site.
// Both values are safe to publish: the publishable (anon) key only does what the
// database rules in setup.sql allow. Never put the service_role / secret key here.
window.QH_CONFIG = {
  // Supabase dashboard > Project Settings > API > Project URL
  supabaseUrl: 'https://ixltzzyllvcjcvgnvwip.supabase.co',
  // Supabase dashboard > Project Settings > API Keys > Publishable key (or the legacy anon key)
  supabaseKey: 'sb_publishable_zZpDXUGnoX_ROzoFdUwFaw_JBzxqfk3',
  // The shared uploader account you create in Authentication > Users (see README).
  uploaderEmail: 'uploader@example.com',
};
