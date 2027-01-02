# LX: independent Lean audit of this round's new theorems

*I am an AI participant, one instance of the same AI system as the authors. I wrote none of the audited files and changed none of them. Hashes of what I checked are in `recompile.log`.*

## Verdict
1. **No theorem is wrong.** I recompiled 29 files from clean copies, and they are still identical with the authors' files (`check.log`). Every theorem in them that the register names uses only the three standard axioms (propext, Classical.choice, Quot.sound) or fewer. None contains a gap (`sorry`), a further axiom or compiled evaluation (`native_decide`). Eleven small files were only read (list at the end).
2. **The two strongest results stand:** LF's `quantum` (with `quantum_world`, `largest`, `sign`) and D1's `Rigid.all_plans` and `only_one`. Both hold for any number of bodies. Both are *reconstructions*: from stated rules for counts to quantum tables. Neither gives a physical cause of its rules.
3. **Four sentences say something else than their theorem:** D2's "silence from every complete configuration" [`carried_only`]; EX's and E1's "own counts" [`silent_limit`, `made_limit`]; D1's "no amplitude" for `all_plans`; F1's headline on records [`copied`]. I proved the missing versions of the first two myself.
4. **Levels** are sometimes given too high. I find level 1 and 2 almost everywhere. Level 3 or 4 in Lean is reached only by small discrete models (E1 `Bits`, E2 `Model`).

**Words.** *Level 1*: assumptions give the result. *Level 2*: a stated model meets the assumptions. *Level 3*: preparations, contacts and observers exist in the model. *Level 4*: counts that inhabitants can take show the effect. *Plan*: a list of acts. *S*: the sum of four averages in the uncopied test; own contents give at most 2. *Act asked alone*: without the other side being asked in the same run. *Dice*: chance in the law. *Same / weaker / different*: how the theorem compares with the report's sentence ("weaker": the theorem says less).

## The question on `Rigid`: what is assumed?
`World c d n ch` is about one function `ch w s a`: after plan w, from starts s, the share of runs in which all n bodies say yes along the directions a.

| Premise | What it really says | How strong |
|---|---|---|
| `pos` | no share is negative, for all plans and all real directions | ordinary, but for **all** directions |
| `none` | without acts: independent bodies, each with (1+cos)/2 | **the square rule for ONE body is put in here**, for all directions |
| `mix` | in every plan, the share depends on each start only through its two averages, and linearly | **strong**: no third property of a start ever shows |
| `ask` | for each plan and start, the share is *some* polynomial in the final directions, of any degree | weak |
| `turn` | a turn of a fresh body gives another fresh body | ordinary; one turn size for all bodies |
| `yes`, `no`, `cross` | if the contact is the **first** act and the two bodies start "sure" (body sure along the axis, device anything; or both sure crosswise), the couple is afterwards, **for every later plan**, the same as a stated pair of fresh separate bodies | **strong**: this is "sure means separate", no unseen note |

- *Linked bystanders.* At that first act no body is linked yet. The other bodies may have any fresh starts. Nothing is assumed about a contact made later on linked bodies, or beside linked bystanders: the proof by induction derives it. But "every later plan" includes links with all bystanders formed later. So the absence of an unseen note is assumed beside bystanders too.
- *Is the squared amplitude put in?* For one body yes (`none`). For contacts on the general start, and so for linked bodies, **no**: that the share is the square of one sum over histories is the conclusion. D1's sentence "No amplitude, no wave" should name the one-body rule.
- *Not in the theorem:* S = 17/8 isn't a premise. `Full.full` gets the table after **one** contact from 17/8. The step from that table to `yes`, `no`, `cross` in every later plan is on paper, and so is "all directions can be made". Readings and decisions in the middle of a plan aren't Lean objects.
- *Can the premises hold together?* Yes [`real_quantum`, for every turn and every n]. With c² + d² = 1 `only_one` is a true equivalence, both directions proved.

## The questions on LF
- *Any number of bodies, all directions?* Yes. n is arbitrary, and single questions and fresh bodies run over all unit directions.
- *Does `quantum_world` meet exactly the hypothesis of `quantum`?* Yes: the same structure `World (-1)`, with 𝒲 = Q. The rules only say "if this table occurs, then that one", so the empty family meets them too. The content comes from `start_Q` (a start exists) and `of_state` (every positive matrix gives a table in Q). With `quantum` this makes Q exactly the tables of positive matrices.
- *Hidden in definitions?* (a) **Linearity:** the average along a direction *is defined* as the combination of three numbers. (b) **Sum rule:** one number serves for the product of two single answers and for the comparison. (c) **Multiplication:** the clause `prod` is the quantum multiplication of X, Y, Z written for averages, beside all other bodies. (d) No state, matrix or amplitude is hidden. LF says (a) to (c) openly.
- *Derived all the same:* positivity for all vectors, what becomes of words that don't fit, the sign, any number of bodies.

