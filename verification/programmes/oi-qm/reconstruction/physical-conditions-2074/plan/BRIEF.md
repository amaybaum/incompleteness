# Common brief (sealed at start, 27 December 2026)
Programme question: which independently justified physical conditions would make observers who live INSIDE a world recover quantum mechanics?
"OI" (observational incompleteness): the world has a definite state and a law; an observer is a part of that world and can't access the complete state.

Established before (use freely, cite as "given"):
G1. Every finite table of record statistics has both a classical hidden-state realisation and a quantum one. So being representable selects nothing.
G2. Law with fixed nearest neighbours, settings acting at one step on separate regions, readouts outside the other's cone, setting-independent start: ordinary Bell limit |CHSH|<=2. The paper leaves open "preparation-indexed links" (which cells are neighbours depends on the state).
G3. Take two carriers, each the sphere S^2 (hidden pure state = Bloch vector), all readings affine in each vector. Any bijection of S^2 x S^2 that preserves the span of multi-affine functions is a product of local rotations and possibly a swap: no interaction. Not covered: irreversible, random (Markov kernels), shared/holistic carriers.
G4. A, B fair bits, C=A xor B. If one apparatus holds two co-existing records with guessing advantages a (for A) and b (for B), and its complete record says nothing about C, then a+b<=1. Two ALTERNATIVE readings are not covered.

Do NOT silently assume: reversible microscopic law, linear microscopic law, finite total state space. If used, write it down as an extra assumption.
Keep apart, for each result: REPRESENTATION / NECESSITY / SUFFICIENCY / PHYSICAL ENFORCEMENT (does a law bring it about?) / UNIQUENESS.

Way of working
1. Breadth, about 3 minutes: list at least 4 really different routes in BFS.md, with your expectation and the cheapest thing that could refute it. Write your expectations BEFORE computing.
2. Do the cheapest decisive counterexample first. Then go deep on the best one or two routes. Prefer a small exact theorem or an explicit example with all numbers over general talk.
3. Look actively for unexpected and stronger results outside your question. Mark them "UNEXPECTED".
4. For the central statement: an exact proof in PROOFS.md; a small exact check program (Fractions/sympy; no floating point for exact claims); a Lean 4 file for its finite or algebraic core if feasible (core Lean 4.33 without Mathlib: use decide, omega, simp, induction; end with #print axioms). Say honestly what the Lean statement covers.
5. Attack your own best result: which hypothesis does the work? Is the restriction only put in by hand? Is it known in the literature (say from memory "known", "probably known", "don't know"; no web search)?
6. A failed route is a result: record why it failed.

Return: REPORT.md in your folder, at most 2 pages: the results (each with exact hypotheses, label from the list above, standing: proved on paper / computed exactly / Lean / argued), counterexamples, failures, what is known, the single most valuable next step. Your final message: at most 250 words, plain.

Rules
- Work only in your folder. Don't read other folders, the repository checkout, GitHub, the web or earlier transcripts. Don't start agents. Don't write to GitHub.
- Every program and Lean run goes through: run.sh <your letter> <lean|other> <max seconds, at most 40> <command>. Shared CPU caps for everybody: Lean 300 s, other 200 s. Your fair share is about 45 s Lean and 30 s other. Thinking and paper proofs come first.
- Finish within 17 minutes of wall time. Hand in what you have at that point.
- Aim for truth, not for support of OI. A clean refutation is worth as much as a positive result.
