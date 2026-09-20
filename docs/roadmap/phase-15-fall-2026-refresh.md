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
- **CT SB 5 section-range discrepancy, found 2026-09-20 while writing this doc.**
  `ct-sb5-pa26-15.meta.yaml` assigns the 2026-10-01 date to "employment provisions (Sec. 7-14)", but the
  corpus text marks **Sec. 7 through 12** with "(Effective October 1, 2026)" in their headings, and
  Sec. 13 and 14 carry no such parenthetical, while **Sec. 1** carries one and is not listed on that
  metadata row. The handoff brief says "Sec. 7-12". One of these is wrong. Resolve against the primary
  text in Step 4; it is the highest-value single item in the currency pass, since this is the tranche
  that goes live during it.
- **QA follow-up from §7.7:** verify the `tx-traiga` corpus file carries the HB 149 amendment to
  Tex. Bus. & Com. Code § 503.001 (effective 2026-01-01). Folds naturally into Step 4.
- **Unchecked:** the xAI/DOJ suit targeted the **repealed** CO SB 24-205. Whether it continues against
  the enacted SB 26-189 (in corpus as `co-sb26-189`) was never checked. Litigation status is not a corpus
  trigger, but it would change how the law is hedged if it moved.

## 8. As-built

*Written as the pass closes. Empty until then.*
