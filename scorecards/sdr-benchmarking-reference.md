# EXO SDR Benchmarking Reference

**Consolidated from Nick's source files, received 2 December 2026.**
**Purpose:** the definitive record of the benchmarking framework and figures behind the "Exo benchmarking workspace" build (Claude, 24–25 Nov 2026) and EXO's benchmarking offer. Figures are quoted exactly as the source files state them. Where a file gives no source for a figure, that is flagged.

## Sources consolidated

| # | File | What it is |
|---|------|-----------|
| 1 | `sdr-benchmarking-framework.xlsx` | "SDR Team Benchmarking & Strategic Capacity Model", Version 1.0, "Grounded in 2025/2026 Industry Benchmark Data". 4 sheets: Executive Summary & Capacity; Individual Audit; Benchmark Reference; Session Timetable & Scope. |
| 2 | `SDR_Activity_Benchmarks.pdf` | SDRLeader.com, *2025 SDR Activity Study*, members-only benchmark, fielded mid-2025, based on 72 SDR leaders. |
| 3 | `SDR_Ramp_Benchmarks.pdf` | SDRLeader.com, *2026 SDR Ramp & Retention Study* (Ramp edition), June 2026, based on 246 SDR teams. |
| 4 | `SDR_Retention_Benchmarks.pdf` | SDRLeader.com, *2026 SDR Ramp & Retention Study* (Retention edition), June 2026, based on 246 SDR teams. |
| 5 | `SDR_Team_Staffing_Benchmarks.pdf` | SDRLeader.com, *2026 SDR Org Structure Study* (Staffing), May 2026, based on 190 SDR teams. |
| 6 | `SDR_Team_Structure_Benchmarks.pdf` | SDRLeader.com, *2026 SDR Org Structure Study* (Structure), May 2026, based on 190 SDR teams. |
| 7 | `SDR_Team_Operating_Benchmarks.pdf` | SDRLeader.com, *2026 SDR Org Structure Study* (Operating), May 2026, based on 190 SDR teams. |
| 8 | `SDR_capacity_planning_benchmark.pdf` | SDR Leaders Global Research, in partnership with SV Academy, *The SDR Capacity Planning Benchmark*, Q2 2026. Framework contributions from Blake Robinson. Survey of 51 SDR leaders (per-field n=30–34). |

All six short PDFs are surveys of the verified SDRLeader.com community (100% of invitations went to that community). The capacity report is the sister SDR Leaders Global community (~15,000 members claimed). Company-size segments in the Org Structure and Ramp & Retention studies run from sub-50 startups to 5,000+ enterprises.

---

## 1. The framework — benchmark inputs per client

The Claude conversation referred to **seven benchmark inputs** per client but never listed them. The files resolve this as follows — stated plainly: **no file contains a list labelled "the seven inputs".** What the framework file (source 1) actually defines is:

### 1a. The seven funnel inputs (the audit set)

The Session Timetable sheet, Block 1 (Data & Funnel Conversion Audit), lists exactly seven per-SDR metrics — the only set of exactly seven anywhere in the files, and the set the workspace's "seven benchmark inputs" corresponds to:

| # | Input | Definition (as used in the framework) | Unit / format | Industry median | Top quartile |
|---|-------|----------------------------------------|---------------|-----------------|--------------|
| 1 | Daily Dials | Phone dials per SDR per day | Count per day | 50 | 60 (top of standard band 30–60) |
| 2 | Daily Custom Emails | Custom (personalised) emails per SDR per day | Count per day | 16 | 24 (top of standard band 10–24) |
| 3 | Phone Connect Rate | Share of dials that connect live | % | 10% | ≥15% |
| 4 | Cold First-Touch Email Reply Rate | Reply rate on initial (first-touch) cold emails | % | 4% | ≥12% |
| 5 | Connect-to-Meeting Set Rate | Share of live connects converted to a set meeting | % | 12% | ≥18% |
| 6 | Meeting Show Rate | Share of set meetings that are held | % | 80% | ≥85% |
| 7 | AE Meeting Acceptance Rate | Share of held meetings accepted by the AE (SQL alignment) | % | 80% | ≥88% |