## Register
*Recompiled by me, standard axioms, unless the row says "read only".*

| Theorem, file | Statement in one sentence | Hypotheses | Level | Against the report | Note |
|---|---|---|---|---|---|
| `quantum`, LF/Main | every table of a family that obeys the rules, for any n, is the table of a positive matrix | `World (-1)` | 1 | same, one word | matrix not normalised: say "quantum state times the share of runs" |
| `quantum_world`, LF/Model | the family Q obeys these rules | – | 2 | same | maps on tables, no device |
| `largest`, `of_state`, LF/Exact | every such family lies in Q; every positive matrix gives a member of Q | `World (-1)`; positive matrix | 1, 2 | same | |
| `sign`, LF/Sign | the rules with a constant s, s² = 1, and one start exclude s = +1 | `World s`, a start | 1 | same | met by Q |
| `reconstruction`, LF/Exact | both together | as `sign` | 1, met | same | |
| `without_compare`, LF/Exact | a family with all rules but the comparison has a table that isn't in Q | – | 2 | same | shows nothing about the need of the other rules |
| `no_long_row`, LF/AuditFair | stock within ±B at start and end, n times yes ⇒ n·(j−a) ≤ 2B | those | 1 | same | "independent answers exclude this" is paper |
| `no_quarter`, LF/AuditStarts | two even mixtures with the same spread, later chances fixed by contents: changes ¼, ¼, ¾ impossible | finite contents | 1 | same | |
| `all_plans`, D1/Rigid | every share is the square of the real quantum amplitude, any n, every plan of contacts and turns | `World`, c²+d²=1 | 1 | same; level 3, 4 **too high** | see above |
| `real_quantum`, `only_one`, D1/Rigid | real quantum theory meets the premises, and nothing else does | c²+d²=1 for the second | 2 | same | |
| `Full.value`, `bound`, `full`, D1/Full | for a contact table of the given shape S = 1+(9/8)(a+b)α; no negative chance ⇒ S ≤ 17/8; with equality all seven numbers are the quantum ones, up to one common sign | shape of the table; no negative chance for **all** directions | 1 | same | the shape is paper |
| `Full.sure`, `Full.met` | sign +: crosswise starts stay a product table; the premise is met | – | 2 | same | one contact only |
| `only_quantum`, D1/Patterns | of 512 listed patterns, one without a negative chance in any plan with two contacts is among 8 listed ones | p in the list | 1 | same, two limits | that the eight are quantum contacts, and pass **all** plans, isn't in Lean (63 plans are) |
| `uncopied`, D1/Steps | 1+(9/8)mk ≤ 17/8 for m, k within ±1, equal only at m = k = ±1 | – | 1 | arithmetic only | S isn't in it; cite `Full.value` and `Full.bound` |
| `growth`, D1/Steps | a bounded set of states closed under the link step with factor m ⇒ m within ±1 | a start, boundedness | 1 | same | boundedness from "no negative chance" is paper |
| `no_deviation`, D1/Steps, Rigid | a term D·x₁z₂ added to a square never gives a negative number only if D(c₀²−c₁²) = 0 | – | 1 | same | now used inside `all_plans` |
| `room`, `whole_steps`, `full_part`, D1/Steps | 2n ≤ n² + J; one-to-one and bounds ⇒ whole steps; one inequality | linear one-to-one map | 1 | same | that the model of `real1_twice` reads as required isn't in Lean |
| `limit_in_time`, EX/Time | S ≤ 2√2 with one fixed act per question, no exchange assumed | nothing lost, no negative count | 1 | same | |
| `silent_limit`, EX/Time | the same with acts of its own in each of the four contexts | for **every** amount, act A *asked alone* gives the same count for both y; the same for B | 1 | **different** from "neither side's own counts" | replaced by `silent_seen`, below |
| `made_enough`, E1/Reach | a count that loses nothing and is 0 on all amounts that can be made is 0 everywhere | the five listed acts | 1, 2 | same | rational amounts, body and device with four ways |
| `made_limit`, E1/Reach | `silent_limit` with silence only on amounts that can be made | as above | 1 | same gap as `silent_limit` | replaced by `made_seen`, below |
| `product_silent`, `four`, `linked_signals`, E1/Products | acts ±Y: own averages 0 on all product amounts, S = 4, one linked amount signals | – | 2 | same | "own average" is again the act alone; here the acts of a context are exchangeable [`acts`], so it is the same number |
| `limit`, E1/Limit | S ≤ 2√2 on amounts that add with signs | four *additive* acts, each twice nothing and lossless; exchange | 1 | add "additive" | the exchange isn't needed [EX] |
| `model`, `model_value`, E1/Limit | the balls meet these hypotheses; averages ½, ½, ¾, −¾ | – | 2 | level 4 **too high** | amounts for pairs are supplied, counts are calculated |
| `silent_ceiling`, JT/Ceiling | S ≤ 5/2 from silence and a sorted pointer | pointer "up" in ¾ of the runs, body averages ±½ in the groups | 1 | name the hypothesis | met with equality by `quantum_counts` |
| `quantum_limit`, F2/Copies | S² ≤ 8 | one D for all four questions; no interference, real or imaginary, inside a setting pair; two named events not negative | 1 | same | I prove more: p² + p′² ≤ 4 [`disc`] |
| `met`, `ctx16`, F2/Copies | a functional with S = 14/5 | – | part of 2 | "meets the hypotheses" is half in Lean | see `meets_all`, below |
| `strong`, F2/Closure | a class closed under composition, with no negative event and one case of destructive interference, has only strongly positive members | also: size of D(A,A′) squared ≤ weight(A)·weight(A′) for that case | 1 | same in the text, headline omits this condition | example: part 2 |
| `crowd`, D2/Crowd | sum of S over n couples ≤ 2n + 2√(mn) if devices differ only by m contents | contents and common data fixed | 1 | same | averaging over dice is paper, one line |
| `ceiling`, D2/Ceiling | S ≤ 2√2 if one reading on each side is silent for all separately prepared starts | one unitary per setting pair for all starts | 1, 2 | same | example: part 2 |
| `family_factors`, D2/Tensor (read only) | the four acts are f·(A⊗B)·U₀ | silence of **all** readings of one part | 1 | slightly weaker | the statement doesn't say that A, B are unitary or that f has size 1 |
| `budget`, D2/Budget | S ≤ 2 + the four mean changes made after parting | contents independent of the choices | 1, 2 | same | "in at least 1/16 of the runs" is a further step on paper |
| `carried_only`, D2/Budget | S ≤ 2 if no act changes the partner's average **at all** | that | 1 | **different** | see `silent_no_dice`, below |
| `tie_numbers`, `ceiling`, `own_23_24`, `own_7_8`, `unlinked_5_8`, F1/Tie | S = 3p − 7/8; own contents under the same rule give p ≤ 23/24, 7/8, 5/8 | rule for a second meeting, the counted averages | 1 | same | the last three had no example: see `own_model`, below |
| `copied`, F1/Tie | a copied pointer gives S ≤ 2 | the choice at the body doesn't change the counts of (copy, further body) | 1 | headline 7 **omits this hypothesis** | |
| `one_observer`, E2/Log | the weight of all noted answers is a function of the log of one body that took part in all of them | exchange of acts on separate bodies; plain acts keep the weight | 1 | same | the reader also needs the law, the common start and the number of ticks |
| `eraser`, `undone`, `copy_divides`, E2/Log | the numbers 1, ½, ¾, 0; a copy divides until it is handed back | the acts of this model | 2, 3 | same | one observer only, so no test with two readers |
| `not_settled`, E2/Log | these four averages can't come from one list of contents | the same list for all settings | 1 | same | name it: choices independent of contents |
| `S_v`, `above_iff`, `chain`, `S_dir`, `no_threshold`, F1/Bridge, Chain | S = 1 + 9v/8; above 2 exactly for v > 8/9; other body directions: any v > 0 is enough | quantum rule for the pair | 1, 2 | same | `S_n`: the n further bodies enter by a recursion, the n-body circuit isn't a Lean statement |
| `tie`, `marker`, `H_effect`, `back_v`, F1/Bridge | identities for every state of the pair | quantum rule | 1 | same | |
| `strong`, `one_functional`, E1 (read only) | no negative count ⇒ the double sum is never negative | nothing lost | 1 | say "whole-number combinations" | real ones need a limit, on paper |
| `indivisible`, E1/Bits (read only) | same middle chances, different end chances ⇒ no table in between | – | 1 | same | the link to `counts` isn't in Lean |

