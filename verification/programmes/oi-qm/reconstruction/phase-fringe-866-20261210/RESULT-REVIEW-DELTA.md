# Independent follow-up review of the B2 proof repair

**ACCEPT** the B2 repair in `RESULT.md` at `246c854ca1c64215f30df446aff3e66d14bbb51e` against
`PLAN.md` at `fa0c30512154085b4ee777905e1f656da73ee0db`. This is an independent, nonauthor paper
review of the repair requested in the initial result review. [Initial result review](RESULT-REVIEW.md)

Literal P3 counts each geometric parallel or collinear edge pair once. At angles 0, θ and −θ
modulo π the counts are a_v b_v + a_u b_u, a_v b_u and a_u b_v. Their bound by one reduces
nonconstant cases to strip pairs, or a half-plane paired with a wedge, co-wedge or crossing.
A boundary with only one direction has no endpoints. With one geometric edge in each direction,
even local boundary incidence forces either two rays or two full lines. The strip case reduces
to the reviewed Gaussian interval case after a phase shift.

Put the half-plane on the moving side in the second case. At a distinct parallel alignment the
active crossing coordinate
`t = (d − c⟨n,n_A⟩)/⟨n⊥,n_A⟩` has a simple pole. The other crossing remains finite and membership
at a fixed truncation is unchanged across the alignment. The derivative of the Gaussian overlap
has an analytic contribution and one nonzero term of the form
`±sκ exp(−t²/(2s))` on a side with an active crossing. That term is infinitely flat at the alignment.
Its nonzero values preclude analyticity. When both boundaries are cones with vertex at the
origin, the angular overlap is piecewise linear.

Pair P is a nonvacuous B2 example for M ≥ 3. Pair Q has two simultaneous parallel incidences and
belongs to B3. K-STRIP has a unique least residue and K-PLACKETT recovers the known endpoint
derivative. B2 is EXCLUDED under F1, LIN, LIFT, S-L7 and H-G with the literal P3 event count.

The general statements need two clarifications. Dispose of empty and whole-plane reads as
constant before Lemma K. Split a geometrically full crossing line at its vertex when using
the transport integral, so each piece has a constant outward-normal sign. Incident edge pairs
are still counted geometrically. The B2 use moves a single half-plane and already satisfies
the transport requirement.

The Class C label wording remains outside this review. Physical measurement sourcing remains
NOT PASSED.

[Reviewed proof](https://github.com/amaybaum/incompleteness/blob/246c854ca1c64215f30df446aff3e66d14bbb51e/verification/programmes/oi-qm/reconstruction/phase-fringe-866-20261210/RESULT.md#L197-L323) · [Frozen P3 rule](https://github.com/amaybaum/incompleteness/blob/fa0c30512154085b4ee777905e1f656da73ee0db/verification/programmes/oi-qm/reconstruction/phase-fringe-866-20261210/PLAN.md#L158-L169)
