FUNGUS COFFEE CLUB V3 - MEMBERS ONLY

1. Create Supabase project, enable anonymous auth and create admin user.
2. In supabase-setup.sql replace YOUR_ADMIN_EMAIL and run it once.
3. In club-code-setup.sql replace REPLACE_WITH_LONG_RANDOM_CLUB_CODE with a long random code (12+ characters) and run it AFTER the first SQL.
4. In online-config.js enter Supabase project URL, publishable/anon key and admin email.
5. Upload ONLY these files to GitHub Pages:
   index.html, icon.png, manifest.webmanifest, sw.js, online.js, online-config.js
6. Never upload SQL files with your secret club code to public GitHub.
7. Friends enter their code once per anonymous Supabase account/device.
8. Barista uses email/password. Club members can only see their own orders.

Note: a shared club code can be passed to others and the verification RPC has
no built-in rate limit. Use a long unpredictable code and Supabase API rate
limits/abuse monitoring if public traffic is a concern. No push notifications yet.
Supabase free tier usage limits apply.

Visual in this file was generated with Microsoft Copilot.