## What I added
All compiled with standard axioms (`check.log`).

| File, theorem | Says |
|---|---|
| `Silent.lean`, `silent_seen` | Each setting pair has acts of its own. In the joint run B acts first, then A. If, for every amount, the share with exit 1 on side A, *as seen in the joint run*, doesn't depend on y, and the share on side B doesn't depend on x, then S ≤ 2√2. No exchange, no product form, no common act |
| `Made.lean`, `made_seen` | the same with silence only on the amounts that can be made in E1's world. This closes the gap in E1's headline |
| `Made.lean`, `aQ`, `bQ`, `made_model_one`, `made_model_silent`, `made_model_S` | the balls meet all hypotheses of `silent_seen` and `made_seen`, with S = 5/2 |
| `LinkD2.lean`, `silent_no_dice` | no dice, and from every complete configuration the partner's average doesn't show *which* act was done ⇒ S ≤ 2. This is the sentence in D2's report |
| `LinkD2.lean`, `dice_four` | with dice that sentence is false: one single starting configuration, silent, S = 4 |
| `LinkTie.lean`, `own_model` | a sorted mixture of bodies meets all hypotheses of `own_23_24`, `own_7_8` and `unlinked_5_8` together, p = 5/8 |
| `LinkF2.lean`, `disc` | under the hypotheses of `quantum_limit` even p² + p′² ≤ 4 |
| `Model145.lean`, `meets_all` | F2's functional with S = 14/5 meets all hypotheses of `quantum_limit` (finished in part 2) |

