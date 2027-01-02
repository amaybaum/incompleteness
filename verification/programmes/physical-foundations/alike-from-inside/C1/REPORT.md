# C1 · Does "alike stays alike" give the three-body rules, and the sign?

**Words.** *Table*: the averages of all products of single answers, one question per body, notes included. *Alike*: same table. *Link*: two bodies whose table isn't that of independent bodies. *Unlinked*: made from independently prepared bodies, also by mixing. *Full comparison*: XX, YY, ZZ in one run; *product* = XX·YY·ZZ, *odd* −1, *even* +1. *Sorted*: runs picked by an earlier answer. *Settled*: one answer is sure. *Helper*: a body carried from one body to the next and then read. *Half turn about Z*: reverses X and Y. Tags as in the protocol.

## Answer
1. **"Alike stays alike" is at least four principles.** Only the last one goes beyond what every consistent theory has, and it isn't quantum by itself: ordinary bits and the even world obey it too.
   - **P0** What no later plan tells apart stays so after any act. True by definition; gives nothing.
   - **P1** Acts on separate things show no order, and sorted runs count as preparations.
   - **P2** What is alike for one body is alike beside an *independent* partner.
   - **P3** What is alike in all single answers, over all bodies together, is alike for joint contacts and stays alike after them. Used here for three acts only: full comparison, reading of ZZ, turn. This is less than local tomography, which implies it, and the same as "nothing beyond single answers" in C2's report.
