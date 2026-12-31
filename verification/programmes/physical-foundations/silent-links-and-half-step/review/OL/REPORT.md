# OL: independent attack on law L (DA2)

*Research record by one AI participant who wrote none of DA2. Nothing adopted.* Tags as in the common brief.
**Fixed before computing.** *Attack wanted:* a plan built only from L's contacts whose later acts, outside B's ordinary past, change the chances of B's notes. *Smallest example:* A hands a carrier to B, or B's decisions use both kinds of records. *Opposite:* one theorem for exact digits and any plan of the whole world. *Stop:* a signal, or that theorem in Lean.

## 1. Answer
1. **No signal found, and none exists within L as stated.** The step DA2 left to prose is now closed in Lean (section 2), in a stronger form: one plan for the whole world, any number of parties, carriers that change hands, decisions by all kinds of records, all fine digits counted.
2. **S = 9/4 in both pairs stands**, and readers can make such pairs themselves by noted contacts. "17/8 when crossed" stands.
3. **"Secrecy is derived" is true for half of it.** That *unused* digits stay unknown follows from the contact and the start law. That *used* digits and links can't be seen is written in. Any two-valued trace of a used digit beside the result is a signal.
4. **L isn't yet a world.** Who meets whom is a free input, not part of the law. The readers' deciding is outside L. Two far contacts at the same moment have equal chances in both orders, but not equal results: a deterministic L needs a hidden order.
5. **Three statements of DA2 are too strong:** finite contents always signal; even D is necessary for silence; known strings give full signal. A counterexample is in section 4.
6. **L is a chance law plus endless lists of digits read once.** With x = 3 the chance law is ordinary quantum theory of two-level pairs with collapse. This is a correct yes to a weak form of question A, not an explanation.

## 2. What was gained: the bridge [Lean, `Bridge.lean`, standard axioms, 4 s]
- **`exact`** [U]: for every finite plan of the whole world, from every link state, the chances of any notes under the deterministic law with even strings equal the coarse chances. It holds for *any* coarse states, any table and any update rule, silent or not.
- **`silent_exact`** [U over plans; x = 0..4; finitely many carriers]: let a plan be changed by leaving out contacts such that (a) no kept contact later uses a carrier they touched, (b) no kept decision uses their results. Then the chances of the reader's notes don't change. These are exactly the contacts outside the reader's *ordinary* past.
- **`no_message_exact`**: the case of two sides, plans with decisions, any order.
- *Covered now:* messengers, a carrier first with one side and then with the other, third parties, decisions by both kinds of records, plans fitted to known links.
- *Digits and sum:* no gap. An even pair of digits has an even sum, and showing less can't harm. *Not covered:* contacts of three, moves that depend on anything except records, endless plans.

## 3. Protocols tried within L
| Protocol | Can a reader do it? | Outcome |
|---|---|---|
| pair from any start: 60° by one contact (chance 1/4), 0° by three (1/16), repeated before the questions | yes | S = 9/4, silent [finite] |
| known links, crossed partners, used carriers, several links | yes | silent [Lean] |
| carrier handed over during the run | yes | silent [Lean; finite, 150 plans]. The record it carries is ordinary post |
| both sides act at once | yes | chances alike; results differ for 12 of 16 digit pairs [finite]. No signal, but the law needs an order |
| timing, "who has met", absence | nothing in a contact depends on it | silent [Lean] |
| settings from records of other carriers | yes | each setting is even and unrelated to the pair's unused digits. **The two settings can depend on each other** if these carriers are far-linked (3/16, 5/16; sometimes one combination never occurs). S for each choice of settings stays 9/4 [finite] |
| copy a record, or combine two | **no** | a contact never reads records. A note lives on two carriers until one meets again |
| see the used digit | not in L | impossible pairs in 3/8 to 1/2 of the runs, for *every* two-valued trace [finite] |

