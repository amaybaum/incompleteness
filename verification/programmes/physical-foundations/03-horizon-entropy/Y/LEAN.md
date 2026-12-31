# Lean (4.33.0 core; no sorry, axiom, native_decide, unsafe). File Y/Y.lean, exit 0
Axioms: only propext, Quot.sound, Classical.choice (or fewer).
**Covered, own statements**
- `weight_travels`, `uneven_persists`: once the law is one-to-one on what is left, ancestor counts travel along; unevenness never heals (C, W1).
- `three_uneven`: weights 1, 2, 0 (C smallest example).
- `d4_ratio`, `d4_reversal`: 7 states, equal visible weights 7/7/7, flows 4 against 3, reversal intact on survivors (C, D4).
- `potential_step`: repair keeps a nonnegative potential, which falls wherever a violation moves (C, B3).
- `all_wait_full`: if every violation waits, all charges to the right are -Q (C, B3).
- `descent`: a falling whole number reaches the goal within its start value.
- `gate_ok`: energy gate keeps both violations and undoes itself.
- `lift_outflow`: changing the representatives changes outflow only by multiples of q (D3a).
**Not covered**
- Assembly of B3 on a finite ring (existence and size of the potential, neutrality, sum): by hand.
- Eventual image = all neutral allowed states; 560 count; per-visible weights: Python only.
- C: B2, B5, W2, W3, D2 general. D: D2, D3b (max-flow), D4, D5 step 1, D6.
**Replay, once each:** C/C1.lean and D/D.lean both exit 0, standard axioms only. Statements match the prose; C's `uniform_violation_stays` takes the current's shift symmetry as hypothesis, as said.
