# Replaying the two Lean modules

**Goal link (§A.47).** Which products of paired counts survive a change of measurement request after an earlier address has been used? The two new modules separate a general failure of transfer from a quantitative incompatibility at the fair reference split.

**Scope.** [Pairing.lean](Pairing.lean) proves contact and removal identities, enumeration of the sixteen equiprobable starts, exact moments and the carrier bounds. [Benchmark.lean](Benchmark.lean) proves the count inequality and its expectation form, including a specialization to concrete carriers in both modes. The choice of the six local words from the larger setting menu, translating the registered moment tests into the raw equalities, and the earlier-layer witness in [BENCHMARK.md](BENCHMARK.md) are analytical. No physical realization, experimental sampling or native transition is verified here.

## Clean pass

Use the unchanged [#1950 project pins and manifest instructions](https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/history-origin-914/BUILD.md#L5). Lean 4.33.0, commit `d8b18978322de05a8f3dba51ef03cf5461676c17`, Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. Use absolute paths. PROJECT is the prepared project with the recorded manifest and RECORD this directory. Use a fresh, empty OUT and the pinned Lean and Lake binaries on PATH.

```bash
set -eu
cd "$PROJECT"
export LEAN_NUM_THREADS=2 MATHLIB_NO_CACHE_ON_UPDATE=1
export LEAN_PATH="$OUT${LEAN_PATH:+:$LEAN_PATH}"
lake env lean --root="$RECORD" -DwarningAsError=true -o "$OUT/Pairing.olean" "$RECORD/Pairing.lean"
lake env lean --root="$RECORD" -DwarningAsError=true -o "$OUT/Benchmark.olean" "$RECORD/Benchmark.lean"
```

No added dependency, artifact import from a previous run, simulator, optimizer or numerical fitting. The only project-local import is Pairing into Benchmark. No theorem in #1950 had to be recompiled. The accepted signed extension and reduced implication fix the interpretation of the conditions being tested.

| Source | SHA-256 | Last successful author pass | Peak observed KiB |
|---|---|---:|---:|
| Pairing.lean | `85b9fba40e1a0577169f23814a797ae63e99428b746dec28541e19a2aae173b7` | 2.36 s | 1711532 |
| Benchmark.lean | `c4a264f4cbab21a721023e65b82c99141451da15bf9d1c37429d244eeba18bcf` | 3.242 s | 2797676 |

## Author command ledger

The isolated command wrapper serialized process groups, checked source digests, enforced the project pins, two threads, process group memory and time limits, and charged elapsed wall time for every invocation. A local preparation script initially substituted a time limit inside its own digest literal. The guard stopped before invoking Lean. The script's literal was corrected against the unchanged approved plan. No frozen input changed.

| Run | Target | Seconds | Exit | Peak observed KiB |
|---:|---|---:|---:|---:|
| 1 | Lean version | 0.047 | 0 | 86596 |
| 2 | Pairing | 1.961 | 0 | 1708860 |
| 3 | Benchmark | 2.794 | 1 | 2653408 |
| 4 | Benchmark | 3.274 | 1 | 2656720 |
| 5 | Benchmark | 3.479 | 0 | 2672280 |
| 6 | Pairing | 2.128 | 0 | 1707132 |
| 7 | Benchmark | 3.12 | 0 | 2797508 |
| 8 | Benchmark | 3.081 | 0 | 2797872 |
| 9 | Pairing | 2.36 | 0 | 1711532 |
| 10 | Benchmark | 3.242 | 0 | 2797676 |

Total author time **25.486 s**. Run 3 failed on a noncomputable definition, an unused argument and an arithmetic goal. Run 4 required an explicit implicit argument. Neither failed development state is evidence. Run 5 closed the count certificate. Runs 6–8 joined the carrier map and generalized the sample space. Runs 9–10 include the first-hit identities and recheck their dependent. Both final exits were zero. Independent review and its clean replay are recorded separately.

## Final author axiom reports

```text
'Pairing.split_contacts' does not depend on any axioms
'Pairing.split_fixed' depends on axioms: [propext]
'Pairing.inventory' depends on axioms: [propext, Quot.sound]
'Pairing.forced_both' depends on axioms: [propext]
'Pairing.inventory_count' does not depend on any axioms
'Pairing.fixed_joint' does not depend on any axioms
'Pairing.reverse_wings' does not depend on any axioms
'Pairing.second_lookup' depends on axioms: [propext]
'Pairing.stable_address' depends on axioms: [propext]
'Pairing.each_transcript' does not depend on any axioms
'Pairing.first_moment' does not depend on any axioms
'Pairing.second_moment' does not depend on any axioms
'Pairing.cross_fixed' does not depend on any axioms
'Pairing.marked_repeats' does not depend on any axioms
'Pairing.Benchmark.valid_start' depends on axioms: [propext, Classical.choice, Quot.sound]
'Pairing.Benchmark.from_contacts' depends on axioms: [propext, Classical.choice, Quot.sound]
'Pairing.Benchmark.certificate' depends on axioms: [propext, Classical.choice, Quot.sound]
'Pairing.Benchmark.discrepancy' depends on axioms: [propext, Classical.choice, Quot.sound]
'Pairing.Benchmark.forced_product' depends on axioms: [propext, Classical.choice, Quot.sound]
```
