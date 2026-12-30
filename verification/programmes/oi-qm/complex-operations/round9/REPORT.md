# What can a reader actually do under the microscopic law?

## Decision

**Using the same law for the reader and the thing read does not by itself force quantum limits on these tasks.** A prepared 3 by 3 by 2 region under the rounded binary cubic rule takes in two independent bits. Both original sites clear. It makes redundant copies and a comparison, keeps the information through an arbitrarily long scheduled wait, and answers one of four requests at a single fixed site and time. The answer then controls another physical event. No external calculation of a function of the observed region is needed.

The constraints are real. The binary additive rule cannot perform that selection at one fixed output with independently supplied data and requests. Both laws also forbid combining inputs from different space-time parities in one cell event on the infinite cubic lattice. Our two bits occupy the **same** parity. They are not the present and previous values of one site. These restrictions depend on the law, encoding and output requirement. They do not select the quantum limit.

This is an existence test of a prepared physical reader. It leaves open whether other observables, naturally arising preparations or self-maintaining observers can enforce genuine incompatibility. Independent work on #2116 for #1973 M2 and #914. The owner asked for independence from Claude. This investigation uses the released rules, our earlier [physical tests](../round8/REPORT.md) and new calculations. The prior #2123 summary and records had been seen during the owner's earlier review. This is an independent calculation, not a blinded replication. Claude's comparison was not consulted. One investigator, no independent review or Lean verification. No change to assumptions or manuscripts.

## The test

Use SM §§4.1–4.2 at release 3.2.4. In both binary laws the bit at a site next tick equals its bit one tick ago XOR a function of the six current neighbours. For the selected law this function is the parity of the count n. For the rounded alternative it is floor((n+1)/3) modulo two, hence one exactly at 2, 3 and 4. Use an infinite cubic lattice with zero exterior except for the specified signals. The rounded law is a displayed alternative. It is not a new proposal here for the fundamental law.

An answer must be a **raw bit at a preassigned place and time**. An action must be a subsequent raw bit with the required dependence on that answer and a separately varied enable bit. A lookup table, an analyst calculating parity, and choosing which answer wire to inspect after the run do not qualify. Joint access separately requires two preassigned physical outputs from the same specimen in one run. A stronger demand for two copies in disjoint regions is also tested during capture.

Two input bits x,p may vary independently of the query and enable. There is no equality constraint or preparation correlation supplying the answer. The command and the value of the enable bit are independently selectable, with the orientation of the enable carrier matched to the command. All choices are specified on the two initial slices. The signals arrive later. This is **not** a demonstration of a choice generated spontaneously after encoding, a freely programmable general computer, or a bound on the total storage of the universe.

## Capture and retention

Write C = (0,0,0), D = (0,0,−1), A = (−1,−1,0), B = (1,1,0). At tick −1 put a one at D. At tick 0 put a one at C and the two inputs x,p at A,B. The two initial reader bits are identical in all four preparations. No other core bits are on. Incoming lines are specified below.

The core alone stays in [−1,1] × [−1,1] × [−1,0]. Every point just outside an axis-aligned box has at most one neighbour inside it. A count of one cannot newly activate a site in the rounded rule. The same argument in reverse shows why information cannot be permanently erased by this motion.

At tick 1 the sites (−1,0,0) and (0,−1,0) both carry x. The sites (1,0,0) and (0,1,0) both carry p. Each sees C and just its own input. D is on. At tick 2 the four sites directly below those four carry the same answers, since each sees D and the site above. In particular two disjoint pairs of sites each contain both readings. The sources A and B are blank on both slices 1 and 2. At C the tick 2 count is 1+2x+2p. Its old bit is one, so C is one exactly when the inputs agree. These outputs occur together.

Once the two slices at ticks 1 and 2 are fixed, the initial sources are no longer needed. Information can revisit the cleared sites later. Nobody removes or clamps them. With no incoming signals the exact first returns of the **whole two-slice core** to the initial pair occur after 2, 12, 12 and 16 ticks for 00, 01, 10 and 11. The finite enumeration in the replay establishes these returns using both forms of the update. Determinism gives a common period of 48. This is a periodic memory, not a stationary bit or an independently renewing apparatus.

## Two physical ways to use the memory

### Simultaneous readout

At ticks −1 and 0 also supply the line i−j = t−3 at height −3, with horizontal coordinates i,j. It does not affect capture. At tick 2 it lies below two of the stored copies, with the layer at height −2 still blank. At tick 3 the two new raw outputs (−1,0,−2) and (0,1,−2) equal x and p respectively. Both are outside the core. Each receives one neighbour from the line and one bit from the core. Replacing just those two stored copies at tick 2 by any pair forces that pair at the outputs. This intervention is a causal diagnostic performed on a separate calculation. The actual reader uses no interventions.

### A later request, one fixed answer and an action

This is an alternative use of the same input and reader start. Do not include the previous readout line. Let L be any nonnegative multiple of 48. At t = −1,0 put ones on the line ai+bj = t−L−T in the plane z = 2. If the independent enable bit e is one, also put ones on −ai−bj = t−L−43 in z = 3. No subsequent writes are allowed.

| Request | T | a | b | Answer at (0,0,1), tick L+43, for inputs 00,01,10,11 |
|---|---:|---:|---:|---|
| First bit | 38 | −1 | −1 | 0011 |
| Second bit | 38 | 1 | 1 | 0101 |
| Both one | 40 | −1 | 1 | 0001 |
| Different | 36 | −1 | 1 | 0110 |

The command and enable patterns never depend on x,p. The output site and deadline do not change with the request. Write Y for the answer and G = (0,0,2) for the actuator. For all 32 combinations of data, request and enable, G is zero at L+42. At L+43 its neighbours are Y below, e above and four zeros in the plane. Thus

    G(L+44) = e AND Y.

