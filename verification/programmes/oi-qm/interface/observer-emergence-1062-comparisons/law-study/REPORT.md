# Microscopic law selection and identification

**Working comparison under #1062.** [Verification guide](../README.md) · [Check notes](#reproduction-notes). Numbered sections follow the original note. General implications await independent review.

## 1. Does observation select a microscopic law?

**No unique rule follows from the basic OI observer conditions.** Repeated observation with hidden memory excludes some worlds. It still allows worlds with distinct dynamics, even when we fix the same cubic space, symbol alphabet, preparation, measurement and timing.

### Three different tests

| Question | Finding in this note |
| --- | --- |
| Do the basic conditions select a law? | Four inequivalent cubic rules satisfy the same conditions. |
| Can one observer identify the law? | Even unlimited one-site feedback can fail. |
| Can an extra condition select it? | Yes, in a specified class, with a four-symbol exception. |

The first test concerns which laws are allowed. The second concerns what an experiment can learn. Different laws need not be distinguishable through the available equipment. The third asks which additional physical requirement could close that gap.

### What is assumed

I use the two observation axioms, the proper finite observer and the diagnostics C1–C4 of Main §§1.2–1.3. The tests are recurring distinctions, hidden influence, retention until use, sufficient hidden capacity, and history-sensitive prediction. I use structural C2. A separate quantitative slow-bath requirement would need a specified timescale.

The local register is a minimal observer in this sense. No biological function, self-repair or independent construction of arbitrary instruments is assumed. Fresh information indefinitely is addressed separately on the infinite line. Neither model is offered as a full matter or gravity theory.

### Why the distinction matters

A candidate can pass every observer test in this note while failing to reproduce light, stable particles or quantum statistics. Those additional tests could rule out candidates. A unique law would require an argument that the extra requirements themselves follow from the relevant premises, or independent physical support for adding them.

### Sources and independence

