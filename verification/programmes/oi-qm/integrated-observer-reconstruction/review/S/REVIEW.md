# Independent combined review

**Verdict.** The driven records, the conditional rejection of the single unassisted qubit, the entropy and archive bounds, and the six-setting tests survive my challenges under the detailed joint-law assumptions. Two statements need corrections. Requiring just the same local preparation permits an exact classical counterexample to the summary. The claimed optimum for the disagreement test holds for a cap on the shift. It fails for some fixed shifts. Neither defect overturns the proposed rejection of this particular qubit encoding. I found no construction of a self-supplying observer, operationally exhaustive control class, selected distribution or law of coherent composition.

## 1. High priority for the summary. The common law must include the remote answer

In synthesis/DECISION.md the phrase "a common local launch per remote setting across all local commands" is dangerous. Read as an invariant local launch distribution it is insufficient, even with an invariant distribution of the whole remote response table. The critical assumption in common/BRIDGE.md section 4 is stronger and sufficient.

Here is a prepared counterexample to the weaker reading. Write P for the ideal sign triples in BRIDGE, with x the local setting and y the remote setting. For each x use the following joint launch law and always set U=V=a in sign notation.

    L_x(r,a,b_Z,b_X) = P_xZ(r,a,b_Z) P_xX(r,a,b_X) / P(r,a)
    P(r,a) = (1 + 0.64 a)/4

This can be a prearranged correlation with x. A fixed r exists before the commands. The local script distribution is independent of x. The remote pair distribution is also independent of x since the Z conditional answer is independent of r and averaging r makes the X answer fair even given a and the Z answer. Both ordinary target tables are exact for each x. Use either launch law on the extra command. Neither the off-diagonal nor the disagreement flag ever fires. Thus both shifts and the ordinary error vanish. No instruction needs to travel between stations. What changes is the correlation between the two stations conditional on x. This is excluded by the detailed experiment.

**Correction.** Require at each y the same joint law of (r,U,V,W_y) across all three local choices, including on the extra trial. W_Z=b_Z and W_X=-r b_X in signs. Name the disagreement command by its changed contact at (-1,1,2). The change at (0,0,2) gives a different inequality. If ordinary and extra scripts are within TV u and v respectively of the stipulated common law at each y, a sufficient correction to the necessary bound is

    4 epsilon + delta + 4u + 2v >= 0.16.

Each of four win events costs at most u and each flag event at most v. Uniform observed choice frequencies and unchanging one-station marginals cannot certify these budgets.

## 2. Moderate mathematical correction to common/PRICE.md section 3

Let d be the actual absolute difference of disagreement probabilities. The stated optimum max(0,(0.16-d)/4) fails, for example at d=1. Each target answer has probability 0.18 of bit 1. At fit error epsilon the two potential answers at either y therefore disagree with probability at most 0.36+2 epsilon by the union bound. Hence d=1 costs at least 0.32.

**Minimum fix.** Define delta as an allowed upper bound on d. The stated formula and construction are then correct for all nonnegative budgets. The inequality itself holds for the observed d. The 0.20 and 0.36 examples and the proposed score are unaffected.

If an exact shift is intended, the answer for 0 <= d <= 1 with no other marginal budget is

    max(0, (0.16-d)/4, (d-0.36)/2).

The first sloping bound comes from the four wins. The second comes from the union bound above. Here are matching constructions, drawing r independently fair after transforming to W.

* Through 0.16 the paper's matched-marginal interpolation works.
* Exact X forces disagreement 0.36. In the two W bins one of the local bits must be zero, and the two probabilities of 1 each equal 0.18. At Z the two individual (answer,W) laws coincide. Interpolate within W between equal answers and maximal disagreement, giving the entire disagreement range from 0 to 0.20. This covers shifts 0.16 through 0.36.
* Above 0.36 use equal answers at Z. At X in the W=0 bin move mass (d-0.36)/2 from 00 to 01, and in W=1 move the same mass from 00 to 10. Both bins initially have 0.32 in 00. Each ordinary X law incurs exactly the indicated error, and disagreement becomes d.

## 3. Challenges withdrawn or confined to their stated scope

