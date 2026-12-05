# Reconciliation of the BORN-SEL C1 census with the read-write equilibrium account of Book §18.2

**Standing.** Paper-only reconciliation note under #1059 (BORN-SEL). Model-written. Independently reviewed, with
the review's findings applied. No premise is introduced or adopted, no manuscript or record is changed, and no
computation is proposed. Arguments marked [here] are argued by hand in this note.

**Authority.**
- Owner instruction, owner `amaybaum`, 2026-12-05T21:18:27Z, recorded at #1059 comment 7445531577: "After C1,
  reconcile its results with the existing read-write equilibrium explanation in Book §18.2."
- Owner guidance, owner `amaybaum`, 2026-12-05T21:40:04Z, recorded at #1059 comment 7445883169, quoted in part:
  > "Then reconcile the results with Book §18.2, focusing on whether the proposed equilibrium requires: Typical
  > individual trajectories. An ensemble of hidden configurations. Repeated physical interactions that
  > effectively redistribute accessible information. These are different mechanisms and should not be treated
  > as equivalent."

  > "First determine what the existing manuscript's equilibrium explanation actually requires and whether C1
  > tests that requirement."

  > "No new probability-selection premise is needed at this stage."

**Goal link (§A.47).** #1059 (Foundational). The note decides which of three mechanisms the existing account of
`book/ch18-beyond.md` §18.2 requires: individual trajectory typicality, ensemble equilibrium, and repeated
read-write interactions. It also decides what the C1 census bears on. It does not decide the Born exponent, the
measure selection, or any question of physical sourcing.

**Sources.**

On `main` at `c48e6c0ddffc6f5e9ab901b5657076428175b88e`:
- `book/ch18-beyond.md` §§18.1, 18.2, 18.7 and 18.11, and its mirror in
  `book/The-Incompleteness-of-Observation-FULL.md`;
- `book/ch19-open-problems.md` §19.2.12 and the summary table;
- `book/glossary.md`, the entries "Born rule" and "Read-write cycle";
- `papers/Main.md` §§1.2–1.3, 3.1, 3.2, 3.4, 4.5 and 4.6;
- `papers/GR.md` §§3.2 and 3.3;
- `papers/SM.md` §4.2 and its gap list;
- `papers/Methodology.md` and `papers/Introduction.md`;
- `verification/lean-mathlib/OIBridge/CanonicalMeasure.lean`, theorem `invariance_does_not_select` (line 242);
- in `verification/programmes/oi-qm/born/bs-nl-1059-20261201/`: `BS-PLAN.md`, `BS-AUDIT.md` and
  `BS-PAPER-RESULT.md`;
- `verification/programmes/oi-qm/reconstruction/law-lift-914-20261130/REPORT.md`.

The reviewed C1 result:
- [C1] `verification/programmes/oi-qm/born/bs-nl-1059-20261201/c1/RESULT.md` at `803b9dd7`. It is the result
  note after independent review. It lands with this note through the same pull request.

Provenance only. These records are off `main` and unlanded. No conclusion of this note uses them as support.
- [QR-LAW] `verification/programmes/oi-qm/reassessment-914-20261205/QR-LAW-PLAN.md` and `QR-LAW-RESULT.md` at
  `64909ad0`, on the branch of PR #1768.
- [BSEL] `verification/programmes/oi-qm/born/bornsel-screen-1059-20261205/BLOCKER.md` at `e16b7398`.

  This note uses [BSEL]'s record-law form (its N1), but argues that form [here] (§3, W4). Every other point
  taken from [BSEL] is re-sourced to `main`:
  - X1 to the kernel theorem above;
  - X2 to the M5 row of `BS-PAPER-RESULT.md`;
  - X5's recurrence failure to `BS-AUDIT.md` row E5.

The §18.2 text on `main` is identical to that at the earlier checkout `bae02642`. The only change to
`book/ch18-beyond.md` between those commits is in §18.7.

***

## 1. What §18.2 claims, with the status of each claim

