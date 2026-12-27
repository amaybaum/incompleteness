# D as critic of E, stage 4. OWN-E.md came first; then E/REPORT4.md, E/check4.py, OUT/THEOREM.md. Own program: check8.py (exact).
| Item | Verdict | Change |
|---|---|---|
| e1 | **CONFIRMED** | State the premises: the same table at every use and in every context (no outside memory), half turns composable |
| e2 | **CONFIRMED WITH CHANGE** | True if principles 2 and 6 are read for the six sharp states. Say so |
| e3 | **CONFIRMED WITH CHANGE** | Wording must also cover readings; give the exact list below |

**e1.** Same proof as mine. L M = R L with L onto, so exp(2πik/N) is an eigenvalue of a stochastic n x n matrix M; its order divides a period <= n. Carried by Perron-Frobenius and by "what looks alike stays alike" (without it the visible turn isn't defined). Fresh random partners are covered, since they give a fixed table. A partner that remembers earlier runs isn't. The bound is necessary, not sufficient. E's "error 1/n², n² steps to notice" is an argument, not part of the theorem.
*Summary wording:* "If each half turn acts on n hidden states by a fixed table of chances, and two half turns make a turn by 2πk/N in lowest terms, then n >= N. A finite number of hidden states allows no irrational turn."

**e2.** I built all pure states from isotropic subspaces, not from orbits: 6, 60, 1080. Results: every contact (three questions, all cell pairs) keeps the sets; principle 2 holds for all three questions, with undoing, a perfect start, a neutral start and the half turn; principle 3: 0 exceptions; principle 5: 0 exceptions for the state, and 0 for the law (contact on 1,2 commutes with any result on 3 and leaves its chance alone). E's program didn't test this last clause. Principle 4 holds. Each half turn has exactly two one-to-one roots, all swapping their own question's answers. Largest CHSH 2.
Principle 1 fails only at boundary points inside edges and faces: a reading that is certain at an inner point of an edge is certain on the whole edge. For the six corners it holds.
*Summary wording:* "Toy bits meet principles 2 to 6, read for their six sharp states, and principle 1 for these six. They fail principle 1 only in the words 'every boundary state'. So those words are needed: without them a local classical world with S <= 2 passes." This doesn't say that the words alone carry everything non-classical; principles 2 to 6 are needed too.

**e3.** Logic right: theorem => pairs of quantum bits with all unitary laws up to limits => S > 2 is reached (2 sqrt 2 as a limit); Bell => S <= 2. No finiteness is used. Shared randomness left by an earlier contact is allowed, and so are chance laws.
*Summary wording:* "Given the six-principle theorem: suppose every cell carries its own hidden state, contacts and readings act only on the hidden states of the cells they touch, and the choice of readings is independent of the hidden states. Then the six principles can't all hold, however many hidden states there are."
Not excluded: hidden states that belong to pairs or to the whole, influence at a distance that sends no signal, dependent settings. So it is no statement against every hidden or deterministic world.

**Most serious objection.** e3 is Bell's theorem applied to the result; it inherits every premise of the six-principle theorem and adds nothing to its proof. e2 shows that the infinite demand in principle 1 (a sharp question for each boundary point) can never be confirmed by finitely many tests; E should say that next to the result. Known (memory): toy bits Spekkens; bound of e1 standard matrix fact, this use: don't know.
