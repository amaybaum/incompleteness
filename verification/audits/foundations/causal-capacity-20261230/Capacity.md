# A. How many states must survive until the setting is chosen?

**Goal link.** For #2136 A, identify a capacity condition that supplies an exact finite description across alternative experiments. The target is a deterministic description of the answers. No claim is made about counting all microscopic configurations.

## Breadth

Main §3.4 represents a supplied law on a finite window. FINCAP-MIN T4 and T6a distinguish one law from a family of initial conditions. A different question arises when the setting is chosen *after* preparation. A device can return one bit yet need many possible internal states to answer whichever question is asked. The decisive issue is whether the observer can combine questions on the same preparation.

## Depth

**A1. Try one record. Negative.** Prepare a natural number n. A setting q asks whether q equals n. Under one fixed setting the answer can distinguish at most two messages. Two suffice. Yet every pair of preparations has different answers at some setting. If the preparation has to pass through a common deterministic encoder before the setting arrives, that encoder must distinguish every n. See `unbounded` in `Capacity.lean`. Neither a hidden copy available downstream nor a setting-dependent encoder is allowed. This mathematical device assumes exact comparison. Its physical realizability is open.

**A2. Combine tests. Positive, conditional.** Let X be any set of preparations, Q any set of binary queries and r(x,q) the deterministic answer. A list of settings must be executable with all answers equal to the answers on the original preparation. The whole answer list counts as the record. For an integer k ≥ 1, the following are equivalent.

1. The answers factor through a common encoder into at most k states, with an output rule depending only on the encoded state and the setting.
2. No list of at most k queries gives k+1 distinct answer lists on k+1 preparations.

The forward implication follows by counting encoder states. Conversely, if no encoder exists, greedily select k+1 preparations with distinct full answer profiles. If selection stops earlier, encode by the representative with the same profile. To separate k+1 profiles, first separate the last k with at most k−1 queries by induction. The first profile can now coincide with at most one other record. Append one query that separates this pair if needed. One fixed list works, with no feedback. The list can depend on the candidate preparations, never on which one was chosen. Lean checks `separate` and both directions of `criterion`. Existence uses classical choice and gives no effective search guarantee.

**A3. Shorter or adaptive tests. Sharp.** Take the all-zero word and k words of length k containing a single one, with only individual bit reads available. Every successful adaptive decision tree must inspect all k positions on its all-zero path. An untested position gives exactly the same path for its singleton word. Lean checks this lower bound in `sharp`. Reading every position attains it. At k = 3, for instance, four profiles are present but no two probes can identify all four. This example shows why a uniform bound for every *single* query cannot replace the hypothesis in A2.

**A4. Future operations. Conditional paper corollary.** In a deterministic controlled system take X closed under each allowed action, with a common action menu and a binary readout. Let queries be all finite action words, including the empty word, each followed by a readout. If A2's bound holds for these answer lists, equality of full profiles defines at most k classes. Equal profiles remain equal after any common action because prefixing that action to any word gives another query. Thus the classes carry well-defined transitions and the empty word supplies the output. Conversely a k-state machine gives such a summary. The number k bounds the number of words compared, not their duration. Testing several counterfactual words on a physical device requires exact reuse, copies or an equivalent joint protocol. A return to the same visible reading need not restore the profile.

## Further checks and scope

- **Access.** If one query destroys the preparation, A1 still works and A2's answer lists may be impossible. If only the last output survives, the lists need not be available as retained records either.
- **Dynamics.** A finite set of continuation classes can merge under an update. The criterion supplies no inverse, invariant counting law or return of all classes.
- **Probability.** The argument concerns exact deterministic answers. A continuum of Bernoulli biases can be represented by different mixtures of the same two deterministic outputs. Counting distinct probability profiles as distinct deterministic states would fail.

The result constrains a recovery claim by isolating the joint access assumption and its sharp depth. It leaves the finite-horizon law equivalence intact. A universal bound on physically retained records supplies the premise only when the relevant lists really can be jointly produced and retained within that bound.
