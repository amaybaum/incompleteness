# REVIEW-2: second reading, note-2.md
Basis: note-2.md and my own REVIEW-1.md. [P] proved here, [C] calculated by my program (exact dyadic numbers), [M] from memory. Lean files and literature statements were not checkable.

## 1. Theorem B, new proof: I could not break it
- **Lemma 0**: right. W has only words with P or Y on cell 1; the two sign cases kill it on (P_a,X_b), (Y_a,X_b).
- **Step 1**: right, and stronger than the old Step 1. F_i acts on x and p without other parts, so sum c_i = sum c_i x_i = sum c_i p_i = 0 removes every word but Y1Y2, also Y1 beside I, X, P (sum over j). |h(Y1Y2)|<=1 needs the four starts (Y_a,Y_b), hence B3 for Y. For both rules w_ij(Y1Y2)=u c_i c_j and h(w_ij)=c_i c_j reproduced with the F_i built from real contacts with fresh cells [C].
- **Step 2**: right. It needs v and v' as independent partners, both ways round; B3 and B4 give that. Only entry of (v-v')x(v-v') is t^2 at Y1Y2.
- **Step 3**: right. g_+ g_- = -1 from (i,j)=(1,0); the mirrored case uses (2,0). |g_b|<=1 then makes both signs.
- **Steps 4, 5**: right; as in the first version, with inputs now supplied by Lemma 0 and Step 3. No turn and no undoing enter.
- **Step 6**: all 16 sign choices run: each line fails exactly when its relation fails; chances -1/2, -1/2, -1/4 as printed [C]. Two-cell count 56 for each of 16 choices reproduced [C].
- **Corollary (turn)**: right; for u=1,-1 and eta=1,-1,1/2,0 only eta=u stays non-negative [C].
- **4.4(c)**: right; each rotation breaks exactly one row. **4.5, single odd cell**: proof right; 1500 random runs on four cells gave no negative chance [C]. The partner with x=p=y=1 gives (1-2r)/4, right.
- **B-new-1 (table 4.4, "B3 certain Y: not known") [P, C].** Something is known: (2) fails as stated. Let Y' be a blurred Y, Y'=kY with 0<|k|<1 (quantum rule for the rest). B1, B2, B4-B6 and B3 for X and P hold, but P1X2 -> -(1/k^2) Y'1Y'2, e.g. factor -4 for k=1/2. So certain Y is needed at least to fix the scale of Y. Open is only whether anything else than rescaling appears.

## 2. Theorem A, changed parts
- J, Propositions 1 and 2, Lemma 1 with lambda, the bound with Jensen, Corollary 0: right. lambda must be independent of Bob's choices; the note says so. Remark with Delta: right for equal averages; all four choices of Bob are used.
- Corollary 1 with J': recalculated; the four signs give uv'+vu' (identity checked on 1000 random cases) [C]. Corollary 2: right; for q=r J alone suffices.
- Example (d) is now a true witness: Bob asks first, A1, A2 and J hold, a and b separately are fair, ab=(-1)^(t+t'). So A3 is independent of the other premises. (b), (c), (e) right.
- Section 3.7: the three events are exclusive; the inequality, |a-b|=1-ab and w^2+(4-w)^2+4<=16 <=> S^2<=8 recalculated, right.
- **A-new-1 (wording, 3.6(a)).** "the rest keeps its marginal" must mean the marginal of the table *after* x_2 -> x_1x_2; otherwise the first row of (C) fails when P is asked on cell 1, and there is a signal. The first version said this clearly.

## 3. My earlier findings
| Finding | State |
|---|---|
| A-1 (joint question is the premise) | answered fully: J, Propositions 1, 2, abstract, 3.7 |
| A-2 (weaker independence) | answered; de Finetti part rightly marked unproved |
| A-3 (A6 redundant, example d) | answered: Bob asks first, new example |
| A-4 (bystander), A-5 (hidden linearity) | answered (J', line 94; line 48) |
| A-6 (errors), A-7 (unlike links), citations | answered; [17] cited, Corollary 2 credited |
| B-1, B-2 (four rows enough, each needed) | answered; the new examples (reversible rotations) are better than mine |
| B-3 (frame, abstract) | answered ("What is put in", abstract) |
| B-4 (wrong number) | answered |
| B-5 (turn) | answered and surpassed: turn no longer a premise |
| B-6 (certain Y) | answered as open; see B-new-1 |
| B-7 (no finite test), B-8 (status of Lean) | answered |

## 4. Verdicts
- **Theorem A: correct under A1, A2, A3, J.** Ready for a specialist: yes, as a remark, after the one wording repair. *Strongest objection:* J is the known two-copy premise; the theorem reformulates Cabello's argument, as the note itself says, and gives no reason why J should hold.
- **Theorem B: correct under B1-B6.** Ready for a specialist: yes; B-new-1 is a one-line change. *Strongest objection:* B1, B3 and B4 already fix a frame of four numbers per cell with three unbiased questions and link-blind linear contacts, so one gate is classified inside a bit/qubit frame that is not explained; and the proof needs unlimited cells and exact rows. Whether it is new I can't certify; I know of no equivalent theorem [M].
