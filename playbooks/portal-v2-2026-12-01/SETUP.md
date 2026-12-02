# EXO Portal v2 — switching on the real backend (Supabase)

**Time needed: about 10 minutes. Cost: £0.**
Until you do this, portal-v2 runs in DEMO mode with fictional data stored in your
browser. Nothing real is stored anywhere until these steps are done.

## Step 1 — Create the Supabase account and project

1. Go to https://supabase.com and choose **Start your project** / **Sign in**.
2. Sign in with **GitHub** (use the EXOEnablement account — one less password).
3. Click **New project**.
4. Name it `exo-portal`. Set a strong database password and keep it in your password
   manager (you won't need it day-to-day, but don't lose it).
5. **Region: pick `West EU (London)` — `eu-west-2`.** This matters: it's where the
   coaching data physically lives. Don't accept a US default.
6. Plan: **Free**. Create the project and wait ~2 minutes while it provisions.

## Step 2 — Create the database tables and privacy rules

1. In the project, open **SQL Editor** (left sidebar) → **New query**.
2. Paste the *entire* contents of `supabase-schema.sql` (in this same folder in
   exo-assets: `playbooks/portal-v2-2026-12-01/supabase-schema.sql`).
3. Click **Run**. You should get "Success. No rows returned."
   That one file creates all 14 tables and the row-level security policies that
   enforce who can see what. Don't skip it and don't run it twice.

## Step 3 — Create your coach login

1. Open **Authentication → Users → Add user → Create new user**.
   Use your EXO email and a strong password. Tick "Auto Confirm User".
2. Open **SQL Editor** again and run this, with your real login email:

```sql
insert into public.profiles (id, role, display_name)
select id, 'coach', 'Nick (Coach)' from auth.users
where email = 'YOUR-LOGIN-EMAIL';
```

## Step 4 — Paste the two keys into the portal

1. In Supabase: **Project Settings → API**. Copy the **Project URL** and the
   **anon public** key. (The anon key is designed to be public — the security
   comes from the row-level policies, not from hiding this key. Never paste the
   `service_role` key anywhere.)
2. Open `portal-v2.html` and find this block near the top of the script:

```js
const SUPABASE_CONFIG = { url: "", anonKey: "" };
```

3. Fill in the two values, save, and tell Toni — the updated file gets pushed to
   the site and the portal switches from DEMO mode to real logins automatically.

## Step 5 — Add a manager or SDR (when a pilot starts)

1. **Authentication → Users → Add user** for their email, Auto Confirm on.
2. In SQL Editor, create their team/cohort/people records and profile — Toni will
   generate the exact SQL for each pilot; the pattern is:

```sql
-- manager:  insert into profiles (id, role, display_name, team_id) ...
-- sdr:      insert into profiles ... role 'sdr' ..., then set
--           people.user_id to that profile id for their person record.
```

3. Send them the portal link and their login. They will only ever see their own
   space — the database enforces it, not the page.

## Notes

- **Free-tier pause:** if nobody uses the project for about a week, Supabase
  pauses it. Data is safe; wake it from the dashboard (**Project → Resume**).
  An active pilot keeps it awake on its own.
- **Backups:** use the portal's Export JSON (coach view) as a routine backup,
  same discipline as the prototype.
- **Before any real client's data goes in:** the client-pack data terms
  (consent, retention) still need to be settled — that's a paperwork step,
  not a tech step, and it's flagged in the platform verdict.
