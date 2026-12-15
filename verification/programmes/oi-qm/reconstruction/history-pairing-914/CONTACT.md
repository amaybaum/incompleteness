# What the first contact changes

**Goal link (§A.47).** As an embedded observer changes through its own observations, what necessary restrictions govern which distinctions it can acquire, retain, combine and use together in subsequent physical actions?

**Decision.** Even the complete two-contact binary transcript law in every prescribed procedure does not force the proposed cross-context products. Which address the first request consumes can matter when the next token asks for a different pairing. A second lookup restores these product identities if the switched tests pass, at the price of allowing reuse. This is a statement about the particular way of constructing history vectors in [the plan](PLAN.md).

## What must transfer

Work within each positive-weight guess sector on the common finite starts. Use first-wing order in either orientation. Write e and d for conflicting leaves, with opposite first signs and particular second answers. The second setting is a function of the first sign. Let C denote each leaf's count under its respective **fixed** request and D its count in the actual switched procedure. The C variables use the same initial state and the matching for each particular fixed setting pair. In Bob's order, using the inverse permutation preserves fixed paired counts.

Let H_e indicate that the first actual contact is e, and set Δ_e = C_e − D_e. Define H_d and Δ_d likewise. Only the second contact can differ, because the first partner is selected from the actual first request in both procedures. On every start,

    C_e C_d − D_e D_d = H_e Δ_d + H_d Δ_e .

To see this, allow the second token to perform its own address lookup for slot 2. Each leaf now uses its fixed pairing whenever its sign occurs. A product between opposite leaves can arise only with one hit at each contact. Expand that product in each procedure, preserving the same first hit. [Pairing.lean](Pairing.lean) checks second_lookup, split_fixed and split_contacts with arbitrary local response words and both permutations.

Thus when the measured switched products pass, **the expectation of the right side must vanish and this suffices for transfer**. Matched means give E[Δ_e] = E[Δ_d] = 0. The remaining condition is on their covariances with the opposite first hit. Matching the means cannot justify that cancellation.

For a given switch even one entry tests the entire two-by-two discrepancy matrix indexed by the second answers, assuming all means match. Summing over the opposite second answer gives the expectation of Δ_e times the number of opposite first signs. A nonzero Δ_e requires a change of partner, hence opposite first signs and exactly one opposite occurrence. The sum is E[Δ_e] = 0. The other margins vanish for the same reason. A zero entry then forces all four zeros. This reduction concerns one given switch. It cannot replace tests of the other setting pairs.

## A counterexample on sixteen starts per sector

Use an independent fair block guess and the same conditional law in both sectors. At the two addresses on each wing prepare four independent fair bits U₁,U₂,V₁,V₂. Alice returns U_i at address i for every one of her settings. Bob returns V_j at address j for every one of his. Keep each answer's physical setting and timestamp. The two marks on a wing are distinct physical opportunities even when their values agree.

For the joint operation P, transpose Bob's two addresses relative to Alice's precisely when **one** of the following is true.

* Alice's setting is fresh.
* Bob's setting is old 1.

Otherwise use identity. This is one precommit rule on actual requests. Its inverse uses the same exchange bit. In either order the first read consumes the addressed partner. The second read uses the remaining partner at the newly delivered setting. No future token or unused response is an input. In S, identity gives a local comparison with the same visible laws. A second local control lets each wing swap when its own predicate is true. Its relative fixed pairing agrees with P at the count level. Alice's canonical chronology and joint address access in P still require a separate physical justification.

In first-wing notation let r,s be the exchange bits requested on negative, positive signs, respectively. This covers constants, every OldA program, both BLink orientations and both answer polarities. The same argument applies with the wings reversed because the preparation is symmetric. Conditional on the first wing's two signs the other wing's answers are its two independent bits in a definite order. Each ordered pair of binary pairs therefore occurs once among sixteen starts. Each leaf has single-contact mass 1/4. In either slot the actual request is attached to its sign. No conditioning on the delivered request is needed.

| Test | Sum over 16 equally weighted starts | Required sum |
|---|---:|---:|
| Count of any leaf | 8 | 8 |
| Squared count of a leaf | 10 | 10 |
| Two distinct leaves in one procedure | 2 | 2 |
| Opposite first signs across fixed requests with r = s | 2 | 2 |
| Opposite first signs across fixed requests with r ≠ s and equal second answers | 4 | 2 |
| Opposite first signs across fixed requests with r ≠ s and unequal second answers | 0 | 2 |

