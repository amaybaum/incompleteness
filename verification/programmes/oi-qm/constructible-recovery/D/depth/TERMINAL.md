# One terminal experiment, two resource measures

Use bases two for entropy and rate, natural logarithms in finite sampling estimates. This is a finite classical input and output comparison. It does not reconstruct a qubit. The proofs below are analytical except where the finite step is named. The terminology relates to maximal leakage (log of summed column maxima), channel simulation and the single-measurement dimension theorem of Frenkel and Weiner. We give the arguments needed here and claim no priority.

## What an arbitrary message buys

Let P(y|x) have d input labels and b output symbols, both nonempty. A symbol may encode an entire finite transcript including settings already incorporated in the task. Send one system of dimension K with label-independent shared classical randomness. No entanglement assistance, second input, return channel, surviving label-bearing reference or inspection of internal seeds. A terminal test is fixed. The discrepancy is maximum over labels of total variation (TV) on complete outputs. Label-independent postprocessing, including a later random experiment chosen from that output alone, contracts TV. Requiring a *common encoder* for different independently selectable future tests is strictly stronger.

A useful exact criterion uses random lists C of at most K output symbols. Write Pₓ(T) for the probability of a set. For error ≤ ε with 0 ≤ ε ≤ 1, the necessary and sufficient condition, for classical **or** quantum messages, is one distribution of C independent of x with

    Pₓ(T) ≤ Pr(C intersects T) + ε       for every x,T.                 (1)

*Classical.* Freeze all shared randomness and a decoder random tape, sampled for each possible message beforehand. The reachable outputs form the list. Conversely for each x assign output demands Pₓ(y) to supplies Pr(C) using edges y in C. A flow from demands through incidence edges of capacity greater than one to the list supplies has maximum mass at least 1−ε. Indeed a cut retaining demand set T on the source side must also retain every adjacent list or pay more than one. Its capacity is at least 1−Pₓ(T)+Pr(C hits T). Apply finite max-flow/min-cut. On each list use that flow, normalized by its probability, filling unused probability by any list member. One may enlarge empty lists. The matched mass is common to the target and the simulated output, so TV is at most ε. The sender can choose its allocation separately for each x, using the same distribution of lists.

*Quantum.* Fix the seed. Split each effect into rank-one terms uᵢuᵢ† and label them by their original outcome. The column matrix U satisfies UU†=I. Choose K different columns J with probability |det Uⱼ|², where Uⱼ denotes the square submatrix. Cauchy–Binet gives total one and probability det(I−Eₜ) of missing all labels in T, with Eₜ the sum of effects for T. Since its eigenvalues lie in [0,1],

    1−det(I−Eₜ) ≥ largest eigenvalue of Eₜ ≥ tr(ρₓ Eₜ).

This one sampling rule works for every x,T. Keeping the original outcome labels and averaging the independent seed gives (1). A classical protocol embeds using orthogonal states. The construction uses the proposed quantum representation only as a competing explanation. Unbounded shared computation and a single fixed test are important. For example, two exclusive late binary requests can share a qubit encoding with both hits 0.85, using Bloch vectors (±0.7,±0.7,0). For a classical bit and a fair independent late question, the maximum is six hits out of eight. Indeed two possible decoded bit pairs can match both entries on at most two labels and at most one entry on the others. Independent mixing cannot raise that score. Applying (1) to each test separately would miss this difference.

## Peak stock and exact simulation

Define B(P)=Σᵧ maxₓ P(y|x). For exact messages K≥B. This follows from (1) on singletons, or directly from summed traces. Consider a different device. Start with an independent random stock Z on J slots, apply a permutation chosen by x, then read a fixed partition of the slots, possibly followed by a common random channel. The input need not be erased. Write

    D∞ = log₂(J max_z Pr(Z=z)),       D₁ = log₂ J − H(Z).

Then **inf D∞ = log₂ B(P)** over all such exact devices, with a minimum for rational tables. Each output has probability at most the peak input weight times its number of slots, or the sum of its decoder weights. Summing the column maxima proves necessity. For a common denominator L give output y exactly cᵧ = maxₓ L P(y|x) slots. Take the stock uniform on L of the J=Σcᵧ slots. At each x permute those L onto the first L P(y|x) slots of each block, dispatching the zero-probability remainder bijectively. This proves sufficiency. [Stock.optimal](Stock.lean) checks the preimage maps, both bijection directions, exactly which slots are occupied and minimal capacity for this count specification. The interpretation by probabilities and the arbitrary-stock lower bound are paper steps.

For real tables, partition a unit interval by a mesh of 1/L and by every row's cumulative breakpoints. Use the lengths of the resulting nonempty segments as common starting weights. A row event of probability p receives at most Lp+2+d(b−1) segments, since only d(b−1) extra breakpoints were used. Give each symbol the largest count required by any row. Initial segments fit since every row uses all segments. Add zero slots and permute as above. The peak is at most 1/L and J≤LB+b(2+d(b−1)). Let L grow. This uses the ability to supply arbitrary weights.

For all finite P an exact shared-randomness message protocol satisfies

    B ≤ K_exact ≤ ceil(2B ln(2d)) + ceil(2B ln(2b)).                 (2)

Put qᵧ=maxₓ P(y|x)/B. For each x the entries at least 1/(2b) carry mass at least 1/2, hence q-mass at least 1/(2B). A fixed list of the first stated size hits at least one of those entries for **every** x. Independent q draws miss some row with probability at most d exp(−ln(2d))=1/2. Fix such a list and a fallback f(x) in the hit set.

Share M=ceil(2B ln(2b)) further independent q proposals. Set a=1/(2B), δ=(1−a)^M≤1/(2b). Correct the row before sampling to

    Rₓ = (Pₓ − δ point(f(x))) / (1−δ).

It is a law dominated by 2Bq. Accept each proposal y with probability a Rₓ(y)/qᵧ when qᵧ>0. The first success has conditional law Rₓ, and total failure has probability δ, independent of x. In that case send the fallback index. Either index uses the combined list. This gives P exactly, including forbidden outputs. Randomness or precise real coins can be expensive. Returning the rejected proposals in the output would change the problem. For worst-label TV ε, minimize B over the compact ball of stochastic tables within ε and apply the same proof. This also gives the infimum peak cost for that ball.

### How far can the two devices differ?

Take all r-subsets of a b-symbol alphabet as labels, uniform output within the chosen subset, 1≤r≤b. B=b/r. Every list that hits all of them has size at least b−r+1. A uniformly random K-subset used as a list and a uniform hit when possible attain the best possible error

    binom(b−K,r) / binom(b,r)       (1 ≤ K ≤ b),

with zero when fewer than r symbols remain. On a miss output any listed value. Symmetry makes the good part uniform. Averaging the missed-support event over labels proves the lower bound for every random list by (1), including quantum messages. At b=2r the peak cost is one bit. A uniform stock on r of 2r slots attains that cost and D₁=1. Exact K=r+1 grows without bound. Since d=binom(2r,r), the order of the logarithm in (2) can be necessary. For fixed K the error tends to 2^(−K). A fixed positive tolerance makes a substantial difference.

This example charges statistical organization only. The apparatus must also support an alphabet of size 2r, sense the subset label and execute the required permutation. It provides no free physical realization. The [four-pair control](FOUR.md) exposes the same distinction at fixed capacity in a prepared rounded system.
