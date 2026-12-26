# Three predictions and a test using changed choices

A post-disclosure challenge to extending the single shared flag in Controls.md. This route needs neither pure states nor vectors in its proof. It still needs a score restriction with independent physical force.

## Exact result

Assume conditional NS and the target t=5/11. In each record with K≥3 mark a particular triple of certain labels by a fixed rule. Test the following operations on the same population with unchanged conditional laws for each requested pair. These are different experiments. In each one only a single shared **membership bit** is used. Computing that bit, choosing the operation, preserving the device, delivering the bit in time, and justifying a score cap on the resulting experiment are additional requirements.

1. On all marked records replace both reports by +, leaving unmarked trials unchanged.
2. Partition marks with differing signs by their three positions and the position of the odd sign. There are 30 possible classes. For each class separately replace requests only on that class. Use the same permutation on both sides to put the majority labels at 1,2, minority at 3 and other two at 4,5 in a fixed order. In these coordinates Alice maps nominal requests 1,2,3 to 4 and 4,5 to 5. Bob maps 1,2,3 to 1 and 4,5 to 5. Use the actual outcomes. Outside the class do nothing.

If each resulting population score S is at most 25 then **K≥3 forces all ten answers to be one fixed sign on that record**, almost surely. Hence p≤3/11 and E K≤31/11. Conversely if every marked record is of this aligned form all these scores stay at 25. The quantum extremizer proves sharpness. Conditional quantum models pass by closure under relabelling, local substitutions and mixing. This does not require that every physical quantum observer can implement those substitutions.

## Proof with errors

Allow precommitted marks on a fraction f with three predicted signs each, not necessarily certain. Work within one marked record. Reverse both sign conventions if necessary for analysis, with no actual orientation message. Move the three labels to the front. Write e for the sum of their three conditional error probabilities. Analytically replace the first three rows by the predictions times the original Bob means. This changes S to T with |S−T|≤22e, since each row has absolute coefficient sum 11 and changing one sign costs two. Keep the original other two row means u,v. For each column denote its mean by b and its last two products by x,y. The cell constraints include

    |u−b|≤1−x,   |u+b|≤1+x,   |v−b|≤1−y,   |v+b|≤1+y.

**Common signs +++.** Each of the first three columns contributes b+2x+2y≤4+(u+v)/2. Column four contributes 6b−3x+2y≤6−3u+2v. Exchange the two rows for column five. These follow by adding the cell bounds (equivalently use Triples.common and side). Thus 2T≤48+u+v. Write B=25−S+22e≥0 and da,db for the sums of one minus the respective original means. Then

    da=2e+2−u−v≤2e+2B,     5db≤25−S+11da,     10(1−D)≤da+db.

For the middle inequality compare each product with the Bob mean using |Cᵢⱼ−βⱼ|≤1−αᵢ and note each signed column sum is 5. The last inequality uses the union bound on diagonal disagreement. Consequently 50(1−D)≤33B+10e.

**Mixed signs ++−.** Each column of the corrected score satisfies the corresponding line below. Add the signed versions of the cell constraints, using b≤1 on column three. Triples.plus, minus and other check the three eliminations.

    1,2   2(−3b+2x+2y)+(1−x)+(1−y) ≤ 8−3(u+v)
    3        7b+2x+2y                ≤ 7+2(u+v)
    4     2(2b−3x+2y)+(1+x)+(1−y)  ≤ 10−u+3v
    5     exchange rows in line 4.

Adding with column three doubled gives 2T plus eight nonnegative deficits at most 50. Thus T≤25. Counting coefficients after the specified requests gives

    V = 3 C₄₁ + 12 C₅₁ + 12 C₄₅ − 2 C₅₅.

The deficit 29−V is a weighted sum of four of the eight deficits with largest weight 12. Hence 29−V≤24(25−T) and

    4 ≤ (V−S)+23(25−S)+528e.

**Aggregation.** Let r denote mixed mass, U the integral of B on common marks, E and H the unnormalized integrals of e on common and mixed marks. G₀ is the population score gain in operation 1. M₀ is the sum of the 30 gains in operation 2. Gains equal the corresponding restricted integrals by unchanged responses and membership. Adding the mixed bound gives

    4r+23U ≤ M₀+23G₀+528H+506E.
    4(f−D) ≤ M₀+23G₀+528(H+E).

For the second line use the common bound, discarding the nonnegative D contributions outside common marks. Under the exact assumptions with no errors all gains are nonpositive. Hence r=U=0. On each common mark B=e=0 forces da=db=0, proving the claim. Even one population ceiling on the **weighted average** (weight 23 on replacement, one on each remap) suffices mathematically if the sampling and implementation are justified. This is a sufficient test, with no claim of minimal test count.

If each gain is at most η, then f≤D+53η/4+132(E+H). Use actual score differences relative to the raw baseline, allowing for implementation error. Under pointwise conditioned caps S≤25 and V≤25 we instead get

    f ≤ D+6(25−S)+132(E+H)

by applying the mixed and common estimates on each branch, then integrating (unmarked right-hand terms are nonnegative). Here S,D on the right are pooled. Marking all Kε≥3, where Kε counts settings with optimal error at most ε, gives E+H≤3ε f and E Kε≤2+3f. This is a conservative stability bound, useful only for small errors. Access to true conditional errors is a separate question. The original profile of certainties is not continuous.

## Trying to remove the second operation

Set Alice means (1,1,−1,0,0) and Bob means (0,0,1,0,0). Use product means in the first three rows and column three, and perfect products sᵢⱼ in the remaining fair cells. This is NS with K=3, d=−3/5, o=2/5, S=25 and V=29. Randomize simultaneous permutation and common sign, keeping both in the record. Mix with aligned fair branches of weight 1/11 and give these randomized branches 10/11. This gives **the original target**, with E K=35/11. Even every conditional original S≤25 and every constant overwrite to aligned signs passes. The one-bit K=5 test alone misses the extra certainty.

In fact 35/11 is sharp under conditional NS and the original conditional S≤25 alone. All branches must saturate. Take any three of the certain settings whenever K≥3. If they agree the common argument forces alignment. If they are mixed all eight deficits vanish, including when testing the possibility of four certainties split two and two. Rows four and five agree perfectly with column one, then agree and disagree respectively with column five. Their means and those two column means must vanish. Columns two and four have zero mean as well. The third column must contribute seven at u=v=0, forcing b=1 there by the cell inequalities. Thus D=1/5 and both remaining Alice means vanish. This also rules out four certain settings in this mixed case. On all branches K≤(5/2)(1+D), which proves the bound.

In this conditional score class, a weaker exclusion suffices in place of the remap ceilings. Mixed saturation forces a perfect four-cell CHSH value of 4 on rows 4,5 and columns 1,5. Merely forbidding that algebraic value on each such conditional table rules it out. Even the conditional original score cap can be replaced here by the all-marks overwrite ceiling at raw score 25, since exact marks already have S≤25 and any positive gain would violate the ceiling. None of these ceiling or exclusion assumptions follows here from finite information. This isolates one obstruction without reconstructing the quantum set.