**Record transport and old launches.** I suspected that the two quiet slices in A were a tick early and too narrow for C. The stronger prefix_out bound gives 3|w| <= t+31, covering radius eight at both -5 and -4 before the new markers. Last uses these undriven slices correctly. It covers C's controllers. Junction.complete_cone checks the different old-code flip from quiet data. Its use after prior service also needs locality. A sparse raw six-neighbour check on the 4 by 4 by 256 ring passed 1,280 two-station cases, including both prior directions, unequal earlier bits, all five summary choices, both remote choices and both old positions. It also recovered all 64 three-frame tapes for fixed first requests. Applying the old-code probe first left only 11 correct next replies out of 32. A final probe is justified. A reusable enlarged station remains unproved.

**One common mechanism, several populations.** The uniform labelled noisy run gives unbiased U and V. The serial target has probability 0.18 for each bit 1. Those populations cannot form a single calibration sample. The same control can test each separately. The joint price requires the same pre-request responses across questions and fresh original labels for the closed specialization. A loader that delivers only the already corrupted pair changes the boundary. The moving supply already contains future words. Fixed requests in RATE avoid charging for a random request archive. These distinctions resolve my initial concern about inconsistent charges for the same record. They should remain explicit in the summary.

**Representation and alternatives.** The smallest squared bias sum for the old port is 51/50. Even after reducing all three mean hits by 1/320 it is 25603/25600. Convexity handles a label-independent shared seed. Specify labelled TV in BRIDGE section 2. Unlabelled output frequencies alone can be matched with a constant state and a different biased coin for each question. I suspected the shared-bit trit strategy could not simultaneously serve all binary questions. Enumeration of all sixteen events on all four labels gives worst TV 7/30 with the trit. The contradiction disappears because different terminal questions need no single joint recovered pair. Requiring that pair raises the optimum to 7/20. A second classical carrier or an entanglement-assisted channel changes the test.

**Separated tests.** In the X bins the difference of two positive submasses forces the off-diagonal flag. In Z the mismatches cover it. These give 0.50-0.32-0.01-0.09 = 0.08. The second bound follows from disagreement equalling twice that flag plus the difference of the one-bit rates. Mixing three explicit endpoint tables in check.py confirms both faces of BRIDGE at 121 rational pairs, including relaxing the ordinary marginal constraint. The stronger digit-4 event in PRICE directly measures disagreement. I checked 101 fixed shifts including the omitted upper branch. A fixed early sign and a common script permit at most three of four wins. Retaining a second address and selecting it later changes the event. A joint launch correlated with both commands is another classical escape even without communication.

**Decision experiments.** The conditional score bounds and the two Hoeffding sizes 51,809 and 12,953 check. The binomial upper tail at 6,346 of 8,192 for conditional ceiling 0.76 is about 0.0009248241. These calculations require the history-by-history bounds. A single averaged overlap estimate does not suffice. I would score missing events as losses even on negative-flag tasks, so a failed trial cannot win by silence. The six contexts test a joint script and contact mechanism. The ordinary optical benchmark alone supplies no extra lattice measurement or prediction for it.

**Archive and cost.** Recovery of the initial register given label and final register implies the claimed entropy charge. A duplicated mask register followed by XOR attains it abstractly. For the simulation, each mask permutes labels and the trace cap sums to K even after independent shared randomization. Testing all masses above K/4^n gives the stated lower bound. The parity-only uniform sampler attains it at K=2^n. My n=100 calculation gives 0.9999198336. The two typical-set estimates establish the strong converse and vanishing-error rate. The proposal code can number M candidates from 0 and reuse the first index on failure, so it needs no extra failure message. Independent frame masks and one recycled bit give different block costs even with identical one-use records.

## 4. Stronger classical alternative for RATE

The text prudently leaves sufficiency of the exact rate open. For the displayed independent 3/20 flips even the finite lower bound K=ceil(4^n (17/20)^n) is attainable in the abstract shared-randomness model. This is an additional paper argument, outside the author proofs.

Let D=2^n, q=17/20, r=3/17, and l=floor(K/D). Split the K message indices across the D parity strings. Each string gets l or l+1 indices, with the K mod D larger allocations chosen uniformly without replacement. Within each string assign distinct uniformly sampled first-entry words to its indices. The allocation is shared independently of the label. For any fixed input the proposed masks, obtained by XOR with the input's first entries, form a uniform subset of that size. The receiver uses the index to recover the parity string and the chosen first entries.

