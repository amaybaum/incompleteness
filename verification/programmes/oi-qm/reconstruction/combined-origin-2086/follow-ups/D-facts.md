# Can records that can be undone also be facts?
**Short answer.** Yes, but not freely. An undone record leaves a trace in the whole, or undoing changes kept records elsewhere, or choices aren't free. (Paper, 1; numbers: `facts.py`.)

**Arrangement.** Linked cells 1 and 2. Near side: question Q₁ or Q₂ of cell 1. Far side: question y ∈ {1,2} of cell 2. Answers ±1; S = E₁₁+E₁₂+E₂₁−E₂₂. The conditions allow S = 2√2.

## (a) Two impossibilities

**F1 (undoing without trace).** Let λ be the state of the whole, coins included, independent of the choices. Suppose:
1. *Facts:* each record made has one value, fixed by λ and by what was done.
2. *Kept records stay:* a record's value isn't changed when a separate record is made or undone.
3. *No trace:* make record x, make a separate record y, undo x: the whole is as if x had never been made.

Then S ≤ 2: contradiction.
*Proof.* Make x, then y with value b. If x were undone, b would stay (2) and equal the value b_y(λ) of y made alone (3). So b = b_y(λ) for both x. The near value is a_x(λ), unchanged by making y (2). All four products come from fixed numbers. ∎
*Error:* if b differs from b_y(λ) in a share η_xy of runs, S ≤ 2+2Σ η_xy. So the shares average at least 10.4 %.

**F2 (undoing one record is enough).** A friend inside records Q₁: value c. Near choice: x=1, read the friend's record; x=2, undo it and ask Q₂, answer a. The far side asks y, answer b. Suppose:
1. c is a fact in every run, even if undone later, and a reader finds it;
2. c is independent of x and y;
3. given c, the chance of b doesn't depend on x, nor that of a on y.

Then S ≤ 2.
*Proof.* Given c, let B_y, A be the means. Then ⟨ab₁⟩ ≤ 1−|A−B₁| and −⟨ab₂⟩ ≤ 1−|A+B₂|. Their sum is at most 2−|B₁+B₂|; and c(B₁+B₂) ≤ |B₁+B₂|. ∎
*With influence:* S ≤ 2+Δ+δ (Δ: change of a's mean with y; δ: summed change of b's means with x; averaged over c).
*Error:* if undoing keeps a contrast v and the link w, the best value is S = 2w√(1+v²). With a perfect link **any** v > 0 decides; with perfect undoing, w > 0.707. Errors in the four E may add up to 0.828.

## (b) Relatives (from memory, no search)
- F2 **restates** "local friendliness" (Bong and others; earlier Brukner), one-friend form (Wiseman, Cavalcanti, Rieffel).
- Close to F1: Masanes; Healey (records made and undone in turn). Lawrence and others, Leegwater: three linked cells, no inequality.
- Frauchiger and Renner combine observers' *reasoning*.
- No novelty claimed.

## (c) Meaning for OI

**Must the influence reach kept records? No.** Rule: draw each new answer with the quantum chance given all records that exist *now*; kept records never change; undone ones are dropped. All chances come out right, since undoing leaves those of separate records unchanged. (Laws may use kept records only as control; the whole needs one order of events.) It breaks premise 3 of F1 and F2: given the undone c=+, a=+ has chance 3/4 or 1/4, depending on the far choice.
- So H-Bell must allow influence on *new* answers, tied to erased facts. Whoever still knew c would get a signal; but then c wasn't undone.
- If the law is one-to-one, the dropped values must go somewhere in the whole, out of reach. The candidate (ψ,y) leaves no trace, but its kept records jump.

**What condition 3 needs.** Only a contact between two *cells* that can be undone. So:
- *Facts only for observers whose records are never undone:* no conflict. The price: the theorem's laws don't extend to such observers. In a finite one-to-one whole nothing lasts for ever, so "never" must mean "not by anyone inside".
- *Observers built of cells under the same laws, with facts:* F1, F2 apply.
- *OI as stated* (the whole has an actual state, and a record is part of it) gives facts to every recorder, even one cell. Then OI must give up premise 3 (or, in F1, 2). H-Bell already does so for F2.

**Open.** A uniform one-to-one law for this rule; why erased facts stay out of reach.
