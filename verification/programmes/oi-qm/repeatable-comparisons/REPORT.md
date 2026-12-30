---
title: "Can comparisons repeat without showing the separate digits?"
subtitle: "Report on laws whose links join OI's two families, 30 December 2026. Research draft, no change to manuscripts or premises"
---

## In brief

**Answer: we found no law that does it.** OI's explicit rule with joining links (SM 3.1) fails. For independent pairs we can say what is missing.

**1. The compared digits aren't enough** (Lean; the core found twice independently). Assume that a comparison keeps its relation to the far side, as in quantum mechanics, and that nobody signals. Assume also that it changes things only according to the four digits compared and to chance that isn't linked to the far side. Then of two independent pairs at most one has *S* above 2. **This holds for every law in which nothing else linked to the far side reaches the comparison.**

**2. So for independent pairs something more must act if both are to exceed 2 without signals:** a hidden mark linked to A's question or answer. In our example one extra digit per half reaches 2.83, the quantum value, for two halves with one XX and one PP. More questions need more hidden digits, and with three halves our rules fail. We fitted the rule and its chance.

**3. In our example the mark gives signals away.** Both marks together with both notes show the sum of A's two questions with certainty. Even without reading a mark, comparing with a suitable, fully known cell shows A's question.

**4. False notes can't hold up for ever** in a finite reversible world where only the same comparisons happen (Lean). But this costs little: *k* known digits are enough for 2^*k*^ rounds.

**5. The test proposed in #2125 was too weak.** A coin toss with a mark passes it, even at *S* = 4. We added the missing condition before calculating.

*Words used here.* A **pair** is two halves with a common origin; each half can be asked ***x*** or ***p***. ***S*** is the value of Bell's experiment: at most 2 without influence at a distance, 2.83 in quantum mechanics, 4 at the very most. A **comparison** XX or PP shows whether the *x*'s or the *p*'s of two halves agree. A comparison is **true** if it shows what separate questions would have shown before. A **kick** is a change of the digits that the other comparison asks for. A **link** is a dependence that is present or absent according to the state.

## 1. What was asked

#2125 showed: if halves hold definite digits and comparisons are true, many pairs can't reach 2.83 without signals. So a definite world needs comparisons that aren't true and still hold up when repeated, or links that depend on questions to several pairs at once. This round examined the first way.

**The test, fixed in #2125:** (a) each comparison alone is right; (b) both notes repeat; (c) they agree with later separate questions; (d) no reader gets two true notes; (e) only then a mean of *S* above 2 + 2/√*N* for *N* pairs, without signals.

**Added in the plan of this round:** (f) **compatible**: the second note's relation to the far side is the same whether or not the other comparison came first. Quantum mechanics passes this. **The addition was needed.** In a world of pairs with *S* = 4, let every question add a fresh hidden digit to what it doesn't ask for, and let the first comparison add one more to one half. Then all 1,554 plans of up to four acts with XX, PP and separate questions of two halves repeat and are silent, and the two notes are never both true for certain. The second note is a mere coin toss.

## 2. The compared digits aren't enough

**Theorem (Lean).** Take two independent pairs, alike or not. No half notices what is asked on the other pair. A asks first. Each half of B holds definite digits *x* and *p* that separate questions would show. B makes both comparisons, and the first is true. Assume:

1. **Only the digits matter.** The mean change of the second note depends only on the four digits *x*, *p* of the two halves. Anything else that acts, chance included, isn't linked to A.
2. **Compatible (f).** The second note keeps its joint chances with A's two answers, for all of A's questions.
3. **No signals.** Neither a single question of B nor B's two notes together show what A asked.

