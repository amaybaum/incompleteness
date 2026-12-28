# LN: alike alone, alike in company, in Lean
File `Q6/lib/OIBridge/CellsCompany.lean`, SHA-256 `d1d7aba9bb3dfb14`. No `sorry`, standard axioms, not reviewed.

## What is proved (all in Lean)
**1. `Alike W` (AC).** A `Swap` reads a cell, forgets the answer, and puts in a fresh cell that depends on it. `Alike`: a mixture of swaps, and a mixture of swaps and "do nothing", that agree on every free cell agree on every cell beside any R.

**2. `alike_iff`, `alikeW_iff`.** With `Labels` and `Exact`: Alike ⇔ Notes ⇔ AlikeW.

**3. `Driven T`.** T comes from an onto law of a larger whole. `driven_iff`: this says exactly T(Ω) = Ω, no more.

**4. `bits_of_company`.** Labels, Exact, Alike, and a `DrivenRecord` for every sharp a ⇒ Notes and `AreBits X`. So blank start, "sharp means unlinked", undoing and three numbers are conclusions.

**5. `Plain.strong_iff` (B2, 1⇔2).** Given Exact, Unlinked and a `Plain` record of a: some sharp x gives a strong link ⇔ two states with equal chance of a give pairs that joint single-cell readings tell apart.

## Controls
- `company_holds`: quantum bits satisfy all hypotheses of 4 together.
- **Missing:** a Lean world with Labels and Exact in which `Alike` fails.

## What is not covered
- **`Alike` is local tomography in other words**, given Exact and Labels. So it is no derivation.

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

**`undoing_is_needed`.** For every m ≥ 4 there is one world, with cells of m+1 numbers, where all this holds:
- `Labels`, `Exact`, `Unlinked`, `Notes`, `Alike`, `ThreeEven`.
- For every sharp a a `GivesBack`: the clauses of `Plain` without undoing. One sharp x gives strong-link statistics.
- Yet the cells are not quantum bits, and not every sharp a has a `Plain` record, the kind that can be undone.

## Not proved
Only *some* sharp a is shown to have no undoable record. The contact isn't shown to be `Coherent`.

## Strongest objection
The world takes every state that product questions allow. It doesn't show that a mechanism could produce such a world.

# LN, third part: decisions leave no finite list
`CellsDecide.lean` (`99a695ee3915467f`), control `CellsDecideModel.lean` (`308e353afcd5c8a8`). No `sorry`, standard axioms, not reviewed.

**Proved, without `Exact` or tomography.**
- `Decision.not_finite`: a `Decision` and a `Quiet` reading q ⇒ W.K is not the convex hull of finitely many states. `Quiet`: q is certain after D(n⊗a⊗r), impossible after D(n′⊗a⊗r).
- `quiet_of_undoing`, `not_finite_of_undoing`: `Undoable` gives q.
- `decision_holds`: quantum bits with the doubly controlled flip satisfy everything.

**Strongest objection.** The common mixture n + n′ = a + a′ is already non-classical.

# LN, fourth part: one exact question is enough (Theorem T'')
`CellsOne.lean` (now `4e679c27033049c8`), control `CellsOneModel.lean` (now `4ed6ad4c3d0cdf7e`). No `sorry`, standard axioms, not reviewed.

`OneRecord` states everything for the bare reading e, without `Exact`. `OneQuestion` adds `CountAlike`.

**Proved.**
- `exact_of_one`: `Exact` follows, with e as the question of a, and a′ = 2c − a.
- `bits_of_one`: then `Notes` and `AreBits X`.
- `one_question_holds`: control.

**Strongest objection.** `turn` and "every boundary state is unlinked" do most of the work and are assumed. (For `turn`, see part seven.)

# LN, fifth part: what single-cell readings show, without `CountAlike`
`CellsSeen.lean` (`eb6ec822bb8998d1`; begun by the coordinator). No `sorry`, standard axioms, not reviewed.

**Proved without `CountAlike` or `Notes`.** `seen_bits`, `OneRecord.seen`, `seen_of_two_facts`: `AreBits` for tables of joint single-cell readings.

