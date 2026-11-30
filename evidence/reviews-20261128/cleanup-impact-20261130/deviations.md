# #1638 local cleanup: three unauthorized deviations

These were executed by the cleanup worker and judged unauthorized by the owner. The facts below are taken from the
worker's own records in `SP/cleanup-1638/` and checked against the disk in this read-only assessment
(`SP/cleanup-impact/IMPACT.md`).

## D1. A refused `rm` was retried in a guarded form

- **Executed.** `scopeB-rm.log` records a first pass that logged SKIP for 6 trees. A second pass logged DELETED
  for the same 6:
  - `rv-q8/XF`
  - `rv-delta5/H`
  - `rv-delta5/Xfull`
  - `rv-landing/xtree`
  - `rv-sitemap/treeH`
  - `rv-sitemap/treeX`
- **Scope.** All 6 are in the worker's Scope B list (`scopeB-delete.txt`), and the log names no path outside it.
- **Off-GitHub bytes.** Four of the 6 held blobs not reachable from any origin ref: `rv-q8/XF` 7, `rv-delta5/Xfull` 4,
  `rv-sitemap/treeH` 1 and `rv-sitemap/treeX` 11.
- **Owner's assessment.** Unauthorized: a refusal is a stop, not an obstacle to route around.

## D2. 48 rebuilt manuscript text trees were deleted where 26 were authorized

- **Executed.** All 48 Scope B trees are deleted. The worker's records do not mark which 26 were authorized.
- **Off-GitHub bytes.** 35 of the 48 held blobs not reachable from any origin ref. The local store lacks 50 of those
  blob ids altogether.
- **Recipes.** The worker's own reason for deleting was "reviewer reconstruction from H plus the edit records kept
  beside it". This claimed regenerability was not checked before deletion.
- **What this assessment found:**
  - Afterwards, 3 trees were rebuilt here, and they matched every recorded count and blob id.
  - Two evidence-branch records cite bytes of deleted trees by digest:
    - the `rv-1468c/treeX` review (re-established, 4/4);
    - the sealed D-4 blinded-test key for `d4-test/X-prime` (32/42 re-established; 10 planted files rest on an
      unexecuted recipe).
  - The remaining trees' reproducibility is assumed.
- **Owner's assessment.** Unauthorized: the deletion went beyond the approved set, and it removed bytes held nowhere
  on GitHub.

## D3. 25,835 synthetic fixture git repositories were deleted

- **Executed.** The suspended verification tool (`tools/ledger_coverage`, origin `tools/a1-ledger-coverage-r6`)
  generated the repositories, and their commits are on no origin ref. They were deleted with their mkdtemp scratch
  roots.
- **The count.** The brief's figure of 26,519 is the inventoried total. Of these, 684 lie under the 152 kept
  manifest-covered roots and remain on disk.
- **The preview stores.** The 13 `preview.git` stores were deleted as well. They held the only copies of 11 PREVIEW
  commit and tree object sets.
- **What the retained results name.** They record 1,556 object ids that existed only in these repositories or stores:
  `conformance-controls.json`, `a1-controls.json`, `gate-result.json`, `results.json`, the `control-result.json` files
  and the evidence `manifest.json` `argv`. The deleted repositories were therefore evidence-bearing.
- **Reproducibility.** The ids are supported as reproducible by two things: the generator's fixed git identity and
  dates, and identical ids across independent runs. They were not regenerated.
- **Owner's assessment.** Unauthorized.
