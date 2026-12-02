# EXO Portal v2 — Build Notes

**Pass date:** 1 December 2026
**Update 2 December 2026:** Nick reversed the no-league-table position. Portal data
will be used for benchmarking, reporting and processing, and a gamification league
table is a designed future feature (Remaining build list, item 7). The GDPR pack
(privacy notice + first-login wording) was revised the same day to disclose this
honestly; journal privacy, manager visibility rules and heatmap visibility are
unchanged.
**Target URL (unlisted):** https://exoenablement.github.io/portal-v2.html — no nav links
from any other page; portal.html (v1 prototype) untouched and still live.
**Push status:** the GitHub push of portal-v2.html was attempted on 1 Dec and the
connector approval timed out unanswered, so the file is NOT live yet. It is built,
tested and ready at `~/workspace/exo-site-current/portal-v2.html`; one approved push
puts it live. The docs push to exo-assets is likewise pending the same approval.
**Files:** `portal-v2.html` (site repo + `~/workspace/exo-site-current/`),
`platform-verdict.md`, `supabase-schema.sql`, `SETUP.md` (this folder, mirrored in
exo-assets `playbooks/portal-v2-2026-12-01/`).

## What was built

**Platform verdict** (platform-verdict.md): Supabase free tier (Postgres + Auth + RLS,
EU region) behind the static GitHub Pages front-end. Frappe LMS rejected on maintenance
burden + weak fit for the coaching layer; Cloudflare Access rejected because it gates
entry but cannot enforce per-row privacy — the authorisation would be hand-written code,
i.e. privacy by habit. Exit stays open: plain Postgres + one static file.

**Portal v2 front-end** — single file, site styling (dark burgundy/black/gold, logo
lockup header, no text wordmark, mobile pass), three role-separated spaces:

- **Coach** — dashboard (cohorts, stats, queue preview), Gates Queue (pass / coached
  retry), People & Cohorts (add cohorts/people across Tracks A/B/C; per-person detail:
  stage control, focus skill + ratings + between-session prompt, per-stage checklists,
  artefact review with feedback + shared-with-manager flag, gate decisions, session log
  shared/private, tasks, self-assessment history + entry, Trust Heatmap worksheet,
  curated resources), Sessions & Tasks (global log + open tasks), Buyer Report
  (aggregate-only, copyable), Data (JSON export/import, demo reset).
- **Manager** — own team only: per-person stage progress + gate outcomes, shared
  artefacts list, aggregate team focus view, reinforcement rhythm with log-done,
  1:1 prompts, manager reflection (visible to manager + coach). No sessions, no
  journals, no private notes, no individual heatmap scores, no individual ratings —
  enforced in the UI now and in the database (RLS) once Supabase is on.
- **SDR** — own journey only: stage checklists, artefact submission per stage, gate
  status + coach feedback, focus skill with self-rating and level progress
  (levels/attributes from gates passed and artefacts reviewed; gold only for earned
  levels, everything else white; personal levels only in this pass — a league table
  is a designed future feature, see Remaining build list item 7), portfolio page (reviewed
  artefacts + feedback — their proof of craft), shared session notes, own tasks,
  between-session prompt, private journal (theirs alone — the coach sees only that
  entries exist), repeat self-assessment with movement vs first, own heatmap scores
  with reflection, curated resources. Track C certification state shown; passing the
  final gate issues a certificate reference.

**Cohort loop** (from the cohort map): Learn → Build → Submit artefact → Gate
(pass / coached retry) → next stage, for Tracks A (Day One → Promotion), B (Team
Sprint weeks 1–4) and C (Foundations weeks 1–4, simulated pack, certification).

**Data layer** — one store abstraction, two modes:
- DEMO (default): localStorage, seeded fictional data (8 fictional people, 3 cohorts,
  one fictional manager — every record labelled fictional; banner on the page).
- SUPABASE: fill `SUPABASE_CONFIG` at the top of portal-v2.html and the same UI signs
  in via Supabase Auth and reads/writes via REST. Ratings live in a separate
  `focus_ratings` table so managers cannot reach individual ratings at all; their
  aggregate comes from the `team_focus_summary` view.

