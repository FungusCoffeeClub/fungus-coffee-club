FUNGUS COFFEE CLUB - V2 (Online-ready)
Slogan: Brewed for Friends.

1. Create a free Supabase project at supabase.com.
2. In Supabase Auth > Providers enable Anonymous sign-ins.
3. In Supabase Auth > Users create an admin email/password user.
4. In supabase-setup.sql replace YOUR_ADMIN_EMAIL with the exact admin email.
5. Run the SQL in Supabase SQL Editor.
6. In online-config.js enter Project URL, publishable/anon key, and the same admin email.
7. Upload ALL files (except SQL and README) to GitHub Pages on an HTTPS site.
8. Open on iPhone with Safari and choose Add to Home Screen.

Online mode: guests get an anonymous Supabase identity; orders and cafe status
are shared through the database. App refreshes every 5 seconds while visible.
Admin login uses email and password; RLS restricts management operations.
No payment features. Free tiers are subject to provider limits.

NOT YET IMPLEMENTED: background push notifications. They need a separate
server-side Web Push sender, VAPID keys, subscriptions, and opt-in permission.
This version is not an instant notification system; it polls while open.

Without config, app remains a local demo; no cross-device sync.

Visual in this file was generated with Microsoft Copilot.