| # | Claim (quoted or closely paraphrased from §18.2) | Traced to | Status in the corpus |
|-|-|-|-|
| R1 | "At the representation level the Born rule is part of the exact equivalent description: every finite-horizon law has a unitary representation with Born-rule fixed-basis readout ($S \iff D \iff Q_{\mathrm{fb}}$)" | Main §3.4, characterization theorem (kernel `finite_horizon_equivalence`, `S_imp_D`); Main §3.4, Summary, item (1) | Theorem, for all finite laws on a finite horizon. It holds universally: Markov and memory-bearing laws alike lie in $Q_{\mathrm{fb}}$ (Main §3.4, Remark *what this equivalence does and does not say*). |
| R2 | "This representation exhibits the Born form without selecting its quadratic exponent; the physical origin of the quadratic probability rule remains open" | Main §3.1 ("its quadratic exponent is a frontier item"); #1059 part (a) | Open |
| R3 | "as does the common coherent operational extension to arbitrary noncommuting instruments and composites"; and, in the ledger, "coherent operational extension characterized by five named conditions in [GR §3.3]" | GR §3.3, operational-completion characterization (kernel `exactAll_iff_physical_general`, `five_way_minimality`) | The characterization is a theorem, within complex matrix kinematics taken as given. Which of the five conditions the substratum supplies is open. The glossary records that the stated interventions do not supply full reversible control. |
| R4 | "the equilibrium reading of the read-write cycle … the observer reads the visible sector …, writes correlations into the hidden sector through the coupling $H_{VB}$, and reads back those correlations" | Main §1.3 (C4), status clause: "a causal read-write cycle is proposed for the cosmological partition. The matched-seed write, retention and later readback by the same boundary degrees of freedom remain to be demonstrated"; glossary, "Read-write cycle" | Proposal. The causal cycle is not demonstrated. (C4) as an operational condition "does not by itself assert a causal write-then-read cycle — a pre-sampled hidden variable revealed by the history satisfies it" (Main §1.3). |
| R5 | "with Born-rule probabilities as the stationary statistics of the cycle for the equilibrated hidden prior. That stationary-distribution reading is the account's load-bearing step, and it is a structural commitment of the realization, not a proved theorem of the foundational paper" | No proof site. Its weakest ingredients are traced in §3 (Main §1.2, Lemma 3; Main §4.5, posit (iv); Main §3.4, C2 theorems). | Proposal. §18.2 calls it a "structural commitment". |
| R6 | "The system would approach Born-rule statistics on a characteristic timescale … $\tau_{\text{eq}} \sim \tau_B$ … For the cosmological partition $\tau_B$ is the horizon time, $\tau_B(t) \sim H(t)^{-1}$" | GR §2 (horizon partition); Main §4.6, observer-selection corollary ("motivates a Hubble-order estimate. Its relation to a laboratory partition's effective mixing time and readback remains open") | Heuristic, as §18.2's own status note states |
| R7 | "$\tau_S/\tau_B \sim 10^{-32}$ is the per-step loss of a stored record under C2" | GR §3.2 ($\tau_S/\tau_B \sim 10^{-32}$ when $\tau_B \sim 1/H$); Main §3.2 (first and second order in the ratio) | Order-of-magnitude estimate, conditional on $\tau_B \sim 1/H$ |
| R8 | The closed relaxation law $\dot\delta = -\lambda H \delta$ and its coefficient $\lambda$ | No proof site | Assumptions, not derived, as §18.2 states |
| R9 | "If the hidden sector began at equilibrium there is no transient to relax, and the account reduces to the maximal-entropy measure of a finite representative posited in [Main §4.5]" | Main §4.5, posit-ledger item (iv); Main §1.2, Lemma 3 and Remark *the measure as a realization datum* | Posit (iv): "a standard but substantive epistemic postulate, not derived". At CK-0 of `BS-PAPER-RESULT.md`, posit (iv) is scored physical NONE. |
| R10 | Parametrization $P(x,t) = \lvert\langle x\mid\psi(t)\rangle\rvert^2 + \sum_k c_k(t)\langle x\mid\hat O_k\mid\psi(t)\rangle$ | No proof site | Parametrization, not a derived decomposition, as §18.2 states |
| R11 | "Neither asymptotic convergence to zero nor a universal decay rate follows from the reversible dynamics of a finite substratum, which is recurrent" | §18.7, "Exact finite recurrence"; Main §1.2, Lemma 3; Main §3.4, mechanism paragraph ("no relaxation in the strict sense") | Elementary consequence of finite order (Lemma 3; §18.7, "Exact finite recurrence"); Main §3.4: "no relaxation in the strict sense" |
| R12 | Transient deviations (F7), the comparison with Valentini, and CMB signatures | §18.11; ch19 §19.2.12 | Conditional prospect. No observable map is derived. |
| R13 | "The bath's motion contributes an absorbable Hermitian drift at first order in the ratio and genuine non-unitarity at second order" | Main §3.2; GR §3.2 | Stated at those sites, at the orders given |
| R14 | "successive quantum measurements are not exactly independent samples … They carry correlations encoding the deterministic structure" | Main §3.4, readback lemma ((iii) ⟹ (ii): a (C4) gap forces $I(X_{<k};X_{k+1}\mid X_k) \geq p_0\delta^2/\ln 2$); Main §3.4, C2 process-form theorem | Theorem, for realizations with a (C4) gap. For the cosmological partition the magnitude is not quantified (§18.2). |

§18.2's ledger concludes: "No entry in this section is a theorem of the foundational paper". Its first entry
states the representation-level status as a theorem of Main §3.4. This is recorded as finding K9 (§5).

***

## 2. The three mechanisms

**Definitions.** On a finite representative the update $\varphi$ is a bijection of a finite set (Main §1.2,
Lemma 3). "Law" means a probability on the joint configuration (visible, hidden). The following distinctions are
used throughout.

- **Ensemble invariance.** A law $\mu$ is $\varphi$-invariant. By Lemma 3 the invariant laws are exactly the
  mixtures of cycle-uniform laws.
  - The counting law is invariant on every finite bijective carrier, because a bijection preserves counting.
  - Invariance does not select the counting law. This is the kernel theorem `invariance_does_not_select`
    (`verification/lean-mathlib/OIBridge/CanonicalMeasure.lean`), and `BS-PAPER-RESULT.md` Q1 gives
    NO-FOR-CLASS.
  - Posit (iv) selects the counting law as the maximal-entropy invariant law.
