# Reading and checking the quantum evidence

**Preservation candidate.** This directory is a source collection. Its historical reports refer to the private file layouts, budgets, decisions and controls in force when the work ran. They do not instruct a new run. Start with [the scope register](PRESERVATION.md) and [the correction and limitations](LIMITS.md). No manuscript, priority, premise, validation or publication decision follows from this collection.

## Find a result

| Record | Read the argument | Check its limits |
|---|---|---|
| Exclusion, all-copy classification and distillation | [Technical review](review/TECHNICAL.md) | [Formal bridge map](review/VERIFICATION.md). Check the companion and probe menus, signed domain, exchange, prefix weight, selective success and convergence before applying any claim. |
| Earlier composition Option B | [Decision](composition/DECISION.md), [split proof](composition/trits/PROOF.md), [sign](composition/context/Sign.md), [protection](composition/context/Protection.md) | [Binary criticism](composition/checks/physical_critic/REPORT.md), [three-valued criticism](composition/checks/trit_critic/ASSESSMENT.md), [disposition](composition/docs/Close.md) |
| Focused early selection | [Decision](apparatus/DECISION.md), [physical argument](apparatus/analysis/PHYSICAL.md) | [Counterchecks](apparatus/review/critic/ASSESSMENT.md), [final reading](apparatus/review/FINAL.md) |
| Structure and joint use | [Returned text](structure/OI-structure-decision.md), [earlier reviewed draft](structure/DECISION.md), [physical construction](structure/physical/PHYSICAL.md), [reduced tests](structure/trit/RESULT.md) | [Resolution](structure/review/RESOLUTION.md), [independent criticism](structure/review/structure/ASSESSMENT.md), [trit controls](structure/review/trit/ASSESSMENT.md), [preliminary cross-review](cross/review/CROSS-REVIEW.md) |
| Quantum reconstruction Option B | [Decision](qm/OI-2053-decision.md), [common realizations](qm/extension/RESULT.md), [reader menus](qm/geometry/RESULT.md), [wiring](qm/comparison/WIRINGS.md), [radial weights](qm/comparison/RADIAL.md), [return](qm/operations/RESULT.md), [split compiler](qm/trit/RESULT.md) | [Extension and geometry](qm/review/EXT-GEO.md), [Bell](qm/review/BELL.md), [trit and return](qm/review/TRIT-RETURN.md), [coordinator scope notes](qm/review/COORDINATOR.md), [close](qm/review/CLOSE.md) |
| Balanced successor | [Decision](balanced/Decision.md), [benchmarks](balanced/global/Benchmarks.md), [short side](balanced/global/ShortSide.md), [finite test](balanced/global/Observer.md), [reference](balanced/global/Reference.md), [batch](balanced/global/Dilution.md), [endpoint correction](balanced/global/Endpoint.md), [reciprocity](balanced/global/Reciprocity.md), [common model](balanced/global/Common.md), [operator proof](balanced/op/REPORT.md) | [Claim register](balanced/register/STATUS.md), [coordinator](balanced/review/coordinator.md), [final reader](balanced/review/final.md), [later wording](balanced/records/CHANGES.md) |

## Source identity and reuse

[SOURCES.tsv](SOURCES.tsv) maps every retained input by series, original archive member, repository path, SHA-256 of the retained bytes and conversion. Each original root is stripped only in the working copy. The first occurrence of identical content supplies subsequent copies. No proof file has been rewritten. The files in each historical series belong together. Identical names across series do not imply compatible versions.

From this directory, use standard Python 3.12 with assertions enabled. These two commands only verify and expand the retained files. Choose a new external directory for the second command.

~~~sh
python3 -I -B materialize.py
python3 -I -B materialize.py /path/to/new/quantum-evidence
~~~

Expect 360 members from 271 retained sources. The output has seven subdirectories. It restores repeated names and empty final import cells in the balanced inventory. The retained balanced/INVENTORY.tsv uses a dash in those cells to avoid trailing tabs in Git. Of the 360 entries, 342 are unchanged. The mapping names every conversion. The full private ZIPs, original fingerprints of converted members and intermediate working copies remain separate.

## Formal checks for an authorized independent verifier

Work in the indicated **expanded** directory. Use Linux, Lean 4.33.0 including `leanchecker` on PATH, standard Python and a new output directory for each invocation. Use the default offline mode only. Never use `-O`, metered development switches or pre-existing object files. No project build cache is required. Ordinary repository CI does not certify these standalone studies merely because it is green.

