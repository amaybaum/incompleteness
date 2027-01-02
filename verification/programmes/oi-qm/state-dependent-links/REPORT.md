---
title: "Can links that depend on the state do it all?"
subtitle: "Report on exclusive questions, Bell values above 2 and no signals in one world, 30 December 2026. Research draft, no change to manuscripts or premises"
---

## In brief

**Answer: no world we built or examined does it all.** We looked for exclusive questions, *S* above 2 and no signals in one world with links, without anything put in by hand. Every world failed at least one test. This isn't a proof that no such world exists.

**1. A new limit for many pairs** (Lean). Assume that each half holds definite digits and that notes comparing two pairs show those digits truly. Then no signals force the mean of *S* over *N* pairs to be at most 2 + 2/√*N*. The pairs needn't be alike or independent. So six pairs can't all reach the quantum value 2.83. An exact calculation shows it already for five.

**2. What this asks of OI.** A distant setting may influence a definite digit; Main 3.3 allows that. But this alone can't reproduce quantum mechanics for many pairs without signals. Either *comparing* pairs must do more than show what separate questions would have shown, or a link must depend on what A asks on several pairs at once. **OI's fixed lattice laws don't provide the first:** there both comparisons can be made truly in one run.

**3. A promising mechanism broke.** We tried to draw the hidden digit from a noisy region. One question looks safe, with 265 unknown digits in it. But a second question through the same link removes all but six of them, for the region as we built it. Then B learns A's setting in 97 % of the cases.

**4. What remains of it:** under the additive law no laboratory can clean such a region. So "nobody can prepare this digit" can follow from an uncertain start. "Nobody can read it" doesn't follow. Digits that leave the region, added to a second answer, show the secret.

**5. OI's one explicit rule with links that depend on the state** gives neither exclusion nor *S* above 2.

**6. Nothing here selects 2.83.** One pair can reach 4.

*Words used here.* A **pair** is two halves with a common origin. Each half can be asked ***x*** or ***p***. ***S*** is the value of Bell's experiment: at most 2 without influence at a distance, 2.83 in quantum mechanics, 4 for the strongest rule without signals. A **link** lets one place read a distant one; it **depends on the state** if a digit decides whether it is there. The **secret** is the hidden digit that both answers share. **Even** means 0 and 1 are equally likely. A **reader** is a group of cells under the same law. A **preparation** is anything observers can bring about.

## 1. What was already settled

| Question | Settled in |
|--------------------------------------------|----------------------------------------------|
| Can a definite, reversible world with links reach the quantum value without signals? | #2115: yes, 280/99, if the shared digits are even, fresh and unreadable |
| Do no signals and *S* above 2 exclude reading both answers of one half? | #2115: yes (Lean; core known) |
| What if two equal, independent pairs can be compared? | #2118: at most 2.83, and 2 if cells answer exactly like ordinary digits |
| Can a law lay its links by itself? | #2119: yes, up to 2.5; the links are unreadable by decree |
| Can the secret last? | #2120: yes, but above 2 one clean note cell is enough to signal |
| Does reach of a fixed length help? | Main paper, section 3.3: no, *S* stays at 2 |

**Open was: where do evenness and secrecy come from?** In all these worlds they were put in by hand.

## 2. No signals need a balance

**Theorem (Lean).** Take a world of definite states in which an answer may depend on the distant setting. Let one preparation give *S* above 2 and no preparation give signals. Then this dependence averages exactly to zero in *every* preparation observers can make, although it isn't zero.

