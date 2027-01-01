# B · How much of a substitution must work?

**Problem from #2157.** Give a sufficient operational test for a replacement strategy in a binary two-setting experiment. This is a self-contained implication. Applying it to a specific exclusion argument requires an actual two-answer implementation satisfying the hypotheses below. No inference about undisclosed constructions or independent work is needed.

## What must be physically comparable

Call the local settings x=0,1 and remote settings y=0,1. For the target experiment let Cₓᵧ be the expectation of the product of two ±1 answers. For each y, suppose one physical replacement procedure produces three answers U,V,W on a common trial, with U and V retained together on the local side and W the remote response. Its (U,W) and (V,W) marginals match the corresponding target pair laws up to TV errors ε₀ᵧ and ε₁ᵧ. Joint references can be retained in these comparisons. Their projection still gives the required errors. Use the same local protocol at the two y values. Account for choices, losses and conditioning. An abstract coupling constructed after seeing y does not establish availability.

Let rᵧ=P(U=V|y). The local record must support a real comparison before treating r₀−r₁ as a usable signalling bias. If y is independently set, the apparatus protocol does not otherwise change and this comparison is accessible, operational silence at tolerance σ implies |r₀−r₁|≤σ. With measurement dependence or selection by survival the same difference could be statistical selection. This condition on the replacement protocol is stronger than silence of the original single-answer table.

For +++− CHSH, the two replacement products at y=0 sum to (U+V)W ≤ 2·1[U=V], and their difference at y=1 obeys (U−V)W ≤ 2·1[U≠V]. Negating W gives the other direction. Each bounded product expectation changes by at most twice its TV error. Consequently

    |C₀₀+C₁₀+C₀₁−C₁₁| ≤ 2 + 2|r₀−r₁| + 2 Σεₓᵧ.

Only the relevant four wins need one-sided control for an oriented inequality. Parity.lean proves the oriented integer win-count core for equal denominators, including error terms. The real expectation argument and all physical hypotheses are analytical. For a CHSH value 2√2, silence of the replacement comparison forces a total pair-law error of at least √2−1. Four equal error allowances must reach (√2−1)/4 ≈ 0.10355. With parity-readout error probabilities δ₀,δ₁ add δ₀+δ₁ to σ. Perfect microscopic knowledge is unnecessary for this test. Conversely a known blank does not implement the required substitutions, reference laws and joint readout.

## Sharp statistical converse

Suppose the original table is nonsignalling with consistent one-party marginals, and first require exact pair laws. The complete range of agreement probabilities for *mathematical* triples at fixed y is the closed interval

    Lᵧ = max(|a₀+a₁|, |C₀ᵧ+C₁ᵧ|)/2,
    Hᵧ = 1−max(|a₀−a₁|, |C₀ᵧ−C₁ᵧ|)/2,

with aₓ the local means. In each remote bin of mass b and local-plus submasses u,v, the ++ submass ranges from max(0,u+v−b) to min(u,v). Agreement therefore ranges from |u+v−b| to b−|u−v|. Sum over both bins. Substituting the means uses |x+y|+|x−y|=2 max(|x|,|y|). All intermediate values are attained by mixing. No remote bin of zero mass needs division.

The minimum |r₀−r₁| is max(0,L₀−H₁,L₁−H₀). In each cross difference the terms involving a local mean sum or difference cannot contribute positively, since they are common to both settings and each interval is nonempty. Thus the minimum equals

    max(0,Smax−2)/2,
    Smax = max( |C₀₀+C₁₀|+|C₀₁−C₁₁|,
                |C₀₁+C₁₁|+|C₀₀−C₁₀| ).

If the intervals overlap, matching parity and both local marginals matches the entire local pair distribution. Glue the two remote answers conditionally independently given that pair to get a joint distribution of all four. The converse follows by taking marginals. This is the binary joint-distribution problem familiar from Fine (1982), *Hidden Variables, Joint Probability, and the Bell Inequalities*. The interval distance quantifies the obstruction for the specified bridge. No novelty claim. For a perfect parity box with independent settings and uniform marginals, r₀=1 and r₁=0, although neither individual local answer signals. It defeats an inference from single-answer silence. A device could instead produce visible independent local answers while keeping their parity physically unreadable. That removes the causal application of the parity test if joint access really is impossible.

parity.py ranges over all nonnegative integer binary tables at each declared common denominator with common one-party marginals. It enumerates the feasible ++ subcells per remote bin, checks the interval extrema and compares both formulas on every pair of contexts. Continuous interpolation is analytical. The grids overlap. At denominator 8 there are 174,305 labelled tables and 16,664 positive gaps.

## Physical replacement distance and closure

For two possible preparations including all surviving reference information, take the supremum of output TV over the union of physically realizable tests through the stated deadline, including any equipment that can be built, shared, recycled or programmed before it. Increasing those families monotonically increases the distance. If a substitution is ε-close on this family, any realizable continuation including use with a reference is within ε, since appending that continuation yields another test in the same family. For sequential substitutions sum the intermediate errors by the triangle inequality. This requires coverage of every hybrid launch or an independently justified uniform bound on its possible continuations. A single-use marginal calibration cannot support that step. Conditional output on a herald of probability at least s in both laws differs by at most min(1,ε/s) for joint TV ε. To see this use the common mass inside the herald, at least max(P(H),Q(H))−ε, divided by the larger herald probability.

For a bit invisible to all permitted tests, even an unknown replacement has zero cost if every joint future law is unchanged. Conversely take a passive stored copy R and a replacement independent of it. An original fair bit equal to R and its fresh substitute have identical marginals. A single comparison gives error 1/2. With k independently correlated copies of the **experiment**, agreement on every pair gives distance at least 1−2^(−k). Replaying one unchanged hidden pair k times need not help at all. The physical production of independent resources and of the comparator decides which example applies.
