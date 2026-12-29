# BUILD 2: check of CRIT's contact-law result (verification only; 2.9 s; rec.py)
**Verdict: the results hold. No false claim found. One proof step is only hinted at (I fill it in), one quotation doesn't carry the whole step, and the headline should name the demand for a limit.**
## 1. Section 4
- **List for 16 points: right** (from memory, as with CRIT): 22 primitive groups, 20 affine, and A16, S16.
- **Primitive or "state of one cell is kept": right.** The stabiliser of a point in L x L is S3 x S3; S3 is maximal in S4, and no mixed group lies between. So rows and columns are the only block systems.
- **One-way step: right.** If state a moves the other cell differently from a', then for any pair (true state, wrong state) a local relabelling brings it to (a, a'). A helper set {s1,s2} that the difference moves then excludes the wrong state with positive chance. Three such exclusions name the state; a is only relabelled in a known way. *Unclear wording:* "with certainty after enough repetitions". It is a positive chance in each try. That is enough, since demand (b) speaks of *no* history.
- **Affine step: right, but the reason in brackets isn't a proof.** Filled in (PROVED): let T be the translations of G, T0 = V x V the local shifts (V = the four shifts of one cell). T0 is a 2-group acting on T, so it fixes some t other than 1; T0 is its own centraliser, so t lies in T0. T and T0 meet in a normal subgroup of L x L: V x 1, 1 x V or T0. Suppose V x 1. Then each element of T has the form (a,b) -> (a + c(b), b + r). Conjugating with a linear map A of cell 1 keeps r, so A c(b) + c(b) mustn't depend on b, for every A. Hence c is constant and T = T0. So G is affine in the given digits and section 2 applies. The order 11,520 = 16 x 720 fits.
- A16 contains the even one-way copies: right, both x and p can be copied.
- **5 or more states: the result holds, the quotation is too short.** That S_d wr S_2 is maximal says nothing yet on groups that contain S_d x S_d but not the exchange. The gap closes with a further known theorem (from memory): a primitive group with elements moving few points (here 2d of d^2) is of product or subset type or A/S (Liebeck-Saxl); for d = 5, 6 the finite lists. Please cite it so. Still "PROVED given quoted theorems".
- 2 or 3 states: right, and trivial: a two-answer property always has an answer that fits one state only.
## 2. Section 3, row "all 6": own program, ALL CASES
| order | contact | keeps the pairing | limit for cell 1 with a helper in cell 2 | control: helper wholly known |
|---|---|---|---|---|
| 36, 72 | no | yes | kept, kept | kept, kept |
| 576 (cell 1 acts on 2) | yes | no | **broken** | broken |
| 576 (cell 2 acts on 1) | yes | no | kept | kept |
| 720 | yes | **yes** | **kept** | broken |
| 20,160 | yes | no | broken | broken |
**Six groups, same orders: confirmed.** One difference to spell out: a one-way group breaks only the cell that acts. For "broken" in both cases the question must be put to *either* cell (mirror image). CRIT means that, by "any two cells of one kind", but section 2 should say it. I didn't recount the other rows.
## 3. What is put in by hand (sections 1 and 6)
- **The limit is an input:** said clearly in 1(b) and in the last lines of 6 ("not derived"). **Too weak in the headline:** results 1 and 2 say "forced" alone. Suggested: "Given that a limit is demanded, the pairing is forced."
- Missing in the closing list for P1, though used in the text: start content uniform and unknown; helpers whose partner digit is unknown, in any number; contacts of two cells at a time, usable in both orders and as often as wanted; local maps available on each cell separately; plans may choose by facts (P13 is named).
- Also by hand: reversible laws on finitely many states. Without them there is no group.
## 4. SM.md line 110 (rule: right partner i+2 if x_(i+1)=0, else i+1)
- **Holds.** Own check, all states, q=3, L=5 and 6: i depends on i+2 in some states, i+2 never on i.
- **Could be sharper:** in single states mutuality already fails for L=4 (56 of 81 states; L=5: 211 of 243). There i+2 does depend on i, but in other states. The reason: when x_(i+1)=0, site i no longer adds i+1, yet i+1 still adds i.
- **Unclear:** "non-linear f needs the same mutuality in every state". For finite digits it isn't said what "keeps the pairing" means for a non-linear step. Say only: "influences aren't mutual, so our argument doesn't give the pairing here". Not: "the pairing is refuted".
- The linear statement (pairing kept exactly if M is symmetric) is right.
