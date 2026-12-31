# From a possible resonance to a local edge and an accepted count

**Goal link (§A.47).** For [#914](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7696971209) and [#1723](https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7688625361), when could a retained distinction change a later physical action? This is the analytical connection between the [fixed tests](TESTS.md) and the [four instruments](PLAN.md). The detector comparison below uses supplied signal histories. No event distribution or transfer between apparatuses is presumed.

## One attempt, several physical questions

Let $h$ include preparation, source, prior exposures, device and bath histories, returns in flight and clocks. For each fixed apparatus run its permitted interventions on the same offered domain, evolving the affected variables. Keep pre-trigger and out-of-window records separately. A stratum with an unknown launch denominator stays in counts per exposure. The G denominator is actual PM1 gates, including dark starts. It gives no total number of emitted pairs.

For a site $i$ distinguish the following.

1. A level meets the chosen proximity test. A justified isolation estimate is a further requirement for the paper's two-state approximation.
2. The relevant detuning remains inside its band until the stipulated time. Initial eligibility alone says nothing about the path.
3. An interaction irreversibly captures something or produces a usable local signature. A reversible localized excitation need not yet be either of these. Record the earliest readable analog mark even if a later stage fails.
4. Power, transduction and delivery permit a breakdown and a fresh local edge. Count all contacts including tied edges before any merging.
5. The receiving electronics actually use a pulse before the deadline. A physical action also requires routing, power, timing and readiness.

If $I_i(h)$ is the indicator of the **only** fresh edge being at $i$, a model's unconditional location rate is $\sum_h p(h) I_i(h)$ for normalized finite start weights. Keep distinct counts for no edge and multiple edges. Where the display hides membership in these classes, even an accurate distribution of displayed positions leaves the raw law open. For any proposed resonance route the chain rule uses each factor conditional on the earlier stages on that same ensemble. Add separate histories for other routes, including dark activity. Do not multiply single-site marginals to infer a joint law or normalize by the number of successes to remove misses.

## Conditional contact with the shared supply

[Earlier two-tick comparator](https://github.com/amaybaum/incompleteness/blob/dd62b61b28c3d1dbabd0e788b42f831d1e60e5f9/verification/programmes/oi-qm/reconstruction/slit-preparation-914/L3.md#L1) · [fixed-profile response](https://github.com/amaybaum/incompleteness/blob/dd62b61b28c3d1dbabd0e788b42f831d1e60e5f9/verification/programmes/oi-qm/reconstruction/slit-preparation-914/MODEL.md#L21). The resonance paper gives no conversion from a level excursion to the electronics. To locate precisely where that matters, use the following specialization of the existing pulse control. It grants neither a unique microscopic signature nor a distribution.

* Start with two armed regions, an empty delay line, zero precharge and no background for this conditional subcase. Preserve all four patterns of delivered signatures, including silence. Missing, failed, earlier, dark or staggered pulses must be retained in a full history. No estimate of their incidence is available.
* An actual local signature at time $t_i$ with input size $J_i$ contributes cumulative dose $D_i(s)=\eta_i J_i F_i(s-t_i-\ell_i)$ in detector units. Here $\eta_i$ is the fixed conversion including loss, $\ell_i$ is the causal delay and $F_i$ a nondecreasing cumulative profile from zero to one. A failed conversion contributes zero and remains logged. Add overlapping contributions at a cell only under the borrowed linear response. None of these conversion inputs follows from $|\psi|$.
* Keep the same powered comparator, inclusive gap $G_E>0$, independent edge latches, two-sample buffer and common drop $\kappa T(s)$, where $T$ includes every loaded region. At action $s+2$ write each still-armed cell satisfying $D_i(s)-\kappa T(s)\ge G_E$. Keep charging after disarm, drain all returns and count earlier captures through any later suppression. Removing the cross-load retains $\kappa D_i(s)$. The inherited one-step delay uses $T(s-1)$.

**Analytical diagnostic.** Use a single synchronized step arriving at sample $s$ with conditional doses $P\ge Q>0$ if delivered, zero beforehand. Require sufficient capacity and power. Restrict this illustration to $0<\kappa<1$, with sole-site sensitivity $G_E\le(1-\kappa)Q$. Both sites must be live on their separate controls. On the two-signature row the first site alone writes precisely when
$$
Q-\kappa(P+Q)<G_E\le P-\kappa(P+Q).
$$
Both upper bounds must hold. These are the two inclusive voltage comparisons and the strict rival miss. The intersection with sole-site sensitivity and positive gap is nonempty exactly for $P>Q$ and $P>\kappa(P+Q)$ in this domain. Indeed both upper bounds must be positive, the first must exceed the lower bound by $P-Q$, and the sensitivity bound exceeds it by $\kappa P$. The fixed circuit earns credit only within the intersection. Equal simultaneous leaders cannot give a singleton.

| Delivered step history, in that intersection | Common return | Cross-load cut | Common return one step late |
|---|---|---|---|
| Neither | Quiet | Quiet | Quiet |
| First only | First | First | First |
| Second only | Second | Second | Second |
| Both | First | Both | Both |

Every listed write is at $s+2$. On the late row the prior total is zero, so each positive dose crosses before the correction. Delaying just the cross term also permits both by sole-site sensitivity. On undelayed histories the step is held and no new competing crossing appears. For a general pulse one must instead check the entire time course and concurrent loads. A small but early signature can commit before a stronger return. No seconds-to-ticks conversion or physical gap is inferred. The inherited lattice gap 10 remains silent on [its own history table](https://github.com/amaybaum/incompleteness/blob/dd62b61b28c3d1dbabd0e788b42f831d1e60e5f9/verification/programmes/oi-qm/reconstruction/slit-preparation-914/S4.md#L1).

**Interpretation.** If the only supported delivered patterns are separate singletons and misses, both sites can work without shared inhibition. This shifts the question to the absence of a joint delivery, including whether the underlying preparation, survival, one-excitation restriction or later loss already enforces it. A physically supplied pair of unequal signatures could instead leave work for the shared circuit, as on the fourth row. That row is an apparatus control outside the isolated single-resonance approximation. If the signatures document two prior captures, both persist in the accounting. No subsequent circuit can explain their exclusion. Silence, or even a uniquely displayed location, cannot settle these alternatives.

## What can be confronted with the papers?

[Prior apparatus comparisons](https://github.com/amaybaum/incompleteness/blob/dd62b61b28c3d1dbabd0e788b42f831d1e60e5f9/verification/programmes/oi-qm/reconstruction/slit-preparation-914/MODEL.md#L1) · [references and equations](PLAN.md).

### E · Controlled apertures

Keep the 600 eV preparation, collimation, two openings, 240 µm propagation to the translated mask and [downstream transfer](https://github.com/amaybaum/incompleteness/blob/dd62b61b28c3d1dbabd0e788b42f831d1e60e5f9/verification/programmes/oi-qm/reconstruction/double-slit-914/MODEL.md#L31). Varying the [common phase](L1.md) requires an intervention. Moving the mask changes both fields. Keep all rejected modes and loaded cells. The earlier material permitted early covered passage. Its weak launch failed the live bare control. Neither defect is repaired here.

Retain opposite weak orders at the two extreme settings, −120 nm troughs and peaks, and the +2080 nm discrepancy. The 5 µm scan and summed image have visibility fits $0.819\pm0.032$ and $0.477\pm0.0034$. Successive samples supply no simultaneous load. The changed zoom counts accepted localizations. [Multiple writes](https://github.com/amaybaum/incompleteness/blob/dd62b61b28c3d1dbabd0e788b42f831d1e60e5f9/verification/programmes/oi-qm/reconstruction/double-slit-914/L1.md#L15) can survive agreement of stronger projections. No calibration from a resonant level to a pulse, phosphor and localized spot is supplied. No new histogram fit or incident flux is inferred.

### W and D · Access to an already prepared relation

Use the physically delivered W coincidence counts at each stepped position. Compare $(N_4+N_5)/800$ with $N_3/400$ per second in the ordinary series, and $(N_8+N_9)/1000$ with $N_7/500$ in the delayed series. Subscripts denote Walborn figures. Require matched phase, flux, efficiency, timing, acceptance and accidental accounting within a series. The partner geometry changes. Preserve the residual in Fig. 3. Ordinary near-closure and opposite conditional modulations alone supply no unfiltered signal singles or simultaneous event-specific labels.

Reuse the [prompt linear receiver comparison](https://github.com/amaybaum/incompleteness/blob/dd62b61b28c3d1dbabd0e788b42f831d1e60e5f9/verification/programmes/oi-qm/reconstruction/slit-preparation-914/MODEL.md#L37). With $B$ the direct term, $C,Z$ the quadratures and $m$ a classical imbalance, the unmarked, unread marked and two sorted rates are proportional to $B+C$, $B-mZ$, $(1-m)(B+Z)/2$, $(1+m)(B-Z)/2$. A classical stored sign suffices for these sorted responses under that calibration. A shuffled independent balanced label gives equal halves in expectation. Duplicating an uninformative label supplies no correlated split. Unread marking can suppress contrast without any later read. A schedule can reveal the orientation. Mistiming can alter a pooled coincidence with earlier records fixed. Preserve every cross-opportunity candidate and the [receiver closing time](https://github.com/amaybaum/incompleteness/blob/dd62b61b28c3d1dbabd0e788b42f831d1e60e5f9/verification/programmes/oi-qm/reconstruction/double-slit-914/L4.md#L1). These rate forms cannot simply be imposed on memory-dependent streams.

[L5](L5.md) tests a local classical register after an unreported arrival. Direction registers in one detector are neither W partner channels nor G outputs. Phase preparation, a powered latch and unit-by-unit addressing are additional resources. Earlier taps, helpers, returning records, paid resets or extended deadlines change the comparison. A partner sign needs a source.

For D retain both Bragg outputs and the 1 ms fluorescence gate. The 105 µs and 255 µs untagged fits are $75\pm1\%$ and $44\pm1\%$. At 105 µs no fringes were resolved with the internal marker unread. The two selected components each give about half yield. Orthogonal tags remove the quadratic cross term even for a vector wave. Phase averaging or a sham record with that noise can remove pooled contrast while leaving the selected tag test unexplained. Keep independent translations and their [variance cost](https://github.com/amaybaum/incompleteness/blob/dd62b61b28c3d1dbabd0e788b42f831d1e60e5f9/verification/programmes/oi-qm/reconstruction/double-slit-914/MODEL.md#L78) at matched resolution. No quantitative exclusion follows from undiscernible broadening alone. D tests upstream suppression. It supplies no rotated erasure contact.

### G · Two triggered counters

Keep [the apparatus in Figs. 1–2](https://www.cpt.univ-mrs.fr/~verga/pdfs/Grangier-1986.pdf#page=2), two timing analyzers, third monitor, 4.7 ns lifetime, gate near 9 ns, dark starts and accidental cascades. Gate superposition within 0.1 ns does not time the fastest influence on either detector. [L3](L3.md) distinguishes raw, qualifying and serviced outcomes. [L6](L6.md) applies where fixed common and own inputs suffice at the tested stage.

The common-intensity model of Eqs. 2–7 yields $\alpha\ge1$ for positive singles with the stated linear singles and product coincidence law. At one point the authors counted nine coincidences against at least 50 in that comparator, reporting $\alpha=0.18\pm0.06$ (one standard deviation). These are registered outcomes. Preserve the measured rates and uncertainty in [§3](PLAN.md). No imputed missing singles rate or exact ensemble expectation follows.

The quantum reference already omits a same-cascade double. Preserve extra cascades. Require one detector rule across the Fig. 2 rates and the p. 177 diode control, allowing documented differences in inputs. Matching trigger and singles probabilities need not match full histories. Require the opposing output modulation and high visibility separately in the interferometer configuration. The joint weights, assignments, latency bounds and phase transfer needed to predict both are unavailable. There is no Bell comparison here.

### Fixed pulses with one displaced gate

For the clock control in [§5](PLAN.md), hold every input, edge and shaped STOP time fixed relative to its PM1 trigger after travel corrections. Keep the nominal raw interval $[0,w)$ on both arms as in [L3](L3.md). Move only the reflected STOP qualification window from $[0,w)$ to $[\delta,w+\delta)$, with $0<\delta<w/2$ in ns. Use separated gates with padding beyond $w+\delta$, ready service, one increment per qualifying arm and joint service exactly on two increments. Retain every start, including empty and dark gates, and log every out-of-window pulse. This control uses at most one STOP per arm.

| Offered mass | Transmitted time | Reflected time | Qualified pair before | After |
| --- | --- | --- | --- | --- |
| $x$ | $w/2$ | $\delta/2$ | 11 | 10 |
| $y$ | absent | $w+\delta/2$ | 00 | 01 |
| $z$ | $w/2$ | $w/2$ | 11 | 11 |
| $1-x-y-z$ | absent | absent | 00 | 00 |

These are hypothetical nonnegative weights over all starts. The two singles rates and the coincidence rate change from $(x+z,x+z,x+z)$ to $(x+z,y+z,z)$. For $x=y>0$ the singles remain fixed while the coincidence rate drops by $x$. The first change is at local qualification. This example needs no earlier inhibition, avoids endpoint ties and assigns no such timing error to the experiment.
