# Full tool-acceptance measurement at 67a38b20 (reconstructed fixture)

Evidence for PR #1577, not for merge. Tool `67a38b20c8078fefb5a5d3e2dc90a6683f131171` (draft head), main
`9be526b6458c53bb7801d094227ec27503121269`, the accepted reconstructed fixture rebuilt for this tool (`bindings.json`;
recipe on `tools/a1-evidence-fixture-20261128`). Run by an independent non-author reviewer (`REVIEW.md`, verdict
ACCEPT-WITH-NITS). SW1 and SW2 (CI-only sweeps) were not run (`--skip-sweeps`). Synthetic fixture: tool-acceptance
implementation evidence only, not candidate-F verification.

- `gate-result.json`, `rows.tsv`: the run as executed, 619 adopted rows 380 PASS / 193 NOT RUN / 46 FAIL. Nineteen of the
  FAILs and four extra group ids come from the run procedure (the suite script exported GIT_OBJECT_DIRECTORY to every
  step, breaking the conformance and synthetic controls' own clones), not from the tool.
- `combined/`: the gate re-run over the fixture-independent records of the same tool plus this run's purity,
  A1-conformance and A1-controls records: 398 PASS / 194 NOT RUN / 27 FAIL.
- `compare.txt`, `run3rows.tsv`, `fail-details.txt`, `steps.tsv`: row comparisons and per-step results.
- `evidence-digest.txt`: path and SHA-256 of every evidence file of the run; the raw files are not kept.

Local paths were replaced by placeholders where present.

| File | Original SHA-256 | Copy SHA-256 |
|---|---|---|
| REVIEW.md | `bcf5ea9dd2097d7dd484a4f4be7d7e57de71049f1731be957e0eef44947c11a9` | `bcf5ea9dd2097d7dd484a4f4be7d7e57de71049f1731be957e0eef44947c11a9` |
| bindings.json | `6b78afe68585ed3014babcd53574db2ca3a5e8a1792327ecb2af224c7e8e4ff5` | `6b78afe68585ed3014babcd53574db2ca3a5e8a1792327ecb2af224c7e8e4ff5` |
| combined/gate-result.json | `babb7e938c02bea5ef4971430e87d97bc1dda002acf8a0869a1bc653509530b6` | `babb7e938c02bea5ef4971430e87d97bc1dda002acf8a0869a1bc653509530b6` |
| combined/rows.tsv | `2adf1f3fa51855b1020903b24ca7adee300ad6beac2b1340d7f0a06807552459` | `2adf1f3fa51855b1020903b24ca7adee300ad6beac2b1340d7f0a06807552459` |
| compare.txt | `c7b01cbb78cb1fea8a35e9fdf243035b79b05340b3e8e2c8c3fc9f10878f53a9` | `c7b01cbb78cb1fea8a35e9fdf243035b79b05340b3e8e2c8c3fc9f10878f53a9` |
| evidence-digest.txt | `1305ca5b4adb427085433fcb18140ef5c7dea6dd4436d66a4661fb65cfbe78a9` | `1305ca5b4adb427085433fcb18140ef5c7dea6dd4436d66a4661fb65cfbe78a9` |
| fail-details.txt | `2d24099b09b660cd4c249e088ca768fa76ff7f5db585ca0f5690f934fe7bffb7` | `2d24099b09b660cd4c249e088ca768fa76ff7f5db585ca0f5690f934fe7bffb7` |
| gate-result.json | `36c193d0af0f8c1cc1a4bbec32a531ed0d99cf52b47940b7041e81dc949cea5b` | `36c193d0af0f8c1cc1a4bbec32a531ed0d99cf52b47940b7041e81dc949cea5b` |
| rows.tsv | `e16d995fa87a153ee7d459a2a628c303e34f3cd83ed217131ddb420f19927613` | `e16d995fa87a153ee7d459a2a628c303e34f3cd83ed217131ddb420f19927613` |
| run3rows.tsv | `c62cde99a16a8352b5955f702caacdd1be1353ff991c0a139193353bb3f93fa1` | `c62cde99a16a8352b5955f702caacdd1be1353ff991c0a139193353bb3f93fa1` |
| steps.tsv | `21bd0b68fb54d575a1471dcf9a90daf871b71111451f70cc85a2c4e6bb8b7011` | `21bd0b68fb54d575a1471dcf9a90daf871b71111451f70cc85a2c4e6bb8b7011` |
