# Lean coverage

Directory `verification/lean-mathlib/OIBridge/`. No `sorry`; the axioms used are the standard three (`propext`, `Classical.choice`, `Quot.sound`). Registered in `verification/lean-manuscript-census.json` as kernel-only: no manuscript claims rest on them.

| Module | Main statements | Not covered |
|---|---|---|
| `CellsWhole` | `undo`: if a law reaches every allowed state of the whole, and what one sees next depends only on what one sees now, by a linear law, then that visible law can be undone. `erase`: without the first condition a visible bit can be erased although the law of the whole is one-to-one | errors; contacts that start from a prepared rest (paper: wear-free apparatus) |
| `CellsCompany` | `alike_iff`: alike in company ⇔ single-cell readings find everything. `bits_of_company`: with exact questions and records seen of a whole (equivalent to records that can be undone), n quantum bits. `company_holds`: quantum bits satisfy the premises | how a fresh cell enters is a definition |
| `CellsGradual`, `CellsGradualModel` | `bits_of_gradual`; `gradual_holds`: quantum bits satisfy all its premises | errors |
| `CellsOne`, `CellsOneModel` | **`bits_of_one`**: one question and one gradual record, connected extreme states, unlinked boundary states and the two rules give n quantum bits; control `one_question_holds` | that each hypothesis is needed (paper examples) |
| `CellsNotLocal` | `gradual_not_local`, `facts_not_local`; `prod_local` is the control | hidden states form a finite set in the definition; the stronger paper form without undoing |
| `Balance` | `Conserves.balanced`, `protected_rest`, `lattice_conserves`, `copy_breaks`, `sharp_limit`, `chsh`, `tilt`, `additive_gap` | odds instead of certain knowledge; in `additive_gap` "balanced" means uniform on a finite group; the memory of a changing programme (paper, with a second check) |
| `LinearGate` | `no_choice`; `perm_two_bits_affine`; `cross_reversible`, `cross_not_affine` | the full cycle of the machine (computed) |
| `CellsBallWorld`, `CellsUndoNeeded` | `undoing_is_needed` for m ≥ 4; `three_numbers_give_back` | m = 3; that no question at all can be undone there |
| `Decide`, `CellsDecide`, `CellsDecideModel` | `Decision.not_finite`, `not_finite_of_undoing`; control `decision_holds` | the elliptical disc itself |

Only on paper: everything in `FORMATION.md`; the bounds in `ROBUSTNESS.md`; the full elliptical disc and what follows from it; wear-free apparatus; the influence budget.
