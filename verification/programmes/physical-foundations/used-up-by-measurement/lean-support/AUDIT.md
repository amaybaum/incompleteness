# Audit of the Lean files of lines S, O and Q

**Answer.** Every theorem named in the four reports exists, compiles and uses only standard axioms. One report sentence is false as worded (`untouched_means_no_loss`). One reads more out of a theorem than it holds (the "hidden mark" of line Q). Five theorems have hypotheses that the text leaves out. The rest say what the reports say.

**How checked.** I read the full statements with their definitions, not the authors' comments. All `.lean` files of S, O and Q (first stage) and S/stage2 were searched: no sorry, native_decide, axiom, unsafe, opaque, implemented_by or extern. Axioms: at most `propext`, `Classical.choice`, `Quot.sound`. This comes from the authors' logs and the opponent's rerun (O). I compiled `Silent.lean` and `World.lean` again, since the log doesn't name `compare_writes` and `message_size`. The nine files taken over from #2145, #2147 and #2150 are equal to versions stored in the repository. The later files are in the last table.
**"Not empty"** = some world meets the hypotheses. Theorems that end in "impossible" can't have such a world for all hypotheses at once; there I asked whether each proper part can be met.

## To correct
1. **`untouched_means_no_loss`** (S stage 2, A.1). Lean assumes that the joint law is *onto*. The report says "one-to-one" and "assumed: finitely many ordinary contents". If the second sector has endlessly many contents, that is false: F(bit, n) = (0, 2n + bit) is one-to-one, the sector never acts on the bit, and the bit is lost [Lean, `audit/Extra.lean`]. *New text:* "Let a law that is one-to-one **and onto** (every state has a predecessor) act …; for a finite second sector one-to-one is enough." The conclusion stays for reversible laws.
2. **"Every law with both keeps a hidden mark of how a pair was last settled [from Lean]"** (Q sections 1.4 and 4). Lean shows only that no hidden state fits all *four* settlings X₁X₂, X₁Z₂, Z₁X₂, Z₁Z₂ (or all three of another list). Two or three may still share one, and the report itself says 5 of 15. *New text:* "the hidden state always excludes at least one of these four ways of settling". A mark that names the settling is shown for the ledger only.
3. **`cap_of_lines`, `adaptive`** (Q section 2). Lean also assumes: asking the same question twice leaves the *state* as after once; the empty question says "no" and changes nothing. The ordinary conditions only give the same *answer*. Add both.
4. **`one_of_two_shows`** (S stage 2, B). Lean assumes that the set of tests is closed: before any test the carrier may meet an instrument of *any* known content, in either role, and then either carrier is tested. Tests are fixed functions of the content. Add: "if instruments of every known content are at hand".
5. **`two_boxes`** (Q section 5). Lean assumes that the six lines used each have a constant, that the twelve pairs of questions go together, that all four comparisons of pair A are certain and two of pair B (XX, ZX). That capacity gives these lines for four carriers isn't in Lean under this name.
6. **`two_pairs`** (S section 2, step 5). The two pairs have the *same* law, not only independent ones. Add "equally prepared".

