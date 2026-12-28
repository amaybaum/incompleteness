# LN: alike alone, alike in company, in Lean
File `Q6/lib/OIBridge/CellsCompany.lean`, SHA-256 `d1d7aba9bb3dfb142983573bb1e34ada7c923c4c2148b3e9a2b28dd2e0a32c33`. No `sorry`, standard axioms, not reviewed.

## What is proved (all in Lean)
**1. `Alike W` (AC).** A `Swap` reads a cell, forgets the answer, and puts in a fresh cell that depends on it. `Alike`: a mixture of swaps, and a mixture of swaps and "do nothing", that agree on every free cell agree on every cell beside any R. The task's stronger version is `AlikeW`.

**2. `alike_iff`, `alikeW_iff`.** With `Labels` and `Exact`: Alike ⇔ Notes ⇔ AlikeW.

**3. `Driven T`.** T comes from an onto law of a larger whole. `driven_iff`: this says exactly T(Ω) = Ω, no more.
- `DrivenContact`: a linear law of the pair and one beside each R, each `Driven`, and `natural`. `DrivenRecord` adds "keeps", start r and reading f, and gives a `Plain`.

**4. `bits_of_company`.** Labels, Exact, Alike, and a `DrivenRecord` for every sharp a ⇒ Notes and `AreBits X`. So blank start, "sharp means unlinked", undoing and three numbers are conclusions.

**5. `Plain.strong_iff` (B2, 1⇔2).** Given Exact, Unlinked and a `Plain` record of a: some sharp x gives a strong link ⇔ two states with equal chance of a give pairs that joint single-cell readings tell apart.

## Controls
- `company_holds`: quantum bits satisfy all hypotheses of 4 together.
- **Missing:** a world in Lean with Labels and Exact in which `Alike` fails. E's real quantum bits are the paper example.

## What is not covered
- **`Alike` is local tomography in other words**, given Exact and Labels. So it is no derivation.
- `DrivenContact` assumes that T is linear, that the next visible state depends only on the present one, and `natural`.
- B2 part 3, B1 (ii) and all bounds with errors are not in Lean.

# LN, second part: `LinearGate` cleaned, and undoing is needed
No `sorry`, standard axioms only, not reviewed.

| file | SHA-256 starts |
|---|---|
| `LinearGate.lean` | `f85f1ecd3f38b104` |
| `CellsBallWorld.lean` | `70bd9fa7ebb8f27f` |
| `CellsUndoNeeded.lean` | `7c9aba41758994ee` |

## Proved in Lean
**`LinearGate`.** Scope: each tick is an additive map plus a constant shift, and the register is an additive function of the state plus a constant.
- `no_choice`: the effect of an input bit does not depend on the other inputs, so no choice is possible.
- All 24 one-to-one maps on two bits are affine; on three bits not all are.

**`undoing_is_needed`.** For every m ≥ 4 there is one world, with cells of m+1 numbers, where all this holds:
- `Labels`, `Exact`, `Unlinked`, `Notes`, `Alike`, `ThreeEven`.
- For every sharp a a `GivesBack`: the clauses of `Plain` without undoing. In addition, one sharp x gives strong-link statistics, and a further law returns every x, also when the cell is linked to any R.
- Yet the cells are not quantum bits, and not every sharp a has a `Plain` record, the kind that can be undone.

## Not proved
Lean shows only that *some* sharp a has no undoable record. The contact isn't shown to be `Coherent`. For m = 3 nothing negative.

## Strongest objection
The world takes every state that product questions allow. It doesn't show that a mechanism could produce such a world.

# LN, third part: decisions leave no finite list
`CellsDecide.lean` (`99a695ee3915467f`), control `CellsDecideModel.lean` (`308e353afcd5c8a8`). No `sorry`, standard axioms, not reviewed.

**Proved, without `Exact` or tomography.**
- `Decision.not_finite`: a `Decision` and a `Quiet` reading q ⇒ W.K is not the convex hull of finitely many states. No undoing, no unlinkedness. `Quiet`: q is certain after D(n⊗a⊗r), impossible after D(n′⊗a⊗r).
- `quiet_of_undoing`, `not_finite_of_undoing`: `Undoable` gives q.
- `decision_holds`: quantum bits with the doubly controlled flip satisfy everything.

