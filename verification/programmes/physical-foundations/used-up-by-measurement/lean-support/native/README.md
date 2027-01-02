# The square test and the two facts, in the definitions of `OIBridge`

**Result.** For every world `W` with labels `Z` and every common ground `H : Common W Z`:
`Square H ↔ StrongLink Z H.X ∧ ThreeEven H.X` (theorem `native`, no further argument).

| File | Status |
|---|---|
| `Native.lean` | Unchanged from #2178 at 1d6a1c4f (`finite-access/D/Native.lean`). It was reviewed there only as a *conditional* text, not compiled: it proves the equivalence from an extra argument `Data H`. |
| `Build.lean` | **New.** Constructs `Data H` for every `H`. All ten fields are filled, seven of them by definition. |
| `Final.lean` | **New.** Joins the two. |
| `Control.lean` | **New, by the checker.** Restates the theorem with `OIBridge` and Mathlib terms only (`native_plain`) and shows that `Common` is inhabited. |
| `Axioms.lean` | **New.** Collects the axioms of every constant. |

**Reproduce.** `REPO=<clone> MATHLIB=<built project> sh ../check.sh <work folder>` with Lean 4.33.0 and Mathlib v4.33.0. The clone must hold 0fb48b86 (`OIBridge`) and 1d6a1c4f (#2178). Expected output: `../check.log`.

**Words.** *World:* a frame of state spaces, pairs and readings; reading one part doesn't change the statistics of the other. *Common:* every sharp (boundary) state has an exact yes/no question with one opposite state; a sharp cell is linked to nothing; every sharp question has a contact that records it without error and can be undone, also beside other cells. *StrongLink:* one such contact, on one sharp cell and its fixed start, gives single-cell statistics that no mixture of separately prepared pairs gives. *ThreeEven:* three sharp questions; a certain answer to one leaves each other between 1/4 and 3/4. *Square:* one recording contact, one joint outcome after it, one further direct reading, four preparations; the changes of three chances against the first preparation are linearly independent.

**Established.** The equivalence as an implication from `Common`, with the three standard axioms. `Common` isn't empty: the quantum-bit world of `OIBridge` (`CellsLinksModel.lean`, density matrices) satisfies it, and there both sides hold.

**Not established.** That any classical microscopic rule provides a `Common`. The only inhabitant shown has quantum mechanics put in by hand. The frame, exact questions, unlinked sharp cells, error-free contacts that can be undone, and the free regrouping of cells all stay physical assumptions. There is no version with errors. No inhabitant is shown in which one fact holds and the other fails.
