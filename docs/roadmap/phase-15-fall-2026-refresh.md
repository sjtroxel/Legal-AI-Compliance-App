# Phase 15 — Fall 2026 refresh (corpus currency pass)

*Scope doc. Written just-in-time per the repo convention. Unlike Phases 0–14 this is a **maintenance
pass, not a build** — the deliverable is a corpus and a set of docs that are true as of late September
2026, and the expected code change is zero. Grounded in `docs/FALL_2026_REFRESH.md` (the handoff brief,
2026-09-20), `docs/CORPUS_TRACKER.md` §7, and `.claude/rules/corpus.md`. Name approved 2026-09-20.*

---

## 1. What it is

The corpus's landscape research dates from **2026-06-25** and the last triage pass from **2026-07-26**.
Two months of state legislative activity have not been looked at, and at least one effective date inside
the corpus lands during this window. This pass closes that gap and says so in the tracker.

It is deliberately bounded: a sweep, a triage, whatever ingest he blesses, a currency check on the 12
laws already held, and a record. It is not a broadening pass — §7.4 (deepen before broaden) and the
parked privacy cluster are unchanged by it.

**Timebox: roughly one week**, his framing on 2026-09-10. If it grows past that, cut scope rather than
extend — the cut order is in §6.

## 2. Where the repo stands (verified 2026-09-20)

- **12 law file pairs in `corpus/`**: `ca-ccpa-admt`, `ca-feha-ads`, `co-cpa`, `co-sb26-189`, `ct-ctdpa`,
  `ct-sb5-pa26-15`, `il-aivia`, `il-hb3773`, `nj-njac-13-16`, `nj-njdpa`, `nyc-ll144`, `tx-traiga`.
- Last landscape research **2026-06-25**; last triage **2026-07-26** (§7.8: 12 NEW, two genuinely new
  candidates, both Hawaii, both OUT, zero adds).
- `radar_summary.json` at the repo root is the **2026-07-12** run. It is a local artifact, not a running
  record; the 7/26 result lives only in §7.8.
- `.radar_store.json` is **absent locally** — it only ever lived in the Actions cache. Every local sweep
  re-surfaces already-triaged bills. Expected (§7.8), not a finding.
- The weekly radar cron is **disabled** in `.github/workflows/radar.yml` (`workflow_dispatch` retained).
  On-demand local runs are the posture.
- **Zero GitHub issues, open or closed.** The Phase 13 issue queue was never populated; triage has always
  run from `radar_summary.json` into §7 by hand. This pass does not change that.

## 3. Definition of done

1. **One radar sweep run**, with every surfaced candidate triaged IN / OUT / BORDERLINE via the
   `triage-radar-candidate` skill and recorded as a new dated `CORPUS_TRACKER.md` **§7.9**, in the style
   of §7.6–§7.8. Re-surfaced bills are dismissed **by reference** to their prior call, not re-argued.
2. **Any candidate he rules IN is ingested through the `add-a-jurisdiction` skill**, from primary
   statutory text, with the §7-B presentation and eval hand-updates done. **Zero adds is a legitimate
   outcome** and has been the outcome of every sweep so far.
3. **An effective-date currency pass over the 12 held laws.** Anything whose effective date has arrived
   or moved since June is stated correctly everywhere the repo states it (`.meta.yaml`, tracker rows, UI
   fallback copy, README). **CT SB 5's employment/AERDT tranche takes effect 2026-10-01** — inside this
   window, and the sharpest single item in the pass (see the section-range discrepancy in §7).
4. **`CORPUS_TRACKER.md`'s "Last landscape research" line updated** to this pass's date, with the §6
   sources section extended if new sources were consulted.
5. **`make test` and `make lint` green.** The eval suite runs only if something touched retrieval or the
   corpus (an ingest does; a date correction in a `.meta.yaml` may — re-run the loader and judge).
