# EXO Portal — First-Login Terms Confirmation (SDR & Manager)

**Status: DRAFT — prepared in-house, not legal advice. Acknowledgement framing confirmed by Nick 2 December 2026 (decision 2 in the processor note).**
**Pattern set by Nick, 2 December 2026:** minimise on-screen text. Everything essential lives on a terms page inside the portal. Clicking through and reading it is optional; ticking to confirm "I have read and agree" is essential — nobody proceeds without it.
**Also revised 2 December 2026 (Nick's direction):** the earlier draft promised "no league table, ever". That promise has been removed. Portal data IS used for benchmarking, reporting and processing, and EXO gamification may include league tables within a team or cohort — disclosed in the terms page (section: How your data is used). Journal privacy and heatmap visibility are unchanged.
**Built:** this pattern is implemented in portal-v2 (demo mode and wired into the live sign-in route). The gate appears before first entry to the SDR and manager spaces; the coach space is Nick's own and is not gated.

> **Framing note for Nick (not shown to users):** The tick evidences two things: agreement to the Portal Terms (the terms of use) and acknowledgement of the Privacy Notice. It is deliberately *not* framed as GDPR "consent" — for employees, consent is a shaky lawful basis (your employer bought the coaching; you can't meaningfully refuse it), and document 03 already puts the transparency duty on the Client via the Rep Transparency Notice. If anything optional is added later that genuinely needs opt-in consent, it must have its own separate tick — one box must never cover both. Decision flagged in the processor note, item 2.

---

## The gate screen (exact text, as built)

> ## Before you go in
>
> Everything essential — what is held on you, who can see it, and how it is used — is in the portal terms.
>
> **[Button: Read the terms]** *(opens the terms page; optional)*
>
> ☐ **I confirm I have read and agree to the Portal Terms & Privacy Notice.**
>
> **[Button: Continue]** *(disabled until the box is ticked)* · [Back]

Confirmations are recorded per person with a timestamp and the terms version (current version: 2 December 2026). If the terms change materially, the version changes and everyone is asked to confirm again before continuing.

## The terms page

The full **Portal Terms & Privacy Notice** sits behind the "Read the terms" button and carries everything essential: what the portal holds; who sees what (you / coach / manager, including the coach's private working notes and the journal rule — the database returns no journal entries to the coach's login); how data is used (coaching; benchmarking, reporting and processing, with anonymisation before any cross-client benchmark; gamification including league tables, which never contain journal entries, session notes or individual heatmap scores; never marketing, never sold, never used to train AI; no recordings stored, no AI processing of portal data); how long it is kept (journal offered back then deleted at programme end; login deleted within 30 days; the rest per the retention schedule); rights and the data contact (nick@exoenablement.com, answered within five working days); and the changes rule above.

The canonical text lives in the portal itself (`renderTermsPage()` in portal-v2.html) and mirrors `portal-privacy-notice.md` in this pack. If the two ever diverge, the privacy notice in this pack is the drafting source and the portal text gets corrected to match.

## Manager version

Managers get the same gate and the same terms page — no separate document. Their specifics (what they can and cannot see; their reflections are readable by the coach) are covered inside the terms page's "Who sees what" section.

## Live-mode requirement (before real data)

In demo mode the confirmation is stored in the browser. In live mode the confirmation is recorded server-side in Supabase (terms_confirmations table: user, gate, terms version, timestamp) — built and verified end to end on 2026-12-02 (build-notes.md item 11). Users can record and read only their own confirmations; the coach can read all; rows cannot be edited or deleted.
