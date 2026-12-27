# K1, verdict on sheet 1
Everything is conditional on T18 (taken as given, not re-proved). My proofs were fixed in OWN.md before the authors' folders were opened. "Paper" = my proof and theirs agree.

| No. | Verdict | Reason, exact change | Layer | Known? (memory only) |
|---|---|---|---|---|
| 1.1 | CONFIRMED WITH CHANGE | Theorem 1 in C is right; my route (identity component, normaliser of the turns, "pure marginals => product") agrees. **Change last clause:** "for a suitable one-cell turn t, g t g^-1 generates a continuous non-local interaction". False for every turn: CZ leaves turns about z local (checked), x-turns become XZ. Add: g maps mixtures to mixtures (affine) and the pair body onto itself; up to the orientation of one ball | Paper; example exact; weight step d=2 Lean | Inside quantum theory yes (Brylinski; Bremner et al.). For balls with a continuous group yes (Masanes et al., Krumm-Mueller). The discrete form for balls: not known to me, a short corollary |
| 1.2 | CONFIRMED WITH CHANGE | Theorem R2 holds. **Not "NC instead of C*":** C* is written into NC (turns trivial on E*). Say "C*, extended from turns to every law that looks like a one-cell law, replaces connectedness and readable energy". Two clauses do two separate jobs, see below | Paper | Not known to me; a posteriori equal to local tomography |
| 1.3 | CONFIRMED | (XxJ)(1xJ) = -Xx1; J x J changes sign. Also with the other coupling (reflection of cell 2). Every connected non-local group in the real pair that contains the turns has one of them | Paper + exact, rechecked | Flip of the hidden number known; the use not known to me |
| 1.4 | CONFIRMED WITH CHANGE | C's Theorem 2 checked line by line, including d=4 and the one-sided real group U(2), which I had missed in OWN.md. "Numbers that matter" must be defined: smallest G-invariant space containing the joint readings. Second page costs d^2+2d (real: 10), so the bound suffices. n=1 may still be purely local. It says nothing about state bodies across pages | Paper; d=2 weights Lean; algebra dimensions exact | Not known to me; standard representation theory |
| 1.5 | CONFIRMED WITH CHANGE | Proof right; a cheaper one: the limit body contains all products and is mapped onto itself. (d+2) can be d+1. Robust version right: threshold 1/2051 by C's estimate, every step rechecked; certainty needed for all N. **"Derived" => "is equivalent to":** given local tomography a reversible contact trivially meets the premise | Paper; one inequality Lean | Peripheral-spectrum argument is standard; this form not known to me |
| 1.6 | CONFIRMED WITH CHANGE | Correct as 1.5+1.1. State: affine, the same **memoryless** map each step (N steps = Phi^N), closed pair, turns continuous and reversible, lasting sharpness for all pairs of directions, "not trivial" = not composed of turns, reflections, exchange | Paper | combination not known to me |
| 1.7 | CONFIRMED | Independent weight count: Sym^2(16) = 6x6 + 10x10 = 36+100; SO(16) irreducible on the traceless part, so all 100 matter; turns move them. Products exist but are not pure states. Shows C* or a substitute is needed, not that C* is the weakest one | Exact, L's program rerun + own count | Composite known (Barnum, Graydon, Wilce) |

## What NC really contains (my addition)
Let NC0 = NC for "nothing" and turns only, no reflections. **S + NC0 + one non-local law => the real pair (d=2, one further number) or the complex pair (d=3, none).** Proof: 1.4; a second page gives a law gTg^-1 that is invisible on the joint readings but not trivial, against NC0.
The real pair satisfies NC0: a law trivial on all joint readings commutes with {1,X,Z}x{1,X,Z}, whose commutant is the scalars (exact check: dimension 1).
So: clause "nothing" removes exactly connectedness; clause "turn" is C*; clause "reflection" removes exactly the real pair. One name, three conditions.
The reflection clause is chosen for its result: X x 1 is a genuine operation on one real qubit, and its effect on J x J is not covert but how that world composes.

## NC against local tomography
Local tomography => NC trivially. Without a non-local law NC is strictly weaker (idle hidden numbers allowed). With S and a non-local law NC <=> no further number matters = local tomography for the relevant numbers. So 1.2 is **more than a rewording as a route** (from laws to states; one discrete gate; pages excluded), but **not a reduction in strength**: S + local tomography + one gate (1.1) reaches the same world. NC0 is the real gain: strictly weaker than local tomography, since the real pair meets it.
R1's own "price" paragraph says this honestly; its sentence "one condition does the work of three" shouldn't go into a summary without it.

## Lean
C/Core.lean recompiled: no sorry, only standard axioms. `disc_pages` (weights for d=2), `no_shrink` ((p/q)^n >= 1/c for all n => p>=q), `no_linear` (small inequality) say what C claims, nothing more. No theorem 1.1-1.7 as a whole is in Lean; 1.2 has no Lean at all.

## Most serious objection to the whole
The premises removed come back as premises of equal strength: lasting joint sharpness <=> reversibility (given local tomography), NC <=> local tomography (given a gate). Real savings: (i) continuity of the INTERACTION follows from continuity of one-cell turns, (ii) connectedness may be replaced by faithfulness (NC0). Untouched: ball, all continuous reversible turns also while linked, products, finite dimension.
For an inside observer the memoryless contact in 1.5/1.6 is the weak point: an unseen environment normally has memory, then N steps are not Phi^N and the proof does not apply.
Label: **uniqueness, conditional** (1.1, 1.2, 1.4, 1.6); equivalence (1.5); necessity of C* or a substitute, by counterexample (1.7). No enforcement anywhere.

## Exact wording for a summary
"For ball-shaped cells with all continuous turns, whose pairs are fixed by joint local readings, a single discrete reversible contact that is not made of turns, reflections and exchange already forces three dimensions and the complex two-qubit pair; the interaction need not be assumed continuous. If local tomography is replaced by 'a law that looks like nothing or like a turn of one cell in all joint readings does nothing else', the real and the complex pair remain, again without continuity of the interaction; demanding the same for reflections leaves the complex pair, and is then equivalent to local tomography for all numbers that matter. All this rests on result 18."
