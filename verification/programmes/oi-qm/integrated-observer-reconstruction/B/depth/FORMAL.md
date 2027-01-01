# Exact meaning of the Lean inequalities

All five files belong to namespace Integrated, with the import chain Coding → Budget → Repeated → Balanced → Fresh. Only Std lies below them. These modules implement the code argument independently. They do not import the prior OrgBridge inverse, the real analysis in OIBridge.FiniteEntropy or a postulate of entropy monotonicity.

| Declaration | What is checked |
|---|---|
| mean_product, coding | Integral arithmetic–geometric mean by extracting a high and a low entry, then the weighted multiplicative log-sum inequality by replication |
| pack, observation_budget | Split rows on each completed correctness bit, count terminal slots and bound the product of all coordinate gains with positive integer row counts |
| recover, repeated | Recover equal initial stock and data words from equal final state, requests and completed correctness at the same actual prefixes, for arbitrary lists of Stage |
| clipped, balanced_gains | Zero clipped cost through chance and the equal-hit specialization |
| mean_budget, repeated_mean | One common bet gives a bound for any lower bound on the pooled mean, even when column scores differ |
| replicate_profile, fresh_normalize, fresh_scores, fresh_balanced | Cancel the word count algebraically under a specified multiplicity profile and output capacity |

## Why these are entropy statements

Let N=Σ c over enumerated launch rows with positive integral counts c. In coding, the code weights v have sum at most q. Choose a positive common multiple s of the counts. Repeat sNv/c exactly c times at each row. The mean is at most sq. Cancel s in the product bound to obtain

    N^N ∏ v^c ≤ q^N ∏ c^c.

For each coordinate use its credited hit count h. If 2h≥N, bet 2h on a completed success and 2(N−h) otherwise. Below chance bet N either way. Each pair of tickets totals 2N. A credited success is always a completed success. Their numbers may differ. Betting on the more valuable outcome at least h times gives product at least

    F(N,h) = (2h)^h [2(N−h)]^(N−h)    above chance,
             N^N                         otherwise.

A zero exponent contributes one. With m columns, summing product weights over the support uses at most (2N)^m times the number of final labels. This follows by recursively splitting the support and using injectivity at the leaves. The completed guesses need only be **calculable from the cut for each request**, using the deterministic read field. One may augment a state with coins to make this true if they really are counted.

Each stage first acquires using the current data pair. At fixed pair its take map is injective. The actual request selects the keep map, injective on the acquired state with no additional data input. The next stock can include arbitrary past internal state. Recover the last M by injectivity, hence both guesses. Use the two correctness bits to recover the original data, invert its acquisition and recurse. This is a uniqueness proof on finite words. It makes no assertion that inhabitants can run the inverse. The list of labels includes the actual request word, with distinct launches separated by initial state, messages and requests. A varying active capacity can be represented in a common state type if these maps exist on that type. The abstract uniqueCode theorem also works directly on restricted supports.

For fresh words let w be positive stock counts, W=Σw, C=2^m q with q request words, N=WC, and K final stock slots, including zero-mass positions. Arrange the launch rows by stock. Repeating the count of each stock C times is exactly the profile hypothesis. For n pairs take m=2n and all q=2ⁿ request words. Kq label slots cover every launch. fresh_scores gives literally

    W^N ∏ⱼ F(N,hⱼ) ≤ (N^m K)^N (∏ w^w)^C.

fresh_balanced replaces the product by F(N,h)^m if the total number of credited hits is at least mh. No individual minimum is assumed. These statements can be audited with integer arithmetic even at zero or perfect hit rates. For a rational mean off the grid h/N, multiply all counts by m if m>0.

**Analytical translation.** For W,K,N positive, take log₂ and divide by N. The identity log₂ F(N,h)/N = log₂ N + g(h/N) and the entropy of w/W give exactly Σg(hⱼ/N) ≤ log₂ K−H(w/W). The second version gives m g(h/N) ≤ log₂ K−H(w/W). On the physically specified independent uniform data and request words, each prefix and state precede the current request. Pair the rows differing only in that request. The per-column hit proportion therefore equals success conditional on receiving its request. This statistical interpretation uses the actual launch law. The profile equation alone does not enforce independence. Extend to real stock weights on the same finite support by rational approximation, continuity of the finite hit sums and x log x at zero. These log, interpretation and continuity steps, the open-system identity, physical realizability, equality characterization and tail argument remain analytical. No claim is made that the integer declarations verify an arbitrary physical apparatus or a quantum principle.

**Proof development record.** Initial local attempts encountered a simplification to True in the mean-product replication proof, an exponent rewrite on the wrong factor, an unavailable two-argument congruence helper and an unmatched nil case. The final proofs use direct list identities, explicit power rewrites and the empty product proof. Axiom inventories come from clean re-elaboration, never the failed attempts.
