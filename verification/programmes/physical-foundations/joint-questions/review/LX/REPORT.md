# LX: audit of the Lean files

*One AI participant; I wrote none of the audited files. All statements below were read from the Lean text, not from its comments.*

## Answer
- **All 24 files compile** (197 theorems). No sorry, admit, native_decide, added axiom, `unsafe`, or compiler trust. Every theorem uses at most the three standard axioms (propext, Classical.choice, Quot.sound). `half_steps_dont_replace_sign` uses `decide +kernel`, which is a kernel check and adds no axiom. DX has no Lean file of its own; its `re/Gentle.lean` is byte for byte C1's.
- **No false theorem, no contradictory hypotheses found.** One cited theorem doesn't contain the claim it is cited for (C1 `not_against_far`). One "exactly when" is proved in Lean only in part (A1). One premise of the three-body sign is missing from the text (A2, AX). The rest are tags that reach too far.
- **Kind (iii), an observer inside a law carries out the action: none.** Four small theorems run a fixed list of contacts inside a stated toy rule (marked ii*). Nobody in those rules chooses, builds or reads anything.

Kinds: **i** assumptions imply a result; **ii** a given model or table has the property; **ii*** see above. Axioms: **–** none, **p** propext, **q** Quot.sound, **s** all three standard ones. "Yes" under *match* means: same scope, hypotheses named, conclusion not among them.

