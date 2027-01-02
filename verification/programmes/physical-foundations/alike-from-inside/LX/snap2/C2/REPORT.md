# C2: does likeness select quantum behaviour?

**Words.** *Theory of chances* T: preparations, acts with answers, and their chances; mixtures of preparations behave as mixtures. *Alike*: no plan of a named class of acts tells two spreads apart. *Square world*: a body has two bits x, z; reading one shows it and renews the other by a fresh digit. *Full comparison*: XX, YY, ZZ of two bodies in one run. *Table*: chances of all single answers, asked together. *Near, far*: this side and the other side of a link. Other words and worlds as in last round's assessment. Tags as in the common brief.

## Answer
1. **That likeness is *kept* selects nothing** [Lean]. Every theory of chances has a hidden world in which likeness is kept by its own acts, answers and mixing, and whose inhabitants find it complete. Bits, boxes with S = 4 and quantum theory all have one. **What can select is *which* differences are alike, and which acts keep them so.** Two of the three conditions in point 4 are of this kind.
2. **Genuine likeness is cheap:** two bits that renew each other already give it, if every spread of contents can be prepared.
3. **The same protection can hide a far influence, with S = 4** [finite, all plans]. So likeness under single questions gives no limit on S. Fitting comparisons do.
4. **Three conditions leave only quantum theory on my list of 16 rivals:** free turning; gentle comparisons with the sum rule, also for linked and sorted bodies; no act sees more than single answers. Among nine conditions it is the only smallest set [finite, over judged entries]. A tenth condition gives a second set (`P.md`). That the three together give quantum theory is last round's result, not new.
5. **Completeness (C6)** holds exactly if each *basic* contact sees only what the description holds [Lean, both directions]. A limit on how many preparations can be told apart doesn't suffice [proof, finite].
6. **A demand on likeness that does remove rivals** is condition P of the opponent CX: alike spreads, mixtures of any number of parts, are always two ways of sorting one couple by a like partner. It replaces turning as a premise; it isn't an origin. See `P.md`.

## 1. The general theorem and its scope
**Construction.** Take T's own states as contents. A spread is a weighted list of them. An act lets each of the contents go the way T says.
**Theorem** [Lean `Own`]. *Hypothesis:* chances and after-states of T respect mixing. Chances may be real numbers. Nothing is assumed about dimension, number of answers, links or S. *Then:*
- a law that acts on the contents one by one gives inhabitants exactly T's chances, for every path of every plan [`no_selection`, `counts_are_T`];
- two spreads are alike ⇔ T can't tell their mixtures apart [`complete`];
- likeness is kept by every act with its answer [`kept_by_acts`], by mixing [`kept_by_mixing`], and beside independent helpers under all joint acts *if T says so for each single state* [`kept_beside`; Lean adds only the step to spreads]. Linked helpers are covered by taking the group as one system;
- an unused act, near or far, is hidden ⇔ T says so [`hidden_iff`]. This one line covers harmless readings *and* silence.

**Three additions**
- *Definite answers.* Give each of the contents an endless row of fresh digits as well. Then no chance is left in the law [Lean `converse`, last round]. The even spread of the digits is supplied.
- *Genuine?* For this paragraph the contents are the preparations that aren't mixtures; one of them may split after an act [Lean `Own2`, folder CX]. Let acts tell any two states apart and let every spread be preparable. Then different spreads are alike ⇔ some state has two decompositions ⇔ the preparations don't form a simplex [proof, for finitely many pure preparations]. So bits have none; square, ball and boxes have it. If *all* of T's states are contents, even a bit has alike spreads [Lean `bit_has_it`, CX]. So genuine likeness belongs to T *and* the chosen contents.
- *Devices of the same matter* don't help in general: if T describes its own devices, the same theorem covers them. World Z shows it concretely: bodies are read by bodies, records last, S = 4 [earlier round].

**What isn't covered.** The law here is T rewritten. It is *supplied, not explained*. The one-body form is known (Holevo 1982; Beltrametti and Bugajski for quantum theory [memory of CX]). The theorem is a warning: that likeness is kept explains nothing. Demands on the law do cut, but the ones we know cut on the wrong side:

| Extra demand on the hidden law | What it leaves |
|---|---|
| own contents for each body | S ≤ 2, no world with all linked rules [known; last round] |
| one spread kept by every reading, repeatable | not even one quantum body [Lean, last round] |
| linear matter with reciprocal kicks | the even sign [proof, last round] |
| contents fix the answers, and silence holds for *every* spread of them | S ≤ 2 [Lean `robust`] |
| every difference between *spreads* can be read, and every spread prepared | a simplex [proof] |

| alike spreads, mixtures of any number of parts, are two sortings of one couple by a like partner (P) | bits, discs, balls of any dimension; not square or octahedron, nor own contents with quantum chances (`P.md`) |

None of them leaves only quantum theory. That is a finding about this list, not a theorem.

## 2. One body: how cheap likeness is [finite; all plans, by exact linear algebra]
| World, contents two bits | Independent counts | {x = z} and {x ≠ z} | unused reading of X |
|---|---|---|---|
| ordinary bits | 4 | told apart | changes nothing |
| square world | 3 | **alike** | moves half of the spread, unseen |
| reciprocal matter (x + z is a question too) | 4 | told apart | moves half, seen |

*Unseen* means: from the two balanced spreads. From the sharp contents (0,0) the unused reading of X shows [finite, CX].
- The square world has genuine likeness and hidden change for an ordinary reason, the kick of the reading. Yet X and Z can both be sure: it lies outside the ball. Three bits that renew each other give averages (1,1,1). **So the ball bound doesn't follow from likeness.**
- The third question destroys the genuine likeness of these two spreads. In reciprocal matter it is the half-known start that excludes the sharp contents, and there the two fair mixtures are one and the same spread.

## 3. Worlds against conditions (C4)
`table.py` holds the full table. Entries are judgements from earlier rounds [source], from `count.py` and `couples.py`, or from published theory [memory: real quantum theory, other balls, boxes]. Unknown or partly proved entries never count as an exclusion. *Free turning* means everywhere: three letters X, Y, Z that turn like an arrow in space. So a disc fails and balls of more dimensions pass. World O has no single questions; most conditions are undefined for it, so no set can exclude it, and it stands apart.

| Conditions imposed | Who is left besides quantum theory and pilot waves |
|---|---|
| genuine likeness | 14 of 16: not ordinary bits, not reciprocal matter |
| + ball bound | boxes and world Z fall (its own contacts make a carrier sure in X and Z [finite, CX]) |
| + S ≤ 2√2 for every readable question | labels with S = 4 fall |
| + odd sign | ledger, world of locks (sign undefined), worlds T and W_t, real quantum theory, quantum labels, hidden partner |
| gentle linked comparisons + nothing beyond, without turning | both kinds of bits, ledger, shared coin, world of locks (comparisons undefined) |
| turning + nothing beyond, without gentleness | Even world, T, W_t, all links, higher balls |
| turning + gentleness, without "nothing beyond" | label couples, couples with a hidden partner (below) |
| **all three** | **nobody on the list** |

- Odd sign, ball and S ≤ 2√2 follow from the last set (last round).
- *Consistency.* Each rival is consistent with its own list of acts, because it was built so. Nothing is said here about joining worlds or adding acts. Adding acts can end a world: the even link XX = YY = ZZ = +1 is harmless for single questions, but one odd full comparison of it has a chance of −½ [finite].
- *How firm is "the only smallest set"?* It depends on list and columns: only turning removes the ledger, only gentleness worlds T and W_t, only "nothing beyond" the quantum labels and the hidden partner. With P as a tenth column, {gentle, odd, nothing beyond, P} does it too.
- *Necessary or only sufficient?* Quantum theory meets all three, and none follows from the other two. That doesn't make the set the weakest in principle.
- **First separating condition** (question 16): against boxes and world Z, the ball or fitting comparisons; against ordinary and reciprocal matter, the odd sign; against the ledger, turning or P; against label worlds, only "nothing beyond".

