# REPORT H: histories and the probability law
Checks: `check.py` (exact fractions), `H.lean` (core Lean, compiles; axioms propext, Classical.choice, Quot.sound or none), proofs in `PROOFS.md`.

## Main result
**T1. Pairs-only follows from conserved clicks at one mixing junction.** Two inputs a,b with additive fields, two outcomes seeing ua+vb and wa+zb. The four response functions are arbitrary. If P_g+P_h=k(a)+l(b) for all a,b, and u, v, uz-vw are invertible, then the third-order term at g is exactly zero. SUFFICIENCY; proved, Lean (`pair_rule`, any commutative ring, integer-valued responses).
- Reason (Lemma 0): one source can be made dark at h; the total never contains all three sources; so g can't either.
- With continuity, nonnegativity and g(0)=0: response = nonnegative quadratic form, so P=|sum psi|^2, exponent 2, and the junction is an isometry. No Hilbert space, exponent, composition or norm conservation was put in. Proved on paper.
- Any number of outputs works if responses are nonnegative (T1b). Proved on paper.
- Loss at most eta per setting gives |third order| <= 4 eta. Proved on paper; the identity was checked on random tables.

**What does the work:** additive fields at the junction (a linearity assumption, at this one place) and conservation for ALL field values. Neither is derived from being an inside observer. A nonlinear conserved junction has third-order term 3 (computed). Fields may be real; no reversibility or finiteness is assumed.

## UNEXPECTED
**T2. A world with integer fields can keep a third-order term.** On integers with a+b, a-b, the full solution is quadratic plus delta(-1)^n. Example g=n^2+(n mod 2), h=n^2-(n mod 2): conserved, nonnegative, third-order term 4 (Lean). If both responses vanish at zero field the term is bounded by 4 alpha at any strength, while P grows as alpha n^2. So "pairs only" could be a large-field limit in a granular world. (Solution set: paper.)

**T3. The joint law has an attribute invisible to blocking experiments on either system alone.** Pair rule + "P multiplies on product events" fixes the joint pair term up to J, antisymmetric in each system. Real theory: J=0. Complex theory: J=-(Im)(Im). REPRESENTATION/NON-UNIQUENESS; proved on paper.

**T3a. The sign in i^2=-1 is forced by nonnegative probabilities.** If J=eps A(x)A with one common two-component law, eps>0 is impossible unless A=0: smallest event found has weight -8 (3 copies + a dark-fringe pair). NECESSITY, conditional on many copies, a dark fringe and that law form. Proved on paper, example computed.

**T4. Quaternions pass for two systems and fail at three.** The product rule holds for every pair, but an AC-event with P=0 and P_B=1 gets joint weight 4. Exact.

## Answers to the task
| Condition | Pairs only? | Square? | Complex? |
|---|---|---|---|
| Composition, coarse-graining, nonnegativity, no dependence on unopened paths | No: a^4 | No: a^4 | No |
| Conserved mixing junction, additive fields | Yes (T1) | Yes, with continuity (T1a) | No: real fields work |
| Pair rule + composition + dark fringe | assumed | Yes, S is a Gram matrix (T3a) | Leaves real or complex |
| Product rule for every grouping of three | - | - | removes H, O; not R |

Real fields satisfy every condition here, so **none forces complex numbers**.

**Which-way record (T5).** If responses are nonnegative quadratics, and a reading of the record exists that leaves the event's probability unchanged and identifies the path perfectly, interference vanishes. "No dependence on unopened paths" isn't needed. Imperfect record: cross term <= 2 sum_r sqrt(p_1r p_2r). What counts is that a harmless joint reading is possible, not that anyone does it. A path that is merely a fact (pilot-wave type hidden path) doesn't kill interference; at a perfect dark fringe no harmless perfect reading can exist. Not derivable from usability alone: response x^2(1+y^2) has a perfect record and still interference (3 against 2). Core in Lean (`perfect_record`), rest paper.

## Conditioning on an earlier record
Not analysed beyond T5: a perfect record makes the conditional law that of the recorded path.

## Physical enforcement
None shown. T1 moves the question from "why pairs?" to "why additive fields and conserved clicks for all inputs?"

## Failed or weak
- Composition as origin of pairs: refuted by a^4.
- Deriving complex numbers: failed; real theory survives.
- T3a needs the two-component law; the general J wasn't classified.
- T1 gives nothing for outputs that see the same field: g_1=t^2 sin^2 t, g_2=t^2 cos^2 t is conserved. Only their sum is quadratic.

## Known? (from memory)
Equation in T1: known (Skitovich-Darmois type). p=2 from norm-preserving maps: known (Lamperti, Aaronson), but there the p-law is assumed. Positivity under composition gives strong positivity: known in substance (Boes-Navascues, Dowker-Wilkes). Quaternion composition trouble: known; this three-system example: don't know. T1 as origin of zero third order, the 4 eta bound, T2, the sign argument T3a: don't know.

## Most valuable next step
Replace "additive fields" by a property of an inside world. Test: classify conserved two-input junctions with nonlinear merging for which a source can be made dark at one outcome whatever the other sources do. Lemma 0 needs only that, plus a total without a three-source term. If records of inside observers force such dark sources, the pair rule follows with no linear law.
