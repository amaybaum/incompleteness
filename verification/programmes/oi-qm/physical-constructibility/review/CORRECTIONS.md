# Corrections and stronger tests after independent opposition

These dispositions take precedence over the original texts at 6ab1478e39eb73f64344e8cd702e7e1cddda0ae0. The original packet is preserved. Goal link #2164 and #1973 M1–M4. Check whether the same physical stock suffices for an operational state and an actuator.

## 1. A preparation balance, including correlated observers

R1 supplied a stronger argument during opposition. The following derivation explains the extension, which also gives a way to test the accounting. All spaces are finite binary spaces. Keep the whole outside of the source, even the old equipment, clocks and waste. Allow arbitrary probabilities on actual joint initial states $(S,E)$. At the comparison cut assume

1. One affine evolution preserving the alternating pairing on the complete field, with the same source and apparatus slots before and after.
2. On **each start of positive mass** the final source is $P(S)$ for a common affine pairing-preserving passive map P. Restoring just its distribution is insufficient.

Write Z for the final exterior, n for its number of sites. For an exterior variable D write $V_D$ for the difference space of its marginal affine hull. Let $\rho_D$ be the binary rank of the alternating form restricted to that space. Define

$$
c_D=n+\rho_D/2=\dim V_D+k(V_D),\qquad
b(D)=c_D-H(D).
$$

Here H is Shannon entropy in bits. The second equality follows by removing the radical as in [Capacity](../receiver/CAPACITY.md). In the uniform affine case b is exactly the number of paired constraints. In general it includes bias within the hull. This is a defined information measure. It does not assign an energy, a probability of formation or a physical price to a bit.

**Exact balance.**

$$
c_E=c_Z,\qquad
b(E)-b(Z)=I(S;Z)-I(S;E).
$$

Pick one allowed joint start and form differences to it from every other one. Form a matrix of the binary pairings of all these differences in the apparatus alone. Computing the matrix after evolution gives exactly the same entries. Indeed the whole pairing is invariant and the source contributes the same pairing on both sides, so it cancels. These possibly dependent lists span $V_E$ and $V_Z$ respectively. The matrix of a bilinear form on a spanning list has the same rank as its matrix on a basis. The list has a basis sublist giving a lower bound, and expansion through the basis gives the reverse inequality. Thus the two ranks agree even when the two dimensions differ. No passivity assumption on unrealized combinations of source and apparatus is needed here.

For fixed S the map from possible E to Z is injective. Otherwise two joint starts have the same entire output. Hence $H(Z\mid S)=H(E\mid S)$. Subtraction gives the claimed balance. The entropy part alone works for any injective evolution with final source fixed by the original source. The sharper allowance $c_E$ uses the conserved pairing. Counting all $2n$ binary slots would miss the effect of unpaired constraints.

Consequently $I(S;Z)\le b(E)+I(S;E)$. A previously correlated copy must be paid for in the second term. The decrease of b can be negative when old information becomes less accessible. A zero paired count by itself does not imply zero b. As R2 checked, put one source vertex next to one apparatus vertex whose current is zero and previous bit has probability 1/4 of being one, independently of a fair source current. At one tick the source matches its isolated evolution. The new exterior current is the original source current flipped with probability 1/4. The apparatus has k = 0 yet spends $1-h_2(1/4)$ bits of bias and exports the same mutual information. With independent uniform affine stock and uniform affine source, the exterior is uniform on its affine support and the distinction count of [Capacity](../receiver/CAPACITY.md) satisfies $r=k(V_E)-k(V_Z)$. If the entire preparation has b = 0 (uniform on an unpaired affine support), closed evolution, taking a subsystem and adjoining independent stocks also having b = 0 cannot make a product-ready transparent copier with a positive information gain. This statement includes any reused material in the account. It does not rule out new access to the source, pre-existing correlation, external sorting or nontransparent measurements.

**Peak bound on actual support.** Since $\dim V_Z\le c_Z=c_E$, there are at most $2^{c_E}$ exterior words. For m independent fair target coordinates uniform conditional on the other source coordinates, fix those others and the independent decoder seed. For each exterior word and prescribed error there is at most one target and hence one equipment word. The error probability is at most $2^{c_E-m}\max_{e,s}\Pr(E=e\mid S=s)$. The entropy bound follows with $c_E-H(E\mid S)$ by the same accounting. This weakens the sufficient product-passivity condition for these two inequalities in [Supply](../synthesis/SUPPLY.md). The exact uniform coset classification still uses independent uniform variations. Neither a change of apparatus with the request nor an omitted reference is licensed.

[Correlation.lean](Correlation.lean) checks equality of the two matrices for a reciprocal binary graph under the stated source agreement on the generators. Use disjoint source and exterior lists containing the whole field once and the graph on the source alone as passive dynamics. The actual choices of generators, extension to general maps, rank argument, information identities and probability interpretation are paper proofs. For the original [Paid](../synthesis/Paid.lean) application on the product, first fix nuisance coordinates and seed, use all target words for the type I and one representative per exterior coset within that fibre for the list i. Translate a reference launch to zero, absorb the resulting offset into the decoder and use integer counts on a common denominator. That formal argument does not claim the stronger correlated result.

## 2. Choosing a response with biased equipment

