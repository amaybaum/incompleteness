# BY: review of line B2

*2 January 2027. Own proofs of T1–T3 were written before opening B2 (`REBUILD.md`). Then B2's `check.sh` ran once: the same output as its log. Mine: `Budget.lean` (core Lean, standard axioms), `check.py`, `check.sh`, `check.log`. CPU 13.5 s. Tags as in the common brief.*

**Verdict.** The mathematics stands: T1, T2 and T3 hold, and every Lean statement says what it should. Four sentences in the report go further than their proofs, and two entries of the table of ways out are wrong.

## Confirmed
- **`one_copy`**: same bound, same two conditions, each needed, tight [own proof]. Two additions. (a) If P's question can't be read by C and K when C is asked Z either, then ε₀ = ε₁, so the bound is simply 2 + 4ε. (b) All terms of S must come from runs in which the copy *exists*.
- **`ordinary`**: right for every finite plan that leaves K alone. It speaks of the time *after* the copy was made, not before.
- **`no_order_bound`**: right. Half the condition is enough: an answer of C that P's earlier contact doesn't alter. It is Bell's theorem. Free choice, one result per question and no dropped runs are assumed.
- **41.4 %** (runs in which some answer depends on the far question) and **14.6 %** (with all four setting pairs equally common overall).
- **Birth contact in Z: silent for all plans** [proof + sample]. Last round's proof covers links present at the start. One line extends it: a birth overwrites both carriers, kills their old links and uses a fresh digit, so each live half still holds one digit nobody has read, and only one of its bits ever goes on. Own version: 0 of 20,000 long random plans with four links show the far act; both controls do. Conditions: the digit stays secret, and carriers handed over later aren't covered.

## Corrected
1. **"One copy makes matter ordinary" is too strong.** The theorem limits only Bell tests that use the *copied* question. Counterexample [finite]: Z is always +1, so a perfect copy exists, while X and Y give S = 4, silently. *Replace by:* "A copy of the answer to Z takes the surplus from every Bell test in which Z is one of the carrier's two questions. Tests with two other questions aren't limited by it."
2. **"Any copy, anywhere" must leave out the partner.** In the fresh pair of B2's own ledger the partner is a sure copy of every question. *Replace by:* "anywhere outside the carrier and the partner, and present in the runs that are counted".
3. **"Organisation decides, not the law" is only half fair.** Shown in general: in a silent law a copy removes the surplus. That the surplus exists without a copy is supplied by the law; in the ledger it was written in by hand, so by decision rule 4 the coexistence is an engineered simulation. *Replace by:* "The law decides whether matter of the second kind is possible at all. Where it is, organisation decides, for tests with the copied question and for everybody who doesn't hold the last copy, which kind a carrier shows. Coexistence has been shown only in the ledger, whose question pattern was written in by hand."
4. **The 79.3 % and the table of traces are limits from silence alone.** Quantum theory is much stricter: a copy is right in at most ½(1 + √(2 − S²/4)) of the runs, so 50 % at 2√2 and 60 % at 14/5 [memory: the known bound on guessing]. A single 55 % trace already lowers S to at most 2.821. *Add:* "These numbers use silence only. In quantum theory one weak trace is enough to exclude 2√2."
5. **Waste.** That S > 2 and harmless export exclude each other holds only if the waste shows the answer. *Replace by:* "A silent law with S > 2 can't export a good copy of the answer: it is right in at most (6 − S)/4 of the runs."
6. **"A copy flying away at top speed is enough"** to make a record permanent: add "if nothing ahead turns it back".

