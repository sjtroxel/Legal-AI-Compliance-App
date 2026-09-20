# Rule: Corpus (Seam 1)

Canonical detail: `docs/SPEC_V1.md` §2–6 and `docs/roadmap/phase-1-corpus.md`. This is the short list
of hard rules.

- **Never hardcode a statute.** No statute filenames, jurisdictions, or `if colorado:` branches in
  code. Every law is two files in `corpus/`: a cleaned `<law_id>.md` and a `<law_id>.meta.yaml`. The
  loader globs the folder. Adding a law = adding a file pair, zero code change.
- **Statute text comes from the official source, never an LLM.** An LLM may help *clean* formatting; it
  must never *author* or paraphrase statutory text. Record `source_url` + `retrieved_on`. A compliance
  tool grounded in hallucinated statute is worse than useless.
- **Metadata validates or fails loudly.** Every `.meta.yaml` validates against the `LawMetadata`
  Pydantic model (SPEC §4). Malformed/incomplete records raise at load time.
- **Two metadata layers.** The rich `.meta.yaml` (lists, staggered dates) is the source of truth; the
  loader *flattens* it into Chroma-safe scalar chunk metadata, turning `scope_domains` into per-domain
  booleans (`scope_employment=true`) for filtering (SPEC §6).
- **Every law uses its own operative term — never harmonize them.** The corpus is 12 laws across 7
  jurisdictions, and the differences are the product. Colorado SB 26-189 = "materially influence"
  (ADMT, a "non-de minimis factor"); Connecticut SB 5 = "substantial factor" (AERDT). Texas TRAIGA is
  **intent**-based where NJ and IL are **effect**-based. The consumer-privacy profiling opt-outs
  (CO CPA, CT CTDPA, NJ DPA, CA CCPA ADMT) are a separate cluster from the employment laws and are
  never merged with them. CLAUDE.md's opening paragraph is the full list. Verified against primary text
  2026-06-17 (SPEC §9); this line generalized 2026-09-20, when it still said "the two laws".
- **Adjacent laws are pointers, never corpus entries** (tracker §7.10, added 2026-09-20). A tech-neutral
  or off-thesis law a fact pattern triggers — IL BIPA, TX CUBI, CA AB 1405 — stays OUT under §7.2, and is
  recorded instead as a human-authored `related_laws` entry on the held law it rides with. It renders
  through a deterministic overlay as a labeled pointer, never as model prose, and never states what the
  adjacent law requires. Adding one is a metadata edit with no code change.
