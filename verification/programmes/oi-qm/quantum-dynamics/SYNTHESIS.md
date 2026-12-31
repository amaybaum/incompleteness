# What must an observer be able to carry into the next experiment?

**WP-2 · #2088 · conditional findings for owner review.** Goal link to #1973 M1–M5. The source audit uses only the specified Round 5 result at #2084. [Review record](REVIEW.md) · [Proof and replay inventory](VERIFY.md) · [Literature and limits of novelty](LITERATURE.md).

**Answer.** Round 5 already puts significant constraints on the gates it names. Its full hypotheses give tensor products, effects for existing readings, unnormalized conditional states on the remote system, channels for changes and unitary gates for contacts. These conclusions use its product, conditioning, extension and reversibility laws. A list of density matrices and local probabilities alone does much less.

The key remaining physical question concerns **replacement**. If I exchange one preparation or operation for another giving the same present answers, which future experiments must keep working? There are at least three independent tests of the proposed explanation by operational equivalence.

1. Can a directly prepared input replace a conditionally selected input from an entangled pair, with rates and branches retained? With a common positive joint output and the correct reference marginal, this identifies a quantum instrument.
2. Can we replace a measured state by its premeasurement state whenever the result was already certain? A connected spanning set of certain-result tests in each sector determines the Lüders instrument among quantum instruments.
3. Can a state at an intermediate time replace its entire physical preparation in future protocols? Two devices can agree on **every uninterrupted interval channel** and yield opposite certain answers after one swap. Relevant memory must be included or separately controlled.

The first comparison allows both a fine and a coarse parity measurement. The third can hold for either one. Thus even perfect consistency with spectators and ordinary sequential composition leaves a separate question about disturbance. Relative phases of alternative implementations are another independent datum. A universal requirement covering every possible extension already includes much of the conclusion one would like to explain.

## Dependency map

| Desired conclusion | Sufficient physical content in the model | Failure when a check is dropped | Evidence |
|---|---|---|---|
| Tensor structure, effects, remote conditionals and the classified gates | Real linear spans and product tests, both conditionals, labels, common records, strong link, three balanced questions and either last Round 5 hypothesis. Local maps obey conditional naturality even with spectators | Products alone miss the antisymmetric negative mode of partial transpose. Remote conditioning leaves the measured system unspecified | [Cell audit §§1–2](FROM-CELLS.md), analytical extension of a conditional theorem |
| Affine observable responses | Hidden mixture averaging and replacement of the two barycentric preparations for each label relative to a basis | Normalized squaring fixes pure states and changes mixtures. A hidden bit can select a different channel | [B §1](EXTENSIONS.md), proof |
| CP branches and one instrument | One common joint state per outcome on a suitable entangled test, correct summed marginal, and all reference slices with retained rates. Equivalent feasibility test in this model | An unobserved copy of the input label can fake a transpose on a spanning simplex. Even a CP sum need not have CP branches | [B §§2–4](EXTENSIONS.md), proof and examples |
| Which update | Calibrated positive maps retaining the reported sectors and preserving a generating family of compatible tests. Or CP plus connected spanning certain-return probes | Parity of two individual readings repeats perfectly and destroys coherence | [A](UPDATE.md), proof with scalar Lean component |
| Ability to implement arbitrary finite instruments | Coherently reusable calibrated gates, chosen fresh cells, enough space, wiring, terminal flag readout and ignoring unused wires | Deterministic fixed-size words without disposal miss a channel with negative determinant. Controlling only one measured wire misses amplitude damping | [Cells §§2–6](FROM-CELLS.md), proof |
| Successive answers | A sufficient retained state including relevant memory, one branch rule for an action across histories, ordinary conditional probabilities | An intervening swap reveals information invisible in isolated tomography | [D §§1–3](HISTORIES.md), proof and constructive test |
| Amplitude histories | Coherent implementation with specified relative phases, linear composition, one common sum over the selected paths, one incident normalization and a quadratic effect | Controlling $U$ versus $-U$ changes a port. Traversing one mask twice gives a third difference $4/9$ in standard theory | [D §4](HISTORIES.md), proof |
| Robustness through several uses | Specify who can intervene, the wires, preparations, reference systems, error metric and resets. Calibrate the same process used in the experiment | Infinitesimal marginal errors can accumulate to certainty. An apparatus that recognizes calibration defeats the comparison | [E](STABILITY.md) and [recorded histories](RECORDS.md), analytical bounds and scalar Lean component |