Order the D masks by a prescribed list and send the index of the first proposed mask in that list. Let v_j denote the resulting rank probabilities, starting at j=0. They are independent of the input and list order. I claim the prefix sums of v dominate those of the descending target mask weights w. Hence one can mix permutations of the list to obtain exactly w. To see this last step, for any linear objective sort its coefficients descending. Rearrangement bounds its value on w by the sorted dot product, and summation by parts bounds that product by the same one with v. No linear functional separates w from the convex hull of the permutations of v.

First v_0=K/D^2 >= q^n. Conditional on missing the first j positions, the next hit probability is at least l/(D-j) whenever that conditioning is possible. It suffices that for each j >= 1,

    (D-j) w_j / sum_{i>=j} w_i <= floor((1.7)^n) <= l.

Here w_j=q^n r^k for Hamming weight k >= 1. The ratio on the left increases if we remove ties at this weight until only one remains. The resulting upper bound T_k is

    (1 + sum_{h=1}^{n-k} C(n,k+h)) / (1 + sum_{h=1}^{n-k} C(n,k+h) r^h).

T_k decreases with k. Normalize the numerator counts on h to probabilities. Passing to k+1 increases mass at zero. On h >= 1 the new to old probability ratio is proportional to (n-k-h)/(k+h+1), decreasing to zero. Thus the change of probability has one crossing from positive to negative and the mean of r^h increases. Its reciprocal T_k decreases. Finally,

    T_1 = (D-n) r / ((1+r)^n - 1 - (n-1)r).

For n=1,2,3,4 this is 1, 17/10, 1445/451, 29478/5377 respectively. For n >= 5 its ratio to 1.7^n is bounded by r/(1-(1+(n-1)r)q^n), decreasing from below 0.73, while floor(1.7^n)/1.7^n exceeds 0.9. This proves the prefix comparison by multiplying the conditional miss bounds. The n=0 case has one outcome. The code checks the tail inequality through 13 and direct subset mixture misses through 8.

An independent shortcut for the exact asymptotic rate uses the rejection sampler. Put a=1/(2D q^n), M=ceil(4nD q^n) and f=(1-a)^M. For n>=1 we have f <= exp(-2n) <= (0.30)^n. Make M uniform proposals, accepting mask m with probability aD times (w(m)-f/D)/(1-f), which lies in [0,1]. On total failure use a separate uniform proposal. Each attempt succeeds with probability a. The fallback exactly restores w, using D(M+1) indices. I checked these rational laws through n=5. Both constructions allow unrestricted internal randomness and computation. Neither constructs a native detector.

## 5. Verification, hierarchy and remaining objections

I read the common sources and the relevant A-D reports, definitions and tests after verifying the author manifest and its supplied digest. I checked the cited declarations against the screened, digest-matched CellsTwo, PairFlowEquivalence and DenseInstrumentBridge sources. The hierarchy correctly leaves the state-space, operation and extension hypotheses open. One minor type clarification for MAP is that countable_not_pairFlowSourced asks for coverage up to scalar of every V whose level-one, single-outcome conjChannel V is available. Its hypothesis has no explicit unitarity guard. Its proof uses the physical rotation family.

A selected clean Lean run compiled Parity, Junction, PortBudget, SixCells, RegimeBound, Unified, RegimeGeometry and Shift. These give finite implications. The score exclusion takes matrix entry hypotheses. The flag and win lemmas take common rows and count budgets. The proof of trace domination for the block channel, statistical couplings and physical interpretation remain on paper. I stopped the optional rebuild of Renewal at my local CPU cutoff. Last, Installed and RegimeArchive received source inspection only in this review. In Installed, Junction.Archive.any_dimension assumes a scalar cap. The full author replay and the earlier library were not rerun. I found no proof of the missing manufacture, stable operational quotient or empirical setting independence.

Run `python3 -B check.py` in this review directory with assertions enabled and compare stdout with EXPECTED.txt. It uses only the standard library and imports no author routines. The sparse calculation works in raw offsets modulo eight, with all six neighbours and both previous slices. Counts and discrete laws use integer or rational arithmetic. Entropy, Hoeffding comparisons and decimal displays use floating point. The independent tests do not certify full controller searches.

**Receipt.** One nonauthor AI reviewer, combined scope only. No other review, network, external data, publication or delegation. Lean subprocess CPU measured about 42.5 seconds including the interrupted dependency. Exploratory and final numerical checks used about 6.5 seconds in total, including a final comparison. Allow 52 CPU seconds including setup and reads against the 76-second allocation. This assessment is conditional on the stated materials. The two substantive objections above require explicit disposition before relying on the summary.