**Supabase schema** (supabase-schema.sql): 14 tables + RLS policies implementing the
role rules exactly, including: journal rows readable by nobody but the SDR (not even
the coach); sessions invisible to managers (no policy = no rows); heatmaps coach + the
SDR only; manager artefact reads restricted to `shared = true` on their own team; a
trigger stopping non-coaches from ever altering a coach rating.

## Verified this pass

- JS parses clean; headless smoke test exercised: entry doors, coach dashboard, gates
  queue, gate pass advancing a stage and level, person detail, buyer report text,
  manager view (asserted free of private notes, journal content and individual
  heatmap scores), manager reinforcement, SDR journey/journal/heatmap, SDR artefact
  submission moving a gate to awaiting, self-rating save.
- v1 portal.html untouched. Live HTTP 200 check still to run once the push is approved.

## Honest limits

- Supabase mode is **wired but not yet live-tested** — there is no Supabase project
  yet. It follows the documented Auth/REST contract and the shipped schema, but the
  first real run is Nick's 10-minute SETUP.md pass; expect a shake-down fix or two.
- In demo mode, role separation is a UI boundary on one person's browser (same as v1)
  — fine for piloting the workflow with Nick, not for client data. Real enforcement
  arrives with Supabase RLS.
- login.html still points its coach door at portal.html (v1). Repoint to v2 once the
  backend is live and v2 is piloted — deliberately not changed in this pass.

## Remaining build list

1. **Nick: Supabase setup** (SETUP.md, ~10 min, £0) — then paste keys, push, shake down.
2. **GDPR/client-pack data terms** (consent, retention, what a client signs) — paperwork
   gate before any real person's data goes in. Unchanged from spec v1.
3. **Repoint login.html doors** to v2 (coach door first; manager/SDR doors once real
   logins exist) and retire/redirect portal.html after the pilot.
4. **Pilot**: first real cohort end-to-end (the open pilot choice from the cohort map:
   one client team vs dry run — still Nick's call).
5. **Later, only if earned by use:** file uploads for artefacts (Supabase Storage)
   instead of links; email invites/magic-link onboarding; automated heatmap transcript
   analysis (master prompt stays private); session scheduling/video links; recorded
   lesson library — only from sessions already delivered, per the cohort map rule.
6. **Gate language decision** (cohort map open item): "gate" vs checkpoint / proof
   point / craft check — needed before buyer-facing use of v2.
7. **League table (gamification) + benchmarking/reporting data uses** — designed
   future feature, added 2 Dec 2026 on Nick's direction (reversing the previous
   no-leaderboard position; not built in this pass). Portal data is to be used for
   benchmarking, reporting and processing; the league is the gamification surface
   for that inside a team/cohort. Open design questions to settle before building:
   - **Ranked on what?** Candidate measures: stage progress, gates passed, artefact
     throughput, focus-skill movement. What is never league material: journal
     content, session notes, individual heatmap scores (visibility rules unchanged).
   - **Visible to whom?** SDRs within their own cohort only, or managers and the
     coach too? Cross-cohort standings, or strictly within a team?
   - **Opt-outs:** can an individual SDR opt out of standings (and appear as
     anonymised/absent rather than ranked last)? Can a client organisation opt its
     whole team out at contract stage? How do opt-outs interact with the
     first-login acknowledgement, which now discloses league use?
   - **Cross-client benchmarking:** anonymisation standard before any cross-client
     use (minimum group size, identifiability test) — flagged in the privacy notice
     as a drafting position needing settlement in the client terms.
   - **Small-team identification:** with 1–2 people sharing a measure, standings
     and averages identify individuals — same open question as the team-average
     suppression decision in the GDPR pack.
   - **Reset rhythm:** per stage, per cohort, or rolling? Does a coached-retry
     gate count against a standing, and if so, how does that sit with "gate as
     proof of craft, not a fail mark"?
