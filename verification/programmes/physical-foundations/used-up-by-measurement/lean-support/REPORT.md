# Lean check: the Bell limit of the rounded rule, and the native link of #2178

**Answer.** Both hold. (A) In the rounded rule, for every number of cell values, two laboratories out of each other's reach have |S| ≤ 2, also from correlated starts, as long as the setting pair is independent of everything else the answers can depend on. That condition can't be dropped. (B) The theorem `native` is sound, complete in its construction and not empty. It remains an implication: no classical rule is shown to meet its assumptions.

All Lean here: Lean 4.33.0, Mathlib v4.33.0, no sorry, no native_decide, every constant checked for axioms (`propext`, `Classical.choice`, `Quot.sound` only). Output: `check.log`. CPU 357 s. An independent opponent reran the Bell part; his two corrections and his example are included.

## A. Bell limit (`bell/`)

**The rule** [Lean, `Rounded.lean`]. Next = round(sum of six neighbours / 3) − previous, modulo q, on the cubic lattice, any q ≥ 1. `rounded_val` shows that this is the form `((S+1)/3 − previous) % q` used in #2145 and #2147. The state is two slices; `slices` ties it to the history. `range`: what a cell shows after T ticks depends only on cells within T steps. `Law.past_near` gives the same for any rule with finite neighbourhoods.

**Main theorem** [Lean, `rounded_bell`; `bell_cut` for any local rule with finitely many values per cell]. Cut the world at tick 0, when the settings stand in the cell sets SA and SB. Then |S| ≤ 2 if:

| Hypothesis | Exact form | Needed? |
|---|---|---|
| Preparation | any law of the whole infinite world at tick 0; each of the four setting pairs has a positive chance | yes, for a meaning: the formula would give a missing pair the value 0, and constant answers would then reach 3 [proof] |
| Locality and timing | answer A is read at tick T from a finite region more than T steps from SB; same for B and SA | yes: `locality_needed`, S = 4 |
| Setting independence | the other cells that can matter have the same law for all four setting pairs (`SameRest`) | yes: `independence_needed`, S = 4 |
| Accounting | every run with the given settings is counted, with some answer ±1 | yes: `counting_needed` [Lean, finite count], S = 4 if runs are discarded by a local test |

The counterexamples for locality and for setting independence live in the rounded rule itself, for every q ≥ 2. In `independence_needed` both locality conditions hold, each setting pair has chance exactly 1/4, and one cell next to B depends on both settings. They are supplied starts, not starts that the rule is shown to produce.

**The hypotheses can hold together** [Lean, `NotEmpty.lean`, by the opponent; compiled again here]. For every q ≥ 2 there is a start in the rounded rule that meets every hypothesis of `rounded_bell` and reaches S = 2 (with constant answers). So the theorem isn't empty and its bound can't be lowered.

**Not needed by the proof:** independent cells, a finite world, a reversible rule, deterministic devices (noise can be part of the rest, `bell_core`), fair settings, or settings independent of each other.

**Two conditions kept apart.**
1. *Independent start cells.* Then setting independence is a consequence. `rounded_bell_indep` is `closed_bell` of #2149 for this rule: settings and answers all made inside, at any ticks, the two regions further apart than the two times together. `sameRest_start` is the same fact at the cut.
2. *Setting independence alone.* Enough by itself. Given any value of the rest, the chances of the setting pairs are the same (`sameRest_of_chances`, `sameRest_of_indep`). The rest may be correlated without limit.

So correlated starts as such don't get past 2. Only a correlation between the settings and the rest can.

**Limits.** `rounded_bell` wants both settings at one tick and takes a setting to be the full contents of its cells. `bell_rest` covers settings at different ticks, but then the split into setting and rest must be given. The repaired robust form (`fresh_bell_robust`) and the many-run bound (`Runs.budget`) of #2149 weren't instantiated. S is a mean over the start law, not the count in one history.

**Two perspectives.** *Outside analyst:* range, `SameRest` and the bound are statements about the complete description. *Inhabitants:* the bound covers every yes/no reading of finite regions, so better instruments or larger finite composite devices within the distances don't help, as long as setting independence holds for all cells that matter for the larger instrument. `SameRest` depends on the reading regions: that it holds for a small instrument doesn't make it hold for a larger one. With independent start cells it always holds [Lean, `sameRest_start`]. Inhabitants can estimate S from records; they can't in general check `SameRest`, which speaks about all cells that matter. *Supplied or open:* the start law and the settings are supplied, no working laboratory is built here. That the rule itself makes settings independent is proved only for independent starts.

## B. Native link of #2178 (`native/`)

**Checked independently.**
- *Same definitions.* All 47 pinned `OIBridge` files equal the blobs at 0fb48b86. `Native.lean` equals the file at the #2178 head 1d6a1c4f. I recompiled 7 `OIBridge` modules, including the definitions of World, Contact, Exact, Rec, StrongLink, ThreeEven and Common, and all ten adapter modules: byte-identical to the supplied compiled ones. The other 40 compiled modules were used as supplied, not rebuilt.
- *Construction.* `data H` fills every field of `Data` from `H` alone. The quantifiers are right: settings range over every qualifying contact, not only the ones inside `H`.
- *No hidden weakening.* `native_plain` [Lean, new] restates the result with `OIBridge` and Mathlib terms only. `Square` becomes: three rows of differences are linearly independent over ℝ.
- *Integrity.* No sorry, axiom, opaque or native_decide, no local redefinition. Axioms of every constant in 16 modules: standard three.
- *Not empty* [Lean, new]. `common_inhabited`, `square_in_qubits`: the quantum-bit world already in `OIBridge` (`CellsLinksModel.lean`, present at the pinned commit) has a `Common`, and both sides hold there.

**What is proved and what isn't.** The implication "Common ground ⇒ (square test ⇔ both facts)" is proved. That the rounded rule, or any classical rule, provides a common ground is **not** shown. The one inhabitant shown is quantum by construction. I know of no Lean example where one fact holds and the other fails, so this check doesn't show that the two facts are independent.

**Two perspectives.** `World` already speaks of preparations and readings, so its statistics are meant as what inhabitants can do. The theorem itself only says that such preparations and contacts *exist in the frame*. Whether inhabitants can build and repeat them, and whether readings in a microscopic model form such a frame, is assumed. The square test is a finite list of chances (three rows, four preparations); `Common` and StrongLink quantify over all sharp questions and all mixtures, which no finite set of trials settles exactly.

Words, file status and reproduction: `native/README.md`. Script: `check.sh`. Its Bell part was run as one piece. Its native steps were run one by one with the supplied compiled modules, not yet in one piece from an empty folder.