For r ≠ s the two fixed requests pair the opposite first signs with the **same** second-wing address whenever both signs occur. Equal second answers then cost one bit and unequal answers are impossible. The actual switch always uses both addresses. The Lean checks each_transcript, first_moment, second_moment and cross_fixed cover all r,s and leaves. The mapping to settings is analytical.

* **OldA.** For any old Alice setting take Bob 0 on a negative answer and 1 on a positive answer. The two permutations differ. In general the failure occurs exactly when one old Bob request is 1.
* **BLink.** Start with Bob fresh. The request for any old Alice setting and the request for Alice fresh use opposite permutations. Reversing which sign chooses the old setting leaves the failure intact.

All cells in this example have equal mass. This is an uncalibrated counterexample to the general implication. The [fair benchmark](BENCHMARK.md) is a different, separately tested question.

## Removal, timing and actual access

Use [the common delivery and service schedule](BENCHMARK.md#delivery-records-and-attribution) and [F3's register rules](https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/history-origin-914/F3.md#L18). The first contact fixes its reply and consumed flag before the second token. A second lookup instead reads the permutation again at contact two and uses its **second** partner. It neither overwrites the first reply nor retroactively changes which address it used. If the bits differ, opposite first signs produce one repeated and one unused address on exactly half the starts (marked_repeats). Repeats have to be charged and marked, even when the answers coincide. With the extra lookup the path products always transfer, so the last two failed rows become failed switched products. The single-use arm and the lookup arm agree pointwise if the two actual exchange bits agree (stable_address). No repeated address is credited as a fresh capture.

For an intervention in the OldA example, take first signs positive then negative and opposite Bob bits. Timely delivery of 1 then 0 uses Bob addresses 2 then 1. A sham preserves the replies. Replacing the first token by 0, blocking it, or delaying it past the gate (fallback 2) gives addresses 1 then 2. Each reply reverses. A timely replacement by 2 and fallback 2 have different delivery statuses. For Bob first with a positive sign requesting fresh Alice, fallback 2 similarly removes the transposition. Substituting only the **second** request cannot move the committed address. In single use it cannot change this example's second answer at the remaining address either, because that bit is setting independent. The stored actual setting and the prescription test can still change. This distinguishes use of a token by the actuator from effects on the answer.

Charge a latch and consumption register for each read, the ordered token and return, the status, logs, late window, selector access and clock slots equally across controls. After both commitments the continuing recipient has two service slots per contact. It may stop, read the first sign, or test its prescription against the delivered setting, including a comparison chosen from the first service's answer. The additional address read costs the same in both arms. Under the second lookup it can expose a repeated address even if both replies agree. With only local totals the relative pairing is unavailable. A late token stays in the audit. Keep all opportunities, every missed, stale, duplicated or invalid response, the recipient's state and the remaining credits. The ideal map has no faults. No positive fault mass or uncharged helper can be used to recover an ideal match. Only genuinely matched prefixes support the service comparison. A changed second request need not have any single fixed-program counterpart for the whole log.

In P the public binary laws cannot signal. With Bob's setting fixed, his first physical address in the Alice-indexed fixed comparison flips if Alice changes from old to fresh. With Alice's setting fixed her addresses remain in canonical order. A paid address read or access to a joint helper log can reveal more than the binary output. Reversing order changes the role of the first wing. S has no remote input through commitment. The ordered arms pay for communication and later comparison, which can itself reveal settings. None of these comparisons derives a native simultaneous operation.

## Consequence for a history description

In a sector of mass w take the candidate vector for e to be √w times the pair consisting of q_e and (C_e − 2q_e)/√2 in the space of real functions on the starts with their conditional expectation inner product, with zero-weight directions removed. Use a zero space for a null sector. The inner product with d is

    w ( E[C_e C_d]/2 − q_e q_d ).

Thus within-context moments give the prescribed squared lengths and within-context orthogonality. Each fixed procedure uses every address once, so the total and the two single-wing sums agree across remote choices. This permits [the signed additive extension](https://github.com/amaybaum/incompleteness/blob/dc23da1e1cc60331c635f98effdfec77c8f9fdd0/verification/programmes/oi-qm/reconstruction/history-origin-914/Bound.lean#L262) using positive intersections and singles, with negative cells given by subtraction. The remaining cross products above are +w/16 or −w/16 when the bits differ. The transfer fails before the reduced theorem can be invoked through this construction.

There is no obstruction to representing the uniform **single-contact** probabilities by ordinary assignments with a common fair sign on each wing, independent between wings. That example already has orthogonal indicator events for incompatible outcomes. The failure concerns the particular count representation and its physical identification across interventions. No quantum amplitude, measurement law or impossibility for every representation follows.