- **Trajectory typicality, strong form (T-strong).** For most initial conditions, or for all of them, the
  long-run empirical frequencies along the initial condition's cycle, taken over the whole cycle, reproduce the
  target law's marginals. This is mechanism M5 of `BS-PLAN.md` §4: "There is one history; probabilities are its
  long-run frequencies".
- **Initial-condition typicality, weak form (T-weak).** This has two halves.
  - (i) Relative to a stated law $\mu$, the set of initial conditions whose finite-trial record frequencies
    depart from their $\mu$-expected values by more than a stated tolerance has small $\mu$-measure.
  - (ii) The actual history lies outside that set.

  T-weak concerns $\mu$ and finitely many records. It does not concern averages over a whole cycle.
- **Redistribution.** Two senses are kept apart.
  - Redistribution of the law: convergence of $\mu\circ\varphi^{-t}$ toward an invariant law.
  - Redistribution of the readout-relevant conditional: between couplings, the hidden conditional given the
    records, pushed through the readout, returns near a reference.

### 2.1 Individual trajectory typicality

**(a) Necessary? Sufficient?**

T-strong is not necessary for §18.2 as written.
- R5 states probabilities as "stationary statistics … for the equilibrated hidden prior", which is an ensemble
  statement.
- No step of R1–R14 uses long-run frequencies along a single cycle.
- The account's frequency language ("measurement statistics", "independent samples", R14) needs at most T-weak
  (§3, W5).
- The small-$\mu$-measure half of T-weak follows from W1–W3 by a concentration argument (W5). That the actual
  history lies outside the exceptional set does not follow.
- T-weak is not the M5 statement.

T-strong is not sufficient. Suppose every cycle reproduced uniform one-site and adjacent-pair marginals over its
whole period. That would concern only:
- marginals of the isolated carrier;
- averages over a full cycle period. On a finite representative that period is bounded above by Landau's
  function (§18.7), and in general it is not accessible;
- statistics with no conditioning on an observer's records or controlled setting.

It would not give the history-independence of next-step record laws (W3). It would not give the weights of a
prepared record, which are fibre pushforwards (§3, W4). It would not touch R1–R3.

**(b) Where it stands in the corpus.**
- T-strong appears as BS-NL mechanism M5. CK-0 of `BS-PAPER-RESULT.md` scores it mathematical CP, physical NONE,
  empirical NONE, independence I. Its basis reads: "A trajectory on a finite orbit supplies orbit frequencies.
  The longest-orbit rule adds a selection criterion whose physical justification is missing."
- Q4a is NECESSARY-ONLY and Q4b is NON-UNIQUE in the stated settings. Every M5 cell is SAME as LIN.
- The corpus site that requires orbit sampling is `papers/SM.md` §4.2 and its gap (ii) Part A. The measure
  reduction there uses cycle ergodicity on energy shells, and "identifying the empirical law of a realized orbit
  with that measure is open". That requirement belongs to SM's scalar measure reduction, not to §18.2.
- Main §4.6 uses canonical typicality (Goldstein et al. [31]) for the local-equilibrium state of a typical pure
  state of a shell. That is a third notion, distinct from T-strong and from T-weak. §18.2 does not cite it.

**(c) Does C1 test it?** Yes, in its strong form, and only at the instances listed in [C1].
- For each cycle of an isolated deterministic carrier, C1 computes the cycle-uniform marginals: the one-site
  carrier pair and the adjacent pair.
- It labels an instance TYPICAL if cycles within TV 1/20 of uniform hold at least 99/100 of phase space.
- C1 finds M5's selection NON-UNIQUE (Q4b at instance) and the most-cycles form of T-strong NOT-TYPICAL (Q4c).

C1 does not test any of the following:
- T-weak;
- finite-epoch frequencies;
- frequencies of coarse-grained records of an observer partition;
- any statement conditioned on records or on a controlled setting.

### 2.2 Ensemble equilibrium

**(a) Necessary? Sufficient?**

W1 ($\varphi$-invariance of the joint law) is sufficient for stationarity of the visible multi-time law. It is the
form that §18.2's "equilibrated hidden prior" takes. Stationarity does not imply W1.
- [here] Sufficiency: under $\mu\circ\varphi^{-1} = \mu$, the process $X_t = \pi_V(\varphi^t(\omega))$ with
  $\omega \sim \mu$ has the same law as $(X_{t+s})_t$.
- Counterexample to the converse: take $\varphi = \mathrm{id}_V \times \sigma$, with a readout independent of
  $h$, under $\delta_x \otimes \nu$, where $\nu$ is not $\sigma$-invariant. The visible process is stationary
  and the joint law is not invariant.

R9 identifies the at-equilibrium branch with posit (iv), the counting law.

