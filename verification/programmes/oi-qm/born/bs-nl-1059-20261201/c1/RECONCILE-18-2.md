# Reconciliation of the BORN-SEL C1 census with the read-write equilibrium account of Book §18.2

**Standing.** Paper-only reconciliation note under #1059 (BORN-SEL). Question set by owner `amaybaum`,
2026-12-05. No premise is introduced or adopted, no manuscript or record is changed, and no computation is
proposed. Arguments marked [here] are argued by hand in this note and are unreviewed. Model-written.

**Goal link (§A.47).** #1059 (Foundational). The note decides which of three mechanisms (individual trajectory
typicality, ensemble equilibrium, repeated read-write interactions) the existing account of `book/ch18-beyond.md`
§18.2 requires, and what the C1 census bears on. It does not decide the Born exponent, the measure selection or
any physical sourcing question.

**Sources.**

- On `main` at `c48e6c0ddffc6f5e9ab901b5657076428175b88e`:
  - `book/ch18-beyond.md` §§18.1, 18.2, 18.7, 18.11, and its mirror in
    `book/The-Incompleteness-of-Observation-FULL.md`;
  - `book/ch19-open-problems.md` §19.2.12 and the summary table;
  - `book/glossary.md` ("Born rule", "Read-write cycle");
  - `papers/Main.md` §§1.2–1.3, 3.1, 3.2, 3.4, 4.5, 4.6;
  - `papers/GR.md` §§3.2, 3.3;
  - `papers/SM.md` §4.2 and its gap list;
  - `papers/Methodology.md`;
  - `verification/programmes/oi-qm/born/bs-nl-1059-20261201/BS-PLAN.md` and `BS-PAPER-RESULT.md`;
  - `verification/programmes/oi-qm/reconstruction/law-lift-914-20261130/REPORT.md`.
