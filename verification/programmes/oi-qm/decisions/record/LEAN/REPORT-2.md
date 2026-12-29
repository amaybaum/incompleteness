# LEAN, N11 card 2: check of CRIT section 2, Four.lean, TwoWorlds.lean
**Verdict: CRIT's elementary proof for q = 2, all n >= 2, is right. I found no wrong step, only steps left unsaid (listed). The four-point heart for n = 2 is now in the kernel.** Section 1 (odd q, theorems quoted from memory) was not part of this check.
## 1. CRIT section 2, line by line (checked by hand)
- **Setting: holds.** Known digits put the start on a coset S of R^perp (2^(n+1) points); the record's content is the coset of R in S; after g and n shows the start also lies in X. "Open" must include "S meets X"; with x in X and S = x + R^perp it does.
- **Chance 2^-(n+1): holds**, S has that many points. One use of g itself is enough; "(or of its inverse)" isn't needed.
- **Lemma, induction: holds.** It needs 0 in X, which is part of (P). Passing to r^perp modulo r is right, so |X in r^perp| >= 2^(n-1).
- **Counting: holds.** With |X| = 2^n - k, k >= 1: the sum is at least 2^n + (4^n - 2)k, more than 4^n for n >= 2. Case n = 1 is done directly.
- **Equality: holds.** Sum f(2^n - f) = 0 with no negative term, so f is 0 or 2^n; f = 2^n for 2^n values of r, so the span of X has 2^n points and X is that span. For r in X, X in r^perp is a subspace containing r, twice as big as its image: so 2^n, and all pairs are zero.
- **From planes to g: holds.** Unsaid, all easy:
  a. "never open" is a statement on g^-1; it passes to g because there are finitely many planes.
  b. After g(0)=0, images of intersections are intersections, so {0,ga,gb,g(a+b)} is a 4-point subspace. Here n >= 2 is used.
  c. "The defect is the same for all such pairs" is shown only for D(a,b)=D(a,c) with w(b,c)=0. For w(b,c)=1 one or two steps in between are needed (for a = b+c: through b+u, u unpaired with a, b, c). They exist for n >= 2.
  d. "All images of L pair to zero with D": use w(a,b)=0, so the shifted images pair to zero; changing w(b,c) alone leaves w(La,D)=0.
  e. Last step: g linear and "unpaired stays unpaired" give w(ga,gb) = w(a,b), since over two values there is only one non-zero factor.
## 2. Four.lean (LEAN, rc 0, no sorry, standard axioms, about 9.5 s a run)
- `four_opened`: any four different states of two cells of bits that aren't a shifted Lagrangian plane: with x any of the four, there is r not 0 such that all of them lying in S = x + R^perp are x or x + r. So the record's content is fixed.
- `planes_resist` (control): for Lagrangian planes through 0 every r fails.
Only this finite heart is checked for n = 2. The way from it to "every contact g that isn't pairing-affine opens a record", and all n > 2, are on paper.
## 3. TwoWorlds.lean
- `two_worlds`: says what the comment claims, for any F, but needs a two-colouring. Even torus: yes, odd ring: no; the comment says so.
- `fact_lasts`: two things to correct in the comment. (a) "Both cells fix the digit" needs a not 0; the Lean statement is empty for a = 0. (b) It is the LINEAR law on an ENDLESS line, not the cubic lattice and not a finite ring.
  Unclear: "a fact that lasts" is a moving pair of cells (t and -t), not a fixed place. The digit can be read off only by somebody who knows ALL other digits of that world at the start; that is a premise and should be in the comment.
- `control_self_term`: holds as ONE example (one site, bits). "A self-term joins the worlds" in general isn't proved.