[Selection](../synthesis/SELECT.md) incorrectly suggested that an output insensitive to **all** data on one request could still follow data on the other. A common row precludes that. The correct example is a reply ignoring Y on both requests, yet perfect for X. A common additive late input acts on one **fixed slot** at one fixed time. An outside reader choosing between the previous and current slots at one address is already a different device. In C's preloaded example a signal is delayed from launch. Use the explicitly added post-cut input of [Return](../synthesis/RETURN.md) for the strict late test. A preloaded request cannot be independent of equipment that includes its own generator.

R3 challenged the uniform-cube hypothesis for multiple signals. A shorter proof covers arbitrary paired weights. Suppose every successful trial has an actual binary effect that fires there and vanishes on every success with the opposite answer. Every such effect must have the **same change under a fixed Y toggle at every base state**, though different effects may have different changes. Affine effects of the graph satisfy this. Within each request divide trials into equal-weight pairs differing by this toggle. On request X it preserves the correct answer. On request Y it reverses the correct answer.

If X succeeded above half, it would succeed on both members of some pair, with the same label a. Likewise if Y succeeded above half it would succeed on another entire pair with opposite labels. Take the witness for the member of that second pair labelled differently from a. It is zero on both members of the first pair and one on just one member of the second. Its changes disagree. This contradiction requires no uniform distribution across the pairs and no guarantee of a reply on failure.

[Pairs.lean](Pairs.lean) proves the count for arbitrary lists with multiplicities using C's graph Effect and Evidence definitions. Replication gives rational weights, and for real paired weights the double-success argument applies directly. The fair Y toggle is available for arbitrary independent biased apparatus. Data-conditioned selection that destroys the pairs, context-dependent gates and schemes with no exclusive physical witness are outside this proof. This extends an outer bound, without filling its two strips.

## 3. When omitted history matters

In [Bridge](../synthesis/BRIDGE.md), “arbitrarily distributed inside the observed cells” applies only to histories implementing the **same reply kernel**. Physically, for the stated use this means the common fixed layout, command phase, blank J, actual comparison and response equations, including both consumer offsets. For the assessment at tick 6 define $e_C=q_{C+,8}(0)+p_{C+,7}(0)$ and similarly $e_H$ using binary sums. These denote load values defined at launch. The tick-7 outputs are

$$
C=U+V+e_C,\qquad H=L(U,V)+j+e_H.
$$

Thus freeing one tail offset while leaving everything else ready can preserve the recorded pair but change the next reply. With both offsets free, the smallest pointwise repair for this menu needs exactly two more binary distinctions. Four different replies occur at fixed U,V and j. Retaining the two offsets suffices. With only one uncertain offset the minimum is one. At the level of distributions use their **joint** table with the pair and surviving references, together with the phase. These are mathematical repairs. The existing material does not implement a free auxiliary reader.

[errors.py](errors.py) varies only the two positive depth-eight currents on otherwise blank equipment. It checks 4 layouts, 4 tail settings, both delayed commands and all 8,192 launches by bit planes. All 262,144 cases leave the source intact through tick 7, preserve U,V and give the four claimed offsets. This is an attack on widening the domain of the imported theorem. The original load sets both errors to zero. Extra sampling over several ticks can instead reveal a **new** influence from the ring, even when the full exterior law agreed at the old cut. A command branch in the proved menu does not read such a history.

## 4. Costs and chronology

In [Return](../synthesis/RETURN.md) “19 rows of the maximal solution-space basis” should read “19 independent equations spanning the constraint space K”. The maximal equipment solution space is their 111-dimensional kernel in 130 slots. On the baseline load, A, B and the ring follow their intended trajectories through tick 6. A difference present at a consumer entrance at 6 can first affect B at 7, then site 9 at 9. A conjugate impulse in the rank test is a mathematical diagnostic, independent of actual signal arrival. A physically supplied offset reaches the current in [Waves](../receiver/WAVES.md). No loading process has been demonstrated. In A §5 the $382+k$ checks are on the equipment, $393+k$ including launch preparation. The finite stock, timing marker and wiring are additional inputs in every such positive construction.

**Check history.** The first proof of same_response did not unfold a locally supplied linearity proof. Using the two explicit rewrites fixed it. An initial exportGram proof used an unavailable two-argument congruence lemma. Rewriting the individual components fixed it. Only the corrected files and the zero-exit inventories count. No physical premise was relaxed.

## 5. Two useful adversarial controls

- The zero paired cost for equal twins in [Capacity](../receiver/CAPACITY.md) assumes **only** the twin equalities, with the common two-slot states of distinct pairs independently uniform. If all four sites share a single uniform two-slot state, the variation space and its radical have dimension two in eight ambient bits. Then k is two. Fair single-site marginals alone do not price the joint stock.
- In C's instrument the sensor oy with m = 1 at tick 3 can already hold X in the previous slot and $Y+j+1$ in the current slot. Choosing the slot by an external decision defeats a fixed-address-only reading of the claim. On the 77-site installation a tester additionally able to take an A-path entrance reading at 7 jointly with the next site's current and entrance previous slot at 6 can subtract the latter two. Equal B loads cancel, exposing site 8 at tick 6. Its dependence on the initially free previous bit at site 7 defeats equivalence of the two histories in that larger schedule. Neither counterexample installs a conditional gate or a history reader.
