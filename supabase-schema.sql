-- =====================================================================
-- EXO Portal v2 — Supabase schema + row-level security
-- Run this whole file once, in the Supabase SQL Editor, on a fresh
-- project created in an EU region (eu-west-2 / London recommended).
--
-- The RLS policies below ARE the EXO privacy model:
--   coach   — sees everything (Nick only).
--   manager — own team only: people, stage progress, gate outcomes,
--             artefacts the coach has marked shared, own reinforcement
--             actions and team reflections. NO sessions, NO tasks,
--             NO journals, NO private notes, NO heatmap rows, NO
--             individual assessment rows. Focus-skill ratings reach
--             the manager only as team aggregates (view at the bottom).
--   sdr     — only rows belonging to their own person record.
--   journal session entries are coachee-only: not even the coach can
--             read them (spec privacy tier b). Coach sees shared +
--             private tiers.
-- =====================================================================

-- Order note: tables are created first, then the helper functions
-- (SQL function bodies are validated when created), then RLS + policies.

-- ---------- tables --------------------------------------------------
create table public.teams (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  created_at timestamptz not null default now()
);

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  role text not null check (role in ('coach','manager','sdr')),
  display_name text not null,
  team_id uuid references public.teams(id),
  created_at timestamptz not null default now()
);

create table public.cohorts (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  track text not null check (track in ('A','B','C')),
  team_id uuid references public.teams(id),
  starts_on date,
  created_at timestamptz not null default now()
);

create table public.people (
  id uuid primary key default gen_random_uuid(),
  cohort_id uuid not null references public.cohorts(id) on delete cascade,
  user_id uuid references public.profiles(id),       -- the SDR's login, when they have one
  name text not null,
  role_label text,
  stage_index int not null default 0,                -- index into the track's stage list
  focus_skill text,
  focus_target date,
  prompt text,                                       -- current between-session prompt
  cert_status text,                                  -- Track C: in_progress / certified / retry
  cert_ref text,
  created_at timestamptz not null default now()
);

-- Ratings live in their own table (not on people) so that managers,
-- who may read people rows for stage progress, can never reach
-- individual ratings — they only get aggregates via the view below.
create table public.focus_ratings (
  id uuid primary key default gen_random_uuid(),
  person_id uuid not null unique references public.people(id) on delete cascade,
  self_rating int check (self_rating between 1 and 5),
  coach_rating int check (coach_rating between 1 and 5),
  updated_at timestamptz not null default now()
);

create table public.checks (
  id uuid primary key default gen_random_uuid(),
  person_id uuid not null references public.people(id) on delete cascade,
  stage_key text not null,
  item_key text not null,
  done boolean not null default false,
  updated_at timestamptz not null default now(),
  unique (person_id, stage_key, item_key)
);

create table public.sessions (
  id uuid primary key default gen_random_uuid(),
  person_id uuid not null references public.people(id) on delete cascade,
  session_date date not null default current_date,
  focus_skill text,
  tier text not null check (tier in ('shared','private','journal')),
  notes text not null default '',
  created_at timestamptz not null default now()
);

create table public.tasks (
  id uuid primary key default gen_random_uuid(),
  person_id uuid not null references public.people(id) on delete cascade,
  session_id uuid references public.sessions(id) on delete set null,
  text text not null,
  due_on date,
  done boolean not null default false,
  created_at timestamptz not null default now()
);

create table public.artefacts (
  id uuid primary key default gen_random_uuid(),
  person_id uuid not null references public.people(id) on delete cascade,
  stage_key text not null,
  name text not null,
  status text not null default 'not_started'
    check (status in ('not_started','submitted','reviewed','retry')),
  link text,
  feedback text,                                     -- coach feedback, visible to the SDR
  shared boolean not null default false,             -- coach sets true => manager may see it
  updated_at timestamptz not null default now()
);

create table public.gates (
  id uuid primary key default gen_random_uuid(),
  person_id uuid not null references public.people(id) on delete cascade,
  stage_key text not null,
  criteria text not null default '',
  status text not null default 'pending'
    check (status in ('pending','awaiting','passed','retry')),
  decided_at timestamptz,
  unique (person_id, stage_key)
);

