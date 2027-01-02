# III · A 12-tick classical recorder and a limit on exact questions

**Two results.** On the rounded cubic lattice a nine-site pattern autonomously computes a reversible binary record, with both reference sites restored and no outgoing disturbance. The next 12 ticks undo the record. Separately, even arbitrarily large finite instruments of the class below cannot supply Main's entire family of exact sharp records. This second result allows continuous randomization of the programs. Neither result settles abstract R3.

Sources at `03b0c14432d4b7a59cfb00c4d93584581e0209d0` of amaybaum/incompleteness are [SM §4.2](https://github.com/amaybaum/incompleteness/blob/03b0c14432d4b7a59cfb00c4d93584581e0209d0/papers/SM.md#L368-L433) for the rounded rule and prior examples, [Substratum §3](https://github.com/amaybaum/incompleteness/blob/03b0c14432d4b7a59cfb00c4d93584581e0209d0/papers/Substratum.md#L137-L165) for the distinct additional dynamics and gauge assumptions. Use [Main 404–415](https://github.com/amaybaum/incompleteness/blob/0fb48b8664a1da60236bcd62d9f8c5cc694d6cfc/papers/Main.md#L404-L415) for R1–R6. SM §4.1.2 distinguishes the selected linear rule. The gate here uses **rounding**. No group action from the gauge discussion is assumed. [Initial hypotheses](FIRST.md) preceded the search.

## The device

On the integer cubic lattice a tick maps old and current slices \((p,c)\) to \((c,\lfloor(\sum_{\rm nn} c+1)/3\rfloor-p\bmod q)\). Take representatives from 0 through \(q-1\). Fix **any** integer \(1\le b\le q-2\). The background on both slices is \(b\). Set \(a,t\) to the control and target bits and \(s=2t-1\). Add the following displacements on \(z=0\), indexing rows by \(y=0,1,2\) and columns by \(x=0,1,2\).

$$
p-b=\begin{pmatrix}s&0&-1\\0&1-2a&0\\-1&0&-s\end{pmatrix},
\qquad
c-b=\begin{pmatrix}0&s&0\\-a&0&-a\\0&-s&0\end{pmatrix}.
$$

**Exact evolution.** Write \(C(a,t)\) for this entire configuration. With no intervention,

$$
E^{12} C(a,t)= C(a,a\mathbin{\mathrm{xor}}t),
\qquad E^{24} C(a,t)= C(a,t).
$$

Read the control by testing whether the older center is below \(b\), and the target by testing whether the current value at \((1,0,0)\) exceeds \(b\). The control uses the middle row. The target uses four other sites. The two remaining corners carry a fixed reference. These are disjoint product encodings, with different physical shapes. A blank \(t=0\) records \(a\) at tick 12. The control remains readable then even for \(t=1\). This is a claim at the contact times only.

**Why the finite calculation suffices.** Every exterior site has at most one neighbor in the square. A single displacement of magnitude at most one contributes zero after rounding about the flat background. Inside the square, the next displacement is the rounded sum of its in-square neighbors minus its old displacement. [Brick.lean](Brick.lean) proves this reduction at every integer coordinate, checks all four 12-step histories stay within one unit and proves the full-field identities and both decoded answers. Hence the background stays exact indefinitely for this preparation. A torus with sides at least five works by spacing the periodic images. This is consistent with SM's no-record theorem, which quantifies over all surroundings.

**Breadth and depth.** An isolated unit oscillates without writing. For \(q=2\) three consecutive sites with both slices \((a,t,1)\) in zero surroundings give the binary gate in two ticks. The middle update adds the AND of its two current neighbors modulo two. Outer sites simply exchange slots. For larger alphabets I searched bounded checkerboard cycles, including narrow lines and rectangles. The reproducible search [blocks.py](blocks.py) tries all \(3^9\) words on the square. Record even sites on the older slice and odd sites on the current slice, with other displacements zero. One double step updates even sites first, then odd ones. Within 96 double steps it identified 3,071 returning words of periods 1, 2, 3, 10 and 12. It pairs opposite points of even cycles, then varies their common coordinates to find a second control fixing both alternative words at the same time. No global minimality is inferred. The 12-tick solution was checked independently of this search.

## What is reusable?

- On classical distributions the permutation preserves the control probability for **every** pair input. Extend it pointwise with the identity on any spectator list. This commutes with relabelling, discarding and conditioning on spectator readings, even with correlated inputs. One physical realization of idle bits uses isolated sites, each at lattice distance at least three from the square and each other, with both slices displaced by the same ±1. Each evolves with period four. Exterior sites still see at most one active neighbor. This gives physical extensions on these prepared classical codes. It does not cover arbitrary nearby matter. A list of jointly distributed spectators may also be relabelled mathematically without physically transporting them.
- A half-turn around the center perpendicular to the square permutes the six neighbors, fixes the reference and acts as \((a,t)\mapsto(a,1-t)\). This commutes with the gate. A quarter-turn moves the control support. Complementing all representatives is also a symmetry since rounding the sum \(6(q-1)-S\) gives \(2(q-1)-\lfloor(S+1)/3\rfloor\). It generally changes the background and even at a self-complementary background changes the fixed corners. Thus no symmetry moving a sharp control off its axis has been obtained. Neither obstruction in the earlier apparatus comparison follows just from these symmetries.
- Autonomous return restores the original blank if left alone. It also **erases the internal copy**. Keeping a transcript, supplying new inputs, timing the read and repairing errors would require additional physical resources. No such hardware or manufacture of the preparation is assumed to be free. The exact infinite background can be replaced for a finite run by initializing the backward cone of the required outputs. No protection against disturbances arbitrarily far away for all time is claimed.
- [check.py](check.py) ran 1,152 full-field ticks across six \((q,b)\) choices, all four pairs, 48 ticks each. It checked all 16 input and single spectator slice assignments at \((8,3)\), plus the four binary line cases. Replacing the older reference at \((2,0,0)\) by background at \((8,3)\) caused four full-field mismatches at tick 12 and three instances of leakage. One pointer site and one control site missed their expected numeric values. Applying the actual threshold decoders gave zero wrong pointer bits and one wrong control bit. For input (1,1), the pointer value 3 instead of 2 still decodes to zero. No runs were discarded.

## A class obstruction beyond this example

Assume Main's setting and R1 with affine dimension at least two. Require a **physical** realization of the R3 contact and its second-cell reading for every sharp direction. Here is the additional implementation model.

1. Each preparation \(x\) has a common source law \(\mu_x\) on a countable array of finite-alphabet variables, for example the two initial slices. This law does not depend on the later question. There is no requirement that the map into microscopic laws preserve mixtures.
2. For each sharp \(a\) and its chosen ready input, the probability of a negative pointer conditional on the source, counting all trials, is a fixed function of a finite set of source coordinates, independent of the preparation label. Coordinates and size may vary with \(a\), without any common bound. Independent apparatus programs, arbitrary real mixing probabilities, discarded waste and stochastic readout are allowed. Finite-time local lattice procedures with bounded readout region satisfy the finite-dependence part by their backward cones. Independence or a common conditional response is a further assumption. A fixed finite source suffices even for arbitrarily long procedures using only independent extra resources.

**Proof.** On input \(x\otimes r\), the probability of disagreement between the first question and the second pointer after the contact is nonnegative and affine in \(x\). It vanishes at both antipodes by recording and preservation. Thus it vanishes at their common midpoint, hence at every sharp pair by the other midpoint decompositions, and everywhere by convexity. Consequently the pointer's yes probability equals \(e_a(x)\). In particular it is one exactly at \(a\). This step uses neither reversibility nor access to every mathematical effect in the lab.

For each apparatus list the finite patterns of the queried coordinates on which the negative response has **positive** probability. Each pattern, including its coordinates, names a cylinder of the common source. A cylinder is the set of all arrays agreeing with that finite pattern. The resulting finite list consists entirely of cylinders null under \(\mu_a\). Under every other sharp preparation at least one listed cylinder has positive probability. No two sharp directions can share the same list. There are only countably many finite lists, whereas rays in a two-dimensional section through a relative interior point already supply uncountably many distinct boundary points. For a fixed source with \(N\) possible words, the supports of distinct sharp preparations must even be incomparable by inclusion. If support \(y\) were contained in support \(x\), the question for \(x\) would answer yes with certainty on \(y\). At most \(2^N\) supports exist. [Count.lean](Count.lean) proves the diagonal contradiction for a binary-sequence index set and finite masks of enumerated cylinders. The convex argument and reduction to masks are paper proofs.

This also limits direct physical implementation of all R1 questions under the same access condition. No uniform positive accuracy gap follows from this proof. Infinite dependencies, an unbounded random search over source locations, setting-dependent preparation or a failure of common conditional response can invalidate the reduction. Abstract contacts in Main need no physical procedure.

## M1–M5 and reproduction

M1 gets a reversible recorded answer on a supplied code. For M2 the effective bit is a segment, excluded by R1, with no R5 triple. M3 gets classical spectator extension on the specified class only. M4 separates global and coded reversibility from universal physical R3. For M5 every classical output is a mixture of products, so R4 fails. The example supplies no emergence or departure law.

Run from the successors directory with Python 3.9+ and Lean 4.33 Std.

```sh
python3 III/blocks.py
python3 III/check.py
lean -j1 III/Brick.lean
lean -j1 III/Count.lean
```

The finite calculation and half-turn check print no axioms. The other printed results use only propext, Classical.choice and Quot.sound. No external solver is required.
