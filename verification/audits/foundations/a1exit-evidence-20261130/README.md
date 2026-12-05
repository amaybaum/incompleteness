# Evidence for the A1 retirement, landed from the review branch

This directory holds, byte for byte, the review and verification records that the A1 retirement plan (`verification/audits/foundations/a1exit-deletion-20261121/PREREG.md`, frozen at F = `f0fc684e19319f1ed8a725c84d2d7cc415f97fbd`) and its execution record cite as support from the branch `tools/a1-evidence-reviews-20261128`. AGENTS.md §A.42 item 8 requires such support to be on `main` no later than the records that cite it. Owner decision G-1 (#1477 comment 7268535727) directs that it land here before the retirement's landing merge.

The set is:
- the references that §32.8 classifies as support off `main` (its rows on the H-slope classification, the adjudication of `4620565c`, the reviews of the Q7, Q8, Q10–Q11 and Q14 corrections, the structural-silence sweep, and the delta reviews, item 2 (ii) classifications and mechanical verification of `47ab8c0d` and `d2c8d803`);
- the records the execution record relies on: the final scientific review of the 477-record edit list, the pre-freeze gate evidence at the frozen plan head, the trial evidence and the G3 readiness assessment;
- the D11 Lean signature review and the landing review.

`MANIFEST.json` lists every file with its source commit and source path on that branch, its git blob id, its sha256 and size, its path here and the reason it is included. Each path here is the source path with the prefix `evidence/reviews-20261128/` replaced by this directory. The blob ids are those of the cited commits; every file is unchanged at the branch head `52938705d17c8709b4141d0c2bc1a1b0111643aa`.

Local paths in the copied records were replaced by placeholders before they were first committed to the branch; the branch's own index records each original's and copy's sha256.
