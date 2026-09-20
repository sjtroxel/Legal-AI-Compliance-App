# Fall 2026 refresh — handoff brief (SUPERSEDED)

> **THE REFRESH IS DONE — Phase 15 ran and closed on 2026-09-20, the same day this brief was written.**
> This file is kept as the record of what the pass started from. It is **no longer the plan**, and its
> section 3 definition of done was superseded by the one he approved.
>
> **Read instead:** `docs/roadmap/phase-15-fall-2026-refresh.md` (the scope doc, its §8/§9 as-built, and
> the open decisions), then `docs/CORPUS_TRACKER.md` **§7.9** (the triage record) and **§7.10** (the
> adopted rubric amendment).
>
> **Outcome in one line: zero corpus adds.** No enacted state law inside the thesis in the Aug-Sept
> window. Two live threads carried forward, both in the scope doc: **CA SB 947** awaiting the Governor
> by **2026-09-30**, and the **CT SB 5 status flip on 2026-10-01**.
>
> **Two things in this brief are wrong and were corrected during the pass.** Its §2 says the 2026-10-01
> CT tranche is "Sec. 7-12"; it is **Sec. 7-14** (Sec. 13-14 carry the date in their body text, not
> their headings). Its §5 lists four leads as untriaged; **all four are now OUT** at §7.9.

Written 2026-09-20 from `job-search-headquarters`, **before any refresh work began**, so that a cold
session in this repo starts from the repo's own machinery instead of re-deriving it. Everything in
section 2 was verified against this repo on 2026-09-20; everything in section 3 is a **proposal he has
not approved yet**.

This file is working prose drafted by Claude, not his writing. It is an internal planning note; nothing
in it should be copied onto a public surface (README, landing page, post) in this form.

## START HERE

1. **Read this file, then `docs/CORPUS_TRACKER.md` §7 (the in/out rubric) and `.claude/rules/corpus.md`.**
   §7 is canonical for scope and has been refined four times (§7.5 through §7.8). Do not paraphrase it
   from memory.
