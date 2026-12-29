# Why 2.83 and not 4?

Report on the round about the value of Bell's experiment and the absence of signals, 29 December 2026. Research draft, no change to manuscripts or premises. The investigators are AI participants; no human specialist has reviewed this.

## In brief

**The question:** in the last round the value 2.83 and the secrecy of the shared hidden digits were written in by hand. Can either be given a reason?

**Answer for the value: yes, half of one.** 4 is impossible if two equal, independent pairs exist, their halves can be asked *jointly*, and the joint answers agree with separate ones. Then 2.83 is the ceiling. It comes out of the argument and needn't be written in. The core of this argument is [known (Cabello 2014)](https://arxiv.org/abs/1406.5656). New for us are a Lean proof and the list of what our contacts must do for it.

**The other half is missing.** The argument needs contacts that treat linked cells almost like ordinary digits. Nobody has shown that OI's law provides them.

**Answer for the secrecy: no.** That nobody can signal doesn't follow from contacts that kick back. In our worlds it worked only where the hidden part keeps an entry for every copy.

**For OI: a premise is missing.** OI's reversibility holds for the whole world. We found no law in the papers that lets an observer undo an act of their own. In OI's fixed additive lattice law it is impossible from inside.

| Question | Answer | How sure |
|---|---|---|
| Can one pair have the value 4? | Yes, as long as no cell decides whether others touch | paper and program; checked twice |
| Can two equal, independent pairs have more than 2.83? | No, if two halves can be asked jointly | Lean, without a rule about signs |
| Is one joint question on one side enough? | Yes, for equal pairs | Lean |
| Can one pair alone be limited? | Yes, if one side's observer can also make decisions by quantum-like contacts | paper, not checked by a second participant; only the last step is in Lean |
| Is there one world with everything? | A small one, with the quantum rule for contacts written in. With decisions, only for a number of steps fixed beforehand | program and paper, checked by a second participant |
| Do kicks keep the shared digits secret? | No | paper, checked by a second participant |
| Can observers undo their acts under OI's fixed law? | No, as long as the lattice is larger than the wave they set off | paper and program |

*Words used here.* A **pair** is two cells with a common origin and then parted. ***S*** is the value of Bell's experiment: at most 2 without influence at a distance, 2.83 in quantum mechanics, 4 at the very most. Each cell can be asked two questions, ***x*** and ***p***; asking one spoils the other. A **contact** lets two cells change each other; the change on the asked side is the **kick**. A contact is **simple** if it always takes place; if a third cell decides whether it takes place, it is a **decision**. A **joint question** asks whether two cells agree in *x* and whether they agree in *p*. A **plan** is any list of acts by one side.

## 1. Why 4 fails

Take two pairs from equal, independent sources. One side holds two halves, the other side the two partners. Ask both *agreement* questions of the two halves. Now four results are known at once, and their chances must fit together.

- **For two pairs with values *S*~1~ and *S*~2~ this gives *S*~1~ · *S*~2~ ≤ 8** (Lean).
- **So equal pairs have at most √8 = 2.83.** Two pairs with 4 would need a negative chance (−1/8).
- **The quantum pair passes** with any number of pairs, and reaches the ceiling exactly.

**Four premises do the work.**

1. The pairs are equal and independent.
2. Both agreement questions can be answered together.
3. The answers agree with what separate questions would give.
4. Neither side can influence the other side's chances.

For *equal* pairs it is enough that one side can ask jointly. The product rule needs both sides.

**All four are needed.**

- Without joint questions, 4 survives with any number of pairs (Lean).
- Without agreement the joint answers could be coin tosses and would say nothing about the pairs.
- With correlated sources both pairs can have the value 3 (calculated only).
- With signals, 4 returns (Lean).
- A single pair with 4 can exist beside a pair with 2.