6. **Public surfaces verified or corrected** — README, landing page, UI fallback meta. **He writes any
   public-facing prose**; an agent may structure bullets or point at the stale lines.
7. **A short as-built note appended to this doc** (§8) and a Phase 15 row added to `ROADMAP.md` §6.

## 4. Explicitly out of scope

Unless he says otherwise, none of these is part of this pass:

- New jurisdictions in the **parked privacy-opt-out cluster** (§7.4, decision 2026-06-28).
- The **pgvector / backend swap** and any retrieval rework.
- The **benchmark-vs-frontier follow-up** (Phase 14's judged tier, deferred by spend gate).
- **Re-enabling the CI radar cron.** §7.8 records that the gate for it was met; doing it is a separate,
  one-line decision, not a refresh task.
- **Any new feature surface.** No code is expected to change in this pass except what an ingest requires.

> **AMENDED 2026-09-20, his decision.** The last bullet no longer holds. After the pass closed he
> expanded the scope to cover three items it had surfaced and deferred; they are specified in §9 and the
> DoD in §3 is extended by §9's own definition of done. Everything else above stands, including the
> parked privacy cluster, pgvector, the benchmark follow-up, and the CI cron.

## 5. The ordered moves

**Step 0 — this doc, approved.** Orientation is not approval; nothing below runs until he says so.

**Step 1 — the radar sweep.** Local, on demand, free. `OPENSTATES_API_KEY` is already in `.env`.
Redirect to a file; do **not** pipe through `tee`, which masked a crash once (phase-13 IMPLEMENTATION).
`RADAR_ACTION_SINCE` is what makes this a two-month catch-up rather than a re-run of the whole year:

```
RADAR_SOURCE=openstates RADAR_ACTION_SINCE=2026-07-01 python -m patchwork_assurance.core.agent.radar > radar_summary.json; echo "exit $?"
```

Exit 2 = the Open States daily quota is spent (free tier 250 req/day; a sweep costs ~85–150). Exit 0
with `total_errors` above zero still means read the errors. At most one sweep per day either way.

**Step 2 — triage**, each candidate through the skill against §7. Four leads from a single 2026-09-10 web
search are recorded in the brief §5 and are **unverified**: IL SB 315, WA HB 1170, WA HB 2225, GA SB 540.
Treat them as things the sweep should confirm, not as findings. GA SB 444 is already OUT at §7.6.

**Step 3 — ingest**, only for what he rules IN, via `add-a-jurisdiction`.

**Step 4 — currency pass** (DoD item 3), starting with CT SB 5's 2026-10-01 tranche.

**Step 5 — record and close:** §7.9, the tracker date line, test/lint/eval, public-surface check, the
§8 as-built note, the ROADMAP row.

## 6. Cut order, if the week runs out

Cut from the bottom up, and say in §8 what was cut: public-surface polish first, then any BORDERLINE
ingest, then the currency pass on laws whose dates have *not* moved. **Never cut** the recorded triage
(§7.9) or the tracker date line — an unrecorded sweep is worse than no sweep, because the next pass
re-chases the same bills.

## 7. Open items already in the repo — do not rediscover these

- **§7 rubric amendment, PENDING since §7.7:** §7 has no clause for how a memo should *disclose* an
  adjacent non-AI law a fact pattern triggers (IL BIPA for the AIVIA video-interview case, TX CUBI for
  Texas biometrics) without carrying the tech-neutral statute itself. The honest fix is a rubric
  amendment, not a corpus add. **In scope for this pass if he wants it; it is a §7 edit, nothing more.**
- **CT SB 5 section range — RESOLVED 2026-09-20, no defect.** The handoff brief says the 2026-10-01
  tranche is "Sec. 7-12"; `ct-sb5-pa26-15.meta.yaml` says "Sec. 7-14". The metadata is right. Sec. 13 and
  14 carry "(Effective October 1, 2026)" in their **body text** rather than their headings, because they
  amend existing statutes (§ 46a-60, § 46a-81c) in the "is repealed and the following is substituted"
  form. A heading-only reading misses them. Do not "correct" the metadata to 7-12.
- **CT SB 5 metadata gap, OPEN — Sec. 1 is missing from the 2026-10-01 row.** Sec. 1 (subscription-based
  AI provider disclosure) carries "(Effective October 1, 2026)" in its heading, and the metadata's
  2026-10-01 row lists only "Sec. 7-14, Sec. 15, Sec. 2". A one-line `.meta.yaml` fix, gated on him,
  followed by a loader re-run. Found 2026-09-20.
- **QA follow-up from §7.7 — ANSWERED 2026-09-20: it does not, and by its stated scope it is not meant
  to.** `tx-traiga.md` carries Subtitle D only (§§ 551.001–554.103), which is exactly what its
  `citation` field claims. Tex. Bus. & Com. Code § 503.001 sits in Chapter 503, outside that range, so
  the HB 149 amendment to it is not in the corpus. The file references § 503.001 once, inside
  § 552.054(c) ("A violation of Section 503.001 is a violation of this section"), and nowhere else.
  **Consequence:** a TX biometric/AI-training fact pattern can reach the cross-reference but cannot cite
  the amendment itself. That is the same hole as the PENDING §7 rubric amendment above, not a separate
  one — which is an argument for doing the amendment this pass.
- **Unchecked:** the xAI/DOJ suit targeted the **repealed** CO SB 24-205. Whether it continues against
  the enacted SB 26-189 (in corpus as `co-sb26-189`) was never checked. Litigation status is not a corpus
  trigger, but it would change how the law is hedged if it moved.

## 8. As-built

*Written as the pass closes. Step-by-step, newest last.*

### Step 1 — radar sweep (2026-09-20)

`RADAR_SOURCE=openstates RADAR_ACTION_SINCE=2026-07-01`, local, free, one run.
**Exit 0 — 6 NEW / 0 changed / 0 unchanged / 0 errors**, empty stderr. `radar_summary.json` overwritten
(the superseded 2026-07-12 artifact is not tracked by git and was not preserved in-tree; its result is
recorded at §7.8 either way). Runtime about five minutes at the 6.5s request pacing.

Three of the six are prior-batch re-surfaces, exactly as §7.8 predicts with no local `.radar_store.json`.
**Their earlier calls stand and are not re-argued:** GA SB 444 (OUT, §7.5/§7.6), HI HB 2137 and
HI SB 3001 (OUT, §7.8).

**Three genuinely new, all California, all signed. RECOMMENDATIONS ONLY — his call, nothing ruled:**

| Bill | Chaptered | What it does | Recommended | Driver |
|---|---|---|---|---|
| **AB 1405** — AI: auditors: registration | 2026-09-09, Ch. 178 | Government Operations Agency must stand up an **AI Auditor Registry** by 2029-01-01; from that date an unregistered person may not offer or conduct a "covered AI audit"; independence, objectivity and recordkeeping standards; public database; fees set by 2027-01-01 | **OUT**, with a note | §7.2.2 — regulates *auditors of AI*, not AI used in a decision about a person. Nobody's job, housing or credit turns on it. |
| **AB 1651** — State Bar of California: AI | 2026-08-22, Ch. 116 | Adds Bus. & Prof. Code § 6060.15 (the attorney-admission series) | **OUT** | §7.3 government-use / professional licensure. **Text not read** — call rests on title and code placement; say so if it is ever cited. |
| **AB 2504** — Community colleges: AI: pilot | 2026-09-18, Ch. 305 | Adds and repeals an Education Code article creating a community-college AI pilot program | **OUT** | §7.3 government program, no private duty structure. **Text not read.** |

**Why AB 1405 deserves the note rather than a silent OUT.** It is the first state regime for the AI-audit
profession, and the corpus holds two laws that *depend on* independent audits — NYC LL144's bias audit and
the CA FEHA ADS regulations. After 2029-01-01, a California business told "an independent bias audit is
required" also needs an auditor who is registered. That is a downstream compliance fact the memo cannot
currently reach, and it is the **third instance of the same structural gap** as IL BIPA and TX CUBI: an
adjacent law a fact pattern touches, which §7 has no clause for disclosing. Three instances is a stronger
argument for doing the PENDING §7 rubric amendment in this pass than any one of them was alone.

### Step 1b — supplementary web pass (2026-09-20)

Run at his instruction **alongside** the radar sweep, not instead of it: the radar is a title-match +
enacted-status filter over Open States and is precision-favoring by design, so it structurally cannot see
(a) a law whose title does not say "artificial intelligence" or (b) a bill that has passed the legislature
but is not yet signed. §7.6 set the precedent by cross-checking that batch against external trackers.

**Findings — ALL AWAITING HIS TRIAGE CALL. Nothing here has been ruled, and nothing has been ingested.**

The four leads the brief carried from 2026-09-10 all resolve OUT, and none is in the Aug–Sept window:

| Lead | Status found | Reading |
|---|---|---|
| IL SB 315 (AI Safety Measures Act) | Signed 2026-07-06 | §7.3 frontier-model safety — large frontier developers, catastrophic-risk frameworks, third-party audits. Same bucket as NY RAISE. |
| WA HB 1170 | Signed 2026-03-24 | §7.3 synthetic media / provenance — generative-AI content watermarking for covered providers. |
| WA HB 2225 | Signed 2026-03-24 | §7.3 chatbot / AI-companion disclosure. |
| GA SB 540 | Enacted 2026-05-11 | §7.3 chatbot / companion + child safety. |

**The find the radar could not have made — CA SB 947, the "No Robo Bosses Act of 2026."** Verified on
leginfo (official): passed the legislature 2026-08-31, **enrolled and presented to the Governor
2026-09-09, no gubernatorial action as of 2026-09-20**. It would bar employers from relying *solely* on
an automated decision system to discipline or terminate a worker, require human oversight and independent
verification where an ADS assists, ban predictive profiling of employees, and require plain-language
post-use notice. Effective 2027-07-01 if signed. Its 2025 predecessor, SB 7, was **vetoed** in October
2025 for overbreadth.

- On the merits it clears §7.2.1, §7.2.2 and §7.2.3 cleanly — AI-specific, employment, real duty
  structure — and §7.4 favors it, since California is already a covered jurisdiction.
- It fails **§7.2.4 (enacted)** today, and therefore cannot be ingested today.
- **The Governor's deadline is 2026-09-30**, ten days out. Either it becomes the most on-thesis addition
  available in months, or it dies like SB 7 did. This is a decision for him, not a call to make here.

**Other California bills enrolled and awaiting signature by 2026-09-30** (all read OUT on their face;
none verified against bill text): SB 1000 (AI Transparency Act amendment — §7.3 provenance), SB 903
(AI in mental-health services — §7.3 sector-specific healthcare), SB 813 (third-party AI safety
assessment bodies — §7.3 frontier/safety). SB 928 (CSU faculty of record must be persons) was signed
2026-08-27 as Chapter 149 and is not a consequential-decision duty.

**Rulemaking, not legislation — the real Aug–Sept movement on a law the corpus already holds.** The
Colorado Department of Law filed proposed ADMT rules implementing **SB 26-189** (and HB 26-1263) with the
Secretary of State on **2026-08-11**; priority comments closed 2026-09-04, interim revisions were due
2026-09-23, and the comment window runs to **2026-10-26** (coag.gov, official). The corpus hedges that AG
rulemaking is pending; that hedge is now *understated* rather than wrong — the rules exist in draft. Not a
corpus add (draft rules are not law), but a candidate wording update.

**Also surfaced, all failing the status floor or the thesis, recorded so they are not re-chased:** NY AI
Labor Information Act (S.8706B/A.9581B — passed June 2026, awaiting Hochul; an aggregate *reporting* duty,
not a decision duty about an individual), NJ S4279 (ADS disparate impact in lending/tenant screening —
introduced 2026-05-14 only; NJ already covered by 13:16), NY tenant-screening AI disclosure rules
(proposed), CO HB 26-1263 (chatbot safety — §7.3). TX AG stood up a Consumer AI Rights complaint portal
required by 2026-09-01; enforcement infrastructure, not a corpus change.

**August 2026 produced no enacted state law inside the thesis that this pass found.** The movement was
California's enrollment queue and Colorado's rulemaking.

### Steps 2-5 — triage, currency, record (2026-09-20)

**Step 2, triage — done. Zero corpus adds.** His calls, recorded in full at `CORPUS_TRACKER.md` §7.9:
all three new California bills OUT (AB 1405 with a note, AB 1651 and AB 2504 on title and code placement
without reading bill text), three re-surfaces dismissed by reference, the four 9/10 leads OUT, **CA SB 947
recorded as a WATCH ITEM with a 2026-09-30 trigger** rather than held open (his decision).

**Step 3, ingest — not reached.** Nothing was ruled IN, so no `add-a-jurisdiction` run and no
IMPLEMENTATION doc. That remains the correct trigger for writing one.

**Step 4, currency pass — done over all 12 laws.** Effective dates, statuses and staggered tranches were
read off every `.meta.yaml` and checked against today.

- **One defect found and fixed** (his approval, 2026-09-20): `ct-sb5-pa26-15.meta.yaml`'s 2026-10-01 row
  omitted Sec. 1. It now reads Sec. 1, Sec. 2, Sec. 7-14 and Sec. 15, and carries an inline note that
  Sec. 13-14 date from their body text rather than their headings, so the next reader does not "correct"
  it back. Loader re-run: **187 chunks**.
- **One dated trigger, not yet actionable.** `ct-sb5-pa26-15` is `status: enacted`, which is correct today
  because its employment core is not yet in force. **On 2026-10-01 that becomes `status: effective`** — the
  convention the other records follow (co-sb26-189 stays `enacted` on the same logic until 2027-01-01).
  Eleven days out at the time of writing. One-line change plus a loader re-run.
- **CT CTDPA's 2026-07-01 and 2026-08-01 tranches have both arrived** since the 2026-07-02 retrieval. The
  record already states them as dates rather than as future events, and a grep of `src/`, `ui/` and the
  README turned up no future-tense prose about any effective date anywhere. No change needed.
- **The other ten records are accurate as of 2026-09-20.** No date has moved.
- The `co-sb26-189` rulemaking hedge is *understated* rather than wrong now that Colorado's proposed rules
  are filed. **Offered and declined this pass** (his call). It stays open.

**Step 5, record and close — done.** `CORPUS_TRACKER.md` §7.9 (triage record), §7.10 (the rubric
amendment), the "Last landscape research" line moved to 2026-09-20, and a pointer to §7.10 added after
§7.3 so the rubric reads as one piece.

**Gates:** `make lint` clean (ruff check + format, 107 files). `make test` **513 passed, 8 deselected**
(the deselected are the live-API tier). The eval suite was **not** run: nothing touched retrieval or
statute text, and the only corpus change was a metadata `applies_to` string, which does not alter chunking
or embeddings. Loader re-run confirms 187 chunks, unchanged.

**Public surfaces verified, not rewritten** (DoD item 6, his prose): the README's `tests-513 passing` badge
and `corpus-12 laws · 7 jurisdictions` badge both match the repo as measured today, as do the "twelve laws
across seven jurisdictions" line and the Phase 14 "same twelve laws" claim. Nothing stale found.

### Findings recorded but NOT acted on

1. **`core/router.py` carries a stale two-law prompt.** `_AGENTIC_SYSTEM` says "US state AI-regulation
   statutes (Colorado SB 26-189, Connecticut SB 5)" and both tool schemas describe the jurisdiction
   parameter as "'Colorado' or 'Connecticut'" — a 2-law artifact in a 12-law, 7-jurisdiction corpus.
   **Not user-facing:** `agentic_route` is exercised only by `tests/test_router.py` and `tests/test_live.py`
   and is wired to no API or UI surface. Left alone because it is code behavior, not a refresh item. The fix
   is to describe the corpus generically and let `list_jurisdictions` supply the names, which is also what
   architecture invariant 2 wants.
2. **The §7.10 mechanism is unbuilt** — see below.

### Open decision — how §7.10 gets rendered

The rubric clause is adopted; nothing renders it. The obvious route, adding wording to the memo/chat
prompts, is **the wrong one**, and finding that out is what made the clause worth writing carefully.
`CHAT_SYSTEM` already forbids naming or characterizing any law not in the provided facts and excerpts and
forbids claiming what a jurisdiction has or has not enacted, on the stated grounds that training data goes
stale. A prompt-authored adjacent-law note is precisely that failure. The options, for him:

- **A — deterministic metadata (recommended).** Add an optional `related_laws` list to `LawMetadata`
  (name, citation, one-line relevance, `in_corpus: false`, `retrieved_on`), human-authored per held law,
  rendered by the system as a fixed labeled block the way the authoritative deadline list already is. Keeps
  the grounding guard intact, keeps the human gate, costs a model field plus a renderer plus tests. Three
  records would be authored to start: `il-aivia` -> BIPA, `tx-traiga` -> CUBI, and the CA pair -> AB 1405.
- **B — documentation only.** Leave §7.10 as a written boundary governing future triage, and build no
  mechanism. Zero code, and the memo stays silent on adjacent laws.
- **C — defer to a Phase 16.** Treat it as a feature, not a refresh item, and scope it separately.

Option A is real work and is **beyond what a maintenance pass was scoped for** (§4 says no code is expected
to change). It should not start without him saying so.


## 9. Scope expansion — three deferred items (added 2026-09-20, his decision)

The pass closed with three things recorded and not acted on. He expanded the scope to cover all three in
the same day rather than carry them. This section is the plan; the as-built follows in §8.

### 9.1 Render the §7.10 clause — option A, deterministic `related_laws` metadata

**Why option A and not prompt wording.** `CHAT_SYSTEM` and `MEMO_SYSTEM` forbid naming or characterizing
any law outside the provided facts and excerpts, and forbid claiming what a jurisdiction has or has not
enacted, because the model's training goes stale. A prompt-authored adjacent-law note *is* that failure.
The mechanism must therefore be deterministic and human-authored, exactly like the authoritative deadline
checklist, which is the existing precedent in `_apply_deterministic_overlays`.

**Shape:**
- `core/corpus/metadata.py` — a `RelatedLaw` model (name, citation, why, retrieved_on) and an optional
  `related_laws: list[RelatedLaw] = []` on `LawMetadata`. Optional and defaulted, so all 12 existing
  records keep validating and the change is additive.
- `core/contracts.py` — an `AdjacentLaw` shape and `adjacent_laws: list[AdjacentLaw] = []` on
  `ComplianceMemo`, defaulted for the same back-compat reason.
- `core/memo.py` — `_adjacent_laws(scope, laws_by_id)`, built only from **in-scope** laws, deduplicated
  across laws that share an adjacent law, sorted deterministically, and wired into
  `_apply_deterministic_overlays` beside `_deadlines`. Never touched by the LLM.
- `core/render.py` — a clearly labeled section stating these are **outside the corpus**, that the tool has
  not analyzed them, and that a licensed attorney should be consulted. Omitted entirely when empty.
- `core/prompts.py` — one clause in `MEMO_SYSTEM` mirroring the existing deadline clause: do not name or
  describe laws outside the excerpts, a separate system-added note covers them.
- `docs/SPEC_V1.md` §4 — the new field documented once, per the "defined here once and referenced" rule.
- Tests for: back-compat of a record with no `related_laws`, dedup across two laws, exclusion of
  out-of-scope laws, empty-section omission, and that the renderer labels the block as outside the corpus.

**Three records authored to start** (human-written, each with a citation and a retrieved-on date):
`il-aivia` -> IL BIPA (740 ILCS 14); `tx-traiga` -> TX CUBI (Tex. Bus. & Com. Code § 503.001);
`ca-feha-ads` and `ca-ccpa-admt` -> CA AB 1405. AB 1405 defines a "covered AI audit" as one assessing
controls "necessary for compliance with state law" and names no specific statute, so both California
records get it and the wording stays hedged.

### 9.2 Fix the stale two-law prompt in `core/router.py`

`_AGENTIC_SYSTEM` names "Colorado SB 26-189, Connecticut SB 5" and both tool schemas describe the
jurisdiction parameter as "'Colorado' or 'Connecticut'". The corpus is 12 laws across 7 jurisdictions.
Rewrite generically — describe the corpus as US state AI-regulation statutes without enumerating, and let
`list_jurisdictions` / the retrieval filter supply the names. This is what architecture invariant 2 wants
anyway. `agentic_route` is wired to no surface, so nothing user-facing changes.

### 9.3 Update the Colorado rulemaking hedge

The `co-sb26-189` tracker row (§2) says substantive obligations start 2027-01-01 and notes AG enforcement,
but nothing records that the rulemaking has actually begun. Add the filed date, the comment window, and
the official source, marked clearly as **draft rules, not law**. `LawMetadata` has no free-text notes
field and `effective_dates.applies_to` describes what takes effect rather than regulatory status, so the
tracker row is the correct and only home. No statute text changes.

### Definition of done for §9

1. `make lint` and `make test` green, with new tests covering 9.1.
2. All 12 corpus records still validate; loader re-run clean.
3. `docs/SPEC_V1.md` §4 documents `related_laws`; no contract defined in two places.
4. The adjacent-law block renders for a memo whose in-scope set includes an annotated law, and is absent
   otherwise.
5. No model-authored adjacent-law content anywhere; the grounding guard is unchanged.
6. §8 records what was built, and anything that turned out differently than planned here.

### §9 as-built (2026-09-20)

All three landed the same day. One correction to the record: he read the Colorado item as blocked until
2026-10-01. It was not — **9.3 records rulemaking that already happened** (proposed rules filed
2026-08-11). The thing that cannot move before 2026-10-01 is the **Connecticut** `status` flip, which was
never part of the three and remains a dated trigger in §8.

**9.1 — built as planned, option A.**

- `core/corpus/metadata.py`: `RelatedLaw` (name, citation, why, retrieved_on) + optional
  `related_laws` on `LawMetadata`. All 12 records validate; the 8 without the field are untouched.
- `core/contracts.py`: `AdjacentLaw` (name, citation, why, triggered_by) + `adjacent_laws` on
  `ComplianceMemo`, both defaulted.
- `core/memo.py`: `_adjacent_laws()` beside `_deadlines()`, wired into `_apply_deterministic_overlays`,
  so single-call and multi-agent pipelines stay byte-identical. In-scope only, deduplicated on citation,
  sorted. `getattr`-guarded for `model_construct` fixtures, matching the `retrieved_on` precedent.
- `core/render.py`: section **V. Adjacent Laws Not Covered Here**, appended after Next Steps so the
  existing I-IV numbering is untouched. Omitted entirely when empty. Its lede states the laws are not in
  the corpus, have not been analyzed, and that applicability is a question for a licensed attorney.
- `core/prompts.py`: one `MEMO_SYSTEM` clause mirroring the deadline clause — do not name, cite or
  describe any law outside the excerpts, including adjacent ones; a human-authored note covers them.
- `docs/SPEC_V1.md`: `related_laws` in the §4 table, `AdjacentLaw` and `adjacent_laws` in the §8 contract
  block. Defined once, referenced elsewhere.
- Four records authored: `il-aivia` -> BIPA, `tx-traiga` -> CUBI, `ca-feha-ads` and `ca-ccpa-admt` ->
  AB 1405. Each is a subject-matter pointer, not a statement of what the adjacent law requires.
- Verified end to end against the **real corpus**, not only fixtures: an Illinois + California hiring
  situation raises BIPA once (from AIVIA) and AB 1405 once (credited to both California regimes), and
  the rendered block carries its outside-the-corpus framing. A Texas-free situation raises no CUBI.

**9.2 — done.** `_AGENTIC_SYSTEM` no longer enumerates laws and now tells the model not to assume which
laws the corpus holds or to name one the tools have not returned. Both tool schemas describe the
jurisdiction filter generically, with a spelling example rather than a closed set. Nothing user-facing
changed, since `agentic_route` is still wired to no surface.

**9.3 — done.** The `co-sb26-189` row in `CORPUS_TRACKER.md` §2 now records the filed date, the comment
window, the official source, and that these are draft rules rather than law, with a re-check pointer at
the close of the comment window.

**Gates:** `make lint` clean. `make test` **520 passed, 8 deselected** (513 before; +7). Loader re-run:
187 chunks, unchanged, confirming the new metadata field does not alter chunking or embeddings. The eval
suite was still not run, for the same reason as in §8: no statute text and no retrieval path changed.

**One public-surface correction.** The README's test count is a measured fact rather than prose, and the
new tests made it stale on two surfaces at once: the badge (`tests-513 passing`) and the stack line
("(513 tests)"). Both now read 520. No prose was rewritten.

**Not done, deliberately:** the `ct-sb5-pa26-15` status flip (blocked until 2026-10-01) and the four
tests' worth of adjacent-law records beyond the initial four. Adding a record is a metadata edit with no
code change, which was the point of the design.

### CI failure after the §9 commit — diagnosed and fixed (2026-09-20)

The push of the §9 work failed CI (run `35528418217`): **10 failures, all in `tests/test_ui_pages.py`**,
none in code this pass touched. 509 passed, 1 skipped.

**Cause: an unpinned dependency, not the change.** `pyproject.toml` lists `streamlit` with no version.
The local `.venv` holds **1.58.0**; CI resolved **1.64.0** on its fresh install. `AppTest.from_file()`
changed how it resolves a **relative** path between those versions — against the working directory up to
1.58, against the **calling file's directory** from 1.64 — so every `from_file("src/patchwork_assurance/
ui/...")` in that module became `tests/src/patchwork_assurance/ui/...` and raised `FileNotFoundError`.
Latent since whenever 1.64 shipped; it surfaced now only because CI fires on
`paths: [pyproject.toml, src/**, tests/**, eval/**]` and this was the first push in a while to touch them.

**Fix:** the three page paths are now absolute, anchored at the repo root via
`Path(__file__).resolve().parents[1]`. An absolute path is used as-is on every streamlit version, so the
resolution change cannot reach these tests again. No production code changed.

**Verified against the version that broke it, not by reasoning about it.** A throwaway venv with
`streamlit==1.64.0` and the package installed from `pyproject.toml`: `tests/test_ui_pages.py` 10/10, the
full suite **520 passed / 8 deselected**, `ruff check` and `ruff format --check` both clean — the exact
three commands CI runs.

**Process lesson, recorded because it cost a red build:** `make lint` + `make test` pass against the
*local* environment. CI resolves dependencies fresh, so a green local run is not evidence of a green CI
run whenever a dependency is unpinned. Simulate the fresh install before saying a commit is safe.

**Open, his call:** pin `streamlit` in `pyproject.toml` the way `ruff==0.15.17` was pinned so CI and local
agree. The fix above makes these tests version-proof on their own, so this is hardening against the *next*
drift, not a requirement for this one.
