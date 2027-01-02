# Statements to attack (no arguments given here)
Common setting: cells on Z^d or a torus, each with two values in Z/q (previous p, current c). "Released rule": c' = (sum over the 2d neighbours of c) - p, p' = c.

From I4
- D1. Released rule, or any second-order rule c' = A c - p with a symmetric matrix A over Z/q, finite cell set. Target T of m cells, uniform. The remaining cells ("supply")
  start uniform on the coset of a subgroup K which equals its own commutant for the pairing sum (p c' - c p') (for example: every supply cell has one of its two values known, the other uniform). After t steps a set R of cells is
  read, R' is the rest. Claim: the linear quantities of T recoverable from R' plus the known values are exactly those that commute with all quantities of T recoverable from R plus the known values.
- D2. q prime, f supply cells fully known, g wholly unknown: -2g <= (held by R) + (held by R') - 2m <= 2f.
- D3. Quantities of T that two disjoint readers both hold always commute (half-known supply).
- D4. For odd q "all outcome tables of commuting readings equal those of a real quantum model".
- D5. A nonlinear (rounded) rule breaks D1 in both directions.

From I5
- N1. Knowledge budget: finite world S, law a bijection (or doubly stochastic). Start distribution departs from uniform by D = log|S| - H. A record held beside its still-present source has at most D bits of mutual
  information; at every time the entropy of the rest given what a reader holds is at least log|rest| - D.
- N2. Additive laws: the effect of a signal never depends on a stored value.
- N3. Radiation theorem: second-order, nearest-neighbour laws x_next(n) = G(neighbour values) - x_before(n), without the cell's own value, zero background stable, and such that a cell with any nonzero value whose other neighbours are all zero makes its
  neighbour's G nonzero: no pattern of finite extent stays within a bounded box for ever, any q, any d; in d >= 2 also no pattern of bounded extent that moves. (The released rule is a special case.)
- N4. An exactly linear integer law x_next = S x - x_before with finite range S on Z^d has only real frequencies (is stable) only if S = 0, +-1, +-2 or +-2cos(b.k), so there are no isotropic waves for d >= 2.
- N5. Mirror world: movers on Z^d; each cell holds a static bit; a mover flips the bit it meets and is turned back if the bit was 1. Claimed: the signal arrives at distance L in every surrounding after L + 2(number of ones) steps; the record left
  holds 1-h(p) bits for surroundings of independent bits with P(1)=p.
- N6. From N1-N5 the ranking: observers' services (record, keep, act) need equal counting's departure D and non-additivity, and do NOT need d = 3, cubic symmetry, linearity, centre independence, finiteness, determinism, slow memory or history readback (C4).
