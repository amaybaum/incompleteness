# QX: opponent's report on line Q and on supporting task B
*One AI participant; no part in either.* [Lean] = standard axioms, no sorry. Own work: `QX.lean`, `qx1.py`, `check.log`. I recompiled Capacity, Shuffle, Converse, Copies and all box files unchanged: no error. CapWeak, Bench and line Q's programs were read, not rerun.

## 1. Verdicts
| Claim | Verdict |
|---|---|
| `no_return`, `no_shuffling_law` | **stands.** Statement and words agree; finiteness must also stand in the short answer. I can strengthen it (2a) |
| "fits at most 5 of 15 settlings" | stands, recounted with own code: 72 families of five, none of six |
| every law with both keeps a mark of *how* the pair was settled | **changed wording:** the hidden state rules out at least 10 of 15 ways. It need not name the way |
| known pushes: ledger capacity 4 "up to three questions" | stands, and **holds for every length, adaptive too** (2c) |
| `cap_of_lines`, `adaptive` | stand. They don't cover known pushes (condition "open" fails there); 2c does |
| `box_world` | stands |
| `two_boxes` ⇒ "the pair must be ordinary", "S − 2 = 2 with equality" | **falls** (2d). With a half-step no such pair exists at all |
| "No limit 2√2 follows" | **falls as a general sentence** (2e). True for certainties only. With frequencies and independent copies 2√2 follows |
| "the half-step fixes the digit" | changed wording: a restatement (2f) |
| 3/4 benchmark; 1,1,1,½; GHZ | stand, with the conditions given there |
| withheld predictions | stand by file times (10:30 against 10:36). Weak evidence: all follow once the ledger is the known bookkeeping |
| encoding criterion | a usable question, not a theorem: "without running the law" needs judgement. Hindlycke–Larsson rests on memory |
| task B, `native` and its README | **stands** (section 4) |

## 2. What I found
**(a) Fresh supply doesn't rescue a one-to-one law unless it is blank.** `no_reversible_without_blanks` [Lean]. *Hypotheses:* finitely many hidden states of carriers and lasting surroundings; each question acts one-to-one on these together with one fresh cell; finitely many cell contents; every content can meet every occurring hidden state; the used cell leaves. *Then* capacity 4 and a half-step fail together. So an unknown push isn't enough: the cells must arrive in a *restricted* state.
*Counterexample to anything stronger* [finite]: cell = push digit and a register of 60 values. The contact adds the new ledger to the register, leaves the result in the carriers and sends the old ledger away. All 15 contacts are permutations of 7200 states. With empty registers this is the ledger law, exactly and for ever. With unknown registers repetition fails. So "every state can be reached again" is needed, and can't be dropped. The theorem isn't vacuous: `box_world` meets all its hypotheses except "one-to-one".

**(b) Then capacity is an access rule again.** In this one-to-one world the used cell of a single contact carries the whole old description. Who reads it tells 60 preparations apart. So "capacity survives because the contact overwrites" holds only if the information is destroyed. If it is carried away, nobody may catch it. Either way the ledger's contact itself tests whether an answer is already noted; that no contact *shows* this is part of the list of contacts, not a result.

**(c) Capacity with known pushes, every length** [proof; recounted exactly for adaptive tests up to five questions]. Keep the set of answers common to all remaining starts. An excluded question gives the push digit, the same for all starts, and replaces one common answer. A compatible new question splits into at most two groups and adds one common answer. With two common answers the ledger is fixed. So at most 2·2 records occur; 2^n for n carriers.

**(d) The two-boxes reading is wrong.** With a half-step, the pair's own lines through YY give XX+ZZ+XZ+ZX = 1 (that is `forced_to_four`). Beside a copy, `two_boxes` gives 0. Both can't hold. So four certain comparisons are impossible there, *also with Bell value 2* [Lean `none_beside_copy`; constants finite, for both far letters of the copy]. Quantum theory agrees. "Ordinary" is right only for the sign-free rule. The theorem says nothing about values between 2 and 4 when comparisons aren't certain.

**(e) 2√2 from two copies.** `copies_bound` [Lean for the arithmetic; the step from contacts to hypotheses is proof on paper]. Near side holds carriers 1 and 3, far side 2 and 4, of two pairs.
*Hypotheses:* (i) the two pairs are independent and have the same four means c(a,b); (ii) the near side can ask X₁X₃ and Z₁Z₃ together, and each joint answer is the sum of the single ones up to a constant (capacity of the near pair gives this); (iii) no message: the near frequencies don't depend on the far question.
*Conclusion:* |S| ≤ 2√2, and no better from these (`reached`).
*Reason:* counted against the far answers, the two joint answers have means c(X,b)c(X,b′) and c(Z,b)c(Z,b′). In their product the far answers cancel, so its mean is a near number. Two choices of b bound it from both sides: c(X,b)² + c(Z,b)² − 1 ≤ 1 − c(X,b)c(X,b̄) + c(Z,b)c(Z,b̄), b̄ the other choice. Adding the two cases gives (c₁₁+c₁₂)² + (c₂₁−c₂₂)² ≤ 4.
No half-step, no sign and no would-be answers are used. *Supplied:* question pattern, gentle joint questions across two pairs, independence, silence, capacity as frequencies. I don't know whether this is known; no search was made. It needs its own check: it changes the joint assessment. Line S's world Z (S = 4) escapes because (ii) fails there.
*Is side-by-side fair?* For preparations, yes: making a thing twice is ordinary. The strong part is (ii).

