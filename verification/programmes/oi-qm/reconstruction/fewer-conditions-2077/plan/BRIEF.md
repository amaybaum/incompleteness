# Round 2: common brief (fixed at the start, 27 December 2026)
Aim: **fewer independently assumed physical principles for quantum mechanics.** An observer is part of the world and can't see its complete state ("OI").
Read-only material of round 1 (allowed): folder P = WT/qf/verification/programmes/oi-qm/reconstruction/physical-conditions-2074 . Useful: ASSESSMENT.md (table row 18), CORRECTIONS.md, later-returns/A5/PROOFS.md, later-returns/A6/PROOFS.md, criticism/K2/VERDICT7.md + VERDICT8.md + OWN8.md, criticism/K1/VERDICT7.md + VERDICT8.md. Reports contain errors listed in CORRECTIONS.md.

## The central theorem of round 1 (T18), exact
Setting. Cell = unit ball in R^d, d>=2; readings e_u(a)=(1+u.a)/2; all turns SO(d) available as reversible laws, also while the cell is linked. Pair: finite-dimensional compact convex state body; products a x b can be prepared; joint local readings e_u x e_v exist. M = the numbers fixed by joint local readings (dimension (1+d)^2). E = further numbers that can influence M after some law.
 H1 the reversible pair laws form a compact group G that is CONNECTED (each can be run continuously from doing nothing), closed under composition, containing the turns.
 H2 "C*": a turn of one cell alone changes no number in E.
 H3 some law in G isn't a product of turns.
Conclusion: d=2 and exactly one further number, the pair is exactly the pair of real quantum bits; or d=3 and none, the pair is exactly the pair of complex quantum bits (up to the orientation of one ball).
Proof idea: first order at the zeros of product readings puts every generator into aut x aut with aut={1, turns J_A, boosts B_w}; second order kills everything unless d=2 or d=3; for d=3 the survivors are J_u x B_w +- B_u x J_w.
 Without connectedness: false. World "store/recall": pair = visible part + stored copy (weights p,1-p), T exchanges them; turns act on the visible part.
 T19: each one-cell motion other than rest conserves a non-constant reading <=> d odd. So with T18 only d=3 remains.
 T21: S^2+4D^2<=8 for a ball-shaped system (also given any results elsewhere), D = correlation of a third party's record with a sharp reading, S = Bell value with a partner. But the ball alone allows two partners to violate Bell at once (2.165 each).
 Equivalent to C*: "a turn of one cell that no joint local reading notices changes nothing" (N).
 Label world: qubits read only in the (x,p) disc, each with a private random bit z that nothing reads, contact exp(-i t Y1Y2/2), Y=sigma_y z. It violates C*, 4 further numbers, no Bell violation if read cells are replaced by fresh ones.

## Keep apart in every result
REPRESENTATION / NECESSITY / SUFFICIENCY / PHYSICAL ENFORCEMENT (does a law bring it about?) / UNIQUENESS. Every premise is written down. Not to be assumed silently: reversible, linear or finite microscopic law, continuity, local tomography, no signalling, that a law exists for a single step only or continuously.

## Way of working
1. About 3 minutes: at least 4 different routes in BFS.md with your expectation and the cheapest refutation of each, BEFORE computing.
2. Cheapest decisive counterexample first, then deep on one or two routes. A small exact theorem or an explicit example with all numbers beats general talk.
3. Look for unexpected and stronger results, especially ones that remove an assumption or explain two at once. Mark them UNEXPECTED.
4. Central statement: complete proof in PROOFS.md; small exact check (Fractions/sympy or modulo a prime; no floating point for exact claims); Lean 4.33 core file without Mathlib for its algebraic heart, ending with #print axioms. Say exactly what Lean covers.
5. Attack your own best result. Which hypothesis does the work? Put in by hand?
6. A failed route is a result.
Return REPORT.md (at most 2 pages: results with exact hypotheses, label, standing; counterexamples; failures; known from memory?; most valuable next step). Final message at most 250 words, plain.

## Rules
Write only in your own folder QG/<letter>. Read only this brief, your TASK.md and folder P (not the other letters' folders, not the repository's other parts, GitHub, or transcripts). No agents. No web (except L). Every program and Lean run through QG/run.sh <letter> <lean|other> <max seconds, at most 40> <command>. Your share: 35 s Lean, 30 s other. 18 minutes of wall time at most; hand in what you have. Truth, not support of OI: a clean refutation is worth as much as a positive result.