## 4. Far influence (C5)
**Square world with a link** (world Z's rule, supplied) [finite]. Both bodies start with x = z = c, c unknown. The first reading of Z on one side flips the far z; any reading ends the link. *Outside:* S = 4, and the near spread really moves from {x = z} to {x ≠ z}. *Inside:* these are exactly the two spreads that section 2 found alike. I followed all 49 reachable preparations, sorted by every record: no later near plan, of any length, notices any far act. **So the mechanism that hides the local kick hides the far one too.** It neither creates nor limits it.

| What might expose it | Result |
|---|---|
| kept records, repetition, decisions | no [finite, all plans] |
| departure e of c from balance | yes: the message has strength e, with no threshold [finite] |
| a third body that shares the same bits | yes, certain. The link must be exclusive |
| a further question x + z | yes, certain |
| comparisons XX and ZZ of the near body with *one* ordinary helper sure in both, in one run | yes, certain [finite, CX]: such comparisons undo the likeness of {x = z} and {x ≠ z} |
| without such a helper: two couples and one run of XX and ZZ | yes, certain (next point) |

- **Comparisons limit S.** With S = 4 the sum rule makes "XX and ZZ agree" equal to "the far letters were equal" in every run [proof; the last step is the identity `telephone`; finite in the square world, where the comparison rule was added by me]. With helpers sure in both letters S ≤ 2 follows, since both near answers can be read in one run [proof, CX]; 2√2 belongs to worlds without them. Silence and the sum rule therefore forbid S = 4 as soon as both comparisons fit in one run. The general limit 2√2 from the same premises is an earlier Lean theorem. So *likeness with single questions* allows 4; *with fitting comparisons that obey the sum rule for linked bodies*, at most 2√2.
- **Departures in general** [Lean]. Assume that contents fix the answers. (a) At least (S − 2)/2 of the contents leak: a far question changes a near answer [`share`; 41 % at 2√2]. (b) If a share of leaking contents of one kind is added to a silent spread, a message of exactly this share results [`departure`]. (c) If *every* spread over the contents is silent, S ≤ 2 [`robust`]. So beyond 2, silence always rests on a balance that could be disturbed, unless the unknown digit is basic chance. Valentini's point about pilot waves is an instance [memory].

| Separate question | What we have |
|---|---|
| origin of the link | nothing; supplied in every world here |
| its size | 2: silence for every spread of definite contents. 2√2: silence plus fitting comparisons with the sum rule (or the ball). 4: single questions only |
| its silence | the far act moves the spread within its class. *Why* it does is explained by the kick in the square world, given an unknown c and an exclusive link |

*Remote conditional chances:* bodies alike on their own may behave differently once sorted by a far answer. Likeness of one body says nothing about that; the class of the couple does.

## 5. When is a description complete? (C6)
**Theorem** [Lean `Closed`]. Let τ be a description, for instance the table. If every basic contact's chances, and τ afterwards, depend on τ alone, τ is complete for all plans [`complete_of_basic`]. If τ consists of counts, the converse holds [`basic_of_complete`]. So the closure needed is a statement about the *list of basic contacts*, not about all plans. Each must be tested on all preparations, with any number of linked bystanders. Here "basic" means: every allowed plan is made of them.
**A complete description always exists**, whatever lies beneath: the class itself [`always`]. So yes, an inhabitant's description can be complete although the outside one is richer. Completeness is free; being quantum isn't.

| Complete for… | but not for… | Example |
|---|---|---|
| first answers | sequences | a flag that the first reading acts on [finite] |
| all sequences of listed acts | a further act | label couples [Lean, last round] |
| all acts on the body alone | the body beside another | a hidden bit that only a comparison shows [finite] |
| inhabitants without notes | one who holds the preparer's note | any fair bit made by a known toss |

**"At most four alternatives for a couple" isn't enough** (open last round). *World "couples with a hidden partner"* [finite for the algebra, proof for the world]: bodies and all ordinary acts are quantum. A further act J asks a couple for one of 00 ± j11, 01 ± j10, where j is a second square root of −1 that ordinary matrices don't contain. Any contact of half a couple with a third body wipes out the j-part. Then: tables are quantum for any number of bodies; all ordinary acts keep the j-part unseen; no chance is negative; n bodies never show more than 2ⁿ alternatives (an alternative that can be certain has weight at least 1, and all weights add up to 2ⁿ). Still J tells apart with certainty four preparations that have only two tables. Real quantum theory shows the same with YY. The world needs a rule by which *an undone contact isn't nothing*: after a contact with a third body and its reverse, J's sure answer is only ½ [numerical, CX].
**What physical closure would do?** Candidates: every couple's property is carried by single bodies; or all contacts come from a list of basic ones, each of which sees only tables. Both are the clause itself in physical words. "A contact and its reverse do nothing" removes the hidden partner, but not quantum labels. I found nothing weaker that removes all. No experiment with the old acts can show that no J exists (`old_unchanged`, last round).

## 6. Outside and inside; origins; constitution
| Claim | Outside | Inside | Step | Supplied | Better equipment |
|---|---|---|---|---|---|
| T complete | contents and digits exist | exactly T's chances | Lean | the law, which is T | any act of T; not one beyond T |
| square world, one body | half of the spread moves | nothing | finite, all plans | bits, kick, fresh digit | one question x + z ends it |
| linked square world | far flip, S = 4 | fair answers, S = 4 once notes are joined | finite, all plans | link, flip, unknown c | fails by departure, shared third body, comparisons |
| hidden partner | j-part | quantum tables and, with J, more | finite, proof | everything | J reveals it |

| Candidate | In the law | Hidden | Made by contact | Kind of likeness | Constitution |
|---|---|---|---|---|---|
| T's own world | unresolved (T decides) | supported | unresolved | consequence of T's list of acts | as T's |
| square world (restriction: never both bits) | excluded, sharp bodies exist | supported | supported, the kick renews the other bit | consequence of the acts and the kick | two bits, fresh digits; devices not modelled here, but built from the same bodies in world Z |
| its link (restriction: no message) | supported, supplied | supported while c is fair and exclusive | supported, ends at the reading | depends on preparation | the same and a link |
| hidden partner (restriction: tables only) | excluded, J exists | excluded if J is allowed | inapplicable | imposed interface if J is withheld | quantum bodies, one extra act |

**Questions.** 10: not if likeness was defined with helpers; yes if defined on the body alone. 11: every law can have it so; what a law *must* have is unexplained. 14: not from likeness being kept: it exists with even, odd and no sign. With P and gentle linked comparisons, yes; P then supplies every direction as a question (`P.md`). 16: section 3. 17: untouched here. 19: yes, given a balance and exclusive links; definite contents with S > 2 stay vulnerable to departures. 20: section 4. 21: any geometry, so not specifically the quantum one. 23: yes. 24: nothing here uses finite contents, one-to-one laws or linearity of the microscopic law, except the finite counts. 25: no; the clause behind R6 is restated as a test of basic contacts. 27 (my line): why does matter have gentle fitting comparisons that obey the sum rule beside others?

**Against my account.** Expectation 1 was too wide: likeness selects nothing by being kept, but a demand on which spreads are alike can select. The others held. Not foreseen: the far flip moves the near body exactly between the two spreads that local likeness identifies.

## What an opponent should attack first
1. Any *motivated* restriction of laws that breaks theorem 1 is the real prize.
2. The table's entries, above all those from memory. The smallest set depends on the list.
3. The world with a hidden partner beside third bodies: the proof needs that J's answer leaves the couple as a product with the rest, which is part of its rule.
4. The comparison rule added to the square world. `telephone` uses only S = 4 and the sum rule.
5. `departure` adds contents of one kind. Other departures may stay silent.
6. That the three conditions suffice for *all acts* rests on earlier rounds and published theorems.

*Files:* `P.md`, `Own.lean`, `Far.lean`, `Closed.lean`, `P.lean`, `count.py`, `pcheck.py`, `couples.py`, `table.py`, `check.sh`, `check.log`. Nothing here shows that inhabitants can build these contacts. No search of the literature was made; much of section 1 is close to known facts about theories of chances and models with definite contents.

*Opponent: CX (`../CX/REPORT.md`). Corrected after his report: what likeness selects, real chances in Lean, genuine likeness and its contents, seven table entries, the scope of "smallest set" and of "consistent", the single helper that exposes the link, and the undone contact.*