2. **P3 carries all rules from unlinked to linked and sorted bodies, and so gives the odd sign, if the rules hold for unlinked bodies** [Lean `odd_from_alike`]. Two more premises: acts respect mixing, and each letter can be made sure (then every table can be thinned, see below). The sign isn't fed in through P3. The quantum content lies in the combination: a gentle comparison, a quarter turn, a constant product and P3 for the same bodies.
3. **Without P3, another starting point gives the same sign.** If comparisons are made by two contacts with a travelling helper, four rules (sum rule with both parts, both gentle rules, repeatable) and the turn beside others are *replaced* by P1, three contact laws and a fresh helper. Silence is contained in P1. With X sure, a quarter turn and a constant product the sign is odd [Lean, whole chain: `Weak.bench_odd` in `../CX/Weak.lean`; a stronger form of the laws: `Chain.bench_odd`]. This replaces demands on linked bodies by others; it doesn't make them free. *Price:* in the stronger form, the contact law with both faces is the quantum gate in words: within quantum theory it leaves only the controlled-NOT [proof, CX]. It also has an ordinary model (two heaps), so alone it brings no quantum content.
4. **The constant product doesn't follow from P0, P1 and P2.** An ordinary world, "two heaps", has everything else, quarter turns included [finite, proof]. It does follow from P3, or from "a pair has at most four kinds", **if each two of the three comparisons show all four combinations** [Lean `constant`, `constant_of_four`]. Without this condition neither is enough: two kinds of pairs, +++ and −−−, obey both and have different products [Lean `free_needed`, `../LX`]. The product can be replaced by "no act changes the product" [Lean `conserved_enough`].
5. **Likeness alone selects no sign.** The even world "fresh links" obeys P1 and P3 [finite on 70 preparations; for all preparations proof, relying on last round's paper proof that its chances are never negative]. What excludes it is the existence of a ZZ reading that leaves Z of its own pair alone.
6. **With a constant product, one pair fixes the sign:** if it answers oppositely in X, in Y and in Z, every product is odd [Lean `odd_of_zero_pair`]. An agreeing pair would make it even, so choosing the pair *is* choosing the sign. A conserved total of zero would be a motive, under assumptions listed below; it is no explanation.

## The eight rules, one by one
| Rule | From | Weakest form found | Without it |
|---|---|---|---|
| **Start** | nothing here | a one-body fact: X can be made sure | – |
| **Sum rule, certain part** | P1 and the contact law; or P3 | helper surely c, one contact with a body: helper is then c·(body's answer). Asked for **every** helper that is surely c, also one just used and still linked otherwise | "labels" of last round obey P1, have no such contact, and fail [by inspection] |
| **Sum rule, gentle part** | the same | the contact changes no count of the answer it copies | the same |
| **Silent** | contained in P1, with "every question has one of two answers, asked or not" | the unused question to body 3 can be put last | "meddling question" |
| **Constant product** | P3, or at most four kinds, each time if every two comparisons show all four combinations; replaceable by "conserved by all acts" | see below | two heaps |
| **Gentle to the pair** | P1 and the second face of the contact; or P3 | for each value of the helper's other letter, the two kicks together change no count of the product [proof, CX]. In `Weak.lean`, for one body and the helper: helper settled + in its second letter, the body's other letters answer as before; settled −, reversed | – |
| **Gentle beside others** | P1, and gentle on the pair alone in all sorted runs; or P3 | [Lean `alone_to_beside`] | careful links |
| **Repeatable** | both parts of the sum rule, fresh helper | the second comparison shows the product that the first one showed [proof] | – |
| **Quarter turn** | its existence: nothing. In relation to others: P1 and the turn of one body alone | one-body act | Y = XZ |

**What the chain asks** [Lean `Weak.lean`]. Two laws for each of the letters X, Y and Z, both counts on one body and the helper:
- *First face:* a helper surely c is afterwards c·(body's answer), and the body's answers stay as frequent.
- *Second face:* as in the row "gentle to the pair". Reading the helper's second letter before or after the contact makes no difference. Both acts touch the same helper, so this isn't P1 but part of the contact law.

The laws are asked in *every* preparation, so also for a body linked elsewhere, in sorted runs, and for a helper just used and still linked. Supplied besides:
- P1; X sure on three bodies; a quarter turn of body 1.
- A fresh helper, surely +, for every comparison. Bringing it changes no count on the bodies and shows no order with questions to them. Its independence isn't assumed.
- Closure: every act, sorting and joining of runs gives a preparation for which all laws hold again. Here "linked and sorted bodies" enter.
- The constant product, for all preparations of all three pairs, read in the order XX, YY, ZZ.

Nothing is asked of repeated single questions or of the order of two contacts.

**The premises hold together** [finite, exact, CX `bench.py`]: quantum theory with three bodies and a helper, contact = controlled-NOT. X is sure on three, every product is −1. X sure and a constant product aren't the sign, not even together: *one heap* (two heaps, below, with handedness + only) has both, P1 and both faces, and every product is **+1** [finite, CX].

| World | Breaks |
|---|---|
| two heaps | only the constant product |
| one heap | only the quarter turn, which reverses handedness |
| careful links | P1 |
| fresh links | the contact law: its comparison forgets Z of its own pair, so no such contacts exist there |

So constant product, quarter turn and P1 are *needed*. For the second face and for "X sure" no world is known that lacks only them. *Own contents:* they can't have all eight rules (last round). So on every bench with own contents, quarter turn included, the product varies or X can't be made sure on three bodies [proof]. Two heaps is no accident.

**Another route to the sign, by SX.** C1's argument needs only contacts of two partners and a quarter turn, and no ban on exposing a body, but its laws are averages demanded of every linked and sorted preparation, and it needs X sure and a constant product. SX's needs only what can or can't happen in one experiment, without chances, quarter turn or a sum rule for linked bodies, but it supplies stronger equipment, a switch by which one body decides whether two others meet and whose recoil can be read, and forbids records on two bodies from exposing the third. Neither implies the other.

**Novelty** [source: `../LIT/NOVELTY.md`, third batch, T5]. A derivation of sum rule, gentleness and repeatability from order-free acts and a contact law wasn't found. Nearest: derivations of reversible controlled acts from other principles (Lee and Selby). Fair is "a different starting point", not "weaker".

**An interpretation of last round is corrected, its theorem stands.** Careful links does obey the other seven rules. But "gentle beside others" isn't the decisive demand: with P1 it follows from gentleness to the pair's own Z answers. Careful links breaks P1: reading the outside body before or after the comparison of the other two changes the table in 56 of 792 cases; in fresh links in 0 of 840 [finite]. It also breaks P3: with settled Z, Z or with a mixture of two even links, bodies 1 and 2 have the same table, yet after the comparison of 2 and 3 the average of ZZ₁₂ is 1 in one case and 0 in the other [finite]. No single count changes with the order, so this is no message; the order shows only in joined notes. Ordinary locality excludes this world, nothing quantum is needed.

## The exact content of P3: a thinned link is like no link
- One link with signs (x, y, z), mixed with two fair unlinked pairs, has the table of an even mixture of "agree in X with sign x", "in Y with y", "in Z with z". Each of these three is made of settled unlinked bodies [finite, all eight links]. P3 says that no joint contact can tell these two mixtures apart. The same works for *any* table of three bodies with 62 parts of fair bodies [proof, CX]. So thinning isn't a further assumption, and the fair pairs carry no sign.
- If a rule equates two averages, holds for unlinked bodies, and both averages respect likeness and mixing, then it holds for every preparation that can be thinned in this way [Lean `spreads`]. For the sum rule the converse is immediate: if it holds everywhere, a comparison sees tables only.
- **What it demands:** P3 says that a pair has no property beyond its table. Real-number quantum theory obeys P0 and P1 and fails P3: the states (1 ± YY)/4 have the same X and Z answers and opposite YY [proof]. So P3 isn't a consequence of consistent composition.

## The constant product
**Theorem** [Lean `constant`; twirl and table step proof]. *Assume:* each two of the three comparisons show all four combinations; pairs with equal tables are alike for a full comparison; a sorted pair shows its result again. *Then* the product is the same in every run. The first assumption follows if X can be sure while Y and Z are fair, and likewise for the other letters [Lean `both_occur`]. *Idea:* common half turns make the single answers fair and keep the comparisons. Then an even mixture of the two odd pairs with ZZ = + has the same table as that of the two even ones. If both occurred, a full comparison would tell them apart.

**Two heaps** [finite, `heaps.py`]. Each body holds settled signs x, y, z. A question reads one and half-turns the body by a coin. In a contact each party gives the other a half turn or none. Own contents, local, no quantum list. It has the contact law, the spared second letter, no visible order, the sum rule from every start, and true quarter turns.
- One body: later answers depend on three averages only. So spreads of handedness xyz = + and − are *genuinely alike* for every one-body plan.
- Two bodies: equal and opposite handedness give the same table, but products always + or always −. **Likeness breaks at two bodies, in the joint reading of all three comparisons.**
- No inhabitant who starts from bodies with at most one letter settled can prepare one handedness on a single body, so P2 holds for what he can make. He can sort bodies *relative to each other* into two heaps. [proof: write laws as sums of products of signs, and each body's product as a letter or 1, times its handedness or not. Every act keeps the number of bodies with the handedness factor even or odd; at the start it is zero. So a single body never shows it.]

**Reasons looked for**
| Reason | Verdict |
|---|---|
| one-body likeness, also beside independent partners | none follows (two heaps) |
| consistency of descriptions (P3) | yes, if every two comparisons show all four combinations; but "nothing beyond single answers" is then the unexplained premise |
| limited capacity: a full comparison sorts a pair into at most four kinds | yes, under the same condition [Lean `constant_of_four`], not alone; "capacities multiply" is itself unexplained |
| conservation: no reading and no quarter turn changes the product; runs sorted by it still allow X sure | enough for the odd triangle [Lean]. Settled signs can't have it: a quarter turn reverses xyz |
| shared orientation | explains why turning carries a sign along, not why only one sign occurs |

## The sign
**Where the even sign breaks: at the closed triangle** [finite, `beside.py`]. Write the gentle reading of ZZ as one linear rule on tables; odd and even versions differ by the name of Y on one body. Read ZZ of 12 and of 23 by the even rule, X sure at the start. Full comparisons of 12 and of 23 read as even, beside the third answer, have no chance below 0. Nor has 13 read as *odd*. Only 13 read as *even* gives −1/4 (a result together with the third answer). Reason: even signs on 12 and 23 are the odd case with Y of body 2 renamed. So pairs without a closed loop can all be even by renaming. The sign is the demand that the three comparisons round a triangle are all allowed. An act allowed on a pair doesn't fail merely because a third body is there.

**One pair instead of three bodies.** Common turning and likeness of the two bodies don't choose: "agree in every direction" and "opposite in every direction" are both unchanged by common turns. Zero total gives "opposite" and excludes "agree" if (i) answers are signs of one conserved, additive quantity, (ii) of the same size along each letter, (iii) a source gives exactly zero in all three letters. The odd sign then needs (iv) the constant product. All four are supplied. Ordinary arrows L, −L and pairs of two heaps also answer oppositely, and have no constant product.

| Place of the sign | Example | Physical, or only a name? |
|---|---|---|
| microscopic contents | two heaps: relation of handedness; reciprocal matter (even) | relation physical, handedness of one body a name |
| rule of the reading | contact C below, world O | put in |
| allowed transformations | sense of the quarter turn; a mirror act on one body would reverse the signs of all its pairs, so a constant product forbids it | sense alone is a name |
| physical contact | what a contact does to the *third* letter on both bodies; the contact law above leaves this open | physical once three bodies are compared |
| consistency | triangle; zero pair | physical |

**Names and networks** [finite, 3 to 5 bodies]. Renaming Y at one body reverses all its pair signs. Up to this, pair signs are fixed by the triangles alone: 2, 8, 64 classes. The four triangles of four bodies multiply to +1, so odd triangles everywhere are consistent and mean: all pairs odd, after renaming. Without a common sense of turning only triangles are physical. If one and the same turning device acts on both bodies, a single pair's sign is physical too.

## A mechanism that succeeds with one body
**Arrows** (Kochen and Specker 1967 [memory]): answer = side of a unit arrow, then a cosine redraw on that side. Quantum chances in all directions. The X± and Z± mixtures are different spreads and alike for this list of readings, *which is supplied*. I tried three contacts for ZZ [sample of 400,000, `arrow.py`].

| Contact | One body beside a sure reference | Link | Three-body test XXX, XYY, YXY, YYX, signs by the notes (quantum 1, −1, −1, −1) |
|---|---|---|---|
| **A** common half turns by a coin | **breaks:** after Z is read *through the reference*, the 45° answer is 1 − 1/√2 = 0.293 [proof] instead of 0.707. On X, Y, Z all is right | kept | 1, 0, 0, 0 |
| **B** both redrawn | right | **breaks:** XX from 1 to 0 | 0, 0, 0, 0 |
| **C** fresh shared arrow, odd put in | **breaks:** sure reference forgets its Z, 1 to 0 | kept | 1, −1, 0, 0 |

*Exact step:* A kick that renews each body's spread destroys links; one that keeps links doesn't renew the spread; one that renews the pair as a pair forgets older relations. In all three, likeness breaks at two bodies, before the three-body test. I don't claim this for every contact; that own contents can't have all rules is known from last round.

## Five answers and three origins
| | Two heaps | Arrows A to C |
|---|---|---|
| true outside | handedness of each body; kicks | arrow; kicks |
| inhabitant can find | relative handedness, by comparing | that two preparations of one body differ (A), by one more direction |
| step between | local contacts; fair start | supplied list of readings |
| supplied | contents, half-turn contacts for three letters, fair start, three letters only | cosine redraw, contact |
| better equipment | a reference of known handedness would show a body's own | breaks A, B and C |
| sign in the law / hidden / made by contact | relation **supported** in the contents / excluded, comparing shows it / excluded, readings keep it | C only: excluded / excluded / supported, put in |
| kind of likeness | dependence on preparation, and the available acts | imposed interface |
| made of | body and helper alike: three signs; device = helper, settled in Z; records outside | arrows; device and coin outside |

The unused answer in all rules here is *ignored in the analysis*, and it may be copied. Claims concern the bodies, not the used helper.

## Questions
10: yes (two heaps, by comparison). 11: P0 yes, P3 no. 14: not from likeness alone; from P3 *with* a gentle reading, a quarter turn and a constant product. 15: none found. 16: whether a pair has a property beyond its table. 17: replaced by contact laws on one body and the helper, asked in every preparation, and P1. 25: none removed; demands on linked bodies are replaced by others. 27 for this line: why does a pair have no property beyond its table, above all no relative handedness?

## What fell
My guess that one-body likeness alone might fail beside independent partners in two heaps: for inhabitants it doesn't. My expectation that repeatability is independent of the rest: with P1, the contact laws and fresh helpers it follows.

## Limits
- `odd_from_alike` assumes that the rules hold for unlinked bodies, constant product included. That its hypotheses can hold together is shown on paper only, by quantum theory [proof]; the finite control covers four of the rules on 216 settled starts.
- In `Helper.lean`, `Chain.lean` and `Weak.lean` two preparations are equal if no later plan tells them apart; a full comparison is XX, YY, ZZ in this order, the third body asked first (P1 makes the order irrelevant). No claim that such a contact can be built. The joint consistency of the premises of `bench_odd` is an exact count, not Lean.
- Only the letters X, Y, Z and quarter turns. Arrow results are samples, except 1 − 1/√2.
- I searched no literature myself. CPU about 255 of 420 s.

## Attack first
1. How much of "gentle for linked bodies" is already in contact laws asked in every preparation?
2. P3 for fresh links: does the linear rule hold beyond the 70 preparations, with positive chances?
3. The use of common half turns in the constant-product theorem.
4. Does conservation of the product under quarter turns say less than constancy?
5. That both faces leave only the controlled-NOT is a paper proof.

Files: `Alike.lean`, `Helper.lean`, `Product.lean`, `Chain.lean`, `order.py`, `heaps.py`, `beside.py`, `names.py`, `arrow.py`, `check.sh`, `check.log`.

*Opponent: CX (`../CX/REPORT.md`, target 2, and `../CX/CHAIN.md`). Corrected after it: what P3 is and where the quantum content lies, the form, strength and number of the contact laws, what is replaced and what is supplied, the place of the −1/4, the premises of the opposite pair, the verdict on last round. The weak version and the consistency check are CX's. Lean audit: LX (`../LX/REPORT.md`, M1); corrected after it: the condition for the constant product.*