CP means completely positive. All maps involving quantum probabilities here act on **unnormalized** branch states. Conditional normalization after selection can be nonlinear. Nothing requires a globally finite universe, reversible microscopic law or an assumed elementary linear dynamics of all reality.

## Four conclusions worth testing first

### A different deadline changes which gates exist

A calibrated perfect recorder has blocks $U_0,U_1$ on its target. Give a lab a single such forward interaction, arbitrary fresh individual pure cells, arbitrary destructive one-cell projective tests, wire choice and feedback. Require a corrected physical qubit as output. At bounded depth, exact universal unitary control is possible iff the two blocks are **not both diagonal** in the common control basis. With almost-sure termination and finite mean, every perfect recorder suffices. Two transfers implement either identity or a bit flip with a known fair sign after phase correction. Waiting for the flip takes two blocks on average. Stopping after $m$ blocks can leave distance $2^{-m}$ from the desired flip.

This is an operational reduction of the gate supply, paid for by exact settings, fresh cells and timing freedom. For the full family of recorders, two eigenstate kicks, one inverse, give a half turn with no adaptive apparatus. Fresh wires and terminal readout then implement general finite instruments by isometric dilation. These are distinct resource packages. There is no global minimality assertion.

### Direct agreement is experimentally distinguishable from learning both bits

Read the two X signs after measuring parity on a pair prepared in $|++\rangle$. The probability of equal X signs is one for direct parity and one half for the two separate readings. Neither single wire, even with the label and a passive reference, suffices. Optimal equal-prior success with $n$ fresh uses is $1-2^{-n-1}$. After exact joint return tests on the four strings, a single extra binary frequency certifies the direct operation in the CP model. Without those tests, dephasing in the Bell basis can pass the same frequency check.

At a single input the sharp labeled trace-distance bound uses the mismatch $l$ and the greatest unselected disturbance $e$ seen by a compatible test. For $e+l<1$ it is $e+(1-e)(r+\sqrt{4r-3r^2})/2$ with $r=l/(1-e)$, otherwise one. There is no CP or linearity premise for this bound. Global certification needs more. With retention and calibration, the exact compatible-test criterion is generation of the Hermitian Jordan algebra for positive maps, or scalar common commutant for CP maps, separately within each sector.

### Repeated versus different questions reveal the strength

One qubit carries two uniform bits. Each reader is asked for one bit. Keep every launch. Write $B,S,X$ for four times the excess over chance of the first score and the second scores conditional on the same and different questions. Let $Q$ be the sum of squared first-observable Bloch lengths conditional on the designated common seed, then averaged over it. Treating a seed as unobserved private apparatus can change this quantity while preserving observed data. For the [specified interface](README.md) the exact feasible data are

$$
 B^2+X^2\le2,\quad S^2\le2,\quad B^2\le Q\le 2,\quad S^2+X^2+Q\le4 .
$$

Dropping $Q$ leaves exactly the first two inequalities. The best possible smaller success rate is $1/2+\sqrt2/5$. Optimizers at fixed first score have a unique joint table in the open nonzero-strength regime. At zero a biased coin may be hidden. At unit strength the output axes can coincide. Neither the seed nor an inaccessible dilation is identified by the scores.

