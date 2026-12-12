## #914 | One independent non-author review completed

**ACCEPT Revision 1 for a separate owner decision.** The [original plan](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7645746105) and [review authority](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7646259061) remain separate from this revision. The review requested defined control arms, a common observable record and simultaneous feasibility within the first 10 minutes. I incorporated those changes and the reviewer accepted the exact text below in that same review.

**Goal link (§A.47).** Assess whether the classical carrier can match the response of the same supplied quantum detector while passing the independent controls. Both source coverage and admissibility remain untested. The plan is unfrozen and execution awaits approval. No trials or further Lean work.

Each SHA-256 covers only the UTF-8 contents of its block, including the final LF.

### Accepted proposal, PLAN-r1.md

`0519ae73fa8f8acd3ab71692fcd6017b0f8b8d2e57a33cbc57dac0c68805d002`

````markdown
# #914 | Can classical feedback reproduce the ordered response of one detector?

**Revision 1 for decision, 12 December 2026.** Planning only under [section D](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7645498408). [Review authority](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7646259061) covers the [original](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7645746105) and this response within the same review. Await separate freeze and execution approval. Proposed cap of 50 minutes of paper analysis, including a 10-minute admission check. No experiment, simulation, new Lean build or change to the physical premises.

**Goal link (§A.47).** Decide whether a signed excitation and relaxation measurement can discriminate an ordered fluctuation law from a classical carrier with a calibrated return path. Both descriptions use the same supplied quantum detector. The rival has a classical carrier. This comparison does not test a fully classical realization. This is a question for quantum reconstruction under #914. It leaves the native instrument gate intact.

## Why this comparison