## Refuted (table of ways out)
- **Dropped runs, 29.3 %, isn't the least amount.** It holds only if all four setting pairs lose the same share. In general the average lost share is at least **(S − 2)/4 = 20.7 %** [Lean `lost`], and a local example reaches it [finite; 1/5 at S = 14/5, where B2 says 2/7]. *Replace by:* "20.7 % of pairs, (S − 2)/4; 29.3 %, 1 − 2/S, if all setting pairs lose equally. If pairing itself depends on both sides, for instance by arrival times, other limits hold."
- **Settings tied to the start: silence doesn't follow from locality.** Counterexample: C's setting equals a start digit that P reads out. *Replace "yes, if local" by:* "no: what P can read must also be independent of C's setting".
- **Doubled laboratories: "limit of the rounded rule: none" is wrong for long records.** Without influence, and if every life wins every time, a laboratory must exist in 2ⁿ versions after n open questions [proof; n ≤ 5 finite]. The room that can be reached in time t grows only as t³ on a fixed lattice with finite contents. *Replace by:* "none for a few questions; long unmerged records outgrow the room". Also, the "shared bit" isn't used by the theorem and can go.
- **Missing row:** chance that is joint by law. The far *result* matters, the far setting doesn't, and nothing says where the result comes from. This is the usual reading of quantum theory. B2's opening words ("one definite answer per asked question") hide it. Influence backwards in time belongs, by its statistics, to the tied settings.

## Does an observer with a record need both silences?
No, one is enough for his own sum. He counts the *record* k as the answer to Z and asks X in every run. Then S′ ≤ 2 + 2δ, where δ is how much the agreement of record and X answer tells about P's question [Lean `record`]. Only P's silence towards (C, K) enters, and of that only this one number. C's silence is needed to say that the record also stands for the answer C *would* have given if asked Z in that run. If P's answer and the copy are noted before C's question is chosen, this is nothing but "notes don't change later". Time order can't replace both conditions at once, so at least one real silence stays. In full, without assuming any silence [Lean `budget`]: surplus S − 2 ≤ 2(ε₀ + ε₁) + 2δ + (what C's question does to the averages of a·k).
*Sentence for the assessment:* "Whoever holds a copy of Z and then asks X has both answers in one run. His own statistics of record and X answer stay within 2 if the distant choice can't be read from them. To transfer this to runs in which Z itself is asked, C's choice must also leave partner and record untouched."

## "Who is linked is native, reach is law"
Sound as a division, not as an explanation. "Native" here means "made by a contact inside the world". The birth contact, its secret fresh digit and the far flip are all written in. *Replace by:* "A contact can decide who is linked. In every law we have, both this contact and the reach of the link are supplied."

## Known and possibly new [memory, no search made]
| Result | Standing |
|---|---|
| S ≤ 2 beside a perfect copy; (6 − S)/4 | known in substance: shared correlations (Masanes, Acín, Gisin; Toner), guessing bound 3/2 − S/4 without signalling (Pironio and others, 2010) |
| (S − 2)/2 of runs reached | known: cost of communication (Pironio 2003; Toner, Bacon) |
| tied settings; dropped runs | known kind (Hall; Garg, Mermin; Larsson). I don't know whether (S − 2)/4 has been printed |
| `no_order_bound`; doubled laboratories | Bell; Brassard, Raymond-Robichaud |
| only Z has sure copies on two carriers | known in quantum theory: uniqueness of three-part splittings (Elby, Bub); redundant records (Zurek) |
| `ordinary` for every adaptive plan from exchange alone; the budget without silence; `one_contact_blind` as a warning | perhaps new in form; elementary |

## Two perspectives
Outside: the theorems concern tables of chances and need no hidden contents (`no_order_bound` does). Inside: every premise of `one_copy` can be tested by the three places together, except that nobody can test "K untouched" for the future. Supplied: the copy, silence, free choice, and a law with S > 2. Better equipment: the bounds stay, but `ordinary` ends with the last copy.

---
# Recheck and stage 2
*Own run of the full wave law: `stage2.py`, `stage2.log` [sample]. B2's stage 2 was read, its programs weren't run again.*

## Recheck of B2's report
All corrections are entered and right. Left over:
- `check.py` and `check.log` still print "dropped at least 29.3 %" without the condition. Add to the printed line: "if all setting pairs lose equally; on average (S − 2)/4".
- "So a record with a preferred question takes at least three carriers" is shown in the ledger only. *Replace by:* "In the ledger a record with …".
- The file list doesn't name `BY/Budget.lean`, which holds `record`, `budget` and `lost`.