| Series | Command | Expected inventory and comparison |
|---|---|---|
| review | `python3 -B replay.py ../out-review` | Compare the new `axioms.tsv` to `logs/final/axioms.tsv`. 105 new and 36 historical theorems. The nine earlier modules are identified by `legacy/SOURCES`. |
| composition | `python3 -B replay_lean.py ../out-composition` | Compare `axioms.tsv` to `audited/axioms.tsv`. 131 new and 90 inherited entries. |
| apparatus | `python3 -B replay_lean.py ../out-apparatus` | Compare `axioms.tsv` to `audited/axioms.tsv`. 50 statements in three modules. |
| structure | `python3 -B replay_lean.py ../out-structure` and `python3 -B replay_coaction.py ../out-score` | Compare the two `axioms.tsv` outputs to `audited/axioms.tsv` and `score-audit/axioms.tsv`. These 267 and eight entries together make the 275 in `EVIDENCE.tsv`, including 147 dependencies. |
| qm | `python3 -B replay.py ../out-qm` | The driver checks sources and compares `EVIDENCE.tsv` rows. 59 modules, 351 new theorems, eight structure entries and 194 inherited names. See [direct and transitive dependencies](qm/dependencies.tsv). |
| balanced | `python3 -B production/replay.py ../out-balanced` | The driver compares its `inventory.tsv` to the restored `INVENTORY.tsv`. 21 new and 32 inherited modules. 165 new entries including 106 theorems, 306 inherited entries. |
| cross | No proof run | Scope review only. No new Lean certification. |

Require successful exits and compare declared names, types, imports, assumptions and axiom rows. For example, use `cmp audited/axioms.tsv ../out-apparatus/axioms.tsv` from the expanded apparatus directory. The earlier drivers use compiler diagnostics to generate their new structured inventories. The certification is for the source declarations and the modules those drivers actually replay. Rebuilding an inherited module is distinct from separately replaying it. Inspect each driver's `leanchecker` calls. No count across rows is a count of independent theorems. A signature or kernel pass leaves interpretation, imported physical assumptions and non-vacuity with the reviewers.

## Exact checks for an authorized independent verifier

Run each named file as `python3 -B NAME.py` from its own expanded subdirectory with standard Python and assertions enabled. Every process must succeed. Use the indicated mathematical records to check expectations, including signs, units, menus and counterexamples. Never infer a historical success from a line of log text. An exit alone certifies only the assertions actually made.

| Directory and programs | Expected control |
|---|---|
| review/checks — exclusion, trits, costs | Cancellation and restricted-companion controls, ordinary and signed-table witnesses, preparation and success-cost controls as specified in the technical review. |
| composition/physical — replay, then composition/checks/physical_critic — compare | The counts reconstructed by two implementations agree for their declared cases. The standalone extracts compare fresh results without requiring old console files. The retained sign and separation checks include failed attempts to infer joint use from marginal statistics. |
| composition/trits — verify, then composition/checks/trit_critic — replay and stress | Check the split-contact constructions against the finite controls and the independent assessment. Finite enumeration does not establish the all-width proof. |
| apparatus/review/critic — reproduce | Check the early one-sided bound and the two enclosing supports at their exact event probabilities in the report. Neither table constructs a router. |
| structure/physical — audit01, audit02. structure/check — transaction, compatibility, coordinator | Compare the distributed map, crossed-history controls and simultaneous guesses with the structural report. The geometric checks in structure/review/structure use local, cones, tasks, test_y, source_bits, logic, window and scope. |
| structure/trit — primitive. structure/review/trit — primitive and supplement | Check the decision on the reduced ordered experiments and their controls. |
| qm/trit — nested. qm/checks — coordinator. qm/review — ecrit, bcrit, tcrit | Check signed records, extension failures, calibration and the eight-setting controls. The tcrit extract retains the arithmetic only. The main driver separately checks types and axiom inventories. |
| balanced/check — core, critical, finite, depth, second, trit_critic | Check the boundary witnesses, finite errors, strengthened endpoint exclusions and signed-table controls against the claim register. For finite, the four respective rounded upper bounds per million are 2394, 2200, 2734 and 1995. The finite program asserts a looser one-percent ceiling. The critical program asserts the four tighter upper limits at lines 83–85. Require success with assertions enabled rather than treating printed values as a verdict. |

The expanded tree contains only selected source and evidence. It does not emulate private directories with old console transcripts. The historical review language and command examples in the extracts apply to the original environment. The list above governs reproduction from the retained subset. Actual execution and any future manuscript census integration require their own scope.
