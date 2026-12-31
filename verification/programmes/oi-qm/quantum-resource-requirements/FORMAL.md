# What the Lean kernel checks

Run `bash replay.sh` from this directory. Each standalone source imports only Std. Use Lean 4.33.0, one thread and warnings as errors. [INVENTORY.tsv](INVENTORY.tsv) lists explicit program declarations with line numbers. The [axiom inventory](AXIOMS.txt) records the reports of `#print axioms` on every explicit theorem. The union consists of propext, Classical.choice and Quot.sound. No project axiom, data oracle, numerical solver or unproved declaration is admitted. Earlier failed local trials in the private archive are excluded. Scientific applicability is a separate obligation for every module.

## Exact communication

[Screen.lean](Screen.lean) proves the finite deterministic feasibility theorem `Screen.iff_basis` for binary XOR displacement queries. There are 2^|V| distinct assignments, all vertices are listed, no query is zero, and any one valid labelled edge with fixed parity per message and query is sufficient. The protocol definition bounds the message alphabet by 2^a, not the lengths of its arbitrary symbol names. The equivalent covering list includes the origin for free and at most a other entries. The separate symmetric-label theorem `exact_limit` proves 2m≤a(a+1) for m distinct queries. This covers exact feasibility on a finite full domain. The proof that a common random translate reproduces the entire answer law, conditioning on independent tapes and the limiting entropy formulation remain paper arguments.

## Imperfect communication

[Finite.lean](Finite.lean) proves `FinitePrice.capacity`. This uses a nonnegative integer score after shifting and scaling. A multiplicatively closed family of signed atoms obeys a bound on excess sums under two lists. A score for each message is a sum of s atoms. The theorem transfers its moments to the first list, and bounds an encoder choosing any listed message as a function of each input. Lists permit weights by repetition. See [SEED](SEED.md) for the matching substitution and the paper proof of the remaining prior, moment and numerical premises. The conclusion is a necessary alphabet size under a moment bound. Entropy and all quantum readout estimates are separate.

## Precision and adaptation

[Precision.lean](Precision.lean) works over a linearly ordered commutative ring with Lean's Grind interfaces. Interpret x as initial aggregate root fidelity, y²=1−x², c=1−s/2, z²=1−c². The formal argument applies for z>0, all these coordinates nonnegative. For every classical history take t,u with t²+u²=1 in the same quadrant and f the outgoing root fidelity. The premise `envelope` is precisely the homogeneous scalar support inequality from [B §2](B/FIRST.md), equation (5). For scale r>0 and variable l≥rt, substitute (l/r+t)/2 into (5) and multiply by r. At r=0 the inequality is immediate since c≤1. The formal statement takes every such scalar inequality as a hypothesis, derived in the paper from Kraus operators and a rank reduction.

`Precision.aggregate` derives both the curved lower bound cx−zy for x≤c and the line 2cx−1, including **finite history averaging** with arbitrary nonnegative weights summing to at most one and x equal to the weighted input. It proves a supporting line for the curved part across the join rather than assuming convexity. In B the weights are square roots of the two history probabilities multiplied together. At zero loss the identity case is separate. Clipping at zero uses nonnegativity of fidelity. Iterating the one-step result, the quantum interface, the trace distance conclusion and attainability remain paper results. Every input to a calibrated call must be in its calibrated domain on both paths.

## A real three-level system and larger dimensions

[Return.lean](Return.lean) checks the ordered-ring obstruction `ReturnGap.error_floor` in the [real-system test](RETURN.md). The input consists of inequalities, not matrix maps. In the proof by contradiction take ε≤1/20. Set i=√ε, j=√(2ε), y=‖T(XZ)‖, s=g(X²), b=g(ZX²Z), and use a,q from the paper. Use u,v,w for the three absolute summands in the split of g(Z). Their squared bounds, the ordering of the moments and the small-norm estimates imply 1<20ε. Lean uses rational separating inequalities in place of angles. Matrix positivity, the scalar Cauchy reductions, finite tomography and statistical interpretation remain paper arguments.

### Matched-setting follow-on

[Trials.lean](Trials.lean) checks a separate scalar consequence from the [matched-setting analysis](review/return/MOMENTS.md). In the regime where t and u are the mean failures at depths one and two, put x=√(2t(1−q)). The input bounds are q≤2t, x²≤2t and 2(1−2u)²−1≤2x+q. The latter follows from the paper's correlation argument directly, or from its displayed inequality for u≤1/2. For larger u the desired conclusions are already immediate under their respective hypotheses. The one-depth argument supplies u≤(3+2√2)t≤6t. The checked conclusions are t>1/70 with that extra input, and t+u>1/12 without it. Completion of the qubit block matrix, physical interpretation of the correlations and error-rate calculations are paper steps.

## Testing a physical split

[Groups.lean](Groups.lean) proves `Groups.limit` and `Groups.sharp` over ordered rings for the scalar game in [E §1](E/FIRST.md). Starting at (1,−1), multiply by one complex pair (u,v) per group, with each component in [−1,1]. The first component is at most cap(m) in absolute value. Its recurrence starts at 1,2 and doubles every two steps. A list of sign choices realizes the positive bound for every length. Dividing by 2^m gives maximum bias 2^−floor(m/2). The reduction from uniform independent settings and product response kernels to those pairs, the physical implementations, calibration and statistical error are outside Lean.

No kernel verification of the Walsh rate formulas, state-exclusion geometry, all-POVM simulation, contact-to-complex classification, variable-register limit, causal-volume interpretation or OI premise selection is claimed.