create table public.assessments (
  id uuid primary key default gen_random_uuid(),
  person_id uuid not null references public.people(id) on delete cascade,
  taken_on date not null default current_date,
  scores jsonb not null default '{}'::jsonb          -- {area: 1..5}
);

create table public.resources (
  id uuid primary key default gen_random_uuid(),
  person_id uuid not null references public.people(id) on delete cascade,
  title text not null,
  link text,
  why text
);

create table public.heatmaps (
  id uuid primary key default gen_random_uuid(),
  person_id uuid not null references public.people(id) on delete cascade,
  call_date date not null default current_date,
  rep_score int check (rep_score between 0 and 100),
  prospect_score int check (prospect_score between 0 and 100),
  band text,                                         -- Red <55 / Yellow 56-75 / Green >75 (avg)
  evidence text,                                     -- coach's evidence notes
  reflection text                                    -- the SDR's own reflection
);

create table public.reinforcement_actions (
  id uuid primary key default gen_random_uuid(),
  team_id uuid not null references public.teams(id) on delete cascade,
  text text not null,
  cadence text,
  last_done_on date
);

create table public.manager_reflections (
  id uuid primary key default gen_random_uuid(),
  team_id uuid not null references public.teams(id) on delete cascade,
  prompt text not null,
  response text not null default '',
  created_at timestamptz not null default now()
);

-- Terms-gate confirmations: the audit trail for the "I have read and
-- agree" tick (added 2026-12-02, when the live backend switched on).
-- One row per user + gate + terms version; a material terms change
-- bumps the version and re-asks.
create table public.terms_confirmations (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  gate_key text not null,
  terms_version text not null,
  confirmed_at timestamptz not null default now(),
  unique (user_id, gate_key, terms_version)
);

-- ---------- helpers -------------------------------------------------
create or replace function public.my_role() returns text
language sql stable security definer set search_path = public as $$
  select role from public.profiles where id = auth.uid()
$$;

create or replace function public.my_team() returns uuid
language sql stable security definer set search_path = public as $$
  select team_id from public.profiles where id = auth.uid()
$$;

create or replace function public.my_person() returns uuid
language sql stable security definer set search_path = public as $$
  select id from public.people where user_id = auth.uid() limit 1
$$;

-- Is this person in the caller's team? (via their cohort)
create or replace function public.person_in_my_team(pid uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.people p
    join public.cohorts c on c.id = p.cohort_id
    where p.id = pid and c.team_id = public.my_team()
  )
$$;

create or replace function public.is_coach() returns boolean
language sql stable as $$ select public.my_role() = 'coach' $$;

-- The caller's own cohort (via their person row). Security definer so
-- policies can use it without re-entering RLS on people/cohorts — a
-- direct cross-table subquery between those two policies recurses
-- (Postgres 42P17, found in the first live test, 2026-12-02).
create or replace function public.my_cohort() returns uuid
language sql stable security definer set search_path = public as $$
  select cohort_id from public.people where user_id = auth.uid() limit 1
$$;

-- Is this cohort in the caller's team? Definer for the same reason.
create or replace function public.cohort_in_my_team(cid uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.cohorts where id = cid and team_id = public.my_team()
  )
$$;

-- ---------- enable RLS everywhere -----------------------------------
alter table public.teams                 enable row level security;
alter table public.profiles              enable row level security;
alter table public.cohorts               enable row level security;
alter table public.people                enable row level security;
alter table public.focus_ratings         enable row level security;
alter table public.checks                enable row level security;
alter table public.sessions              enable row level security;
alter table public.tasks                 enable row level security;
alter table public.artefacts             enable row level security;
alter table public.gates                 enable row level security;
alter table public.assessments           enable row level security;
alter table public.resources             enable row level security;
alter table public.heatmaps              enable row level security;
alter table public.reinforcement_actions enable row level security;
alter table public.manager_reflections   enable row level security;
alter table public.terms_confirmations   enable row level security;

-- ---------- profiles -------------------------------------------------
create policy "read own profile; coach reads all" on public.profiles
  for select using (id = auth.uid() or public.is_coach());
create policy "coach manages profiles" on public.profiles
  for all using (public.is_coach()) with check (public.is_coach());

-- ---------- teams ----------------------------------------------------
create policy "coach all teams" on public.teams
  for all using (public.is_coach()) with check (public.is_coach());
create policy "manager reads own team" on public.teams
  for select using (id = public.my_team());