## Table of principal theorems
| File | Theorem | What it says | Kind | Match? | Ax. |
|---|---|---|---|---|---|
| A1/Strings | `all_copies` | If for every n one silent law of records answers all strings with an even number of Z, each with the product average beside the far answers, and the far questions are finitely many, then one number g fits all columns | i | yes; one direction only, see 2 | s |
| | `core` | The same for a weight on **two** far columns with orthogonal rows: Vⁿ ≤ 4, n even | i | partly, see 3 | s |
| A1/Strings2 | `vectors` | From such a g: unit vectors with the table as inner products | i | yes | s |
| | `right_angle` | x² + y² ≤ 1 in each column ⇒ the law exists for every n (written down) | i, ii | yes | s |
| | `two_pass`, `two_need` | One number e serves all products ⇒ law for n = 2; law for n = 2 ⇒ one inequality | i | **no**, see 1 | s |
| | `A_passes_two` | Table A has the law for n = 2, no g, and fails for some n | ii | yes; "every two-copy test" is the finite count | s |
| | `quantum_fails` | Table Q has g = 7/25 and no law for n = 2 | ii | yes; 3/50 and 0.10 aren't in Lean | s |
| A1/Robust | `errors` | ((S+S′)/2)² ≤ 8 + 4κ² + 16ε + 4η, silence used for two pairs of far choices | i | yes; the line "S ≤ 2.83 + …" is about (S+S′)/2 | s |
| | `turned` | Second pair has the same table turned round ⇒ S² ≤ 8 | i | yes | s |
| | `many` | 2g equally treated pairs, any dependence, fixed halves ⇒ 8 + 16/g | i | yes | s |
| | `swap` | Pair 1 agrees surely on both ⇒ some record of positive chance has sorted value ≥ S′ | i | yes | s |
| | `steered` | A bilinear mean that is a product on L is one on the span of L | i | yes; that the mean is bilinear is supplied | s |
| | `marks` | Carriers with two marks: chances ≥ 0, sum rule for near preparations, far question silent, S = 4 | ii | yes | s |
| A1/Dependent | `many_random` | n such pairs, far questions random ⇒ 8 + 8/n | i | yes. The record's inequality (`facet`) is a hypothesis here, proved in Robust; the two aren't joined in Lean | s |
| A2/Ball | `ball`, `robust`, `average_sharp` | Product averages and never full agreement ⇒ ball; with errors; 1 + 2π reached | i; ii | yes | s |
| | `odd_iff_ball`, `either_sign_iff_ball` | For a set of profiles: fitting odd tables exist for all pairs ⇔ all lie in the ball; any sign if opposites are in the set | i | yes; both directions proved separately | s |
| | `dependent`, `dependent_example`, `no_sign`, `two_only`, `even_uncertain`, `different_only`, `different_and_mixing` | One assumption removed at a time | ii, i | yes | s |
| | `exclusion`, `sphere_sharp`, `products_weak`, `joint_reading`, `octahedron_reads_all` | Consequences inside the ball; joint reading excluded for y = 0 | i; ii | yes | s |
| | `copies_any_number` | n carriers compared one by one in one run ⇒ squares of all words ≤ 2ⁿ | i | yes | s |
| A2/Sign | `capacity_gives_sign` | Four patterns, each comparison sure both ways with the others fair ⇒ constant product | i | not described in the report; true | s |
| A2/Repair | `capacity_sign`, `capacity_ball`, `one_bit_escapes` | One list of four, pairs full ⇒ constant product; with copies and opposites ⇒ ball; the one-bit carrier | i; ii | yes | s |
| | `pair_signs`, `mirrored_carrier` | Four line equations for one run ⇒ product of signs −1; one list of answers with (+,+,−) | i; ii | **premise missing**, see 4 | – |
| A2/Comp | `half_steps_dont_replace_sign` | The 24 points, closed under three quarter turns, fit with the even sign | ii | yes | p, q |
| | `third_body`, `octahedron_closed`, `contained_not_filled`, `questions_of_full_ball`, `acts_tested`, `mirror_excluded` | As in the report; acts along the axes only | i; ii | yes; `acts_tested` in both directions | s |
| | `words_positive`, `W_products`, `W_beside_V` | W is fine on products, and has no fitting run law beside V | i; ii | yes; that V belongs to the named state isn't in Lean | s |
| AX/T2, Attack | `cap4`, `cap4_iff` | At most four and pair-full ⇔ one of the two parity lists | i | yes, both directions | – |
| | `three_signs`, `mirror_ok`, `spectator` | As `pair_signs`; a sure third answer keeps the sign | i; ii | **premise missing**, see 4 | – |
| C1/Ball | `Law3.ball`, `ball_opposite`, `dependent`, `converse` | Ball with errors; opposites; x+y+z ≤ 2; every two states of the ball have an odd table | i | yes; `ball` and `converse` are the two directions | s |
| | `circle` | Near states in the disc for each far question ⇒ S ≤ 2√2 | i | yes | s |
| | `products`, `compared`, `constants` | Lower bounds 1/343, 1/98; the constants fit | i | yes | s |
| C1/Tables | `odd_three`, `even_three`, `odd_two_kinds` | No list of answers is odd for three couples; the others exist | ii | yes | – |
| | `no_sum_rule` … `only_two_in_one_run`, `not_in_one_run` | Small exact tables | ii | yes | –, one p + choice |
| | `not_against_far` | Four equal weights sum to 4 and a fair coin has mean 0 | – | **no**, see 5 | – |
| | `two_comparisons`, `seven` | Chances, silence, a negative determinant; eight sign patterns | ii | yes; the seven triples aren't in `seven` | – |
| C1/joint | `sign_bound` | Three run laws, constant products, common averages, product of signs +1 ⇒ 2a + b + c + d ≤ 3 | i | yes in C1; not in A2, see 6 | s |
| | `alike` | If "product +1 ⇒ 5 ≤ 3" then the sign is −1 | i | now yes: the report says the bound is a hypothesis | s |
| | `kicks`, `finite_contents` | Sum over six runs ≥ 1; at most 2^m preparations | i | yes | s |
| CX/Net | `network` | Numbers attached to labelled networks that obey the hypotheses are never negative | i | nearly, see 7 | s |
| B1/Small | `rounded_*` | Rounded rule: one contact never compares, two do, reading without kick | ii, ii* | yes; the two contacts need the other neighbours to sum to 1 | – |
| | `conditional_contact_breaks` | Five contacts give q and p of one body | ii* | yes | – |
| B1/Joint | `odd_against_overlap`, `odd_no_common_content` | Overlap product ≤ sum of errors; no errors, like bodies ⇒ no content common to all three | i | yes | s |
| | `dichotomy`, `exclusive_gives_odd`, `commuting_gives_even` | Comparisons of reflections commute ⇒ singles commute on both or anticommute on both; the sign in each case | i | yes | s |
| | `ball`, `share_*`, `reference`, `pair_bracket` | Algebra | i | yes | s, p |
| | `untouched_iff`, `knowledge_stays` | Kick not felt ⇔ bracket 0; **one** bracket-keeping map keeps mutual bracket 0 | i | yes ("for the algebra"); both directions | s; – |
| B1/stage2 | `mark_trade`, `joint_mark`, `background`, `mark_message`, `look_message`, `singles`, `silent_iff_linear` | Ω² ≤ 6ε; naming the mark is a message; linear ⇔ silent for six contents | i | yes | s |
| B1/stage3 | `never_sharper`, `closure_needed`, `twins`, `no_news`, `sharper_somewhere` | Closed contacts keep the spread; kept after every contact ⇒ closed; alike afterwards ⇒ alike before | i | yes, now; small point, see 8 | s |
| B2/OneCopy | `one_copy`, `perfect_copy`, `must_miss`, `reached`, `needs_P`, `needs_C` | S ≤ 2 + 2(ε₀+ε₁); reached; each silence needed | i; ii | yes | s |
| B2/Ordinary | `ordinary`, `as_if_settled`, `flat` | If reading K can be exchanged with every near contact, chances and contents, near plans see a mixture of settled worlds | i | yes; K must be a **sure** copy | s |
| B2/Link | `no_order_bound`, `reach`, `dropped`, `lives` | Per run: no order ⇒ ≤ 2; price of influence; lost runs; doubled laboratories | i; ii | yes | –; p |
| | `one_contact_blind`, `two_contacts_see` | In a five-state law one contact sees nothing, two do | ii, ii* | yes | – |
| B2/stage2 | `singles`, `compare`, `copy`, `cycle` | Product of spreads ≥ w²; algebra of the contact | i | yes; that the contact is this map is on paper | s |
| BX | `like_instructions_fail`, `unlike_…`, `shared_past`, `three_bodies` | Small finite facts | i; ii | yes | –, one p, q |
| BY | `record`, `budget`, `lost` | One's own record; surplus without silence; lost shares | i | yes; in `lost` the sum ≤ 2 is a hypothesis, proved as `dropped` | s |

