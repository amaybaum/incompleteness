# Replay the mathematical and computational claims

Use a clean copy of this exact draft tree. The root for these commands is the directory containing this file. No network services, external measurements, campaign runner, Mathlib checkout or previous build are required. Tested with Python 3.12.14, NumPy 2.3.5 and Lean 4.33.0 on Linux. Keep Python assertions enabled. Provide an installed Lean binary, with its matching standard library, directly. Do not redirect output into the evidence tree.

```sh
python3 -IB -c 'import sys,numpy; print(sys.version, numpy.__version__)'
lean --version
LEAN="$(command -v lean)" python3 -IB verification/replay.py
```

The command returns success only after validating the formal inventory and deterministic tests. It builds in an empty temporary directory, one Lean thread per job, in dependency order, with no checked-in oleans. The standard library supplies the mathematical foundations. The review supplement review/A/Snapshot.lean.txt is compiled as Snapshot.lean. Each research file's original declaration text is preserved, with extra read-only `#print axioms` queries appended in the temporary copy for every named theorem, including private lemmas. Names are checked against the compiler's JSON response. The expected record includes the unmodified file hash, direct imports, start lines, private marker, warnings and the exact sorted axiom list per declaration. A name may occur again among explicit source checks. Explicit checks and the per-declaration totals must not be added together.

To separate the two checks, use the following commands from the same directory.

```sh
set -eu
out="$(mktemp -d)"
python3 -IB verification/replay.py --tests > "$out/cases.json"
cmp verification/cases.json "$out/cases.json"
python3 -IB verification/replay.py --inventory > "$out/formal.json"
cmp verification/formal.json "$out/formal.json"
```

* [formal.json](verification/formal.json) gives the location, imports and full audit. [cases.json](verification/cases.json) names each replay verdict. An assertion, failed subprocess, changed seal, changed table or missing inventory fails the command.
* Each first return is compared with its own SHA256SUMS. Do the same manually via `(cd A/first && sha256sum -c SHA256SUMS)`, replacing A with B, C or D. A, C and D contributed separate depth manifests. The sole writer's B depth and common work are covered by the research tree and distribution manifest.
* The driver also checks all five review manifests and independent controls. See [opposition and corrections](review/RESPONSE.md) before interpreting an earlier claim. Reviewers tested the separate author revision pinned there.
* The individual first and depth directories contain detailed setup notes and expected tables. The top-level run does not trigger multiple redundant Lean builds of the same modules. The A and D numerical controls are integer or rational. B and C identify decimal displays separately. Exact comparisons are in-program assertions. Decimal formatting uses the tested platform. The procedure establishes the deterministic outputs in these files, with no estimate of real apparatus performance.
* For common calculations, run the scripts in common/ separately with `python3 -B` and compare stdout byte-for-byte with the matching JSON file. bench and price use NumPy with explicitly bounded integer entries. The control script search distinguishes additive masks and raw amplitudes. The evidence does not enumerate all controllers.
* See [B's formal translation](B/depth/FORMAL.md) and the other individual depth reports for the gap between each formal type and its physical use. The previous conditional declarations in SOURCES.tsv were inspected as inputs. They are not compiled by this replay. Counts on this draft do not change the main library census.

All publications here are research checkpoints on the designated branch. Ordinary hosted verification is separate from these mathematical checks. No CI log is needed to reproduce a theorem.
