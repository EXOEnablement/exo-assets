# EXO Portal — Processors, Transfers and the Client DPA Conversation

**INTERNAL BRIEFING FOR NICK — not client-facing. DRAFT, prepared in-house, not legal advice.**
**Purpose:** What sits underneath the portal, what a competent client (or their DPO) will ask before signing, and the decisions that are yours — listed as decisions, not silently made for you.

---

## The processors the portal adds

Document 03's tools table covers the diagnostic (Anthropic Claude, Google Workspace, the client's own recording platform). **The portal adds two processors doc 03 does not name.** Before any real client uses the portal, the client terms/DPA must list them — a client who later discovers an unnamed database holding their SDRs' coaching records will not be reassured by the RLS, however good it is.

| Processor | Role for the portal | Data involved | Position |
|---|---|---|---|
| **Supabase** (Supabase, Inc.) | Database + login/authentication for the portal | All portal records (see retention schedule), account emails | Project to be created in the **London (eu-west-2) region** — data stored in the UK. Supabase offers a DPA and acts as processor. **But:** Supabase, Inc. is a US company. Data at rest in London is not the same question as whether a US parent can be compelled to produce it (US CLOUD Act concern, standard for US-owned cloud). Most SME clients will accept EU/UK-region hosting with a DPA; a public-sector or enterprise client may push. Flag it before they find it. |
| **GitHub** (GitHub, Inc. / Microsoft) | Serves the portal web page (GitHub Pages) | No coaching data is stored on GitHub. A visitor's browser fetches the page from GitHub's servers, so GitHub sees IP addresses in ordinary server logs — the same as any website visit | Low risk, but name it. The page is static; all data flows browser ↔ Supabase only. |
| **Google Workspace** (already in doc 03) | Nick's storage for exports, backups, reports, email | JSON exports/backups, buyer reports | Already disclosed in doc 03. The retention schedule makes exports die with the database records — keep that discipline or the exports become an unlisted second database. |
| **Anthropic Claude** (already in doc 03) | AI-assisted transcript analysis **for the diagnostic only** | Masked transcripts, per doc 03 | The portal itself sends **nothing** to Claude. Build-notes list possible *future* automated heatmap analysis — if that ever ships, heatmap evidence notes would be client data going to an AI tool, and it must be added to doc 03's table (masked first, on the Client's documented instruction) **before** use, not after. Until then: portal = no AI processing. Say so in the privacy notice; already drafted that way. |

**Transfers summary:** portal data is stored in the UK (Supabase London). No portal data is sent outside the UK/EEA by design. The residual transfer questions are corporate, not geographic: US parent companies (Supabase, GitHub/Microsoft, Google, Anthropic) sit behind UK/EU hosting — handled through their DPAs and, where relevant, the UK IDTA / EU SCCs those vendors maintain. This matches doc 03's commitment ("not transfer outside the UK or EEA without appropriate safeguards") as long as the safeguards are actually in place — i.e. Nick has accepted Supabase's DPA in the dashboard before launch. **[Pre-launch checklist item.]**

## Pre-launch steps (before the first real person's data)

1. **ICO data protection fee** — Nick pays before starting with clients (confirmed 2026-12-01). The pack never states an ICO number; the privacy notice refers to registration as a step, not a credential.
2. **Create the Supabase project in eu-west-2 (London)** and accept Supabase's DPA in project settings.
3. **Add Supabase + GitHub Pages to the client-facing data documents** (doc 03 tools table or a portal addendum to doc 02/03) so the portal is inside the signed terms, not alongside them.
4. **Settle the decisions below** and fold the answers into the engagement terms and the privacy notice (both drafts carry [DECISION] flags where the answers land).

## Decisions for Nick — flagged, not made

1. **Controller or processor for portal data?** Doc 03: Client controls call data, EXO processes it. The portal's coaching record is designed by EXO, held on EXO's chosen platform, with EXO-set privacy rules — that looks like EXO as controller (or joint controller) for portal data, whatever the diagnostic position is. This changes what the client terms must say and who answers to the ICO. **The single most important decision in this pack.** Get it into the terms explicitly; don't let the portal inherit doc 03's framing by silence.
2. **Acknowledgement vs consent at first login.** The drafted wording is an acknowledgement (transparency + promises), not consent — because employee "consent" to a system their employer bought is rarely freely given, and UK GDPR treats it accordingly. If anything optional is added later, it needs its own separate opt-in. Confirm you're happy with the acknowledgement framing.
3. **Session-notes retention:** 90 days after engagement end, or 24 months with written client agreement (doc 03's workbook pattern)? The schedule recommends the 24-month-with-agreement mirror so EXO tells one retention story. Your call.
4. **Track C certificate register:** if Foundations runs, do you keep a name + cert ref + date register (proposed 6 years) after the rest of a learner's record is deleted? Needs its own line in Track C terms before enrolment.
5. **Small-team averages:** the manager's team-average ratings (`team_focus_summary` view) can effectively identify an individual when 1–2 people share a focus skill. Options: suppress averages below a minimum group (e.g. n<3), or accept and disclose. Needs a schema/view change if you choose suppression — cheap now, embarrassing later.
6. **Business-record tail:** client org name + cohort dates kept as ordinary business records (proposed 6 years). Confirm or set your own period.
7. **Manager acknowledgement wording:** drafted as an outline only (in the consent document). Approve the approach and it gets written in full before any manager logs in for real.

## What a client DPA conversation will need (so nothing surprises you)

A competent client will ask for, and the pack should be able to produce:

- **Roles** — the answer to decision 1, in writing, for the portal specifically.
- **Sub-processor list** — the table above, plus a commitment to notify before adding/replacing one (doc 03 already limits EXO to named tools for the diagnostic; extend the same discipline to the portal).
- **Security description** — honest version: per-user logins (Supabase Auth), database-level row security enforcing role visibility (the strongest sentence in this whole pack — use it), encrypted storage and MFA on Nick's own accounts (already committed in doc 03), access limited to Nick personally.
- **Breach notification** — doc 03 commits EXO to tell the Client without undue delay and within 48 hours. That clock covers portal data too once the portal is inside the terms.
- **Data subject requests** — doc 03 commits EXO to help the Client respond within 5 working days. Portal data is exportable per person (JSON export exists in the app), so this is deliverable, not aspirational.
- **End-of-contract** — export, deletion pass, written confirmation, per the retention schedule. The journal carve-out should be stated in the DPA itself: journal data is never exported to the Client, at any point, including at exit. A client who insists on journal access at exit is asking EXO to break the promise the SDRs were given — that's a walk-away term, and worth deciding now that it is one.
- **Audit/information** — doc 03 already commits EXO to provide compliance information on request. The schema + RLS policies are readable documents; offering to walk a DPO through them is a credibility asset no competing coach can match.

## Known mismatches this pack surfaced (for the build list, not hidden)

- **Demo vs live journal visibility:** build-notes describe the coach seeing "that journal entries exist" — that's demo-mode UI behaviour. The live schema is *stricter*: RLS returns no journal rows to the coach at all. The privacy notice and consent wording are drafted to the live (stricter) position. If the demo is ever shown to a client, say out loud that live is stricter than the demo, not the reverse.
- **Doc 03's 30-day rule does not cover portal data** — different data, different clock. The retention schedule keeps the two side by side so no client is ever told "everything goes in 30 days."
- **Doc count:** build-notes describe "14 tables"; the schema creates 15 (it lists manager_reflections separately from the 14 in the build summary). Cosmetic, but worth correcting in build-notes so a DPO reading both doesn't find the discrepancy first.
