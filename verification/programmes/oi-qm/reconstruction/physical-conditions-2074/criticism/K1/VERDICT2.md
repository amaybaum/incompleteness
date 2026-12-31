# VERDICT2, critic K1 (K1.14 to K1.19; author's folder A2)
OWN2.md was fixed before A2 was opened. Checks: chk2.py; A2.lean recompiled (no sorry, no added axioms).

| | Verdict | Reason / exact corrected wording | Layer | Known? (memory) |
|---|---|---|---|---|
| K1.14 | CONFIRMED | A2's limit argument is complete, though compressed (line by line below); independent second proof without any limit for affinity. State the strong premise openly: "K = ALL distributions obeying the covariance bound, non-Gaussian and finitely supported ones included, all of them preparable, also jointly with partners" | paper only | linear case yes; arbitrary maps: don't know |
| K1.15 | CONFIRMED | Both directions rechecked; N>=0 understood | paper | yes (Gaussian channels) |
| K1.16 | CONFIRMED | Own elementary proof for any number of cells: regression of grad G on Gaussian x is E[Hess G], symmetric, so V' = S V S^t + positive. Needs finite second moments of G'. Exact quadrature on 200 random two-cell Gaussians agrees. "Repeated use exposes it" is only argued by A2 | paper | first part trivial; second: quantum shear argument, probably |
| K1.17 | CONFIRMED WITH CHANGE | Add: "agreement of two cells is readable and preparable **jointly with x/p readings, preparations and further agreements on other cells**", and the conclusion "**and preserves q of differences**". A2's H1 is ambiguous here; its proof uses "H2 states separate the w's" and V containing all of V_n, i.e. the joint form. I didn't show that the joint form is indispensable | paper (the span argument isn't in Lean) | don't know |
| K1.18 | CONFIRMED | Span of products of {1,x,p} is mapped into itself; no y ever appears, so partners don't matter | Lean for one use on two cells; "every size" by the tensor argument on paper | example: don't know |
| K1.19 | CONFIRMED WITH CHANGE; the conclusion is too broad | See below. It is K1.1 with "world state" replaced by "accessible part" and c=0: a corollary, not a new theorem | paper; Lean only the pointwise inequality (K1.1's) | yes in spirit |

## K1.14 line by line (P2)
1. Commutators [u,xi]=-Os^T, [xi,xi]=0: correct. Schur gives M+iO/2-1/(4 eta)>=0; M>=1/2+1/(4 eta) suffices.
2. f(u)-As^{-1}u'-b = -As^{-1}xi; commutator O-AOA^T: correct. (1) holds.
3. A invertible: a null vector c of A^T makes both ±i c*Oc>=0, so c*Oc=0, and a null vector of a positive matrix is annihilated: Oc=0. Correct.
4. A^{-1}OA^{-T}=O+E, |E|<=2 eta, inversion gives A^TOA=O+O(eta): correct.
5. Simplex (u,Re_i): smallest eigenvalue of M is of order R^2/(2n+1)^2, so eta~R^-2 is allowed; error eta R^2=O(1): correct.
6. Subtraction for u and v gives w(f(u)-f(v),f(u_i)-f(u_j)): recomputed, correct.
7. Loose spot, repairable in one line: "including -Re_i" must not use Re_i and -Re_i in the same simplex (its M then doesn't grow like R^2). Use simplices with Re_i, -Re_j, i≠j: they give e_i+e_j; with e_i-e_j all directions follow.
8. f(u)-f(v) span: take a fixed large simplex (M>=1, eta=1/2), A invertible. Correct. Convergence and independence of the limits follow. Then f affine, eta->0 gives AOA^T=O. Complete.

**Shorter proof of affinity, one partner cell is enough.** Let h=a.f(v) not be affine. Some finitely supported m0 has cov(v,h)>0. Mix it half and half with points at distance D in all directions; the variance of a mixture is at least the mean variance, so Var(z.v-s h) stays >= m>0 for unit z and all s, however wild f is far out, while cov(v) grows like D^2. By interlacing the covariance of v left after regression on h has one eigenvalue >=m, the rest ~D^2, so it obeys the bound strictly. Partner: x2=h(v) exactly, p2 very noisy. The input is allowed. The output has a.f(v)-x2=0 exactly while its conjugate has finite variance: forbidden. Exact rational check: the identity with ONE point moved by 1/10 is already excluded. This exposes what does the work: free preparation of a partner that copies any function h of the cell, i.e. arbitrary correlated non-Gaussian states.

## K1.19: more than K1.1?
No as mathematics; useful as a reading. Two gaps in the word "so":
1. The accessible part must be ONE classical variable, fixed before and independent of the choice, through which both alternative records pass. If reach depends on the choice (A in one region, B in another, an insider can visit only one), then a=b=1, C hidden: here inaccessibility IS the source.
2. "C is absent" must mean absent from that classical variable, not "insiders can't distinguish C=0 from C=1". The qubit code shows the difference: the averaged accessible states for C=0 and C=1 are identical, yet a+b=sqrt2 (checked). So "accessible state" in the operational sense makes the statement false.
Corrected: "If one classical part of the world state, fixed before and independently of the choice, screens off both alternative records from (A,B), and C is statistically absent from it, then a+b<=1. Hence a symmetry, superselection rule or inaccessible region that acts by one such fixed coarse-graining can't be the source of hiding when a+b>1." A2's REPORT ("only the fact that each reading disturbs or uses up the carrier can hide it") must be weakened: choice-dependent reach is a further source.

## Most serious objection
K1.14 and K1.17 are sharp necessity results, but the restriction (all laws keep K, with partners; or agreement readable while each relation is hidden) is the classical twin of complete positivity plus the quantum relations themselves. "Being inside" supplies neither. The same worlds are Bell-local.

## Labels
K1.14, 1.15: necessity and sufficiency within an assumed restriction. K1.16, 1.18: counterexamples to sufficiency of weaker premises. K1.17: sufficiency of the listed premises (necessity of the agreement reading for the conclusion only in the sense that dropping it admits K1.18). K1.19: necessity (corollary). Enforcement, uniqueness of quantum theory: none.