**Then at most one of the two pairs has *S* above 2.** Two alike pairs have at most 2. For *N* independent pairs, any two of which can be compared in this way, the mean of *S* is at most 2 + 2/*N*.

**With small signals (Lean):** if the mean of the product of B's notes changes by at most η, then (*S* − 2)(*S*′ − 2) ≤ 2η. At 2.83 in both pairs, the chance of an outcome moves by at least 0.17. Small errors in compatibility don't open a way out either (paper, one family).

**Why.** A's two questions, each with two answers, prepare B's digits in four ways. If *S* is above 2, none of these four ways is a mixture of the others (in the sense of linear algebra). Then they test every possible change, and compatibility allows none. So both notes are true, and true notes signal (#2125).

**Found independently:** the coordinator proved it in Lean for alike pairs with even answers, the builder had it on paper with one gap. The obstruction side closed the gap and proved the general form.

**What it means for OI.** Let *x* be a site's value now and *p* its value before. If a half is such a site, these two digits are its *whole* state. If in addition nothing around it was touched by the source or by A, then rounding, joining links and noise change nothing. SM 3.1 allows further links laid by the source, so a mark could sit there.

**Two ways past the theorem** (exact examples; the first from #2125, the second from the critic):

- **Dependent pairs.** Two pairs can have *S* = 3 each with true notes and no signals (#2125). For many pairs, true notes still allow only 2 + 2/√*N*. **Open:** whether kicks can lift many dependent pairs above that.
- **A mark that copies only A's answer,** not her question, reaches *S* = 2.4 in two alike independent pairs. This is shown for one order of the comparisons.

## 3. Records and memory

**Records forbid kicks (Lean).** If anyone holds an exact earlier record of what the second comparison asks for, a compatible second note must be true. So the test can't be asked for *all* definite starts: then (a), (d) and (f) contradict each other in every law. It makes sense only for cells whose digits are unknown and unrecorded, such as halves of pairs.

**Repeating costs memory (Lean).** Let XX and PP alternate in a finite reversible world.

- A kicked start must not be kicked again, or the notes wouldn't repeat. So something has to remember that the comparison was made.
- With *k* known digits and all others even, the chance of kicked starts that hold up for *n* more rounds is at most 2^*k*^/(*n* + 1).
- For ever, with nothing but these rounds: no kicks. Other acts in between aren't covered.
- **The bound is reached:** *k* known digits carry a false note through 2^*k*^ rounds; 40 digits give 10^12^ rounds.
- If repeating is asked for every inner state of the halves, both notes are true without a fresh cell outside (Lean, the builder).

**The quantum pattern needs the far question.** Quantum mechanics links XX, PP and XP, PX in a way that no fixed digits can (Peres and Mermin). In a definite world whose four notes follow it in every run, whoever reads all that decides B's notes can name which of four far questions was asked with chance at least 1/3 instead of 1/4 (Lean, if YY is asked first, A asked for the sum of one of the four comparisons and holds its exact record, and (f) holds after two comparisons; the core is [known](https://arxiv.org/abs/1007.3650)).

## 4. OI's own rule

SM 3.1: on a ring, a site reads its second neighbour instead of its first if the first is 0.

- **Known surroundings, two values** (rings of 4, 5 and 6): after at most 8 ticks one run gives both XX and PP truly, in all surroundings.
- **Known surroundings, three values** (ring of 4): the same for all neighbours, and for opposite sites in 76 of 81 surroundings after 12 ticks, unchanged up to 60. In the other five at most one of the two comparisons shows.
- **Exactly one known digit per outer cell:** two values as above; three values, opposite sites: 20 of 36 after 12 ticks, unchanged up to 60.
- **So (d) fails:** one allowed reader is enough.
- **Two cousins on the cubic lattice:** some known surroundings again give both truly.
- **In general (Lean):** if the digits of a site act tellably on other cells whose earlier digits are known, a reader of all cells sees both digits a tick later. This holds for every law of the papers' form.

## 5. The smallest mechanism: a hidden flag

**The half.** Besides *x* and *p* it holds a flag *d*. *d* is 0 if both digits fit A's answer, as they would for the strongest link. *d* is 1 if exactly one of them is wrong. That happens with chance *r*.

**The rule.** The first comparison is true. **The second one comes out reversed exactly if both flags are 1.**

| Chance *r* of a flag | *S* | Compatible | Can the two notes signal? |
|--------------------|----------|-------------|--------------------------------|
| 0 | 4 | yes | yes, with certainty |
| 1/4 | 3 | yes | yes, mean moves by 0.25 |
| 1 − 1/√2 = 0.293 | **2.83** | yes | **no, exactly** (Lean) |

**With more questions the rule must grow.** The builder let B ask single questions, repeat, and compare in every order. For two halves four rules together match quantum mechanics in all 4,680 plans of up to four acts (numerically, to 10^−9^):

1. Digits that weren't asked for get a fresh even digit.
2. The flags act as above.
3. Used flags are cleared.
4. Each pair of halves has a mark that says which group of comparisons came last, XX, PP or XP, PX.

**With three halves these rules break** in one plan of four acts: the sum of the three *p*'s no longer fits A's answers. Flags would have to belong to groups of halves that were compared, not to single halves. That is a new link between B's own cells, and we haven't built it.

**Is 2.83 explained?** No. The rule and the chance *r* were made to fit. For changes that depend only on the two flags, 2.83 is a ceiling (short proof); below it many rules work. That 2.83 is the end point follows from compatibility, no signals and two alike independent pairs, as already proved in #2118. What is new is how little a definite world needs to reach it.

**The weak points of this example** (all starts):

- **Reading the flags signals.** B names the sum of A's two questions correctly with chance 0.5 from the notes alone, 0.79 with one flag as well and 1.0 with both. The flags without the notes show nothing.
- **It fails even if no flag is read.** B compares the far half with a cell of his own whose *x*, *p* and flag 1 are known. The two notes then show A's question with certainty.
- **One known digit per cell is enough to read a flag** that is an ordinary digit at a site. The reader needs one digit of a neighbour cell and one digit of each of its other neighbours (additive law always, rounded law with suitable values). So the premise of #2123 doesn't protect it.
- **The flags wear out.** Repeating needs something else that changes, as section 3 says.

**Not shown:** that every such mark can be read. A mark acts only in certain surroundings, and perhaps nobody can bring them about.

## 6. A law of OI's form that does part of it

The builder wrote one law of the form "next = something of the surroundings − value before" with links that depend on the state. XX and PP pass (a), (b) and (c) there, in all 98 timetables examined.

**It fails (d) in four ways, all found by its builder:**

- Separate *p* questions asked first don't disturb, so XX is still true afterwards.
- The first contact can be undone while its note is kept.
- The same two cells can be used a second time; then both notes are true.
- The hidden digit can be read on prepared cells.

**How general are these?** The first hits every definite world in which one kind of question can be read without touching the other (Lean). The second hits every definite reversible world in which an act can be undone and copying changes nothing but the copy (#2115). The third hits only this law. The fourth hits every law of this form whose cells can be prepared (#2125).

## 7. Verdict by the rule fixed beforehand

| Test | SM 3.1 | The builder's law | Flag rules (not yet a law) |
|----------------------------|----------------|----------------|-----------------------------|
| (a) each alone right | yes | yes | yes |
| (b), (c) repeat and agree later | not examined | yes, once per two cells | two halves: yes, up to four acts, by using up hidden digits |
| (d) no reader has two true notes | **no** | **no**, four attacks | **no**, if B may use a fully known cell with flag 0. Otherwise only "not always": both are true in 91% of runs |
| (f) compatible | not examined | **no**, unless linked to A | two halves: yes, up to four acts. Three: **no** |
| (e) mean *S* above 2 + 2/√*N*, no signals | no | **no** | **not met:** 2.83 would need six pairs, and three halves already fail |
| Put in by hand | nothing | hidden digit, memories, timetable | flag, rule, chance, secrecy |

**No success.** The obstruction covers independent pairs in every definite world in which comparisons change things only according to the compared digits and chance not linked to A.

## 8. What is established, and how

| Statement | Basis |
|--------------------------------------------------|--------------------------------|
| Compared digits alone: at most one pair above 2; size of the signal | Lean; special cases by two participants independently |
| One flag reaches 2.83 exactly, compatible and silent | Lean, exact program |
| Four rules match quantum mechanics for two halves | two independent programs, all 4,680 plans of up to four acts |
| Coin toss passes the old test; the two ways past the theorem | exact programs of the critic, re-run |
| Records forbid kicks; price of repeating; quantum pattern; one look shows both digits | Lean |
| SM 3.1 and cousins | all starts on small rings; 64 surroundings on the lattice |
| The builder's law | 98 timetables, all 32 starts each |

**Order of work.** Test, condition (f) and decision rule were fixed before the calculations. Construction and obstruction worked separately and sealed their first returns before any exchange. Then came a fresh critic. The Lean files were compiled twice, by their authors and by the coordinator. They aren't part of the automatic checks.

**The critic found three wrong statements in the draft; all are corrected.** It claimed that dependent pairs are covered or open. It claimed that SM 3.1 gives both truths in *every* case. And its coin world signalled as soon as separate questions were allowed; the critic's repaired world stands here instead. The draft also misquoted (e), called the mark always linked to the question, and left out how cheap repeating is. The critic read the corrected report once more and found further errors, among them a target for the next question that even quantum mechanics would miss. The changes made after that had no outside reading.

**Sealed forecasts of the coordinator:** seven. Five were right as far as examined. One (a coin world passes the old test) was right in its conclusion, but not with the world named. One was wrong: with adding-only contacts repeatable comparisons needn't both be true.

## 9. Recommendation

1. **Accept this round as conditional research.** Keep the draft open and unmerged.
2. **For independent pairs, stop varying only the law or the links.** Without a mark linked to A, section 2 covers them. What is missing is a reason why such a mark can't be read.
3. **Next investigation, ranked:**

| Rank | Question | Why | Limits |
|-----|------------------------------------------|------------------------------------|---------------|
| 1 | **Which premises must a definite world add to match quantum mechanics for all comparisons of three halves of three independent pairs, and which of them does OI's text say, exclude or leave open?** | Many rounds have each closed one way. Together they may show what is unavoidable and what you can choose. This is mostly a synthesis; the world for three halves is new work. | 45 min, 300 s, 4 participants |
| 2 | Can a mark linked to the far side stay unreadable for a statistical reason, as in Valentini's equilibrium, under a law with links? | A physical reason not yet examined for such a law. | 45 min, 400 s, 4 participants |
| 3 | Are the limits of #2125 and section 2 known? | Needed before any claim of novelty. | 20 min, 2 participants, reading only |

**Test for rank 1, fixed beforehand.**

- **Target:** (a) to (d) and (f) for halves of linked pairs, no signals, and all chances as in quantum mechanics at *S* = 2.83, for all plans of up to four acts. (d) means: no reader, also with fully known cells of his own, has two notes that are true for certain.
- **Needed** only with a proof that every world without the premise fails.
- **Enough** only with an explicit world. It must be one local rule with a fixed number of two-valued digits per half and per compared group, without amplitudes or tables of chances or plans. It is then frozen and must also pass plans of five acts and of four halves that weren't used to build it.
- **Success:** both answers for at least one complete set. Otherwise "not decided", with a list of what is open.
