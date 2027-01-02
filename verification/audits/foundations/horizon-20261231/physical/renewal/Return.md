# What can a bounded detector permanently repair?

Goal link to #2141 and #1973 M1–M4. Here the whole lattice can be infinite. Only the **deviations from zero on the two starting slices** must fit inside a specified finite cube. This is a condition on the experiment and its surroundings. It does not reinstate global finiteness.

## Exact return from finite support

1. In the binary six-neighbour rounded dynamics every site outside the cube has at most one neighbour inside it. A sum of zero or one rounds to zero. The old exterior value is zero, so the exterior stays blank. This holds for every possible pair of binary configurations inside the cube.
2. Given the new pair, the first slice is the previous current slice. Use its neighbour sums to toggle the second slice again. This recovers the previous older slice exactly. The dynamics on the confined pairs is one-to-one.
3. For V sites there are at most 4^V two-slice assignments. Sample the orbit at any fixed positive integer stride d. Within 4^V strides a state must have returned to the initial state. Indeed there is a repetition among 4^V+1 samples and injectivity cancels the common prefix.
4. For J specified starts there is a **common** return time at most (4^V)^J. First take a common period for all but the last. Use that period as the stride for the remaining start. This elementary bound is intentionally loose.

[Return.lean](Return.lean) checks confinement, inversion, a base-four code for a list covering the cube, return at a chosen stride, common return of a finite family and the state-count inequality. It uses the finite counting lemma in [Access.lean](../Access.lean). Enumerating each cube site once gives the V used here. The applications below are deductions on paper.

## Repetition despite a fault, and its limit

Consider the [single-fault experiment](Maintain.md) with everything outside radius three set to zero. Take the finite list of both clean starts and every permitted damaged start in that cube, including the choices of both values at one damaged spatial site. They fit in V=343 sites. They have a common return time. Consequently the correct pointer and action occur again at ticks 2 and 3 after every such common return, even for a damaged launch. The input being measured is the original encoded bit. Other dates may have arbitrary activity. The bound gives neither a practical delay nor a clock or gate selecting only those dates.

This same theorem limits repair. If a finite disturbance changes a detector cell on either slice, the disturbed and undisturbed starts recur together, so that discrepancy on that cell recurs at arbitrarily late dates. A finite-support detector cannot eventually match the undamaged pair at that site at **every** subsequent date. If a fault directly spoils an action at a particular phase, take that phase as the starting pair and the nominal cycle length as stride. The erroneous action then recurs at that phase. This leaves room for correct functional outputs despite a persistent internal fault, or for repair by an open apparatus exporting the disturbance beyond any fixed region.

Confinement uses a zero exterior. A finite vacant shell surrounded by arbitrary active data can have corners with several incoming neighbours. Neither confinement nor an infinite supply of blank space has been established for general OI preparations. The result is specific to the binary rule. No bound on our actual universe follows from this example alone.

## Counting independent physical uses

A closed deterministic experiment able to realize all m-bit sequences of distinct scheduled physical actions requires at least 2^m starting alternatives. Two words differing at some slot must induce different target states there. No observer has to keep the complete word. If only B binary coordinates can vary, m ≤ B. In the cube, 2^m ≤ 4^V and m ≤ 2V. Constant equipment and other constraints can lower that count further. For m fixed, a regular cyclic repetition of a single pattern consumes no additional independent start bits.

If every word must also survive arbitrary replacement of both slots at any one of V sites, the distinct fault sets around the chosen starts must be disjoint. Each contains the clean pair and three alternatives per site. Hence 2^m(1+3V) ≤ 4^V. This packing argument assumes all replacements are allowed and the apparatus must still perform every specified action correctly. It counts programmed alternatives, without inferring thermodynamic costs or a Shannon entropy rate. Only the basic injective count is formalized. Incoming material or later freely chosen settings carrying new data must be accounted for separately.