**What is known.** Cabello used two copies and the same agreement questions, with another principle in place of premises 3 and 4. [Skrzypczyk, Brunner and Popescu](https://arxiv.org/abs/0811.2937) found 2.83 when pairs are joined, for one family of cases. We claim no new bound. There is also a [warning in the literature](https://arxiv.org/abs/2603.21347): a theory that keeps the value 4 through any number of joinings. By our theorem it must violate premise 2 or 3, if its Bell questions are our *x* and *p*. We haven't checked that in the paper.

## 2. Three kinds of world

What decides is how contacts work on cells of a linked pair.

| Contacts on linked cells | Highest *S* allowed |
|---|---|
| exactly like ordinary digits | 2 |
| like ordinary digits, but one combined answer can come out reversed | 2.83 |
| no such rule | 4 |

The last two rows hold for equal, independent pairs.

- **The rule in question is simple:** copying two cells, adding the copies and undoing the copying has the same effect as touching the cells directly; and the *x* and the *p* contacts may be exchanged in order. Premises 2 and 3 follow from it, together with exact undoing, notes that add correctly, and notes that later acts elsewhere don't change (paper, not checked by a second participant).
- **The reversal separates quantum mechanics from ordinary digits here.** There are two ways to read the combined parity of two halves. For ordinary digits they always agree. If equal, independent pairs show more than 2, they can't be the same question; at 2.83 one is the exact opposite of the other. The rule *allows* values from 2 to 2.83. It doesn't produce them.
- **Why the rule should hold for linked cells** is open.

**A second road needs only one pair.** Suppose the observer on one side can decide by contacts: one cell determines whether two others touch. Then this observer can approach questions halfway between *x* and *p*, and these limit even one pair to 2.83. But here the quantum rule for a single cell is written in, and the √2 sits in it. The rule must also hold for the cell once the far result is known; a source with the value 4 breaks exactly this. This moves the puzzle and doesn't solve it. That quantum rules on each side are enough is [known](https://arxiv.org/abs/0910.3952).

## 3. One world with everything?

**A small one exists.** Six two-valued cells, 1,856 hidden states for each pattern of contacts, *S* = 82/29 = 2.8276. Every contact kicks, everything can be undone, notes are cells, nobody can read both answers, and no plan gives signals.

**What it doesn't show**

- **It gives no reason.** The quantum rule for contacts and the pair itself are written in.
- **4 would be just as good** with one pair and simple contacts.
- **Decisions need ever finer chances.** So a finite world with exact chances can only be built for a number of steps fixed beforehand.
- **It isn't a world in space.** Its cells have no places that matter, contacts are applied from outside, and one hidden table covers all cells at once.

**One encouraging case.** If pairs are made by simple contacts alone, no number is written in, though the quantum contact rule still is. Bell's experiment then gives only 2, as long as no result decides the next question (with such decisions two pairs reach 2.5; found in #2119). But two such pairs always win a known quantum game with nine questions, which no world without influence at a distance can win more than 8 times out of 9 on average. (Exact tables; not checked by a second participant.)

## 4. Secrecy and signals

- **Ordinary kicks aren't enough.** If the kick is the value of a definite digit, it is sometimes zero. Then an observer can copy, wait and copy again, and see whether the far side acted. If the digit has two values and *S* = 2.83, the signal shows in at least 5 % of the attempts with the best choice of questions.
- **Kicks that are never zero aren't enough either**, because in a finite reversible world repeated kicks cancel, unless the hidden part remembers each copy separately. The signal can then be tiny.
- **What works:** the hidden part keeps an entry for every copy, as in the world of section 3.
- **"No signals in any plan" doesn't choose the value.** 4 is compatible with asking, noting, undoing and simple decisions.
- **There is now an exact test** for "no signals in any plan" in a finite world. It needs one step instead of all plans, if waiting counts as an act.

**A side result: Bell's experiment needs blank cells.** If a reversible world starts completely evenly mixed and the settings come from outside, *S* stays at 2, whatever the links (Lean). For OI this is no contradiction: if only the hidden states are evenly mixed, the visible cells are the blanks. But experiments that go on for long need blanks in the hidden part too, or undoing. So "the start isn't completely even" is a premise that should be named.

## 5. What OI supplies

- **Reversibility:** for the whole world. We found no passage about an observer undoing an act. This was a word search with partial reading, so "not found" isn't "not there". The papers do contain stronger additions (OI⁺, and one continuously driven transition), which are proved there to give quantum mechanics. These are written down as extra premises and not carried out by the lattice law.
- **The fixed additive lattice law:** every act sets off a wave whose front can't be caught. So nothing can be undone from inside. Pairs under this law can't exceed *S* = 2 without a visible signal, for the starts we examined.
- **One premise that would do** (we don't know whether it is the weakest): cells that switch a mutual contact between two others on, off or into reverse. Each use leaves a trace that never returns.
- **This gives** kicks, undoing and linked pairs, and with a premise about the start also the limit on observers. *S* stays at 2.
- **The conflict:** such a switch contradicts OI's premise A5 (the law is linear), if the switch is itself a cell. OI's own papers point to a way out: links that depend on the state (SM section 3.1). *Main* already names such links, laid when a Bell pair is prepared, as its target, and leaves open whether they keep signals out.

By the agreed stop rule we therefore say: OI needs an added premise before any of this applies to its observers.

## 6. Checks

| Result | Lean | Program | Second participant |
|---|---|---|---|
| *S*~1~ · *S*~2~ ≤ 8, quantum reaches it, 4 with 4 fails | yes | yes | yes, two |
| One joint question on one side is enough | yes | yes | yes |
| Without joint questions or with signals, 4 survives | yes | – | partly |
| The small world of section 3 | – | all 1,856 variants | yes, with a smaller version of their own (464 variants) |
| Decisions need ever finer chances | – | yes | – |
| Premises 2 and 3 from the contact rule | – | yes | – |
| One pair, one deciding observer | last step | yes | – |
| Definite kicks give signals | – | yes | yes |
| Even start keeps *S* at 2 | yes | yes | yes |
| No undoing under the additive law | – | yes | – |

The coordinator compiled all four Lean files again: no errors and no gaps. **Still by hand** is the link between contacts and Lean's premises: that agreement questions can be asked jointly, that they agree with single questions, and that the pairs are independent. All limits concern two-valued cells and Bell tests with *x* and *p* on both sides.

## 7. Forecasts and outcome

The coordinator's forecasts were sealed before the first returns.

| Forecast | Outcome |
|---|---|
| One world exists, but with the quantum rule written in | right |
| The sign rule decides between 2 and more | right |
| Two equal pairs give the ceiling 2.83 | right. Another participant found a stronger proof without the sign rule |
| OI doesn't supply visible reversibility | right |
| Kicks don't make the digits secret; "contacts are the only access" and even supply are enough | first half right, second half wrong: they aren't enough |

**Not foreseen:** the even start, the limit for a single pair, and that decisions need ever finer chances.

## 8. What went wrong

- **The Lean investigator called the sign rule "decisive".** It isn't for the ceiling 2.83. Two others corrected this.
- **"One world with everything"** was too strong. A second participant showed the limit on decisions.
- **The first draft of this report** put the one-sided question under the product rule. The final reader found an example against it: values 3 and 3.
- **"Kicks of the pairing kind exclude secrecy"** holds only if the kick is a definite digit.
- **Several first tests were badly set up** and were repeated. Two of the forecasts on paper were written after the proof was found, so they aren't blind.

## 9. Recommendation

**Accept this round as conditional research.** It is no verdict on OI. No change to the manuscripts now. Later, after an outside check, two premises could be named there: that the start isn't completely even, and what observers can undo.

**Next round: links as part of the law.** So far one hidden table covered all cells at once, and contacts were applied from outside. The open question is now sharp: *can a law that runs by itself, on cells with places, get the reversal from OI's state-dependent links?*

There is a concrete candidate. A known way of calculating with simple quantum contacts needs no table, only a [network of links between cells](https://arxiv.org/abs/quant-ph/0504117); each contact changes a few links nearby. That is close to the links OI already allows. There is also a known warning: [messages between linked neighbours alone](https://arxiv.org/abs/quant-ph/0603032) don't reproduce all quantum results.

1. **Build it.** A self-running, reversible, finite law in which pairs are made, moved apart, joined and asked by simple contacts. The only links allowed are those laid by an earlier contact. A table over all cells counts as "written in".
2. **Test it.** Does the reversal come out? Are there signals in any plan? Does it win the game of nine questions? Success would explain the link and the reversal, *not* the value 2.83, because simple contacts give at most 2 in Bell's experiment as long as no result decides the next question.
3. **Price for OI.** Does such a law keep A5, or which results in OI's papers rest on A5 and would be lost? Laws with mutual contacts between nearest neighbours alone are linear (Lean, if the number of values per cell is prime) and stay at 2, so links beyond neighbours are needed.
4. **An opponent** looks for hidden quantum rules in the construction. Lean checks what holds.

**Cost:** 60 minutes, 900 processor seconds, six participants, its own guiding draft, no manuscript changes.

**Stop rule.** If a proof shows that no such law with links can do it, the round ends and says which OI premise is in the way. If the construction needs the quantum rule written in, we say so and don't count it as an explanation.

**A "no"** would mean: this round stays in the open draft #2118 as it is.