## Line S
| Theorem | Says what is claimed? | Note |
|---|---|---|
| `S_le_p` | yes | chances are counts in finite lists of equally likely runs. Not empty: S = 4 is reached |
| `compare_writes` | yes | holds for all contents; #2152's contacts are written out again in the file |
| `message_certain` | yes | link with S = 4; blank's mark known, its hidden bit free |
| `two_pairs` | **with added hypothesis** | same law for both pairs (point 6) |
| `message_size` | yes, with one more step | Lean: the two changes add up to *exactly* (agreement difference)². "At least (S − 2)²" also needs `S_le_p` and S ≥ 2 |
| `many_pairs` | yes | for the sum of agreement differences. Each comparison must be the same for all settings of *all* pairs; settings fair; hidden chances fixed. The step to 2 + 2/√n is paper, as the report says |
| `copying_shows_s` | key step only, as the report says | algebra: f = 0 at one point where it is balanced. That f is ±1 and balanced is paper. Not empty: f constant |
| `both_answers` | yes | return after finitely many repetitions for *all* states; copying leaves the source alone |
| `undo_bound` | yes | says only: equal agreement gives S ≤ 2. The tie to `both_answers` is paper |
| `order_needed` | part | Lean: if far acts may be exchanged and the note lasts, B's note doesn't depend on A's act. "So no S > 2" is a short paper step |
| `twins` | yes | mean signs as whole numbers, equally likely contents; that the mean of the product is the product of the means is built in |
| `Z.one_bit`, `Z.silent` | yes | all finite plans with decisions, any reuse. *Which* bit matters may depend on the other contents. Link, many pairs and A's act in mid-plan are paper, as the report says |
| `Z2.one_bit` (stage 2) | yes | same with T. Silence itself isn't stated there; it follows as in `Z.silent` |
| `untouched_means_no_loss` | **no, as worded** | point 1 |
| `caught` | yes | both parts finite, the same thing flies in. The row may depend on the two contents to be told apart. "At most contents − 1 stations" and the tree are paper |
| `one_of_two_shows` | **with added hypothesis** | point 4. Lean doesn't use that the mark is copied. Not empty: all functions as tests |

## Line O
| Theorem | Says what is claimed? | Note |
|---|---|---|
| `selects` | yes | all endless streams; start supplied as lanes. No hypothesis but q ≥ 2, p ≥ 1 |
| `cnt_at` | yes | counts slots with two signals; `selects` ties them to the device |
| `readable` | yes | four looks at the stated ticks, every height ≥ 1. Values of cells, not a built reader |
| `common_past` | yes | one device; all x, y at the stated heights |
| `in_any_world` | yes | rule needed in the rod only; values 0 or 1 everywhere; start inside the rod exact. Met by `and_all_words` |
| `and_all_words` | yes | any number of answers, if both partners come in lanes |
| `Two.exact` | yes | the two shield conditions are fields of the lane programme, so they are hypotheses for all ticks. Empty lanes meet them [proof]; that the code meets them is only [finite] |
| `reading_disturbs` | yes, in the corrected text | needs: one signal alone in its column for ever, never four wrong side neighbours, a clean start beside it. Not empty: one signal in each lane of the AND device [proof] |
| `not_affine`, `at_most_six` | yes | about formulas in (question, fact, fact). That cells of an additive law have this form is paper |

## Line Q
| Theorem | Says what is claimed? | Note |
|---|---|---|
| `no_common_single` | yes | answers and next hidden state are functions of question, push and hidden state; every push can meet every one. This is listed in the report only at the next theorem |
| `no_return` | yes | the set of hidden states must not be empty |
| `no_shuffling_law` | yes | at least one hidden state occurs. That T, E and the token world belong to the class isn't in Lean here. Capacity, half-step and hidden states without shuffling go together: `box_world` with `ownHid` |
| `CapWeak` (`capacity_and_half_step`) | yes | up to the odd sum of the lines. The class theorems with weak capacity aren't restated; they use only these lines |
| `cap_of_lines`, `adaptive` | **with added hypotheses** | point 3. Not empty: the 420-state world meets all (`good`) |
| `box_world` | yes | an explicit table, decided by Lean's kernel. Order-freeness is about what is possible, not about chances |
| `forced_to_four` | yes | four certain comparisons, counted against single answers, add up to 1. "Bell value 4" is the reading of that |
| `fourth_forced` | yes | capacity only. Not empty: first state of `box_world` |
| `no_double_knowledge` | yes | "not makeable twice" follows at once |
| `two_boxes` | **with added hypotheses** | point 5. Not empty: a world with definite answers and no excluding questions |
| `Bench` (`benchmark`, `reached`, `mixture`) | yes | fixed answers: at most 3 of 4, reached. Mixtures by a weight lemma; putting the two together is one paper step |