**(f) Half-step and sign.** #2150 already has: given the other conditions, the six constants add up to sX + sZ. In the ledger this *is* the quarter count. The new content is that the 4⁹ rules contain only these two kinds. Nothing explains why the digit is odd.

**(g) The asker.** "A finite reversible whole is excluded" treats each question as a contact chosen from outside. If the asker is inside the finite whole, one map governs everything and the theorem doesn't apply as stated.

## 3. Corrections to `Q/REPORT.md`
1. §1.1. Old: "**Yes, in one place, for the quarter-turn questions. The sign is then not derived. It is one free digit of the law, and the half-step fixes it.** The law is a ledger" → New: "**A rule with both can be written down for one place, but no independent cause was found. In it the sign is one free digit, and the half-step is the same digit in other words (#2150).** The rule is a ledger"
2. §1.2. Old: "No law whose contacts only *shuffle* the hidden states can have both [Lean]." → New: "No law with finitely many hidden states whose single-question contacts, at each push, only *shuffle* them can have both [Lean]."
3. §1.3. Old: "Only when preparations can be made twice, side by side, does this stop [Lean for the step, finite for the constants]." → New: "Beside a copy, no pair with four certain comparisons is left [Lean for the step, finite for the constants]. For frequencies, two independent copies and joint questions on the near side give S ≤ 2√2 [Lean for the arithmetic, proof; found in review]."
4. §1.4. Old: "Every law with both keeps a hidden mark of how a pair was last settled [from Lean]." → New: "In every law with both, the hidden state rules out at least 10 of the 15 ways in which a pair may have been settled [Lean and finite]." In §4, old: "By section 2 such a mark exists in every law with both." → New: "By section 2 a partial mark (at least 10 of 15 ways ruled out) exists in every law with both."
5. §2. Old: "*A reversible whole is not excluded* if fresh matter carries the lost part away for ever." → New: "*A reversible whole is not excluded* if fresh matter carries the lost part away for ever **and arrives in a restricted (blank) state**. Fresh matter of unknown content isn't enough [Lean, review]. The matter carried away then holds the mark; whoever reads it breaks the capacity [finite, review]." After "put pushers and surroundings into the hidden state" add: "; the questions are still chosen from outside".
6. §4. Old: "for the ledger all tests of three questions and all push strings" → New: "for the ledger all tests of every length, adaptive too, and all push strings [proof, review]". Old: "because the contact overwrites" → New: "because the contact overwrites and nothing overwritten can be read elsewhere".
7. §5, `two_boxes`. Old: "So the pair must be ordinary. This matches line S's bound, with equality: S − 2 = 2." → New: "In the sign-free rule the pair must then be ordinary. With a half-step the pair's own lines demand the opposite sum, so no such pair exists."
8. §5. Old: "No limit 2√2 follows. Certainties alone do not speak about it." → New: "Certainties alone give no limit 2√2. Frequencies with two independent copies do (review, `copies_bound`)." §8, old: "finer angles; the limit 2√2." → New: "finer angles; why joint questions across copies are gentle."
9. §3 table, sign. Old: "follows from "odd"; "odd" follows from the half-step" → New: ""odd", "half-step" and the sign are one fact; supplied once".

## 4. Task B
- `native` and `native_plain` [Lean] were recompiled with Build, Final and Control. Build and Final are byte-identical to the supplied modules; standard axioms. `Native.lean` equals the blob at 1d6a1c4f. `CellsTwo` from 0fb48b86, recompiled, is byte-identical.
- I read `Common`, `Rec`, `StrongLink`, `ThreeEven` at 0fb48b86. The contact in `Square` and in `PlainSquare` is any `Rec`, as in `StrongLink`. `Data` is filled from `H` alone. No weakening, no extra premise.
- `square_in_qubits` gets `Square` *from* the theorem, not from an explicit table. So it shows consistency, not an independent example. Say so.
- The README is honest: no classical rule supplies `Common`; the one inhabitant is quantum; no example separates the two facts. One wording: old "gives single-cell statistics that no mixture of separately prepared pairs gives" → new "gives joint statistics of readings on the two cells that no mixture of separately prepared pairs gives".

## 5. Recheck (`Q/REPORT.md`, `Q/REPLY.md`)
All nine corrections, the point on the asker and the audit's points are entered correctly. No claim became stronger than its evidence. One small gap, §2. Old: "Finitely many cell contents of which each can meet every hidden state aren't enough [Lean, review]." → New: "With finitely many hidden states, finitely many cell contents of which each can meet every hidden state aren't enough [Lean, review]." **Passed.**