[#1902](https://github.com/amaybaum/incompleteness/blob/b95bd3fc815cd824cfe589cd5a2babd6e3e66442/verification/programmes/oi-qm/reconstruction/boost-vac-1739-20261212/RESULT.md#L108-L118) admits a classical Gaussian field at the same spectral shape. [Clerk et al., Eqs. 2.5–2.7 and Appendix B](https://arxiv.org/abs/0810.4729) give the standard signed-frequency transition comparison. [Wang and Clerk](https://doi.org/10.1038/s41467-021-26868-7) discuss the response induced by the probe. A prescribed random unitary drive on a two-level detector is too weak a control by itself. A causal response to the detector could imitate the proposed signal.

The question is whether **one** classical implementation fits the independently calibrated disturbances, the return response and all the recorded arms together. Reuse [#1810's detector and energy accounting](https://github.com/amaybaum/incompleteness/issues/1810#issuecomment-7507900391). Leave gravitational counting, boost symmetry, H-FLOOR and the origin of the detector outside this unit.

## Fixed model and target

Compare expansion coefficients through order $g^2$ at fixed times, with a real weak coupling $g$. Use a two-level detector of fixed gap with excited state $+Z$ and ground state $-Z$. Set $X_1=\sigma_x$, $X_2=\sigma_y$ in the interaction picture. Use the same input-independent ready stock for all policies. After the common herald choose the arm and preparation independently of the carrier. Reveal the fresh sign $s=\pm1$ to the second switch only after the first contact. Do not supply the private arm label or input to the carrier.

- **Benchmark.** $U_s=\exp(-i s g X_2\otimes B_2)\exp(-i g X_1\otimes B_1)$ for centered Hermitian smeared variables in a fixed supplied field state initially independent of the detector. State domain and moment conditions for the expansion. Bounded operators suffice for a witness. This is a two-kick benchmark. No long-time rate, zero excitation or exact continuous-time reduction is presumed.
- **Rival.** Outside the detector only classical data travel between contacts. Draw centered real $(u,v)$ with any common positive semidefinite covariance and finite second moments before the run. First apply $\exp(-iguX_1)$ and the square-root instrument with effects $(I+y g m X_1)/2$, $y=\pm1$, $|gm|\le1$. Given the detector state, its bit probabilities have no other dependence on the kicks. Then apply $\exp[-isg(v+b y)X_2]$. Allow real $m,b$ of either sign, including zero. Charge the disturbance, feedback work and the random drive. A single law and instrument must serve all arms. No claim about general classical feedback follows from failure of this class.

In the test arms prepare either energy eigenstate and read final energy. Define $p_{\downarrow,s}$ and $p_{\uparrow,s}$ as flip masses per attempted run under the respective preparation and sign policies. Retain unready and failed attempts. The statistic is
$$
 D=\tfrac12[(p_{\downarrow,+}-p_{\uparrow,+})-(p_{\downarrow,-}-p_{\uparrow,-})].
$$

## Independent calibration arms

Use fresh runs and retain the full raw laws. The controls below are operational definitions. Check what they identify under **each** model before fitting $D$. Never use the test-arm flips to fit the return.

| Control | Operations and retained statistic |
|---|---|
| Off | Keep timing, preparation and analysis. Disable both couplings, bit instrument and return. Record the baseline for each readout, including dark events. |
| First alone | Use the first contact including its instrument where present. Disable the second kick and return. Prepare $+Z$ and read $Z$. Use the change of mean from off. |
| Second alone | Remove the first contact and its instrument. Retain the second contact. In the rival use a fresh fair bit independent of the kicks, sign and detector in place of $y$, at unchanged gain $b$. Prepare $+Z$ and read $Z$ for both signs. |
| Symmetric cross term | Keep both contacts and axes. Prepare each $rY$, $r=\pm1$, and read $X$. Use $\frac14\sum_{r,s}rs\,\mathbb E[X\mid r,s]$ in the ideal benchmark. Check its sensitivity to the symmetrized cross term and account for any instrument contribution. |
| Causal return | Replace the first detector coupling by a calibrated scalar drive $a=\pm1$ with the same first pulse. Use $\exp(-igaB_1)$ on the benchmark. In the rival use the same $u$ phase with $X_1=a$ and bit law $(1+y g m a)/2$. At contact two use a fresh independent meter with the same $X_2$ coupling, prepared $+Z$ and read in $X$. Take $\frac14\sum_{a,s}as\,\mathbb E[X\mid a,s]$. Calibrate the sign and gain of the meter separately by a known positive and negative rotation about $Y$ with the source off. |

The single-contact controls measure **total detector disturbance**. They do not separately give the variance of a bare force. Allow all divisions of noise among the drive, bit acquisition and return consistent with the controls, without double counting. Keep the source preparation, smearing, timing, switch magnitudes, detector axes, gain and readout maps fixed across arms except for the named replacements. Transfer from a scalar drive and meter to the restored detector must follow from the specified common couplings or be identified as an extra conditional assumption. Independent physical evidence for this transfer is a separate requirement. An arbitrary arm-dependent gain defeats the comparison.

## Record boundary

The minimal benchmark supplies ideal heralding, preparations and signed final readouts. Its observable ports are those flags, settings, switch commands, timing and readouts, shared by all cooperating readers. All may copy and pool the full transcript or compress it. There is no intermediate meter or export port on the field, kicks or controller in this benchmark. This is a supplied interface restriction. A physical use must justify it independently.

Keep any unreadiness, failures, no click, loss, false counts, continuing outcomes and readable energy or work records in the raw joint laws. The displayed means use ideal policy arms. With imperfections use unconditional signed masses per scheduled attempt and give explicit error bounds or retain only the ideal conclusion. List the detector energy change, source exchange, feedback, preparation, reset and switching costs, distinguishing recorded quantities from unknown flows. Never infer a measured work record from the two unitaries alone.

If any reader can access $y$ or its consequences through another channel, include that record. Require an operationally corresponding port with specified timing, disturbance and joint readout on the benchmark. No such port is implied by $U_s$. An observed difference of port availability or calibration is an apparatus discrepancy. If the counterpart or its disturbance is unspecified, the exposed case remains unresolved. Do not trace out an available record, append an artificial bit to the target or start a new model search.

## Decision and stop rules

- **Admission, first 10 minutes.** Check for a direct existing representation, including [Wiseman's feedback theory](https://doi.org/10.1103/PhysRevA.49.2133), against the two finite kicks, the scalar and meter arms, complete records and calibration transfers. If established results settle this exact question, cite and stop. Check within these 10 minutes that an attainable benchmark and at least one rival with a nonzero return can satisfy the same calibration arms simultaneously. Require a defined common record interface and explicit access restriction. Stop at 10 minutes or earlier if the common class is empty, only degenerate, undefined or unsupported. Record a control failure or unresolved condition as appropriate. Retain the physical gate.
- **Remaining 40 minutes.** Only after admission, characterize the entire feasible class for those common controls. If the calibration already fixes the test contrast in both models, identify the redundancy. Seek a common countermodel first. Compare the second-order coefficient of $D$ with the feasible range over every calibrated rival. Preserve any pointwise versus uniform dependence on input laws.
- **Findings.** A full match requires all comparable joint laws to the claimed order and consistent resource accounting. A match of $D$ alone defeats that statistic but leaves complete equivalence open. A separation requires an attainable coefficient outside the entire calibrated range and attribution to ordering after excluding control, access and apparatus differences. If any step is unsupported, report the exact unresolved condition. Claim finite-strength discrimination only with error and remainder bounds below the margin. No result establishes universal field quantization or derives the detector.
- Give the §A.47 status of physical controls, calibration, access and statistical claims. Distinguish derived, additional premise, unresolved and incompatible within the named class. [#1905](https://github.com/amaybaum/incompleteness/pull/1905) motivates charging compressed returns. Do not repeat that investigation.

**Formalization and authority.** Only if genuinely new reusable mathematics survives, identify a Lean proposition for the resulting criterion. The operational reduction and novelty come first. No formalization, new apparatus, wider mechanism search or trial. Freeze and execution require a separate owner decision on the accepted digest. One independent result review would follow execution. Physical measurement sourcing remains **NOT PASSED**. Stage 1 and Q2R remain stopped.
````

### Signed plan review, PLAN-REVIEW.md

`52207fec7c13afc5b72166899f183000adea293f742214e59dac79150e2bbc8c`

````markdown
# #914 | Independent review of the ordered detector plan

**ACCEPT Revision 1 for the owner's separate freeze and execution decision.** I verified the SHA-256 of `PLAN-r1.md` as `0519ae73fa8f8acd3ab71692fcd6017b0f8b8d2e57a33cbc57dac0c68805d002`. Acceptance applies only to this text.

**Goal link (§A.47).** For [#914 quantum reconstruction](https://github.com/amaybaum/incompleteness/issues/914), decide whether the proposed observation can distinguish fluctuation ordering from a calibrated causal return to the same detector.

I verified the [original proposal](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7645746105) at SHA-256 `e89156422945151bfd3c43754cfb87669c1a202645b6a0520c38bd0d97b92291`. Within the [one authorized review](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7646259061) I requested explicit control operations, a common observation protocol and retention of the original admission deadline. The author's revision resolves those issues.

1. **Source reuse.** [Clerk et al., Eqs. 2.5–2.7 and Appendix B.1](https://arxiv.org/abs/0810.4729v2) treat transition rates. [Wiseman's continuous feedback theory](https://doi.org/10.1103/PhysRevA.49.2133) is a relevant starting point. A rate or unconditional evolution formula alone leaves the joint records and calibration transfer open. The proposal establishes no direct reduction of all arms to an existing result. If a source covers the finite contacts, interventions and accessible laws with one common implementation, cite its scope and stop. Novelty remains open.
2. **Common calibration.** Off and single contacts define baselines and total disturbances. The transverse readout gives a separate cross check. The signed scalar intervention and independently calibrated meter avoid fitting response to test flips. The common couplings specify what must transfer. Physical transfer still needs evidence. Whether these controls identify the intended quantities and admit a common nonzero return remains to be demonstrated.
3. **Fairness.** The rival allows correlated drive noise, a disturbing measurement and a causal return. The fair independent substitute bit keeps the second-only control from silently removing return noise. Requiring one law across arms and allowing all compatible noise allocations avoids both refitting and double counting. The square-root update and one-bit return limit any exclusion.
4. **Joint records.** Pooling every readable record, including failures and work readings, gives cooperating observers a common comparison under the stated access restriction. A readable controller output requires a corresponding timed observation and its disturbance on the target. An unspecified counterpart leaves that case open. A demonstrable port mismatch identifies an apparatus difference.
5. **Attribution.** Check whether calibration already determines the contrast. A separation requires an attainable target outside the entire calibrated range after excluding independent apparatus differences. Matching the contrast alone cannot establish agreement of the joint laws. A finite-strength claim also needs error and remainder bounds below the margin.
6. **Physical scope.** Both sides use a supplied quantum detector. The rival tests a classical carrier with that detector. Neither outcome settles fully classical realization, universal field quantization or native sourcing.

The proposed **50 minutes on paper** include the first **10 minutes** for source coverage, access and simultaneous calibration feasibility. Stop there or sooner on empty, degenerate, undefined or unsupported controls. Only after admission may the remaining 40 minutes be used, seeking a countermodel first. A Lean proposition is warranted only if new reusable mathematics survives.

I performed no admission check, model calculation, trial or Lean work. This review grants no execution authority and adds no physical premise. Physical measurement sourcing remains **NOT PASSED**. Stage 1 and Q2R remain stopped.

Signed by Codex `/root/ordered_plan_review`, independent non-author reviewer, 12 December 2026.
````
