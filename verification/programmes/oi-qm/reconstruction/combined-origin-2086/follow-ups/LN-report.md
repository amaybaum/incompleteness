# LN: alike alone, alike in company, in Lean
File `Q6/lib/OIBridge/CellsCompany.lean`, SHA-256 `d1d7aba9bb3dfb142983573bb1e34ada7c923c4c2148b3e9a2b28dd2e0a32c33`. It compiles with no `sorry`. The seven main theorems use only the three standard axioms. Two compiles, 35 s of processor time. No statement of the task was false. No critic has read the file.

## What is proved (all in Lean)
**1. `Alike W` (AC).** A `Swap` reads a cell with e, forgets the answer, and puts in a fresh cell: s on "yes", t on "no". `Alike`: take a random mixture of swaps (weights sum to 1), and a mixture of "do nothing" and swaps (also 1). If they agree for every state of a free cell, they agree for every state of a cell beside any R.
- This is weaker than the task's version, so the results are stronger. The task's version (any weights, no rule for "no") is `AlikeW`. `AlikeW.alike`: AlikeW ⇒ Alike.
- "Do nothing" stands on one side only. Allowing it on both adds nothing: move terms.

**2. `alike_iff`, `alikeW_iff`.** With `Labels` and `Exact`: Alike ⇔ Notes ⇔ AlikeW.
- ⇒ (`Alike.notes`) needs, of `Exact`, only that the readings of a cell fix its state.
- `Alike.nothing_hidden`: with that alone, for any R and without `Labels`, a state of (cell, R) that gives zero on R after every result on the cell is zero.
- ⇐ (`alikeW_of_notes`) needs neither `Labels` nor `Exact`.

**3. `Driven T`.** There are a set H of allowed states of a whole, a view π from H onto the states of the system, and a law φ from H onto H, with π(φh) = T(πh), T linear.
- `driven_iff`: this says exactly T(Ω) = Ω. H and φ add no more than that.
- `Driven.equiv`: such a T can be undone, and carries states to states both ways.
- `DrivenContact`: a linear law of the pair and one beside each R, each `Driven`, and `natural`. `.contact` gives a `Contact`. `DrivenRecord` adds "keeps", start r and reading f. `.plain` gives a `Plain`.

**4. `bits_of_company`.** Labels, Exact, Alike, and a `DrivenRecord` for every sharp a ⇒ Notes and `AreBits X`. So blank start, "sharp means unlinked", undoing and three numbers are conclusions.

**5. `Plain.strong_iff` (B2, 1⇔2).** Exact, Unlinked, a sharp, a `Plain` record of a with start r. Some sharp x gives a strong link ⇔ two states of the cell with equal chance of a give pairs that joint single-cell readings tell apart. `strongLink_iff` says the same for `StrongLink`. On the way:
- `off_aft`: the record agrees with the cell for every x (B1 i);
- `looks_iff`: a pair "looks separate" exactly when it reads like P a⊗r₁ + (1−P) a′⊗r₁′ (B1 iii).

## Controls
- `company_holds`: quantum bits satisfy all hypotheses of 4 together.
- `erase_not_driven`: "replace the cell by its centre" is not `Driven`.
- **Missing:** a world in Lean with Labels and Exact in which `Alike` fails. By `alike_iff` that is any such world without `Notes`. E's real quantum bits are the paper example.

## What is not covered
- **`Alike` is local tomography in other words**, given Exact and Labels. The file proves this, so it is no derivation.
- *How a swap acts in company is a definition*: prod s (condL e z) + prod t (condL (not e) z). That the fresh cell is unlinked, and that R gets the state belonging to the answer, is built in.
- *In `DrivenContact` these are assumed, not derived:* T is linear, the next visible state depends only on the present one, and `natural` holds.
- *`Driven` is asked beside every R*, each time perhaps with another whole. One common whole would be a stronger premise and is not needed. A prepared, "ready" rest breaks T(Ω) = Ω.
- B2 part 3 (treating the two cells apart), B1 (ii) and all bounds with errors are not in Lean.

## Failed attempts
Only one: a missing type in the proof of `looks_iff`, repaired in the second compile.

# LN, second part: `LinearGate` cleaned, and undoing is needed
All files are in `Q6/lib/OIBridge/`, without `sorry`, standard axioms only. No critic has read them.

| file | SHA-256 starts |
|---|---|
| `LinearGate.lean` | `f85f1ecd3f38b104` |
| `CellsBallWorld.lean` | `70bd9fa7ebb8f27f` |
| `CellsUndoNeeded.lean` | `7c9aba41758994ee` |

## Proved in Lean
**`LinearGate`.** Scope: each tick is an additive map plus a constant shift, and the register is an additive function of the state plus a constant.
- `effect_independent`, `register_independent`, `no_choice`: what an input bit does to the register does not depend on the other inputs, so no choice is possible.
- `perm_two_bits_affine`, `card_perm_two_bits`: all 24 one-to-one maps on two bits are affine. Control: `perm_three_bits_not_affine`.
- `cross_reversible`, `cross_not_affine`.
- Old names are gone; `C/REPORT.md` and `FIRST/C.md` still use them. The old file is `LN/LinearGate.before.lean`.

**`undoing_is_needed`.** For every m ≥ 4 there is one world, with cells of m+1 numbers, where all this holds:
- `Labels`, `Exact`, `Unlinked`, `Notes`, `Alike`, `ThreeEven`.
- For every sharp a a `GivesBack`. This has the same clauses as `Plain`, but without undoing: laws beside every R, `natural`, "keeps", a perfect record from one start. In addition, one sharp x gives strong-link statistics, and a further law returns every x, also when the cell is linked to any R.
- Yet the cells are not quantum bits, and not every sharp a has a `Plain` record, the kind that can be undone.

`gives_back`: the contact and the way back exist for every m ≥ 2. `three_numbers_give_back`: the positive part for m = 3.

## Not proved
- For m = 3 nothing negative: the count of numbers does not separate that world from quantum bits.
- "No sharp a at all has a record that can be undone." Lean shows only that some a has none.
- The contact is not shown to be `Coherent`. `StrongLink` asks for an undoable `Rec`, so only its statistics are claimed.

## Strongest objection
The world takes every state that product questions allow. It shows that the premises without undoing don't suffice. It doesn't show that a mechanism could produce such a world.

## Failed attempts
Two failed compiles for each of the two world files, all from types and small rewriting steps. No statement had to be changed.
