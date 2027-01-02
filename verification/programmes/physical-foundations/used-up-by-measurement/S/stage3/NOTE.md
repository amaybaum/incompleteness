# Stage 3: a silent law with both joint questions

**Answer.** Yes. World W of #2150 already is such a law; law M is its smallest flat part, easy to count. It allows the two joint questions on two halves at once, sends no message with its listed contacts, and has S = 14/5 = 2.8, between 2 and 2√2. But its chances are exactly the quantum rule for two-level pairs in one plane, written in by hand.

**Law M.** A carrier's hidden content is either a *direction* (z,x) with z² + x² = 25, or a *link*: a partner and two signs (s, t).
- *Single question* along a = (5,0), (0,5), (4,3) or (4,−3): a fresh digit draws the result r = ±1. Its chance is 1/2 + r(z,x)·a/50 if settled, 1/2 if linked. The carrier's content is overwritten by r·a. A linked partner is settled at r(s·a₁, t·a₂).
- *Joint contact* on two halves: both joint answers (s, t) come out at once and overwrite both halves, which are now linked by (s, t). Two settled halves: chance (25 + s·zz′ + t·xx′)/100. Linked outside: 1/4 each, and the far partners are linked to each other, or settled, by the product of the signs.

**Checked** (`between.py`, exact chances) [finite].
- Any two contacts without a common carrier can be exchanged: 34,096 cases, every content of the touched carriers. The joint chances of results *and* hidden contents agree. So A's acts can be moved behind all of B's, and no finite plan with decisions shows them, as long as no carrier changes sides [proof]. Control: if the joint contact leaves the far partners alone, the exchange fails in 384 cases.
- The conditions of the critic of line Q for S ≤ 2√2 hold: both joint answers have the means c(Z,b)c(Z,d) and c(X,b)c(X,d), in both orders. Asked again, they repeat.

**Earliest obstruction** [Lean, critic's `Swap.lean, joint_first`; known as the bilocality inequality, memory]. *Suppose* two independent, equally prepared pairs; near answers that stay, settings free; the near joint contact comes first; its two answers, compared with the far ones, have the means c(Z,b)c(Z,d) and c(X,b)c(X,d); it doesn't act on the far partners; and the act on one far partner doesn't reach the other. *Then S ≤ 2.* Reason: in each run, far answers to both questions are then fixed side by side (chance draws included). Of (b₀+b₁)/2 and (b₀−b₁)/2 one is 0, the other ±1. Let u and v be the chances that the first, or the second, isn't 0; u + v = 1. By independence the averaged comparisons obey ((c(Z,b₀)+c(Z,b₁))/2)² ≤ u² and ((c(X,b₀)−c(X,b₁))/2)² ≤ v². So S/2 ≤ u + v = 1.
So a link that acts only at single questions, and only on the partner, isn't enough. In a law whose far answers are fixed by far contents and local draws, the joint contact must act on the far partners so that their answers depend on each other, or a later far act must reach the other far partner or the near record.

**Supplied by hand.** The circle z² + x² = 25, the table of chances, fair independent fresh digits, the instant far change, and that no contact shows a hidden direction. That last one is an access ban: whoever reads the far direction sees A's question. With a direction outside the circle, (4,4), the same table would give S = 16/5 but a joint chance of −7/100. So the demand that joint chances aren't negative sets the limit here, for directions written in by hand.

**Open.** Does a law exist whose circle isn't written in? The checks cover the four single questions and the one joint contact, not richer contacts.
