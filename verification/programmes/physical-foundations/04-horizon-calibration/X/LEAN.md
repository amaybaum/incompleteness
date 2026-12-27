# X.lean (Lean 4.33.0 core; exit 0; no sorry; axioms propext, Quot.sound, partly Classical.choice; `fixed_cut` none)
| Theorem | Says | Does not say |
|---|---|---|
| `sds_exact`, `sds_kappa`, `sds_first_law` | If 2L^2 M = r(L^2-r^2) at r and at r+d (same L), then 2L^2 r (M1-M) = -2k d - 3r^2 d^2 - r d^3, with k = r^2 L^2 times surface gravity. The first-order part is dM = -kappa dA/(8 pi). | That this cubic is the horizon equation, or that k is the surface gravity: read off by hand. Integers; no limit taken. |
| `shell_forces` | Any strictly increasing price list F: on the shell the active count is forced to N-i. | That the hidden count is then q^(N-i) (words of that length): by hand. |
| `step_ok`, `step_invol`, `up_iff` | The one-mode exchange stays in its range, is its own inverse, and goes up exactly from multiples of q. | The rate ratio 1/q: counting by hand. Locality; many modes. |
| `fixed_cut` | A count that reads only an unchanging cut is constant. | That GR's cut is unchanging. |
| `moving_cut` | If at least k cells leave the hidden side per gained mode, each with f nats, and sigma < f k, the entropy falls. | The value k ~ R/(2 eps). |
| `below_one_mode` | If the count reads energy in whole modes, an exchange below the remainder changes nothing. | That nature has only whole modes. |
| `same_iff` | Two energies agree up to a constant along a chain of states iff all their steps agree. | That the steps agree (J1). |

B/Count.lean recompiled: exit 0, same axioms. No Lean statement covers curved geometry, H-slope, the horizon period or hbar.
Programs: chk.py, joint.py (floating point; their controls behave).