**Paper proof.** Steps 1–3 hold. One premise in step 1 is tacit: "undo, then read f" must itself be a reading of the control (`q_eq`). Only p > 0 is needed.

**Not in Lean.** Steps 4–5 and the ball. `apart` is assumed.

**Strongest objection.** The common mixture n + n′ = a + a′ is already non-classical.

# LN, fourth part: one exact question is enough (Theorem T'')
`CellsOne.lean` (now `4e679c27033049c8`), control `CellsOneModel.lean` (now `4ed6ad4c3d0cdf7e`). No `sorry`, standard axioms, not reviewed.

`OneRecord` states everything for the bare reading e, without `Exact`. `OneQuestion` adds `CountAlike`.

**Proved.**
- `extreme_of_unlinked`, `centre`: steps (i) and (ii), without the ball.
- `exact_of_one`: `Exact` follows, with e as the question of a, and a′ = 2c − a.
- `rec_of_one`, `bits_of_one`: records for every sharp question; then `Notes` and `AreBits X`.
- `one_question_holds`: control.

**Strongest objection.** `turn` and "every boundary state is unlinked" do most of the work and are assumed.

# LN, fifth part: what single-cell readings show, without `CountAlike`
`CellsSeen.lean` (`eb6ec822bb8998d1`; begun by the coordinator). No `sorry`, standard axioms, not reviewed.

**`SeenBits X`:** `AreBits` for tables. Linear ρₙ give two states of a row the same matrix exactly when all joint single-cell readings agree on them; the images are exactly the density matrices; the trace rule holds.

**Proved without `CountAlike` or `Notes`.** `OneRecord.seen`, `seen_of_two_facts`, `seen_bits`; `SeenBits.all` leads back to `AreBits`. Control: `one_record_holds` (quantum bits satisfy `OneRecord`), which serves part six too.

**Superseded by part six:** under these hypotheses tables and states are the same.

# LN, sixth part: no rule about hidden numbers is needed
`CellsNoRules.lean` (`f8b83d3c9c0ad5d2`). No `sorry`, standard axioms, not reviewed.

**Hypotheses R:** `Labels`, `Exact`, `Unlinked`, a coherent `Record` (quiet start included) for every sharp a, and three numbers per cell.

**Proved.**
- `notes_of_records`: R ⇒ `Notes`. No step uses `CountAlike`, `NoCovert` or `Notes`.
- `countAlike_of_records`: R ⇒ `CountAlike`. So this rule follows.
- `OneRecord.bits_of_record`: `OneRecord` ⇒ some X with X.e a = e, `Notes` and `AreBits X`.
- `bits_of_two_facts'`: `Common`, `StrongLink`, `ThreeEven` ⇒ `Notes` and `AreBits`.

**Proof (shorter than E's; same as K1's step 2).**
1. A record from its quiet axis w, corrected on the cell, takes x⊗w to x⊗z and x⊗w′ to Sx⊗z′, also beside any group (`turn_law`). S is a half turn. Conjugating by half turns gives S for three perpendicular axes. One word of three such laws (the middle one undone) gives J = S₁S₂⁻¹S₀.
2. J = 1 on a free cell. So for sharp x the law keeps x, whatever the helper starts in (`keeps_sharp`).
3. `key`: choose q sharp and balanced to z, and r with M(a⊗r) = a⊗q. Compare with a balanced b: the helper goes from r to q for every x. So beside any group it ends sharp, hence unlinked. Reading z gives JX = X.
4. Each half turn reverses hidden numbers, so J = −1 on them, and there are none (`none_hidden`). Induction over groups.

**Where the weight lies.**
- A contact acts on (cell, helper, R) as a one-to-one linear law that carries states onto states, for *every* R, hidden numbers included, and leaves the rest alone (`Coherent`).
- `Unlinked` holds for every R: a sharp cell has no link, not even a hidden one.
- The number three is essential to this proof: J contains an odd number of half turns.

**Strongest objection.** These two premises speak about linked cells exactly. No version with errors is proved. Tomography is derived from them, not from nothing.

**Not shown in Lean:** that each premise is needed.

One failed compile; 38 s.
