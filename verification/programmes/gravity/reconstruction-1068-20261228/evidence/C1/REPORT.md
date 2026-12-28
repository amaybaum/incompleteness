# Second check of K1's proofs
Program `c1.py`, 0.3 s; derivations in `PROOFS.md`. One reader.

## D7
**1. Definition: CORRECT.** An energy-keeping canonical map commutes with E's dense flow, so it only turns the tori and commutes with T. T as a flow would make π algebraic.
*Signed:* "With global maps, the commuting definition is weaker than the flow. Use the flow."

**2. Table: CORRECT, with changes.**
- *Self-term:* must be positive, with neighbour weights reduced. Otherwise long waves grow, or the obstruction stays.
- *Copies:* own proof by counting whole turns: the constant wave needs total 0, the corner wave another number. Two ticks fail **for any number of copies** too.
- *Missing:* on an even box a one-tick generator is never ≥ 0 (two copies, computed: −2.3 and 4.3).

*Signed:* "For the selected rule: no generator for one tick of one real field. With copies or two ticks: on finite boxes only, not non-negative; never homogeneous with summable tails."

**3. Sliding places: CHANGED STATEMENT.** The bracket has no normal part (proved; computed 10⁻¹¹). But "a momentum constraint at every place follows" is **wrong for even rings**, including K1's 12 places. Neighbours give u_j + u_{j+1} = 0 for the scaled slide momenta. An even ring keeps u_j = (−1)^j λ, and all pushes preserve it exactly (rank 11 of 12; for 11 places, 11 of 11).
The slide follows the neighbours' chord, so it moves a bent slice. Pushes are real-valued, not whole ticks. The Lorentz metric is supplied (F5), matter is absent. It is still D4's trap.
*Signed:* "Sliding places can give slides as brackets, and momentum constraints on a finite net, one short on even rings. This refutes only the wide reading of Theorem 7."

**4. Repaired Theorem 8: CORRECT.** The bracket's gradient vanishes on the allowed set; Euler's formula does the rest.
*Signed:* as K1 states it, keeping dense states without symmetry. Matter of mixed degree (self-interacting) isn't covered.

**5. Theorem 9: CHANGED STATEMENT.** The gap is real. K1's condition still allows two pushes that overwrite the same cell unread.
*Signed:* "If neither push reads **or replaces** a cell or link that the other replaces, they commute exactly, names included."

## D4
**λ field: ACCEPTED.** Even the total energy is then a surface flux, yet nothing attracts. So my remark that a strict reading of (iii) excludes flat space was wrong. Theorem 2 itself stands.

**Strong algebra: PARTLY CONTESTED.** Uniqueness needs it. But with rich matter it follows: the remaining relations depend on the responding field alone and vanish on an open set of its states. Elsewhere analyticity is needed.

**Also accepted:** linear curvature is sufficient, not shown necessary; commuting pushes aren't "the wrong algebra".

## Corrected Answer of direction 4
Suppose a law has a local generator for every choice of clock rates; its total density vanishes and is the only scalar condition at each place; every kind of matter has energy flow = cone × momentum on every slice; and matter reads the responding field directly. Then all kinds share one cone, and the metric is a variable that the momentum constraint relabels. Much of this sits in the hypotheses: together they say that no matter can tell how a slice is tilted.

This does **not** yet give curved space. If the metric and its partner are the only responding variables, the textbook theorem leaves general relativity with free G and Λ. I proved that step only in a smaller class.

Settled boundaries with a resting inner edge then obey dE − work = KκdA with one K. This needs only an energy density containing curvature linearly with constant coefficient b, and K = −2b. For matter at rest this is the static law of gravity. So the first law is derived from gravity, not explained without it, and it doesn't imply general relativity.

On a net, order-independence is free and commuting pushes decide nothing. OI lacks a generator, states without labels, and distances as variables. This is a known reconstruction, not evidence for OI.
