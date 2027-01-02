# When does a finite observer admit a finite dynamical description?

**Research draft for #2136.** The exact test below concerns the information needed to answer all future questions. The counterexamples in [B](Physical.md) and [C](Return.md) explain why a bound on the size of the apparatus or the latest record does not automatically pass that test.

**Goal link.** For #1973 M1–M4, separate the finite representation of a supplied law from the physical conditions needed to use one machine across settings and times. [Plan and initial breadth pass](PLAN.md) · [A. Alternative settings](Capacity.md) · [B. Storage and energy](Physical.md) · [C. Sustained readback](Return.md). The base, scope and source paths are in the plan. These are conditional research results. No OI premise changes.

## 1. An exact finite test for all future times

Let X contain every possible start and be closed under every action in a common menu. The next state is deterministic given the state and the action. The output is one bit. A test applies a specified word of actions to the original start and reads the final bit. The empty word is allowed. Take k at least one.

**Theorem.** The following are equivalent.

1. A single encoding into at most k states reproduces the output and commutes with each action. In particular, it works for every future duration and for feedback based on the recorded outputs.
2. For every list of at most k tests, each using at most k−1 actions, the combined answers across all possible starts take at most k distinct values.

The lists are fixed before seeing the answers. Condition 2 quantifies over lists and starts. A sample that misses possible starts or queries need not certify it. Physically counting the combined answers requires that the tests can actually be joined on the same preparation, for example through exact restoration. Statistical repetitions of a preparation need not restore its hidden state.

**Proof.** The encoding immediately bounds the number of answer lists. For the converse, group starts by their responses to every word shorter than n actions. At n = 0 the partition has at most one class. Each new partition refines the last by checking the present bit and the previous partition after every possible first action. Consequently equality at two successive depths implies equality at all later depths. If the depth-k partition had more than k classes, the separation argument in [A2](Capacity.md) would distinguish k+1 of them using at most k short tests. Thus there are at most k classes. In a nonempty system there cannot have been a strict split at each of the k depths. The partition has stabilized. Each action descends to these classes, and so does the output. This proves the claim including the transition requirement. The empty system is trivial.

**Lean.** [Capacity.lean](Capacity.lean) proves separation. [Closure.lean](Closure.lean) proves growth before stabilization and agreement at every depth. [Dynamics.lean](Dynamics.lean), theorem `CausalDynamics.test`, proves both directions including the commuting encoding. It strengthens the all-word version in A4 by bounding the duration of each test.

**Tight example.** Take a ring of k positions with one possible moving pulse, or no pulse, and one fixed sensor. The only action advances one position. The k phases and the blank give k+1 different futures. The all-zero transcript forces testing all k residues even adaptively. For k ≥ 2, stopping at k−2 actions per test misses the last phase regardless of the number of tests. Both bounds are needed in the same reversible example. For k = 3 the four response lists are 000, 100, 010 and 001.

**Autonomous case.** With only one action and a passive readout, the tests reduce to one block of k consecutive visible outputs. No reset is needed to obtain this block. An apparatus retaining only the last bit may lack the means to retain the whole block. If the block must be retained within a fixed resource bound, all auxiliary clocks, notebooks and inputs carrying labels count toward that bound.

## 2. Which recurrence follows?

Repeat a fixed action. On a finite factor every orbit eventually cycles. A constant reset of a two-state register shows why the initial reading may never return. If the repeated action is onto X, it induces a surjection on the occupied classes. This finite surjection permutes them. Every cycle length divides $k!$, so all visible outputs return at this common positive time. The proof does not posit an inverse on X. The map on infinite binary sequences dropping the first bit, paired with a flipping visible bit, is onto and noninjective. The visible bit returns in two ticks even when the sequence never returns.

**Lean.** `CausalDynamics.positive` and `returnAll` verify the positive factorial time and common visible return. The proof takes k+1 states along a backward orbit including the start, finds a repeated code and advances it to give a loop through the original code. The factorial is a safe bound. A common multiple of the occupied cycle lengths suffices on paper. Onto on the occupied quotient alone also suffices. A stationary law covering every occupied class guarantees this for that action since a class with no predecessor would have zero mass.

**Consequence for Main §2.3.** For a visible bit the common positive return gives an identity rooted matrix for any shared hidden prior. For a finite visible register apply the test to each output bit with a common action and take a common multiple. Earlier overlap of two distinct rows then rules out stochastic postprocessing to the returning rows by total variation contraction. This recovers the observable obstruction of `verification/programmes/substratum/continuous-substates/observable-recurrence.md` without inferring a return of the hidden world. A period bound alone says nothing about accessibility within a laboratory deadline. Arbitrary changing inputs can also drive a finite machine aperiodically.

## 3. A finite-window test with errors, without reset or an infinite past

Here the complete visible reading may have any finite alphabet. Fix k ≥ 1 and let L be any positive common multiple of 1 through k. In one trace, count the distinct overlapping length-k words starting at indices −k through L+k, inclusive. This uses readings −k through L+2k−1. If the count is at most k, the readings at 0 and L agree. The allowed set of words can depend on the trace.