## 4. Counterexample to three statements [proof; finite: all 391 states of 6 carriers]
Take L with x = 3. All digits are 0 and known to everybody. All start links are odd turns (60°, 180°, 300°). An unlinked contact gives 0. The composed link is odd ± 60° ± odd, so it stays odd. For odd turns result 0 has positive weight, so the table gives 0 for digit 0. **Every result is 0 for every pattern: silent for ever, with finite contents, known strings and D never even.** S is 2 there.
- So theorem 5 needs a premise: A's deciding digit is even *for B* and the required relation can be made. If B's known digit equals A's known digit, B's result doesn't move either.
- The step "repeated until the relation fits" in theorem 7 can fail. DA2 names outside carriers, but in a finite variant those are finite too.
- **What holds instead** [S5 `budget`, Lean, U]: finite contents can't have both S > 2 after every history and silence for more than log2(number of starts) runs. *Either a signal or the loss of S > 2.*
## 5. Claims checked
| Claim | Verdict | Exact wording |
|---|---|---|
| silent for every pattern | **stands, now Lean** | "for all finite plans whose decisions use only records of the reader's ordinary past" |
| 9/4 twice, every run counted, local signs | **stands** | signs use own setting and own result; settings free by assumption |
| simultaneous contacts need no order | **half** | chances and final links for given results: yes. Results from given digits: no |
| nobody can prepare a known unused digit | **stands** | "from an even start, in a law with this one contact" |
| secrecy derived, not imposed | **half** | unused digits: derived. Used digits and links: imposed |
| start law is one law for all matter | **stands, but strong** | endless, independent, even strings, unrelated to links and records. Same role as quantum equilibrium (Valentini; Dürr, Goldstein, Zanghì), and more is assumed per carrier [reading] |
| any start with a density relaxes | **stands with limits** | averaged over notes; after all carriers *in play* have used n digits; see section 6 |
| finite contents signal after N·log₄C contacts | **not proved as stated** | replace by the budget sentence of section 4 |
| even D necessary for silence | **false without extra premises** | section 4 |
| x = 3 isn't selected; x = 4 as silent | **stands** | x = 4: weights ≥ 0, sum 1 for all twelve relations, so every plan has proper chances; S = 3 |
| only a quantum value is x = 3 | **for whole x** | with finer digits x may be any number from 0 to 4: S = 2 up to x = 5/2, 2.63 at 7/2 [finite]. Quantum: chance = cos² of half the angle = ¼·trace², exactly x = 3 [proof] |

## 6. Derived or imposed, in detail
- **What does the work?** (i) endless strings; (ii) each digit read once; (iii) a contact shows v only; (iv) decisions read records only; (v) a coarse law whose far contacts exchange. Evenness of unused digits needs only (i), (ii) and the start. `exact` shows this for signalling laws too. **So the derived secrecy doesn't cause the silence. The silence comes from (v), chosen, together with (iii) and (iv).**
- **Is (iii) + (iv) the old prohibition?** Partly. It no longer speaks about investigators, and it holds for all matter. That is a gain. But "no contact shows more" is still a list of what doesn't exist. No reason is given.
- **Relaxation, proof.** Let f be the density, U the used digits. Each of the two worlds compared differs from the even one by at most ½‖f − E(f|U)‖₁, so the signal is at most the whole. If U contains the first n digits of each carrier in play, then ‖f − E(f|U)‖₁ ≤ 2‖f − E(f|first n)‖₁, which tends to 0. This bound is the same for all plans, decisions included.
- **Its limits.** (a) No common speed for all f. (b) For rare notes the signal may stay large; only the average falls. (c) With endlessly many independent carriers a density forces the summed squared biases to be finite: nearly all are even already. (d) A fresh carrier brings its old bias. Nothing mixes; the bias is used up.
## 7. Finiteness
- **Finitely many values per site: only if one carrier fills endlessly many sites.** Digits and the partner's name can be written along a line of cells. A carrier then has as many states as a real number. No finite room holds one.
- **No cell rule is given.** Moving an endless string up in one tick is an order to endlessly many cells at once. A gap running along the line would do it locally, one use every few ticks [proof idea, O]. Reading a far partner's name in one tick isn't a rule of bounded range or bounded look-up. S5's demand (the partner must be named) is met only by endless names.
- **Uniform depth** is impossible for a closed finite stock with lasting silent S > 2 (budget). With depth K it needs endless fresh carriers. So L meets "finitely many values per site" in letter only, and a finite memory per carrier not at all.

## 8. Which achievements?
| Achievement | L with x = 3 | L with x = 4 |
|---|---|---|
| far dependency | yes: same digits, other result | yes |
| changes a microscopic state | yes: the far link, at once | yes |
| changes observable statistics | not on B's side; joint tables with S > 2 appear only when notes are brought together by ordinary means | same, S = 3 |
| embedded observer can exploit it | **no** | **no** |
| one consistent quantum description | yes, for all plans [numerical in DA2; proof by ¼·trace² and exchange of links] | no |

So no information arrives before ordinary communication. After reunion there is only the correlation, no message.

## 9. Strongest objection that remains
Every chance law without signals can be made deterministic this way: give each carrier an endless list and read each entry once. L is an economical example, one kind and one contact. It shows that such worlds are consistent. It doesn't show that finite matter can do it, nor why matter should hide its used digits.

## 10. Next
**Decide:** can the meeting rule be part of the law, with contacts that read records (copy, and), while `silent_exact` still holds? The proof suggests yes if such a contact changes no link and shows no used digit. **Smallest case:** one extra contact that writes v of one carrier on a blank one.
**Files.** `Bridge.lean` (imports `Depth.lean` and `Links.lean` of `depth/DA2`; compile them first), `check.py` (3 s, own code, "all as expected"), `check.log`.
