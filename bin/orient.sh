#!/usr/bin/env bash
# Session orientation for Patchwork Assurance. Prints, in one shot, the state a fresh
# session would otherwise rebuild by hand: git position, the START HERE block of the
# active handoff brief, the corpus/radar state, the phase-doc convention, and the memory
# pointers. Reads only, writes nothing, makes no network calls. Safe to run any time.
#
# The global /orient skill delegates to `make orient` when a repo defines one, so this
# script is what a cold session sees in this repo.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1

MEM="$HOME/.claude/projects/-home-sjtroxel-job-search-headquarters/memory"
BRIEF="docs/FALL_2026_REFRESH.md"

echo "=============================================================="
echo " ORIENT  $(date '+%A %Y-%m-%d %H:%M %Z')  patchwork-assurance  branch $(git rev-parse --abbrev-ref HEAD)"
echo "=============================================================="

echo
echo "## Git"
git log --oneline -8
echo
echo "  push state (left=origin ahead, right=local ahead):"
echo -n "  "
git rev-list --left-right --count origin/main...main 2>/dev/null || echo "(no origin/main tracking branch)"
echo "  tags: $(git tag --sort=-creatordate 2>/dev/null | head -3 | tr '\n' ' ')"
echo
echo "  working tree:"
if [ -z "$(git status --short)" ]; then echo "    clean"; else git status --short | sed 's/^/    /'; fi

echo
if [ -f "$BRIEF" ]; then
  echo "## Active handoff brief: $BRIEF  (READ THE WHOLE FILE, this is only its opening)"
  echo
  awk '/^## START HERE/{n=1} /^## 1\./{exit} n{print}' "$BRIEF" | sed 's/^/  /'
else
  echo "## No handoff brief at $BRIEF -- fall back to docs/ROADMAP.md and docs/CORPUS_TRACKER.md"
fi

echo
echo "## Corpus and radar state"
echo "  law files in corpus/ (counted now): $(ls corpus/*.meta.yaml 2>/dev/null | wc -l)"
echo "  $(grep -m1 'Last landscape research' docs/CORPUS_TRACKER.md | sed 's/^- \*\*//;s/\*\*//')"
echo "  newest triage subsection: $(grep -oE '^### 7\.[0-9]+ [^(]*\([0-9]{4}-[0-9]{2}-[0-9]{2}\)?' docs/CORPUS_TRACKER.md | tail -1)"
if [ -f radar_summary.json ]; then
  echo "  radar_summary.json: last written $(date -r radar_summary.json '+%Y-%m-%d'), total_new=$(grep -m1 '"total_new"' radar_summary.json | tr -dc '0-9')"
fi
if [ -f .radar_store.json ]; then
  echo "  .radar_store.json: present"
else
  echo "  .radar_store.json: ABSENT -- a local sweep has no memory of prior sweeps, so"
  echo "    already-triaged bills re-surface. Expected (tracker 7.8), not a finding."
fi
if grep -qE '^\s*schedule:' .github/workflows/radar.yml 2>/dev/null; then
  echo "  radar cron: ENABLED in .github/workflows/radar.yml"
else
  echo "  radar cron: disabled in .github/workflows/radar.yml (workflow_dispatch only; local on-demand is the posture)"
fi
echo "  GitHub issue queue: not checked here -- run 'gh issue list --state all' (was empty 2026-09-20)"
echo "  deployment state: not checked here -- 'make pause' / 'make resume', docs/RAILWAY_COST.md"

echo
echo "## Phase convention"
echo "  newest phase doc on disk: $(ls docs/roadmap/phase-*-IMPLEMENTATION.md 2>/dev/null | sed -E 's/.*phase-([0-9.]+)-.*/\1 &/' | sort -k1,1 -rV | head -1 | cut -d' ' -f2-)"
echo "  Phases 0-14 are complete. A scope doc is written and APPROVED before code"
echo "  (CLAUDE.md, 'Where to look'). Orientation is not approval."

echo
echo "## Memory"
echo "  Patchwork's own index: $MEM/INDEX-patchwork.md  -- READ IT"
if [ -f "$MEM/INDEX-patchwork.md" ]; then
  echo
  awk '/^## State/{n=1} /^## Architecture/{exit} n{print}' "$MEM/INDEX-patchwork.md" | head -12 | sed 's/^/  /'
fi
echo
echo "  NOTE: the router at $MEM/MEMORY.md has a 'Current focus' block, but it is about"
echo "  MUSICAL MYCELIUM, not this repo. Do not read it as Patchwork state."

echo
echo "## Rules and skills in force"
ls .claude/rules/ 2>/dev/null | sed 's|^|  .claude/rules/|'
ls .claude/skills/ 2>/dev/null | sed 's|^|  .claude/skills/|'
ls .claude/commands/ 2>/dev/null | sed 's|^|  .claude/commands/|'

echo
echo "=============================================================="
echo " He runs git commit and git push, never you. He gates every"
echo " corpus change. Round down on every count. Verify against the"
echo " repo, not against this dump."
echo "=============================================================="