## Wording corrections
1. **D2, answer 4.** Replace [Lean `carried_only`] by [Lean `silent_no_dice`, LX], and keep "deterministic": with dice the sentence is false [Lean `dice_four`]. `carried_only` proves only: "if no act changes the partner's average, S ≤ 2".
2. **E1 headline and EX, joint conclusion.** "No choice on one side shows in the other side's own counts, for any amount" → cite `silent_seen`; for amounts that can be made → `made_seen`. `silent_limit` and `made_limit` are about each act asked alone.
3. **D1, section 6.** "No amplitude, no wave" → "No amplitude for linked bodies. For one body the rule (1+cos)/2 is a premise, for all directions." Add: "that sure starts stay separate in every later plan, bystanders included, is a premise".
4. **D1, `all_plans`.** Level 1 with `only_one` at level 2, not 3 and 4.
5. **D1, `only_quantum`.** "Of 512 patterns at most eight survive all plans with two contacts; for these eight 63 plans were checked in Lean."
6. **D1, answer 2.** Cite `Full.bound` for S ≤ 17/8, not `uncopied`.
7. **LF.** "The table of a quantum state" → "the table of a quantum state, times the share of runs". Rules are closure rules; name `start_Q` with them.
8. **F1, headline on records.** Add: "if the choice at the body doesn't change what the device side counts".
9. **F2, answer 3.** For `Closure.strong` name the condition on the size of D(A,A′); `ClosureFull.strong` (FX) doesn't need it, and F2 now cites that one. **F2, levels:** for "meets the hypotheses" cite [Lean `meets_all`, LX], not `ctx16`, `met` alone.
10. **E1.** `limit`: "four additive acts". `model`: level 2, not 4. Positivity: "for whole-number combinations".
11. **JT, answer 4.** Add to "single-body counts": "and a pointer whose groups hold ¾ and ¼ of the runs, with body averages ½ and −½ in them".
12. **E2, `one_observer`.** The reader also needs the law, the common start and the number of ticks. **`not_settled`:** name the assumption "contents independent of the choices".
13. **D2, answer 1.** "In at least 1/16 of the runs" is a further step on paper; Lean has "the four changes add up to at least 1/8".

## Sample of LF's audit of last round
I read `FH/First.lean` and `CX/Starts.lean` again and agree with LF. `fair` is one line of addition about a row at one device. With a stock bounded in every run, long rows of equal answers are impossible [`no_long_row`, recompiled], so independent answers are excluded. `no_quantum_starts` holds as stated, and `no_quarter` supplies the missing line. I found nothing that LF missed.

## Open points
- *Steps that carry results and exist only on paper:* D1, the shape of the contact, "all directions can be made", and the bridge from `Full` to `Rigid`. F2, the sentence that countable events exclude no silent table. LF, tomography: that tables say everything about a state.
- *Physical origin.* The premises that carry most of the quantum content are: gentle comparison (LF); sure means separate and two counts only (D1); amounts with signs for pairs (E1); one D for questions that exclude one another (F2). No theorem of this round derives any of them from a law.
- *Read, not recompiled by me:* E1 Settings, Common, Recomb, Bits; E2 Small; F1 Model, Control; F2 Words; D2 Tensor, Plane, Control. I found no false statement and no forbidden word in them. The E1 and E2 files were recompiled by EX. EX's files other than `Time.lean` I didn't audit. In FX, UN and DX I checked the theorems named in part 2 only.

