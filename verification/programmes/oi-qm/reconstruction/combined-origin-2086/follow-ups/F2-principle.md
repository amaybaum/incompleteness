# F2: the principle of the quiet hidden state

**Verdict.** Half right. In a careful form Q *is* condition 1a for complete states, and it gives balance. It doesn't give "no signal"; it extends it from ordinary observers to all. Taken literally, for every cell, it contradicts quantum bits. (Paper, one author.)

## 1. Making it exact
- *Hidden state* λ of a group G: whatever its later answers depend on, beside what is held elsewhere (E: records, other cells with their hidden states, choices so far).
- *Visible state* v: a label for what was done to G, repeatable by anyone; two preparations share it if ordinary procedures on G alone give the same chances. No quantum rule enters.
- **Q:** for each v there is one law μ_v with P(λ | v, E) = μ_v.

*Circularity.* If "visible" meant "all that anybody can show", knowing q and p would just be another visible state, and Q would forbid nothing. So E must include the specially informed, the label must not.

*Linked groups.* For one cell of a linked pair E includes the partner, so Q fails. The group must be large enough for its state to be complete. Hence two versions: **Q_c**, for complete (extreme) states only; **Q_all**, for every state, E being records only.

## 2. Q_all is impossible for quantum cells
**Proposition 1.** Let a cell have exact questions in the directions 0°, 60°, 120° of a circle, with chances (1+cos θ)/2 and a common midpoint c, and let its answers depend only on its own hidden state. Then Q_all fails.
*Proof.* By Q_all the mixtures ½(a+a′) in all directions have one hidden law μ_c. Each question is certain on its own mixture, so all three answers are fixed by λ. Two answers then differ with chance d(θ)=(1−cos θ)/2. Differences obey the triangle rule, so d(120°) ≤ 2d(60°), that is 3/4 ≤ 1/2. False. ∎

So the whole must remember *how* a half-known cell was mixed, or answers depend on something outside the cell. This is Spekkens' preparation contextuality (from memory). The toy bits escape: at right angles d=1/2.

## 3. What Q_c gives

|Claim|Verdict|
|---|---|
|Q_c ⇒ 1a (complete states)|**proved**|
|1a ⇒ Q_c|**proved up to what can ever show**|
|Q_c ⇒ balance (2)|**proved**|
|(2) ⇒ 1a|**refuted**|
|Q_c ⇒ no signal (3)|**refuted**; true with one addition|
|(3) ⇒ Q_c or 1a|**refuted**|
|Q ⇔ 1a plus (3)|**no**: 1a alone is Q_c, (3) is separate|
|Q ⇒ 1b (never half known)|**refuted**|

- **1a.** By Q_c, λ of a cell in state a is independent of E with law μ_a. A fresh cell has the same joint law, so no procedure shows the exchange. *Converse:* if no procedure ever shows it, the actual joint law and the product law differ only in what never shows. An idle hidden bit copying a record breaks Q_c, but harmlessly.
- **Balance.** A record in E foretells an answer with chance μ_a(answer), which is the visible one. It also follows from 1a, since no record foretells a fresh cell. *Not conversely:* with the hidden hand (RESULTS, condition 1) no record foretells a single cell's answer better, yet a joint procedure shows the memory.
- **1b.** A classical cell with three values, λ = value: Q_c and (3) hold, and a cell can be half known. So Q gives 1a for *complete* states; for all boundary states 1b must be added.

**Smallest worlds**
- *1a but a signal:* one classical bit here; a far button flips whatever bit lies here.
- *Q_c and 1a, but a signal:* two toy cells, linked; a button beside one of them undoes the link at a distance. The other goes from fair to certain. (If the label counts only what was done *at* G, Q_c does exclude distant signals to a complete group, but not within a linked one.)
- *No signal, but not 1a:* a cell (q,p) with q known and p fair, a helper bit equal to p, and a local law. The helper foresees p.

**Proposition 2 (the true part of (3)).** Suppose the ordinary chances of each complete group state give no signal, and Q_c holds for the group containing both sides. Then nobody inside can signal with it, whatever they hold, although single hidden states may depend on the distant choice. *Proof.* Averaging over μ_v gives the ordinary chances, whatever E is. ∎ The frame of result 1 contains the first supposition.

## 4. Can a one-to-one law keep Q, or create it?
**Kept** iff the law carries μ_v to μ_{v′}, and conditioning on a new record gives the μ of the new state.
- *Bits:* for sharp balanced states of two or more cells, exactly the additive laws that conserve the form (T5).
- *Amplitudes plus an even y:* all undoable quantum laws (WHOLE.md). But the cuts of y contain the quantum chances.

**Created: no.** Let D be the relative entropy, in bits, of the actual law given E with respect to μ_v: the *lack of quiet*.

**Proposition 3.** Let a law keep Q. (i) For the whole, D never changes. (ii) If the inside meets a fresh, even, independent outside of L bits, which stays even for quiet insides and is then lost, D_inside(after) ≥ D(before) − L.
*Proof.* A one-to-one map conserves relative entropy. Afterwards D = D_in + D_out + I(in:out), with D_out = L − H_out and I ≤ H_out. ∎

For bits, s fully known cells have D=s and m fresh cells have L=2m: again s ≤ 2m. So quiet is either there from the start or brought from an outside that has it. **The principle moves the question; it doesn't answer it.** OI gives neither.

## 5. Is it quantum equilibrium?
Q_c is one half of it. Equilibrium (Bohm; Valentini; Dürr, Goldstein and Zanghì, from memory) says: given everything outside, (a) the hidden state depends only on the wave function, and (b) its law is |ψ|². Q_c is (a) without (b). So it is weaker, applies to any world, and contains no quantum chances: μ_v may be anything. The price: it can't explain the chances, and an uneven but universal law would satisfy Q_c and could still allow signals. In substance (a) is known; the cost in Proposition 3 may be useful.

## 6. Best wording
> *A complete state leaves nothing to know: whatever else the whole keeps about such a group, nobody inside holds it.*

It yields 1a (complete states) and balance. Still needed: 1b, no signal for ordinary observers, and a reason for the quiet start.

**Strongest objection.** Up to what never shows, Q_c and 1a are the same statement. It is an interpretation of condition 1a, not a derivation.
