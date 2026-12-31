# VERDICT K2 (own proofs in OWN.md, own checks in chk.py; H.lean and C.lean recompiled, clean)
| No. | Verdict | Reason / corrected wording | Layer | Known? (memory) |
|---|---|---|---|---|
| K2.1 | CONFIRMED | Linear functional + sign weighting; reproved. "Open" = in total variation; locality then holds almost everywhere for the reference measure. Signal in probability units. | paper; 256-table step Lean | qualitative part yes; constant don't know |
| K2.2 | CONFIRMED WITH CHANGE | **As worded, refuted.** Counterexample: start has ONE state (H=0). Rounds 1..M: a=b=0. Rounds M+j: r=x_j (the old setting), a=r, b=r xor xy. Settings random. Given earlier outcomes only: S=4, all signals 0, left side M, right side 0. Correct: "...S_j and signals computed given all earlier outcomes **and settings** (or for one fixed settings sequence); averages over earlier outcomes; four signals per round." Then true for every setting pair (own proof, 6000 random boxes). Content only if H(start) is finite: for every continuous start the bound is empty. | paper; marginal chain Lean, entropy not | ingredients yes; this form don't know |
| K2.3 | CONFIRMED WITH CHANGE | "finite resolution" must read "density constant on **dyadic** cells of size 2^-m, n>=m". Density 3/2 on [0,2/3): signal exactly 2^-(n+1), never 0. V*2^-n correct (V*2^-(n+1) also holds). Not for point starts; at each n some start signals fully, so no conflict with K2.1. | paper + exact spot checks | mechanism yes (mixing / equilibrium arguments) |
| K2.4 | CONFIRMED | Point starts have integer signals. Law must be deterministic in the waiting too. | paper | folklore |
| K2.5 | CONFIRMED | Reproved, including shifted readings (extreme-point step needed; naive bound gives 4). "Attained" = by an ensemble pair of K, not shown for a given composite. Finite dimension. Equality doesn't select the ball: 8-gon and 16-gon also give 2sqrt2. | paper; polygons numeric (own), octagon exact (C) | essentially yes: James constant; Stevens-Busch-type steering bound |
| K2.6 | CONFIRMED | Three shifts, each killing one function. Lean `pair_rule` says this for INTEGER-valued g; the real case is paper (same proof). | paper + Lean (integers) | yes, generalised quadratic functional equation |
| K2.7 | CONFIRMED | Use the version for vector fields with scalar u,v,w,z. Continuity can't be dropped (square of a discontinuous additive map). | paper | yes, Jordan-von Neumann |
| K2.8 | CONFIRMED | 4 plus, 4 minus signs. | paper | elementary |
| K2.9 | CONFIRMED | Characteristic (E+1)(E-1)^3; own exact rank check gives kernel 7 as the formula needs. 4 alpha attained. | paper; example Lean | equation type yes; use don't know |
| K2.10 | CONFIRMED WITH CHANGE | Add: "q_r nonnegative **on the whole real span** of the psi_i, not only on the events that occur". Else q_1(x,y)=x^2+xy, q_2=y^2: nonnegative on {1},{2},{12}, perfect record, yet 3 against 2. Lean covers only the step c=0. | paper; core Lean | yes |
| K2.11 | CONFIRMED | Squares over R and over C both satisfy all three. | paper, trivial | yes |

## Text in the reports to correct
- C result 3, "a finite deterministic world can stay silent only for finitely many nonlocal rounds": only against insiders who also hold the earlier settings, or if settings come from the same finite world. External settings refill the hidden supply for ever.
- "2sqrt2 is the smallest maximum" is among centrally symmetric bodies with all affine readings allowed.
- H "no Hilbert space was put in": additive fields plus a total without cross term at a+b, a-b IS (a generalised form of) the parallelogram law. The inner product is equivalent to the premise, not explained by it. "Norm preservation is output" is misleading: conservation for all inputs is the premise.

## Most serious objection to the whole
The step from an inside observer to quantum behaviour is missing at each decisive place. The ball (K2.5), the additive fields and the lossless total (K2.6-7), positivity on the span (K2.10) are premises already carrying the quantum geometry. The only results starting from hidden dynamics (K2.1-4) select nothing between 2 and 4, and the silent example puts the distant influence in by hand.
## Labels
K2.1, 2.2, 2.4: necessity. K2.3: sufficiency (existence example). K2.5: sufficiency; no uniqueness. K2.6-2.8, 2.10: sufficiency. K2.9: classification, i.e. a sharp limit of K2.6. K2.11: non-uniqueness. Enforcement: none shown.
