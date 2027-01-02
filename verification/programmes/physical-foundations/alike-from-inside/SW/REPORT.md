# Switching protected matter: what a readable recoil forces (SW)

**Answer.**
1. **Own contents, protection and a switch whose recoil can be read from the decider exclude one another** [Lean]. This needs single questions X and Z only: no comparison, sum rule, sign, turn or chance. It holds for any number of bodies and any deciding fact [Lean, SX `exposed_any`]. So matter that carries its own answers must *hide* the recoil or let a body be exposed, however rich it is underneath.
2. **"Readable" is a condition on the switch. It doesn't follow from a one-to-one law, nor from a switch that can be undone.** Own contents can hide the recoil for good (section 3).
3. **The odd sign follows as well, once comparisons with a constant product are added** (section 4). The argument needs no own contents, no quarter turn and no sum rule in sorted runs.
4. **No ball and no limit for S follow.** Real quantum theory meets every premise.
5. As an explanation all this is conditional. Why a switch on protected matter should show its recoil is open.

I wrote B3, so this isn't independent of it. *Minus* is the answer −. *Open*: both answers equally likely. *Blank*: a body with X = + for sure. *Plain contact* of two blanks: afterwards X of one is − exactly if Z of the other is −. *Own contents*: every body carries its answers to X and Z, perhaps with own chance digits; asking one body doesn't disturb another. *Exposed*: a record makes Z and X of a body both sure. *Lean*: how far the chances of X are from even beside a sure Z. Tags as in the common brief. "SX" marks what comes from the opponent.

## 1. Main theorem
Blanks; a switch acts; then each body is asked X or Z once.

**General form** [Lean, SX `exposed_any`; all 2,048 rules for four bodies, finite]. *Let f be any yes-or-no function of the Z answers. All combinations of Z can occur. X of each body is − exactly if flipping its Z changes f. Suppose the state of a third body, or of several, decides whether two bodies are in contact. Then with own contents a record on others exposes one of the two.* So own contents, protection and readable recoil together allow plain contacts only.

**Three bodies, premises in words**
| Premise | |
|---|---|
| **Decides** | Z₁ decides whether 2 and 3 have the plain contact: X₂ = − exactly if Z₁ = Z₃ = −; X₃ = − exactly if Z₁ = Z₂ = − |
| **Readable recoil** | X₁ = − exactly if Z₂ = Z₃ = − |
| **Protected** (weak) | no record made on *other* bodies makes both Z and X of a body sure |
| **Silent** | what two bodies show doesn't depend on the question to the third. Own contents imply it |

*Used silently:* X or Z can be asked freely after the same preparation, and something can occur at all.
**Fires:** "Z₁ = Z₂ = − can happen". This is no premise of its own: with own contents it follows from those above as soon as anything can occur [Lean, LX `one_must_go'`, `fires_free`].
**Less is enough, if Fires is taken as a premise.** Two separate savings, not proved together:
- half of the recoil rule: Z₂ = Z₃ = − makes X₁ = − [Lean, LX `one_way`];
- protection of the decider alone, with the whole recoil rule [Lean, LX `one_body_enough`]. The record is then X₂ and X₃ = −: it makes Z₁ and X₁ sure. Here Fires can't be dropped [Lean, LX `lone_ok`].

**Proof** (from Fires). Let X₃ = −. Then Z₁ and Z₂ are surely −. Protection leaves X₁ open to both answers; take X₁ = +. Z₂ is still surely −, so X₂ = − must be possible. So **(+, −, −) must occur for X, X, X** [Lean `forced_case`]. Settled answers can't give it: X₂ = − means Z₃ = −, X₃ = − means Z₂ = −, and then X₁ = − [Lean `one_must_go`]. This last step needs one-way certainties only [Lean, SX `core`].
**The exposing plan.** With own contents, whenever X₃ = −, X₁ tells X₂ while Z₂ is known [Lean `how_exposed`]; ¼ of the runs for fair Z [finite].

**With errors** [Lean `with_errors`]. *Let the three rules for X₁, X₂, X₃ fail in shares ε₁, ε₂, ε₃ of the runs. With own contents, the runs with X₃ = − in which "Z₂ = − and X₂ = X₁" is wrong are at most ε₁+ε₂+ε₃ of all.* For fair Z this means [proof]:
- naming Z₂ = − and X₂ = X₁ from the record (X₃ = −, X₁) goes wrong in at most (ε₁+ε₂+ε₃)/(¼ − ε₃) of its runs;
- if only the recoil rule fails, some record leaves a lean of at least **1 − 8ε₁** beside a sure Z;
- open X beside every sure Z therefore needs ε₁ ≥ 1/8. An inhabitant can count this.

