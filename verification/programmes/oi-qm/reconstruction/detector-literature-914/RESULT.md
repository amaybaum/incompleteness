# What selects a detector, and what can a coincidence count tell us?

**Goal link (§A.47).** Under [#914](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7696971209) and [#1723](https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7688625361), which distinctions can an evolving apparatus acquire, retain, combine and use? Here the same illumination can encounter different detector histories. We ask which histories select one location, what keeps it active, and whether a pair of reported counts reveals when the other response became impossible.

[Plan](PLAN.md) · [registered tests](TESTS.md) · [instrument model](MODEL.md) · [assumption ledger](LEDGER.md) · [selection](SELECTION.md) · [Lean evidence](BUILD.md)

**Conditional scientific result for independent review and owner decision.** The model can select a *candidate* under fixed illumination only with a restriction on reachable detector states. The spectrum and time evolution must do separate work. A unique candidate can fail the isolated-level approximation. Even a correct probability for resonance at the end of an interval can overstate the probability of staying in resonance. At two separated outputs the same aggregate measurement can admit different explanations of when coincidences were lost.

The central limits below are mathematical. None establishes physical exclusivity of capture, an experimental distribution of locations or the Born rule.

## 1. Two ways to change the location

**Change the illumination.** In [L1](L1.md) two sites share the same relative phase. With aligned or opposed interference terms, each strict resonance test becomes an affine inequality on a common cosine coordinate. Lean proves that if each site can qualify somewhere separately, then some phase on the full sweep admits **both or neither**. The result is pointwise. One boundary miss can have zero probability. A restricted phase menu can avoid it.

In the analytical example the local squared amplitudes in common units are $(2+2x,2-2x)$ and the proximity test requires strictly exceeding 2. At $x=1/2$ only the first qualifies, at $x=-1/2$ only the second, and at zero neither. Both sites are illuminated on all three offers. Deleting the mutual term gives two misses even though the mean input equals that of the two opposite phases taken together with equal weights. The conditional sweep supplies no physical phase control for Bach's moving mask.

**Hold the illumination fixed.** In [L2](L2.md) let $a_i=|\varepsilon\psi(r_i)|$ and let $b_i$ be the absolute detuning divided by $a_i$, using infinity for no opportunity. Vary only the jointly reachable detector levels and their consequences, with the complete drive and common causes fixed. A strict proximity test admits site $i$ at tolerance $c>0$ when $b_i<c$. On a finite nonempty support $H$, the two sites can each qualify alone and can never qualify together exactly when

$$
\max_i\min_{h\in H} b_i(h)<c\le \min_{h\in H}\max_i b_i(h)
\qquad (i=1,2).
$$

This is a kernel result on ordered scores. Requiring one site on every occupied offer also requires ruling out every miss.

If one can combine the favorable stock for each site, both qualify together. Lean proves an exact weaker obstruction. No tolerance works if for every pair of rows $x,y$ there exists an allowed row with both scores at most $\max\{b_1(x),b_2(y)\}$. Conversely, a single failed comparison of this kind permits a tolerance. The row can be a substitute, so excluding one particular microscopic pair may be insufficient.

Consider two hypothetical, equally illuminated sites, each near on half the starts. Keep both local frequency distributions fixed.

| Joint preparation from L2 | First alone | Second alone | Both eligible | Neither |
|---|---:|---:|---:|---:|
| Opposite near and far levels, equally weighted | 1/2 | 1/2 | 0 | 0 |
| Independent combination of those same local levels | 1/4 | 1/4 | 1/4 | 1/4 |

Both examples even allow zero frequency covariance. These are weights supplied to test the logic. They describe eligibility. No launch schedule, microscopic capture or empirical rate has been inferred. A classical frequency filter has the same eligibility rule.

**Why one eligible level still falls short.** At equal positive couplings $a$ take level offsets $0,ka$ with fixed finite $k\ge c$. Exactly one passes. In units of $a$ the full supplied eigenvalue equation reads $x=1/x+1/(x-k)$. At the isolated approximation's lower root approaching $-1$ the discarded term stays nonzero. This counterexample concerns shrinking level spacings. It leaves fixed, well-separated levels open. Conversely a sufficiently large spacing can itself forbid joint eligibility. One must explain that constraint and the omission of competing modes. A Hamiltonian restricted to a single excitation already excludes a state with two excitations.

## 2. Staying in resonance can change the power of the coupling

**The main challenge to the proposed probability mechanism.** [Schonfeld, Eqs. 18–26](https://arxiv.org/pdf/1905.00277#page=6) proposes one factor linear in coupling $a=|\varepsilon\psi|$ from a resonance window and another linear factor from surviving until a signature can form. Multiplying them would give a squared amplitude. The first depends on local mass in the detuning window. The second uses an estimate of being in the band at the end. A path that left and returned counts toward the latter estimate while failing the stated duration requirement.

[L2](L2.md) checks the equations as printed. The density in Eq. 23 integrates to $\sqrt{\pi}$. Treating a normalized Gaussian diffusion as a **separate conditional test**, [S2](S2.md) keeps the required distinction even after normalization.

Take a band of full width $G_b$, diffusion variance $g$ per unit time and required duration $T$, all positive. On histories controlled after initial eligibility and isolation, suppose each time increment of length $t$ gives a conditional transition density bounded by $1/\sqrt{2\pi gt}$. This holds for the specified Gaussian increments. Write $Q=G_b/\sqrt{2\pi gT}$. A necessary condition for continuous survival is passing at both $T/2$ and $T$. At each checkpoint, even conditional on the earlier successful history, the chance of passing is at most $\min(1,\sqrt{2}Q)$. Thus

$$
P(\text{survive through }T\mid\text{eligible and controlled})\le\min(1,2Q^2).
$$

With $T$ of order $\gamma/a^2$, fixed positive $\gamma,g,G_b$ and initial eligible mass at most $Ca$, the contribution per offered start from this controlled route is **at most of order $a^3$** as $a$ tends to zero. This already excludes a positive constant times $a^2$ asymptotically for this route. It does not predict a cubic law. In fact put $N=\lfloor gT/G_b^2\rfloor$. For $N\ge1$ the same conditional bound at $N$ equally spaced times gives survival at most $(2\pi)^{-N/2}$. This falls faster than any fixed power of $a$ under those fixed scales. Even a different initial eligibility mass bounded by one cannot evade this stronger limit. The duration is a supplied persistence requirement. No measured emission-time law has been used.

**Robustness to incomplete preparation control.** If mass $u$ out of an eligible mass $p$ has no transition bound, and each of $n$ checkpoints retains at most fraction $r$ among the remaining successful prefixes, then the mass $s$ meeting the requirement satisfies

$$
s\le u+(p-u)r^n.
$$

[S2's Lean proof](S2.lean) also characterizes exactly how much uncontrolled mass is necessary in the relaxation to such prefix masses. The diffusion interpretation is analytical. An uncontrolled contribution of the target order can matter. Other routes to a signature, changing scales or abandoning the duration requirement need their own analysis.

**Removal.** With one common standard normal draw $Z$, the continuous process $X_t=\sqrt{gt}\,Z$ has the same centered Gaussian law at each individual time as a diffusion from zero with variance rate $g$. Its magnitude never falls, so terminal membership in the band implies survival. Future values given the current value at positive time are deterministic. The conditional transition bound fails. This exhibits what the one-time prescription leaves undecided. It neither supplies a detector bath nor validates the proposed probability product.

The reported obstruction concerns the specified pathway at fixed scales and weak coupling. It leaves open actual detector kinetics, finite operating points and the Born law in other models. A regional rate would further require normalized input and losses, a spatial measure on responding sites, the probability of overlapping signatures and the apparatus map to exclusive records.

## 3. What remains for the common supply?

The [conditional contact table](MODEL.md) uses the earlier detector circuit and keeps each opportunity, including failed conversion. With only one delivered signature at a time, two live regions can work on separate starts without a shared return. That transfers the exclusion obligation upstream. It gives no derivation of why two signatures never occur.

If both deliver unequal charge steps $P\ge Q>0$ together, with armed cells, equal thresholds and zero other loading, the earlier comparator can make the first alone fire while both single-input controls stay live. The condition is

$$
Q-\kappa(P+Q)<G_E\le
\min\{P-\kappa(P+Q),(1-\kappa)Q\},\quad G_E>0,\quad 0<\kappa<1.
$$

Cutting the cross-load or delaying it through commitment restores both. Exact symmetry supplies no winner. This is a **conditional complement** at breakdown. If each step already signifies capture, two captures have occurred. The resonance law supplies neither the two steps nor a calibrated signature-to-voltage map. A replacement for early inhibition is therefore unresolved.

**What would identify location probabilities?** In [L4](L4.md), using the earlier lattice's alternative sensitivity range II, two positive laws on four paired launches have the same separate source marginals and the same complete distribution of the number and times of edges on the both-open sheet. They can assign the left edge mass $m/6$ or $m/3$ for block mass $m$. The kernel criterion specifies when one additional read identifies that mass. Counting left-only singletons at action 10 works under the same preparation law across settings. Changing that law defeats the inference. This identifies a source pairing in the model. Previously pending inputs already distinguish the preparations. No detector-only distribution follows.

## 4. What can two separately instrumented detectors reveal?

**Measured.** [Grangier, Roger and Aspect, pp. 174–177](https://www.cpt.univ-mrs.fr/~verga/pdfs/Grangier-1986.pdf#page=2) report nine registered coincidences at one setting against at least 50 in their common-intensity comparison, $\alpha=0.18\pm0.06$. Their two timing analyzers shared a trigger. The 0.1 ns alignment does not certify that no earlier analog influence could reach the other arm. Preserve all triggers, the extra cascades, the diode control and the separate interferometer. No extrapolation to zero microscopic doubles or exact coincidence probability is justified.

**Conditional restriction.** Fix a distribution over complete gates. At an isolated binary stage $B$, each arm responds only to shared history and its own inputs. To test this physically one must cut or sufficiently delay every causal path in both directions through the last susceptible instant. Retain any common preparation. With $D_B=E[B_t]E[B_r]-E[B_tB_r]$, [L6](L6.md) gives

$$
2D_B\le U+O.
$$

Here $U$ is the mass left unmatched when exchanging private input histories between two copies of the gate law. $O$ is the retained mass where moving between common histories can make one arm more responsive and the other less responsive at fixed private inputs. The comparison uses products of averages. It does not assume that actual successive gates are independent.

Lean proves the four-exchange step. Counting the exchanged rows and the following controls is analytical. Anticorrelated readiness or oppositely selective spectral responses can each reach equality with the other term zero, without any inhibition. With neither defect a positive deficit is impossible at that stage. Mere separation does not eliminate either defect.

**Contact with the counters.** If isolation holds through the raw edge bits $R$, [L3](L3.md) and [S6](S6.md) give, on binary, unambiguously assigned increments,

$$
p_t p_r-p_c\le (U_R+O_R)/2+K(R,A)+K(A,S)+V .
$$

$A$ marks qualifying pulses and $S$ registered singles. Each $K$ charges gains of singles and losses of pairs, allowing for the fact that losing a pair at that step costs at least one single. $V$ charges registered pairs of singles without a coincidence increment. L3 gives the separate excess-count terms. A single lost or gained event can mean a large relative change in a small coincidence rate. The bound concerns expectations, with neither sampling error nor unknown signal delays set to zero.

**Ambiguity with matched separate per-arm distributions.** [S6](S6.md) supplies four classical response models with identical incident and private opportunities and no communication between arms before joint service. With probability $\rho>0$ both arms receive input. Otherwise the gate is blank. On active gates the two in-window time marks agree with probability $\lambda$. The joint distribution of marks and spectral classes is an explicit preparation. Place a fixed local spectral test at one of three stages, or use private tests throughout. In every model the coincidence register requires matching times. Preserve failures at each step.

| For $0\le\lambda<\rho$ | First positive deficit in the named bits |
|---|---|
| Spectral response at the detector | Persistent edge |
| Spectral qualification of the pulse | Accepted STOP |
| Spectral selection at singles service | Singles increment |
| Private tests throughout local processing | Coincidence decision |

All four agree on the separate per-arm distributions of edges, qualifying STOPs, singles and time marks, and on the three aggregate register rates $p_t=p_r=\rho/8$, $p_c=\rho\lambda/64$. The first three even agree on both singles and the coincidence gate by gate. A calibrated synchronized record at each stage distinguishes these explanations. A spectral tap could also convey earlier information. S6 gives a kernel-checked necessary and sufficient table test for one transition with missing joint data. It does not certify that every mathematical table is physically attainable. A [fixed-pulse control](MODEL.md#fixed-pulses-with-one-displaced-gate) isolates the effect of moving a single qualification gate while retaining every start.

At matched activity and singles, an always-aligned control obeys the diode inequality with each model's rules unchanged. The preparation law remains supplied. Fixed fractions do not reproduce the measured variation with cascade rate. These are identification counterexamples without a fit to the full experiment. No exclusion of all classical responses follows.

## 5. Information can survive a missed event

In the [Michielsen, Jin and De Raedt algorithm](https://arxiv.org/pdf/1006.1728#page=11), a single spatial detector remembers messages by direction, even when it does not click. [L5](L5.md) characterizes when two opposite phases at one port give equal first comparison scores, both miss, and the same later input at a second port produces opposite click decisions. With equal contributions on the second test and an aligned probe, the new scores are 0 and 1. Every strictly positive draw below one separates them. A finite common preparation can reach this condition for an appropriate memory parameter. Resetting the stock or overwriting the first port removes the distinction there.

A powered, ready receiver can turn the pulse into a different count and recovery time. A phase tap or earlier helper could already distinguish histories. This is a classical example of access changing with the operation. The algorithm supplied one address before the local test. It explains neither exclusive microscopic capture nor the source of partner correlations. The [Walborn and Dürr comparisons](MODEL.md) retain the coincidence, erasure, unread-marking and resolution controls. No new interference profile is inferred.

## Disposition

These results constrain **where another assumption is needed**. Under fixed illumination one must justify which local preparations can coexist. A frequency snapshot alone cannot prescribe survival. Matching one-arm calibrations and registered totals can still leave different histories of joint response. None of these classical controls explains why a physical apparatus should select the particular quantum statistics.

* **Derived conditionally.** The [formal evidence](BUILD.md) distinguishes the exact finite statements from the analytical mappings, survival bounds, histories and removal controls. [Selection record](SELECTION.md) · [assumptions and missing evidence](LEDGER.md).
* **Incompatible within the tests.** Free recombination of favorable levels defeats strict two-site selection. Fixed-scale homogeneous Gaussian transitions and uninterrupted survival through the slow time cannot give a positive quadratic weak-coupling asymptote from this pathway alone.
* **Unresolved.** Native material passage, independently prepared detector and bath histories, actual competition at capture, transfer to electronics, experimentally calibrated timing and location probabilities. Neither a quantum-specific separation from all matched classical alternatives nor a derivation from OI has been obtained.

No new premise, particle construction or general Born-selection investigation. The OI-superset objective stands. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Scientific acceptance and preservation require separate owner decisions.