- Off `main`:
  - [C1] `verification/programmes/oi-qm/born/bs-nl-1059-20261201/c1/RESULT.md` at `bcfc2e19`, branch
    `research/bs-c1-1059-20261205`. It is unlanded, and it was under independent review when this note was
    drafted.
  - [QR-LAW] `verification/programmes/oi-qm/reassessment-914-20261205/QR-LAW-PLAN.md` and `QR-LAW-RESULT.md` at
    `64909ad0`, branch `research/reassessment-914-20261205` (PR #1768).
  - [BSEL] `verification/programmes/oi-qm/born/bornsel-screen-1059-20261205/BLOCKER.md` at `e16b7398`. Its
    lemmas N1–N5 are argued by hand there and are unreviewed. It is cited here for context only. No conclusion
    of this note depends on N2–N5 beyond what [QR-LAW] records as reviewed (its N2–N3 pre-label review).

The §18.2 text on `main` is the same as at the earlier checkout `bae02642`. The only change between those
commits in `book/ch18-beyond.md` is in §18.7.

***

## 1. What §18.2 claims, with the status of each claim

The claims are numbered R1–R14 in the order of the text. "Status" is the status the corpus gives at the site
traced, not a status assigned here.

| # | Claim (quoted or closely paraphrased from §18.2) | Traced to | Status in the corpus |
|-|-|-|-|
| R1 | "At the representation level the Born rule is part of the exact equivalent description: every finite-horizon law has a unitary representation with Born-rule fixed-basis readout ($S \iff D \iff Q_{\mathrm{fb}}$)" | Main §3.4, characterization theorem (kernel `finite_horizon_equivalence`, `S_imp_D`); Main §3.4 Summary, item (1) | Theorem, for all finite laws on a finite horizon. It is universal: Markov and memory-bearing laws alike lie in $Q_{\mathrm{fb}}$ (Main §3.4, Remark *what this equivalence does and does not say*). |
| R2 | "This representation exhibits the Born form without selecting its quadratic exponent; the physical origin of the quadratic probability rule remains open" | Main §3.1 ("its quadratic exponent is a frontier item"); #1059 part (a) | Open |
| R3 | "as does the common coherent operational extension to arbitrary noncommuting instruments and composites"; ledger: "coherent operational extension characterized by five named conditions in [GR §3.3]" | GR §3.3, operational-completion characterization (kernel `exactAll_iff_physical_general`, `five_way_minimality`) | The characterization is a theorem within complex matrix kinematics taken as given. Which of the five conditions the substratum supplies is open. The glossary records that the stated interventions do not supply full reversible control. |
| R4 | "the equilibrium reading of the read-write cycle … the observer reads the visible sector …, writes correlations into the hidden sector through the coupling $H_{VB}$, and reads back those correlations" | Main §1.3 (C4), status clause: "a causal read-write cycle is proposed for the cosmological partition. The matched-seed write, retention and later readback by the same boundary degrees of freedom remain to be demonstrated"; glossary "Read-write cycle" | Proposal. The causal cycle is not demonstrated. (C4) as an operational condition is satisfiable without a causal cycle (response-table construction, Main §3.4). |
| R5 | "with Born-rule probabilities as the stationary statistics of the cycle for the equilibrated hidden prior. That stationary-distribution reading is the account's load-bearing step, and it is a structural commitment of the realization, not a proved theorem" | No proof site. Its weakest ingredients are traced in §3 below (Main §1.2 Lemma 3; Main §4.5 posit (iv); Main §3.4 C2 theorems) | Proposal, called a "structural commitment" by §18.2 itself |
| R6 | "The system would approach Born-rule statistics on a characteristic timescale … $\tau_{\text{eq}} \sim \tau_B$ … For the cosmological partition $\tau_B(t) \sim H(t)^{-1}$" | GR §2 (horizon partition); Main §4.6, observer-selection corollary ("motivates a Hubble-order estimate. Its relation to a laboratory partition's effective mixing time and readback remains open") | Heuristic. §18.2's own status note says so. |
| R7 | "$\tau_S/\tau_B \sim 10^{-32}$ is the per-step loss of a stored record under C2" | GR §3.2 ($\tau_S/\tau_B \sim 10^{-32}$ when $\tau_B \sim 1/H$); Main §3.2 (first and second order in the ratio) | Order-of-magnitude estimate, conditional on $\tau_B \sim 1/H$ |
| R8 | A closed relaxation law $\dot\delta = -\lambda H \delta$ and its coefficient $\lambda$ | None | Assumptions not derived. §18.2 states this. |
| R9 | "If the hidden sector began at equilibrium there is no transient to relax, and the account reduces to the maximal-entropy measure of a finite representative posited in [Main §4.5]" | Main §4.5, posit ledger item (iv); Main §1.2, Lemma 3 and Remark *the measure as a realization datum* | Posit (iv): "a standard but substantive epistemic postulate, not derived". The CK-0 score of `BS-PAPER-RESULT.md` for posit (iv) is physical NONE. |
| R10 | Parametrization $P(x,t) = |\langle x|\psi(t)\rangle|^2 + \sum_k c_k(t)\langle x|\hat O_k|\psi(t)\rangle$ | None | Parametrization, not a derived decomposition. §18.2 states this. |
| R11 | "Neither asymptotic convergence to zero nor a universal decay rate follows from the reversible dynamics of a finite substratum, which is recurrent" | §18.7; Main §1.2 Lemma 3 (finite-order bijection); Main §3.4, mechanism paragraph ("no relaxation in the strict sense") | Theorem-grade, from finite order of a bijection of a finite set |
| R12 | Transient deviations (F7), Valentini comparison, CMB signatures | §18.11; ch19 §19.2.12 | Conditional prospect. No observable map is derived. |
| R13 | "The bath's motion contributes an absorbable Hermitian drift at first order in the ratio and genuine non-unitarity at second order" | Main §3.2; GR §3.2 | Stated at those sites, at the orders given |
| R14 | "successive quantum measurements are not exactly independent samples … They carry correlations encoding the deterministic structure" | Main §3.4 readback lemma ((iii) ⟹ (ii): a (C4) gap forces $I(X_{<k};X_{k+1}\mid X_k) \geq p_0\delta^2/\ln 2$); Main §3.4, C2 process-form theorem | Theorem, for realizations with a (C4) gap. The magnitude for the cosmological partition is not quantified (§18.2). |

§18.2's ledger concludes: "No entry in this section is a theorem of the foundational paper". R1 and R3 are
theorems that the ledger cites from Main and GR. The ledger states R1 and R3 as cited theorems, so the sentence
refers to the section's own proposal content. This is consistent.

***

## 2. The three mechanisms

**Definitions used in this note.** On a finite representative the update $\varphi$ is a bijection of a finite
set (Main §1.2, Lemma 3). "Law" means a probability on the joint configuration (visible, hidden). The following
distinctions are kept throughout.

- **Ensemble invariance.** A law $\mu$ is $\varphi$-invariant. By Lemma 3, the invariant laws are exactly the
  mixtures of cycle-uniform laws. The counting law is invariant on every finite bijective carrier, because a
  bijection preserves counting. Invariance alone does not select it (Main §1.2 Lemma 3; `BS-PAPER-RESULT.md`
  Q1, NO-FOR-CLASS). Posit (iv) selects it as the maximal-entropy invariant law.
- **Trajectory typicality, strong form (T-strong).** Along the cycle of one initial condition, the long-run
  empirical frequencies, taken over the whole cycle, reproduce the target law's marginals. This holds for most
  initial conditions, or for all of them. This is mechanism M5 of `BS-PLAN.md` §4 ("There is one history;
  probabilities are its long-run frequencies") and class X2 of [BSEL].
- **Initial-condition typicality, weak form (T-weak).** Relative to a stated law $\mu$, the set of initial
  conditions whose finite-trial record frequencies depart from their $\mu$-expected values by more than a
  stated tolerance has small $\mu$-measure, and the actual history lies outside it. T-weak is a statement about
  $\mu$ and about finitely many records. It is not a statement about whole-cycle averages.
- **Redistribution.** Two senses are kept apart:
  - redistribution of the law: convergence of $\mu\circ\varphi^{-t}$ toward an invariant law;
  - redistribution of the readout-relevant conditional: the hidden conditional given the records, pushed
    through the readout, returns near a reference between couplings.

### 2.1 Individual trajectory typicality

**(a) Necessary? Sufficient?**

T-strong is not necessary for §18.2 as written. R5 states probabilities as "stationary statistics … for the
equilibrated hidden prior". That is an ensemble statement. No step of R1–R14 uses long-run frequencies along a
single cycle. The account's frequency language ("measurement statistics", "independent samples", R14) needs at
most T-weak (§3, condition W5). T-weak follows from an ensemble law together with the stability condition W3 by
a concentration argument. It is not the M5 statement.

T-strong is not sufficient either. Suppose every cycle reproduced uniform one-site and adjacent-pair marginals
over its whole period. That fixes the following and nothing more:

- marginals of the isolated carrier;
- averages over a full cycle period, which on a finite representative is bounded by Landau's function
  (§18.7) and exceeds any accessible epoch;
- no conditioning on an observer's records or controlled setting.

It would not give the history-independence of next-step record laws that the read-write account needs (W3). It
would not give the weights of a prepared record. Those are fibre pushforwards, §3, W4. And it would not touch
R1–R3.

**(b) Where it stands in the corpus.**

- T-strong appears as BS-NL mechanism M5. It is scored at CK-0 of `BS-PAPER-RESULT.md` as mathematical CP,
  physical NONE, empirical NONE, independent I. Its basis: "A trajectory on a finite orbit supplies orbit
  frequencies. The longest-orbit rule adds a selection criterion whose physical justification is missing".
- Q4a is NECESSARY-ONLY and Q4b is NON-UNIQUE in the stated settings. Every M5 cell is SAME as LIN.
- [BSEL] X2 records that the single-history law "on finite representatives disagrees with counting".
- The corpus site that requires orbit sampling is `papers/SM.md` §4.2 and its gap (ii) Part A. The measure
  reduction there uses cycle ergodicity on energy shells, and "identifying the empirical law of a realized
  orbit with that measure is open". That requirement belongs to SM's scalar measure reduction, not to §18.2.
- Main §4.6 uses canonical typicality (Goldstein et al. [31]) for the local-equilibrium state of a typical pure
  state of a shell. This is a third notion, distinct from T-strong and from T-weak, and §18.2 does not cite it.

**(c) Does C1 test it?** Yes, in its strong form, and only at the instances listed in [C1]. C1 computes, for
each cycle of an isolated deterministic carrier, the cycle-uniform one-site carrier-pair marginal and the
adjacent-pair marginal. It labels an instance TYPICAL if cycles within TV 1/20 of uniform hold at least 99/100 of
phase space. That is T-strong (M5) for whole-cycle averages of microscopic marginals.

C1 does not test the following:

- T-weak;
- finite-epoch frequencies;
- frequencies of coarse-grained records of an observer partition;
- any statement conditioned on records or on a controlled setting.

### 2.2 Ensemble equilibrium

**(a) Necessary? Sufficient?**

It is necessary for R5 and R9. The stationary statistics that R5 names are statistics under an "equilibrated
hidden prior". The weakest form that makes the visible statistics stationary in time is $\varphi$-invariance of
the joint law (W1). R9 identifies the at-equilibrium branch with posit (iv), the counting law.

It is sufficient for ensemble stationarity, and for nothing more of what §18.2 asserts. [here] If $\mu$ is
$\varphi$-invariant, then $X_t = \pi_V(\varphi^t(\omega))$ under $\omega \sim \mu$ has a time-shift-invariant
multi-time law. Proof: $\mu\circ\varphi^{-1} = \mu$ gives equality of the laws of $(X_{t+s})_{t}$ and
$(X_t)_t$. This gives neither of the following:

- that successive records within one history decorrelate enough for frequencies to stabilize. A static bath,
  $\tau_B = \infty$, with the counting prior is invariant and has persistent records: Main §3.4, Remark
  *(C2)'s role*;
- that a prepared record law equals $|\langle x|\psi\rangle|^2$ for the operational $\psi$ (R2, R3).

**(b) Where it stands.**

- Invariance of the counting law is elementary (Main §1.2, Lemma 3).
- Selection of the counting law among invariant laws is posit (iv) (Main §4.5), not derived. Invariance does not
  select it (Lemma 3; kernel `invariance_does_not_select` per [BSEL] X1; `BS-PAPER-RESULT.md` Q1).
- Every symmetric selection, exact or approximate, returns the counting pushforward. [QR-LAW] records this from
  N3 after its pre-label review (J3, F1).
- [QR-LAW] finds no ledger item that sources a non-counting preparation class. Its verdict is ITEM-NAMED, at
  posit (iv)'s invariance clause (J4). J4 "cannot lead to OPEN under the present items".

§18.2's account uses the counting route. It is therefore not the Route B target of [QR-LAW], which seeks a class
excluding the counting law (T3). The QR-LAW labels FAILS (T3) and GAP do not bear against §18.2. They bear on
alternatives to posit (iv).

**(c) Does C1 test it?** No. Ensemble invariance of the uniform law holds on every finite bijective carrier,
whatever the rule, and its one-site and adjacent-pair marginals are exactly uniform.

C1 decomposes that invariant law into its cycle-uniform components and examines each component separately. A
result that no component is near uniform is compatible with the mixture being exactly uniform. That is the
general fact that an invariant law can be a mixture of ergodic components none of which resembles it.

C1 also does not test whether posit (iv) is the physical preparation law. Its census contains no preparation,
controlled setting or record.

### 2.3 Repeated read-write interactions

**(a) Necessary? Sufficient?**

The causal read-write cycle (R4) is not necessary for R1, which holds without C4 (Main §1.3, Theorem statement
(2)). Nor is it necessary for ensemble stationarity, which W1 gives. It is necessary for two parts of what §18.2
asserts.

First, the stability of observable statistics across repeated interactions despite hidden microscopic
differences. This is the history-independence, up to a small residue, of each next-step record law (W3). In
§18.2's account the cycle supplies it: the hidden sector between couplings returns the readout-relevant
conditional near its reference.

Second, the history-dependent corrections (R14). These are readback at strength bounded by that same residue.

It is sufficient for stable statistics given W1–W3 (§3), with the size of the corrections bounded by the
residue $\varepsilon$. It is not sufficient for the identification of the stable weights with
$|\langle x|\psi\rangle|^2$ for an operationally specified $\psi$ (R2, R3 and W6 below).

**(b) Where it stands.**

- The causal cycle for the cosmological partition is a proposal (Main §1.3, C4 status clause; glossary).
- The conditional statement that carries the stability is a theorem of Main §3.4: the C2 process-form theorem.
  Under the conditional-mixing hypothesis with residue $\varepsilon$, every history-conditional next-step law
  lies within $\varepsilon$ of $\bar K_{x_k}$, and
  $I(X_{<k};X_{k+1}\mid X_k) \leq 2[\varepsilon\log(n_V-1)+h(\varepsilon)]$.
- The hypothesis is posit (v) of Main §4.5: ETH-motivated and open. For the native linear rule it is
  complicated by the conserved quadratic invariant and the cycle splitting recorded in `papers/SM.md` §4.2.

**(c) Does C1 test it?** No.

- C1's carrier is isolated: there is no visible/hidden partition, no coupling kernel, no record and no
  conditioning.
- The quantity mechanism 3 needs is a conditional law under an ensemble, $P(H_k\in\cdot\mid x_{\leq k})$ pushed
  through the readout. A per-cycle unconditional marginal is not that quantity and does not bound it.
- C1's carriers are small tori, $2^{10}$ to $2^{24}$ states, with no hidden-capacity separation between a
  record and its environment.

***

## 3. The weakest sufficient conditions

The aim is the weakest set of conditions under which §18.2's explanation goes through as §18.2 states it:

- Born-form statistics at representation level (R1);
- stationary statistics under an equilibrated prior (R5, R9);
- stability across repeated interactions with small history-dependent corrections (R4, R14);
- for the non-equilibrium branch, transient relaxation (R6, R8, R10–R12).

Each condition is named as an existing corpus condition with its status, or as open. None is adopted here.

**W0 (representation).** No condition. R1 is a theorem for every finite-horizon law, so whatever stationary
law results has a fixed-basis Born representation. None of the three mechanisms is used.

**W1 (ensemble stationarity): the joint law is $\varphi$-invariant.**

- It is sufficient for stationarity [here, §2.2(a)].
- It is satisfied by the counting law on a finite representative by counting (Lemma 3).
- The selection of the counting law among invariant laws is posit (iv), status posit.
- Invariance of the uniform law is used. Typicality of initial conditions is not used. Redistribution is not
  used.

**W2 (coupling-step form).** The next record is a function, or a kernel, of the current visible value and the
hidden state at the coupling: Main §3.4, hypothesis (M1) of the C2 process-form theorem. The finite bijective
model satisfies it exactly, since the visible step is the bijection's. Status: holds in the finite model.

**W3 (stability across repeated interactions): readout-relevant conditional mixing with residue $\varepsilon$.**
For every positive-probability record history $x_{\leq k}$ within the accessible horizon, including the
controlled setting as part of the record:
$$\Big\|\int K(x_k,h;\cdot)\,\big(P(H_k\in dh\mid x_{\leq k}) - \pi_H(dh)\big)\Big\|_{\mathrm{TV}} \leq \varepsilon .$$

- **Source.** This is posit (v) of Main §4.5, the conditional-mixing hypothesis, read through the readout kernel.
  [here] The proof of the C2 process-form theorem in Main §3.4 uses its hypothesis only through this pushforward:
  "pushing through the one-step visible kernel contracts total variation". Its conclusions follow from the
  displayed inequality. The quantitative mixing form telescopes the same step. The displayed form is therefore
  implied by Main's hypothesis and suffices for Main's conclusions. It is a weakening of an existing posit, not a
  new one.
- **It covers both routes to near-independence:**
  - hidden relaxation of the conditional (fast-bath reading, ETH motivation);
  - weak readback, where the readout is insensitive to the hidden features that carry the retained record.
- **Why the second route matters.** §18.2 places the cosmological cycle in the slow-bath regime, with stored
  records surviving about $\tau_B$ (R7). There the full-TV form fails whenever a record of non-negligible prior
  mass is retained. [here] A retained bit makes the full hidden conditional at least about 1/2 from $\pi_H$ in
  TV. The readout-relevant form can still hold.
- **Status.** Open. ETH-motivated in the fast-bath reading. Not established for the native rule. The residue
  $\varepsilon$ also bounds R14's corrections: the C2 process-form bound above.
- **Mechanism.** Uses repeated redistribution of the readout-relevant conditional, not of the law. Redistribution
  of the law is unavailable on a finite reversible carrier (R11).

**W4 (record weights of a preparation): counting on the preparation fibre.**

- Under W1 with the counting law, conditioning on a controlled setting $c$ gives counting on the fibre $K_c$.
  This is posit (iv) on sub-fibres ([QR-LAW] §1, class (d)).
- The record law of an attempt is the pushforward $(D_c)_\#u_{K_c}$ ([BSEL] N1; [QR-LAW] J3).
- Status: posit (iv), H-P. It is the at-equilibrium branch of R9.

**W5 (frequency reading in one history; only if R14's "samples" and "statistics" are read as frequencies).**

- [here] Under W1–W3, the centred indicator increments of record counts form a martingale under $\mu$ with
  bounded increments. Their conditional means lie within $\varepsilon$ of $\bar K$. By Azuma–Hoeffding, the
  $\mu$-measure of histories whose $N$-trial empirical transition frequencies depart from $\bar K$ by more than
  $\varepsilon + t$ is at most $2n_V^2\exp(-Nt^2/2)$, for $N$ far below the recurrence time. This is standard
  mathematics, argued here and unreviewed.
- What remains is T-weak with $\mu$ the counting law: the actual history lies outside the exceptional set.
- Status: open as a stated link. Neither §18.2 nor Main states it. Main §4.5 item (v) calls (iv) a "typicality
  selection". Read so, W5 is posit (iv) used as a typicality measure and adds no posit. Read otherwise, it is a
  probability-selection premise, marked below.
- W5 is not T-strong and needs no whole-cycle statement.

**W6 (identification with the operational Born weights).** That $(D_c)_\#u_{K_c}$ equals
$|\langle x|\psi\rangle|^2$ for the $\psi$ that the coherent operational theory assigns to the preparation $c$.

- This needs the coherent operational extension (R3: the characterization is a theorem; which conditions the
  substratum supplies is open). It also needs the exponent and measure questions of #1059 (R2: open).
- §18.2 does not claim W6 as derived. It lists R2 and R3 as open.
- None of the three mechanisms supplies W6.
- The QR-LAW blind control shows that parameters can be solved backwards to reproduce such a weight
  ($\cos^2(\pi/8)$) without any sourcing. Such a parameter is GAP, not a derivation.

**Non-equilibrium branch (R6, R8, R10–R12) only.**

- W7: a non-invariant initial law, an assumption about initial conditions that §18.2 states as unsettled.
- W8: effective relaxation of readout-relevant coarse-grained statistics over a finite epoch well below
  recurrence. Candidates: (EM) of Main §4.6, conditional and model by model; the closed law and $\lambda$ of R8,
  not derived. Asymptotic randomization from product laws on the infinite carrier is open:
  `verification/programmes/oi-qm/reconstruction/law-lift-914-20261130/REPORT.md`, A3, INCONCLUSIVE.
- W7 and W8 are not needed for the at-equilibrium branch.

**Summary of the read-write route as specific conditions.**

| Element | Weakest form | Corpus status |
|-|-|-|
| Interaction structure | coupling-step kernel $K(x,h;\cdot)$, readout from current visible and hidden state (W2); causal write–retain–readback (R4) only for R14's corrections | W2 holds in the finite model; causal cycle proposed (Main §1.3) |
| Coarse-graining | readout-relevant pushforward through $K$ (W3); record map $D_c$ on the fibre $K_c$ (W4) | W3 open (posit (v), weakened form); W4 posit (iv) on sub-fibres |
| "Stable observable statistics" | next-step record laws history-independent within $\varepsilon$ (W3); frequency stability via W5 | W3 open; W5 open as a stated link |
| Invariance of the uniform law | used (W1) | elementary on finite carriers; selection posit (iv) |
| Typicality of initial conditions | T-weak only, via W5, relative to the counting law | open link; within (iv) only on Main §4.5 (v)'s reading |
| Repeated redistribution | of the readout-relevant conditional (W3), not of the law | open; redistribution of the law excluded on finite carriers (R11) |
| Individual trajectory typicality (T-strong) | not used | M5: physical NONE (CK-0) |

**Conditions that would amount to a new probability-selection premise.** None is adopted.

1. Replacing the counting law in W1 or W4 by any other law, prior or preparation class. Examples are the GAP
   forms F2 and F3a of [QR-LAW], a single-cycle law (M5) and a Gibbs law (M4). Each needs a parameter that no
   ledger item fixes.
2. Using any measure other than posit (iv)'s counting law as the typicality measure in W5, or reading W5 as a
   posit separate from (iv).
3. Asserting W3 for the native rule as derived, or replacing it by fresh external randomness at each coupling
   (X5 of [BSEL], H-IND). The first strengthens posit (v). The second relocates the law to the environment.
4. Adopting R8's closed relaxation law, or a value of $\lambda$, as a premise.
5. Requiring T-strong. It is a selection criterion scored physical NONE, and §18.2 does not use it.

***

## 4. What C1 changes and what it leaves intact

**What C1 establishes [EC].** At the 33 listed cells of [C1], each cell is NON-UNIQUE at its instance and
NOT-TYPICAL under the governing rule. The cells are:

- d = 1: q = 2, L = 5 to 8; q = 4, L = 5, 6;
- d = 2: L = 3, q = 2;
- d = 3: L = 2, q = 2;
- members LIN, S4, $R_q$, S1–S3 and X-NL, as tabulated.

Further results:

- Each nonlinear cell is SAME as LIN in all 62 comparisons.
- The governing BS-NL verdict stays DIFFERS from the paper Q5 cells only. The C1 cells add nothing to it.
- The K-LIN-C1 and K-DEG controls pass.
- These are exact statements at those instances. They carry no POS and no class statement ([C1], Limits).

**What C1 changes.** At the listed instances, mechanism M5 (single-history long-run law, T-strong) fails to
reproduce uniform marginals. This adds instance evidence to [BSEL] X2 and to `BS-PAPER-RESULT.md`'s M5 row. It
moves no BS-NL verdict.

**What C1 leaves intact.**

1. **R1 and R3** are untouched. They are theorems independent of any law on the carrier.
2. **Ensemble invariance (W1)** is untouched. The counting law is invariant on every finite bijective carrier,
   with exactly uniform marginals. The census decomposes this law and does not contest it. Ensemble invariance
   and trajectory typicality are different properties. An invariant law can be exactly uniform while none of its
   ergodic components is near uniform. C1 measures the components.
3. **The read-write route (W2–W5)** is untouched. C1's carrier is isolated and unconditioned and has no coupling
   kernel. A result about isolated cycles is not a result about an interacting observer–hidden system. It is not
   turned here into a no-go for W3 or for the causal cycle of R4.
4. **The at-equilibrium branch (R9, W4)** rests on posit (iv), which C1 does not test.
5. **The non-equilibrium branch (W7, W8)** concerns finite-epoch relaxation of coarse-grained readout
   statistics. C1 computes whole-cycle averages and does not bear on it.
6. **[QR-LAW] J4** stays ITEM-NAMED. The #1059 preparation record (comment 7442425123) notes that C1's
   per-cycle marginals could bear on J4 classes at its instances. No J4 class is relabelled here: the T1–T3
   tests of [QR-LAW] are stated on the cone fibre $K'$ of a controlled setting, which C1 does not construct.
   J4 classes are, in any case, non-counting invariant classes outside §18.2's route.

**Claim boundary.**

- C1 supplies [EC] cells at instances, never a class statement.
- NOT-TYPICAL at these sizes does not exclude typicality at other $L$, $q$ or $d$.
- No statement here passes from isolated cycles to an interacting observer–hidden system.
- Ensemble invariance and trajectory typicality are distinct, and C1 tests only the second.

> **Slot: independent review of C1, cause classification.** These facts come from the independent C1 review as
> reported to the writer of this note on 2026-12-05. They are not yet a landed or posted record. No conclusion
> of §§1–3 or of items 1–6 above depends on this slot.
>
> - The computation is confirmed. An independent implementation matches all 18 recomputed cells. All 33 cells
>   are NOT-TYPICAL and NON-UNIQUE at their instances.
> - Causes:
>   - (a) system size excludes no cell;
>   - (b) in 13 cells the dynamics produces no cycle long enough for the adjacent-pair test. These are all LIN
>     cells, S4 at q = 4, and $R_q$/S2 at d = 3. This is a dynamical result;
>   - (c) in 20 cells, long-enough cycles still fail the marginal test.
> - Class obstruction at one instance. At d = 3, L = 2, q = 2, TYPICAL is unattainable for every
>   translation-commuting map. The 724 translation-fixed states form a $\varphi$-invariant set of mass greater
>   than 1/100, with diagonal adjacent-pair support.
> - Reviewer evidence, exhaustive for radius 1 at d = 1, q = 2 and sampled elsewhere: uniform random
>   permutations reach TYPICAL at several instances, and no tested local rule of $\mathcal C$ reaches it. At
>   these sizes NOT-TYPICAL therefore does not separate the members from generic local rules of $\mathcal C$,
>   and the comparisons with LIN carry no information.
> - The reviewer confirmed that the uniform law is invariant on the finite carrier, with exactly uniform
>   marginals at every instance. C1 tests individual cycles only, the single-history law of M5, and no C1 label
>   bears on ensemble uniformity or on §18.2's mechanism.
>
> **Scope.** These facts strengthen item 2 above at the listed instances. The d = 3, L = 2 obstruction is a
> class statement for translation-commuting maps at that one instance, and is carried at that scope only. It is
> not extended to other sizes or to interacting systems.

***

## 5. Consistency findings (for later propagation; nothing is edited)

**K1. Main §4.5, posit (v), identifies (v) with (iv).** It reads: "this is the same open dynamical question as
the typicality selection in (iv), one conditional wearing two hats". The two are logically separable:

- The counting prior (iv) holds with a static bath, $\tau_B = \infty$, where conditional mixing (v) fails. This
  is Main's own canonical dilation (Main §3.4, Remark *(C2)'s role*).
- A non-counting invariant prior can carry the same conditional-mixing property.

§18.2 needs both, separately: W1/W4 from (iv), W3 from (v). The wording also calls (iv) a "typicality
selection", while (iv)'s own entry and Lemma 3 state a maximal-entropy measure selection. The finding affects
how a reader of §18.2 locates its inputs. Severity: moderate. Check `book/` mirrors of the posit ledger for the
same sentence.

**K2. Main §3.4, C2 theorems: stated hypothesis stronger than used.** The quantitative mixing and process-form
theorems state full total-variation conditional mixing. Their proofs use only the readout-relevant pushforward
(W3). §18.2 places the cosmological cycle in the slow-bath regime with retained records. There the full-TV form
fails and the pushforward form can hold. As stated, Main's hypothesis is stronger than §18.2 needs and stronger
than the regime §18.2 describes admits. This is not an error in Main: its theorems are correct as stated. It is a
mismatch to record wherever §18.2 or ch19 relies on Main's mixing hypothesis for the cosmological cycle.
Severity: low to moderate.

**K3. §18.2 status ledger: the stationary-distribution step names no input.** It is called "a structural
commitment". Its weakest inputs are invariance of the counting law (elementary), posit (iv) for its selection,
and posit (v) in the W3 form for stability. The body names posit (iv) only for the at-equilibrium branch (R9),
and the ledger names neither. Severity: low. Mirror: `book/The-Incompleteness-of-Observation-FULL.md`.

**K4. §18.2 body wording about driving the hidden sector to equilibrium.** The text says "before the
visible-hidden coupling has driven the hidden sector there" and "until the hidden sector equilibrated". These
read as redistribution of the hidden law, which a finite reversible carrier cannot deliver asymptotically. The
adjacent paragraph and §18.7 state this. The weakest reading is finite-epoch relaxation of readout-relevant
coarse-grained statistics (W8). Severity: low, because the qualification is present one paragraph earlier.
Mirror: FULL.

**K5. §18.2 ledger and body: R3 lacks its kinematic scope.** They cite the five-condition characterization of
GR §3.3 without its scope "within complex matrix kinematics taken as given". GR §3.3, ch19 §19.2.12, the
glossary and `papers/Methodology.md` carry that scope. Severity: low. Mirror: FULL.

**K6. ch19 §19.2.12 and `papers/Methodology.md`: the exponent question is not listed as open.**

- ch19 §19.2.12 states that "in that theorem the quadratic Born dictionary is part of the equivalent
  representation, not a separate exponent-selection problem". It does not record that the physical selection of
  the exponent and of the measure is open.
- That openness is recorded in Main §3.1 ("frontier item"), §18.2 (R2), the glossary ("Its physical selection
  independently of that dictionary remains open"), `papers/Introduction.md` (selection principles, "a reason for
  the Born rule's squares") and #1059.
- `papers/Methodology.md`'s three-strength status paragraph likewise omits exponent and measure selection.

Each statement is true as scoped, but the open item is missing from those status surfaces. Severity: low to
moderate. Propagation candidates: ch19 §19.2.12, the ch19 summary-table row "Born rule origin", Methodology and
FULL.

**K7. Cross-reference: individual-orbit sampling is required in `papers/SM.md`, not in §18.2.** SM §4.2's
measure reduction uses cycle ergodicity on energy shells. SM's gap (ii) Part A states that "identifying the
empirical law of a realized orbit with that measure is open". That is the corpus site where T-strong, within
shells, is load-bearing. C1's $R_q$ cells concern whole-carrier marginals at small instances, not shell sampling,
and supply no evidence on SM §4.2's way out (i) beyond [EC] instance data in a different statistic. Neither
requirement should be read into the other. No edit is indicated. The finding records the boundary.

**K8. Glossary and ch19 table: consistent.** The glossary's "The read-write-cycle equilibrium account … is an
additional physical mechanism proposal and is not needed for the finite representation equivalence" agrees with
§2.3(a) above. The ch19 summary row ("read-write equilibrium a mechanism proposal") and §18.1 and §18.11
("conditional prospect") agree with §18.2's ledger. No finding.

***

## 6. Answer

- **Necessary for §18.2 as written:**
  - ensemble equilibrium in the weak form of $\varphi$-invariance of the joint law (W1), with the counting law
    selected by posit (iv);
  - repeated read-write interactions, in the weak form of readout-relevant conditional mixing (W3), for the
    stability of statistics and for R14's corrections.
- **Not necessary:** individual trajectory typicality in the M5 form. Only the weak initial-condition form
  (W5), relative to the counting law, is needed, and only if the account's statistics are read as single-history
  frequencies.
- **Sufficient:** W0–W5 for the at-equilibrium branch (representation-level Born form; stationary, stable,
  history-corrected statistics), with W6 open, as §18.2 states. Adding W7–W8 gives the transient branch.
- **Not established by any of the three mechanisms:** identification of the stable weights with the operational
  $|\langle x|\psi\rangle|^2$ (W6).
- **C1** tests individual-cycle typicality of an isolated carrier at small instances and finds NOT-TYPICAL
  there. It tests none of W1–W8. It leaves §18.2's route intact within §18.2's own stated status, a mechanism
  proposal resting on posits (iv) and (v) and an undemonstrated causal cycle.
