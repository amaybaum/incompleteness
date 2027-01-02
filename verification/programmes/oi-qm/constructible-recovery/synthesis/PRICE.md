# What is the price of three capabilities?

[Prediction](PRICE-PLAN.md) · [finite theorem](Price.lean) · [checks](price.py). This connects the timing tests with C's resource theorem and D's stock construction. All costs below are in bits. The entropy results are **analytical**. Lean checks the finite multiplier inequality on arbitrary reversible scripts. The lower bound concerns the whole stock of such observers. Sharpness is in the abstract recorder class, with a transfer to a specified rounded **field** experiment. It does not show that inhabitants can meet the price.

## Task

At each scored frame ask how well the two coordinates of a fair pair and their parity can be reported. Require three potential binary replies under the same conditions as [C §1–2](../C/depth/REPORT.md). They can be different functions of the post-input state and subsequent inputs. They need not be read out together. Each must admit this common mathematical evaluation. Passive timed samples of one trajectory do. Distinct invasive experiments need their own proof of such a coupling with the *actual* scored distribution. If estimates, settings or which frames to count depend on extra past records those must also be charged.

Use C's notation B for initial d-digit stock, X for n targets, Q for external scripts, F for terminal stock and S for a deterministic side record. Each fresh pair acts once by a fixed-input permutation on the whole stock, incorporating the ensuing free motion. For rounded inputs take targets as actual loads. Let E be the word of errors of the completed two-coordinate replies. Let T be the parity reply's XOR with the two replies' XOR. Thus parity error is T XOR the two error bits. Conditional on F,S,Q and **strictly later errors**, require that the decision to score this triple and T are determined. C's reverse induction suffices, including later physical computation on the common trajectory. Require the backward uniqueness used there. With failure scored as wrong, fill omissions arbitrarily for the bound.

Write

    L = D − D_F + H(S|F,Q) = 2n − H(E|F,S,Q),
    D = 3d + 2n − H(B,X|Q),    D_F = 3d − H(F|Q).

Here the equality follows by encoding the launch into F,E,S and decoding it back. With uniform independent targets and no side register, L is the consumed preparation deficit. This is a conditional finite accounting statement. Use C's ambiguity correction if hypotheses change. No global finiteness or general reversibility is assumed.

Let m>0 be the expected number of scored triples. For each task take the expected number of credited hits divided by m. Let the three required lower bounds on these scores be (1+rᵢ)/2, with 0≤rᵢ≤1. A weaker-than-chance threshold can be charged as zero bias by replacing that answer by a fair independent guess with a granted independent seed. No conditioning on the realized count.

## Sharp price

Sort the biases as a≥b≥c and put f=max(c,ab). Define

    w = (1+a+b+f, 1+a−b−f, 1−a+b−f, 1−a−b+f) / 4.
    L ≥ m J(a,b,c),                  J = 2 − H(w).

The sorted coordinates can be permuted since any two of the three nonconstant binary characters determine the third. The probabilities are nonnegative. In particular the last numerator is at least (1−a)(1−b). The maximum entropy error pattern can overperform the weakest requested threshold.

**Proof.** Use arbitrary nonnegative multipliers λᵢ. A triple of hit indicators has either the four patterns 111,100,010,001 (T=0) or their complements (T=1). Give each pattern u weight 2^(λ·u). The sum Z on the first set exceeds or equals the sum on the second since the difference is

    (2^λ₁−1)(2^λ₂−1)(2^λ₃−1).

Conditional on the backward information above, T is fixed. Nonnegative relative entropy to the normalized weights bounds the conditional entropy of the two errors by log₂ Z minus the expected weighted hit sum. Each unscored pair costs at most two bits of entropy. Apply the backward chain rule and average to get

    L/m ≥ 2 − log₂ Z + Σ λᵢ(1+rᵢ)/2.

For interior w choose, for {i,j,k}={1,2,3},

    λᵢ = (1/2) log₂( w₀ wᵢ / (wⱼ wₖ) ).

Here w₀ is the 111 mass and wᵢ the singleton hit masses. Each weight ratio is at least one because each of a,b,f is at least the product of the other two. Direct substitution gives Gibbs law w on the first set. If f>c the third multiplier is zero. This gives precisely J. Approach boundary cases by proportional shrinkage of the requested biases and continuity. A supplied label-dependent tag or inconsistent parity response cannot improve this bound when the account includes it as stipulated.

