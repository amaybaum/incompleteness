# Exploratory opponent note on prescribed physical outputs

This is a further calculation during criticism of #2151. It is outside the reviewed author claims. It has no independent proof review or Lean certification. The finite checks in countercheck.py cover n from 1 through 3.

Fix the supplied visible vector q and a law μ on the n-bit hidden vector x. Use a fixed homogeneous H,C word, a specified site and a specified target t from 00, 01, 10, 11. Grant no extra donor, translation, or branch-controlled gates. For n = 1 allow the one-site H convention. In the selected version a terminal judge may select an exterior q record of positive mass. This grants no actuator. Empty maxima of success probabilities below mean zero.

## All runs

Write P(v,b) for the mass where v·x = b, with v nonzero. Take the largest of the following eligible scores.

- When q is zero and t is 00, take P(v,0) over every v.
- When q is zero and t is 01 or 10, take P(v,1) over every v.
- When q is zero and t is 11, take the mass of v·x = w·x = 1 over distinct nonzero v,w.
- When q is nonzero, take both P(v,0) and P(v,1) for every v different from q. Also include P(q,0) for t equal to 01 or 10, or P(q,1) for t equal to 11.

To check the upper bounds, write the two output rows on the whole input as a·q + b·x and c·q + d·x. Preservation of the quadratic form on the dual rows gives a·b = c·d = 0 and a·d + c·b = 1. This also follows by applying each transposed gate to the row vectors. Thus b,d cannot both vanish or be equal. With q zero the stated conditions follow immediately. For nonzero q any row with hidden part different from both zero and q gives one eligible parity constraint. The only remaining case has hidden parts 0 and q in some order. Its output, up to exchange, is (1,q·x).

For attainment, use C operations to change the hidden basis, with reciprocal change of the visible basis. For any v choose a dual a with a·v = 1, using v as the first hidden row and a basis of the annihilator of a for the rest. This realizes (a·q,v·x). When 0 ≠ v ≠ q and q is nonzero, a·q can be either desired value. Some other visible digit must be one, since otherwise q would equal v. Add this one to the target p if required by H on the target, C from that digit to the target and H back. For v = q the result is (1,q·x). With q zero and target 11 put v,w in the first two hidden rows, apply H at the first site and C from first to second. The first site then has both required forms. Exchange lanes as needed in the other cases.

## Selected record

Take the largest ratio μ(x)/(μ(x)+μ(z)) over distinct ordered labels x,z with positive denominator satisfying the table. The first label is the winner.

| Supply | Eligible pairs |
| --- | --- |
| q zero, t = 00 | z ≠ 0 |
| q zero, t = 01 or 10 | x ≠ 0 |
| q zero, t = 11 | x and z both nonzero |
| q nonzero, n = 1 | x = 0 for 01 or 10, x = 1 for 11, none for 00 |
| q nonzero, n ≥ 2 | All pairs except when n = 2, t = 11, q·(x+z) = 0 and one of x,z is zero |

For the upper bound, on a fixed exterior cell pair each label with its translate by d preserving the exterior and changing the carrier along one axis, as in FIRST.md. With q zero the all-zero start stays zero. A winning 11 cannot be paired to it since both target bits would have to change. The other zero-input restrictions and n = 1 are immediate.

For the exceptional two-site case, suppose a winning label x and d have x in the span of d and q·d = 0. The full winning output y has zero quadratic value, hence both bits on the outsider equal one too. Exchange target lanes in the argument so the image of the hidden shift d changes target p. Its pairing with y equals q·d = 0. It must therefore change both p bits and neither q bit. Call that image h. If the exterior q varied on the image L of hidden directions, some vector l in L would have exterior q one. Orthogonality to h forces both q bits of l to be one. Singularity forces the two p bits equal, giving l = y or y+h. This would put y in L, impossible for a nonzero visible input. Thus exterior q is constant. Pick a different direction changing the target with q·d = 1. These two equations have a simultaneous solution because their linear forms are nonzero and the desired values agree. This choice works across the entire cell and avoids the exception.

To attain an eligible ratio, set d = x+z. Choose the first hidden row v with v·d = 1, complete it by a basis annihilating d and expose those other rows by H. The exterior isolates the pair and the target q is q·d.

- With q zero, choose v·x equal to the desired varying bit when t is 00, 01 or 10. The table is exactly the compatibility condition. For 11 the vectors x,d are independent. Choose v·x = 1 and include a second row w with w·d = 0 and w·x = 1. Add its exposed q to target q by C.
- For q nonzero and n ≥ 2 one can first translate x by any u orthogonal to q using only H,C. Choose a with a·q = 1. The symmetric zero-diagonal matrix S = uaᵀ + auᵀ sends q to u. Each off-diagonal pair in S is realized by H at i, C from j to i and H back, adding q at j to p at i and reciprocally. These gates preserve all q values. Choose u so x+u lies outside the span of d. A nonzero exposed bit now permits either target bit to be toggled by C with the appropriate lane exchange. The only obstruction is n = 2 with the annihilator of q equal to the span of d and x in that span. Here q·d = 0. Choose x+u equal to zero or d, yielding 00, 01 or 10 with a possible lane exchange.
- The n = 1 case uses identity or H.

Thus every eligible pair is a whole exterior cell with exactly its designated winner. The ratio bound survives any forced-replay branch satisfying the stated retention premise when no extra resources change q, μ or the possible words.

For example q = 00 with weights (1,2,2,2) in binary order gives the prescribed 00 at most 3/7 on all runs and 1/2 on a selected record. The corresponding affine guess and best selected guess score 4/7 and 2/3.
