# Round 3: common brief (fixed at the start, 28 December 2026)
Question: does being an observer INSIDE the world explain Principle 2 (records), or weaker conditions from which it follows?
Reading allowed: folder READ only. CellsBasic.lean = the exact frame and principles (start here). THEOREM.md = proof on paper. PLAN.md = the approved plan. ASSESSMENT.md (tables of results, "result 39" etc.), CORRECTIONS.md, LEAN.md, LITERATURE.md (E only, in its second task).

## Principle 2, split
A contact g of a cell (first) and a like cell, the recorder (second), belongs to a sharp question e_a. a' is the opposite of a.
 a  such a contact exists for EVERY sharp question
 b  g keeps the statistics of e_a, whatever the pair state
 c  one sharp start r of the recorder: afterwards a reading f of the recorder tells a from a' with certainty
 d  one sharp start w of the recorder: afterwards the recorder is the same for a and a' ("blank stays blank")
 e  g can be undone: it maps the pair's body one-to-one onto itself, and the inverse is a contact too
 f  undoing also works when cell and recorder are linked to other systems
Other principles: 1 exact questions, 3 a sharp cell is linked to nothing, 4 nothing covert, 5 a pair stays a pair, 6 halving.
Known identities (principles 1, 3 with b, e): g(a x y) = a x U(y), g(a' x y) = a' x U'(y); U, U' are symmetries of the body K and fix its centre; V = U^-1 U'. c says V swaps r and r'. d says V fixes a SHARP state w. With w the cell undergoes a symmetry B (stays sharp); with r it is blurred to D.

## Remarks of the plan (being checked by the critics now)
R1. Classical bits with one-to-one laws meet a, b, c, e, f but not d: V swaps the two sharp states. Principle 1 excludes the classical bit.
R2. The even mixture as recorder start is blank automatically, but blurs the cell.

## The observer test
A world counts as a counterexample only if it contains observers who can measure (get an answer that depends on the cell), keep the answer, use it to predict later answers, and go on observing. Say in two lines how.

## The five tests for "physical derivation"
1 plain statement (no symmetries of state space, no quantum words); 2 independent reason: an inside observer can test it, or it follows from being part of the world; 3 not equivalent, given the rest, to what it explains; 4 not circular: nothing used that was itself derived from principle 2 (roundness, turning!); 5 it can fail: name the world. For d: where does the classical bit drop out?
Otherwise the label is: weaker assumption / reformulation / counterexample / open. Propose a label; critics decide.

## Way of working
1. About 3 minutes: at least 4 different routes in BFS.md, each with your expectation and its cheapest refutation, BEFORE computing.
2. Cheapest decisive counterexample first, then deep on one or two routes. A small exact theorem or an explicit example with all numbers beats general talk.
3. Look for unexpected and stronger results. Mark them UNEXPECTED.
4. Central statement: complete proof in PROOFS.md with every hypothesis written out. Exact checks only (fractions, sympy, modulo a prime); no floating point for exact claims. If the heart is short: a Lean file, ending with #print axioms. Lean 4.33; `import QMR.Basic` gives the frame in namespace QMR (World, Exact, Record, ...), and Mathlib modules can be imported. Say exactly what Lean covers.
5. Attack your own best result. Which hypothesis does the work? Put in by hand?
6. A failed route is a result.
Return REPORT.md (at most 2 pages: results with exact hypotheses, proposed label, standing; counterexamples with observer test; failures; what you knew from memory as already published; most valuable next step). Final message at most 250 words, plain language.

## Rules
Write only in your own folder Q3/<letter>. Read only BRIEF.md, your TASK.md and READ (not the other letters' folders, not the repository, GitHub or transcripts). No agents. No web (except E in its second task). Every program and Lean run goes through Q3/run.sh <letter> <lean|other> <max seconds, at most 40> <command>; Lean: `Q3/run.sh B lean 30 lean file.lean`. Your share in the first task: 40 s Lean, 25 s other. 17 minutes of wall time at most; hand in what you have. Truth, not support of the programme: a clean refutation is worth as much as a positive result. Say openly where you assume quantum theory, complex numbers or a one-to-one world.