**Are the hypotheses ever met?** Most files show it themselves (`right_angle`, `reached`, `converse`, `made_ok`). For `ordinary` no file did, and a law where asking changes nothing would be a poor witness. I built one of 13 states in which X and Z overwrite each other and K is a sure copy of Z [Lean, `Witness.lean`, `ledger`, `copy_ok`]. For `network` only the real networks of world T matter, and that step is on paper.

## Mismatches, with replacement sentences
1. **A1, section 1, "exactly when … [Lean `two_pass`, `two_need`]".** Shared instructions don't occur in Lean, and the two theorems don't meet: for c(X,·) = (3/5, 0), c(Z,·) = (1, 1) the inequality of `two_need` holds, and no number e exists for `two_pass` [Lean, `gap`]. The claim itself is right on paper: `Run.facet` gives the missing signs.
 > "A silent joint question with the sum rule exists as soon as one number e fits all products [Lean `two_pass`]. Conversely it forces such an e [Lean `Run.facet`; joining the two forms: proof]. That this means an ordinary explanation by shared instructions is the known theorem for two questions against any number [proof]."
2. **A1, answer 2, "the answer is exactly quantum", "… exactly quantum [Lean]"; also the assessment, A.1.** Lean has one direction, and its conclusion is vectors. By A1's own Q, not every quantum table passes.
 > "If all numbers of copies are allowed, only quantum tables remain, though not all of them. … then the averages of these two near questions with finitely many far ones are inner products of unit vectors [Lean], hence quantum [published: Tsirelson]."
3. **A1, section 3, "For a test with quantum value q … [Lean `core`]".**
 > "For tests on two far columns with orthogonal rows, (w/q)ⁿ ≤ 2 for even n [Lean `core`]; for other tests [proof]."
4. **A2, section 3 (i)–(iii); AX, correction 3; the assessment's rows on the odd sign.** One line isn't named: XX·, X·X, ·XX multiply to **+1**. With the sign r there, the product of the pair signs is −r [Lean, `same_letter_line`]. So it carries the result. Add to A2 and AX:
 > "(iv) the line XX·, X·X, ·XX, in which each carrier's X occurs twice, has the product +1. Given (ii), this follows if some preparation makes X certain on all three carriers and the sum rule holds for it."

 In the assessment (table of theorems): "One quarter turn, one sign per three-body line, **and agreement in X being transitive** ⇒ the product of the three pair signs is −1."
 Also "one mirrored carrier is consistent: (+, +, −) [Lean]" → "one list of answers meets these four lines with (+, +, −) [Lean]; that a whole world does, by renaming one carrier's answer [proof]".