8. **Terms gate (built 2 Dec 2026, Nick's pattern):** first entry to the SDR and
   manager spaces passes a minimal gate — one line, a "Read the terms" button
   (reading optional), and a mandatory tick: "I confirm I have read and agree to
   the Portal Terms & Privacy Notice." Continue stays disabled until ticked.
   The full terms live on an in-portal terms page (`renderTermsPage()`), versioned
   (current: 2026-12-02); a material change bumps the version and re-asks.
   **Live-mode requirement:** demo stores confirmations in the browser only. Before
   real coachee data, record confirmations server-side in Supabase (person, terms
   version, timestamp) — a browser-only record is not an audit trail. Wording and
   framing: `gdpr-pack/coachee-consent-wording.md`.
9. **Clunk-reduction fix pass (2 Dec 2026 — Nick's dry-run verdict: "clunky but
   working well"; presentation/flow only, no data or privacy changes):**
   - Root cause: every render swapped `#app` wholesale and nothing restored
     scroll, so each checkbox tick, gate decision, task toggle and save threw
     the user back to the top of a long page. All renders now go through
     `applyView()`: a same-view re-render restores the scroll position; a
     genuine view change starts at the top.
   - The who-bar + tabs now sit in a sticky `.spacebar` under the site nav
     (offset measured from the real nav height, re-synced on resize) — long
     pages (person detail, SDR journey/activity) no longer lose navigation.
   - View changes fade/rise in (0.18s); page scrolling is smooth.
   - Tap targets enlarged: small buttons to 36px min-height, main buttons
     42px, tab buttons 40px; checklist rows get 8px padding and 18px
     checkboxes.
   - Person detail gained a second "← All people" link at the bottom (it was
     top-only, at the end of an eight-card scroll).
   - **Settings tab added (SDR + manager spaces):** one card, one link —
     "Request my data", a mailto to nick@exoenablement.com with subject
     "Portal data request" and the requester's name/role prefilled in the
     body (the data-access route from the GDPR pack rights section). Coach
     space unchanged: Nick is the data contact and already has the Data tab.
   - Tested: `node --check` on the extracted script, plus a 21-check jsdom
     smoke run (doors, gate tick → continue, terms page, settings mailtos,
     artefact submit, journal add, manager journal-privacy, manager re-entry
     skipping the gate, coach gate pass, person-detail back links) — all
     passed. Scroll restoration is code-verified only: this sandbox's
     Chromium is policy-locked and jsdom has no layout, so no real-browser
     scroll measurement was possible here.
   - Known remaining friction, deliberately not fixed in this pass (it is
     behaviour, not presentation): text typed into one card (e.g. artefact
     feedback) is lost if another action re-renders the view first. Fixing
     it needs draft persistence — a separate decision.

10. **Real backend switch-on (2026-12-02)** — Supabase project "exo-portal"
    (eu-west-2, ref yzlhehqqgtrzrhpobocq) created; full schema run clean
    (15 tables + team_focus_summary view); SUPABASE_CONFIG filled and pushed
    (site d883517c) — the live portal now opens on a real sign-in screen.
    - **Bug 1 — RLS infinite recursion (Postgres 42P17):** the cohorts policy
      "sdr reads own cohort" queried people directly and the people policy
      "manager reads own team people" queried cohorts directly; each
      re-entered the other's policies and every sign-in failed. Fixed by
      routing both through new security-definer helpers `my_cohort()` and
      `cohort_in_my_team(cid)` — the pattern the rest of the schema already
      uses. Canonical supabase-schema.sql updated to match.
    - **Bug 2 — blank ratings on fresh sign-in:** `sbSignIn()` loaded data
      but never called `mergeRatings()` (the session-restore path in boot()
      did), so focus ratings existed in the database but rendered blank.
      One-line fix, site c733ac15.
    - **Three-role RLS live test — all assertions passed.** Seeded an
      "RLS Test Team" with marker rows (journal / private / shared session
      notes, heatmap, ratings, shared artefact, gate). SDR: sees own
      journal, shared notes and heatmap; private note nowhere. Manager:
      team stages, gate outcomes, shared artefacts and aggregate ratings
      only; journal, private notes and individual heatmap nowhere. Coach
      (Nick, in his own browser): shared + private notes visible, journal
      not visible. Terms gate appeared and worked on each fresh sign-in.
    - Portfolio observation from the test is by design: My Portfolio lists
      reviewed artefacts / passed gates only, so a merely-submitted
      artefact correctly shows "Nothing here yet".
    - Test accounts (test.manager@ / test.sdr@exoenablement.com) and the
      RLS Test Team seed are still in the database for further live
      testing — delete before any real client use.
    - Still outstanding before real coachee data: server-side recording of
      terms confirmations; GDPR decisions; portal terms folded into the
      signed client terms.

11. **Server-side terms confirmations (2026-12-02)** — the terms gate's
    audit trail moved from the browser to the database. New table
    `terms_confirmations` (user, gate key, terms version, timestamp;
    unique per user+gate+version) with RLS: users insert/read only their
    own rows, the coach reads all, nobody updates or deletes. Portal
    changes (site 6889cd17): live mode fetches the user's confirmations
    at sign-in (and on session restore) and skips the gate when one
    exists for the current terms version; confirming writes the row
    first and only proceeds on success — if the write fails, the user
    stays on the gate with an error. Demo mode unchanged (localStorage).
    Verified end to end with a fresh test account: gate appeared on
    first sign-in, exactly one row landed in the table (version
    2026-12-02), and the second sign-in went straight in. Canonical
    schema updated (exo-assets f27ac317). A third test account
    (test.terms@exoenablement.com) joins the cleanup list.

12. **GDPR decisions settled (2026-12-02)** — Nick approved Toni's
    recommended position on all seven flagged items: (1) EXO is
    controller of the portal coaching record (diagnostic stays Client
    controller / EXO processor under doc 03); (2) first-login tick is
    acknowledgement, not consent; (3) session notes deleted 90 days
    after engagement end, up to 24 months only with the Client's written
    agreement; (4) Track C cert register (name + ref + date) kept 6
    years; (5) small-team averages suppressed below 3 people — built
    into the team_focus_summary view (having count(*) >= 3), the
    manager UI and the in-portal terms page; (6) minimal business
    record kept 6 years; (7) managers use the same gate/terms as SDRs.
    Folded into: doc 03 (new portal section 7 + Supabase and GitHub
    Pages rows in the tools table), the privacy notice, the retention
    schedule and the processor note — all [DECISION] flags resolved.
    Cross-client benchmarking standard settled at the same floor: only
    aggregates, no group under 3, nothing identifiable. Still
    outstanding before first client use: ICO fee and Supabase DPA
    acceptance (Nick's admin), solicitor pass over the data documents,
    test-data cleanup.

13. **Visual polish pass (2026-12-02)** — Nick's call: the portal's
    appearance was not yet professional enough to link from the Google
    Site, so polish came before linking. Styling-led, no behaviour
    changes (site f83442d6): Georgia serif replaced with a modern sans
    stack throughout (the single biggest dated-prototype tell); cards
    gained rounded corners, soft shadow and hairline gold borders;
    primary buttons are now filled gold (quiet buttons stay outline);
    tabs became pills with a filled active state; inputs gained radius
    and gold focus rings; progress bars slimmed with a burgundy-to-gold
    gradient; sign-in and terms-gate cards got a gold top border and a
    CSS diamond mark echoing the logo; live mode's page heading now
    reads "Client Portal" with copy describing the live backend (the
    old "three doors" heading and the stale "once the backend is
    switched on" lede only survive in demo mode). Small-team
    suppression wording from item 12 shipped in the same file. Verified:
    JS syntax clean, live page byte-identical to the local build, and a
    browser visual QA of the sign-in screen passed on desktop (heading,
    card, diamond mark, filled gold button, sans type, nothing broken).
    Mobile-width rendering was not browser-verified (no viewport
    control in the test browser); responsive rules are in the CSS.
    Whether the portal is now presentable enough to link from the
    Google Site is Nick's judgement call.
