# EXO Portal — Privacy Notice

**Status: DRAFT for Nick's review — prepared in-house, not legal advice.**
**Revised 2 December 2026 (Nick's direction):** the earlier draft stated there was no rep-versus-rep ranking anywhere in the portal. That prohibition has been reversed: portal data is used for benchmarking, reporting and processing, and gamification may include league tables within a team or cohort (see "Why it's held" below). The visibility rules for journals, session notes and individual heatmap scores are unchanged.
**Scope:** This notice is for the live portal (Supabase backend). The demo version of the portal runs entirely in your own browser with fictional data and stores nothing on EXO's systems — this notice applies once you have a real login.
**Alignment:** Written to match EXO's client data position (client pack document 03, *Data and Recordings*) and to describe only what the portal's database rules (row-level security) actually enforce. If the two ever disagree, the stricter statement wins until Nick corrects one of them.

---

## Who is responsible for your data

Your employer (the Client) has engaged EXO Enablement to provide coaching. EXO Enablement is Nicholas Brennan-Freeman, trading as a sole trader, based in the UK.

**Data contact for anything in this notice: Nick Freeman, nick@exoenablement.com.**

> **[DECISION FOR NICK — flagged, not asserted]** For the diagnostic, document 03 makes the Client the controller and EXO a processor. The portal is less clear-cut: EXO designs the coaching record and decides what the portal holds, which points toward EXO being a controller (or joint controller with the Client) for portal data. The notice below is drafted so it works under either answer, but the controller/processor line for the portal must be settled in the client terms before launch — see the processor-and-transfer note, item 1.

## What the portal holds about you

Only what coaching needs:

- **Your account** — name, work email (for login), your role (SDR, manager or coach) and your team.
- **Your coaching record** — your cohort and current stage, stage checklists, stage gate outcomes, the artefacts you submit (as links) and your coach's feedback on them, your one focus skill and your self-rating and coach rating of it, your self-assessment scores over time, tasks set between sessions, resources your coach shares with you, and notes from coaching sessions.
- **Your Trust Heatmap entries** — scores from reviewed calls, the coach's evidence notes, and your own written reflection on them.
- **Your journal** — entries you write for yourself. See the promise below.
- **If you're a manager** — your team's reinforcement actions and your own written reflections.

The portal does not hold call recordings. Recordings stay on your employer's own recording platform and are handled under document 03, not this notice.

## Who can see what — exactly

This is enforced by the database, not just by the screens. The rules below are what the system returns to each role; nobody can browse their way past them.

**You (SDR)** see everything in your own coaching record, your shared session notes, your heatmap scores and your journal. You cannot see anyone else's record. Your coach also keeps private working notes from sessions that you don't see — that's normal coaching practice, and we'd rather say it plainly than pretend every note is shared.

**Your coach (Nick)** sees your full coaching record, your heatmap scores and evidence, and can read manager reflections. **Your coach cannot read your journal.** Journal entries are returned by the database to your login only — not to the coach, not to your manager, not to anyone else.

**Your manager** sees, for their own team only: names, current stage and stage progress, gate outcomes, your focus skill area, artefacts your coach has specifically marked as shared, and team-level averages for focus-skill ratings. Your manager **cannot** see: session notes of any kind, your journal, your individual ratings, your individual self-assessment scores, your tasks, your checklists in detail, your resources, or your individual heatmap scores. Separately, EXO may present gamified league standings within a team or cohort, built from programme measures such as stage progress and gate outcomes. League standings never expose anything in the cannot-see list above.

> **[DECISION FOR NICK]** The team average is a real average — but on a very small team (one or two people working on the same focus skill) an average can effectively reveal an individual's rating. Decide before launch whether to suppress team averages below a minimum group size (e.g. fewer than 3 people). The schema does not currently do this. See processor note, item 5.

**Nobody else** has access. There are no other EXO staff and no subcontractors with access to portal records.

## Why it's held, and the lawful basis

> **[DECISION FOR NICK — two framings, pick one with the client terms]** Drafted both ways because the right answer depends on the controller decision above:
>
> **Framing A (Client is controller, EXO processor):** your employer provides your data to the portal so EXO can deliver the coaching it has bought. EXO processes it only on your employer's documented instructions, under the contract between your employer and EXO.
>
> **Framing B (EXO is controller for the coaching record):** EXO holds your coaching record to deliver coaching to you — on the basis of the contract with your employer and EXO's legitimate interests in running an effective, evidenced coaching programme. Your journal is different: it exists purely for you, is never used for any other purpose, and you can delete it at any time.
>
> **Benchmarking, reporting and processing (both framings).** Portal data is used to report on individual, team and programme progress; to benchmark a team or cohort's progress; and, for gamification, to maintain progress levels and league standings within a team or cohort. Where EXO benchmarks across different clients, the data is anonymised before any such use — no individual and no client team is identifiable in a cross-client benchmark. **[FLAGGED DRAFTING POSITION for Nick: anonymisation before any cross-client benchmark use is stated here as a requirement. The anonymisation standard itself — minimum group sizes, what counts as identifiable — still needs settling in the client terms.]**
>
> Either way: nothing in the portal is used for marketing, nothing is sold, and nothing is used to train AI models. If AI-assisted analysis of call transcripts is part of your programme, that happens under document 03 (transcripts masked first, named tools only, no training on client data) — the portal itself sends no data to any AI tool.

## How long it's kept

In line with the retention schedule agreed with your employer (summary: your journal is deleted at the end of the engagement, after you've had the chance to export it; coaching records are deleted or anonymised within the period set out in the engagement terms; logins are closed within 30 days of the engagement ending). EXO confirms deletion to your employer in writing, as it does under document 03.

## Where it's stored

Portal data is stored in a database hosted by Supabase in the **London (UK) region**. The portal web page itself is served by GitHub Pages; no coaching data is stored there. Any exports Nick holds for delivery or backup are stored in Google Workspace, as set out in document 03.

## Your rights

You can ask: what data is held about you, for a copy of it, for corrections, and for deletion — subject to the coaching record your employer has asked EXO to keep during the engagement. Contact Nick at nick@exoenablement.com, or your employer's data contact. EXO helps its clients respond to rights requests within 5 working days, as committed in document 03. You also have the right to complain to the Information Commissioner's Office (ICO) — EXO's registration is a pre-launch step Nick completes before the first client uses the portal.

## Changes

If this notice changes in a way that affects what anyone can see, EXO tells the Client before the change goes live, not after.