### 1b. The eighth audit input

The Individual Audit sheet and the Executive Summary funnel table carry one further per-SDR input that the Block 1 list omits:

| # | Input | Definition | Unit / format | Industry median | Top quartile |
|---|-------|-----------|---------------|-----------------|--------------|
| 8 | Daily Prospect Additions | New prospects added to sequences per SDR per day (top-of-funnel replenishment) | Count per day | 20 | 25 (top of standard band 10–25) |

So the per-SDR capture set is **eight inputs** in the audit sheet; the funnel-audit session block uses **seven** of them. Any EXO material that says "seven benchmark inputs" is referring to the set in 1a.

### 1c. Per-SDR context fields (Individual Audit sheet)

Each SDR row also captures: SDR Name; Role / Level (SDR I, SDR II, Sr SDR); Tenure (months); Tenure Stage (derived: < 3 Months / 3–12 Months / 12–18 Months / > 18 Months); Multi-Channel Sequence compliance ("14t/4c" — 14 touchpoints / 4 channels, Yes/No); Process Drivers Score (free-text coaching note); Promotion Status (e.g. On Track, Core Performer, Promotion Ready, Ramping (<3m), Action Required).

*Note: the Individual Audit sheet ships with eight sample SDR rows (Alex Miller, Jordan Taylor, Morgan Reed, Chris Evans, Taylor Swift, Sam Wright, Pat Cummins, Riley Davis) — placeholder demonstration data, not client data.*

### 1d. Organisation-level inputs (Executive Summary & Capacity, §1)

Three raw inputs captured per client organisation, from which the two ratios named in the Claude conversation are derived:

| Input | Unit / format | Framework sample value |
|-------|---------------|------------------------|
| Total SDR Headcount | Count | 8 |
| SDR Managers / Leads | Count | 1 |
| Total Account Executives (AEs) Covered | Count | 20 |

Derived:
- **SDR-to-Manager Span of Control** (= SDR Headcount ÷ Managers) — "reps per manager". Benchmark target: **8** (optimal ≤8:1). 82% of teams operate between 5:1 and 10:1.
- **AE-to-SDR Coverage Ratio** (= AEs Covered ÷ SDR Headcount) — "AEs per SDR". Benchmark target: **2.5**, optimal band **2–3:1**. 53% of teams operate at 2:1 to 3:1.

### 1e. Tenure-clock distribution (Executive Summary & Capacity, §3)

The framework also benchmarks the team's tenure mix against expected shares:

| Tenure stage | Benchmark expected % of team | Framework note |
|--------------|------------------------------|----------------|
| Ramping Phase (< 3 Months) | 25% | "3-month median ramp window (65% full quota target)" |
| Core Productive Phase (3–12 Months) | 40% | Peak quota delivery phase |
| Promotion Ready Window (12–18 Months) | 30% | "Primary exit window (52% promoted: 90% AE, 37% CS)" |
| Tenure Limit Warning (> 18 Months) | 5% | "Flight risk/burnout zone (41% exit due to career path limitations)" |

### 1f. Session structure (Session Timetable & Scope)

How a benchmarking engagement runs, per the framework: Block 1 Data & Funnel Conversion Audit — 60 mins, per individual SDR (SDR Manager & Ops). Block 2 Sequence & Messaging Quality Audit — 45 mins, per individual SDR (SDR Manager & Lead). Block 3 Ramp Velocity & Enablement Assessment — 30 mins, per individual SDR (SDR Manager & Enablement). Block 4 Career Path & Promotion Alignment — 45 mins, per individual SDR (SDR Manager & Sales VP). Individual 1-on-1 total: **3 hours per SDR**. Block 5 Team Synthesis & Capacity Modeling — 4 hours, team-wide leadership (SDR Manager, Ops & VP Sales).

