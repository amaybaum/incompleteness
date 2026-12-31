# P2A plan (written before any run)
Class T(d): x(t+1,r) = x(t-1,r) xor 1[n in S], n = number of ones among the 2d nearest neighbours, S any subset of 0..2d. d=3: 128 laws, rounded rule at two values = {2,3,4}. d=2: 32 laws as control.
Decision rules, fixed now:
- quiet vacuum: 0 or 6 not in S (a uniform state at rest).
- matter: a non-empty finite deviation from a uniform history whose diameter stays bounded for ever (proof, or exact recurrence).
- messenger: a finite deviation that recurs shifted (exact recurrence found). "Not found" is reported as a search range.
- interaction: S not affine (not in {}, all, odd, even).
- conserved cost: the space of additive invariants with densities on one star (a cell and its six neighbours, in either sublattice), beyond the trivial ones, by exact linear algebra mod a prime.
- dirt: density of deviations after 60 ticks from start density 0.01 on a 32^3 torus, relative to the start; damage: share of cells changed 40 ticks after one flip, start density 1/2.
- controls: S={3} must show an invariant (Q2R energy); S={odd} must superpose; the box lemma must hold for all silent laws; q=3 cross of #2097 must be found by the mover detector.
A row is void if its control fails.