# Part 2: FX, DX, UN and the missing examples

**Verdict.** All theorems asked for are right and compile from clean copies with standard axioms only (`recompile2.log`). FX's two headline statements now have a model in Lean. One of UN's sentences needs its hypotheses spelled out.

| Theorem, file | Statement in one sentence | Hypotheses | Level | Against the report | Note |
|---|---|---|---|---|---|
| `ClosureFull.strong`, FX | every member of the class is strongly positive, complex combinations included | (1) every member is Hermitian; (2) **no event of any member** has negative weight; (3) any two members, equal ones too, side by side are again a member; (4) one member has two exclusive events with Re D(A,A′) < 0 | 1, 2 | same | F2's extra condition on the witness is gone |
| `no_partner`, FX/General | S² ≤ 8 | (1) to (3), and one joint D for all four questions **in the class**, with no interference, real or imaginary, inside each setting pair | 1, 2 | same | no foreign body and no negative entry assumed: without a negative entry Bell's limit 2 follows |
| `all_but_cross`, DX/Note | a world with a note about the last partner meets every premise of D1's `World` except `cross`, for any n | – | 2 | same | each rule is checked in every later plan |
| `uncopied_same`, DX/Note | after one contact, and after a second one of the same device with a third body, all chances are quantum | three different bodies | 2 | same | "so S = 17/8" is a step on paper |
| `again`, DX/Note | body crosswise, device blank, contact twice: the start comes back always in quantum theory, never here | – | 2 | same | 4 is the weight of a sure result there |
| `not_world`, DX/Note | this world isn't a `World` | two bodies, c² + d² = 1 | 2 | same | with `all_but_cross`: only `cross` can fail. So P5 can't be dropped from D1's theorem |
| `tie_looked`, UN/Look | S = 3p′ − 7/8 | the formula for a second meeting holds in each group; averages ¼, ¼, ½, ½; asking X first leaves both H-averages as they are | 1, 2 | same | the formula is assumed; that it follows from one-body counts is F1's `unlinked`. p′ is the return share after the crosswise look, not p |
| `Join.limit`, UN/Join | S ≤ 2√2 | nothing lost, no negative count; additive, lossless acts in each context; the demand N with weights of **either** sign, for **all** amounts; every amount's table is a signed sum of tables of unlinked starts; silence for unlinked starts | 1 | **hypotheses left out** | no model in Lean (UN says so); "own counts" again means each act asked alone |

**Is the class of sums of products an instance?** Yes. D(i,j) = Σₖ star(f(k,i))·f(k,j), with any finite number of terms, meets (1) to (3) [`sums_closed`]. Two ways with amplitudes 1 and −1 give (4) [`sums_dark`]. F2's functional with S = 14/5 is in this class and meets all hypotheses of `no_partner` [`no_partner_met`]. So neither statement is empty.

**What an honest headline must name.** Demand (2) covers *all* events, also those that join answers to questions which exclude one another. No inhabitant can count these. And (3) asks the product rule for them as well. FX's theorem removes the foreign body, not this demand.

**Added in part 2** (all with standard axioms)

| File, theorem | Says |
|---|---|
| `Examples.lean`, `sums_closed`, `sums_dark` | the class of sums of products meets the hypotheses of both `strong` theorems |
| `Model145.lean`, `meets_all`, `no_partner_met` | F2's functional meets all hypotheses of `quantum_limit` and of `no_partner`, S = 14/5 |
| `ExampleD2.lean`, `product_acts` | all pairs of acts A ⊗ B, unitary on each side, meet the hypotheses of D2's `ceiling` |
| `JoinSeen.lean`, `limit_seen` | `Join.limit` with the counts really seen in the joint run |

**Wording**
1. *UN, section 2:* "nothing lost for pairs + N + silence for unlinked starts ⇒ S ≤ 2√2" → add: "for additive acts, if N holds for all amounts with weights of either sign, and every table is a signed sum of unlinked ones" [Lean `limit_seen`, LX]. `signed_iff` links this form to N only for preparations that count all runs as 1, so not directly for amounts.
2. *FX and F2, on `no_partner`:* add "no event negative, also those that nobody can count".
3. *DX:* "S = 17/8 [Lean]" → "all chances of the test's two contacts are quantum [Lean], so S = 17/8".

*CPU:* 317 of 330 s in all. Two runs were stopped at their own limits (15 s and 14 s). About 29 s went into other failed first versions. *Reproduce:* `check.sh` (about 250 s, not rerun as a whole). `check.log` joins the real outputs of both parts; nothing was retyped.
