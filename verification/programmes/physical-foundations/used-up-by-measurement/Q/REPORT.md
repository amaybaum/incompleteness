# Line Q: can one microscopic law have both the half-step and the capacity?
*Research record by one AI participant, read by an opponent (QX) and an auditor (LC); answers in `REPLY.md`. Nothing adopted.* Tags: [Lean] kernel-checked, standard axioms; [finite] complete exact count; [sample]; [proof] on paper; [reading]; [memory].

**Words.** A carrier answers three questions X, Z, Y. Two joint questions exclude each other if their letters differ on an odd number of carriers. *Half-step:* an act on one carrier, X to Z and Z to X, Y kept, that done twice reverses X and Z. *Capacity:* no test tells apart with certainty more than 2^n preparations of n carriers. *Ordinary conditions* (#2150): a question repeated at once gives the same answer; compatible questions can be exchanged; asking a question opens every question it excludes; the half-step leaves the partner alone. *Hidden state:* the complete description. *Push:* the unknown digit that a contact brings. The pattern of which questions exclude each other is supplied everywhere below.

## 1. Answer
1. **A rule with both can be written down for one place and the quarter-turn questions, but no independent cause was found. In it the sign is one free digit, and the half-step is the same digit in other words (#2150).** The rule is a ledger that notes the last settled questions (section 3). It is Pauli bookkeeping in plain clothes.
2. **A whole class is excluded.** No law with finitely many hidden states whose single-question contacts, at each push, only *shuffle* them can have both [Lean]. Each of the earlier simple worlds has such a contact: T, E, the token world. That is why none of them has both.
3. **Capacity plus half-step fix the sign, not the strength of links.** One pair may still have Bell value 4 [Lean]. Beside a copy, no pair with four certain comparisons is left [Lean for the step, finite for the constants]. For frequencies, two independent equal copies, joint questions on the near side and silence give S ≤ 2√2 [Lean for the arithmetic, proof; found in review, checked separately].
4. **The capacity is partly a list of permitted contacts.** In every law with both, the hidden state excludes at least one of the four settlings of section 2 [Lean], and at least 10 of all 15 [finite count]. A mark that *names* the settling is shown for the ledger only. In the ledger law a contact that reads it breaks the capacity [proof].

## 2. The class theorem (`Shuffle.lean`)
**`no_common_single`** [Lean]. Two carriers, each asked alone, can be settled by X₁X₂, by X₁Z₂, by Z₁X₂ or by Z₁Z₂. With capacity 4 and a half-step, *no hidden state can occur after all four.* The hidden state may hold anything: carriers, surroundings, clocks, far links.

**`no_return`, `no_shuffling_law`** [Lean]. *Hypotheses:* the ordinary conditions, capacity 4, a half-step; at least one hidden state occurs; answers and next hidden state are functions of question, push and hidden state; every push can meet every hidden state that occurs. *Then false:* (a) some set of occurring hidden states can each be reached again by each single X and Z question from within the set; in particular (b) the hidden states are finitely many and every single X or Z contact, at each push, is one-to-one. Nothing is assumed about joint contacts, about how the half-step is done, or about the start. Finiteness belongs to class (b), not to nature.

- *Meaning for an outside analyst.* Asking must overwrite hidden information or carry it away. A hidden state fits at most 5 of the 15 ways to settle two carriers [finite; agrees with the bound of Karanjai, Wallman and Bartlett, used in #2149]. So within a finite recurring set, a settling keeps on average at most a third of the hidden states [proof].
- *A reversible whole is not excluded* if fresh matter carries the lost part away for ever and arrives in a restricted (blank) state. With finitely many hidden states, finitely many cell contents of which each can meet every hidden state aren't enough [Lean, review]. The matter carried away may hold the mark; whoever reads it then breaks the capacity [finite, review]. A finite reversible whole without fresh supply is excluded, if the conditions are to hold exactly and without end: put pushers and surroundings into the hidden state. The questions are still chosen from outside; an asker inside the whole isn't covered.
- *More carriers:* about n²/2 digits for n carriers [published, via #2149]. So a fixed store per carrier fails too.
- *Known ground* [memory]: contextual preparations (Spekkens), and the nine-question square. New here, as far as I know: the derivation from capacity and half-step, and the form "contacts cannot merely shuffle".

**What can be weakened.** Capacity is needed only for tests made of compatible questions [Lean `CapWeak`]. **Converse** [Lean `cap_of_lines`, `adaptive`]: if two answers fix the third on every line, a settled pair is not changed by a question whose answer is certain, asking twice leaves the same *state* as asking once, and the empty question says "no" and changes nothing, then capacity 4 holds for tests of every length, *also when each question is chosen after seeing the answers*. The sign gives back the half-step as a unique act [finite, #2150].

## 3. The family, fixed in advance (`FAMILY.md`, `family.py`)
*Ledger laws.* A place notes at most n compatible questions with their answers. Two notes combine carrier by carrier. Unlike letters a, b turn a four-step dial by f(a,b). Half the total is the sign. All nine numbers f are left open.

| Search | Result [finite] |
|---|---|
| 4⁹ = 262 144 rules, 1 to 3 carriers | **4 consistent: 2 even, 2 odd** |
| even rules | the sign-free rule; only the silent mirror, no half-step |
| odd rules | the quantum rule; the half-step, never the mirror |
| unlike carriers | only even with even, or odd with odd |

**Reason.** In the odd law each unlike letter counts one quarter turn. A half-step adds one more quarter, and the dial stops at a whole answer. In the even law it stops between two answers. So *odd* and *half-step* are the same fact.

| Component of the odd law | Status |
|---|---|
| question pattern, ledger, overwriting | supplied |
| capacity | follows from overwriting, for the listed contacts |
| quarter turn for unlike letters | supplied; motive: an arrow turned from one axis to another has a sense |
| sign | "odd", "half-step" and the sign are one fact; supplied once |
| half-step | the same fact; why a law should allow it: open |

## 4. Two perspectives on capacity (`access.py`, two carriers)
| | T | E | odd ledger |
|---|---|---|---|
| complete descriptions, all told apart by the analyst | 16 | 64 | 60 |
| told apart by an inhabitant, fresh pushes | 4 | 8 | 4 |
| one unknown push used three times | 8 | – | 4 |
| known pushes | 16 | 16 | 4 |
| compatible answers, repeatable | 2 | 3 | 2 |

[finite: for the ledger all tests of three questions and all push strings; every length, adaptive too, by proof [review, checked here]; for T and E chosen tests, so lower bounds except T's 4, which is Lean in #2150.]
- *From the dynamics:* in the ledger law capacity survives known and returned pushes, because the contact overwrites and nothing overwritten can be read elsewhere. In T it rests on ignorance of the push.
- *From the list of contacts:* a reader of the noted letters would tell all 60 apart [proof: read the letters, then ask those questions]. The law does not list one. By section 2 a partial mark (at least 10 of 15 settlings ruled out) exists in every law with both. With the answers lost, all 15 settlings look alike in every test of three questions, though their hidden states never agree [finite].
- *Price when parted:* whoever knows the push chooses the partner's answer. Silence therefore needs fresh unknown pushes, which are supplied.
- *Helpers:* a linked helper counts as a carrier.

**Does capacity contain the nonclassical restriction?** Alone, no (T). Together with the half-step, yes: a partial hidden mark is then forced. That every reader of such a mark breaks the capacity is shown for the ledger only.

## 5. What the two conditions do not do
- **`box_world`** [Lean]: 420 preparations, all conditions, capacity 4 for every test length, exact half-step, and one preparation with XX, XZ, ZX, ZZ all certain. `forced_to_four` [Lean] makes its Bell value 4.
- **`no_double_knowledge`** [Lean]: no preparation of two carriers has X *and* Z certain on both. So a one-carrier preparation with both certain cannot be makeable twice, side by side. This is an exact uncertainty rule from copies. I did not expect it.
- **`two_boxes`** [Lean; constants finite]: beside a copy, the near side's joint question YY on its two carriers would read the agreement of the two would-be answers. The far side changes that agreement. *Assumed:* the six lines used have constants, the questions on each go together, four comparisons of one pair are certain and two of its copy. In the sign-free rule the pair must then be ordinary. With a half-step the pair's own lines demand the opposite sum, so no such pair exists beside a copy, not even with Bell value 2 [Lean, review].
- Certainties alone give no limit 2√2. Frequencies with two independent copies, gentle joint questions and silence do (review, `copies_bound`).

## 6. Mechanisms tried
| Mechanism | Verdict |
|---|---|
| digits in the carrier, or in a pusher or clock that never leaves | shuffles: excluded |
| sign kept by the surroundings | the surroundings must note what was settled: section 2 |
| clock with returning push | T loses capacity (8 instead of 4) |
| unavoidable back-action that only kicks | shuffles: excluded |
| group law with central extension | the extension class *is* odd/even: supplied |
| overwriting ledger | both, in one place |

**Criterion for a hidden sign.** A law carries the sign in disguise if some part of its rule (i) gives a number to each compatible pair of questions without running the law, (ii) these numbers add up to 1 over the six lines of the square, and (iii) changing that part gives a consistent law with sum 0.
*Odd ledger:* caught; the part is the quarter turn. *Hindlycke and Larsson's model* [memory of the paper, not re-read]: caught; its phase rule for products is that part. It is a one-place model and must overwrite too. *#2150's room:* openly written in. *T, E, token world:* not caught. None of these laws names an experiment or stores answers in the start.

## 7. Controls and withheld predictions
| | Result |
|---|---|
| three laboratories (GHZ) | odd law: right sum 1, asked in turn **in one place**. Own answers: 3 of 4 settings. Parted: #2150's `no_own_answers` applies |
| two-use test | benchmark exactly **3/4** [Lean `Bench`]. Needs: first sign fixed before both settings, each later answer blind to the other setting, one background for all settings, equal settings, every trial counted. A late first sign or a message gives 4 of 4 |
| the ledger on it | **does not reach 79 %.** Best 3/4 over all 1080 three-carrier ledgers and letters. The target needs an angle with cosine 4/5 |
| 1, 1, 1, ½ | interface: two places, X or Z at each, excluded at one carrier, all runs counted, joint questions available. Three certain comparisons force the fourth to be certain [Lean `fourth_forced`, no half-step needed]. Without joint questions nothing is claimed |
| interference toy | the even law (T): no half-step, sum 0, no GHZ. It fails as it should |

*Written down before computing:* all eight predictions held. P4: XX…X, ZZ…Z, YY…Y on 2m carriers add up to m mod 2. P5: E beside T has no constant, 8 told apart. P6: four carriers, 250 random programs, no mismatch with the exact quantum calculation [sample]. P6 checks the bookkeeping more than nature. The sense of the turn was fixed on one carrier.

**One place against parted places.** The ledger is shared memory. For three parted carriers it must be updated at once at a distance, or settings depend on the start, or questions go unanswered, or the preparation does not survive parting.

## 8. What kind of obstruction
- *Family-specific:* only even or odd ledgers.
- *Broader:* no shuffling law; no fixed store per carrier; no own answers for three parted carriers.
- *Unresolved mechanism:* why contacts are odd; what physically bars a reader of the mark (capacity says it is absent, no dynamics says why); finer angles; why joint questions across copies are gentle.
- *Possible premise decision, the owner's alone:* "single bodies can be turned a quarter" and "the mark cannot be read". I recommend neither now.

**Strongest objection.** The ledger presupposes the question pattern, and the positive result is known bookkeeping. The gain is the class theorem, the one-digit result and the copies result.
**Next, if any:** a law whose contact overwrites for its own reasons, and in which a mark reader cannot be built.

**Evidence.** `replay.sh` replays all (about 200 s); `check.log`. `Capacity.lean` is an unchanged copy from #2150.
