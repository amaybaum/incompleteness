# Line Q, second stage: the bridge, the ledger over parted places, world Z on the controls
*Tags as in the first report. Near place: holds the halves under test. Would-be answer: what a half would say if asked. Shuffle: a contact that is one-to-one on the near halves at each value of the push.*

## A. Bridge: S > 2, silence and joint questions force overwriting or export
**`joint_is_combination`** [Lean, no axioms]. If a hidden state can be reached again by X₁ and by X₂, both questions have definite would-be answers there, whatever the push. The joint answer XX is then their combination. *Needs only:* repeatable, order-free, and "in one run XX agrees with X₁ and X₂". No half-step. Of capacity only the constant of this one line. Openness isn't used in the proof. So with finitely many hidden states **context dependence alone already excludes shuffling** (`context_forces_loss`).

**`bridge`** [Lean]. *Premises:*
1. two independent pairs with the same law, settings free of it;
2. each near half answers X and Z from its own pair;
3. X and Z on the near halves, XX and ZZ are repeatable and order-free; XX and ZZ agree with the single answers of the same run;
4. every occurring hidden state (all that the near contacts read or change, links included) can be reached again by asking X₁, by asking Z₁, by asking X₂ and by asking Z₂; every push can meet every such state; the far acts come first and the far answers don't depend on later near questions;
5. the test "XX, then ZZ" has the same mean for all far settings.

*Conclusion:* S ≤ 2, for every value, not only the corner 4. For finitely many hidden states, shuffling gives premise 4 [Lean `again_of_shuffle`].

**The chain.**
S > 2 + silence + joint questions (premises 1, 2, 3, 5)
⇒ at some hidden state there are no definite would-be answers, or the joint answer is not their combination
⇒ that state can't be reached again by single questions
⇒ with finitely many such states, some single question on one half is one-to-one at no push: **asking overwrites, or exports into blank matter or to a far part that wasn't counted.**

*Size* [Lean `defect`, rest proof]. If would-be answers exist and a joint test misses the combination in at most a share d of the runs, then (S − 2)² ≤ 8d. At S = 2√2 this is at least 8.6 %.

*Place in the chain 4, 2√2, 2.* All three suppose silence and two equal, independent pairs.

| Near side | Bound |
|---|---|
| no joint questions | 4; reached by world Z |
| XX and ZZ together, agreeing with the single answers | 2√2 (`copies_bound`, found by QX, checked separately) |
| also: occurring hidden states can be reached again | 2 (`bridge`) |

So, given silence, equal independent pairs and finitely many states, everything between 2 and 2√2 must be paid for by overwriting or export, and everything above by giving up harmless joint questions.

*Link with `no_return`.* That theorem starts from the sum 1 over the square and needs no far place and no silence. The bridge starts from S > 2 and needs both. For quantum matter this speaks of hidden descriptions only, not of quantum theory itself [reading]. Overwriting or export remains open here. Line S shows that finite exports can be caught.

**Perspectives.** *Outside:* would-be answers, combination, loss. *Inside:* premise 5 is a statement about a test that inhabitants can do, if the joint questions are permitted contacts. If they aren't, nothing follows.

## B. The odd ledger over parted places
**Law:** linked carriers share one ledger, and a question updates it at once everywhere. Who shares it is fixed by past joint questions. Place doesn't occur in this law. It is #2150's room without walls, not a mechanism.

**Silent for every finite plan.** `Parted.silent` [Lean] covers any schedule, adaptive choices on both sides, joint questions on one's own carriers, reuse, half-steps. *Hypothesis:* a far act and a near act can be exchanged, outcome by outcome. For the ledger with fresh fair pushes this holds in all 879,660 cases for 2 and 3 carriers [finite]; for any number it is the standard rule for Pauli questions [proof]. Messengers and carriers changing sides between two places are covered by restarting at each far act: until something sent after the act arrives, the near record has the same law [Lean `messengers` in QX's `Messengers.lean`, proof, review]. Three or more places with messages aren't covered.

**Attacks on one linked pair** [finite]. The last column is the difference between two far settings; 1 is a certain message.

| If allowed | Near contacts | Difference |
|---|---|---|
| reading the noted letters on one's own carrier | 1 | **1** |
| seeing whether one's question was still open | 1 | **1** |
| catching the note overwritten by one's own contact (the same information as the row above, since only an open question overwrites) | 1 | **1** |
| holding a copy or twin of the *far* push | 1 | 1/2 |
| keeping a copy of one's *own* push | 1 | 1/2 |
| own push returned, or its twin, used on a helper | 2 | 1/2 |
| the far side knows its push and picks it | 1 | 1/2 |

With many pairs the 1/2 becomes as sure as wished. **Earliest to break silence:** a reader of letters, or of "was it open?". It needs one contact, one pair, no knowledge of any push.

**What must be unknown, to whom, until when.** Each push must be fair and unrelated to anything that anyone holds *before* use, on both sides. *After* use it may survive only as the answer. If the question was settled already, the push must vanish without trace, or at least until news of the far act has come. A push used twice fails even if nobody ever knew it.

**Is "no contact shows a fresh digit without using it up" exactly enough?** No. It is necessary, and it is the clause that L* needs. Two more are needed: *using it up also when the answer didn't need it*, and *no contact shows letters, or whether a question was open*. With these three clauses, a fresh fair supply unrelated to anything held, and the immediate update, the theorem applies. Each clause dropped alone gives a message. The three are one demand: after a contact nothing held near tells more about that question than the answer. All are supplied, not derived.

**One history** [finite, 512 courses]. A source asks three carriers XZZ, ZXZ, ZZX and notes the signs. They part. In each laboratory a diary mark chooses X or Z. The answer is copied to a note by three half-steps. Note, half and diary are read again, unchanged. The three-laboratory rule holds in every course, and laboratory 3's record has the same law for all far marks. In a second round the first answers choose the questions to a fresh triple: 150 histories [sample]. All are entries of one ledger. *Supplied:* shared ledger, immediate update, the contact that lets a mark choose the letter, routing, timing, blanks, fresh pushes.

*Limits.* This is quantum-compatible and nonclassical (GHZ), but S never exceeds 2 with these letters. It is known bookkeeping.

## C. World Z on the controls [finite]
| Control | Z | Verdict |
|---|---|---|
| three laboratories | passes with three pairs, each laboratory adding its two notes | passes |
| two-use test | wins 4 of 4; quantum 79 % | **fails:** overshoots |
| 1, 1, 1, ½ | holds it: one live pair in four, the rest dead | **fails:** not excluded |
| copies side by side | makeable | S = 4 stays |
| joint questions XX, ZZ | no contact gives them; added by hand, the far setting is read with certainty | **missing** |

**Yes, this is why S = 4 survives in Z.** Copies alone don't remove it. Copies *and* harmless joint questions push S down to 2√2 or less. In Z they aren't merely absent. Its silence follows from SX's one-bit condition: no contact depends on both bits of a carrier. XX with ZZ needs both. So in Z, at S = 4, adding them breaks silence. The condition is sufficient for silence, not shown necessary.

## D. Objection and next step
The bridge assumes joint questions that agree with single ones. **Next:** a reason in a law for harmless joint questions. They separate the ledger from Z: beside a copy S = 4 is impossible there, in Z it isn't. The one-bit condition is thus a law of Z, not of silence in general: the ledger is silent and has both joint questions.

**Files.** `Bridge.lean`, `Parted.lean`, `check.py`, `replay.sh`, `check.log`.