5. **C1, section 3, "*against the far answers* … 4 [Lean `not_against_far`]".** The theorem speaks of no Bell value, no far answer and no silence. Its "4" is a sum of four weights. The claim is true; A1 has it.
 > "*against the far answers* (sum rule only near by) | 4 | [Lean `marks`, A1]"
6. **A2, section 3, "C1 gets the same product from averages and *gentle* readings … [Lean]".**
 > "C1 gets the same product from averages and *gentle* readings, without (ii) for words [inequality: Lean; that gentle reading exceeds it: proof]."
7. **CX and C1, "four facts about networks are its hypotheses"; the assessment, "given four facts".** Add: "and each triple has at most three other triples as neighbours". (True for T, and used.)
8. **B1 stage 3, `never_sharper`: "E_r for the last r".** Lean says "for some r". That it is the last one found follows at once from `step_keeps`. No change is needed if the tag reads "[Lean, last step evident]".
9. **The assessment** (version 8ddf24d9fc719f5e), further points:
 - A.1, "a table with S = 2.8 passes every two-copy test and isn't quantum [Lean]" → "… passes the two-copy test XX, ZZ from either side [Lean], all crossed ones too [finite], and isn't quantum [Lean, with Tsirelson's theorem]".
 - "Nobody who misses one of the copies can tell that the fact isn't simply settled [Lean]" → "If contacts on separate bodies can be exchanged without any trace in the chances, and a **sure** copy exists out of reach, no plan can tell that the fact isn't simply settled [Lean]". In the sentence before it add "if distant choices can't be read".
 - "where the order of two distant readings must matter in single runs and not in the counts [Lean, line B2]" → "where, with definite contents and S > 2, the order must matter in single runs [Lean, line B2], while in our silent worlds it doesn't show in the counts [finite, proof]".
 - Question 7, "with linear contacts, yes [Lean]" → "with linear contacts, yes, if each look at a record renews its partner quantity or uses it up [Lean for one step of the algebra; proof for plans]".
 - Table of theorems: `conditional_contact_breaks` is in **B1/Small**, not B1/Joint. "(even)" and "(odd)" beside `dichotomy` need `commuting_gives_even` and `exclusive_gives_odd`.

## Important claims that are not in Lean
1. That any inhabitant of any world here can ask a joint question, comparison or string. Nothing in Lean touches this.
2. Tsirelson's step from vectors to quantum tables; that A fails with exactly three copies; the strict order disc ⊂ passing ⊂ quantum as one statement.
3. World T: the step from networks to the hypotheses of `network`, the excess (1−ε)/(1−2ε), silence, 2√2 on one side. World W_t and its cutting lemma entirely. Worlds Even, Pairwise and Labels.
4. Gentle comparison: the value 5, the after-state, "every pair has a quantum table", any number of bodies. Lean has only the inequality ≤ 3. So "gentle + free turning ⇒ quantum" is a paper theorem.
5. Filling the ball by turns. That every turned question with chance ≥ 0 gives the ball.
6. "Kicks that cancel in every run allow no quarter turn" as one statement: `kicks` is in Lean, its link with the sign theorem isn't.
7. That the ledger, law M or world W meet the exchange hypotheses of `ordinary`; that the ledger has S > 2 beside ordinary matter; silence of Z with the birth contact.
8. Waves: that the contact equations give the maps of `compare` and `copy`; dividing and amplifying a body; the sorting attack; the class of excluded laws (i)–(iv).
9. Reciprocal matter: that no finite plan with decisions breaks the protection. Lean has one step.
10. Equilibrium: that any named law (pilot waves, digit strings) is closed; the counting step after `no_news`.
11. BX: v² ≤ 2/3; errors ≥ 1/3 among unmarked bodies; the example of opposite partners.

## Two perspectives
*Outside:* the theorems of kind i speak of tables, run laws or contents. *Inside:* their premises are mostly countable; the operations are supplied. *Step between:* proved nowhere.

## Record
`one.sh` adds `#print axioms` for every theorem to a copy and compiles it; `Witness.lean` holds my three small checks; `check.sh` repeats everything; `check.log`. Versions audited: `sha.txt`; at the end all 24 were unchanged since I compiled them. The reports of C1, B1 and the assessment changed while I worked; matches refer to their text at 12:12 UTC. I didn't rerun the lines' programs, and didn't check [finite], [sample] or [proof] tags beyond what stands here.