---

## 2. Reference ranges — Benchmark Reference sheet (source 1)

The xlsx's own cheat sheet, "Industry Benchmark Reference Cheat Sheet (2025/2026 Data)", subtitled "Official peer baseline metrics extracted directly from SDR benchmark reports". **Provenance flag: the sheet names no publisher, report or sample for any figure.** Cross-checked against sources 2–7 below, every figure in this sheet matches the SDRLeader.com reports figure-for-figure, with two exceptions flagged in §5.

| Category | Benchmark metric | Industry median | Top quartile / context |
|----------|------------------|-----------------|------------------------|
| Ramp Strategy | Standard Ramp Duration | 3 Months | 56% Majority |
| Ramp Strategy | Ramped Definition | 100% Full Quota | 65% Majority (context: 15% Quota+Activity, 13% Quota+Pipeline) |
| Ramp Strategy | Experience Myth (Ramp speed) | 2.9 mos (No exp) vs 3.2 mos (1yr+ exp) | 0 Mos Saved |
| Ramp Strategy | Primary Ramp Drivers | Structured Onboarding (39%) | Process = 59% credit (ICP/Playbooks 20%, Hiring Profile 17%, Enablement 7%, AI 6%) |
| Ramp Strategy | Ramp Compression Ratio | 10:1 Faster vs Slower | 46% Faster / 5% Slower (Mid-Market 60% shortening ramp times) |
| Retention & Tenure | Standard Tenure Window | 12–18 Months | 46% Majority (59% transition within 18 mos; only 6% stay past 30 mos) |
| Retention & Tenure | Primary Role Movement Driver | Promotions (52%) | Resignations (12%), Terminations (12%) |
| Retention & Tenure | Voluntary Exit Reasons | Career Path Limits (41%) | Better Promo Elsewhere (25%); Lack of mobility (16%); Comp accounts for only 17% of exits |
| Retention & Tenure | Promotion Destinations | Account Executive (90%) | Customer Success (37%); SDR Management (25%) |
| Retention & Tenure | Top Retention Lever | Clear Promotion Criteria (22%) | Higher comp (13%), Higher hiring bar (12%) |
| Activity Standards | Daily Phone Dials | 50 Dials | 30–60 Standard Band |
| Activity Standards | Daily Custom Emails | 16 Emails | 10–24 Standard Band |
| Activity Standards | Daily Prospect Additions | 20 Prospects | 10–25 Standard Band |
| Activity Standards | Phone Connect Rate | 10% | ≥15% Top Quartile (<5% signals list or phone network leakage) |
| Activity Standards | Email Reply Rate | 4% | ≥12% Top Quartile |
| Activity Standards | Connect-to-Meeting Set | 12% | ≥18% Top Quartile |
| Activity Standards | Meeting Show Rate | 80% | ≥85% Top Quartile |
| Activity Standards | AE Acceptance Rate | 80% | ≥88% Top Quartile |
| Activity Standards | Outreach Sequence Standard | 14 Touchpoints | 4 Channels (Phone 96%, Email 96%, LinkedIn 83%, Voicemail 71%) |
| Org & Staffing | Manager Span of Control | 8 SDRs per Manager | 82% between 5–10 SDRs |
| Org & Staffing | AE Coverage Ratio | 2 to 3 AEs per SDR | 53% Majority (Named set of AEs 59%, 1:1 17%, Pooled 17%) |
| Org & Staffing | Messaging Ownership | In-House (77%) | Managers/Leads (58%); Enablement (22%), External Agency (3%) — **see flag in §5** |

---

## 3. Figure bank by document

### 3.1 Activity — SDRLeader.com, 2025 SDR Activity Study (fielded mid-2025; n=72 SDR leaders; community skews outbound: 58% of teams outbound-first; figures are medians of leader-reported team averages, not dialer/CRM data)