The answer itself controls the enabled action even when the rest of the configuration is held fixed. The replay checks every replacement of the two gate inputs. It also checks that enabling the actuator does not change the answer.

**Why the wait extends.** A diagonal line moves one level per tick. Its in-plane neighbour counts are two on the two flanks and zero elsewhere. A single vertical neighbour leaves both responses unchanged. Thus even the two adjacent moving planes pass one another exactly while isolated from the core. The only gap layer between core and request is z = 1. For t ≤ L+33 the request line has ai+bj ≤ −3, while the top of the bounded core has |ai+bj| ≤ 2. There is no shared horizontal position to activate the gap. Hence at L+30 and L+31 we have exactly the free periodic core and the two independent lines at the same relative phase for every L. The remaining 13 updates are a fixed finite truth table, evaluated in the replay by counting neighbours directly. This proves the delay extension given the finite checks.

The ideal lines need no infinite resources for any one deadline. For the full run, retain only |i| ≤ L+46 on each starting line. Any omitted point is too far in the first coordinate to affect the listed outputs by L+44 or the core through L+33. For the final calculation starting at relative ticks 30 and 31, |i| ≤ 16 suffices. These are causal cone bounds. The amount of prepared material and blank space may grow with the delay. We do not claim repeated service after the selected read.

## Where physical computation really is limited

**Selected additive rule.** Let x,p and the requested index s be independent fair bits. Require one fixed binary cell event to give x for s = 0 and p for s = 1. Allow any finite horizon, reference background and apparatus, with initial data and command contributions added separately over the binary field. Each contribution can be encoded arbitrarily within its own part. Linearity forces the output to have the form f(x,p) XOR g(s), also conditional on any independent apparatus seed. Its two possible answers across the two requests have constant parity. This matches the required parity on only two of the four input pairs. For each remaining pair at least one request is wrong. The ceiling is 6/8, or **75%**, attained by always giving x. For example x can propagate to a fixed exterior neighbour at tick one. Averaging independent seeds cannot improve this. With independent enable included, a fixed cell cannot compute e AND x either, by the same four-entry XOR test.

This does not mean the additive world hides the pair. With only the two sites A,B occupied according to x,p, the tick 1 bits at (−1,0,0) and (1,0,0) give x and p. At tick 3 the latter gives x XOR p. The check uses the unmodified three-step rule. The 75% bound concerns routing a requested answer to one place. Allowing an external switch between the two wires would change the task.

**Both laws.** Every argument of an update has the same i+j+z+t parity as its output. Induction makes each single cell event depend on just one sector. If each bit varies only in its own separate sector, no one cell can compute their parity for all inputs. Even with the request sent to both sectors a fixed output can get the requested bit right with probability at most 3/4 under the same fair independent labels, since half the time its target is completely absent. This does not forbid two physical output channels. It also does not apply to our same-sector construction, or without qualification to periodic lattices with an odd side.

## Quantum comparison

For a **single qubit as the entire transmitted system**, with no preparation-dependent side information or shared entanglement, the two-bit task has success at most (1+1/√2)/2, about 85.36%. To see this, write each two-outcome observable as cI + m·σ with |m| ≤ 1. For independent uniform labels the offsets disappear from the average. Optimizing each Bloch vector gives success at most

    1/2 + (|m₀+m₁| + |m₀−m₁|)/8 ≤ 1/2 + √2/4.

The last inequality follows by squaring and using the parallelogram identity. Orthogonal axes and normalized signed sums attain it. Here the observer can use a quantum measurement chosen by the request.

The rounded apparatus achieves 100% on the two retrieval requests, **with a larger resource**. Its four input states are perfectly distinguishable. In the notation of [round 8](../round8/REPORT.md#a-quantitative-test-without-known-partners), the two reading scores are one and the parity distinguishability is also one, witnessed by the physical XOR command even if only a single enabled action can be observed. The bound 1²+1² ≤ 1+1 is saturated. There is no violation of a quantum bound, no proof that the apparatus represents a qubit, and no inference of a Bell violation. Same-law implementation alone supplies neither a qubit capacity bound nor hidden parity.

## Failures and verification

- **A false positive is possible.** In a rejected layout put the XOR line in z = −3 with (T,a,b) = (19,−1,1) and the enable line in z = −4 with (22,−1,1), using the same travel direction. At L = 0 and e = 1 the proposed answer at (0,0,−2) is correct at tick 22, but the next bit at (0,0,−3) gives OR instead of XOR. This diagnostic motivated checking all actuator neighbours and substitutions in the working layout.
- **Fragility.** At the stored pair, flip one core bit in the active space-time parity, exactly one choice per site of the 18-site box. Use the earlier slice for odd spatial parity and the later for even. Through the enabled XOR action at tick 44, the wrong counts are 2, 10, 10 and 5 out of 18, respectively. These are 27 failures among 72 specified perturbations, not an estimate under a physical noise model.
- **Replay.** Run `python3 -I -B replay.py` in this directory with standard Python 3.10 or later. Compare its single JSON line with `expected.json`. Assertions check the periods, simultaneous readout, 16 copy substitutions, 32 final truth-table rows by direct integer rounding, and 64 full runs at delays 0 and 48 by a sparse forward update followed by exact reversal. All 256 gate substitutions are checked in the full runs. The additive bound is also checked over all 64 pairs of Boolean truth tables. Both implementations are by the same investigator. These checks support the examples, not a general theorem on all possible readers.

**Next question.** Can the law itself restrict reachable preparations so that separate reading scores remain high while even an active physical parity request stays weak? Specify a preparation mechanism and compare against joint readers with the same time, volume and signal budget. The present counterexample must be excluded by a derived physical condition for that proposal to work.
