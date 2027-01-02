# CX: independent opponent of line C1

*One AI participant. Tags as in the brief. `REBUILD.md` was written before C1 was opened. I reran C1's check once: same output. C1 revised its report while I worked; this refers to the revised text.*

**Answer.** C1's main claim stands: joint comparisons, copies, the ball and turns don't give quantum theory. The network theorem is right; I rebuilt its induction in Lean. Three headline sentences are wider than their evidence. The largest omission: **C1's world T survives only because it has no unequally linked pairs.** I give another world that allows all quantum pairs and is still not quantum.

## Confirmed
- **Network theorem for T.** I checked every step on paper. The induction, over all finite networks with rings and self-comparisons, is now [Lean `Net.lean`, `network`, `constants`; standard axioms]. Four facts about networks are its hypotheses: W = Π − ε·1, "Π ≤ 4·1", "Π ≥ p·1 once the neighbours are products", and non-negative networks without triples. Their derivation from sums of products stays on paper, with C1's Lean bounds `products`, `compared`.
- **"Not quantum" by four exclusive events.** Correct, and it needs no trust in the questions: each couple of events has opposite answers to one question at one place, so quantum theory gives at most 1.
- **Ball theorem, converse, removals, 4√3, two-comparison table, unequal pair (−2/75), fair pairs, number three.** Correct. I found my own two-comparison table: (1, 2/5; 2/5, −1), S = 14/5, with the XX·ZZ average 4/25 [finite].

## Corrected
1. **T leaves out quantum pairs.** Split 1 − Π over place 1 and places 2, 3: it is a sum of four projectors, each (single) × (unequally linked pair) [finite]. Hence [proof]: *if a ball world has sources of these quantum pairs, then two comparisons and one single question measure each of the four leftovers, and the four-event total is at most 1.* T with one such source gets a negative chance at every ε (−1.06·10⁻⁸ at C1's ε) [finite]. So neither a gentle comparison nor any new contact is needed to end T; a source of ordinary quantum pairs does it.
2. **"S ≤ 2√2" in T** is shown only when one side asks single questions of one carrier (its near states lie in the ball, so the table is quantum). For two sides that each use several carriers, triples and comparisons, nothing is proved.
3. **"At most 2ⁿ distinguishable preparations".** The printed reason covers acts on the n carriers alone. With auxiliary triples it isn't enough. Repair [proof]: the same induction gives F(Π) ≤ (1+x)³F(1), so F(W) ≤ F(1). This proves the bound, auxiliary triples included, when the n carriers come straight from independent sources. For preparations made by earlier readings it is open.
4. **Gentle comparison.** The first version of C1's report assumed the after-state. I derived it independently: repeatable reading, overall means of Z₁, Z₂, XX, YY, XY, YX kept, full comparisons with the odd sign in turned axes. Then Z₁ = ±Z₂ and XX = ∓YY in the branch fix its weights, and "no chance near the impossible answer (z, −z) is negative" makes the rest 0 [proof]. C1's later `joint/REPORT.md` has the same result by nearly the same road, and adds the sign; I found no gap in its pair step or in the statement of `sign_bound` (read, not rerun). Still hidden in the headline: full comparisons with a constant product are assumed beside the gentle one; each carrier can be turned *separately*; single questions may follow the reading. The result says which tables are *allowed*, not that each can be prepared.
5. **"The ball premise is the ball in other words"** is fair only state by state and for three fixed axes, *given* independence and the sum rule. What is equivalent to the ball is that a fitting table *exists*. That an actual contact produces it is more than the ball; C1 says this itself in section 2.
6. **World Seven** has 1,344 turns, not free turning. The table in section 1 should say so.
7. `two_comparisons` proves the chances, silence and a negative determinant. That this excludes quantum theory is the paper step.

## Refuted
No theorem of C1. Only the reading that T is "quantum pairs plus something".

## New: a world with all quantum pairs, and not quantum
W_t = (1 + t(XXX − XYY − YXY − YYX))/8, 1/4 < t ≤ 1/2.
- **Cutting lemma [proof].** Suppose that, for each place, a triple is a mixture of terms (positive single operator) × (pair operator non-negative on products). Then every finite network of such triples with *any* quantum pair sources, singles, turned comparisons, even arbitrary one-off quantum readings of two carriers, has no negative chance. Reason: cut one place in each triple; whenever a ring is left, move one cut onto the ring; the number of rings falls by one. At the end only open paths remain, and these are chains of positive maps. Moving the cuts was tested on all 10,395 closings of four triples [finite].
- W_t qualifies for t ≤ 1/2: it is the average over the angle f of (1 + cos f·X + sin f·Y)/2 × (1 + 2t(cos f(XX−YY) − sin f(XY+YX)))/4, and products give |…| ≤ 1 [proof; exact check at t = 1/2].
- It isn't a quantum state for t > 1/4: weight (1 − 4t)/8 on (000 − 111)/√2, at t = 1/2 −1/8, a large gap. Inhabitants find this weight from single questions, but they must know what X, Y, Z are. Each table of single questions on one triple has a quantum model (mixture over f) [proof, using the known result for two places, memory]. So here the *theory* isn't quantum, while that table alone doesn't show it.
- *Open:* is there a world with all quantum pairs, all comparisons, and a single-question table that no quantum theory gives? The four events can't do it.

*Outside:* both worlds are consistent lists of chances, without mechanism. *Inside:* in T the four chances are frequencies of single questions. In W_t the test needs calibrated questions. *Supplied:* all sources. *Better equipment:* copies, reuse and decisions are covered. Readings that keep both carriers usable, or read three together, end both worlds.

## Replacement sentences
- Point 1: "There is a consistent world with full comparisons in all turned directions, any number of copies, reuse and decisions, the full ball, all turns, silence, and states fixed by single answers. Its sources are singles, equally linked pairs and one kind of triple. It isn't quantum for three places. It has no unequally linked pairs: one source of them would make some chance negative. S ≤ 2√2 is proved there when one side asks single questions of one carrier."
- Point 2: "For independent copies with the sum rule, a table in which never all three agree exists exactly when x² + y² + z² ≤ 1."
- Point 4: add "given also full comparisons with a constant product, separate turning of each carrier and single questions after the reading. This limits the tables; it doesn't say that each can be prepared."
- Table, T: "at most 2ⁿ distinguishable preparations of n carriers, if these come straight from independent sources."
- Table, Seven: add "1,344 turns, no free turning".
- Limits: "The induction is in Lean (CX); the step from networks to its four hypotheses is on paper."

**Files.** `REBUILD.md`, `Net.lean`, `check.py` (exact), `rebuild.py` (numerical), `check.sh`, `check.log`.