-- ---------- cohorts --------------------------------------------------
create policy "coach all cohorts" on public.cohorts
  for all using (public.is_coach()) with check (public.is_coach());
create policy "manager reads own team cohorts" on public.cohorts
  for select using (team_id = public.my_team());
create policy "sdr reads own cohort" on public.cohorts
  for select using (id = public.my_cohort());

-- ---------- people ---------------------------------------------------
create policy "coach all people" on public.people
  for all using (public.is_coach()) with check (public.is_coach());
create policy "manager reads own team people" on public.people
  for select using (public.cohort_in_my_team(cohort_id));
create policy "sdr reads own person" on public.people
  for select using (user_id = auth.uid());
create policy "sdr updates own focus fields" on public.people
  for update using (user_id = auth.uid()) with check (user_id = auth.uid());

-- ---------- focus ratings ---------------------------------------------
create policy "coach all focus ratings" on public.focus_ratings
  for all using (public.is_coach()) with check (public.is_coach());
create policy "sdr reads own focus rating" on public.focus_ratings
  for select using (person_id = public.my_person());
create policy "sdr creates own focus rating" on public.focus_ratings
  for insert with check (person_id = public.my_person());
create policy "sdr updates own focus rating" on public.focus_ratings
  for update using (person_id = public.my_person()) with check (person_id = public.my_person());
-- managers: no policy => no row access. Aggregates only, via the view.
-- Guard: a non-coach can never change the coach_rating value.
create or replace function public.guard_coach_rating() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if public.my_role() is distinct from 'coach' then
    new.coach_rating := old.coach_rating;
  end if;
  return new;
end $$;
create trigger trg_guard_coach_rating before update on public.focus_ratings
  for each row execute function public.guard_coach_rating();

-- ---------- checks ---------------------------------------------------
create policy "coach all checks" on public.checks
  for all using (public.is_coach()) with check (public.is_coach());
create policy "sdr own checks" on public.checks
  for all using (person_id = public.my_person()) with check (person_id = public.my_person());
-- managers: no policy => no access. Stage progress reaches them via
-- people.stage_index and gate outcomes, not raw checklist detail.

-- ---------- sessions (privacy tiers enforced here) -------------------
create policy "coach reads shared and private tiers" on public.sessions
  for select using (public.is_coach() and tier in ('shared','private'));
create policy "coach writes shared and private tiers" on public.sessions
  for insert with check (public.is_coach() and tier in ('shared','private'));
create policy "coach updates shared and private tiers" on public.sessions
  for update using (public.is_coach() and tier in ('shared','private'))
  with check (public.is_coach() and tier in ('shared','private'));
create policy "coach deletes shared and private tiers" on public.sessions
  for delete using (public.is_coach() and tier in ('shared','private'));
create policy "sdr reads own shared notes and own journal" on public.sessions
  for select using (person_id = public.my_person() and tier in ('shared','journal'));
create policy "sdr writes own journal" on public.sessions
  for insert with check (person_id = public.my_person() and tier = 'journal');
create policy "sdr updates own journal" on public.sessions
  for update using (person_id = public.my_person() and tier = 'journal')
  with check (person_id = public.my_person() and tier = 'journal');
-- managers: no policy => sessions are never returned to a manager. Ever.

-- ---------- tasks ------------------------------------------------------
create policy "coach all tasks" on public.tasks
  for all using (public.is_coach()) with check (public.is_coach());
create policy "sdr reads own tasks" on public.tasks
  for select using (person_id = public.my_person());
create policy "sdr marks own tasks done" on public.tasks
  for update using (person_id = public.my_person()) with check (person_id = public.my_person());
-- managers: no access.

-- ---------- artefacts --------------------------------------------------
create policy "coach all artefacts" on public.artefacts
  for all using (public.is_coach()) with check (public.is_coach());
create policy "sdr own artefacts" on public.artefacts
  for select using (person_id = public.my_person());
create policy "sdr submits own artefacts" on public.artefacts
  for update using (person_id = public.my_person()) with check (person_id = public.my_person());
create policy "manager reads shared artefacts of own team" on public.artefacts
  for select using (shared = true and public.person_in_my_team(person_id));

-- ---------- gates ------------------------------------------------------
create policy "coach all gates" on public.gates
  for all using (public.is_coach()) with check (public.is_coach());