**Paper proof.** Regard consecutive words as vertices joined by a one-symbol shift. Among the k+1 vertices from −k through 0 some vertex repeats. The same holds from L through L+k. Repeat the left loop indefinitely to the left and the right loop indefinitely to the right, retaining the central path. Overlap gives a two-sided symbol sequence with at most k distinct length-k blocks and the central readings unchanged. The added past and future are mathematical extensions of a word. No physical preparation of either is needed.

For completeness, the classical Morse–Hedlund argument here is short. The number of distinct length-j blocks starts at one for j = 0 and cannot decrease. It must stay equal at some j and j+1 with j < k. Each j-block then has one right extension. For j > 0 the successor on j-blocks is onto since every block has a predecessor. This permutation has at most k states, so shifting L places fixes every reading. At j = 0 the sequence is constant. See also [the classical theorem as stated by Cyr and Kra](https://arxiv.org/abs/1307.0098). The finite padding and probability transfer are given here explicitly.

**Transfer to an experiment.** For each root v define e(v) as the probability of more than k distinct blocks in that padded window under its actual protocol. The prehistory must be available jointly with that root and its specified future law. A trial initialized at the first recorded tick can use the tick k reading as its root only if the resulting conditional law is the intended one. Then

$$
1-\Gamma_L(v,v) \le e(v).
$$

If rows a and b at time s strictly between 0 and L put mass at least m on the same reading, and e(a)+e(b) < m, their distance rises from at most 1−m to at least 1−e(a)−e(b). This is a sufficient finite-window trigger for Main's near-return argument. No independence among blocks is used. Bounds from sampled frequencies would require separate statistical error control. A single jump from an all-zero past to a permanent one just after time zero has k+1 length-k blocks and defeats the conclusion for every positive L. Omitting the left padding also allows a transient initial one followed by zeros for k ≥ 2.

## 4. What does the physical recording bound buy?

The weighted storage model in B2 counts reliably decodable messages for a fixed energy and error allowance. Suppose the entire answer list in §1 must cross that same physical storage channel as one message, with a common decoder and no other route for the answers. If the channel admits at most k messages and all the prescribed lists are attainable, condition 2 follows. This is the link from an operational bound to dynamical closure. An observer who cannot implement the lists, or who gets a larger budget for each additional test, need not satisfy it.

A useful noisy variant is also on paper. Suppose the entire protocol admits at most k messages at worst-case decoding error at most η. If every list of at most k required tests can jointly recover each ideal bit with error at most ε for every start and kε ≤ η, the same exact deterministic factor follows. Otherwise the k+1 separating starts form a code. The probability of even one wrong bit is at most kε by the union bound. Decoding the distinct ideal lists violates the message ceiling. A zero-error ceiling by itself gives no such guarantee for positive ε.

| OI use | What survives | Remaining input |
|---|---|---|
| Main §3.4, one fixed law | Existing finite-window equivalence | Finite support for the specified visible histories. The representative can change with the horizon. |
| GR Appendix B, local simulation | Exact finite dependence for the stated window | Finite inputs per update and finite readout. Finite local alphabets bound configuration counts. Statistical transfer needs matched joint laws. |
| All deterministic future readings | The finite factor in §1 | A uniform combined-answer bound on the closed set of starts. |
| Main §2.3, recurrence obstruction | §§2–3 above | Common visible return and overlap, or the quantitative error test. C4 alone fails as shown in C. |
| Canonical counting and GR mode count | No general recovery from volume | An invariant law or specified finite counting model, and a physical rule counting boundary modes for GR. |
| Microscopic periodicity or a universal information density | Unresolved by these tests | Hidden distinctions can remain unlimited, even when the record factor is periodic. |

## 5. Evidence and limits

With Lean 4.37.1 on PATH and Python 3.9 or later run `python3 -I -B replay.py` in this folder. It compiles five files in a fresh temporary directory with warnings treated as errors, then runs [the exact controls](checks.py). It emits JSON with file digests, exit codes, elapsed times and control results. No Mathlib build or special dispatch is needed.

The local checks at drafting passed. The only dependencies reported by the printed Lean declarations were a subset of propext, Classical.choice and Quot.sound. The continuous storage threshold, stationary and biased-law analysis, finite padding, probability bounds and physical interpretation are paper arguments. The checks do not certify that the OI wave rule realizes these devices.

- Across the 81 pairs of biases in multiples of 1/8, exact arithmetic constructs the intermediate channel in 49 cases and verifies the distance obstruction in 32.
- For k = 1 through 4, the finite-window control propagates all compatible paths over every binary set of k blocks. Of 1,884 sets, 960 admit a path of the required length. None admits a mismatch. At k+1 blocks, 1, 4, 11 and 18 sets respectively admit a mismatch. These controls exercise the proof boundary and do not replace the general argument.

The next physical question is whether one apparatus can restore the relevant preparation and retain a separating list while meeting the same resource and error budget. The calculations leave that question open. They give no reason to reinstate total state finiteness.
