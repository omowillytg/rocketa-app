# Rocketa backend setup (owner steps)

You need one free Supabase project. It gives Rocketa a shared online database so
installs/accounts/activity from every phone reach you, and later user-to-user
sending syncs the ₦50,000 bonus balances between phones.

## 1. Create the project (5 minutes, free)
1. Go to supabase.com → Start your project → sign up (use your own email).
2. New project → name it `rocketa` → choose a strong database password and save it somewhere safe → region: closest to Nigeria (e.g. EU West) → Create.
3. Wait for it to finish setting up.

## 2. Create the tables
1. In the project, open **SQL Editor** → New query.
2. Open `supabase-schema.sql` (same folder as this guide), copy everything, paste, press **Run**.
3. Before running, replace `REPLACE_WITH_OWNER_EMAIL` in the file with your own email — that email becomes admin.
4. You should see "Success. No rows returned".

## 3. Copy your keys
Project Settings → API. You need:
- **Project URL** — `https://xxxx.supabase.co`
- **anon public key** — safe to put in the app (row security protects data)
- **service_role key** — SECRET. Owner only. Never put it in the app or share it. Only paste it into your admin dashboard on your own device.

## 4. Connect the app
In `~/workspace/rocketa/prototype/Rocketa-V2-Prototype.html` find:
```js
window.ROCKETA_SUPABASE_URL='';
window.ROCKETA_SUPABASE_ANON_KEY='';
```
Paste the Project URL and anon key between the quotes. Then ask Muse to rebuild the APK (or say "rebuild Rocketa APK") and share the new APK with testers.
Until then the app queues activity offline on each phone and sends it once connected.

## 5. Open your dashboard
Open `Rocketa-Admin-Dashboard.html` in your browser → paste Project URL + service_role key at the bottom → Save.
You will see installs, opens, accounts, new users today, active users, total sent, live activity feed and users table. It refreshes every 30 seconds.
Without keys it shows demo sample data so you can preview the layout.

## Privacy rules (already built in)
- Passwords, PINs, BVN and NIN are NEVER tracked or stored in activity.
- Activity records only: event name, email (after signup), amount, theme, device id, time.
- Users can only read their own profile/wallet/transactions (row level security).
- Only admin (your email / service key) can read all activity.

## Next stage after this
Switch signup/sign-in to Supabase Auth (real email codes), then sends use the
`transfer` function in the schema so ₦50,000 balances truly move between phones.
Ask Muse: "connect Rocketa auth and transfers to Supabase" once your project exists.

## Live project (created 2026-12-22)
- Organization: Omowilly · Project: rocketa · Region: eu-west-1
- Project URL: https://YOUR_PROJECT.supabase.co
- App connected with publishable key in APK v1.7; activity_events insert verified (201).
- Admin dashboard: owner pastes service_role/secret key himself on his own device only. Never share it or put it in the app/chat.

## Update 2026-12-22 (real auth + transfers, APK v1.8)
1. Run `supabase-update-auth.sql` once in SQL Editor (account_number column, directory lookup policy, transfer_by_account).
2. IMPORTANT email codes: Supabase Authentication → Email Templates → Confirm signup must include the 6-digit token `{{ .Token }}` in the body, otherwise users get only a link and no code to type. Suggested line: "Your Rocketa code is {{ .Token }}".
3. Admin dashboard: Project URL is prefilled. Paste the secret/service_role key once on your own device, tap Test connection. It is stored only in that browser; it is never embedded in the app or dashboard file.
4. Free Supabase email has low rate limits (few emails/hour) and may land in spam; add custom SMTP before public launch.

## Update 2026-12-22 (confirmation LINK flow, APK v1.9)
Owner chose email confirmation link for now (no Brevo/SMTP yet). Signup sends Supabase confirmation link; user taps link in inbox, returns to app, taps "I have confirmed my email" (app signs in; unconfirmed shows retry message), then creates account number. Optional 6-digit code entry remains secondary for later SMTP codes.
WARNING free email limit: Supabase built-in email allows about 2 emails/hour on free plan without custom SMTP. Testing signups must be spaced; resend may hit limit. Connect Brevo/custom SMTP before inviting many testers/public launch, then templates can show 6-digit codes.
