# C - report. Signal-free nonlocality without fine tuning
**Answer.** For arbitrary starts: no. For every start prepared with finite resolution: yes, up to S=4. The cost is an unlimited supply of hidden randomness that no insider record tracks. Nothing in such worlds selects 2sqrt2; a condition on ONE wing's accessible state does. S = CHSH value, e = S-2; signals are probability shifts. Proofs: PROOFS.md.

## Results
1. **Instability (NECESSITY; proved, table step computed exactly + Lean).** Deterministic law, start independent of settings. If it is silent on an open set of starts, or on all point starts, it is local, S<=2. Around a silent start with excess e there is a relative disturbance eta (weights times 1+-eta) with signal >= eta*e/8. The 1/8 is best possible.
2. **What "reachable" must exclude (NECESSITY; proved).** Exactly those starts on which a signal functional is non-zero; in insider terms, any record at either wing correlated with a link's sign. Guessing advantage g gives signal g*(link weight), and some link has weight >= e/8. Incomplete access to this one variable is thus required, not optional, for silence.
3. **UNEXPECTED: entropy budget (NECESSITY; proved, one-round algebra in Lean).** Deterministic world, J rounds, everything conditional on earlier outcomes:
   `sum_j (S_j-2)/2 <= H(start in bits) + sum of all signals`. Tight. Neither reversibility, linearity nor finiteness is assumed. A finite deterministic world can stay silent only for finitely many nonlocal rounds; exact Tsirelson statistics cost 1.60 bits per round. An N-bit register manages N rounds at S=4 and then signals fully.
4. **Explicit robust example (SUFFICIENCY; proved, spot-checked exactly).** l->2l mod 1 as waiting law, r = digit n+1, a=r, b=r xor xy. S=4 for every single state. Signal exactly 0 for all starts of resolution 2^-m once n>=m; <= V*2^-n for density variation V. So the stop rule is not triggered: a dynamical reason (stretching) replaces one exact start.
5. **Relaxation (NECESSITY+SUFFICIENCY; proved).** Finite waiting law: signals die for all starts iff each limit distribution is silent. Deterministic finite waiting: then S<=2. Random bit flips: signal |1-2p|^n, S stays 4. So relaxation with surviving excess needs intrinsic randomness or infinitely many states.
6. **No selection of 2sqrt2 (REPRESENTATION; proved).** Mechanism 4 carries every no-signalling table equally well. Rotation covariance does not help: a=r, b=r*sgn(x.y) is isotropic, silent, S=4.
7. **UNEXPECTED: one-wing criterion (SUFFICIENCY; proved).** If one wing's accessible conditional state lies in a Euclidean ball, its readings are affine, and there is no signal, then S<=2sqrt2 whatever the other wing is. For a general centrally symmetric body the exact maximum is C(K)=sup(|f+g|+|f-g|), and C(K)>=2sqrt2 for every body of dimension >=2. Hence 2sqrt2 is the minimum over all nonclassical symmetric bits.
   Physical source of the ball: symmetries transitive on ALL boundary states (no flat faces). ENFORCEMENT by a hidden law is not shown.

## Counterexamples
- Necessity of the ball for the bound fails: the regular octagon has exactly 2sqrt2 (computed exactly). UNIQUENESS in dimension >=3 rests on a remembered theorem on the James constant, not reproved.
- Symmetry transitive only on pure states is too weak: disc x disc gives 4.
- S<=2sqrt2 is weaker than quantum: E=(1,1,1,1/5), S=2.8, is not quantum.
- Random laws evade result 1: a law that outputs the S=4 box with fresh noise is silent for every start, point starts included.

## Attack on the best results
- Result 4: finite resolution does the work, and it is an extra physical assumption about insiders. An insider who can write digit n+1 (n contracting writes l->(l+c)/2 just before use) signals fully. So the wait must exceed the depth insiders can write. That control stays slower than stretching is argued plausible, not derived. The state space is infinite, and the link is a distant influence put in by hand.
- Result 3 needs silence *given past outcomes*; if insiders cannot keep records, a finite world may recycle its hidden bits. One stored bit and a round counter are enough to break the register.
- Result 7: "ball" and "affine" are assumptions on the accessible state; affinity follows only if insiders can mix preparations freely.

## Literature (from memory)
Result 1 without the constant, and result 2 qualitatively: known (quantum-equilibrium arguments, parameter independence). Bias bound for silent boxes: known. Budget (*): ingredients known from certified randomness; don't know this form. Result 7 ball case: probably known; the lower bound via James-type constants: mathematics known, Bell reading probably known.

## Failures
- Hoped for a silent S>2 law for all starts within finite deterministic worlds: impossible (1, 5).
- Hoped the entropy budget would single out 2sqrt2: its cost is linear in S-2, no special point.

## Standing
Lean (C.lean, lean.out): 256-table bound, PR identity, marginal/correlator inequalities, chain inequality with signals (integers). Lean does NOT cover entropy, the doubling map or norms. check.py/check.out: exact, except the entropy test on 1500 random worlds (numeric, smallest slack 0).

## Most valuable next step
Derive the no-flat-face ball of ONE wing from an insider's record limits (which hidden law makes every boundary accessible state equivalent?), in a world with result 4's stretching. That would join silence and 2sqrt2 in one law.
