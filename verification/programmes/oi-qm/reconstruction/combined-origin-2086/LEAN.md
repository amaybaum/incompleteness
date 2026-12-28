# Lean coverage

Directory `verification/lean-mathlib/OIBridge/`. No `sorry`; the axioms used are the standard three (`propext`, `Classical.choice`, `Quot.sound`). Registered in `verification/lean-manuscript-census.json` as kernel-only: no manuscript claims rest on them.

| Module | Main statements | Not covered |
|---|---|---|
| `CellsWhole` | `undo`: if a law reaches every allowed state of the whole, and what one sees next depends only on what one sees now, by a linear law, then that visible law can be undone. `erase`: without the first condition a visible bit can be erased although the law of the whole is one-to-one | errors; contacts that start from a prepared rest (paper: wear-free apparatus) |
| `CellsCompany` | `alike_iff`: alike in company ⇔ single-cell readings find everything. `bits_of_company`: with exact questions and records seen of a whole (equivalent to records that can be undone), n quantum bits. `company_holds`: quantum bits satisfy the premises | how a fresh cell enters is a definition |
| `CellsGradual`, `CellsGradualModel` | `bits_of_gradual`; `gradual_holds`: quantum bits satisfy all its premises | errors |
| `CellsNoRules` | **`notes_of_records`**: local tomography is a conclusion. **`bits_of_record`**: one question and one gradual record with a quiet start, connected extreme states and unlinked boundary states give n quantum bits, without any rule about hidden numbers. `bits_of_two_facts'`: the earlier theorem without its two rules | – |
| `CellsConnect`, `CellsConnectModel`, `CellsFive` | **`n_bits_of_five`**: the five conditions leave n quantum bits, for cells with at most three numbers. `connected`: the record itself connects the extreme states. Control `five_holds` | cells with more than three numbers (paper); a start that is quiet only at the end (paper) |
| `CellsExchange` | `unlinked_iff_exchange`: condition 1 is the same as "exchanging two cells in the same boundary state changes nothing". `flat_bound`: the error bound 4ε/(1−2ε) | a reason for it |
| `CellsSeen` | `seen_bits`: the tables of joint single-cell readings form a world of n quantum bits; an independent, weaker road | – |
| `CellsOne`, `CellsOneModel` | `exact_of_one`, `rec_of_one`: exact questions and records for all states from one; `bits_of_one` with the two rules; control `one_record_holds` | that each hypothesis is needed (paper examples) |
| `CellsNotLocal`, `CellsFiveNotLocal` | `five_not_local`: the five conditions; `gradual_not_local`, `facts_not_local`: the older lists; `prod_local` is the control | hidden states form a finite set in the definition; the stronger paper form without undoing |
| `Balance` | `Conserves.balanced`, `protected_rest`, `lattice_conserves`, `copy_breaks`, `sharp_limit`, `chsh`, `tilt`, `additive_gap` | odds instead of certain knowledge; in `additive_gap` "balanced" means uniform on a finite group; the memory of a changing programme (paper, with a second check) |
| `LinearGate` | `no_choice`; `perm_two_bits_affine`; `cross_reversible`, `cross_not_affine` | the full cycle of the machine (computed) |
| `CellsBallWorld`, `CellsUndoNeeded` | `undoing_is_needed` for m ≥ 4; `three_numbers_give_back` | m = 3; that no question at all can be undone there |
| `Decide`, `CellsDecide`, `CellsDecideModel` | `Decision.not_finite`, `not_finite_of_undoing`; control `decision_holds` | the elliptical disc itself |

Only on paper: everything in `FORMATION.md`; the bounds in `ROBUSTNESS.md`; the full elliptical disc and what follows from it; wear-free apparatus; the influence budget.
