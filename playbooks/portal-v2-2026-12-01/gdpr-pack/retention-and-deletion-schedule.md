# EXO Portal — Retention and Deletion Schedule

**Status: DRAFT proposals for Nick's approval — prepared in-house, not legal advice.**
**Status of periods:** Every period below is a *proposal with reasoning*, to be settled in the engagement terms before the first real client. Where document 03 (client pack, *Data and Recordings*) already sets a rule, this schedule follows it and says so.
**Key:** "Engagement end" = the end of the coaching engagement with that client. Deletion means removal from the live database and from any exports/backups Nick holds, confirmed to the Client in writing (document 03 already commits EXO to written confirmation).

---

## Per data type

| Data (schema table) | What it is | Proposed retention | Reasoning / alignment |
|---|---|---|---|
| `profiles` + Supabase Auth account | Login: name, work email, role, team | Delete within **30 days of engagement end** | No reason to keep a login alive after the programme. Mirrors the tidy-close discipline of doc 03. |
| `people` | SDR record: name, cohort, stage, focus skill, prompt, Track C cert status/ref | Delete with the coaching record (below). Cert reference for Track C: see note¹ | The spine of the coaching record; goes when it goes. |
| `sessions` — tier **journal** | The SDR's private journal | **Offer export to the SDR, then delete at engagement end.** Never retained, never anonymised-and-kept | It was promised as theirs alone. Keeping it in any form breaks the promise the portal is sold on. Shortest retention in the schedule, deliberately. |
| `sessions` — tiers **shared** & **private** | Session notes (shared with the SDR / coach-only working notes) | **[DECISION]** Either (a) delete **90 days after engagement end**, or (b) retain **24 months only if the Client agrees in writing** | (b) mirrors doc 03's scored-workbook rule (24 months, only with client agreement) — recommended for consistency: one retention story across diagnostic and portal. |
| `tasks`, `checks` | Between-session tasks; stage checklist state | Delete with the session notes (same period) | Working data with no standalone value once the record closes. |
| `artefacts` | Submitted work (links), coach feedback, shared flag | Delete with the session notes. **SDR is offered a portfolio export first** | The portfolio is the SDR's proof of craft — they should leave with it. EXO keeps nothing after the export window closes. |
| `gates` | Stage gate outcomes and criteria | Delete with the session notes; outcomes already reflected in the buyer report | Evidences progression during the engagement; no post-engagement purpose beyond the report the client owns. |
| `assessments` | Self-assessment scores over time (JSON) | Delete with the session notes | Individual-level data; the manager never had it and EXO doesn't need it afterwards. |
| `focus_ratings` | Self + coach ratings of the focus skill | Delete with the session notes | Same as assessments. Team averages die with the rows they came from. |
| `heatmaps` | Call scores, coach evidence notes, SDR reflection | Delete with the session notes. **Not** swept into doc 03's 30-day recording rule — see note² | Heatmap rows are coaching analysis, not recordings. If a heatmap was built from a client recording, the recording itself still follows doc 03 (deleted 30 days after the final report). |
| `resources` | Per-person curated resources (titles/links) | Delete with the session notes | Per-person curation has no value detached from the person. |
| `cohorts`, `teams` | Cohort structure, client team name | Keep a **minimal business record only**: client org name, cohort dates, track. Delete cohort detail with the coaching record | Nick needs ordinary business records (who he worked for, when) for tax/admin. That is org-level paperwork, not personal data about SDRs. **[DECISION: confirm 6-year business-record retention, standard UK practice, or set your own period.]** |
| `reinforcement_actions` | Manager's team reinforcement rhythm | Delete at engagement end | Team working data; belongs to the engagement. |
| `manager_reflections` | Manager's written reflections (readable by coach) | Offer export to the manager, then delete at engagement end | Their words, same principle as the journal — though not private from the coach, they shouldn't outlive the engagement on EXO's systems. |
| Portal **JSON exports / backups** Nick holds (Google Workspace, per doc 03) | Belt-and-braces backup of the database | Delete when the corresponding database records are deleted; never kept as a shadow archive | An export that outlives the database quietly defeats the whole schedule. One deletion pass covers both, confirmed in the same written confirmation. |
| **Buyer report** | Aggregate-only team report given to the Client | The Client's deliverable — theirs to keep (as with doc 03's report) | Aggregate-only, consistent with doc 03. EXO's copy follows the session-notes period. |
| **Demo-mode data** | Fictional seed data + anything typed into the demo | Lives only in that browser's local storage; cleared by clearing browser data. Never leaves the device | No retention question — but the notice must never let a user mistake demo entries for real records. |

¹ **Track C certificates:** Foundations learners are not client employees in the same way; if a certificate reference is to mean anything later, EXO may need to keep name + cert ref + date longer than the coaching record. **[DECISION: if Track C runs, set a separate rule — e.g. cert register kept 6 years, everything else deleted as above — and say so in the Track C learner terms before anyone enrols.]**

² **Two clocks, kept separate on purpose:** doc 03's 30-day deletion covers *recordings and transcripts* from the diagnostic. Portal rows are coaching records created during delivery. Clients must not be told "everything is deleted in 30 days" — the portal schedule above is the honest version, and the engagement terms should present both side by side.

## Deletion process at engagement end (proposed)

1. **Export window (30 days):** Client receives the final buyer report and a full JSON export if they want one; SDRs are offered journal + portfolio exports; managers offered their reflections.
2. **Deletion pass:** Nick deletes the cohort's rows from Supabase (people cascade handles the per-person tables), deletes the Auth accounts, and deletes any exports/backups he holds.
3. **Journal check:** journal rows are verified gone with the cascade — they are never exported to the Client or to Nick at any point.
4. **Written confirmation** to the Client: what was deleted, what minimal business record remains (org name/dates), and the date — mirroring doc 03.
5. **Early deletion:** an individual can ask for their data to be corrected or deleted during the engagement; EXO helps the Client respond within 5 working days (doc 03 commitment). Journal entries are deletable by the SDR themselves, in the portal, at any time.
