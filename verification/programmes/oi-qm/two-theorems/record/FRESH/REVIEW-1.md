# REVIEW-1: independent review of note.md
Basis: note.md only. Marks: [P] proved here, [C] calculated by my own program (exact dyadic numbers), [M] from memory, [S] suspected.
Not checkable: all Lean statements (no Lean file supplied) and the literature statements in section 5.

# THEOREM A
**1. Line by line.**
- Lemma 1 (47-50): right, given A1, A4 for *every* sorted state, and A5 (Bob may ask first). Lemma 2 (54-57): right.
- Bound (66-68): right. Recalculated: (0,0),(1,1) with a+b, (0,1) with a-b; half sum + third = (u^2+v^2)/2 <= 2. Line 70 (minus sign elsewhere) right.
- Corollary 1: algebra right (uu'+vv'<=4, uv'+vu'<=4); one bystander gap, A-4. Corollary 2: right (ru+qv<=2, qu+rv<=2).
- Examples: (a) right. (b) recalculated: XX=XP=PP=1, PX=-1, S=4 [C]; the stabilizer argument for no negative chance is right. (c), (e) and the row for A5 right. (d) doesn't show what the table says, A-3.
- I found no counterexample that obeys A1-A6; the proof is complete. 20000 random tables (a,b,beta) respected the bound, maximum 4.0 [C].

