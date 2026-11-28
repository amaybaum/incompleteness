# Reconstructed tool-acceptance fixture (2026-11-28)

RECONSTRUCTED evidence for PR #1577, not for merge. It is not the original fixture, which was never pushed and is
unavailable (PR #1577 comment 7238626716). It is built only from the adopted requirements (Amendment 11 sec. 2.1-2.2,
staging r2 sec. 2-3) and verified by an independent non-author review (`review/REVIEW.md`, verdict ACCEPT-WITH-NITS).
It is implementation evidence for tool acceptance only: it supplies no live binding, no real root review, no candidate-F
or live REP-BUILD evidence.

**Durable form.** The fixture is kept as its deterministic recipe and bindings, not as pushed commits. `build_fixture.py`
builds T_fix, B, S and M_rep from exact inputs with fixed identities and dates; two builds in fresh repositories, and an
independent rebuild by the reviewer, gave byte-identical bindings. The commits are pushed to a ref only when a run needs
them, under its own authorization.

| File | SHA-256 |
|---|---|
| build_fixture.py | `d8372499723278a0058b618d5405b949254660f0c58e026375c366c2883f4151` |
| bindings.json (tool e9d75a32, main 9be526b6) | `fec41013c40ba75ce7fa4d27fddf01ce8dbb80319a3c9f214790799ad125252b` |
| bindings-9f7a.json (tool 9f7a4ed9, main 9be526b6) | `7c06dd13576305ee787778421eec96a29b5e2306ec2c6c8878583772626d1b09` |
| run_suite.sh | `b51656005acfa9f063cb6d4b9acc64e24ce33258b1d81981822b5f156bef8295` |
| review/REVIEW.md | `9eab5e9cdb1678847e0ecc67a21b13768fdae5d3cb9895c18eb53fbd7b231332` |
| run3-gate-result.json (tool e9d75a32, with the fixture) | `593ed45c728c3a0d86c55b3eef9fa4e1f95a0803a4475a614e1c43e3c7697197` |
| run3-evidence-digest.txt | `82b2644d149889c7cfe8865e1f5d8a4e5f069099c663d624f349d8cc28673e11` |
| run3-fixture-dependent-rows.json | `f3f55eb0cc9de1bf46c5df07a0417712b8ef723166db43819826f55fa4e6b228` |

Usage: `python3 -I build_fixture.py --repo <private bare repo> --alternate <clone>/.git/objects --main <main> --tool <tool commit> --out bindings.json`.
Rebuild against the current `main` before any run (review nit 1). README.md and CHECKPOINT.md are the builder's working
notes; the builder's report is summarized in the PR #1577 checkpoint that cites this branch (no REPORT.md file exists), and `rebuild.git` was a local scratch repository.