Superseded by part six. Control for both: `one_record_holds`.

# LN, sixth part: no rule about hidden numbers is needed
`CellsNoRules.lean` (`f8b83d3c9c0ad5d2`). No `sorry`, standard axioms, not reviewed.

**Hypotheses R:** `Labels`, `Exact`, `Unlinked`, a coherent `Record` (quiet start included) for every sharp a, and three numbers per cell.

**Proved.**
- `notes_of_records`: R ⇒ `Notes`. No step uses `CountAlike`, `NoCovert` or `Notes`.
- `countAlike_of_records`: R ⇒ `CountAlike`. So this rule follows.
- `OneRecord.bits_of_record`: `OneRecord` ⇒ some X with X.e a = e, `Notes` and `AreBits X`.
- `bits_of_two_facts'`: `Common`, `StrongLink`, `ThreeEven` ⇒ `Notes` and `AreBits`.

**Proof (same as K1's step 2).** Three half turns about perpendicular axes, each decided by a helper, do nothing to a free cell. So the helper ends sharp, hence unlinked, and they do nothing to a linked cell either (`key`). But each reverses hidden numbers, so there are none (`none_hidden`).

**Where the weight lies.**
- A contact acts on (cell, helper, R) as a one-to-one linear law that carries states onto states, for *every* R, hidden numbers included, and leaves the rest alone (`Coherent`).
- `Unlinked` holds for every R: a sharp cell has no link, not even a hidden one.
- The number three is essential to this proof: J contains an odd number of half turns.

**Strongest objection.** These two premises speak about linked cells exactly. No version with errors is proved. Tomography is derived from them, not from nothing.

**Not shown in Lean:** that each premise is needed.


# LN, seventh part: the record connects the states
`CellsConnect.lean` (`b900abe491c5ab1d`), control `CellsConnectModel.lean` (`332f93e88179506b`). No `sorry`, standard axioms, not reviewed.

**`FiveRecord`** is `OneRecord` without `turn`, plus: at most three numbers (`small`); every contact on the path is `Coherent`; w is quiet along the whole path; w ≠ a, a′; a law followed by a reading is a reading (`follow`).

**Proved.**
- `FiveRecord.connected`: laws of one cell take a to every extreme state.
- `bits_of_five`: some X with X.e a = e, `Notes` and `AreBits X`.
- `five_record_holds`: quantum bits satisfy everything.

**Proof.** F1's section 1, steps 1–2; then no tori. Turning about a second axis moves a. Half turns then double the angle until a′ is reached.

**Not covered.** More than three numbers; w = a or a′; whether each premise is needed.

**Strongest objection.** `small` is assumed, and a quiet start other than a, a′ is a second preferred state of the recorder.

Four failed compiles; 169 s.

# LN, eighth part: exchange, and flat pieces
`CellsExchange.lean` (`0e74eb6c401acd3e`). No `sorry`, standard axioms, not reviewed.

**Proved.**
- `unlinked_iff_exchange`: given `Labels`, `Unlinked` ⇔ `Exchange` (two cells of a group in the same boundary state can be exchanged without change, for the rest too). No `Exact`.
- `flat_bound`, for ε < ½: the bound 4ε/(1−2ε), for any two systems.

**Strongest objection.** The first is condition 1 in other words, not a reason for it. The second assumes the ε-exchange; that x, y lie on a flat piece only motivates it.

12 s.

# LN, ninth part: three hypotheses fewer
`CellsFive.lean` (`e0b9857c8877e176`). No `sorry`, standard axioms, not reviewed.

`Five` is `FiveRecord` without `yes_only`, `no_only` and `not_segment`. That they follow is the reviewer K2's proof (`K2/Extra.lean`). `Five.toRecord` adds them; `n_bits_of_five` has the conclusion of `bits_of_five`; `five_holds` is the control.

**Not narrowed:** `follow` speaks of every law of one cell. The proof uses it only for laws made from the given contacts.

**Bell.** `five_not_local` (`CellsFiveNotLocal.lean`, `c888c09b07d9936e`): with `Five`, some pair has no finite list of common hidden states. No further reading is needed.