- **The law can't do it alone.** If observers could prepare every definite state, no signals would force *S* ≤ 2. The law can help only by restricting what can be prepared. (Chance inside the law isn't covered.) Main 3.3 already says that a condition on the start is needed. The core is known: [Valentini](https://arxiv.org/abs/quant-ph/0106098) and Wood and Spekkens (the latter from memory).
- **Half-knowledge isn't enough of a limit** (Lean). If "*x* known", "*p* known" and "*x* + *p* known" can all be prepared for a two-valued cell, a link that acts on this cell alone signals or does nothing. If knowledge of the sum is impossible, a link can reach *S* = 4 without signals.
- **Whatever can be read without disturbance can also be prepared,** by sorting runs with an old note. The reverse isn't shown.
- **The signal grows in proportion to the error** (Lean). A share *e* of a badly chosen definite state moves an average by 2*e*. Selecting rare runs can magnify this.

## 3. OI's own links

SM 3.1 gives one explicit rule: on a ring, a site reads its second neighbour instead of its first if the first is 0.

- **It joins the two families** of digits that never meet under the fixed law (all starts, small rings).
- **No exclusion for one reader.** With known surroundings one reader outside the site has both *x* and *p* after two ticks, for every start (rings of 5 and 6 with two values, of 4 with three).
- **Two separate sites.** With half-known surroundings they hold one answer each in 0 of 256 starts on the ring of 5, and in 2 of 1,024 on the ring of 6. So the premise of #2123 nearly protects here, but not fully.
- ***S* stays at 2** for places out of reach, since the rule reaches only two sites per tick.
- **It isn't reciprocal:** a site reads another without being read by it.

**All laws of the papers' form** (Lean): next value = something of the present surroundings − value before.

- **What acts can be read.** If a digit makes a difference at some cell, whoever prepares that cell and its other surroundings sees the digit there one tick later. Only something unknown covers it.
- **Repeatable answers cut the link.** If a noted answer comes out the same on asking again and nothing signals, the link no longer acts on that question.

**Links laid by a preparation.** Main 3.3 allows links that arise with the pair. We built such a world: the address of the far half, the supply of secret digits, the notes and the questions are all cells.

- **For one pair it reaches *S* = 4** and doesn't signal, under any plan without decisions (paper) and under all plans with decisions up to three acts per side (all cases).
- **It needs four things put in by hand:** an even supply that nobody knows; links that act once; marks that never return; and a fresh unknown digit for every decision. Without any one of them a signal appears.
- **With two pairs it signals with certainty,** through one comparison.

## 4. The obstacle: comparing pairs

**Theorem (Lean).** Take *N* pairs in any common state. Assume:

1. **Definite digits.** After A's question, each half of B holds a definite *x* and *p*, and separate questions show them. Both may depend on what A asked on this pair; that is the link. Neither they nor A's answer depend on what A asked on the others.
2. **True comparisons.** For any two pairs B can note together "do the *x*'s agree?" and "do the *p*'s agree?", and both notes are true.
3. **No signals.** The two notes, compared with each other, never depend on A's questions.
4. **Free settings.** The start doesn't depend on what will be asked. A asks first.

**Then the mean of *S* over the pairs is at most 2 + 2/√*N*.** If instead A's questions may move the chance of such a comparison by at most η, the mean excess *v* over 2 obeys *v*²/4 ≤ η + 1/*N*. So many pairs at 2.83 give a signal of about 0.17.

**Why.** In one pair, *S* above 2 is paid for by a shift in the parity *x* + *p* of the far half. Nobody need see this parity in a single half. But comparing two halves shows whether their parities are equal. No signals then force the shifts of different pairs to be uncorrelated. Shifts in the same direction can't be uncorrelated for many pairs, unless they are small.

| Pairs | Limit for the mean of *S* |
|--------------------------------------|--------------------|
| two, equal and independent | 2 (Lean; the value stood in #2118) |
| two, any dependence | 3, and it is reached (Lean) |
| five, any dependence | 2.8, below the quantum 2.83 (exact calculation, two participants) |
| six, any dependence | 2.82 by the formula (Lean), 2.78 exactly |
| very many | 2 |

**What is new here, as far as we know:** no equality or independence is needed, and the size of the signal is given. Two short searches found no source for this form. A related idea is Rohrlich's [limit for many pairs](https://ar5iv.arxiv.org/html/1408.3125). A careful search is still to be done. That definite answers must depend on what else is asked is old knowledge ("contextuality", Kochen and Specker). The theorem says that links at a distance don't make this unnecessary.

**What it doesn't say.** Lean proves the formula. That a real contact makes *true* notes is a premise. Quantum mechanics allows both notes together, but they aren't given by digits lying in the halves. #2119 escapes in a similar way, by a rule written in.

**Do OI's fixed laws escape? No.** Take *x* as a site's value now and *p* as its value before. We checked two sites with prepared surroundings, for all 16 starts. One and the same run says truly whether the *x*'s agree and whether the *p*'s agree, under the additive and under the rounded law. The reason: now and before lie in two families of digits that never meet, so two readers can work side by side. With known surroundings even one site shows both values (#2123), and then one pair is already limited to 2 (#2115). **So with these two questions, a law that escapes must join the two families while B compares.** Mere disturbance isn't enough: notes must also come out the same when repeated, as they do in quantum mechanics.

## 5. The mechanism that broke: a secret drawn from noise

**Idea.** The additive law mixes. After 8 ticks one digit is the sum of 265 start digits. If each is slightly uncertain, the sum is almost perfectly even ([known in general](https://arxiv.org/abs/math/0306136) for such laws). So the evenness of the secret might come from ordinary uncertainty.

**World.** Cubic lattice, two-valued digits. Two long links read a site deep in an uncertain region. A's answer is the digit there. B's is the same digit, plus A's setting if B's setting is 1. All 96 runs fit *S* = 4; a second participant rebuilt it from a description (64 of 64). The rule of the links and the starting patterns of the laboratories were written in by us.

| Attack by B | B names A's setting correctly (0.5 = guessing) |
|------------------------------------------------------|----------------|
| one question | 0.5 (exact count) |
| **asks again 16 ticks later** | **0.97** if each uncertain digit has mean sign 0.99; **0.77** if 0.9 (uncertain shell one site thick) |
| **reads the parity of the six neighbours and asks again 2 ticks later** | **1.0**, needs readers inside the region |
| **one clean cell beside the secret site** | **1.0**, only if the start is clean there |
| **a second link to the same digit** | **1.0** |

**Why asking again helps** (Lean). The additive law looks the same at every scale 1, 2, 4, 8, … The secret at two times, added, equals six digits farther out. The interior cancels and only the outer skin of the region counts.

- **Waiting longer inside the region doesn't help.** A thicker uncertain shell does: 6, 12, 42, 48 digits are left for thickness 1 to 4 (two independent counts). For thickness 4 and mean sign 0.9, B is back at 0.50.
- **The digits must be independent.** If the region equals its mirror image through the secret site, one digit is left instead of 265.
- **Exactly even start digits stop repeated questions** through B's own link (all cases up to 110 ticks). But then evenness is assumed again.
- **It can't be repeatable.** Without signals, asking again gives a coin toss, and *S* = 0 unless both ask at the same tick (Lean, for this rule).

**What survives** (proof): in the additive law known digits only add constants. So no choice of known laboratory digits cleans a cell inside the region, unless links are laid into it. That restriction on *preparations* follows from an uncertain start. **Reading isn't excluded.** Six cells 16 sites away, read half-way in time, give the secret exactly when added to a second answer. Nobody has built that reader, but we know of nothing that forbids it.

## 6. Numbers against quantum mechanics

- **Nothing selects 2.83.** The same worlds give any value up to 4, depending on the rule written into the links.
- **The bound α² + β² ≤ 1 + δ of #2117.** For one family with equal scores, one linked pair and one plain digit give α = β = *S*/4 with the parity hidden from the receiver, so α² + β² = *S*²/8. That is at most 1 exactly when *S* ≤ 2.83. A world with *S* = 4 reaches 2. **So the bound doesn't follow from hidden parity and no signals;** it needs its premise about contacts. This is related to [information causality](https://arxiv.org/abs/0905.2292).
- **The reader of #2117, round 9, as a control.** Under the rounded law it copies, stores and compares digits by itself. So "readers are made of cells" gives no limit. Our protections hold only where its prepared surroundings are missing. Its comparisons are of ordinary, definite digits.
- **The far reader knows too much.** At *S* = 4, A can name both possible answers of B's half with certainty, in both worlds. So "exclusive" fails for a distant reader.

## 7. Verdict by the rule fixed beforehand

| | World with prepared links | Noise world |
|--------------------------|-----------------------------|-----------------------------|
| *S* above 2 | yes, 4 | yes, 4, if both ask at the same tick |
| No signals | one pair: yes. Two pairs: **no** | **no**, after a second question |
| Exclusive and repeatable | repeatable, but **not** exclusive for the far reader | **neither** |
| Reciprocal | not checked | **no**, links only read |
| Free settings, every run counted | yes | yes, but settings and switches are laid down at the start |
| Put in by hand | link rule, even supply, single use, marks, price of decisions | link rule, places of links, common tick |

**No mechanism survives all tests.** The least damaged world of this round is the first, for a single pair: links laid with the pair, fed by an even supply that nobody has handled, each used once. Its weakest points are the comparison of two pairs and the origin of the supply. #2119 gets further with comparisons (*S* = 2.5), but by a rule written in and links unreadable by decree.

## 8. What is established, and how

| Statement | Basis |
|--------------------------------------------------|--------------------------------|
| Balance; half-known cells; size of the signal | Lean |
| Limit for *N* pairs, with and without signals; two equal pairs | Lean |
| Two dependent pairs: at most 3, and 3 is reached | Lean; the example also by program |
| What acts can be read; repeatable answers cut the link; same law at every scale | Lean |
| OI's ring rule | all starts on small rings |
| World with prepared links | all starts; paper proof without decisions; all plans up to three acts with them |
| Second question in the noise world | program (30 and 60 runs), exact count by two participants |
| No laboratory can clean the region | paper proof |
| True comparisons under OI's fixed laws | all 16 starts, two participants |

**Order of work.** One participant built, one looked for obstructions. Both sealed their first results before any exchange. That no signals above 2 can't come from the law alone was found twice independently. In the second stage each attacked the others' worlds; the obstruction side broke the coordinator's noise world.

**A fresh critic raised three decisive objections to the first version of this report:** the limit was stated without its premise of independence, two successful attacks were missing from a table, and a known value was called new. All three are repaired. The critic also had the idea for the limit with dependent pairs, which was then proved in Lean. **In a second look the critic overturned the coordinator's first-ranked next question:** it was half answered, and its test could be passed trivially. Section 9 has the critic's better question. Both earlier versions are kept in the record.

**Forecasts, sealed before the calculations:** of seven, five were right. "Unreadable and unpreparable are the same" was shown in one direction only. "Links on half-known cells do nothing without signals" holds only for one cell alone.

**Not checked by a second participant:** the counts for OI's ring rule and the long lists of plans in the world with prepared links.

## 9. Recommendation

1. **Accept this round as conditional research.** Keep the draft open and unmerged.
2. **Stop looking for links between digits that every question simply shows.** Section 4 closes that road for many pairs, if comparisons are true and pairs don't notice each other.
3. **Next investigation, ranked:**

| Rank | Question | Why | Limits |
|-----|------------------------------------------|------------------------------------|---------------|
| 1 | **Can a law whose links join the two families make comparisons that hold up on asking again, but don't simply show the separate digits?** | Section 4 demands this, or links that depend on several questions at once. OI's fixed laws can't, if *x* and *p* are a site's values now and before. SM 3.1 joins the families, but hasn't been examined for this. | 45 min, 400 s, 4 participants |
| 2 | Why should nobody have a second link, or a cell beside a link? | All worlds here fail or stand with this. | 45 min, 300 s, 4 participants |
| 3 | Is the limit for *N* pairs known? | Needed before any claim of novelty. | 20 min, 2 participants, reading only |

**Test for rank 1, fixed beforehand.** Readers and notes are cells, and the allowed surroundings are listed first.

- (a) Each comparison alone is right for all starts of the two cells.
- (b) After both notes, in either order, asking both again gives the same two notes.
- (c) Each note agrees with separate questions of its own kind asked afterwards.
- (d) No allowed reader gets two notes that are both true of the digits before.
- (e) Only if (a) to (d) hold: is the mean of *S* above 2 + 2/√*N* possible, with signals below 0.01?

Quantum mechanics passes (a) to (d); plain disturbance fails (b). Stop with an example that passes (a) to (d), with a proof that none exists for a named class, or at the limit with no wider conclusion.
