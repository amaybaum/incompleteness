# C, fifth stage: can "no record for one w" be dropped?
**Answer: not in general. It is independent as soon as a hidden number is allowed. With pairs fixed by joint local readings and balls it is superfluous.** check5.py exact; the rest paper, uncriticised. No Lean.

## (d) The real pair is a full counterexample
g_a = |a><a|⊗1 + |a'><a'|⊗J (J = quarter turn of the amplitudes), for every question a of a real bit.
- Reversible, keeps e_a for every pair state, (Q) and (CU) hold. V=-1 on the disc, so EVERY sharp r records perfectly and NO sharp w is neutral; the cell comes out as D_a(x) for every partner state.
- Stronger: a real record contact with a neutral state needs |a><a|⊗A+|a'><a'|⊗B with A^TB a reflection, so its determinant is -1 (CNOT: -1; g_a: +1). **So in the real world whose laws are all connected to rest (SO(4), the T18 world) no record contact has a neutral state at all.** There (no record) fails for all questions, though all of them can be recorded.
- Yet the half turn is there: **g_a² = S_a ⊗ 1**, exactly. Recording twice is the half turn. So R7's conclusion (ball, all turns) holds in this world without (no record).
- (c) Recording in both directions doesn't help: SO(4) contains g_a both ways, still without a neutral state. One direction with turns: algebra dimension 4, both ways 6.

## (a) V=-1 in general K
- Pairs fixed by joint local readings: excluded by counting. Every start state records, so the numbers x⊗1 and x⊗y (x across aa'; (d-1)(1+d2) of them) would all go one-to-one into correlations x⊗y only, (d-1)d2 of them. (K smooth at a, a' is used.) QED
- Hidden numbers allowed: excluded neither by (Q), (CU) nor reversibility. World for ONE question, any body K with (Q), round or not: g sends a⊗y->a⊗y, a'⊗y->a'⊗(opposite of y), and exchanges everything across aa' with a hidden copy of itself. Pair body = hull of the products and their images. Visible results are always e_a(x)a⊗y+(1-e_a(x))a'⊗y', so nonnegative; a sharp cell is linked to nothing; g²=1. Perfect record, no neutral state, and NO half turn S_a from g. So for a single contact neither (no record) nor its consequence can be derived.
- This recipe breaks when used for two questions a,b on one pair: with a separate hidden copy for each question, g_a g_b g_a gives a negative reading (x across aa': partner mean 0, but full correlation part restored). Whether another world with ALL questions, K not round and no neutral states exists: open.

## (b) V with V²≠1
- Balls, k=0: excluded; Theorem 7 gives V²=1 and exactly one fixed line. So there one record start state r suffices and the neutral states ±w are conclusions.
- General K: V has no fixed sharp state iff c is its only fixed point (a second fixed point gives a line through c and two fixed sharp states). For k=0 and V≠-1 open. For d odd and V a proper turn of a ball there is always a fixed sharp state; for d even there need not be: that is where the real bit escapes.

## Shortest record principle
1. Balls + pairs fixed by joint local readings: "every question can be recorded reversibly, without changing its statistics, for ONE start state of the partner."
2. General K (to conclude roundness): R9's version; (no record) is a real premise.
3. A candidate covering real and complex: **"the record can be made so that some use of the contact is neutral up to a half turn"**, i.e. either a neutral sharp w, or g²=S_a⊗1. It isn't shorter, only fair to the connected real world. As worded in R9, principle 2 demands reflections (determinant -1) of the real world and nothing extra of the complex one, where V always has an axis.
Recommendation: keep "none for one start state", say that it is independent, and say that it excludes the real world with connected laws only.
