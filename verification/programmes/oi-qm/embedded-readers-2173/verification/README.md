# Reproducing the author results

**Goal link** — #2175, #1973 M1–M5. This directory records the formal and computational scope. Author checks precede independent opposition. An ordinary GitHub workflow is a repository check. It is not the system that validates all these physical and analytical claims.

## Run locally

Use CPython 3.12.14 with NumPy 2.3.5, Lean 4.33.0 with its bundled Std and Node 24.22.3. Set LEAN to the path of the lean executable if needed. No network, repository dependencies, Lean cache or untrusted input are needed. Review the local sources before running them, including the two inline JavaScript blocks that page.js tests. From the research folder run

```sh
python3 -IB verification/replay.py
```

For separate passes add `--inventory` to emit the full formal report or `--tests` for the checks and seals without Lean. Each Lean file is rebuilt in an isolated temporary directory, one thread. The registry extracts all theorem commands by the named-source convention, queries every declaration inside its file and rejects new axioms outside the standard reported set. [Formal inventory](formal.json) includes imports, file SHA-256, declaration name and line, named axiom dependencies, warnings and exit. Read the referenced Lean source for exact binders and hypotheses. [Executable inventory](cases.json) names the tests by expected output. Seals are checked by digest before replays. Individual procedures are also in A/depth/VERIFICATION.md, B/depth/EVIDENCE.md and C/depth/CHECKS.md. Local exposure and attempts are in each first and depth account. No recalculation of a protected record occurs.

**Author checkpoint dd2fbe1.** All 24 Lean source files passed without warnings. There are 203 named theorems, including 69 in A, 21 in B, 57 in C, 34 in D and 22 in the combined modules. Of the 203, 15 report no axioms, 31 propext alone, one Quot.sound alone, 77 propext and Quot.sound, and 79 those two with Classical.choice. The 147 explicit audit lines in A–C are overlapping queries. There were 61 executable and integrity entries including full-field comparisons for 69 demo fixtures. These totals describe coverage, not independent discoveries. The objectives, proofs and controls are in the reports.

**Reviewed revision.** [Decision](Decision.lean), [AfterUse](AfterUse.lean) and [Window](Window.lean) add twelve theorems on tests identified by independent opposition. All 27 files now account for 215 declarations, including 16 without axioms, 32 with propext alone, one with Quot.sound alone, 78 with both and 88 with those two plus Classical.choice. There are 150 overlapping print queries. The [extra computational check](held.py) replays memory interventions with the hold and tests late use. The [additional response tests](response.py) check post-use decoding and finite windows. JavaScript and NumPy now agree on all 93 full-field fixtures and the five opposition manifests are checked as well. The revised registry contains 68 executable and integrity entries. See [responses](../review/RESPONSE.md) for interpretation and reviewer reproduction. The immutable research commits, independent diagnostics and final focused checks are distinguished in the delivery record.

## Proof boundaries

| Evidence | Checked scope | Additional steps |
|---|---|---|
| StripeWake.jointUse, readPair, erasure and Preset development | A's periodic recovery, on-code intervention, clipped continuation in blank and alternative loading method | Conditioning, noise, mixed-history and traffic results use separate computation or arguments. No clipping machine is supplied |
| PulseGate, PulseLimit, PulseLeak | B's local memory/action intervals, obstructions in specified residue models, scaled overlap optimization | Reaching those local contexts, accuracy comparisons, real-valued optimization and availability of the actuators |
| ReadersService, ReadersStream, ReadersMemory | C's isolated packed computation, propagation and superposition under explicit frame hypotheses, memory and later response | Matching concrete frames to all support hypotheses is partly analytical. Lower spacing failures are finite witnesses |
| ReadersRepair.exact_pair, ReadersSupply.stripe | Necessary and sufficient two-step corrections for the target and a balanced-neighbour obstruction | Diagnosis and implementation, geometric application, exact assisted contact counts and calibration are separate |
| ReadLate, Inside, Split | Row incidence after probabilistic hypotheses, integer load cost and projection encoder | POVM and support reductions, robustness inequalities and probabilities are paper steps, including dependencies on qualified #2174 |
| FairStock.bound and Write.window | Integer disjoint-copy accounting and finite stationary start counts | Product and invariant measures, absolute continuity and operational interpretation |
| Unified.delivered, Entry.acquired and Entry.rarity | A+C driven law, recurring response, actual onset signature and finite frequency bound | [Integration guide](../common/joint/PROOF.md), raw transfer interventions, translations of commands and infinite-population corollaries |
| Decision.latest | Different exact fields for each possible pair of choices, all loads and directions, and a bound of tick 9 on a single point trigger, given bounded propagation of differences | [Physical conditions](Decision.md), embedding in a local controller and onset of a genuine free choice |
| AfterUse.retained and injective | Two new slices still determine any on-code substitution after its immediate use, in each nominal context and at all recurrences | [Post-use and timing proof guide](Persistence.md). No autonomous independent decoder follows |
| Window.pack and sharper | Pathwise two-slot limit and finite stationary count for the actual entry signature | [Post-use and timing proof guide](Persistence.md). Stationary measure, a sharpness example and likelihood budget are analytical |

Kernel and integer checks are local. No native experimental launch, new cosmological work, external verification or owner acceptance is represented. Earlier unmerged dependencies remain at their stated commits, including the analytical quantum-to-list step of #2174. Check the source manifest against those commits before any future incorporation.
