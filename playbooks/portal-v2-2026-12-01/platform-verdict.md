# EXO Portal — Platform Verdict

**Date:** 1 December 2026
**Question:** What should the role-separated EXO coaching portal be built on?
**Decision needed from:** Nick (verdict below is a recommendation; the build in this pass is
platform-agnostic at the front-end, so switching later is a data-layer change, not a rebuild).

---

## The three candidates

### 1. Frappe LMS, self-hosted

A real LMS (AGPL-3.0): courses, chapters, lessons, cohort batches, quizzes, assignments,
certificates. It was the spec v1 base candidate, and Nick already declined a Frappe Cloud
trial in favour of rebuilding.

- **Cost reality:** There is no durable free hosted tier. Self-hosting means a VPS
  (realistically £5–10/month for something reliable) **plus Nick's time**: Docker updates,
  Frappe/ERPNext version upgrades, backups, SSL, security patches, and fixing it when an
  upgrade breaks. For a solo operator, the hosting bill is the small cost; the maintenance
  hours are the real one. That breaks the £0-first rule in spirit even where it survives in cash.
- **Fit to the three-role model:** Weak-to-moderate. Frappe LMS is a *course* platform.
  The EXO layer — one focus skill per person, tiered-privacy session notes, a coachee-only
  journal, stage gates with coached retries, manager aggregate-only views — is not native.
  It would be custom DocTypes and a custom Frappe app: a second build, in Python, inside
  someone else's framework conventions, before the first client logs in.
- **Auth / role separation:** Frappe has users and roles, but row-level privacy of the
  "manager must never see this note" kind has to be hand-built per DocType with permission
  hooks. Privacy ends up enforced by our code's good behaviour — the architecture note
  explicitly says privacy must be enforced *by the system*, not by habit.
- **GDPR / residency:** Fully in Nick's control if the VPS is in the EU/UK — the one axis
  where self-hosting wins outright. But control also means Nick is the one who has to
  implement backups, retention and breach response.
- **Lock-in / exit:** Open source, self-hostable, data exportable. Good exit. AGPL
  obligations need a proper check before the portal is offered to clients as a service
  (flagged in spec v1, still open).
- **Build effort from where we are:** Highest. New stack to learn, theme, customise and
  maintain — and the existing prototype's working patterns would be re-implemented, not reused.

### 2. Supabase (free tier) behind the static front-end on GitHub Pages

Supabase is hosted Postgres + Auth + a REST API, with **row-level security (RLS)**:
access rules are written once, in the database, and every query — from any client, forever —
is filtered by them.

- **Cost reality:** £0 on the free tier: Postgres database, Auth (plenty for EXO's user
  counts), EU region selectable at project creation. No server to patch, back up or upgrade —
  that work is Supabase's. The front-end stays on GitHub Pages, which is already live and £0.
  **Honest caveat:** free-tier projects pause after roughly a week of inactivity (data is
  kept; unpausing is one click in the dashboard, and an active pilot keeps it awake anyway).
  JSON export from the app remains the belt-and-braces backup discipline. If a paying client
  ever makes the pause unacceptable, Pro is ~$25/month — a decision for revenue, not for now.
- **Fit to the three-role model:** Strongest of the three. The portal *is* a set of
  relational tables (people, cohorts, sessions, artefacts, gates) with role-shaped views
  over them. That's exactly what Postgres + RLS does.
- **Auth / role separation:** Auth is built in (email/password, magic links). RLS policies
  encode the EXO rules directly: a manager's queries physically cannot return another
  team's rows, private session notes, journal entries or heatmap scores — not "the UI hides
  them", the database never sends them. That is the architecture note's requirement,
  implemented in the only place it can't be bypassed.
- **GDPR / residency:** Choose an EU region at creation (London `eu-west-2` is available
  and closest). Supabase offers a DPA. Coaching data stays in the EU; RLS + per-user
  accounts give a defensible posture for the pilot, with retention/consent terms still to
  be set in the client pack before real data goes in.
- **Lock-in / exit:** Low. The data is plain Postgres — `pg_dump` walks away with
  everything, schema included. Supabase itself is open source and self-hostable later if
  EXO ever outgrows the hosted free tier. The front-end is one static HTML file we own.
- **Build effort from where we are:** Lowest. Portal v2 (this pass) reuses the prototype's
  proven patterns and site styling; the data layer is a small abstraction with a demo mode
  (localStorage) and a Supabase mode (REST + Auth) behind the same UI. The SQL schema and
  RLS policies ship with this pass — going live is an account + paste-two-keys job
  (see SETUP.md), not another build.

### 3. Cloudflare Access + Cloudflare storage (Workers / D1)

Cloudflare Access is an identity-aware proxy: it can put a login wall in front of a site,
on the free tier, with good identity providers.

- **Cost reality:** £0 is achievable (Access free tier, Workers/D1 free tiers are generous).
  No server maintenance. On cash and upkeep, it ties with Supabase.
- **Fit to the three-role model:** Weak. Access decides *whether you may enter the app*,
  not *which rows you may see inside it*. The three-role model lives or dies on per-row
  rules; those would have to be hand-written in Worker code on every query against D1.
- **Auth / role separation:** Login itself is strong (Access + IdP). Authorisation is the
  problem: every endpoint must remember to filter by role, team and privacy tier. One
  forgotten filter leaks a journal. That is privacy by habit in code — precisely what the
  architecture rules out.
- **GDPR / residency:** D1 data residency options are more limited/less direct than picking
  a Postgres region; coaching notes in a KV/D1 store also make relational reporting
  (buyer aggregates, gate queues) more awkward.
- **Lock-in / exit:** Moderate. Worker code and D1 SQL are portable-ish, but the authz
  logic is bespoke and would be rewritten on any exit.
- **Build effort from where we are:** High. We would be building the backend (API, authz,
  data model) from scratch on Workers, instead of configuring a database that already
  enforces the model.

---

## Verdict

**Build on Supabase, behind the existing static front-end.** One recommendation, three reasons:

1. **It is the only candidate where the privacy model is enforced by the platform.**
   EXO's anti-surveillance promise — managers see aggregates and shared artefacts, never
   journals, private notes or individual heatmap scores — becomes database law via RLS,
   not a UI convention a future bug can break.
2. **It is the only candidate that is genuinely £0 *including Nick's time*.** Frappe's
   bill is maintenance hours; Cloudflare's bill is hand-building a backend. Supabase's
   bill is: create a free project, run one SQL file, paste two keys.
3. **It keeps the exit open.** Plain Postgres + one static HTML file. If EXO outgrows it,
   everything lifts out; nothing about the client relationship is trapped in a vendor's
   LMS or a proprietary coaching platform.

**What would change this verdict:** if a future client contract requires data to sit on
infrastructure Nick personally controls (some enterprise/public-sector terms do), Frappe
self-hosted on an EU VPS becomes the fallback — and because v2's front-end talks to a
data-layer abstraction, that move is a backend swap, not a rebuild. Cloudflare Access
remains useful later as an *additional* login wall in front of the coach area; it is not
the platform.

**Still open regardless of platform** (unchanged from spec v1): GDPR posture for real
coachee data — consent wording, retention, and the client-pack data terms — must be
settled before the first real person's data goes in. The demo data in v2 is fictional
for exactly this reason.
