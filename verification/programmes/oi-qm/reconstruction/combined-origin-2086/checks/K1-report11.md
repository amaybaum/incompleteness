# K1, eleventh round: PRINCIPLE.md
**Verdict.** (i), (ii), (iv) right, with small changes. (iii) is false as worded: two counterexamples, both repairable. Paper; the second counterexample also checked exactly by program (run directly, not through `run.sh`).

## (i) Proposition 1: right, but Q_all is badly defined
- The proof holds.
- With "E being records" Q_all fails trivially: a classical fair bit with a copied record breaks it. The proof doesn't use E.
- **Change:** *"Q_all: the law of λ, averaged over everything else, depends only on the visible state."*

## (ii) Q_c = 1a up to what can show: right, group by group
- **Change:** *"1a for a group gives Q_c for that group."* 1a for single cells isn't shown to give Q_c for linked groups.

## (iii) Proposition 3: false as worded
**Part (i), "D never changes".** Right while the label isn't updated by a reading. *Counterexample:* a classical fair bit, copy held in E: D=1. Read it openly. The label is now its value: D=0. In general a reading R lowers D on average by the relative entropy of R's law given E to its visible law.
- **Change:** *"As long as no record is read into the visible state, D never changes. A reading can only lower it on average."*
- "Quiet is either there from the start or brought …" needs the same proviso.

**Part (ii), "stays even for quiet insides".** Even isn't enough. *Counterexample:* inside A or B, with visible chances δ and 1−δ; outside one fair bit. One-to-one law:

(B,0)→(A,0), (A,0)→(A,1), (B,1)→(B,1), (A,1)→(B,0).

For a quiet inside the outside stays even. Let E know "A": D=log₂(1/δ). Afterwards the inside is even, and so is its visible law: D_inside=0. Unlimited loss, with L=1.
- **Change:** *"… which, for quiet insides, stays even **and independent of the inside** …"* Then D=D_in+D_out+I holds, and the proof is right.
- s ≤ 2m stands with both changes.

Otherwise the dependence on v is harmless: fix E, use its μ_v, average.

## (iv) Small worlds: right
- *Far button on one bit:* 1a holds. Q_c holds too if the label follows the flip; it fails if the label counts only local doings.
- *Two linked toy cells, helper equal to p, three values:* right.
- *Proposition 2:* right; add "answers depend only on λ and on what is done to the group".

## Best wording
"Nobody holds it" is too weak: E also contains hidden states. Better:

> *A complete state leaves nothing to find out: whatever else the whole keeps about such a group, nothing else carries a trace of it that could ever show.*

**Strongest objection**: this is 1a in other words, not a reason for it.