Baseline: amaybaum/incompleteness, release 3.2.3. See [Main §§1.2–1.3](https://github.com/amaybaum/incompleteness/blob/3.2.3/papers/Main.md#L36-L80), [Main §4.5](https://github.com/amaybaum/incompleteness/blob/3.2.3/papers/Main.md#L792) and [SM §4.1](https://github.com/amaybaum/incompleteness/blob/3.2.3/papers/SM.md#L238-L254). This is a separate analysis. Earlier summaries in the conversation were known. No active team was consulted and no new team results were collected. This is not a blind replication or a novelty claim.

## 2. Four laws on the same cubic grid

Put five-valued cells on a periodic 3 × 3 × 3 grid. Every site has six distinct axis neighbours. Store two consecutive rows in time. At every tick use one of four laws, with arithmetic modulo five.

```text
xᵢ(t+1) = a Σⱼ xⱼ(t) − xᵢ(t−1)      j adjacent to i,   a ∈ {1,2,3,4}
```

Each law is homogeneous, nearest-neighbour, linear, symmetric under the cubic group and independent of the current central value. All can be reversed by solving for the preceding row. Uniform independent initialization of both rows stays uniform. Every pair of successive full rows is independent at equilibrium.

### The same observer works in every world

Read the centre and its six neighbours at every tick. Call this frame V. Hidden sites influence the arms. Successive frames are independent, but the centre two ticks later equals a times the intermediate neighbour sum minus the earlier centre. Fixing the middle frame still leaves five possible earlier central readings, giving five different predictions.

This verifies hidden influence and history readback. Given the frame at time t, the previous central value remains in the hidden temporal register and is used exactly at t+1. This is structural retention. Hidden capacity suffices because the full deterministic state fixes the future, so conditional past–future information cannot exceed the entropy of the hidden state.

### The rules cannot be changed into one another by relabelling

| Neighbour coefficient | Fixed-space dimension | Fixed microscopic states |
| --- | --- | --- |
| 1 | 8 | 390,625 |
| 2 | 1 | 5 |
| 3 | 0 | 1 |
| 4 | 6 | 15,625 |

A fixed pair has equal rows and solves aAx = 2x, where A is the grid adjacency matrix. A three-cycle has eigenvalues 2 and −1 with multiplicities 1 and 2 over the field of five elements. Summing three coordinate operators gives 6 − 3m with multiplicity C(3,m)2ᵐ. Counting the solutions gives the table. Every bijective change of state labels preserves the fixed-point count.

### A three-frame test

When the middle neighbour sum is nonzero, divide the sum of the two outer centre values by it modulo five. This identifies a. When it vanishes, the outer arms give no further information. Their unseen neighbour matrix has row rank six: two rows sharing an outside corner require opposite coefficients in a dependence, and triangles force zero. With equal priors the optimal success is 4/5 + (1/5)(1/4) = **85%**.

## 3. Two laws hidden from a local observer

On a line, give every cell two memory bits v,h and two incoming bits a,b. Use the same gate at every site. Keep the new memory at that site and move both output bits one site right. The two laws differ by a single setting k, either zero or one. A tick has no intermediate observation port.

```text
If b = 0 take (y,c) = (a,h).    If b = 1 take (y,c) = (h,a).
```

```text
Keep (y,v).    Send (c,b), swapping the pair exactly when v ⊕ k = 1.
```

The old v and the known rule undo the swap. The recovered b then undoes the first choice. Each gate permutes its four bits and preserves their sum. Thus a closed ring has an exact nonnegative additive conserved quantity with a local current. This is a bit count. Its interpretation as physical energy is unproved.

### An active one-site observer cannot decide which law operates

Initialize every bit independently with probability p of one, where 0 < p < 1. The product law is invariant because a local permutation preserving bit count preserves each word’s weight. The entering pairs at a fixed site are independent over time with the same two-bit product distribution.

**Proof.** For the next n arrivals, cut out the triangular region of upstream gates. At its base are n upstream sites, ordered by distance to the left. At the first step send the rightmost output out of the triangle and discard the leftmost retained memory. All remaining wires still carry independent bits. Repeat on the shorter row. Each emitted pair is independent of all remaining wires and earlier emissions. This also works before wraparound on a ring.

A one-site controller with independent starting memory can inspect and change its entire four-bit state at tick boundaries and keep its own history. With no upstream side information or downstream access, it receives the same incoming distribution under either rule. Its retained memory follows exactly the same update. Induction gives identical transcript laws for every adaptive strategy. On the infinite line this holds at every finite deadline and hence for the whole sequence.

### Memory and novelty coexist

With only v visible and passive observation, h(t) = v(t−1). The conditional chance of a one next tick is p(1−p) + p v(t−1). It differs by p between pasts sharing the same present. Thus C1–C4 hold again with structural C2. The two incoming bits keep bringing fresh uncertainty. This relies on an infinite prepared supply and directed transport.

The two laws have four versus five spatially constant fixed configurations, counted by setting h = v, y = v and matching outgoing to incoming. This excludes any translation-commuting conjugacy on the line. On a four-site ring there are 24 versus 19 fixed states, excluding even arbitrary relabelling there.

## 4. A second observation point changes the answer

Read the full states of two consecutive sites at each tick. Predict (c,b) from the upstream site and compare it with the pair that actually arrives at the next site. If the bits differ, their order reveals k exactly. If they agree, both rules predict the same outcome.

In passive operation the outgoing pairs form an independent stream, by the triangular argument. On the infinite line, reconstructing the joint record requires only the initial downstream state, the upstream local record, and the order of each transmitted pair. Thus the laws give identical likelihoods until a pair differs. With equal prior probabilities and n observed transfers,

```text
Optimal success = 1 − ½ [1 − 2p(1−p)]ⁿ .
```

| Transfers, p = ½ | One site | Two adjacent sites |
| --- | --- | --- |
| 1 | 50% | 75% |
| 2 | 50% | 87.5% |
| 4 | 50% | 96.875% |
| 8 | 50% | 99.8047% |

Even the v registers alone can sometimes settle the question. If upstream v changes from 1 at t−1 to 0 at t+1, the unswapped output at t was (1,0). If downstream v at t was 0, then k is 1 XOR upstream v(t) XOR downstream v(t+2). This signature occurs with probability p(1−p)³. It presupposes comparing the two records.

### A return path defeats permanent one-site ambiguity

Close the line into a ring of length L ≥ 2 and set p = ½. A passive observer of the full site has zero discrimination advantage through L−1 updates. At update L, the total variation distance of its two history distributions is exactly **4 to the power 1−L**. With L = 4 this is 1/64, giving 50.78125% success.

**Proof.** Reveal the earlier incoming pairs by the triangular construction. The successive retained memories left along the diagonal just ahead of the first returning signal are unused independent fair pairs. Each intervening gate therefore maps a pair through the same channel K for both rules. Write M for the equal mixture of 01 and 10. Then K(10) = K(00) = (00 + M)/2, K(01) = M and K(11) = 11, where strings stand for point masses.

The two initial outgoing candidates differ with probability ½. Conditional on a difference, one intervening gate leaves distance ½. Each later gate multiplies it by ¼, since K maps 00 − M to (00 − M)/4. Averaging gives the formula. The retained bits add no information beyond the already observed local history.

## 5. What could select the neighbour sum?

Suppose the second-order, centre-free cubic form x′ = F(neighbours) − previous is given, modulo q. Fix the cyclic order of symbols. Assume cubic symmetry, a blank preserved by F, and a calibration F(1,0,…,0) = 1. Allow nonlinear F.

### Test one neighbour at a time

For every fixed setting of the other five inputs, require a one-step change around the symbol cycle to produce a one-step change in either direction. For even q also require each one-input section to be injective. These are extra physical assumptions about how a local disturbance is transmitted.

**Claim.** For q ≥ 2 except q = 4, the conditions force F to be the sum of the six inputs modulo q. They do not assume linear superposition.

**Proof.** For odd q, q successive steps of size ±1 must close modulo q. Their signed sum is odd and between −q and q, hence ±q. Every step has the same sign. For even q, an injective walk around the cycle cannot turn back. Thus each section has the form b ± x. For q = 2 the signs coincide and the conclusion follows by flipping one bit at a time.

For q ≥ 3 fix four coordinates. The slope in the first remaining coordinate is F(1,y) − F(0,y). It is affine in y with step 0 or ±2 and takes only values ±1. A step of 2 or −2 generates more than two values unless q = 4. Therefore each slope is independent of every other input. Symmetry, calibration and the blank fix all slopes to +1 and the constant to zero.

### The four-symbol counterexample

```text
F(x) = Σᵢ xᵢ + 2 Σ(i<j) xᵢ xⱼ  (mod 4)
```

Here the second sum runs over all unordered pairs. Each slope is 1 plus twice the sum of the other inputs, hence always +1 or −1. Yet two unit inputs give zero instead of two. For even q ≥ 4 without injectivity, parity of the sum alone passes the step test. These examples show why the alphabet and the assumptions matter.

### Decision and verification

The next physical test is whether calibrated one-neighbour changes can be prepared, and whether they transmit uniformly across unknown backgrounds. A privileged cyclic order and faithful transmission need independent justification. This result does not derive the cubic grid, the physical alphabet, the initial state or a real wave equation.

The companion archive checks the cube, gate, first return, and cyclic sections. All general results here are paper arguments. There is no Lean certification, external review or literature priority claim.

## Reproduction notes

- cube() computes fixed dimensions from a 27 by 27 adjacency matrix over the
  field of order 5. On a side-three periodic cubic grid, two distinct points
  differing in precisely one coordinate are nearest neighbours. This check
  also tests the rank and counts the six-input sums in the decision example.
  It does not enumerate all 5^54 initial states.
- worldcheck() verifies the two local gates and their ring maps for sizes 1–4.
  traces() uses complete tick-boundary observations including time zero.
  controls() compares the full joint laws, tests the register-only witness
  for three probabilities and checks the conditional memory contrast.
- sections() enumerates all two-input tables whose rows and columns are
  permutations preserving cyclic adjacency, for q=2 through q=12.
  A column is determined by its first two symbols. For q=2 the two
  orientations coincide. The q=4 example is additionally evaluated in
  all 6 times 4^5 one-variable contexts. The six-input theorem for general
  q is a paper proof. For even q the section enumeration assumes injectivity.
- verify_return() implements the bit gate separately with the opposite
  spatial convention and compares complete distributions at the first
  return. It enumerates every start of a ring of length 2, 3 and 4.
  All quoted TV values are total variation, so equal-prior success is (1+TV)/2.

### Checks that changed the interpretation

The original two-site check tried to use the infinite-line formula on a
four-site ring through three updates. Its overlap was 7680/65536, not 1/8.
The two-site backward cones already wrap at this deadline. The exact TV is
113/128. The check now tests the infinite-line prediction before wrap and
the return effect separately. There is no failed assertion in the final run.

A subsequent attempted generalization of the two-site first-return formula
also needed the two-site ring separated out. When L=2 there is no intermediate
gate on the outside path. The corrected result used as a check is as follows.

For an adjacent pair on a fair L-ring at n=L−1 transfers, the fraction of common
probability mass is 2^(−n) times (1 − d), with d=1/2 for L=2 and d=4^(2−L)
for L>=3. To see why, condition on the initial state of the downstream site
and the upstream history through time L−2. Those two inputs are independent.
All n internal transfers must have equal bits for the histories to coincide
under both laws. This event concerns the upstream history alone and has
probability 2^(−n). The last returning upstream pair comes from the initial
downstream gate by way of L−2 intermediate gates. The triangular proof on
section 4 gives independent unused memories on that path, even conditional on
the earlier observations. If L=2, unequal initial downstream outputs are
immediately and perfectly distinguished, occurring with probability 1/2.
Otherwise use the channel calculation on section 4 with L−2 gates. This
calculation reproduces both first-return controls.

The exact results do not show autonomous manufacture of a joint comparator,
thermal interpretation of bit count, physically preferred labels or recovery
of the SM observer-level wave equation. The active one-site statement assumes
discrete access at the same fixed site only, without a within-tick port,
correlated scouts, modifications upstream or control over the global initial
distribution. The table on section 4 is passive. Any broader operational
equivalence claim would need fresh proof.