## Later files (Q/stage2, QX, SX, OX/copies)
Same search: no sorry, native_decide, axiom, unsafe or similar. Axioms at most the standard three, from the logs; `TwoCopies.lean` compiled again here.

| Theorem | Says what is claimed? | Note |
|---|---|---|
| `joint_is_combination`, `context_forces_loss` | yes | exact fit of the line whenever all three answers are certain; both single questions lead back within a set of occurring states |
| `again_of_shuffle` | yes | one push value with a one-to-one contact is enough |
| `bell_le` | yes | one direction, would-be answers on the near side |
| `defect` | arithmetic only | that a joint test misses by at most twice the share of wrong runs is paper, as tagged |
| `bridge` | yes, with the premises now listed in the report | also built in: each half answers its single questions from its own pair; first push the same for all questions compared. That a law meets the premises with S = 2 isn't in Lean; law T should [reading] |
| `Parted.silent` | yes | needs exchange of every far act with every near question, outcome by outcome. Met by the ledger: [finite] for 2 and 3 carriers. Two outcomes per act |
| `messengers`, `silent_told` (QX) | yes | far side may know everything so far; near plan may use everything up to one moment. What is sent *after* that moment, and carriers changing sides, are paper |
| `no_reversible_without_blanks` (QX) | yes | finite hidden states *and* finite cell contents; every content can meet every occurring state; used cells never return |
| `none_beside_copy` (QX) | yes | the odd sum of the eight constants is a hypothesis; checked [finite] |
| `copies_bound`, `reached` (QX) | yes | the product means are hypotheses. `quadratic` derives them |
| `one_bit` (SX) | yes | results and final marks depend on at most one bit of a half. Silence of a world needs the link and the unknown bit too: paper |
| `two_ok`, `H_ok`, `K_ok`, `nand_ok`, `ask_ok` (SX) | yes | two different carriers. T isn't among them; it is in `World2.lean` |
| `k_one_to_one`, `sink_ok`, `sink_tells` (SX) | yes | a fresh, unread cell with fixed content per contact is built in |
| `joint_first` (SX) | yes | each far partner's two answers exist in every run; near answers don't depend on the far questions; independence of "my two answers are equal"; same chance for both partners. Quantum theory doesn't meet the first |
| `bilinear`, `quadratic` (OX) | yes | all premises about readable answers. Silence used for a change on pair 1 only. Not empty: reached; an ordinary law meets them too [Lean, `audit/Pairs.lean`] |
| `dependent`, `with_errors`, `existing`, `existing_equal` (OX) | yes | `existing`: one of two different pairs has S ≤ 2 |
| `reached_with_error`, `without_silence`, `dependent_pairs`, `two_reached` (OX) | yes | explicit tables of chances |
| `different_pairs` (OX) | yes | shows 3 and 3, **not** the largest value: beside independent coins S = 4 [Lean, `audit/Pairs.lean`] |
| `no_biaffine` (OX) | yes | about the formulas as transcribed. That they are the paper's is reading |

## Two perspectives
- *About the complete description:* `S_le_p`, `undo_bound`, `order_needed`, `copying_shows_s`, `untouched_means_no_loss`, `cnt_at`, `common_past`, `reading_disturbs`, `Two.exact`, and all hidden-state theorems of Q.
- *About contacts that inhabitants could make, if the law and the supply are as written:* `compare_writes`, `message_certain`, `both_answers`, `caught`, `one_of_two_shows`, `Z.one_bit`, `Z.silent`, `Z2.one_bit`, and Q's theorems on preparations and questions. `selects` and `readable` give raw values at set ticks; only the second device makes that a reading inside, and its endless use is [finite + proof].
- *Proved implication, assumption met?* Met by an explicit law written for the purpose: `one_bit`, `silent` (world Z), `box_world`. Met in the rounded rule from a supplied start: `selects`, `cnt_at`, `readable`, `common_past`, `in_any_world`. **Not shown for the rounded rule or any other law not built for it:** capacity, half-step, closed sets of tests, returning questions, twins.