create policy "sdr reads own gates" on public.gates
  for select using (person_id = public.my_person());
create policy "manager reads gate outcomes of own team" on public.gates
  for select using (public.person_in_my_team(person_id));

-- ---------- assessments --------------------------------------------------
create policy "coach all assessments" on public.assessments
  for all using (public.is_coach()) with check (public.is_coach());
create policy "sdr own assessments" on public.assessments
  for all using (person_id = public.my_person()) with check (person_id = public.my_person());
-- managers: no row access. Aggregates only, via the view below.

-- ---------- resources ----------------------------------------------------
create policy "coach all resources" on public.resources
  for all using (public.is_coach()) with check (public.is_coach());
create policy "sdr reads own resources" on public.resources
  for select using (person_id = public.my_person());
-- managers: no access (resources are curated per person).

-- ---------- heatmaps (coach + the SDR themselves; nobody else) -----------
create policy "coach all heatmaps" on public.heatmaps
  for all using (public.is_coach()) with check (public.is_coach());
create policy "sdr reads own heatmaps" on public.heatmaps
  for select using (person_id = public.my_person());
create policy "sdr writes own reflection" on public.heatmaps
  for update using (person_id = public.my_person()) with check (person_id = public.my_person());
-- managers: no policy => individual heatmap scores are never returned.

-- ---------- reinforcement actions ----------------------------------------
create policy "coach all reinforcement" on public.reinforcement_actions
  for all using (public.is_coach()) with check (public.is_coach());
create policy "manager reads own team reinforcement" on public.reinforcement_actions
  for select using (team_id = public.my_team());
create policy "manager logs own team reinforcement" on public.reinforcement_actions
  for update using (team_id = public.my_team()) with check (team_id = public.my_team());

-- ---------- manager reflections -------------------------------------------
create policy "coach reads reflections" on public.manager_reflections
  for select using (public.is_coach());
create policy "manager own team reflections" on public.manager_reflections
  for all using (team_id = public.my_team()) with check (team_id = public.my_team());

-- ---------- terms confirmations -------------------------------------------
-- Users record and read only their own confirmations; the coach can read
-- all (it is his audit trail). Nobody updates or deletes: a confirmation
-- is a fact, not a setting.
create policy "user records own terms confirmation" on public.terms_confirmations
  for insert with check (user_id = auth.uid());
create policy "user reads own terms confirmations" on public.terms_confirmations
  for select using (user_id = auth.uid());
create policy "coach reads all terms confirmations" on public.terms_confirmations
  for select using (public.is_coach());

-- ---------- manager aggregate view -----------------------------------------
-- The ONLY route by which focus-skill ratings reach a manager: aggregated
-- per team and skill. No names, no individual rows. (A view runs with its
-- owner's rights, so it can summarise tables the manager cannot read
-- directly — that is deliberate, and why this view exposes aggregates only.)
create or replace view public.team_focus_summary as
select c.team_id,
       p.focus_skill,
       count(*)                                   as people_count,
       round(avg(fr.self_rating)::numeric, 2)     as avg_self_rating,
       round(avg(fr.coach_rating)::numeric, 2)    as avg_coach_rating
from public.people p
join public.cohorts c on c.id = p.cohort_id
left join public.focus_ratings fr on fr.person_id = p.id
where p.focus_skill is not null
group by c.team_id, p.focus_skill
-- Small-team suppression (Nick's decision, 2026-12-02): an average over
-- one or two people effectively names an individual's rating, so groups
-- below three people are never returned.
having count(*) >= 3;

grant select on public.team_focus_summary to authenticated;

-- =====================================================================
-- After running this schema:
-- 1. Authentication > Users: create a login for yourself, then insert
--    your coach profile (replace the email lookup with your user id):
--      insert into public.profiles (id, role, display_name)
--      select id, 'coach', 'Nick (Coach)' from auth.users
--      where email = 'YOUR-LOGIN-EMAIL';
-- 2. Create manager/SDR logins the same way, insert their profiles with
--    role + team_id, and set people.user_id for each SDR you enrol.
-- 3. Paste the project URL + anon key into portal-v2.html (SUPABASE_CONFIG).
-- Full walkthrough: SETUP.md in playbooks/portal-v2-2026-12-01/.
-- =====================================================================