**What happens without a premise** [Lean]. Each of these worlds meets the others and Fires:

| Dropped | World |
|---|---|
| Protected | even matter with every recoil readable |
| Readable recoil | even matter, the decider's recoil unreadable; protected |
| Decides | even matter, the recoil of body 2 unreadable; protected |
| Own contents | quantum theory: all others hold together (`quantum_has_all`) |

*The switch must act on X too:* reciprocally on 2 and 3, and readably on 1. A reversible controlled gate alone isn't the premise. The toy Toffoli that acts on Z bits only leaves X₁ and X₂ at + [finite, SX; its source read by LIT].
*Is "Protected" fair?* It is weaker than what an inhabitant would mean, and half-known matter meets it before the switch [finite, SX]. If the switch uses an arm, the arm counts as one of the other bodies.

## 2. With chances
- **Strong protection** (X is open whenever Z is sure) and fair Z fix all eight tables for X and Z. They are those of quantum theory [finite]: P(+,−,−) = 1/16.
- **Without it four numbers stay free** (seven if chances could be negative), and in every such table bodies 2 and 3 have **S = 2 + 4·P(X₂ = X₃ = − | X₁ = +)** [finite]. Quantum theory: 7/3. Under weak protection S is above 2 in every case and comes as near as we like to 10/3 [finite, SX]. So single questions give no quantum limit.
- On one line of such tables, with lean l of the product X₂·X₃ when X₁ = −, S = 2 + (1−l)/3. It runs from even matter (l = 1, S = 2) through quantum theory (l = 0) to l = −1, S = 8/3.

## 3. Readable, undoable, without loss: three different things
| World (SX) | One-to-one, nothing lost | Switch done twice is nothing | Recoil readable | Protected |
|---|---|---|---|---|
| decider has an open digit h that X and Z don't show; the switch adds Z₂∧Z₃ *and* h to X₁ | yes | yes [Lean `sw_undoes`] | no | yes for one use [Lean `undoable_protected`]; in longer plans h is found out [finite] |
| *tape world:* each body has an endless private table of digits and a memory of its acts; each switch uses a digit of its own; undoing takes the memory back | yes | yes | no | yes in all 3,728 plans checked [finite]; for all plans [proof] |
| quantum theory | yes | yes | yes | yes, but not own contents |

So protection *can* be a law with own contents, and survive every shield. The tape is supplied by hand: a counterexample, no explanation.
**What distinguishes them.** Switch, let a partner read a further fact, switch again, nobody copies. In quantum theory the recoil of the net switch is readable. In the tape world it isn't. A sufficient condition for readable recoil: undoing still works after a partner's Z was altered by a plain reading, and that reading leaves alone whatever hidden contents cover the recoil [proof, SX].
*Other stores.* On a helper that is read by single questions: no escape [proof, SX]. Jointly with a key kept by a partner: an escape only if the key can be read together with that partner's Z, but not with its X [finite, SX].

## 4. The sign
**Argument** [Lean, SX `not_even`, `odd`]. Compare ZZ and XX of 2 and 3 in one run. Let ZZ = −. Then X₁ = + for sure, by the readable recoil. Without contact (Z₁ = +) the blanks show XX = +. Suppose a plain contact could give XX = − beside ZZ = −. Then this record would make Z₁ = − sure as well, and the decider would be exposed.
> **After a plain contact of two blanks, XX = − and ZZ = − never occur together.** In even matter they always do so when ZZ = −. If XX·ZZ is constant, it is −1.

