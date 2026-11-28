# Superseded tool-acceptance runs of the reconstructed fixture (run1, run2)

Reconstructed evidence of 2026-11-28 for PR #1577, not for merge. These two runs were superseded by run3. Their raw
per-case outputs were deleted from the local workspace by owner decision ("Approved: delete run1 and run2 as drafted",
amaybaum, 2026-11-28); what is kept here is what that decision required to be kept.

| Run | Tool | Snapshot S (fixture) | Gate result SHA-256 | Gate (PASS / NOT RUN / FAIL) |
|---|---|---|---|---|
| run1 | `e9d75a323dee65ce62a67562be78f2cf6bc97f9a` | `c6759f069f9923d7f44e76b8b38394e1e14cb100` | `e5541f82bb89c9ab032b78ab374a31de8e136eaebfaa1d4e617e93d299377c91` | 366 / 190 / 63 |
| run2 | `e9d75a323dee65ce62a67562be78f2cf6bc97f9a` | `3651f8d13c7af61e18cc937e5522f916519b49e5` | `dec7dafbf05c589e0ce02b741304bb46fa88cb73b3995ed8a63ee5e5f2c2a8d4` | 366 / 193 / 60 |

Main for both: `9be526b6458c53bb7801d094227ec27503121269`. Each run's configuration is `staged-config.json`.

**Findings unique to these runs** (not reproduced by run3, because run3 includes their corrections):
- run1: the A1 controls' terms group stopped because the configuration referenced no hit-classification record
  (`a1_controls.hit_record_path` requires exactly one). The fixture then added `gr58-hit-classification-v3.json`.
- run2: the class root's prefixes ended in `/`, which the engine refuses as "not path" under the R6.RECON.34 key table.
  The fixture then wrote the prefixes without a trailing slash.

**Kept:** each step's result and control records, exit statuses, the gate result, a row table (`rows.tsv`), timing,
the run log and the complete evidence index (`suite/evidence-digest.txt`, the path and SHA-256 of every evidence file of
the run). `MANIFEST.json` lists every kept file with the SHA-256 of the original and of this copy; local paths were
replaced by placeholders. **Not kept:** raw per-case outputs; they are identified by path and hash in each index.
