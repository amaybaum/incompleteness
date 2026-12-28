# C: where continuous reversible interaction comes from
Standing: paper proofs (PROOFS.md), exact integer checks (check.py), Lean core for three small parts. Not yet criticised. T18 of round 1 is used as given.

## Results
**C1. One discrete gate is enough (uniqueness; removes a premise). UNEXPECTEDLY SIMPLE.** Premises: d-balls, d>=2, all turns SO(d) also while linked, products, joint local readings, pair fixed by joint local readings (k=0), finite dimension, one reversible pair law g, known only as a single step, that isn't a combination of turns, reflections and exchange. Then d=3 and the pair is the complex two-qubit pair; g is unitary or antiunitary. The continuous interaction is explicit and exact: g · (turn of ONE cell by t) · g^-1. Continuity of the interaction is therefore borrowed from continuity of the turns.
**C1a.** On joint local numbers, a state with one pure cell is a product. So "products are the only states with pure cells" (used in A6 and T18's surroundings) is a theorem on M.
**C2. Pages (classification without connectedness).** Only C* and reversibility, any discrete laws, any k. The numbers that matter split into n identical pages, permuted by the laws; turns act on page 1 only; page 1 is purely local, or the real pair (d=2), or the complex pair (d=3). k=(n-1)(d²+2d), or 1+9(n-1) for real pairs. So store/recall isn't one odd example: registers are the ONLY failure of T18 without H1. Extra discrete laws add page exchanges, plus reflections and exchange (local), antiunitary laws (complex), orthogonal matrices of determinant -1 (real).
**C3. Replacements for H1, each sufficient, given one law g not acting as turns/reflections/exchange:**
 - fewer hidden than visible numbers, k<d²+2d (then n=1);
 - NOTICE: some turn of one cell, done between g and its undoing, is noticed by a joint local reading (exactly "g stays on page 1");
 - SMALL STEP: g changes one visible non-constant number by less than sqrt2 of its size (invariant norm). If all laws are products of such steps, n=1.
 With NOTICE or SMALL STEP for g alone the visible page is exactly quantum; hidden identical copies may remain.
**C4. Reversibility derived, every d, k=0 (extends result 15 to d=3). UNEXPECTED.** Unchanging contact, irreversible allowed. If after N steps any two sharp readings, one per cell, can both still be certain, each eigenvalue of the contact has size at least (d+2)^(-1/N). For all N: the contact is exactly reversible. Robust: certainty 1-ε at all times with ε<1/2100 (d=3), axis readings only, already forces EXACT reversibility.
**C5. C1+C4.** d-balls with turns + k=0 + one unchanging, possibly random, single-step contact that isn't trivial and leaves joint sharpness possible for ever => complex qubits. Neither reversibility nor continuity of the interaction is assumed.
**C6. Continuity of turns** for d=2,3 follows from "every sharp direction can be taken to every other by a reversible law" (closed group). Then the only continuum left is the ball's infinitely many sharp directions.

## The three meanings of continuity
(a) one continuous interaction: visible page quantum, hidden copies possible. (b) H1: exactly n=1 and no antiunitary or other improper law. (c) arbitrarily small steps generate only G0, so (c)=(b); steps below sqrt2 already give n=1.

## Counterexamples
- Store/recall with quantum pages: two drawers, each with an interacting pair (algebra 15+15, k=15): C* and one continuous interaction hold, "nothing else exists" fails.
- "Pure states connected" does NOT exclude registers: drawer prepared in one fixed pure product, exchanged with the visible pair.
- Finite worlds: a finite group of rotations misses some rotation by at least 1/4 (operator norm). So a finite one-to-one world with exactly closed linear readings can't approximate a ball cell's turns, nor either pair group arbitrarily well. A disc cell alone has no such limit (π/N). Necessity: effective continuity there needs readings that aren't exactly closed, or fresh parts.

## What does the work; what is put in
The ball with all turns (the qubit's one-cell content) and C* or k=0 carry everything. NOTICE is close to C*: C* says turns touch nothing hidden, NOTICE says g can't carry the content out of the turns' reach. C4's premise is strong: joint sharpness for ever and for every pair of directions; an unchanging contact is needed for the N-step argument. No premise is derived from being an inside observer (no enforcement shown). Pairs only.

## Failures, open
- C4 with further numbers (k>0): only "reversible after transients" for one contact; k=1, d=2 is round 1's result 15. General words in turns and contact: open.
- Balls with only transitive, smaller turn groups (d=4, 6, 7, ...): not covered.
- Not checked by machine: representation steps of C2, L2, and T18 itself.

## Lean (Core.lean, 0.7 s, no sorry)
`disc_pages`: for d=2 no half page can be hidden, and kept pages send cells to cells (weights). `no_shrink`: (p/q)^n>=1/c for all n gives p>=q. `no_linear`: a form nonnegative at its zero has no linear part. Nothing else is covered.
Checks: turns+CZ·turn·CZ algebra 15 of 15 (d=3), 6 of 6 (d=2); exchange control 6; registers 12 and 30; the (d+2) mixture; axis averages.

## Known? (memory)
Inside quantum theory C1 is the standard fact that one entangling gate plus local unitaries is universal (Brylinski & Brylinski; Bremner et al.). Ball + local tomography + CONTINUOUS interaction => d=3: Masanes, Müller, Pérez-García, Augusiak. The discrete form outside quantum theory, pages, and C4: no source known to me, literature should be checked. Finite approximation: Turing 1938, Jordan.

## Most valuable next step
Derive NOTICE or k<d²+2d from C* plus composition with fresh cells (hidden pages as extra carriers), and extend C4 to k>0. That would leave ball + C* + one lasting contact for both the real and the complex pair.
