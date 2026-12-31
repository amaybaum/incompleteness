# X, Lean 4.33.0 core. File X/X.lean, exit 0
No sorry, axiom, native_decide, unsafe. Axioms: propext, Quot.sound; `patch_area` also Classical.choice; `ex_silent` none.

| Theorem | Says | Doesn't say |
|---|---|---|
| `slope_iff_first_law` | Whole numbers, dE and sg nonzero. If b·dE = sg·dA (area count), then b·k = K·sg exactly if k·dA = K·dE. With K = 8 pi G/c^2: given the area count, the wanted slope **is** the first law for that step. | That the count holds. Finite steps, no derivative. No physics of k. |
| `universal_iff` | Same for a family with one unknown constant C: b·k = C·sg for all R exactly if k·dA = C·dE for all R. | Why C should be universal; its value. |
| `patch_area` | Distinct cells in given rows and columns, 2(rows+columns) <= E: 16·cells <= E^2. Upper half of the droplet's s ~ E^2. | That each occupied row and column has two walls (paper step, brute-forced to L = 4). The shape-entropy term. |
| `silent` | If every interior state leaves g boundary states at energy E, the total is (interior states)·g. | The converse (false: sums can match by accident). Dynamics. |
| `ex_silent` | b xor d: the energy depends on d, the count doesn't. Control b and d: the count does. | Size, locality, motion. |

**Replayed, exit 0:** A/D.lean (`descent_bound`, `concave_slope`, `half_slope`) and B/Factor.lean (`marginal_le_average`, `no_double`, `redshift_not_kept`). They match the prose cores. `half_slope` assumes s(E)-s(0) = bE^2 at one point and concavity from 0; the comment's "family slope exceeds 2bE" isn't part of the theorem. `descent_bound` takes M as given. Not in Lean: Theorem 3 (cut and paste), the master formula, the moving-horizon factor.
