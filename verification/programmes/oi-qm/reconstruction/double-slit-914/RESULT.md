# Which physical distinctions can a double-slit receiver use?

**Goal link (§A.47).** Under [#914](https://github.com/amaybaum/incompleteness/issues/914) apply the [unchanged #1723 question](PLAN.md) to the path from preparation through recorded events to a later counter. Which observed effects survive if supplied inputs are removed? [Authorization](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7692267646) · [Predeclared tests](TESTS.md) · [Branch selection](SELECTION.md) · [Assumptions and removal tests](LEDGER.md) · [Reproduction](BUILD.md).

**Result.** The rounded lattice gives a concrete restriction on the joint use of two screen signals. It also gives a reason to reject the prepared planes as an established double slit. A disturbance can reach the screen through the nominally blocked centre. A calibrated wave, threshold cells and a later receiver permit several observed patterns conditionally. The same high-level features survive classical controls. Unique particle detection, usable path marking and the law of preparation probabilities do not follow from the supplied microscopic dynamics.

The most informative change from [#1938](https://github.com/amaybaum/incompleteness/blob/00377ebf083e497eeda6397c4c62b860f67428b2/verification/programmes/oi-qm/reconstruction/cumulative-access-1723/RESULT.md#L46-L68) is to fix a subsequent physical operation and ask which differences it can actually use. This produced two distinct tests. One depends on the inputs reachable by the detector. The other depends on which histories of the source and the detector can occur together.

**Evidence.** The standalone Lean files prove the discrete identities and finite models listed in [BUILD.md](BUILD.md). Applying those statements across different modules, interpreting the apparatus and extending finite averages to general laws are analytical steps. No experiment is a kernel hypothesis about nature.

## A screen restriction that does not require a threshold law

[The cubic calculation](L2.md) uses one freely evolving two-slice field. The units below are signed currents. The outer columns are two different screen sites. The aperture and mask shapes are **prepared**. There is no absorbing boundary maintained by the experimenter.

| Preparation | Through tick 2 | Tick 3 | Tick 4 |
|---|---|---|---|
| Centred mask, weak incident patch | 0, 0, 0 | 1, 1, 1 | 3, 3, 3 |
| Centred mask, vacancy | 0, 0, 0 | 1, 0, 1 | 2, 3, 2 |
| Mask shifted left, vacancy **or** weak patch | 0, 0, 0 | 1, 1, 1 | 3, 3, 1 |
| Mask shifted right, vacancy **or** weak patch | 0, 0, 0 | 1, 1, 1 | 1, 3, 3 |

**Derived in the finite preparation class.** At either shifted setting the entire three-site transcript, including the lag, is identical on vacancy and weak launch through tick four. Every subsequent computation confined to those records with the same auxiliary state gives the same answer. Keeping a perfect copy cannot help. Other sites, fresh contacts after tick four or an independent preparation record might help.

There is a stronger comparison across the rows. The centred weak signal can be separated from both shifted vacancies by comparing the two flanks. **Each flank alone, even with the centre and all its earlier readings, occurs unchanged in a vacancy.** An alarm path that fails to use one of the two decisive inputs can therefore be reproduced on one of those vacancies. This conclusion needs a common procedure and matched auxiliary stock, with no direct mask label.

[The general receiver test](S3.md) gives a quantitative version. Let $p$ be the centred weak alarm rate and $f_L,f_R$ the two shifted-vacancy false alarm rates. The excess $(p-f_L-f_R)_+$ lower-bounds the probability of a centred alarm that requires joint access in the precise sense of that test. The derivation does not price memory or fix an output encoding. Multiple, mobile or communicating readers are constrained only by which inputs reach an affirmative action. This is a restriction on a procedure receiving the prescribed screen data. A delivered mask command invalidates the cross-setting premise. Supplying the missing flank can remove the obstruction. The shifted within-setting collision remains.

**If only each reader’s marginal preparation is matched, the number of raw writes matters.** The cross-setting bound can be repaired by adding the expected excess of shifted-vacancy alarms over one on each vacancy. The correction vanishes with raw exclusion in the controls. A display reporting only the first alarm can hide exactly the information needed for this test. This links the general receiver result to the detector question.

**Why the field changes.** The direct disturbance reaches the central read at tick 3. A route from the launch through either aperture needs at least two steps to reach the opening and three more to return to the centre at the screen. Tick 4 is the earliest possible arrival at the corresponding flank. No tick-5 response is asserted. For the centred low launch a hole and the central bypass both contribute to the flank. Removing the outer mask even preserves nine local histories through tick three while changing the next response. One additional off-axis parent actually present in the next stencil restores predictability. This is a physical dependence on an omitted input. The law has no calibrated map to an electron phase, scale or emission rate.

## A single spot does not establish one raw event

[Threshold control](L3.md) · [Identification interval](L1.md) · [Wave and record model](MODEL.md).

* Squaring the centred current and accumulating ticks 3 and 4 gives doses $(10,10,10)$ on the weak input and $(5,9,5)$ on vacancy. With the **same** fresh gap in all cells, any gap above 9 and at most 10 rejects the vacancy and produces three simultaneous raw writes on the launch. A two-input coincidence register can still make one subsequent decision. Selecting exactly one receptive cell beforehand instead supplies exclusion in the initial stock.
* In a separate passive wave transfer control with six sites, a parity argument forces a miss or multiple writes in at least one of three settings for every common positive gap vector. The resulting worst-setting failure lower bound of one third is sharp for this control. It tests **exactly one** write. The transfer also has large losses. A classical shared stock can match the ideal lossy screen flags. This test does not rule out exclusive detection with losses or identify Bach’s event law.
* For five unresolved cells one preparation gives 1 then 4 writes, another 2 then 3. Each cell fires once in the block and both produce two spots with identical centroids. This ambiguity persists even with more aggregate evidence than the published images. The [sharp range](L1.md) depends on the specified image response. An accessible pre-merge read can resolve it.

The detector class can be tested before asking for probabilities. The gap of each cell must exceed every dose on which silence is required and be no larger than any dose on which it must write. Intersect these intervals with the actual support of the prepared stocks. This replaces an independence assumption with a compatibility test. It does not supply the stock law.

## What the physical counter can distinguish

[Gate arithmetic and timing](L4.md) · [Physical receiver](L5.md).

Two signals at ticks 0 and 3, or at 1 and 4, both give the direct display **1 then 2**. With gate half-width one, any one corrected partner time from 0 to 4 gives one isolated match on both histories. Supply partners at ticks 1 and 2 together. The first history produces two register increments. On the second both partners compete for one signal and neither increments the register. This experiment on a conditional circuit works for every positive integer half-width after the stated rescaling. One additional accessible partner time or a timestamp tap can also separate them.

There is an exact stopping rule for this receiver. Fix two deterministic records with equal length. Grant the same deletion-closed set of delivered pulse trains, the aggregate unmatched-signal count and the same available receiver operations. It suffices to agree on the unmatched totals for the one- and two-pulse subtrains to agree on the full coincidence response to every train. The reason is that each signal sees an interval of partner times. Pair overlaps determine the competition and the aggregate coverage. The initial displayed records, other outputs and control availability must also agree for complete operational equivalence. Agreement of separately sampled short-test distributions is weaker. A three-bit parity control breaks the inference.

Two further restrictions apply to erasure claims. Filtering by port before isolated-pair matching can increase counts relative to matching after pooling. The excess counts exactly the separately isolated pairs spoiled by a competing partner from the other port, under a common complete labelled pulse history with distinct identities for all delivered pulses, including those with equal timestamps. For unrestricted streams, deciding isolation for a signal at $t$ in all cases requires the corrected record through $t+2w$, where $w$ is the gate half-width. The last eligible partner may itself have another signal neighbour. Clock time alone is insufficient without a delivery guarantee. These conditions constrain the specified electronics. The publication supplies separate scans.

## Which-path information and erasure

A classical control with two polarization axes, quarter turns at the apertures and an orthogonally polarized partner produces a strong comparison. The two source classes shift the cross term in opposite directions. Ignoring the class suppresses modulation in a balanced mixture. The analyzer selects opposite subensembles. A classical label with the same correlation can drive the selection, and shuffling the label removes it. This first version has **no** path advantage in the joint polarization check even with maximal opposition. In the ideal quantum reference the two alternatives instead carry orthogonal joint markers and permit a perfect joint path read. The Walborn scans measure the coincidence patterns, without that additional path calibration.

[Detector stock control](L6.md) · [Reduction of calibration assumptions](S6.md).

Consider the specific alternative contacts within the W model. Let $A$ be the selected rate difference divided by the calibrated signed imaginary cross term, and $T$ the signed increment in the separate circular-signal and linear-partner path comparison divided by the offered single-slit dose. These use fixed opportunities. Neither is simply the visibility of a photograph. They are defined only at the nondegenerate calibrations in the branch reports.

* With sign balance, the stated local polarization laws and calibrated product reads, $A+T=1$. Sharing detector stock can change the pair from $(9/25,16/25)$ to $(3/5,4/5)$ while preserving singles and the relevant sums. A squared bound $A^2+T^2\le1$ survives arbitrary threshold dependence **under calibration within each source class**.
* Marginal calibration is weaker. A classical preparation can correlate polarization with the gap to firing while keeping that gap uniform. In the equal-slit subcase, let $L$ be the one-slit dose and $K$ the magnitude of the imaginary cross term. The same prepared law can yield $A=T=1$ over $0<K\le L$ under the conditions of S6. This is a coefficient normalized by $K$, so the response can be far below full modulation. Different subsets of the launches supply the two capabilities.
* This bypass has a limit. With a uniform aggregate gap, the stated conditional sign balance, marked total and response assumptions, overlap of the two required input ranges prevents both maxima for $L<K\le 2L$. At $K=2L$ a certified deficit is $2(1-A)+(1-T)\ge 5/16$. In particular, $A=1$ then implies $T\le 11/16$. The lower bound need not be optimal. The full angular range, gap distribution, cross term, path read and matching hypotheses are **not** measured by the published eraser scans. This is a conditional restriction on a classical competitor, with no general quantum conclusion.

The important physical distinction is between the distribution obtained when a detector is calibrated separately and the distribution of its ready states on the actual prepared inputs. Correlated stock is an extra resource. The example also depends on comparison of distinct settings and on which losses, residual signals and source records are available. If a broader reader can see the class label, the operational comparison must include it.

## Comparison with the experiments

The [forward account](MODEL.md) uses one time-ordered interface per apparatus with the [separate calibrations](L1.md). Fitting and derivation are distinct. No new experimental data were collected or digitized.

| Observation and comparison | What the conditional model can account for | First unresolved physical link |
|---|---|---|
| [Bach, Figs. 1–2 and S2](https://doi.org/10.1088/1367-2630/15/3/033018) | The wave control permits multiple orders, with a central period about 42.5 µm using the direct microscope pitch and supplied wavelength. Reflection symmetry exchanges the weak side structure. The thin relay misses the reported +2080 nm transition. | The prepared lattice does not establish slit transmission. Edge phases, mask position, coherence, and imaging response preclude a calibrated numerical prediction. |
| Bach, Fig. 3 | Dilute independent local firing can approximate the normalized drive in the exactly-one subset. A localization rule can give one spot even when several cells fired. | The five nested counts give no launch denominator, raw multiplicity or gap law. Pixels and detector transitions are different levels of the apparatus. |
| [Walborn, Figs. 2–9](https://arxiv.org/pdf/quant-ph/0106078) | Opposed selected patterns and approximate recombination are compatible with classical sorting. The balanced ideal misses the Fig. 3 residual. Order reversal alone leaves the ideal isolated comparison unchanged. | The delayed arm also changes aperture. All panels require coincidences. No matched all-signal marginal, per-pair path read or source-conditioned calibration is supplied. |
| [Dürr, Figs. 2 and 4](https://doi.org/10.1038/25653) | An unread orthogonal component can suppress the cross term. Phase noise can also remove pooled contrast. An independent translation large enough to attenuate a Fourier component costs envelope variance. | An internal tag is assumed in the component model. Neither the reported absence of resolved fringes nor the absence of discernible broadening supplies an exact zero or a numerical exclusion of all disturbances. |

## Disposition

**Derived.** Within the declared preparations we have a concrete lattice restriction, a class of physically specified counter actions, and conditions for classical replacement or failure. **Additional premise.** The wave transfer, readout, detector and joint preparation alternatives are conditional wherever the ledger says so. **Incompatible.** The tested reduced descriptions fail for the stated comparisons. No theorem excludes OI or all classical controls. **Unresolved.** Nothing here selects the quantum structure, sources a native record law or establishes universal cumulative inaccessibility.

The earliest missing bridge is a physical rule connecting the prepared field to actual detector and marker inputs, including which auxiliary states are jointly reachable. Without it, fitting the later reports leaves the origin of the event law undecided. These results preserve the OI-superset objective. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. No successor execution, premise adoption or merge follows.