*Needs:* readable recoil; weak protection of body 1 against records made by comparing 2 and 3; silence for comparisons; "Z₁ decides" for comparisons too; untouched blanks show XX = + also beside ZZ; ZZ agrees with Z₂, Z₃ and leaves X₁ alone. *Instead of the constant product:* the sum rule once, for an unsorted pair (XX averages 0, ZZ fair) [proof, SX]. *Not assumed:* own contents, strong protection, sum rule in sorted runs, a turn. So the argument excludes **every** even world with these premises.
*Is the sign hidden in a premise?* Not in the single-question tables: a world with the quantum tables and an even comparison exists, and it exposes the decider [finite]. The sign enters with protection against records from comparisons.
*Without a constant product and sum rule* the sign isn't forced: XX = + always after a contact exposes nobody through (ZZ, XX) [finite].
**Triangle.** Let s = XX·YY·ZZ and t = XZ·ZX·YY be constant for each pair. After a plain contact XZ = ZX = +, so t = −s. Three contacts in a ring make XZZ = ZXZ = ZZX = + sure, so YY = t for each pair. If the three YY can be read in one run, their product is +, and **s₁₂s₁₃s₂₃ = −1** [proof; algebra in Lean `triangle`].

**Against last round's three-body argument.** Both use blanks, silence, a constant product and some gentleness. Saved: the quarter turn with its quoted sign, the sum rule in sorted runs, repeatable notes. New: protection, and a three-body switch with readable recoil. Section 1 is a different argument: it has no sign at all.

## 5. Other worlds
| World | Verdict |
|---|---|
| pilot waves [memory]; real quantum theory | all premises hold. Definite contents, but not own ones; no ball |
| label worlds | hold; further labels and S up to 4 in them aren't excluded |
| ledger | odd sign, but its list can't express the recoil rule. So the odd sign doesn't give a switch |
| square world, boxes | X and Z of a body can both be sure: not protected |
| fresh and careful links (even) | can't have such a switch with the premises of section 4 |
| world T | no switch on record: unresolved |

## 6. Outside and inside; use for the main line
*Outside:* the recoil is a fact about two other bodies. In the tape world it exists and is covered by a digit of the decider. *Inside:* three experiments with single questions show whether it is readable. *Step:* the Lean theorems for one use; for longer plans paper proof. *Supplied:* switch, blanks, protection, comparisons. *Better equipment:* a fixed cover is found out, the tape isn't.
*Origin of "never Z and X both sure":* in the law: possible (tape world), by hand; hidden from inhabitants: supported where the recoil is covered; made by the contact: unresolved.

**If a shielded switch shows its recoil, own contents are out. Whether it does is a fact to be counted; neither reversibility nor shielding gives it.** Mechanisms inside single bodies can protect only as long as the recoil stays unreadable, lost or covered.

**Is this the demand "uncopied readings count as in quantum theory" (NR, 17/8)?** No, though they are relatives. Both say that a contact nobody has copied leaves a relation which separate questions to the carriers can show, and both then exclude own contents by an argument of Bell's kind. But neither gives the other. Even matter shows every recoil, also that of the uncopied plain contact, and has own contents, so it stays at 2 in NR's experiment. Conversely, NR's 17/8 concerns one plain contact at 0°, 60° and 120° and says nothing about a third body as decider. NR needs the quantum numbers and no protection; this needs protection, certainties and a third body, but no number. What a readable recoil shows is also less than "what was done to the decider": only whether both Z were −. A common principle that gives both would be worth finding; I have none.

**Known.** The contradiction itself is the published Hardy argument for the state made by this switch, with the same settings and the value 1/16 (Gachechiladze, Budroni, Gühne 2016, arXiv 1507.03570) [source, read by LIT]. Ours is the reading of its premises: that (+,−,−) must occur is derived from a switching rule and protection, without the quantum state. LIT found no earlier derivation of this kind. The general form, the sign argument and section 3 weren't searched. Without distance this speaks of settled, undisturbed answers, not of nonlocality.

## 7. What an opponent should attack first
1. The "all plans" proof for the tape world (paper only).
2. Section 4: "Z₁ decides" for comparisons, and that ZZ leaves X₁ alone. That is gentleness beside others, unexplained as before.
3. Is there a natural law in which a cover like the tape arises, or a natural reason for readable recoil?
4. Weakly protected worlds with S between 7/3 and 10/3: do any of them survive longer plans?

*Reproduce:* `check.sh` (`switch3.py`, `Switch3.lean`, and the opponent's `../SX/SX.lean`), log `check.log`. LX's theorems are in `../LX/Mut.lean`, checked there.
*Attacked by SX. Corrected: the premise (readable, not lossless or undoable) and what follows from it, the sign argument, the even counter-world, the free numbers and S in section 2, and the credit to published work. Lean audit by LX: Fires, half of the recoil rule, protection of the decider alone.*
