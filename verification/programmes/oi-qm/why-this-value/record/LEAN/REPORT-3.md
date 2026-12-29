# LEAN card 3: even start, and an in-between question
`EvenStart.lean`, `EvenStart.out`: no errors, standard axioms, no sorry, no native_decide. The idea of part 1 is CRIT's (section 2). SHEET-3 (hashed before the run) came out.

**1. Definite world, links of any length (LEAN)**
- `value_needs_shift`: |S| <= 2 + 2 (P0(eq) - P1(eq)); P_a(eq) = chance that B's two answers are equal after A's act a. No condition on the acts.
- `even_start`: completely even start and one-to-one acts give |S| <= 2.
- `kept_start`, more general: any start whose chances A's one-to-one acts leave as they are gives |S| <= 2 (for example, even on a set the acts don't leave).
- Controls: digit + one blank cell, one-to-one acts, S = 4; the same world with an even cell has S = 2 (`control_blank`). Even start, but an act that isn't one-to-one ("write the setting"): S = 4 (`control_not_one_to_one`). So both conditions are needed.
- By hand: finite set of states, B's answers and A's results fixed by the hidden state, A acts first. The world with S = 4 isn't tested for signals here.

**2. One pair with the two diagonal questions (LEAN)**
- `between_limit`: if B can also ask (x+p)/sqrt 2 and (x-p)/sqrt 2, with means that are these same sums of the x and p means, and all chances are >= 0, then |S| <= 2 sqrt 2, for any one-sided means. One pair is enough.
- `controls`: the quantum pair passes and reaches it. The value 4 passes the plain x and p questions, but fails the diagonal ones whatever the one-sided means are.
- By hand, and decisive: the factor 1/sqrt 2 together with "the mean is the sum of the means". That puts a round set of questions in; 2.83 is then nearly written in. With another factor the limit would be another. This isn't a reason for 2.83 from contacts.