**2-4. Findings by weight.**
- **A-1 (circularity, main objection) [P].** Given A1 and A5, premise A4 is *equivalent* to the joint measurement which the abstract (line 6) and line 272 say is not assumed. A4 => joint measurement: do C, ask X_2 and P_1. Conversely, let any device on the pair give (a,b) with <a>=<X1X2>, <b>=<P1P2> for every state. Let C := "run it, then prepare cell 2 with X=a and cell 1 with P=b, all else fair coins". This C satisfies A4 exactly, and A5 if the device does. So A4 has no content beyond "the two agreements can be learned together". The measure-and-prepare act copies nothing back (X_1 and P_2 become coins). Theorem A therefore uses joint measurability, not reciprocity. Section 3.6 half admits this; the abstract, title and 272 don't. If A4 is removed nothing is left (example (a), S=4). What does remain new in form: Lemma 1, i.e. a rule for the pair alone passes to linked pairs.
- **A-2 (A3 can be weakened; line 117 calls this "not known") [P].**
  (i) It is enough that the links are independent and alike *given a common hidden cause* L. Then <a beta>=E[e_0t e_0t'], <b beta>=E[e_1t e_1t'], so E[u_L^2+v_L^2]<=4, and by Jensen u^2+v^2<=4. By a de Finetti argument this should cover links from unlimited exchangeable families [S for no-signal tables; the finite step is P].
  (ii) Generally let D_s(t,t') = <Q Q' b_t b'_t'> - e_st e'_st' (Q=X for s=0, P for s=1). With A2: u^2+v^2 <= 4 - Delta, Delta = sum D_0(t,t') + sum (-1)^(t+t') D_1(t,t'). So only Delta>=0 is needed, not full tables. Example (c) has u=v=3/2, Delta=-1/2 and meets this with equality: it works by *negative* covariance.
- **A-3 (A6 is not a separate premise) [P].** A5 says the joint table is the same if Bob asks after Alice has finished. Her table then can't depend on his later choice (only assumption: later free choices don't act backwards). So A5 => A6. Example (d) violates A5 as well (the note says so in brackets), hence it is no witness for "A6 dropped". Delete A6 or restate A5 as "Bob may ask first" and keep A6.
- **A-4 (bystander in Corollary 1).** The turn on A_2 is required to respect Bob (A5), but one needs <X_1 P_2 beta>, with A_1 a bystander on Alice's side, and that link 1 and the turned link 2 are still independent. Add: "T acts on link 2 only and keeps A3". Easy repair.
- **A-5 (hidden strength of "every state").** Lemma 1 needs A4 on all states that Bob can steer to, including post-quantum ones. C is then affine on such ensembles, so "not assumed: linear" (line 43) is misleading: linearity of the two rows is implied by A1, A4 and A5.
- **A-6 (robustness, open item 4 of section 6, is easy for A) [P].** If both rows hold up to delta for every state, each <a beta>, <b beta> shifts by at most delta, so u^2+v^2 <= 4+8 delta and S <= sqrt(8+16 delta).
- **A-7 (A2).** Can be dropped at the price uu'+vv'<=4; only the numbers e_st have to agree, as stated.

**5. Known? [M]** The inequality: Uffink. The mechanism: Cabello's two-copy argument; by A-1 his step III and A4 are the same premise on Alice's side, so Theorem A is close to an equivalent restatement with a neater, averages-only proof and a one-sided premise. Corollary 2 with q=r: "a joint measurement of X, P with sharpness r exists => S<=2/r" is, as I remember, the result of Banik, Gazi, Ghosh and Kar (2013, "Degree of complementarity determines the nonlocality in quantum mechanics"); see also Wolf, Perez-Garcia, Fernandez (2009) and Busch, Stevens (2014). These aren't cited; line 272 lists it under "we add". Check before circulation.

**6. Verdict A: correct as stated under A1-A5 (A6 redundant).** Repairs in presentation: A-1 (abstract, 272), A-3, A-4, citations. Ready for a specialist: after changes.
*Strongest objection:* A4 is, line for line, the existence of a joint measurement of X1X2 and P1P2, so the bound is derived from the known two-copy premise and not from reciprocity.

# THEOREM B
**1. Line by line.**
- (D), (M): right. Sorting and mixing are derived from (1) with more cells, not smuggled in. (3), (4): right.
- Step 1: right; relations 2 and 3 recalculated. |A|<=1/2 and |B+F|<=1 contradict A(B+F)=1. Relation 1 (A^2+BF=1) is not needed.
- Step 2: right; all seven Y parts are covered. Step 3: right, also for linked cells through B4. Step 4: right; the mirrored case (start (P_a,Y_b), sort by P_1) checked too.
- Step 5: right; pi respects the letter product, (6) and all entries m(R) recalculated. Step 6: right; both eigenvalue inequalities and boundedness by the 36 product tables hold.
- Step 7: right in its conclusion. All 32 sign choices run: each line fails exactly when its relation fails; exactly the two rules of (2) survive [C]. One wrong number, B-4.
- 4.2 right. (c), (d: 122 tables), (e: 60 tables for each of eight rules) reproduced, none negative [C]. Proposition 4.5: sequence reproduced, r'=4r^3 with chance 1/4 [C]; quantum part right.
- I found no counterexample that obeys B1-B7.

**2-4. Findings by weight.**
- **B-1 (two rows of the premises are redundant) [P].** X1X2 -> X2 and P1P2 -> P1 follow from the rest. If X_1 is surely a, new X1X2 = a*new X_2, so new X1X2 = X_2+W with W only in words having P or Y on cell 1. On (P_a,X_b) and (Y_a,X_b) its size is at most 1, so W vanishes there; same for P1P2 on (P_a,X_b), (P_a,Y_b). These are the only uses in Steps 1-5 (items 2, 3 of Step 1; both sortings of Step 4). C-bar then has the full rows and Step 6 gives C = C-bar, so W=0. Premise needed: the four single rows X_1, X_2, P_1, P_2, i.e. five of sixteen rows, not seven.
- **B-2 (each of these four rows is needed) [P, C].** Controlled-NOT followed by dephasing one qubit (keep only P_1, only X_1, only P_2 or only X_2) breaks the row for X_1, P_1, X_2, P_2 respectively and keeps the other three. It is a quantum operation, so B1-B4 and B7 hold, and it isn't one of (2). So the two rows of A4 alone don't give Theorem B.
- **B-3 (circularity).** Much qubit structure is in the premises: four numbers per cell and sixteen per pair (B1); three alike questions with six states in which one answer is certain and *the other two averages are exactly 0* (B3); unlimited independent copies; one matrix that ignores all links (B4). For either survivor the product structure XP~Y is not assumed; it does come out, and so do the pattern pi, reversibility and the link u=epsilon. Without B1, B4 or B6 the note's own examples show failure. So the content is: "within a two-bit/qubit kinematics, the contact is one of two". The abstract omits B3, the unlimited copies and the bystander clause; it should name them, since with two cells there are eight rules (e).
- **B-4 (wrong number, line 207) [C].** For line 4 of the Step 7 table the negative chance is -1/2, not -1/4: X_2=P_1=1 surely, P_1X_2=-1 gives (1-1-1-1)/4 on two cells, and the three-cell table also reaches -1/2. Only line 3 gives -1/4. Harmless.
- **B-5 (B7 can be weakened) [P].** Y -> eta*Y with any real eta suffices. (Y_a) gives |eta|<=1; if |eta|<1, powers T^2k tend to E, against Step 1(ii); so eta=+-1. More general rows Y -> alpha+beta X+gamma P+eta Y: open [S].
- **B-6 (state with certain Y).** Used in Steps 3-7 (|g|<=1, sorting, boundedness by 36 tables). The note rightly says that dropping it is unproved.
- **B-7 (limits).** Steps 3 and 6 use sequences of unbounded length and unboundedly many fresh cells. The theorem gives no finite test and no version with errors; say so beside B3.
- **B-8 (status table).** Steps 1-4 and general Step 6 are paper only, and these carry the claim "no reversibility, no finite list". The Lean version assumes reversibility and flips. The table is honest; the abstract could say it.

**5. Known? [M]** Closest: Coecke-Edwards-Spekkens (the same two survivors, Z2xZ2 against Z4); Hoehn's sign alternative; the literature on reversible dynamics in locally tomographic theories. Not equivalent in other words as far as I can tell: the route from positivity plus four linear rows to a signed permutation, without assuming reversibility, is not one I recall. Novelty can't be certified from memory.

**6. Verdict B: correct as stated under B1-B7; also with only four of the six rows of B5, B6 (B-1).** Repairs: B-4; recommended B-1, B-2, B-5 and a fuller abstract. Ready for a specialist: yes, after these small changes.
*Strongest objection:* local tomography with three unbiased alike questions and context-free linear contacts already fixes a bit/qubit frame, so the theorem classifies one gate inside that frame rather than explaining the frame.
