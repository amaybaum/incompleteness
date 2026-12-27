# Independent first attempt

Use only the problem and return criteria below. Do not follow references or consult any other source, conversation, person, file or previously prepared solution. Report any earlier exposure before starting. If you recognise a proposed answer or encounter other material, stop and report that fact without transmitting it to another investigator.

Begin by exploring examples and attempted counterexamples of your own choosing. Develop independent arguments for the limits of what you find. Address each question. Explain your interpretation where the wording admits alternatives. Record assumptions, derivations, unsuccessful paths, counterexamples, uncertainties and what you could not settle. Distinguish a proposed check from one actually run. State any need for later formal or computational verification without looking up prior work. If a referenced study is unavailable, state the limit. Work independently and return your complete first attempt once. Do not request comparison or feedback.

### Problem

Alice and Bob choose settings x and y in {1,…,5} and receive signs a and b. The observed marginals are fair. The mean product is −t for equal settings and +t otherwise. Use the full probabilities P(a,b | x,y) = (1 + ab Cxy)/4, where Cxy is that mean product.

Fix one classical record R before either choice. Use fresh independent uniform settings independent of R and count every trial. A setting x is certain given r if Alice’s conditional outcome for x has probability one for one sign, independent of Bob’s choice. Count these settings by K(r). For each conditional law, consider two assumptions separately.

- The two wings admit a bipartite quantum realization, which may depend on r.
- Each wing’s marginal is independent of the other wing’s choice given r. No quantum realization is required.

Conditional marginals can be biased. A memory read in a basis selected after the choice is a different resource. The observer need not know a microscopic state or access unchosen outcomes.

1. Reconstruct the local and quantum endpoints along this family. At the quantum endpoint determine the sharp maximum of P(K = 5), the possible values of K, and the sharp maximum of E[K]. Test necessity and attainability separately.
2. Can any one named setting be made certain on every trial? Separate changing the realization for each preferred setting from reading different records on one fixed source. Distinguish a guaranteed named setting from exactly one certain setting.
3. Under conditional no-signalling, determine the optimal fully predictable fraction and the best average guess rate from R and x. Include the quantum endpoint and t = 1/2. Seek a score test using only actual guesses and outcomes.
4. Compare matching and differing four-setting menus. Separate classical predictability, quantum compatibility, and extension to all five settings.
5. For #2055, state what survives finite precision, memory across trials, imperfect prediction and disturbance from reading R. Give a control for whether the same preparation and other measurement options survive. Distinguish an externally supplied decomposition from a record an embedded observer can obtain.

## Return criteria

Give a separate verdict and explicit assumptions for each claim. Supply exact constructions, checked bounds or counterexamples and a reproducible finite check. Identify reusable Lean results, any newly verified statements and the remaining proof gaps. Explain which assumptions would have to follow from OI for the result to carry physical force. A result assuming quantum conditioning cannot itself select quantum theory.