**Finite checked counterpart.** Price.consistent_max verifies the exact difference after clearing a common denominator for the three odds. Price.triple, using RecoveryFibre.product_law, proves that the sum of products of the scaled payoffs with *any* terminal weight over all full-stock and input words is at most (4Z)ⁿ times the sum of terminal weights, with Z the consistently scaled four-pattern sum. Here an included payoff is four times the product of the odds numerators for hits and common denominators for misses. A skipped payoff is Z. The rule for including and the disagreement with parity may both use the full post-load state and later inputs. Divide by Zⁿ and the weighted reference count for an expectation at most one when Z and the normalizer are positive. This formal statement concerns finite counts. The entropy proof uses the same comparison and the paper chain rule. Real odds, probabilities, physical translation and optimization are separate.

## Sharpness and a transfer

For one trial start with a stock pair of errors whose two coordinate hits and their parity hit have law w, relabelled to the required order. XOR the two input bits into it and report the resulting pair and its parity. The final stock is uniform for independent uniform target bits, irrespective of w. The consumed deficit is J. Supply independent copies for any finite number of trials. This proves sharpness for required lower scores and no external record. Padded independent stock is harmless.

There is also a one-frame realization at the full-field level using the ordinary rounded loading law. Use [D's preparation prescription](../D/depth/FOUR.md) with one pair instead of four and an arbitrary error law w on two low bits. Choose the slice after the marker and the unforced next slice jointly uniform except for the two low bits at the positive load contacts (0,0,±3). Invert the fixed motion to specify the launch. The post-load answers are one minus each new low bit. Conditional on the pair of answers all other field bits are uniform, including the high parts at those contacts. Translation maps each low-bit class bijectively onto the corresponding new class. With uniform loads the whole resulting field is uniform, and the raw answers and their XOR have the required law. Open-loop motion preserves the full-stock accounting. Independent separated cones give finite copies. This is a change of population **without** imposing an additional 15% loader error. A pre-load reference, a quiet instrument, or an obligation to construct the sampler, XOR and reader inside this uniform final matter changes the question.

## The entire sphere comparison

Let R be the Euclidean length of the requested bias vector. Every triple meeting those thresholds costs at least

    j(R) = 2 − H(p,q,q,q),      p=(1+√3 R)/4,   q=(1−p)/3.

Equality is possible in the abstract at a=b=c=R/√3. To see this, w has sum of squares (1+a²+b²+f²)/4. With R'²=a²+b²+f², the largest mass cannot exceed p'=(1+√3 R')/4 by Cauchy on the other three. Among distributions of this collision probability, entropy is at most H(p',q',q',q'). For 0<R'<√3 interpolate h(x)=−x log₂ x by the unique quadratic matching value and slope at q' and value at p'. Its error h minus quadratic at 0<x≤p' has the sign of (x−q')²(x−p') by the Hermite remainder, since h'''(x)>0. The bound extends to zero by continuity. Summing the quadratic uses only count, total and sum of squares. At the endpoints the distributions are forced. Monotonicity in R' gives the result.

Thus a per-triple budget at most j(1)≈0.596511902 is sufficient to keep all **such mean biases** within the one-qubit sphere. It is sharp in the abstract class. This is a containment statement for scores, far short of quantum representation. The sharp direction is balanced. On a single axis the sphere extends to bias 1, which costs a whole bit. **No single scalar cap selects the sphere** in the class attaining all these prices. It would exclude some of the sphere or admit points beyond it.

For the specific comparison two 85% thresholds cost at least 2−2h₂(0.15)≈0.780319391. Independent errors attain this, and simple parity of the replies scores 74.5%, outside the qubit sphere at those coordinate scores. Demanding perfect parity raises the price to 2−h₂(0.15)≈1.390159695, exactly the common-mask stock of D. All of this concerns potential replies that meet the common backward condition. In the actual quiet single-unit experiment the targets **loaded** are recovered perfectly, costing at least two bits under these hypotheses. The original labels reach 85% because of a separate upstream probability law. These are two accounting boundaries. The mixed-stock illustration is a counterexample to scalar selection, not evidence of a manufactured device on that population.

## An operational test of the missing comparison service

If binary replies on the same specimen really can be **jointly** recorded with marginal accuracies A and B, then full-pair success and parity accuracy by XOR are at least A+B−1 by the union bound, with all trials counted. At 85% each this already gives at least 70% full identification, versus at most 50% by the one-qubit trace bound under uniform labels. If the **only** link to the labels is the common-flipped pair, then, for a valid binary answer on every attempt, original accuracy is 0.15 plus 0.7 times loaded-bit accuracy. With invalid answers scored wrong and validity conditionally independent of the flip given the loads, the first term is 0.15 times the probability of a valid reply. Marginal 85% forces perfect loaded recovery. A common clock, noninterference of the two readings and physical storage would be enough. Two separately successful experiments alone do not grant these resources.