- Daily medians per SDR: **50 dials, 16 custom emails, 20 prospects added**. Typical bands: 30–60 dials ("about 6 in 10 teams"), 10–24 custom emails, 10–25 prospects added.
- Call funnel medians: Dial → connect **10%**; Connect → meeting set **12%**; Meeting set → meeting held **80%**; Meeting held → AE accepts **80%**.
- Implied day (report's own maths): 50 dials at 10% = 5 live connects; at 12% set rate ≈ 0.6 meetings set per day — "**<1 meeting set per rep per day**, at the medians"; "call it 3 meetings a week per rep".
- Connect rate calibration: above 10% beats the median; **15% or better = top quarter**; "about 3 in 10 teams sit at 5% or below".
- Coverage footprint: **46%** of teams cover more than one region; **53%** cover exactly one region, **14%** two, **32%** three or more. Regions covered: North America 78%, EMEA 56%, APAC 36%, LATAM 25%.
- Email: median first-email reply rate **4%**; half the field between 2% and 12%; a quarter of teams at 2% or below; above 12% = top quarter. 16 custom first-touch emails/day at 4% = **<1 reply per rep per day** at the medians; outliers pull the average reply rate up to **8%**.
- Sequences: median sequence **14 touchpoints across 4 channels**; **93%** of teams run at least 3 channels. Channels in the standard sequence: Phone call 96%, Email 96%, LinkedIn DM/InMail 83%, Voicemail 71%, Personalized video 14%, Direct mail 12%, SMS/text 6%. **87%** run different sequences for high- and low-priority prospects.

### 3.2 Ramp — SDRLeader.com, 2026 SDR Ramp & Retention Study, Ramp edition (June 2026; n=246 SDR teams)

- Time to full ramp: median **3 months**; **56%** say exactly 3. Distribution: 1 mo 7%, 2 mo 16%, 3 mo 56%, 4 mo 14%, 5+ mo 7%. Median is 3 months across company size, deal size, target persona and hiring bar. Teams selling $251k+ deals: just **11%** take 4 or more months.
- Hiring bar: **51%** of teams have no minimum experience requirement; 1–2 years 32%; under 1 year 14%; 2+ years 3%. Ramp by requirement: no-minimum teams ramp in about **2.9 months** on average; teams requiring 1yr+ experience about **3.2 months** — "**0 months of ramp saved** by requiring prior experience".
- "Ramped" definition: Full quota/target **65%**; Quota + activity 15%; Quota + activity + pipeline 13%; No formal definition 4%; Activity minimums only 2%.
- Biggest single factor speeding ramp: Structured onboarding **39%**; Clearer ICP & playbooks 20%; Stronger hiring profile 17%; Enablement content 7%; AI or automation tools 6%; Manager coaching 5%; Better contact data 3% (remaining 3% spread across smaller answers). Onboarding + ICP/playbooks = **59%** of the credit.
- Direction of travel: ratio of teams whose ramp got faster vs slower over the past year **10:1**; **46%** faster, 49% same, 5% slower. By size: SMB 47% say faster; Mid-market **60%**; Enterprise 36%.

### 3.3 Retention — SDRLeader.com, 2026 SDR Ramp & Retention Study, Retention edition (June 2026; n=246 SDR teams)

- Tenure: **46%** of teams report average SDR tenure of 12–18 months before leaving or promotion. Distribution: 6–11 mo 13%; 12–18 mo 46%; 19–30 mo 34%; 31+ mo 6%. "Nearly 6 in 10 teams see reps gone or promoted within 18 months" (**59%** transition within 18 months).
- Annual movement out of the role (past 12 months, promotions + resignations + terminations): 0–10% of team — 25% of teams; 11–20% — 26%; 21–30% — 22%; 31–50% — 12%; 51%+ — 13%. **25% of teams moved 31% or more** of their SDRs out of the role in a year; most teams move 11–20%; 2% of teams don't track it.
- Biggest source of movement: Promotions **52%**; Roughly even mix 20%; Voluntary resignations 12%; Involuntary terminations 12% (remaining 4% uncharted).
- Destinations (teams could pick several): Account Executive **90%**; Customer Success 37%; SDR Management 25%; Marketing 19%; Sales Ops 8%; Product 3%. Of SDRs who quit, **86%** end up in an AE seat somewhere else.
- Voluntary exit reasons (most common reason): Better promotion elsewhere **25%**; Better compensation 17%; No clear internal path 16%; Role wasn't a fit 14%; Burnout/pressure 11%; Personal circumstances 5%; Manager or culture 1% (remaining 11% uncharted). Report's headline: **41%** of voluntary exits trace to career path (25% + 16%); compensation 17%.
- Biggest single action that reduced unwanted attrition: Clearer promotion criteria **22%**; Better comp/incentives 13%; Higher hiring standards 12%; More/better coaching 11%; "Attrition isn't a major issue" 11%; Clearer expectations upfront 8%; Better onboarding 6%; No effective lever yet 6% (remaining 11% uncharted).

### 3.4 Staffing — SDRLeader.com, 2026 SDR Org Structure Study, Staffing (May 2026; n=190 SDR teams)

- Span of control: median **8 SDRs per full-time manager** (also the most common answer). Distribution: 1–4 — 8%; 5–7 — 31%; 8–10 — 51%; 11–15 — 8%; 16+ — 2%. **82%** of teams fall between 5 and 10. **10%** run 11 or more per manager.
- Span by company size (median / mean): SMB (1–200) **6** / 6.6; Mid (201–1K) **8** / 8.1; Enterprise (1K+) **8** / 8.7.
- SDR-to-AE ratio (company level): 1 or more SDRs per AE — **26%**; 2–3 AEs per SDR — **53%**; 4+ AEs per SDR — 21%. Running 4+ AEs per SDR by size: SMB 8%, Mid 13%, Enterprise **35%**.
- Coverage model (how individual SDRs align to AEs): Named set of AEs **59%**; Pooled, no fixed pairing 17%; Paired with one AE 17%; Other 6%. Among companies running exactly one SDR per AE, 58% pair reps one-to-one; even among exactly 1:1 companies, 19% still spread each SDR across multiple AEs.

### 3.5 Structure — SDRLeader.com, 2026 SDR Org Structure Study, Structure (May 2026; n=190 SDR teams)

- Reporting line: Sales **69%**; Marketing 23%; Ops/RevOps 3%; CEO/Founder 3%.
- Reporting to Sales by size: SMB 58%, Mid 65%, Enterprise **77%**. Reporting to Marketing by size: SMB 30%, Mid 25%, Enterprise 18%.
- Duties SDR teams perform: Cold outbound **100%**; Event follow-up 86%; Inbound qualification 78%; Renewal/upsell assist 24%. **77%** of teams carry three or more core duties; average team carries about three. Renewal/upsell assist by size: SMB 5%, Mid 28%, Enterprise 31%.
- Team-lead layer: **67%** of teams have no team leads between manager and reps; 33% have a team-lead layer. By size: SMB 25% have team leads; Mid 28%; Enterprise 41%.

### 3.6 Operating — SDRLeader.com, 2026 SDR Org Structure Study, Operating (May 2026; n=190 SDR teams; report notes the community skews outbound-oriented)

- Who designs outreach sequences: Managers/leads **58%**; Reps themselves 19%; Enablement 11%; Marketing 11%.
- **77%** of teams design sequences in-house (managers or reps). "One team in the entire study outsources sequence design." In-house share by size: SMB 92%, Enterprise 62%. Managers design it: SMB 72%, Mid 58%, Enterprise 49%; reps themselves: SMB 20%, Mid 27%.
- SDR-specific enablement FTE: SMB **8%**, Mid 25%, Enterprise **51%**. SDR-specific ops FTE: SMB 10%, Mid 17%, Enterprise 42%. **35%** of SMB teams have no dedicated enablement at all, vs 10% at enterprise.
- Where teams work: fully remote — SMB 45%, Mid 42%, Enterprise 13%. Enterprise teams are **75% hybrid**. Required in-office days among hybrid teams: 1 day 3%; 2 days 26%; **3 days 63%**; 4 days 8%.

### 3.7 Capacity Planning — SDR Leaders Global Research × SV Academy, Q2 2026 (survey of 51 SDR leaders; 30 fully completed, 21 partial; closed-field bases n=30–34; 84% SDR Directors/Managers/VPs; company size $50M+ ARR 49%, $10–50M 31%, $1–10M 14%; industries SaaS 69%, Cyber Security 18%; team sizes 4–10 SDRs 49%, 11–25 22%, 26+ 16%, 1–3 14%; motions outbound-led 51%, balanced 39%, inbound-led 8%. The report itself calls the benchmark "indicative, not statistically representative")

Survey findings:
- Pipeline contribution (n=32): Expected SDR contribution — bottom quartile **40%**, median **61.5%**, top quartile 70%, mean 56.7%. Actually sourced — bottom quartile 39%, median **52.5%**, top quartile 70%, mean 52.3%. Mean gap 4.3pp; **47%** of teams source meaningfully less than their plan assumed; bottom-quartile gap 15+pp.
- Conversion chain (n=34): Meeting booked → SAL: bottom quartile 61%, median **70.5%**, top quartile 80%, mean 70.2%. SAL → SQL: 50% / **63.5%** / 80%, mean 61.4%. SQL → Closed Won: 10% / **15%** / 24%, mean 18.7%. Widest spread at SAL→SQL (30pp).
- Conversion by motion (medians): Meeting → SAL: outbound 72.5%, balanced 71%. SAL → SQL: outbound **57.5%**, balanced **68%**. SQL → Won: 15% both.
- Ramp (n=32): 1 month 3% (1/32); 2 months 16% (5/32); 3 months **50%** (16/32); 4 months 13% (4/32); 6 months 16% (5/32); 8+ months 3% (1/32). Median **3 months**; nearly 1 in 5 teams report 6+ months.
- Definition of full productivity (n=32): **47%** = 100% of full quota hit; **47%** = consistent meetings being booked; 6% = first closed-won deal sourced. (Differs from source 3's 65% full-quota figure — different cohort and question; see §5.)
- Ramp in the plan: **59%** of teams either don't account for ramp time in their pipeline target or only sometimes do; **38%** don't account for ramp at all.
- Target hit rate, last 12 months (n=30): Hit **50%** (15/30); Close (within 10%) 27% (8/30); Missed 23% (7/30).
- Model ownership (n=30): SDR Leader **57%** (17); RevOps 30% (9); Finance 7% (2); C-Level 7% (2). Median expected–actual gap by owner: SDR Leader 0.0pp (n=16); RevOps −1.5pp (n=8); C-Level +2.5pp (n=2); Finance **+14pp** (n=2) — small-n, directional.
- Where the model lives (n=29): Google Sheets **41%** (12/29); Excel 28% (8/29); BI tool 14% (4/29); Salesforce 10% (3/29); Other 7% (2/29). 69% in Sheets or Excel.
- Hiring lead time (n=32): React when needed **28%** (9/32); 0–1 month ahead 13% (4/32); 1–2 months 28% (9/32); 2–3 months 25% (8/32); 3+ months 6% (2/32). **41%** react or hire with under one month of lead time. Ashley Boone's operating standard (interview): begin serious capacity planning **6–9 months** before the new fiscal year.
- Revisit cadence (n=32): Quarterly **44%** (14); Annually 44% (14); Monthly 13% (4); Never once set 6% (2). **47%** revisit only annually or never.
- Downside scenarios (n=30): Never run them **53%** (16/30); Run as standard 30% (9/30); Sometimes 17% (5/30). Teams that run downside scenarios hit target at **67%** (n=9) vs **44%** (n=16) for those that don't.
- Hit rate by practice (Appendix A5): Tracks SDR pipeline separately — Yes 52% (n=23), No 33% (n=3). Attrition <10% — 58% (n=12); 10–25% — 56% (n=9); 25–40% — 50% (n=4); 40%+ — 0% (n=2). **77%** of teams (23/30) track SDR-sourced pipeline separately in their CRM.
- Attrition distribution (Chapter 8): **24%** of teams report 25–40%+ attrition; **38%** report <10% attrition.

Framework parameters (contributed by Blake Robinson — practitioner guidance, **not survey data**):
- Pipeline coverage multiple for 2026 planning: **3–5x** sourced pipeline to quota.
- Productivity anchor if under 12 months of clean data: **6–8 opps per ramped rep per month** for outbound. Segment anchors (median monthly opps, ramped): Strategic/Enterprise 2–4; Mid-market 5–8; SMB/Commercial 10–15; Inbound-blended 8–12.
- Ramp curve default: new hires produce **25%, 50%, 75%, then 100%** across months 1–4; a January hire delivers roughly 75% of a ramped rep's annual output.
- Attrition planning assumption: **20–25%** is typical (trailing 12-month voluntary + involuntary).
- Performance band: plan ~**70%** of reps at or near quota, ~20% under, ~10% over.
- Capacity loss (ramp + attrition + band): **20–30%** is a defensible starting point; sub-15% is not credible for most teams.
- Coverage ratios: SDR-to-AE ~**2:1** for outbound-heavy teams, closer to 1:1 where inbound is strong; manager span **1 manager per 6–8 SDRs**.
- Worked example (top-down): $30,000,000 new ARR target × 4x coverage = $120,000,000 sourced pipeline target; 45% SDR-sourced = $54,000,000; ÷ $45,000 blended ACV = 1,200 annual opps needed; median 7 monthly opps per ramped rep = 84/yr; 25% capacity loss → 63 effective opps/yr; headcount required **20 SDRs**; managers at 1:7 → **3 managers**.
- ROI math: fully-loaded SDR cost = average SDR base × **1.2**; overhead **20%** allocated G&A. Annual ARR Created = Monthly Opps × Win Rate × ACV × 12. LTV multiples by annual retention: <80% → 2× ARR; 80–85% → 3×; 85–90% → 4×; 90–95% → 5×; 95%+ → 6–8×. ROI tiers: <1x value destruction; 1–2x break-even/risky; 2–5x healthy; 5x+ elite. Payback: sub-12 months healthy; above 18 months "you need a story". Worked example: $1M program cost, $2.4M ARR created → ≈5 months payback.
- Case study (Ashley Boone, anonymised mid-market SaaS): scenario conversion rates modelled at **15% (conservative) / 20% (mid) / 30% (aggressive)**, anchored in the company's own historical EMEA conversion data.
- Conservative scenario rates (Chapter 8): bottom-quartile conversion — **61%** Meeting→SAL, **50%** SAL→SQL, **10%** SQL→Won. Aggressive growth scenario: plan exceeds target by **15–20%**.

---

## 4. Cross-check against EXO's existing public stat bank (Bridge Group 2025, as used in the articles)

| EXO public figure (Bridge Group 2025, n=351) | What these files say | Verdict |
|---|---|---|
| SDR ramp **3.0 months** | SDRLeader Ramp Study: median 3 months (56% say exactly 3). Capacity report: median 3 months (50% at 3 months). | **Agrees.** Three independent cuts land on 3 months. Safe to use side by side. |
| Attainment **60%** (lowest in study history) | No attainment figure in these files. Nearest: capacity report's 50% of *teams* hit their *pipeline contribution target* (27% close, 23% missed) — a team-level planning outcome, not individual quota attainment. | **No conflict, but not the same metric.** Do not present the 50% as corroboration of the 60%. |
| Quotas down **~40% since 2018** | No quota-size data in these files. | **No counterpart.** Neither supported nor contradicted here. |
| **40% median attrition** | SDRLeader Retention Study measures *movement out of the role*: modal band 11–20% of the team per year; 25% of teams moved 31%+; and 52% of movement is **promotions**, with resignations 12% and terminations 12% as biggest-source answers. Capacity report attrition brackets: 38% of teams report <10% attrition; 24% report 25–40%+. | **⚠ Direct tension.** No source in this set supports a 40% *median attrition* figure, and the Retention Study's whole framing is that most movement is promotion, not attrition. The Bridge Group figure measures a different population/definition, but quoting "40% median attrition" alongside these benchmarks will look contradictory. If both are used, the definitions must be separated explicitly. |
| **112 activities/day → 4.1 quality conversations** | SDRLeader Activity Study medians: 50 dials + 16 custom emails + 20 prospect adds = **86 tracked activities/day**; funnel maths implies **5 live connects/day** (50 × 10%). | **⚠ Definitional divergence.** Activity volume differs (112 vs 86) because the activity definitions differ — Bridge Group counts all logged activities/touches; SDRLeader counts dials, custom emails and adds only. Conversation volume is broadly comparable (4.1 quality conversations vs ~5 connects). Usable together only with the definitions named. |

Duplication note: the xlsx Benchmark Reference sheet duplicates sources 2–7 figure-for-figure (it is a digest of them), and the Executive Summary funnel table repeats the same medians/top-quartiles. Within this set there is one version of each number — no internal duplication conflicts except the flags in §5.

---

## 5. Source-integrity flags

1. **Xlsx cites no sources.** The framework file claims to be "Grounded in 2025/2026 Industry Benchmark Data" and its cheat sheet says figures were "extracted directly from SDR benchmark reports", but it names no publisher, report, date or sample size anywhere. The figures do in fact match the SDRLeader.com reports Nick supplied (sources 2–7) — but that provenance comes from this consolidation, not from the xlsx itself. Any client-facing use should cite the SDRLeader.com studies, not the spreadsheet.
2. **Probable transcription error — Messaging Ownership.** Benchmark Reference row 26 gives "Enablement (22%), External Agency (3%)". Source 7 (Operating) actually reports sequence design: Managers/leads 58%, Reps 19%, **Enablement 11%, Marketing 11%** — the xlsx's 22% appears to merge Enablement + Marketing, and its "External Agency (3%)" is unsupported: the Operating report states only **one team in the entire study** outsources sequence design. Use 58/19/11/11 and "effectively zero outsourcing".
3. **"Ramped" definition differs between the two study families.** SDRLeader Ramp Study (n=246): 65% define fully ramped as full quota. Capacity report (n=32): 47% full quota, 47% consistent meetings booked, 6% first closed-won. Different cohorts and samples — quote each with its source, never blended.
4. **Exec Summary gloss.** §1 describes the 53% AE-ratio figure as "(Named AEs)"; in source 5, 53% is the share running 2–3 AEs per SDR, while named-set coverage is a separate figure (59%). Minor conflation in the xlsx only.
5. **Capacity report sample is small by its own admission** — 51 leaders, per-field n=30–34, self-described as "indicative, not statistically representative"; several cuts (Finance/C-Level ownership, attrition 40%+ hit rate) rest on n=2. Its framework numbers (Blake Robinson) are practitioner guidance, not measurements, and are labelled as such in §3.7.
6. **Activity figures are self-reported.** Source 2 states its activity medians are "medians of what leaders report as their team averages, not numbers pulled from a dialer or CRM".
7. **Sample data in the framework.** The Individual Audit sheet's eight SDRs are placeholders (see §1c); the Executive Summary's sample organisation (8 SDRs, 1 manager, 20 AEs) is the framework's worked example, not a client.

---

*Consolidated 2 December 2026. Companion record: `claude-import-benchmarking-workspace-2026-11-24.md` (the conversation that built the workspace from these files).*
