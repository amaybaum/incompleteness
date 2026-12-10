# Frozen paper predictions for exterior loading

This is Step 6 of the plan at SHA-256
`c8d65a2c5e2e6d286bfdcc914d115188fb934b160880f81dbe9bd5ef57b588c9`,
fixed before H1–H3. Work over any odd prime field `F_q` at horizons
`1 ≤ T ≤ 32q`. The pinned model is q=3. No scratch rank output enters
the derivation.

## Reduction

At fixed stock, varying one load against the blank gives the final difference
`(p,e_i)` where `p∈K`. Its preimage must be in V_R. Conversely, add the initial
stock-only background `M^{-T}(0,u_0(0,k))` to the indicated binary subset of
the eight such preimages. This gives exactly the desired field and scored
pairs. The alphabet is binary loads and stocks in `F_q²). The same integer
coefficients give each trajectory reference modulo q: at the contacts the
pairs are `(0,k_j),(r_j,0),(0,s_j),(s_j,0)`, and at the target both pairs
are `(0,s_-+s_+)`, with `r_j=d_{j-1}+d_{j+1}` and
`s_j=r_j+d_{j-3}+d_{j+3}`. Each previous-slice perturbation gives zero or
a signed row `rho_(j,s)=Q_s(j,·)`.

The scored rows split by parity, and M interchanges the two staggered parity
sectors, which both-slice site restrictions preserve. For an even donor
current only the sector with odd final p is needed. The odd lag constraints
are the singletons ±5 set to zero, and zero sums on
`(-9,9),(-7,-3),(-1,1),(3,7)`. The other six odd sites are free.
The contact rows give each singleton and off-centre pair via `Q_2-Q_0`.
Subtracting these rows from the target odd rows gives the other two sums
using `Q_9-Q_7`. Their six supports are disjoint. The even rows reduce to
`e_-6+e_-4, e_-8+e_-2, e_4+e_6, e_2+e_8, e_-2+e_0+e_2, e_-8+e_8`.
Site 0, then sites ±2, then the outer sites show independence. Thus the
scored rows have rank 12 over every comparator. The theorem
`ring_half_turn` applies slot for slot to `M=leap(waveHom 1 32 q 1)`,
so `M^(16q)=E^16` and `M^(32q)=I`.

## Per-load prediction

For forbidden site j put `n_j=T` if `j-T` is odd and `n_j=T-1` otherwise.
The backward cone of the one active slot of the donor sector gives

```
F_j = sum_{h=0}^{n_j} p[j-n_j+2h] - sum_{h=0}^{n_j-1} c[j-n_j+1+2h].
```

All sites are modulo 32. If `j-T` is odd, `F_(j+1)-F_j=-p[j-T]+c[j-T+1]`.
Otherwise it is `p[j+T+1]-c[j+T]`. Thus on each forbidden arc use all
adjacent differences and the equation at its first site as an anchor.
For `R_>a`, the forbidden arc is `[-a,a]`. The differences prescribe
`p[z]=c[z+1]` on L and `p[z]=c[z-1]` on R, each of length a in step
two. Put `eps=0` if `-a-T` is odd and 1 otherwise. Then L starts at
`s=(-a-T+eps) mod 32` and `R=-L`. With odd s from 1 through 31, the
matching horizons are `T=32m-a-s+eps` in the horizon range.

Fix `c=e_i`. Different prescriptions of p at one site give zero. So do
a nonzero singleton or nonzero sum on a fully prescribed lag pair.
For a pair with just one member prescribed, set the other to its negative.
Set all free variables to zero for a trial p. For an anchor starting at j,
let w(z) be the count of odd z in its first sum and put
`b_i=w(i-1)-[i=j+n_j+1]`, with equality modulo 32 in the bracket.
The load passes precisely when the previous prescriptions are consistent
and the residual `b_i-sum_z w(z)p[z]` can be absorbed. With one anchor,
absorption holds iff the residual is zero mod q, or a free outside odd site
has nonzero w mod q, or a wholly free pair (u,v) has
`w(u)-w(v) ≠ 0 mod q`. These rules are explicit site counts and scalar
tests. They predict every R_out, R_>8 and R_>4 per-load bit, and apply
unchanged to the other a.

For q=3 predecessor comparisons use forbidden arcs `[-9,9]` for R_out,
`[-9,-1],[1,9]` for R^J_1, and `[-10,10]` for R^J_2. For the split
region use differences from both arcs and two anchors. The two residuals
must belong to the span of the two-component free columns. A nonzero
column determinant spans both coordinates, a nonzero single line
requires a zero determinant with the residual, and zero columns require
zero residuals.

A conflicting prescription, closed lag pair or impossible anchor combines
forbidden-coordinate rows of `M^{-T}` into a covector whose previous coefficient
is in the scored row span and whose i-th current coefficient is nonzero.
For an impossible anchor, subtract the prescribed terms, leaving only the
free coefficients, which vanish. The combination annihilates
`M^T V_R+(K⊕0)`. Equivalently rotate the original forbidden-coordinate
combination by `(y_p,y_c) ↦ (y_c,-y_p)`. Symplecticity identifies its forward
evolution with the rotated separating covector. This recording obstruction
also works in the middle regime where cone reach alone covers the ring.

## Full-pass windows

A full pass requires L and −L to miss both p-singletons ±5, since both even
neighbours of either singleton are donors. The two odd components separated
by the singletons have lengths 4 and 10. For `a≥5`, L lies in the exterior
arc 7,9,…,25. At a=4 the only interior possibility is `{-3,-1,1,3}`;
the two prescriptions at an odd site next to a donor then conflict.
If L contains 23 (site −9), the lag pair (−9,9) fails for a load at ±8.
If L contains 25 it also contains 23, since its length is at least four.
Hence L lies in 7,9,…,21. This is impossible for a=9.

For a surviving segment, intersections of L and −L are outside the odd
hull. The pair (−9,9) is forced to zero if touched. The pairs (−7,−3)
and (3,7) have at most one assigned member. All prescriptions and lag-pair
tests are consistent. Put `e=32-2a-s`. The anchor weights are 2m full copies
of every odd site minus the step-two sequence from e+2 through s−2+32
inclusive, with multiplicity. Thus `b_i=w(i-1)-[i=e+1]`.

For `5≤a≤8` the union L∪−L covers the six exterior odd sites and
prescribes zero there. The removal interval contains the negative hull
and positive odd sites through s−2. Each free pair has equal weights.
The only possible unequal weights on a forced nonzero lag pair are at
7 and 3 when s=7. Then the anchor contribution is 1 for i=8 and zero for
other loads. The anchor right side is 2m−1, with an extra 1 for i=8
when s=7. Indeed `9≤e≤15`, so the omitted endpoint is outside J, and
w(i−1)=2m−1 except for this case. Thus every load passes exactly when
`2m-1=0 mod q`, or `m=(q+1)/2). The surviving starts are
`s=7,9,...,23-2a`. This proves the full-pass prediction