## Stage 2
**1. One contact, two jobs: only with a pump.** Without one, marks of strength 3 or 10 aren't copied at all (49 % wrong). With a pump as strong as the mark the copy works partly to well (5 % wrong at 3, 0 % at 10). The pump also needs a fixed phase and a set time, since these decide *which* contents are compared. |a|² + |C|² and |b|² + |C|² are conserved, so every gain is paid by the pump. And the contact doesn't switch jobs: it compares strong waves too, and copies weak ones with the same noise. *Replace by:* "With a strong pump of fixed phase, supplied by hand, one contact compares any two waves, and copies any wave with one background unit of noise."

**2. The boundary isn't strength.** It is the spacing of the marks, in *both* coordinates, against the background. Marks ±0.5 on q alone are copied with 0.03 % errors if body and helper are sharp in q (p wide). A body of strength 50 with two marks ±0.5 around that value gives 38 % errors. *Replace "What a body is depends on its strength" by:* "A body is ordinary for marks that lie far apart in both coordinates, measured in background units. This is a matter of preparation."

**3. Sorting is legitimate, at a price B2 doesn't state.**
- *Who reads?* A meter wave sharp in one coordinate, amplified by a strong pump. So it takes strong devices, as does every reading here. Per K waves: K − 1 meters, pumps and decisions.
- *The switch is missing.* The program picks the winner by a threshold (`np.where`). No contact for this was built, and the record's size varies from run to run. The exclusion falls without it too: fix the winner beforehand and keep only the runs in which all records agree, a share 1/K. In these known runs both questions are read.
- *Renewal limits it* [sample]. If each kept wave takes up a share l of fresh background per round, the error product stops near 2l: 0.08 at l = 0.03 after 32 waves, 0.2 at 0.1, 0.5 at 0.3. With full renewal between sorting and use, nothing is gained. Quicker meters are possible (95 % right also at a hundredth of the time) but need more strength, so renewal is a price and not a ban, unless it is faster than every contact.

*Add:* "The boundary A ≈ 1/√K holds without loss. With renewal l per round it stays at about √(2l)."

**4. Class statement: true, two hypotheses missing.** The proof also needs (iv) that the quiet body *stays* quiet until it is compared, and it covers only the runs in which quietness was shown. The conclusion forgets that (i) can fail as well; world Z escapes that way. *Replace the conclusion by:* "So exclusion inside a law with definite contents needs at least one of: the joint comparison isn't available; no body is ever quiet; nothing shows quietness without spoiling it; quietness doesn't last until use."

**5. Would a floor cure it?** That depends on what the floor limits.
- *A floor on the contents* (every background wave has exactly the same strength, only its phase is unknown): **no**. Reading q₁ − q₂ and p₁ + p₂ of two such waves then fixes q and p of *both* up to a choice of two, because two circles meet in two points [proof; sample, error 10⁻¹²]. The floor makes things worse. Nor does this law keep it: one contact with a pump turns strength 2 into anything from 0.3 to 15.
- *A floor on what can be known* (no preparation or record leaves less than one unit of area for q and p together): **yes**, by definition. But this is the uncertainty rule, a quantum premise in other words. With it, linear waves imitate the part of quantum optics with normal noise [memory: Bartlett, Rudolph, Spekkens]. Everything there has a local description: S ≤ 2, no odd sign.

*Replace "What is missing" 1 by:* "A reason why no contact can show more than one unit of area. Equal strength of all background waves isn't enough and would even reveal more. Put in as a premise, the limit on knowledge is the uncertainty rule itself."

**Sentence for the assessment:** "In a local wave law with random background and a strong pump supplied by hand, the same contact copies widely spaced marks and makes two comparisons of weak waves readable together, while linear devices can't read both single contents; a nonlinear device of the same matter that picks out quiet waves removes this exclusion as far as renewal of the background allows, so it is a limit of apparatus and not yet a law."
