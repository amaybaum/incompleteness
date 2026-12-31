# Gate 1: definitions in CellsLinks.lean (critic K, 28 December 2026, 07:30 UTC)
**Gate 1: passed with changes.** No hypothesis is false for quantum bits. None contains the conclusion. Two additions are needed before Package A can be finished (N1, N2), one is advised (N3).
How checked: by hand; the parts marked *Lean* in K/G1.lean and K/G2.lean (both compile, no `sorry`).

## Changes
**N1 (needed). The systems must be the groups themselves.** `Contact` asks for `ext R` for EVERY system R, but `Labels.rel` exists only for trees. The package lemma of L1 has to define `ext R` for a word with a helper, so it needs a tree for R.
`OnlyCells` isn't enough: two trees may name the same system, and `rel s t σ` needn't be the identity there on hidden numbers, so `Coherent` can't be proved for the chosen tree.
> `def Groups (W : World) : Prop := Function.Bijective (Tree.sys W)`

This is a convention (take the trees as the names of the systems). It gives `OnlyCells`; true for quantum bits (*Lean*, `qw_groups`); true for T and real bits when written with trees. Put it in the theorem's statement, visible, or in `Common`.

**N2 (needed). `Labels` lacks the rule for readings under a general relabelling.** `Doing.rel` allows every σ, so Step II needs it at once, and so does `Regroup.relabel_val`. It follows from the present fields only by splitting σ into exchanges and moved brackets, a long detour. Add:
> `rel_val : ∀ s t (σ : s.L ≃ t.L) (r : t.L → W.Read W.cell) x, W.val (t.fam W r) (rel s t σ x) = W.val (s.fam W fun i => r (σ i)) x`

Same content as now, only stated. True in quantum bits, T, real bits.

**N3 (advised). `World.mid` and `rel` aren't connected.** `turnR` uses `mid`, everything new uses `rel`; on hidden numbers they may differ. If any proof compares them, it is stuck. Add now, since definitions are frozen (statement in K/G2.lean, `RelMid`): `rel ((s t) p) ((s p) t) (the exchange of t and p) z = mid z`. True in all three worlds.

**Practical.** `Tree.sys` isn't reducible, so `rw [W.val_joint]` fails on trees. `set_option allowUnsafeReducibility true in attribute [local reducible] Tree.sys` cures it (tried).

## Table
| Definition | Compared with the paper | Problem | Change |
|---|---|---|---|
| `Exact` | same as principle 1, with "not a segment"; paper (A3) needs only "more than one state" | "at least two numbers" is **assumed** in Lean, not derived from fact 1. Classical bits fall at `Exact` | wording only: say so in the account |
| `Contact`, `Plain` | same as b, c, e, f; principle 5 for one-cell results on ALL other cells | covers every mathematically possible contact, not only available ones. For fact 1 and rule 2 this makes the hypothesis weaker, so the theorem is stronger | none |
| `Record` | `Plain` + d on the pair itself, helper excluded | the returned helper must be turned into this form (L1) | N1 |
| `Unlinked` | same as principle 3 | none | none |
| `Labels` | the paper's "cells are alike, brackets and order don't matter". `rel_mem` has a little physics: an exchanged state is a state | see N2, N3. Hidden numbers aren't restricted beyond this. T and real bits have it: renaming of labels | N2, N3 |
| `Coherent` | same as principle 5 for groups, as used in A3, step 1. **Stronger than `Contact.natural`**: it also speaks of cells that stay linked and unread | not hidden conclusion: true in T and in real bits, where single-cell readings miss something. If single-cell readings are enough it is automatic | name it in the inventory as its own assumption |
| `Rec` | (H) for one question | none | none |
| `StrongLink` | same as fact 1. All pairs of readings, "ignore" included | none. Quantum: x at right angles to a, two correlations of size 1, separate cells give at most 1 | none |
| `ThreeEven` | same as fact 2 with error below 1/4; both orders asked, which agree in a ball | none. Two numbers: some \|cos\| >= 1/2, so false | none |
| `Change` | wider than "one-cell law": hidden parts of `ext` are free | only makes `CountAlike` weaker. `natural` is all that Step II uses | none |
| `Doing` | rule 1 as a **definition**, not a hypothesis. Discarding and mixing are left out: harmless, `one` can be read at the end | the theorem never says "every contact can be undone". If a world has contacts that can't be undone, they aren't counted, and `CountAlike` then asks more | wording: "rule 1 is built into rule 2" |
| `CountAlike` | Undo + Count together; asked of all groups, any fresh cells | not empty, not circular: true in T and real bits, where the conclusion is false. It follows at once from the conclusion (*Lean*), as the paper says | none |
| `NoCovert` | principle 4, for every choice of records instead of one; same content, since a half turn is fixed on T and is -1 on H | **empty in T**, which has no `Record` (*Lean*: empty if one question has none). Harmless as used, since records are derived first | wording: don't say "T meets principle 4" from this alone |
| `Common` | (H); limits, both roles and fresh cells are derived, not assumed | no "only cells" in it | N1 |

## The rival worlds
| | `Labels`, `Groups` | `Common` | `StrongLink` | `ThreeEven` | `CountAlike` | `NoCovert` |
|---|---|---|---|---|---|---|
| World T, 3 or more numbers | yes | yes | **no** | yes | yes | yes, but empty |
| Real quantum bits | yes | yes | yes | **no** | yes | yes |
| Quantum bits | yes | yes | yes | yes | yes | yes |
| Classical bits | yes | **no** (`Exact`) | no | no | | |

All on paper, by me. T as a `World` was never written out formally.
- **T, `Coherent`:** the contact exchanges n_v and n_(v+e_j) for v_i = 1 only, never a label read directly on another cell. In the formula for conditional states both the vectors and the factors c_v are exchanged alike, so `part` holds with cells still unread; `move` is clear.
- **T, `StrongLink`, for every contact that fits the definition:** each symmetry of the pair body sends unmixed to unmixed states (A, B, C) (K2, verdict 3). With t = C.z the statistics are those of (1+t)/2 of the product (A, B) and (1-t)/2 of (-A, -B): always a mixture of products.
- **T, `CountAlike`:** contacts move any label v to a single cell, where it can be turned freely, and back. So every number of the state shows in some single-cell reading.
- **Real bits, `CountAlike`:** a hidden part is a product of X, Z and an even number of Y. The contact turns a pair YY into XZ up to sign; repeat until no Y is left.
- **Real bits, `Rec`:** "a: nothing; a': exchange r and r'", a real matrix for every question.

## Weakest point left
`Coherent.part` for unread linked cells and "undoing also when linked" carry the frame. Neither is excluded by a rival world: whether they are needed is open.