```
R_>a: {16*q+a-7, ..., 16*q+10-a} for 5 <= a <= 8.
R_>9: empty.
```

In particular there is no near-cone or middle full pass for a≥5.
The winding condition singles out the antipodal window from every other
window with those spatial residues mod 32.

For a=4 the starts are 7, 9, 11, 13 and 15. For s=9,11,15 all exterior
sites are covered and the same anchor calculation has residual 2m−1.
For s=7 sites ±15 are free with weight 2m, and the residual is 2m−1.
For s=13 sites ±11 are free with weight 2m−1, since the removed interval
has length 16. The respective residual is solvable both when this
weight is nonzero and when it is zero. Therefore the a=4 full-pass
prediction is the union

```
{16*q-3, ..., 16*q+6}
{32*m-17, 32*m-16 : 1 <= m <= q}
{32*m-11, 32*m-10 : 1 <= m < q}.
```

## C5 and exact-current ablation

For R_out drop the scored rows. With exact current, a full pass requires
that no odd hull site lies in L∩−L, because it has a donor neighbour.
L has nine successive odd sites. A wrap around the 1/31 cut places ±1
in the intersection. Otherwise s ranges from 1 through 15. The only
forbidden symmetric pair that can fit in the corresponding interval
of length 16 is ±9, occurring at s=7 or 9. The survivors are
1, 3, 5, 11, 13 and 15. Write x=2m−1. For the following anchor check,
subtract the step-two interval from 16−s through s+30 from 2m full copies.

| s | Free lag sites of weight x | Nonzero symbolic residuals |
|---|---|---|
| 1 | none | none |
| 3 | ±1 | x for i=±2 |
| 5 | ±1,±3 | x for i=±2,±4 |
| 11 | ±1,±3 | x for i=±2 |
| 13 | ±1 | none |
| 15 | none | none |

An available free site absorbs a nonzero x. If x vanishes the residual
already vanishes. For the relaxed C5 control fix only the donor current
values. Each site of L∩−L identifies its two even neighbours. A wrap
joins −2 to 2 through 0. At s=7 or 9 the overlap 9,11,…,23 joins
donors 8 and −8 through successive even neighbours. Those joins still
exclude a full pass. Each admitted exact-current pass also passes C5.
Thus both controls predict a full pass exactly for

```
T mod 32 in {8,9,10,11,12,13,18,19,20,21,22,23}.
```

At q=3 the scored rows therefore obstruct full passes at 36 horizons
where the exact current alone permits them. At the other 60 the
exact current alone excludes a full pass. Reach alone cannot explain
the distinction.

## Frozen comparison

H1 compares the full-pass sets for a=5,…,9. H2 compares every R_out and
R_>8 bit from the one-anchor expression. H3 compares every a=4 bit
and its full-pass set. Check both C5/ablation full-pass sets. These
holdout comparisons concern q=13 and 17. At q=3 reproduce the
predecessor's canonical comparisons on their original region and
launch definitions. Any mismatch in a claimed case contradicts the
frozen prediction, regardless of which test gains or loses a pass.

The statement is restricted to the specified ring, launch inputs,
scored rows and single-time region family. A holdout match does not
replace paper review. No physical producer, measurement sourcing or
new premise follows.
