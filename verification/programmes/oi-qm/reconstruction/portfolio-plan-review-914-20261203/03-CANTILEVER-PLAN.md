# Cantilever probability selection source assessment

**Goal link.** Determine whether a physically calibrated preparation supports one bounded, native test of probability selection, with complete successive records. [BORN-SEL #1059](https://github.com/amaybaum/incompleteness/issues/1059) · [Owner authorization for independent plan review](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7383778847)

## One candidate and its control

Use the underdamped thermally coupled AFM cantilever of Le Cunuder et al. Compare its reported 2 ms shaped force protocol with the reported step protocol to the same force. Extract the actual mass or stiffness-frequency calibration, damping, bath temperature, time cuts, position sampling and method of inferring velocity from the primary paper. Identify what the position observations, a calibrated Langevin model and its assumptions each support. In the linear additive-drive description, the drive controls the mean. The centered distribution and lagged correlations require separate bath, initial-law and recorder evidence. [Le Cunuder et al., Fast equilibrium switch of a micro mechanical oscillator](https://arxiv.org/pdf/1606.02453v1)

## Native admission and successive records

Compare that single candidate with the existing two-port oscillator fixture, under one fixed admitted OI update if such a mapping is evidenced. Account for the physical force waveform and setting path, bath and residual state, incident preparation, timing, recorder, resolution, preparation/read disturbance, resources and one reuse. The fixture's oscillator modes and prescribed contact times supply the conditional control. Find the first missing link if the matching preparation, drive, bath and recorder cannot be supported together. Use the earlier Q2R and pressure-release negatives as source-admission controls. [Shared oscillator fixture](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/verification/programmes/oi-qm/reconstruction/two-path-interference-914-20261202/SHARED-FIXTURE.md#L5) · [Q2R #1709](https://github.com/amaybaum/incompleteness/pull/1709) · [Pressure release #1711](https://github.com/amaybaum/incompleteness/pull/1711)

If the source chain qualifies, assess one defined native successive readout with fixed timing and detection law calibrated independently of the target probabilities. Include every eligible attempt, failure flags, no read, full first and second records, settings and any retained bath or controller state. Check dependence on preparation and on prior outcomes across reuse. Separate evidence for an invariant law from evidence for selection across admitted preparations on the tested horizon. Book section 18.2 supplies a candidate equilibrium interpretation. [Book section 18.2](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/book/ch18-beyond.md#L30)

## Four separate verdicts

| Criterion | Required evidence |
| --- | --- |
| Mean-position control | Calibrated physical response to the two force operations and stated uncertainty. |
| Complete statistical preparation | Justified joint position-velocity and relevant residual-state law at the preparation cut, with assumptions and resolution identified. |
| Complete successive records | A physically executed or source-qualified successive interface with its failure-inclusive joint law, correlations and reuse resources. Label any conditional model evidence at its own level. |
| Quantum selection | An independently motivated mechanism for the probabilities of a specified quantum comparison, including its successive laws and a classical control. Fix the comparison and calibrations independently of agreement with the target. |

A positive result in the first three rows is preparation, statistical or record evidence at the corresponding level. If the source offers no credible path to the fourth criterion, retain the cantilever as a classical control and end this candidate assessment there.

## Review and authorization

This is one bounded paper source assessment. BORN-SEL C1 and C2 remain deferred. Any missing mapping is a result, and a separate decision is required for additional models or apparatus. Obtain independent plan acceptance and return for the execution decision.
