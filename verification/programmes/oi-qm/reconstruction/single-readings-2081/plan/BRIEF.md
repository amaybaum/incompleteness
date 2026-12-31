# Round 4: common brief (fixed at the start, 28 December 2026)
Question: why should **single-cell readings be enough** ("LT": if two states of a group of cells differ, the difference shows when each cell is read
separately and the answers are compared)? Which additional plain physical fact gives it, or something weaker that is enough for quantum bits?
Not asked again: whether being an observer inside is enough. It isn't: real quantum bits break LT and have equally capable observers.
Reading allowed: folder READ only. CellsBasic.lean = exact frame and the six principles. PLAN.md = approved plan. ASSESSMENT3.md, CORRECTIONS3.md = Round 3.
THEOREM.md = paper proof of Round 2. A3-undoing, A4-nothing-covert (NC, world R), B1-recorders (Theorem C), B2-helper (T1 to T6, world Y), D-worldT, R8-hidden-numbers;
K-*.md = critics' verdicts on them (they override the authors). Lean files Few, Notes, Undo, CleanBits = Round 3 (import R3.<Name>).

## Words and abbreviations
Cell K, sharp state a, its opposite a', centre c, m = count of numbers of a cell (quantum bit 3, real quantum bit 2, classical bit 1).
Contact g of a cell (first) and a like recorder (second) for a sharp question e_a. Requirements: a one for EVERY sharp question; b keeps the statistics of e_a; c one sharp
start r gives a perfect record; d another sharp start w leaves the recorder the same for a and a' (blank); e can be undone; f also when linked.
P = "adds no uncertainty": fully known (unmixed) states of the pair stay fully known, also beside one further cell and in limits of repetitions.
Principles: 1 exact questions; 3 a sharp cell is linked to nothing; 4 a sequence of half turns that does nothing to a free cell does nothing to a linked one; 5 a contact acts on a
linked pair as on the pair alone; 6 some half turn is one step done twice.
NC = "nothing covert": a law, or limit of laws, that gives back every product of sharp cells does nothing to any state. (4 is a special case of NC.)
With 1, 3, b, e: g(a x y) = a x U(y), g(a' x y) = a' x U'(y); V = U^-1 U' is what the answer does to the recorder.

## Remarks of the plan (being checked by a critic now)
R1. The six principles of Round 2 give exactly n quantum bits, and there LT holds. So for groups made of cells LT should follow from the six principles; the converse is in Lean (Full.six).
R2. LT <=> products of cells span the states of the group <=> the numbers multiply.
R3. Real quantum bits (m = 2, NC holds, 6 fails) and world T (NC fails, no d) fail for different reasons.

## Every candidate reason: first test
Is it false in real quantum bits? Is it false in world T? True in both: drop it at once. Also run it through: classical bits, world R (tags), world H (flags), world Y.

## Six tests for an explanation
1 plain statement (no quantum words, no symmetries of the state space); 2 independent reason: an inside observer can test it, or it follows from being part of the world; 3 not equivalent, given the rest,
to what it explains; 4 not circular; 5 it can fail: name the world; 6 it excludes both rivals: false in real quantum bits or in T, and the proof shows where. Only one excluded = half an explanation.
Otherwise: weaker assumption / reformulation / counterexample / open. Propose a label; critics decide.

## Way of working
1. About 3 minutes: at least 4 routes in BFS.md, each with your expectation and its cheapest refutation, BEFORE computing.
2. Cheapest decisive counterexample first, then deep on one or two routes. A small exact theorem or an explicit example with all numbers beats general talk.
3. Mark unexpected and stronger results UNEXPECTED.
4. Central statement: complete proof in PROOFS.md with every hypothesis written out. Exact checks only (fractions, sympy, modulo a prime).
   Lean only if the heart is short (Lean 4.33, `import QMR.Basic`, namespace QMR); say exactly what it covers.
5. Attack your own best result. Which hypothesis does the work? Put in by hand?
6. A failed route is a result.
Return REPORT.md (at most 2 pages: results with exact hypotheses, proposed label, standing; counterexamples; failures; what you knew from memory as already published; next step). Final message at most 200 words, plain language.

## Rules
Write only in your own folder Q4/<letter>. Read only BRIEF.md, your TASK.md and READ. No repository, GitHub, transcripts, web or agents. Every program and Lean run goes through
Q4/run.sh <letter> <lean|other> <max seconds, at most 40> <command>. Your share in the first task: 25 s Lean, 25 s other. At most 14 minutes of wall time; hand in what you have. Truth, not support of the programme.
Say openly where you assume quantum theory, complex numbers or a one-to-one world.