The published optimum at fixed first success is confirmed. A separate published inference, equations (B4), (B5) and (14) in the two versions checked, fails under equal strengths alone. With common length $\eta$ the largest second success is $1/2+\sqrt{2-\eta^2}/4$. At $\eta=\sqrt3/2$ a simple device yields $0.77951$ then $0.77323$, exceeding the proposed second limit $0.76517$. [Details and corrected interval](STRENGTH.md). The original estimate is restored by a further orthogonality condition. A bound on the angle between the first axes interpolates sharply between these ceilings. Every feasible pair of average scores can be attained at its common strength without a shared seed. Some triples at fixed strength require a shared seed.

The Lean kernel checks the exact score region without $Q$, the finite complex instrument formula and upper constraints with $Q$. The restricted converse, equality classifications, external mathematical representation and literature audit are separate arguments. The [joint-law analysis](READERS.md) gives the actual probabilities, controls for false marginals and conditions under which extra resources change the answer.

### Exact calibration can be powerful and extremely fragile

Run the whole device once as a calibration protocol, feeding halves of independently prepared maximally entangled states to all slots, then repeat that whole protocol for probability estimates. Assume a finite causal quantum process with private memory initially independent of the lab, the same process during use, and genuinely classical outcome records. With an ideal instrument fixed at each slot, certainty in the tests of its labeled Choi support identifies every adaptive prediction iff **each instrument is extreme**. With exact full marginal states, the precise obstruction is a mixed earlier marginal followed by a nonextreme target. These are model identifiability results.

* For unitary targets, all-pass failure $\epsilon$ in that common experiment bounds every adaptive final distance by $\sqrt{\epsilon\sum_i d_i}$, capped at one, for slot dimensions $d_i$. The sharp leading squared coefficient is $\sum_i d_i/2$. [E §3](STABILITY.md) also gives the exact one-use frontier for unrestricted channels against a unitary.
* For Lüders measurements, multiply each dimension by the reciprocal probability of the least likely earlier ideal label sequence in that calibration. The sum of these terms replaces the dimension sum. The sharp leading squared coefficient counts the terms up to and including the last genuine measurement fully, and later terms at half weight. The formula for a genuine final measurement is strictly loose at small error with a nonempty identity tail. [RECORDS §§3–4](RECORDS.md) gives the exact finite-error optimization for schedules ending in a genuine measurement.
* Even with a single classical flag, a device can give the wrong final state only after $n$ zeros. Calibration can fail with probability $2^{-n}$ while a lab feeding zeros detects an error with certainty. A coherent private bit permits further accumulation with unchanged public answers. Repetition costs depend on which histories can be forced.

Thus the test for exact agreement has an error cost that depends on access to the apparatus and the cut at which it is inspected. The common experiment uses the quantum process model. Its success cannot establish that assumption itself.

## Ranked next investigations

1. **Derive a sufficient physical state at a cut.** Specify a microscopic source, record, wire and return paths. Compare conditional reference selection, direct preparation and time ordering after *every constructible continuation*, including earlier apparatus records. A hidden flag that survives any such replacement is a concrete failure. Determine whether conditional naturality follows from the physical rules for an actual selectable operation.
2. **Compare coherent and recorded calibration on the same apparatus.** Fix the usable ports and timing. Test whether coherent access to the premeasurement can reduce exponential cost without a trusted mode flag or an unnoticed extra wire. Determine the exact adaptive minimax cost when the tester can force chosen histories. Resolve the finite-error frontier with trailing identity gates.
3. **Independently replicate the published-strength audit.** Seek further primary-source checks and an independent matrix or laboratory replication. Retain each joint table, compare orthogonal and tilted axes, and bound the costs of leakage and imperfect input independence. Investigate robust interior rigidity with explicit margins away from both exceptional strengths.
4. **Extend the kernel boundary.** Prioritize the sharpness converse and operator equality cases, followed by the trace-injectivity and finite-memory theorems. Avoid treating numerical equality as a proof. Determine which reduced measurement and preparation settings an autonomous observer could calibrate and renew.

These recommendations require separate authorization for subsequent work. The present result leaves the physical origin, availability and renewal of those comparison operations open. No new premise or scientific acceptance is requested by this record.
