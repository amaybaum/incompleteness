# REPORT H3: one run, one click, limited sources
Checks: `check.py` (exact), `H3.lean` (core Lean, compiles), `PROOFS.md`.

**The gap can be closed.** Limited sources, probabilities <=1 and exactly one click per run give the exact quadratic law, and the Bell step then goes through. The premises are listed below; none is derived from being an inside observer.

## 1. Results
**F1. Exact law on the whole region.** Beams in the closed ball |a|^2+|b|^2<=1, probabilities in [0,1], no click when nothing is sent, known total. Then P=psi^T Q psi on the whole ball, boundary included. If unit beams surely click, the Q's add up to 1. Boundedness replaces continuity; nonnegativity alone can't. SUFFICIENCY/REPRESENTATION; proved on paper.

**Known total without circularity.** Put detectors straight into the ports, without the junction. k(a) and l(b) are the click frequencies found there, arbitrary functions. Premise: the junction's total is k(a)+l(b) for every allowed beam, attenuated ones included.

**F2. That premise can't be weakened to full beams.** P_g=s^4, P_h=2t^2-t^4, s,t=(a+-b)/sqrt2: total exactly 1 on every full beam and exactly right with either port blocked, yet the third-order term is 4/9. Only beams weakened in both ports show the fault (1/4 instead of 1/2). UNEXPECTED; exact.

**F3. Source form.** The pair rule needs only eight allowed configurations (Lean `local_pair_rule`, values in any commutative ring). With a small balanced set of adjustable, cancellable sources and P<=1, psi exists and is real-linear. The law spreads to every configuration reachable by such eight-corner cubes. The earlier no-go for probabilities (T9) needed unlimited copies and doesn't apply. Proved on paper.

## 2. F4: the joined statement
Premises:
1. Bob's beams form the unit ball over two ports, with additive fields (or F3's sources with full reach).
2. For every setting, each outcome against "all the rest" is a junction that mixes both ports and can keep the rest dark.
3. At most one click per run; no click when nothing is sent.
4. Known total, the port frequencies being independent of Bob's setting.
5. Only unit beams arrive, and they always click.
6. Alice reaches Bob only through the beam, whose distribution doesn't depend on his setting; ensembles average affinely.
7. No symmetrised product of Bob's effects reveals Alice's setting.

Conclusion: sharp quadratic probabilities with total 1, and quantum correlations. SUFFICIENCY; proved on paper, using C2's T1.
- Two settings and two outcomes: silence of the ONE product (F0F1+F1F0)/2 already gives S<=2sqrt2.
- The premises are consistent and the bound is reached: F0,F1=(Z+-X)/sqrt2 with eigenvectors of Z or X sent gives S=2sqrt2.
- Premise 4 yields the setting-independent total that C2 had to assume separately.

## 3. F5: discrete worlds that slip through
Integer fields, |a|,|b|<=N, outcomes seeing a+b and a-b:
- The only exceptions are the quadratic law plus a parity term (paper for all N; exact elimination for N=1..8).
- With no dark clicks, the largest third-order term is **exactly 1/N^2** at full total 1. For three sources of strength m it's of order 1/m^2 relative to their own probability: weak beams always show it (4/10 at m=1).
- If clicks without a beam are allowed it doesn't shrink: (1+-(-1)^n)/2 has term 4.
- **UNEXPECTED: one click per run nearly removes the integer Bell violation.** All arriving beams must have the same a^2+b^2=N0, and there the parity term is constant (Lean `shell_parity`). For the readings used by C2, S<=2sqrt2+2/N0. C2's 10/3 and 34/11 mix beams of different totals and divide by each, which one law with one click per run forbids. Holds for laws without linear terms.
- Other integer junctions (determinant D) should give exceptions of period |D|: argued, not proved.

## 4. Corrections adopted
- "No Hilbert space was put in" was too strong. A known total at a mixing junction is a generalised parallelogram law. F1 is a representation theorem, not an explanation.
- "Highest order is even" needs unlimited copies of each source with P>=0 throughout.
- New: my theorem for any number of outputs needs unlimited fields; on a bounded region it fails (three outcomes, term -1/9). Hence premise 2 says "against all the rest".

## 5. Weak points
- The strongest premises are 2 (coherent mixing with a dark rest) and 7 (silence of all products). No law is shown to enforce them; PHYSICAL ENFORCEMENT is open.
- Premise 3 covers every reading in Bob's laboratory. A field that can be read repeatedly within a run (a classical wave) breaks it.
- Real numbers suffice; complex ones aren't forced. NON-UNIQUENESS remains.

## 6. Known? (from memory)
Bounded local quadratic functions: known. Silence of a full operator algebra implies quantum for two parties: known. F2, the exact 1/N^2 and the shell argument: don't know.

## 7. Most valuable next step
Derive premise 7 from fewer readings: find which finite set of real junction sequences in Bob's laboratory makes all products readable, so that silence of actual records replaces silence of an algebra.
