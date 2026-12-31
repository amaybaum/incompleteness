# A2. Report: how general is "hidden relation + interaction => reversible and linear"?
Conventions as in A. "Bystander" = cells correlated with the treated ones and not touched. Laws are arbitrary maps; independence of device choice is assumed. The restriction itself is always an assumption.

## Results
**S1 (NECESSITY+SUFFICIENCY; proved; coset step in Lean).** Cells Z_d x Z_d, d prime, at most one of two non-commuting linear readings known. Any deterministic law keeping this for one half of correlated pairs is affine symplectic. Many-to-one maps are excluded, not assumed away. Counts of graph-type cosets, d=2: 24, d=3: 216, agree.
**S2 (NECESSITY+SUFFICIENCY; proved).** Continuous cells, any number. If the law keeps V+i*Omega/2>=0 for ALL distributions that satisfy it, bystander included, it is affine symplectic. No continuity or measurability used. Nonlinear area-preserving laws are excluded: p->p+x^2 sends three points of covariance determinant 108 to 0.
**S3 (NECESSITY; proof with routine estimates only outlined).** Same conclusion (almost everywhere) if the restriction is "mixture of Gaussians obeying the uncertainty bound".
**S4 (NECESSITY+SUFFICIENCY; proved; known in quantum optics).** x->Tx+noise N is allowed iff N+(i/2)(Omega-T Omega T^t)>=0. One cell: sqrt(det N)>=|1-det T|/2. The conjecture in the task holds. Loss of information costs a minimum of randomness.
**S5 (robust, NECESSITY; proved for one cell).** For any random law with mean m(u), noise C(u): |1-r| <= 2 sqrt det(average C + small term), r = ratio of signed areas of a large triangle and its image under m. Noise at most eps in a normalised frame => m is affine up to O(sqrt eps) on bounded regions.
**S6 (hidden relation, weakest hypotheses found; NECESSITY+SUFFICIENCY; proved).** Four-state cells. Swap, flips and a reversible law are NOT needed. Enough: x or p of each cell readable, jointly for different cells, with any non-zero sharpness; for two cells, whether their hidden relations AGREE is readable and preparable; each single relation hidden. Then deterministic laws are one-to-one and affine. All a+b>1 are covered: hiding forces the difference D to be k*y with k>=a+b-1.
**S7 (gap; proved, with the reversible group available).** A forbidden deterministic law on n cells exposes C with advantage at least 2^-(n+1) in one use. "Nearly hidden" below that means exactly hidden.

## Counterexamples
1. **Interaction alone is not enough (Lean + search).** With swap, flips, joint readings, a=b=1, add the many-to-one law (x1 AND x2,0,0,0) and full resets: C stays hidden at every size. The indispensable hypothesis is the readable agreement of two hidden relations.
2. A bound on density or entropy is kept by every volume-preserving nonlinear law. The restriction must concern pairs of alternative readings.
3. UNEXPECTED: Gaussian states sent once through p->p+G'(x) never violate the covariance bound, even with a bystander. One round of covariance tests cannot detect nonlinearity. So S2 needs all covariance-admissible states. Whether repeated use always exposes it: argued, not proved.
4. One cell, no bystander, Gaussian starts: every area-preserving law passes. Bystanders do real work here.

## Source of hiding: a no-go (UNEXPECTED; proved, pointwise core in Lean)
If all records depend on some accessible part of the world state and C is absent from that part, a+b<=1. So no symmetry of the world states, superselection rule, conserved charge or inaccessible region can be the source of hiding with a+b>1. The full accessible state must contain C with advantage >= a+b-1; only the fact that each reading disturbs or uses up the carrier can hide it. I found no mechanism that yields this without a law whose list of readings lacks C. The laws in R4 (A) enforce it, but by that choice.

## Attack
- "Restriction holds for every attainable device" is strong, and the correlated pair does most of the work: S1-S3 are classical relatives of "complete positivity".
- S2 assumes that every distribution obeying the bound is attainable. S6 assumes that agreement of hidden relations can be read; not explained.
- All models are classical and local: no Bell violation, no Hilbert space.
- Literature (memory): S4 known; S1, S2 in spirit known from epistemically restricted theories, the converse for arbitrary maps: don't know; S6, gap: don't know; no-go: close to known contextuality arguments.
- Lean does not cover S2-S5, S7 or the span argument in S6.

## Next step
Take general convex cells with one hidden relation and readable agreement of two such relations (S6 hypotheses), drop the classical state points, and determine all allowed composites. Real quantum theory satisfies them (y hidden, y⊗y readable); is it the only non-classical solution?

Files: BFS.md, PROOFS.md, a2.py, A2.lean.