W1 gives neither of the following.
- It does not give decorrelation of successive records within one history. With the counting law, a static-bath
  bijection is invariant and keeps records [here]. Main's canonical dilation, under its own prior, is the
  static-bath instance (Main §3.4, Remark *(C2)'s role*).
- It does not give the equality of a prepared record law with $|\langle x|\psi\rangle|^2$ for the operational
  $\psi$ (R2, R3).

**(b) Where it stands.**
- Invariance of the counting law is elementary (Main §1.2, Lemma 3).
- The selection of the counting law among invariant laws is posit (iv) (Main §4.5). It is not derived, and
  invariance alone does not make it: kernel `invariance_does_not_select`; `BS-PAPER-RESULT.md` Q1.
- Provenance only, from an unlanded record off `main` that is not used as support here:
  - [QR-LAW] records that every class whose stabiliser acts transitively on the effective fibre $K'$ returns the
    counting pushforward (its J3).
  - On the N1 carrier and the effective fibre, it finds no ledger item that sources a non-counting preparation
    class. Classes conditioned on non-cylinder events (X6) are not covered.
  - Its verdict is ITEM-NAMED, at posit (iv)'s invariance clause (J4).

  §18.2's account uses the counting route, not the non-counting classes that [QR-LAW] investigates.

**(c) Does C1 test it?** No.
- [here] The counting law is invariant on every finite bijective carrier, because a bijection preserves counting.
  On the product carrier $((\mathbb Z/q)^2)^N$ its one-site and adjacent-pair marginals are exactly uniform.
  This holds whatever the rule.
- C1 decomposes that invariant law into its cycle-uniform components and examines each component separately.
- A finding that no component is near uniform is compatible with an exactly uniform mixture. An invariant law
  can be a mixture of ergodic components none of which resembles it.
- C1 also does not test whether posit (iv) is the physical preparation law. Its census contains no preparation,
  controlled setting or record.

### 2.3 Repeated read-write interactions

**(a) Necessary? Sufficient?** What is necessary for stability is W3, a mixing property, not an interaction.
- Given W1 with the counting law and M1, W3 is necessary and sufficient, up to a factor of 2, for the
  history-independence of next-step laws.
- For R14's corrections to be nonzero, a (C4) gap is sufficient, by the readback lemma.
- Neither requires the causal write–retain–readback cycle of R4, which is the realization §18.2 proposes.

The argument, [here]:
- *Necessity.* Under the counting law on the product carrier, the joint law at time $k$ is the counting law, so
  $P(H_k\mid X_k=x)=\pi_H$ and $P(X_{k+1}\mid X_k=x) = \bar K_x$. If the next-step laws are history-independent
  within $\delta$, that is $\|P(X_{k+1}\mid x_{\leq k}) - P(X_{k+1}\mid x_k)\|_{\mathrm{TV}} \leq \delta$, then
  W3 holds with $\varepsilon = \delta$.
- *Sufficiency.* This is the C2 process-form theorem (Main §3.4): W3 with $\varepsilon$ gives history-independence
  within $2\varepsilon$.

The causal cycle is not necessary:
- (C4) is satisfiable by a pre-sampled hidden variable revealed by the history (Main §1.3; glossary, the
  coin–die example).
- [here] A read-only shift bath satisfies W3 with $\varepsilon = 0$ within the horizon. The hidden bit string is
  shifted each step, and the visible reads one bit. Within the horizon, nothing written is read back.

The read-write proposal, with W1–W3, is sufficient for stable statistics. The size of the corrections is bounded
by $\varepsilon$. It is not sufficient to identify the stable weights with $|\langle x|\psi\rangle|^2$ for an
operationally specified $\psi$ (R2, R3, W6).

**(b) Where it stands.**
- The causal cycle for the cosmological partition is a proposal (Main §1.3, C4 status clause; glossary).
- The conditional statement that carries the stability is a theorem of Main §3.4, the C2 process-form theorem.
  Under the conditional-mixing hypothesis with residue $\varepsilon$, every history-conditional next-step law lies
  within $\varepsilon$ of $\bar K_{x_k}$. For $\varepsilon \leq 1 - 1/n_V$ it also gives
  $I(X_{<k};X_{k+1}\mid X_k) \leq 2[\varepsilon\log(n_V-1)+h(\varepsilon)]$.
- The hypothesis is posit (v) of Main §4.5. It is ETH-motivated and open. For the native linear rule it is
  complicated by the conserved quadratic invariant and the cycle splitting recorded in `papers/SM.md` §4.2.

**(c) Does C1 test it?** No.
- C1's carrier is isolated: there is no visible/hidden partition, no coupling kernel, no record and no
  conditioning.
- The quantity W3 needs is a conditional law under an ensemble, $P(H_k\in\cdot\mid x_{\leq k})$, pushed through
  the readout. A per-cycle unconditional marginal is not that quantity and does not bound it.
- C1's carriers are small tori, of $2^{10}$ to $2^{24}$ states, with no separation of hidden capacity between a
  record and its environment.

***

## 3. The weakest sufficient conditions

The target is the weakest set of conditions under which §18.2's explanation goes through as §18.2 states it:
- Born-form statistics at the representation level (R1);
- stationary statistics under an equilibrated prior (R5, R9);
- stability across repeated interactions, with small history-dependent corrections (R4, R14);
- for the non-equilibrium branch, transient relaxation (R6, R8, R10–R12).

Each condition is named as an existing corpus condition with its status, or as open. None is adopted here.

**W0 (representation).** No condition. R1 is a theorem for every finite-horizon law, so whatever stationary law
results has a fixed-basis Born representation. No mechanism is used.

**W1 (ensemble stationarity): the joint law is $\varphi$-invariant.**
- Sufficient for stationarity, not implied by it (§2.2(a)).
- Satisfied by the counting law on a finite representative, by counting (Lemma 3).
- Selecting the counting law is posit (iv). Status: posit.
- Uses invariance of the uniform law. Uses no typicality and no redistribution.

**W2 (coupling-step form, M1).** The next record is a function, or kernel, of the current visible value, the
setting and the hidden state at the coupling: Main §3.4, hypothesis (M1) of the C2 process-form theorem. The
finite bijective model satisfies it exactly, since the visible step is the bijection's. Status: holds in the
finite model.

**W3 (stability across repeated interactions): readout-relevant conditional mixing with residue $\varepsilon$.**
For every positive-probability record history $x_{\leq k}$ within the accessible horizon, with controlled setting
$c$:
$$\Big\|\int K(x_k,c,h;\cdot)\,\big(P(H_k\in dh\mid x_{\leq k}, c) - \pi_H(dh)\big)\Big\|_{\mathrm{TV}} \leq \varepsilon .$$

- **Relation to posit (v).** This is posit (v) of Main §4.5, the conditional-mixing hypothesis, read through the
  readout kernel. [here] The proof of the C2 process-form theorem in Main §3.4 uses its hypothesis only through
  this pushforward ("pushing through the one-step visible kernel contracts total variation"). The quantitative
  mixing form telescopes the same step. The displayed form is therefore implied by Main's hypothesis and suffices
  for Main's conclusions. It weakens an existing posit and adds no new one.
- **Two routes.** It covers hidden relaxation of the conditional (the fast-bath reading, with ETH motivation). It
  also covers weak readback: the readout is insensitive to the hidden features that carry the retained record.
- **The slow-bath regime.** §18.2 places the cosmological cycle there, with stored records surviving about
  $\tau_B$ (R7). The full-TV form fails whenever a record of non-negligible prior mass is retained. [here] A
  retained event $B$ puts the full hidden conditional at TV distance at least $1 - \pi_H(B)$ from $\pi_H$: 1/2 for
  a balanced bit. The readout-relevant form can still hold.
- **Status.** Open. It is ETH-motivated in the fast-bath reading and not established for the native rule.
- **Role.** $\varepsilon$ also bounds R14's corrections, by the C2 process-form bound.
- **Mechanism.** It uses repeated redistribution of the readout-relevant conditional, not of the law.
  Redistribution of the law is unavailable on a finite reversible carrier (R11).
- **Necessity.** Given W1 with the counting law and W2, W3 is necessary and sufficient, up to a factor of 2, for
  history-independence of next-step laws (§2.3(a)).

**W4 (record weights of a preparation): counting on the preparation fibre.**
- [here] Under W1 with the counting law, conditioning on a controlled setting $c$ is conditioning on the
  corresponding cylinder event. The conditioned law, marginalized to the coordinates of the read's dependency
  cone, is uniform on the fibre $K_c$: a cylinder is the product of $K_c$ with unconstrained outside
  coordinates, and the counting law conditioned on a product set is uniform on it.
- [here] A record is $D_c = R\circ\varphi^t$, a deterministic function of the initial configuration that depends,
  for a read with dependency cone inside the cylinder's coordinates, only on the cone coordinates. Its law is
  therefore the pushforward $(D_c)_\#u_{K_c}$.
- Status: posit (iv), applied to sub-fibres. This is the at-equilibrium branch of R9.

**W5 (frequency reading in one history).** Needed only if R14's "samples" and "statistics" are read as
frequencies.
- [here] Assume W1–W3, and let $N$ steps lie within the horizon on which W3 holds.
  - Let $N_x$ and $N_{xy}$ count visits to $x$ and transitions $x\to y$.
  - Let $M_N = \sum_{k<N} 1[X_k=x]\,(1[X_{k+1}=y] - P(X_{k+1}=y\mid X_{\leq k}))$, a martingale with increments
    bounded by 1. By W3, $|N_{xy} - N_x\bar K_x(y)| \leq \varepsilon N_x + |M_N|$.
  - By Azuma–Hoeffding and a union bound over $(x,y)$: with $\mu$-probability at least
    $1 - 2n_V^2\exp(-Nt^2/2)$, for all $x, y$,
    $|N_{xy}/N - (N_x/N)\,\bar K_x(y)| \leq \varepsilon N_x/N + t$, and hence
    $|N_{xy}/N_x - \bar K_x(y)| \leq \varepsilon + tN/N_x$.
  - This is standard mathematics, argued here.
- What remains is the second half of T-weak, with $\mu$ the counting law: the actual history lies outside the
  exceptional set. This does not follow from W1–W3.
- Status: open as a stated link. Neither §18.2 nor Main states it. Main §4.5 item (v) calls (iv) a "typicality
  selection". On (iv)'s own entry the typicality bridge is not stated (see K1). If (iv) is read as a typicality
  measure, W5 adds no posit. Otherwise W5 is a probability-selection premise (flag 2 below).
- W5 is not T-strong and needs no statement about whole cycles.

**W6 (identification with the operational Born weights).** This is the claim that $(D_c)_\#u_{K_c}$ equals
$|\langle x|\psi\rangle|^2$ for the $\psi$ that the coherent operational theory assigns to the preparation $c$.
- It needs the coherent operational extension (R3: the characterization is a theorem, and which conditions the
  substratum supplies is open).
- It needs the exponent and measure questions of #1059 (R2: open).
- §18.2 does not claim W6 as derived, and none of the three mechanisms supplies it.

**Non-equilibrium branch only (R6, R8, R10–R12).**
- **W7.** A non-invariant initial law. This is an assumption about initial conditions that §18.2 states as
  unsettled.
- **W8.** Effective relaxation of readout-relevant coarse-grained statistics over a finite epoch well below
  recurrence. The available forms:
  - (EM) of Main §4.6, conditional and established model by model;
  - the closed law and $\lambda$ of R8, which are not derived.

  Asymptotic randomization from product laws on the infinite carrier is open
  (`verification/programmes/oi-qm/reconstruction/law-lift-914-20261130/REPORT.md`, A3, INCONCLUSIVE).
- W7 and W8 are not needed for the at-equilibrium branch.

**The read-write route as specific conditions.**

| Element | Weakest form | Corpus status |
|-|-|-|
| Interaction structure | Stability needs W3, a mixing property, not an interaction. Given W1 (counting) and M1, W3 is necessary and sufficient, up to a factor of 2, for history-independence of next-step laws. Nonzero R14 corrections need a (C4) gap, by the readback lemma. Neither needs R4's causal write–retain–readback cycle, which is the realization §18.2 proposes. | W2 (M1) holds in the finite model; the causal cycle is proposed (Main §1.3) |
| Coarse-graining | readout-relevant pushforward through $K$ (W3); record map $D_c$ on the fibre $K_c$ (W4) | W3 open (posit (v), weakened form); W4 posit (iv) on sub-fibres |
| "Stable observable statistics" | next-step record laws history-independent within $\varepsilon$ (W3); frequency stability via W5 | W3 open; W5 open as a stated link |
| Invariance of the uniform law | used (W1) | elementary on finite carriers; the selection is posit (iv) |
| Typicality of initial conditions | T-weak only, via W5, relative to the counting law | first half derived [here]; second half open, and within (iv) only on Main §4.5 (v)'s reading |
| Repeated redistribution | of the readout-relevant conditional (W3), not of the law | open; redistribution of the law is excluded on finite carriers (R11) |
| Individual trajectory typicality (T-strong) | not used | M5, scored physical NONE (CK-0) |

**Conditions that would amount to a new premise.** None is adopted.

1. Replacing the counting law in W1 or W4 by any other law, prior or preparation class: for example a parametric
   moment or relative-entropy class, a single-cycle law (M5) or a Gibbs law (M4). Each needs a parameter that no
   ledger item fixes.
2. Using any measure other than posit (iv)'s counting law as the typicality measure in W5, or reading W5 as a
   posit separate from (iv).
3. Replacing W3 by fresh external randomness at each coupling. This relocates the law to the environment, and
   the freshness hypothesis H-IND fails by recurrence on finite carriers (`BS-AUDIT.md`, row E5, BSM-1 Q-N2).
4. Adopting R8's closed relaxation law, or a value of $\lambda$, as a premise.
5. Requiring T-strong. It is a selection criterion scored physical NONE, and §18.2 does not use it.
6. Adopting W6, the identification of $(D_c)_\#u_{K_c}$ with $|\langle x|\psi\rangle|^2$, as a premise, or
   choosing the fibre, the record map or parameters so that it holds. Either inserts the quantum rule.
7. Adopting a specific non-invariant initial law (W7), or (EM) or another relaxation premise for W8.
8. Asserting W3 with a stated small $\varepsilon$ for the realized or cosmological hidden sector, whether as
   derived or as posited. Main §4.5 (v) leaves this open, so asserting it would strengthen (v).
9. Asserting the causal cycle of R4 as realized. This is a mechanism premise, not a probability selection.

***

## 4. What C1 changes and what it leaves intact

**What C1 establishes [EC].** [C1] covers 33 cells.
- Instances: d = 1 with q = 2 and L = 5 to 8; d = 1 with q = 4 and L = 5, 6; d = 2 with L = 3, q = 2; d = 3 with
  L = 2, q = 2.
- Members: LIN, S4, $R_q$, S1–S3 and X-NL, as tabulated.
- Every cell is NON-UNIQUE at its instance and NOT-TYPICAL under the governing rule. C1 finds M5's selection
  NON-UNIQUE (Q4b at instance) and the most-cycles form of T-strong NOT-TYPICAL (Q4c).

Further results, with the caveats [C1] records:
- All 62 comparisons with LIN are SAME. At these sizes they carry no information.
- $R_q$ and S2 are the same map at d = 3, so the 33 cells hold 32 distinct maps.
- The K-DEG entry for LIN at d = 3 compares LIN with itself.
- No plan control covers the nonlinear drives at non-degenerate parameters.
- The governing BS-NL verdict remains DIFFERS, from the paper Q5 cells only, and the C1 cells add nothing to it.
- K-LIN-C1 and K-DEG pass.
- These are exact statements at those instances. They carry no POS and no class statement ([C1], Limits).

**What C1 changes.** At the listed instances, mechanism M5 (the single-history long-run law, T-strong) does not
reproduce uniform marginals. This adds instance evidence to the M5 row of `BS-PAPER-RESULT.md`. It moves no BS-NL
verdict.

**What C1 leaves intact.**
1. **R1 and R3.** They are theorems, independent of any law on the carrier.
2. **Ensemble invariance (W1).** The counting law is invariant on every finite bijective carrier, with exactly
   uniform marginals [here, §2.2(c)]. The census decomposes this law and does not contest it. Ensemble invariance
   and trajectory typicality are different properties: an invariant law can be exactly uniform while none of its
   ergodic components is near uniform. C1 measures the components.
3. **The read-write route (W2–W5).** C1's carrier is isolated, unconditioned and has no coupling kernel. A result
   about isolated cycles is not a result about an interacting observer–hidden system. It is not turned here into
   a no-go for W3, for a (C4) gap, or for the causal cycle of R4.
4. **The at-equilibrium branch (R9, W4).** It rests on posit (iv), which C1 does not test.
5. **The non-equilibrium branch (W7, W8).** It concerns relaxation of coarse-grained readout statistics over a
   finite epoch. C1 computes averages over whole cycles and does not bear on it.
6. **The non-counting invariant classes** studied off `main` ([QR-LAW] J4, provenance only). No class is
   relabelled here. Such classes lie outside §18.2's counting route.

**Claim boundary.**
- C1 supplies [EC] cells at instances, never a class statement.
- NOT-TYPICAL at these sizes does not exclude typicality at other $L$, $q$ or $d$.
- No statement here passes from isolated cycles to an interacting observer–hidden system.
- Ensemble invariance and trajectory typicality are distinct, and C1 tests only the second.

> **Slot: independent review of C1, cause classification.** The facts in this slot are recorded in [C1] at
> `803b9dd7`, except the last bullet, which this note argues [here]. No conclusion of §§1–3, or of items 1–6
> above, depends on this slot.
>
> - **Computation and labels.** The computation is confirmed: the independent review recomputed 18 cells with a
>   different encoding, and they match. The labels stand: all 33 cells are NOT-TYPICAL and NON-UNIQUE at their
>   instances.
> - **Causes.**
>   - (a) System size excludes no cell.
>   - (b) In 13 cells the dynamics produces no cycle long enough for the adjacent-pair test. These are all LIN
>     cells, S4 at q = 4, and $R_q$/S2 at d = 3. This is a dynamical result.
>   - (c) In 20 cells, cycles of sufficient length still fail the marginal test.
> - **Class obstruction at one instance.** At d = 3, L = 2, q = 2, TYPICAL is unattainable for every map that
>   commutes with the unit translations. The 724 translation-fixed states form a $\varphi$-invariant set of mass
>   724/65536 > 1/100, with adjacent-pair support on the diagonal.
> - **Reviewer evidence.** It is exhaustive for the radius-1 class at d = 1, q = 2, sampled elsewhere, and not a
>   proof. Uniform random permutations reach TYPICAL at several instances. No tested local rule of
>   $\mathcal C$ reaches it. At these sizes NOT-TYPICAL does not separate the members from generic local rules of
>   $\mathcal C$, and the comparisons with LIN carry no information.
> - **Scope [here].** The uniform law is invariant on the finite carrier, with exactly uniform marginals at every
>   instance (§2.2(c)). C1 tests individual cycles only: the single-history law of M5. No C1 label bears on
>   ensemble uniformity or on §18.2's mechanism (§§2.1–2.3).
>
> **Scope of the obstruction.** These facts strengthen item 2 above at the listed instances. The d = 3, L = 2
> obstruction is a class statement for translation-commuting maps at that one instance and is carried at that
> scope only.

***

## 5. Consistency findings (for later propagation; nothing is edited)

**K1. Main §4.5, posit (v), identifies (v) with (iv).** It states: "this is the same open dynamical question as
the typicality selection in (iv), one conditional wearing two hats". The two are logically separable.
- A static-bath bijection with the counting law is invariant and keeps records [here]. Main's canonical dilation,
  under its own prior, is the static-bath instance (Remark *(C2)'s role*). So (iv)'s counting prior is compatible
  with failure of (v).
- A non-counting invariant prior can carry the same conditional-mixing property.

§18.2 needs the two separately: W1 and W4 from (iv), W3 from (v). The wording also calls (iv) a "typicality
selection", while (iv)'s own entry and Lemma 3 state a maximal-entropy measure selection, and no typicality bridge
is stated there. Severity: moderate. Check the `book/` mirrors of the posit ledger for the same sentence.

**K2. Remark on the stated mixing hypothesis (no propagation site).** The quantitative mixing and process-form
theorems of Main §3.4 state full total-variation conditional mixing. Their proofs use only the readout-relevant
pushforward (W3). In a slow-bath regime with retained records the full form fails, while the pushforward form
can hold. Main's theorems are correct as stated. Neither §18.2 nor ch19 invokes Main's mixing hypothesis, so no
site needs propagation. This is a mathematical remark only.

**K3. §18.2 status ledger: the stationary-distribution step names no input.** It is called "a structural
commitment". Its weakest inputs are:
- invariance of the counting law (elementary);
- posit (iv), for the selection;
- posit (v) in the W3 form, for stability.

The body names posit (iv) only for the at-equilibrium branch (R9), and the ledger names none of them. Severity:
low. Mirror: `book/The-Incompleteness-of-Observation-FULL.md`.

**K4. §18.2 body: wording about driving the hidden sector to equilibrium.** The phrases are "before the
visible-hidden coupling has driven the hidden sector there" and "until the hidden sector equilibrated". They read
as redistribution of the hidden law, which a finite reversible carrier cannot deliver asymptotically (R11). The
weakest reading is relaxation of readout-relevant coarse-grained statistics over a finite epoch (W8). Severity:
low, since the qualification is in the same or the preceding paragraph and in §18.7. Mirror: FULL.

**K5. §18.2 ledger and body: R3 lacks its scope.** They cite the five-condition characterization of GR §3.3
without the scope "within complex matrix kinematics taken as given". GR §3.3, ch19 §19.2.12, the glossary and
`papers/Methodology.md` all carry that scope. Severity: low. Mirror: FULL.

**K6. ch19 §19.2.12 and `papers/Methodology.md` do not list the exponent question as open.**
- ch19 §19.2.12 states: "in that theorem the quadratic Born dictionary is part of the equivalent representation,
  not a separate exponent-selection problem". It does not record that the physical selection of the exponent
  and of the measure is open.
- That openness is recorded in Main §3.1 ("frontier item"), §18.2 (R2), the glossary ("Its physical selection
  independently of that dictionary remains open"), `papers/Introduction.md` (selection principles: "A reason for
  the Born rule's squares") and #1059.
- `papers/Methodology.md`'s paragraph on the three strengths of status likewise omits the selection of the
  exponent and of the measure.

Each statement is true as scoped, but the open item is absent from those status surfaces. Severity: low to
moderate. Candidates for propagation: ch19 §19.2.12, the ch19 summary-table row "Born rule origin",
Methodology, and FULL.

**K7. Cross-reference: individual-orbit sampling is required in `papers/SM.md`, not in §18.2.** SM §4.2's
measure reduction uses cycle ergodicity on energy shells, and SM's gap (ii) Part A states that "identifying the
empirical law of a realized orbit with that measure is open". That is the corpus site where T-strong, within
shells, is load-bearing. C1's $R_q$ cells concern whole-carrier marginals at small instances, not shell sampling.
They supply no evidence on SM §4.2's way out (i) beyond [EC] instance data in a different statistic. Neither
requirement is to be read into the other. No edit is indicated; the finding records the boundary.

**K8. Glossary and ch19 table: consistent.** The glossary states: "The read-write-cycle equilibrium account … is
an additional physical mechanism proposal and is not needed for the finite representation equivalence". This
agrees with §2.3(a). The ch19 summary row ("read-write equilibrium a mechanism proposal"), §18.1 and §18.11
("conditional prospect") agree with §18.2's ledger. No finding.

**K9. §18.2 status ledger: internal contradiction.** The ledger's closing sentence reads: "No entry in this
section is a theorem of the foundational paper". Its first entry states the representation-level Born status as
a theorem of Main §3.4. Severity: low. Mirror: FULL.

***

## 6. Answer

**Necessary for §18.2 as written.**
- **W3, readout-relevant conditional mixing**, for stability. It is a mixing property, not an interaction.
  Given W1 with the counting law and M1, it is necessary and sufficient, up to a factor of 2, for
  history-independence of next-step laws.
- **The equilibrated prior.** §18.2 posits it in the form of W1, $\varphi$-invariance of the joint law, with the
  counting law selected by posit (iv). W1 is sufficient for stationarity, and stationarity does not imply it.

**Not necessary.**
- **Individual trajectory typicality in the M5 form.** If the account's statistics are read as frequencies within
  one history, the weak initial-condition form (W5) is needed. Its small-measure half follows from W1–W3, and
  its "actual history" half is open.
- **The causal write–retain–readback cycle of R4**, for both stability and the R14 corrections. A (C4) gap is
  sufficient for nonzero corrections (Main §3.4, readback lemma). A pre-sampled hidden variable satisfies (C4).

**Sufficient.** W0–W5 for the at-equilibrium branch. They give the representation-level Born form and
stationary, stable statistics, with history corrections bounded by $\varepsilon$. Nonzero corrections
additionally need a (C4) gap (Main §3.4, readback lemma). W7–W8 are added for the transient branch.

**Not established by any of the three mechanisms.** The identification of the stable weights with the operational
$|\langle x|\psi\rangle|^2$ (W6). §18.2 lists it as open (R2, R3).

**C1.** C1 tests the individual-cycle form of typicality for an isolated carrier at small instances, and finds
NOT-TYPICAL there. It tests none of W1–W8. It leaves §18.2's route intact at the status §18.2 itself gives it: a
mechanism proposal resting on posits (iv) and (v), with an undemonstrated causal cycle that the route does not
need.