2. **Nothing is approved.** Phases 0–14 are complete and the repo convention (CLAUDE.md, "Where to
   look") is that a scope doc exists and is approved *before* code. The first deliverable of this pass is
   therefore a written scope doc plus a definition of done, not an ingest.
3. **The first move is the existing radar sweep, not a fresh web search.** Section 4 has the command.
4. **He gates every corpus change and he runs every git command.** Provide the command; never run
   `git commit` or `git push`.
5. The two project skills do most of the work: `triage-radar-candidate` (scope call on a surfaced bill)
   and `add-a-jurisdiction` (the *whole* ingest job, including the presentation and eval hand-updates
   that are not automatic). Use them rather than improvising the steps.

## 1. The job

Bring the corpus and the docs that describe it current to late September 2026. The corpus's landscape
research dates from **2026-06-25** and the last triage pass from **2026-07-26**, so the gap to close is
roughly August and September 2026, plus an effective-date currency pass on laws already held.

He named this on 2026-09-10 as a roughly one-week reopening, to run after Musical Mycelium finished.
Musical Mycelium shipped `v1.1` on 2026-09-18, so the sequencing condition is met.

## 2. Where this repo actually stands (verified 2026-09-20)

- **12 law files in `corpus/`** (12 `.md` + `.meta.yaml` pairs): `ca-ccpa-admt`, `ca-feha-ads`, `co-cpa`,
  `co-sb26-189`, `ct-ctdpa`, `ct-sb5-pa26-15`, `il-aivia`, `il-hb3773`, `nj-njac-13-16`, `nj-njdpa`,
  `nyc-ll144`, `tx-traiga`.
- **Last landscape research pass: 2026-06-25** (`CORPUS_TRACKER.md` header).
- **Last triage pass: 2026-07-26** (§7.8, the second Open States sweep: 12 NEW, two genuinely new
  candidates, both Hawaii, both triaged OUT, zero corpus adds).
- **`radar_summary.json` at the repo root is from the 2026-07-12 run** (13 NEW). The 7/26 sweep's result
  lives only in §7.8. The file is a local artifact, not a running record.
- **`.radar_store.json` does not exist locally.** Every local sweep therefore re-surfaces bills triaged in
  earlier sweeps. That is expected behavior (§7.8), not a bug, and it is why §7.6/§7.7/§7.8 record every
  OUT call by name.
- **The weekly radar cron is disabled** in `.github/workflows/radar.yml` (commented out 2026-07-13,
  `workflow_dispatch` retained). The posture is on-demand local runs. Re-enabling is a live option that
  §7.8 says was gated on a clean sweep, which it got.
- **The repo has no GitHub issues at all** — `gh issue list --state all` returned empty on 2026-09-20. The
  triage queue the Phase 13 design imagined was never populated; triage has always run from
  `radar_summary.json` into `CORPUS_TRACKER.md` §7 by hand.
- **Deployment state was not checked.** `make pause` / `make resume` and `docs/RAILWAY_COST.md` govern it;
  confirm with him whether the Railway services are up before planning any deploy step.

## 3. Definition of done — PROPOSED, his to set

His own instruction on 2026-09-10 was to write a definition of done before starting so the week does not
grow. This is a starting draft to argue with, not a decision:

1. One radar sweep run, with every surfaced candidate triaged to IN / OUT / BORDERLINE and recorded as a
   new dated `CORPUS_TRACKER.md` §7.x subsection, in the style of §7.6 through §7.8.
2. Any candidate he rules IN is ingested through the `add-a-jurisdiction` skill, from primary statutory
   text, with the full §7-B presentation and eval hand-updates done. **Zero adds is a legitimate
   outcome** and has been the outcome of every sweep so far.
3. An effective-date currency pass over the 12 held laws: anything whose effective date has arrived or
   moved since June is stated correctly wherever the repo states it. CT SB 5 Sec. 7-12 takes effect
   **2026-10-01**, which is inside this window and is the sharpest item.
4. `CORPUS_TRACKER.md`'s "Last landscape research" line updated to this pass's date.
5. `make test` and `make lint` green; the eval suite run if anything touched retrieval or the corpus.
6. Public surfaces (README, landing page, UI fallback copy) either verified accurate or corrected. **He
   writes any public-facing prose.**
7. Explicitly out of scope, unless he says otherwise: new jurisdictions in the parked privacy cluster
   (§7.4 deepen-before-broaden), the pgvector backend, the benchmark-vs-frontier follow-up, and
   re-enabling the CI cron.

## 4. The ordered first moves

**Step 0 — scope doc.** Write `docs/roadmap/phase-15-fall-2026-refresh.md` (name is a suggestion; phases
0–14 are complete) carrying the agreed definition of done. He approves it before anything else runs.

**Step 1 — the radar sweep.** Local, on demand, free. `OPENSTATES_API_KEY` is already in `.env`.
Redirect to a file; do not pipe through `tee`, which masked a crash once (phase-13 IMPLEMENTATION, the
`| tee` note). `RADAR_ACTION_SINCE` narrows the window, which is what makes this a two-month catch-up
rather than a re-run of the whole year:

```
RADAR_SOURCE=openstates RADAR_ACTION_SINCE=2026-07-01 python -m patchwork_assurance.core.agent.radar > radar_summary.json; echo "exit $?"
```

Exit 2 means the Open States daily quota is spent (free tier is 250 requests/day, a sweep costs roughly
85 to 150). Exit 0 with `total_errors` above zero still means read the errors.

**Step 2 — triage.** Run each candidate through the `triage-radar-candidate` skill against §7. Expect
most to re-surface from §7.6 through §7.8; those calls stand and should be dismissed by reference, not
re-argued.

**Step 3 — ingest, only for what he rules IN**, via the `add-a-jurisdiction` skill.

**Step 4 — currency pass** (item 3 above).

**Step 5 — record and close:** the new §7.x subsection, the tracker date line, test/lint/eval, and a
short as-built note in the scope doc.

## 5. Open items already recorded in the repo — do not rediscover these

- **§7 rubric amendment, marked PENDING in §7.7:** §7 has no clause for how a memo should *disclose* an
  adjacent non-AI law that a fact pattern triggers (IL BIPA for the AIVIA video-interview case, TX CUBI
  for Texas biometrics) without carrying the tech-neutral statute itself. The honest fix is a rubric
  amendment, not a corpus add. Still pending as of 2026-09-20.
- **QA follow-up from §7.7:** verify the `tx-traiga` corpus file carries the HB 149 amendment to
  Tex. Bus. & Com. Code § 503.001 (effective 2026-01-01).
- **Untriaged candidates from a single quick web search on 2026-09-10, scope NOT verified:** Illinois
  SB 315 (AI Safety Measures Act, reported signed 2026-07-06), Washington HB 1170 and HB 2225, Georgia
  SB 540. A mid-year report counted 84 AI-related laws enacted across 27 states in 2026, with the trend
  running to chatbot and child-safety rules, which §7.3 puts out of scope. Treat these as leads to
  confirm with the sweep, not as findings. Georgia SB 444 is already OUT at §7.6.
- **Unchecked:** the xAI/DOJ suit targeted the repealed Colorado SB 24-205. Whether it continues against
  the enacted SB 26-189, which *is* in the corpus as `co-sb26-189`, was never checked.

## 6. Traps

- **Never harmonize operative terms.** CO "materially influence" is not CT "substantial factor" is not
  TX's intent test is not IL/NJ effect-based is not the privacy profiling opt-out. This is a hard rule in
  `.claude/rules/corpus.md` and it is the thing an LLM does wrong by default.
- **Statute text comes from the official primary source.** An LLM may clean formatting; it may never
  author or paraphrase statutory language. Some official statute PDFs are image scans with corrupt text
  layers and must be re-OCR'd, not text-extracted.
- **Adding a law is not just dropping a file pair.** The presentation and eval layer is manual —
  `phase-9-monitoring-agent-IMPLEMENTATION.md` §7 is authoritative, and the `add-a-jurisdiction` skill
  walks it.
- **Recorded numbers are not measured numbers.** Any count in this file or in the tracker is a record;
  re-run the thing if the claim is load-bearing.
- The Open States key handling is settled. Do not reopen it.

## 7. What this pass is not

Not a new phase of product work, not a re-launch, and not a public post. The launch is done and the
archive is closed. If an idea for a follow-up build surfaces during this pass, it belongs in
`job-search-headquarters/next/NEXT_PROJECT_SHAPE.md`, which is the running record for that, not here.
