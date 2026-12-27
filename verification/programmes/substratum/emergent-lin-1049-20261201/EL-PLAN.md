# EMERGENT-LIN (#1049): bounded research plan

**Standing.** Draft 1.1 of the plan (re-review: ACCEPT WITH NITS; R1–R5 applied, §15). Model-written by the designated writer. Paper-first. Nothing
here is run, adopted or authorized beyond planning.
- Draft 0 received one independent review: REJECT, revise and resubmit. This draft applies every
  finding, and the joint EMERGENT-LIN/NL-DEPTH overlap resolution; §15 records the disposition.
  Under §A.41 the re-review can be confined to the changes listed there.
- After that, the plan goes to the owner for the execution decision.
- The companion audit is `EL-AUDIT.md`, draft 1. Its labels and line references (`main` at
  `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`) are used unchanged.
- Rules are read from `AGENTS.md` on `main`, including §A.29's physical-first rule.

## 0. Header

- **Authorization.** Owner `amaybaum`, #1049 comment 7310539318 (2026-12-01T12:01:55Z), quoted:
  - "Start EMERGENT-LIN (#1049) and NL-DEPTH (#1010) planning in parallel, with Claude as the
    designated writer, subject to existing writer-ownership checks."
  - "For EMERGENT-LIN, investigate both exact and approximate emergence of linear observer-level
    dynamics from nonlinear microscopic rules."
  - "Obtain one independent review per plan before presenting them for execution approval."
  - "Allow independently justified provisional hypotheses under §A.29. Minimize verification and
    procedural complexity."
  - "OI–QM reconstruction remains the highest scientific priority."
- **Writer-ownership check (as the authorization requires).**
  - #1049's planning block designates writers only for the two units of the 2026-11-26 wave
    (shared with #1217): unit A, `writer-t5-ledger` on `research/t5-premise-ledger-20261126`, and
    unit C, `writer-hzm-energy` on `research/hzm-energy-sourcing-20261126`.
  - EMERGENT-LIN is a new unit. It writes none of their branches or files.
  - The NL-DEPTH plan (#1010) has the same writer, but runs on a separate branch with separate
    files.
  - Among the open pull requests, none writes the proposed record directory below. Adjacent open
    PRs: #1636 (Approximate LIFT) and #1574 (SM Corollary 1a nondegeneracy wording).
  - The directory sits beside the frozen A5-FEAS, A5-PHYS and A5-RETIRE records and changes none
    of them.
- **Goal link (§A.47).** The unit serves #1049 (Foundational). It decides, for stated readout and
  rule classes, two things:
  - whether the observer-level linear law that SM Theorem 1 and SM §4.4 consume (NL5; audit §3.1,
    §4) can be obtained exactly, to leading order in amplitude, or in the mean from nonlinear
    (xiii) rules;
  - what fixes the regime in which it holds.

  It does not decide A5's status. It adopts no premise. It does not bear on the finite-horizon
  quantum representation, which needs no NL5 (audit §3.2). Execution is requested to run beside
  #914's ready units, not in place of them.
- **Proposed records (after approval only).**
  - Branch: `research/emergent-lin-1049-20261201`.
  - A guiding draft PR linked to #1049, opened after the first scoped commit (§A.43).
  - Record directory:
    `verification/programmes/substratum/a5-linear-affine-20261104/emergent-lin-1049-20261201/`,
    holding `PLAN.md`, `AUDIT.md`, `REPORT.md` and `REVIEWS.md`, plus scripts only if §8 is
    approved.

## 1. Starting point (from the audit)

1. **What is consumed.** Every physical result that needs observer-level linearity consumes NL5 on
   an observer field, exact (Lemma 1c (iii)) or to leading order. None consumes NL1 directly
   (audit §4).
2. **What is supplied.**
   - No rule supplies NL5 exactly.
   - To leading order, only R_q supplies it, about c = q/2 and under the flag MS3.
   - Exact closure of block sums fails even for the modular linear rule (Round H-A, [K]; audit
     I11).
   - The physical source of a real scalar observer field is a SOURCE GAP on record (A1-08; audit
     I12).
3. **How prior tests measured error.** All prior tests used the site-value readout, and B-H/B-LW,
   which measure the defect against εA. The wave dynamics is of size A/ℓ².
4. **R_q's site-readout regime at finite q.** Under the site readout, R_q's absolute defect is
   exactly 1/3, so η = ℓ²/(3A). At fixed q no rule has the site-readout approximate linearity of
   §2.6 at arbitrarily long wavelength (audit §6). Asymptotic statements therefore need q → ∞, or
   a readout that averages the 1/3 floor away.
5. **Unreviewed derivations.** W-1 to W-3 and the stationarity lemma are hand-checked by the
   review, but are not reviewed as derivations. They set the order of work. The decision rules
   do not presuppose them.

## 2. Definitions

### 2.1 Setting

- Sites ℤ^d, or a torus (ℤ/L)^d; d = 3 unless a statement names d.
- Two-slice states s = (u, v) = (x(t−1), x(t)).
- Rules in the (xiii) form x(t+1) = F(x(t)) − x(t−1) over ℤ/q, with F nearest-neighbour,
  centre-free and O_h-symmetric (ledger (x), (xi), E4).
- The integer (archimedean) version over ℤ is used only where a statement names H-ARCH (§3).
- Amplitudes are read as integers through the centred representatives in [−q/2, q/2), unless a
  rule's definition fixes another set (R_q uses 0, …, q − 1).

### 2.2 Readouts

Each readout is local, translation-covariant and O_h-equivariant by construction.

| Id | Observer field | Notes |
|-|-|-|
| R-SITE | φ_i(t) = X_i(t) − X_c, the integer amplitude about a uniform background c | the readout of every prior test |
| R-BLOCK(b) | φ_I(t) = b^{−d} Σ_{i∈B_I} (X_i(t) − X_c), on the block lattice (bℤ)^d | b ∈ {2, 3} |
| R-MEAN(m) | resolution modulus m ≥ 2. Coarse variable z_i = ⌊X_i/m⌋; sub-resolution residual ρ_i = X_i − m z_i ∈ {0, …, m − 1}. The observer records z on both slices, and ρ is hidden. The field is φ_i(t) = E[X_i(t) ∣ coarse history up to t]/m − X_c/m, the conditional mean amplitude in coarse units, taken under the residual law the dynamics itself produces from the initial law ν (ν enters only at the initial two slices) | Q4. This is NL-DEPTH's L-amp coarse level, read as a linearity target |
| R-MULTI(K) | a K-component site field, K ≤ 6 | Q5 only |

### 2.3 Target laws 𝒯

A law φ(t+1) = Lφ(t) − φ(t−1) on the readout lattice, with:
- L real, translation-invariant, O_h-equivariant and of finite range;
- constant-preserving and massless, L̂(0) = 2 (Corollary 1b: T = L/2 with T̂(0) = 1);
- nondegenerate, b_A ≠ 0 (SM:264);
- stable, |L̂(k)| ≤ 2 for all k.

On the site lattice, with nearest-neighbour range and observer-level centre-freedom, Corollary 1b
fixes L = (1/d)Σ_nn. On a block lattice the range is not fixed in advance; the result states the L
it finds.

### 2.4 Preparation classes

- 𝒫_box(c, A): both slices within c ± A at every site (B-H's class).
- 𝒫_smooth(c, A, ℓ): both slices are c + round(A g_s(n/ℓ)), s ∈ {0, 1}, with g_s ∈ C³ and every
  derivative of order ≤ 3 bounded by 1, and ℓ ≥ 8.
- 𝒫_res(c, A, ℓ, m, ν): the coarse field z of a 𝒫_smooth preparation, with residuals ρ drawn from
  the law ν (Q4).

### 2.5 Exact emergence

**EE(Π, 𝒫, T)** holds when, for every s ∈ 𝒫 and 1 ≤ t < T, the defect
D(t) = φ(t+1) − Lφ(t) + φ(t−1) vanishes for some L ∈ 𝒯, and three conditions hold:
- **N1 (preparability).** The initial data (φ(0), φ(1)) range over all readout-lattice field
  pairs of sup norm ≤ A′, for some A′ ≥ 1 (for R-MEAN: over a set with nonempty interior).
- **N2 (locality).** Each φ_i depends on site values within a fixed radius of i.
- **N3 (not a relabelling).** If the readout is a site-wise bijection that conjugates the rule
  into `LIN_*` or `AFF_*`, the result is labelled EE-RELABEL and is not counted.

T is stated with each question. Q1 uses T = 2 (one closure step), which suffices for a negative
result. A positive result states its horizon.

### 2.6 Approximate emergence: finite-q regimes and asymptotic statements

Measured on 𝒫_smooth or 𝒫_res, with the defect D of §2.5 and the target evolution φ^lin from the
same initial data:
- **absolute defect** δ_abs = sup over prepared states and t < T of ‖D(t)‖_∞;
- **dynamical defect ratio** η = δ_abs · ℓ²/A. This is the primary measure: it compares the
  defect with the second time difference, which carries the wave dynamics;
- **trajectory error** τ(T) = sup_{t ≤ T} RMS_i |φ_i(t) − φ^lin_i(t)| / A, using the root mean
  square over sites: on the torus, or, for statements on ℤ^d, over the support of the prepared
  deviation and its graph cone up to T. A sup-norm version τ_∞ is reported only where it is proved (lattice
  propagator risk, review F9).

Approximate emergence is stated in two forms.
- **Regime at finite q (the primary object).** For a rule at a fixed q, its regime is the set
  R(q) of (A, ℓ, T), with every state inside the representatives' window, on which η ≤ θ and
  τ(T) ≤ θ. Results are explicit bounds on η and τ in (A, ℓ, T, q). θ = 0.1 is used only to
  report computations.
- **Asymptotic AE.** η → 0 and τ(T_n) → 0 along (A_n, ℓ_n, T_n, q_n) with ℓ_n → ∞ and
  T_n ≥ ℓ_n√d.
  - Under R-SITE this requires q_n → ∞ (audit §6), that is, H-ARCH or an alphabet family. An
    alphabet family touches the alphabet-size hypothesis (SM:94).
  - Under R-MEAN or R-BLOCK it may hold at fixed q. That is part of what Q4 decides.

B-H and B-LW labels are reported beside η for continuity with A5-FEAS. They decide nothing here.

**Mean emergence ME(m, ν, K).**
- At each of K successive steps, |φ(t+1) − Lφ(t) + φ(t−1)| ≤ ε_K, with φ the R-MEAN field of §2.2,
  that is, conditional means under the residual law the dynamics itself produces from ν. R-MEAN and
  ME use the same law, so a one-step statement about E[X(t+1) ∣ history] transfers to φ(t+1) by
  the tower property.
- ME(m, ν, K) is exact when ε_K = 0.
- This is the notion NL-DEPTH named EL-MEAN. NL-DEPTH adopts it by reference.

## 3. Hypotheses introduced for this unit (§A.29 on `main`, "Introduce, then challenge")

None is a substratum posit and none is adopted. Each is stated physical-first, with its support at
the three levels §A.29 names, and is carried into every conclusion that uses it. Producing a desired
result counts as no support.

| Id | Physical property, stated first | Mathematical representation | Support: mathematical / physical / empirical | Kind | Used by |
|-|-|-|-|-|-|
| H-WIN | the excitations the observer sees are small-amplitude disturbances of a uniform vacuum that sits away from the alphabet's boundary | preparations are 𝒫_smooth or 𝒫_res about a uniform c, with every value inside the representatives' window | consistent, and it isolates R_q's one leading-order lift / none: no mechanism selects c = q/2, and about c = 0 R_q's vacuum is explosive (UNIV-1) / none | modelling choice of preparation in this unit; any physical reading needs a native preparation (#914 O-RDY, O-SET), which is not studied here | Q2, Q3, Q4 |
| H-READ | the observer has a real scalar field: a definite amplitude per site, a block average or a conditional mean, read from the substratum | the readouts of §2.2 | consistent / NOT PASSED on record: A1-08 records a SOURCE GAP for the physical source of a real scalar observer field / none direct | modelling choice of observation; its physical source is an open gap that this unit does not close | all |
| H-DITHER(m, ν) | below the observer's amplitude resolution m, each site's unresolved part is maximally uncertain and uncorrelated across sites, given what is resolved, at the step considered | residuals ρ_i are uniform on {0, …, m − 1} and independent across sites, conditionally on z | consistent; with 3 ∣ m it gives exact one-step mean-linearity for R_q by Hermite's identity, which is a consequence and not support / none: Main:740 (iv) selects a stationary maximal-entropy measure and does not imply a conditionally uniform law at every step; no mechanism is known / none | physically provisional. Q4b asks whether the dynamics produces it from one initial step, that is, whether it can be derived rather than assumed | Q4 |
| H-ARCH | a site's amplitude is unbounded: there is no largest amplitude, and no alphabet-boundary crossing | the alphabet ℤ/q is replaced by ℤ (R_q becomes RZ); or an alphabet family with q_n → ∞ | consistent: the (xiii) form over ℤ is a bijection / none: OI's research target permits a deeper dynamics that is not finite, which is a permission and not support; it departs from the finite-carrier results that carry q / none | physically provisional; it alters the substratum alphabet, so the Layer-0 test applies if it is ever proposed for adoption | Q2-A only (asymptotic statements under R-SITE) |

**How each hypothesis is carried.**
- Every verdict text names the hypotheses it uses.
- An outcome that holds only under H-DITHER or H-ARCH is reported as conditional on it. It never
  counts as physical support for that hypothesis or for the rule.
- The productivity test (§5) counts such an outcome only with its hypotheses carried in the
  statement.

## 4. Rule classes and members

Members are fixed now. No member is added, removed or adjusted after any result.

**The motivated wide class T.** T consists of the integer site maps F of the six neighbour values
that satisfy four conditions, each motivated before any test:
- **(i) Translation covariance.** F(x + c·1) = F(x) + 2c. This is exactly the covariance of the
  full (xiii) step under the uniform translation gauge x ↦ x + c of SM:96. It is meant on the
  representatives' window, or under H-ARCH: across wrap-around on ℤ/q it fails for
  order-statistic maps.
- **(ii) Monotone response.** Raising any neighbour value never lowers F.
- **(iii) Reflection covariance.** F(−x) = −F(x) on centred amplitudes: field reversal is a
  symmetry. This is the motivation A5-SELECTION-LIST records for S2.
- **(iv) Symmetry.** F is invariant under the neighbour permutations induced by O_h.

R_q's deviation rule ⌊(Σ + 1)/3⌋ is in T: it is covariant, monotone, odd (UNIV-1) and symmetric.

**The subfamily T_os.** The sums of two order statistics, x_(j) + x_(k), meet (i), (ii) and (iv)
for all 21 pairs j ≤ k. Under negation, x_(j) + x_(k) becomes −(x_(7−j) + x_(7−k)), so (iii)
leaves exactly the three pairs k = 7 − j, j ∈ {1, 2, 3}. T_os is chosen as the simplest members of
T that are not weighted averages, to test whether (i) to (iv) alone give NL5 without an
average over all neighbours. R_q lies in T outside T_os, and serves as T's reference member.

| Class | Members | Role |
|-|-|-|
| LIN (controls) | exact linear rule: α = 1 at d = 1; α = 1 and α ≡ 3⁻¹ mod 2^16 at d = 3 | positive control (d = 1) and known-answer control (d = 3) |
| REAL (control) | the real normalized wave map (1/d)Σ_nn φ − φ(t−1) on ℝ | positive control for EE and AE under R-SITE |
| ROUND (reference, flagged) | R_q at q = 2^n; RZ under H-ARCH | the only leading-order NL5 on record; its regime is mapped, and it earns no credit (MS3 kept) |
| T_os | x_(j) + x_(7−j), j ∈ {1, 2, 3} (j = 1 is A5-FEAS's S2) | tests whether (i) to (iv) suffice |
| FAIL (negative controls) | S1 (neighbour maximum), X-NL, S4 (pair-product sum) | must fail; failure already proved, or one line |
| COND (class question) | scalar, O_h-symmetric, centre-free, nearest-neighbour F with Σ_i F_i(x) = 2Σ_i x_i for every state (exact conservation of Σ_i(x_i(t) − x_i(t−1))) | Q5b |
| MULTI (class question) | O_h-equivariant K-component rules, integer-linear on a window, K ≤ 6, with O_h acting on the components by the signed-permutation representation of the six-link carrier (SM §4.5) | Q5a (A5-PHYS node N-a) |

Round H-B's hexagonal lattice gas (audit I8) is named only as the external comparator for the
hydrodynamic route, which belongs to NL-HYD (#1071) and NL-ENERGY.

## 5. Questions, proofs and decision rules (depth-first, in this order)

**General rules.**
- Every verdict is generated from the named proofs or measurements, and only over green controls
  (§6).
- Every question's verdict space includes INCONCLUSIVE.
- A failed proof attempt is recorded as such. It is not a disproof, and the stronger statement
  stays open (theorem recovery).
- A finite computation supports only its instances. A counterexample refutes.
- Each displayed equivalence is split into its two directions (§A.34). Each direction has its own
  proof obligation, or only the proved direction is stated.

### Q1. Exact emergence under the site readout

- **Question.** Does any scalar (xiii) rule, linear or not, have EE(R-SITE, 𝒫_box, T = 2) at
  d ≥ 2?
- **Proof P1.** Prove W-1 under its stated hypotheses (audit §9), including the stronger form:
  exact closure on the box forces F to be integer-affine there. Then:
  - check the d = 1 contrast;
  - check the edge cases: readouts with coarser increments, and non-uniform backgrounds.
- **Decision rule.**
  - NEGATIVE-SCOPED if P1 is proved: no rule in the class has EE(R-SITE) at d ≥ 2. The class and
    every hypothesis are stated with the result, and nothing is said of other readouts.
  - POSITIVE if a rule in the class with EE(R-SITE) is exhibited.
  - INCONCLUSIVE otherwise.

### Q2. Approximate emergence under the site readout

- **Q2-F (finite q; a stated negative). Proof P2-0.**
  - Under R-SITE with L = (1/3)Σ_nn, D lies in (1/3)ℤ.
  - D ≡ 0 would need Σ ≡ 0 mod 3 at every site and time, which N1-preparable classes exclude.
    So δ_abs ≥ 1/3 for every rule.
  - With A < q/4 this gives η ≥ 4ℓ²/(3q). At every fixed q, therefore, no rule has asymptotic AE
    under R-SITE.
  - Verdict: NEGATIVE-FINITE-Q if proved, recorded as a result. It is ELABORATING (it follows
    from the readout's integrality), not a gem.
- **Q2-R (R_q's finite-q regime). Proof P3.**
  1. *Stationarity lemma:* in RZ, equal slices with Δ_lat y ∈ {−1, 0, 1} everywhere are fixed
     points. The source is UNIV-1's G(s) = 0 iff |s| ≤ 1.
  2. *Defect:* η = ℓ²/(3A) exactly, inside the window.
  3. *Trajectory:* by Duhamel summation in ℓ², using ‖sin(tω)/sin ω‖ ≤ t,
     τ(T) ≤ δ_abs T²/(2A), so τ(ℓ√3) ≤ (3/2)η. The sup-norm version is attempted separately and
     reported only if proved.
  4. *Window:* no boundary crossing requires A plus the growth of the field to stay below
     q/2 − |c − q/2|.
  5. *Lower edge:* along any family with A/ℓ² bounded, η is bounded below.
  - Verdict:
    - REGIME-PROVED, with the explicit region R(q). At q = 2^16 the region is expected to be
      nonempty: η ≤ 0.1 needs ℓ² ≤ 0.3A < 0.3 · 2^14.
    - REGIME-EMPTY if the bounds show that no (A, ℓ, T) meets θ at a stated q.
    - INCONCLUSIVE otherwise.
- **Q2-A (asymptotic; under H-ARCH).** Does RZ have AE(R-SITE) along A_n/ℓ_n² → ∞? This uses
  P3 on ℤ.
  - POSITIVE-UNDER-H-ARCH if proved. The verdict text carries H-ARCH and states that, at finite
    q, the same result reads as Q2-R's region growing with q, against SM:94's alphabet-size
    hypothesis for this readout.
  - NEGATIVE-SCOPED if refuted for RZ.
  - INCONCLUSIVE otherwise.
- **Q2-C (pointwise characterization). Proof P2.**
  - Prove W-2: under L = (1/3)Σ_nn at d = 3, an absolute defect below 2/3 on 𝒫_box forces
    n(y) = ⌊(Σ_j y_j + 1)/3⌋. The minimum absolute defect is 1/3.
  - Verdict: PROVED-POINTWISE or REFUTED. The verdict concerns values under this criterion only.
    It carries no provenance consequence: MS3 and node N-b, posed under A5-PHYS's εA criterion,
    are not decided by it.
- **Q2-D (directions).** Two obligations, each stated separately:
  - (⇒) AE(R-SITE) on 𝒫_smooth implies agreement of F with Σ/3 to o(A/ℓ²), on states that remain
    in 𝒫_smooth along the trajectory. This is nearly definitional and is recorded as such.
  - (⇐) agreement to o(A/ℓ²) implies AE. This needs P3's trajectory bound as well. It is proved
    for R_q through Q2-R, and otherwise left open.

### Q3. Order-statistic rules (T_os): do conditions (i) to (iv) suffice?

- **Proof P3b.**
  - Every T_os member doubles a uniform shift, so its uniform mode is massless (F6 holds).
  - Derive the response on 𝒫_smooth to O(A/ℓ²) (W-3), under its conditions: gaps between the
    |∂_j g| large against 1/ℓ, A/ℓ² ≫ 1, with ties and zero-gradient points treated.
- **Decision rule, per member.**
  - NOT-EMERGENT if η is proved bounded below along every family with ℓ → ∞.
  - EMERGENT if AE(R-SITE) is proved, under H-ARCH where q → ∞ is needed.
  - UNDETERMINED otherwise.
- **Class result.** If all three members are NOT-EMERGENT: conditions (i) to (iv) do not give NL5.
  The missing property is the isotropic, direction-independent second-order response, which R_q
  gets from the sum.

### Q4. Mean-linearity under sub-resolution structure (the open core; includes NL-DEPTH's former Q2b)

Q1 and Q2 concern a field with no hidden fine structure, and under R-SITE the 1/3 floor rules out
asymptotic AE at fixed q. If the stationarity lemma holds, every pinned configuration is a fixed
point under any readout, so a coarse field can move at small A/ℓ² only if hidden fine structure
unpins the microscopic dynamics. Q4 asks whether the sub-resolution residuals of R-MEAN(m) make the
observer-level mean law linear, and for how long.

- **Objects compared.** Each is read through the same R-MEAN(m), with m ∈ {3, 6, 2^k}:
  - R_q on its fine integer amplitude, inside the window or under H-ARCH (RZ);
  - the real linear update (1/3)Σ_nn y − y(t−1), read at integer resolution. This is the
    linear-microscopic comparison. Anything found there is inherited from the microscopic
    linearity, and is labelled so.
  - R_q at m = 1: no sub-resolution part; this is the site readout.
- **Q4a (one step; a recorded identity, not a proof task).**
  - With 3 ∣ m, H-DITHER(m, uniform) makes Σ mod 3 uniform. Hermite's identity then gives
    E[X(t+1) ∣ z(t), z(t−1)] = (1/3)E[Σ_nn X(t)] − E[X(t−1)] exactly, that is, ME(m, uniform, 1)
    with ε₁ = 0 [O, standard; EA]. Since φ(t+1) is the conditional mean under the dynamically
    produced law (§2.2), this identity for X(t+1) gives the identity for φ(t+1) by the tower
    property. Whether that produced law stays uniform is Q4b's question; it decides whether φ
    stays the simple coarse readout z + (m − 1)/(2m).
  - For 3 ∤ m (m = 2^k), Σ mod 3 is not exactly uniform. Bounding ε₁ is a short paper item, P5a.
- **Q4b (persistence; the proof task). Proof P5b.**
  - Starting from H-DITHER at one step, does the dynamics keep the conditional residual law
    uniform and independent given the coarse history, exactly or to within ε_K, for K steps?
  - Routes: (i) the conditional law of ρ(t+1) given z(t+1), z(t), computed through the update;
    (ii) a counterexample in which residuals become correlated with z within a few steps.
  - This is where R_q's level mixing (A5-FEAS F1, F3) enters. NL-DEPTH owns the level-structure
    side and cites this result.
- **Q4c (block readout).** For R-BLOCK(b) on 𝒫_res, does η fall below its R-SITE value, and does
  the regime extend to A/ℓ² ≲ 1? Paper estimate first.
- **Decision rule.**
  - ME-POSITIVE(K, carried H-DITHER at step 0) if P5b proves either ε_K = 0 for every K ≤ ⌈ℓ√d⌉,
    or ε_K → 0 as ℓ → ∞ with K = ⌈ℓ√d⌉ (at fixed m, inside the window or under H-ARCH).
  - ME-POSITIVE-ONE-STEP only, if P5b is open. This is recorded as the identity, not as emergence.
  - ME-NEGATIVE-SCOPED if P5b is refuted by a counterexample with ε_K bounded below before
    K = ℓ√d.
  - The linear-microscopic comparison is reported beside every verdict. A positive verdict that
    the comparison shares, and R_q does not exceed, is attributed to the microscopic linear part.
  - Q4c is reported as a scaling statement only if proved. A computation can refute it, not
    establish it.
  - INCONCLUSIVE otherwise.

### Q5. Secondary: multi-component windows and the exact k = 0 sector (parked with a named gap if not reached)

- **Q5a (N-a). Proof P6.**
  - At k = 0 the symbol of an O_h-equivariant integer coupling is an integer symmetric matrix.
    Stability needs spectrum in [−2, 2] with eigenvalue 2 at k = 0 (massless), and eigenvalue
    ≥ −2 at k = (π, π, π).
  - Apply the classification of integer symmetric matrices with spectrum in [−2, 2] (cyclotomic
    matrices, McKee and Smyth 2007, extending Smith; read at P0). Then check quadratic isotropy
    of the massless branch.
  - Verdicts: POSITIVE (a symbol and the window rule exhibited), NEGATIVE-SCOPED (an obstruction
    for stated K and range), INCONCLUSIVE.
- **Q5b (COND). Proof P4.**
  - Over ℤ, COND is empty (independently hand-checked: the zero state gives F(0) = 0, and a
    single-site state gives 6F = 2A, so F = A/3, which is not an integer at A = 1). Write this
    up.
  - Over ℤ/q with 3 ∤ q: does COND force F to be additive, up to terms that vanish under the
    conservation identity?
  - Verdicts: DECIDED-FORCES-NL1, DECIDED-ADMITS-NONLINEAR, or OPEN.
  - DECIDED-FORCES-NL1 would be a candidate selection of linearity for #1049 criterion 1,
    conditional on exact conservation. It would be reported, not adopted. If NL-ENERGY starts
    first, Q5b is handed to it.

### Productivity test (§A.31, fixed now)

The unit is a gem iff it yields at least one of:
- (i) a proved theorem about EE for a stated rule and readout class, with every hypothesis named,
  that extends beyond W-1 as sketched (P1's integer-affine form counts);
- (ii) a proved finite-q regime with explicit bounds on η and τ, or an asymptotic AE carried under
  a named hypothesis, for a rule outside `AFF_*`;
- (iii) a proved characterization of the rules meeting a stated defect bound, extending beyond W-2's
  pointwise residue argument (for example to 𝒫_smooth with the trajectory bound, or to general
  d);
- (iv) a ME-POSITIVE(K) or ME-NEGATIVE-SCOPED verdict in Q4, or a resolution of Q5a or Q5b.

Q2-F, W-2 as sketched and the one-step Hermite identity are ELABORATING, not gems. Any other
outcome, including a relabelling of prior results under the new measures, is a non-gem and is
recorded as such.

## 6. Controls

The known answers are fixed on paper or on the kernel record, and are reproduced first.

| Id | Object | Known answer that must be reproduced | Source | Voids if it fails |
|-|-|-|-|-|
| PC-1 | REAL map, R-SITE | EE with D ≡ 0 | definition | every verdict |
| PC-2 | LIN, d = 1, α = 1, R-SITE | EE on the window: an exact integer massless wave | direct | Q1 |
| PC-3 | LIN, d = 3, α = 1 and α ≡ 3⁻¹ mod 2^16, R-SITE | exact closure with integer L is detected; L̂(0) = 6, or no window, so L is not in 𝒯 | A5-PHYS §5.1 | Q1, Q2 |
| PC-4 | the site-wise relabelling of PC-2 by the transposition of representatives 1 and 2 | labelled EE-RELABEL, not EE | N3 | Q1 |
| LB-1 | modular linear wave rule, d = 1, block-sum readout, L = 6, b = 3; and L = 4, b = 2 | no coarse rule closes, for every q ≥ 2; the L = 4, b = 2 case closes | Round H-A `h3a_no_closure`, `h3a_control_L4_closes` [K] | Q4c (block readouts) |
| NC-1 | S1, any readout commuting with uniform shifts | a uniform shift A gives an F-shift of A: the uniform mode is gapped, so no EE, AE or ME | one line | Q2–Q4 |
| NC-2 | X-NL, same | a uniform shift gives an F-shift of 0: gapped | A5-FEAS S3 | Q2–Q4 |
| NC-3 | S4, R-SITE | the response is quadratic in A, so η is unbounded as A grows | one line | Q2 |
| SC-1 | S2 (T_os, j = 1) on an axis plane wave | the four transverse neighbours equal the centre value, so S2 gives the axial one-dimensional sum where the centre lies between its axial neighbours: speed 1 against the target's 1/√3, and η bounded below. It passes B-LW at k = 0 (F10). If η does not separate S2 from REAL, the measure is void | direct hand calculation, independent of W-3 | Q2, Q3 |
| TC-1 | a Koopman eigenfunction of the whole torus as readout | rejected by N2 | definition | Q1, Q4 |
| TC-2 | a conserved or frozen quantity as readout | rejected by N1 | definition | Q1, Q4 |
| KA-1 | R_q at c = q/2 | the deviation identity (UNIV-1 Lemma 2.1), L̂(0) = 2 (A5-FEAS S3), δ_abs = 1/3 | record; hand check | Q2, Q4 |
| MC-1 | real linear update read through R-MEAN(3) under H-DITHER | exact one-step mean-linearity, attributed to the microscopic linear part | linearity of expectation, whatever the residual law (MC-2 is its contrast) | Q4 |
| MC-2 | R_q through R-MEAN(1) | equals the site readout: mean defect 1/3 | KA-1 | Q4 |

- **The exact linear rule as positive control.** PC-2 and PC-3 together play this role: the rule
  must pass exact closure in both dimensions, and must pass the normalized target only at d = 1.
- **Nonlinear rules expected to fail:** NC-1 to NC-3.
- **Control that can fail the measure itself:** SC-1.
- **Reclassified:** the real map under a block readout (draft 0's PC-1b) has no known answer on
  record, so it is now a paper obligation (P7), not a control.

## 7. Proof attempts on paper, in order

| Id | Content | Feeds | Stop rule |
|-|-|-|-|
| P0 | Literature step (audit Step 4): the audit's §8.2 items; McKee–Smyth and Smith for N-a; exact lumping and linear factors of cellular automata; dithered quantizers in feedback loops; small-amplitude limits of integer lattice maps | all | bounded to the items listed; findings recorded with citations |
| P1 | W-1, its integer-affine form, d = 1, edge cases | Q1 | proved, refuted, or gap named |
| P2-0 | the finite-q floor | Q2-F | same |
| P2 | W-2, pointwise | Q2-C | same |
| P3 | stationarity, defect, ℓ² Duhamel bound, window, lower edge; τ_∞ attempted separately | Q2-R, Q2-A | same |
| P3b | T_os doubling lemma and O(A/ℓ²) response | Q3 | same |
| P5a | ε₁ for 3 ∤ m | Q4a | same |
| P5b | persistence of the residual law over K steps, or a counterexample | Q4b | same, or park with named gap |
| P7 | the real map under R-BLOCK(b): AE as b/ℓ → 0 | Q4c | same |
| P6 | the cyclotomic classification applied to N-a | Q5a | park with named gap if not closed |
| P4 | COND over ℤ (write-up) and over ℤ/q | Q5b | park with named gap if not closed |

Each proof is driven to a result or a named wall before the next starts (§A.12, depth-first), with
P0 first. §A.31 skepticism is applied to every favourable branch (§10).

## 8. Computation, stated separately for later approval

None of this is authorized by the plan.

**Conditions on every computation.**
- The rules run in exact integer arithmetic.
- The target evolution φ^lin and the diagnostics η and τ use double-precision floating point.
  They are regime diagnostics, not certifications of exact zeros, so the exactness rule of the
  Code Review Rules is not engaged.
- Every run starts with its controls.
- Scripts and outputs are committed with their digests.
- Runs are local and bounded (§A.40), with no CI dispatch.

| Id | Purpose | Instances | Size | Decides |
|-|-|-|-|-|
| C1 | regime map: η and τ for REAL, LIN (d = 3, α = 1), R_q, T_os (3 members), S1, X-NL, S4 on 𝒫_smooth, each at its recorded background | d = 3 torus L = 32; ℓ ∈ {8, 16}; A ∈ {2^0, 2^2, …, 2^12}; q = 2^16; T = ⌈2ℓ√3⌉ ∈ {28, 56}; 4 smooth profiles fixed now (two axis plane waves, one diagonal plane wave, one sum of two modes) | 32³ × 84 × 7 × 4 × 9 ≈ 6.9 × 10⁸ site updates; well under an hour with vectorized integer arithmetic | instance support for P3 and P3b; a counterexample to either refutes it |
| C3 | persistence of the residual law (Q4b) | (a) exact: the d = 2 member of the same rounding construction, ⌊(Σ_nn y + 1)/2⌋ − y(t−1) on ℤ, at the d = 2 normalization 1/d = 1/2, with L = 3 and m = 2: all 2^18 residual states, 16 coarse histories fixed now, K ≤ 6. (b) sampled: RZ at d = 3, L = 12, m = 3, 10⁴ residual samples from a fixed seed, 4 coarse fields, K ≤ 8 | (a) ≈ 2.5 × 10⁸ site updates; (b) ≈ 5.5 × 10⁸ | (a) exact for its instances; (b) is evidence only; either can refute P5b |

- **Dropped from draft 0.** C2 is dropped: the one-step mean is Hermite's identity (Q4a). C4 is
  dropped: P6 uses the cyclotomic classification first. If P6 stalls, an enumeration is proposed
  then, with O_h acting by the signed-permutation representation of §4.
- **Disclosure for C3 (a).** The d = 2 member is a dimensional analogue used only because exact
  enumeration is feasible there. It is not the physical d, and it is not a member of §4. Its rounding
  ⌊(Σ + 1)/2⌋ rounds ties upward, so it fails reflection covariance (iii) (Σ = 1 gives 1, Σ = −1
  gives 0) and is not in class T; no Q3 or class-T inference draws on it. Under uniform residuals
  with m = 2, Hermite's identity with n = 2 gives exact one-step mean-linearity, so it remains a
  valid persistence instance for Q4b.
- **Order.** C1 would be requested only after P1 to P3b are written; C3 only if P5b stalls.

## 9. Invariants and checkpoints (§A.41)

| Invariant | Checkpoint |
|-|-|
| Decision rules, members and controls are those of the approved plan | the plan's sha256 is recorded with the owner's approval; any change is a recorded amendment, made before the affected result |
| Controls precede the verdicts they control | the report's control table is committed before, or with, the first verdict |
| No member is added or adjusted | §4's member list is quoted unchanged in the report |
| Every [W] item is reviewed before it is cited outside this unit | the result review lists each [W] item and its outcome |
| Hypotheses are carried | each verdict line names H-WIN, H-READ, H-DITHER and H-ARCH where used |

## 10. Disclosures and skepticism (§A.31)

- **Prior knowledge.** The writer sketched W-1 to W-3 and the stationarity lemma while drafting.
  The independent review hand-checked all four. The decision rules allow the opposite of each.
- **Favourable reading of Q2.** At most, Q2 gives a finite-q regime for R_q, and asymptotic AE
  under H-ARCH. Q2-C's pointwise uniqueness says nothing about provenance. Q2 gives no credit
  toward any A5-FEAS outcome, and MS3 stays.
- **Favourable reading of Q4.**
  - One-step mean-linearity is Hermite's identity under an assumed uniform dither. It becomes
    emergence only if Q4b shows that the dynamics maintains the dither.
  - Even then, it is attributed to the microscopic linear part wherever the linear-microscopic
    comparison does as well.
  - H-DITHER has no physical support beyond permission.
- **Physical scale.** Q2's dependence on q is a structural statement. Confronting it with observed
  long-wavelength propagation needs a lattice-scale identification (SM:222) and a field
  calibration that the corpus does not fix. It is recorded as a consequence, not as a test passed
  or failed (§A.23, §A.24).
- **No universal claims.** No result is stated beyond its class, readout, preparation class and
  hypotheses. A failed member is not evidence against nonlinear dynamics in general (owner,
  c.7292348801).

## 11. Coordination

| Thread | Boundary | What passes between them |
|-|-|-|
| #914 OI–QM (highest priority) | EMERGENT-LIN does not touch the finite-horizon representation, preparation, records or access. The O-ACC/O-REC successor plan and the record-formation diagnostic stay on #914 | the R_q regime map (Q2-R): where R_q is linear and where its nonlinearity is active. The records and gates of COMP-2, STRING-2 and UNIV-1 lie in the nonlinear, low-amplitude regime |
| #1010 NL-DEPTH (planned in parallel, same writer) | adopted boundary: **EMERGENT-LIN owns every linearity target**, on any carrier and level structure, including mean-linearity under sub-resolution structure (NL-DEPTH's former Q2b is this plan's Q4). **NL-DEPTH owns level-structure targets**: backflow, memory, coherence and protection on its digit, amplitude and product levels | NL-DEPTH keeps Q2a (attribution of R_q's leading-order linearity to level mixing), answered from this unit's records. Its definition D-EL adopts §2.5–§2.6 here by reference. Its C-N3 drops the Q2b portion. NL-DEPTH Q3/Q5 cite this unit's stationarity lemma (P3.1) as a candidate storage and protection mechanism; it is computed once, here |
| #1694 OI-GAUGE-UNIFICATION | the uniform translation gauge of SM:96 is used here only as condition (i) of class T | any result tying covariance under that gauge to masslessness is reported to #1694 |
| #1217 COMPLEX-CARRIER-1 | the complex structure J is defined on the real lift of a linear law, off its null modes | an approximate or mean law gives a leading-order law on which J can be read. Whether J survives the corrections is passed to #1217 and not studied here |
| NL-ENERGY (queued; #1049 with #1217) | EMERGENT-LIN does not search for conserved densities | Q5b is the exact k = 0 conservation question; it is handed over if NL-ENERGY starts first. GR:699 needs both NL5 and an energy |
| NL-HYD (#1071) | the hydrodynamic route to linear sound is NL-HYD's | §2's definitions and measures are offered for judging that route |
| #1636, #1574 (open PRs) | not touched | #1636's robustness bound against a real-wave defect is read at P0 for overlap with P3 |
| NL-BELL (#1234, #1060), POSIT-MIN (#1480) | not touched | none |

## 12. Non-goals

- No change to A5's status, the posit ledger or any premise. No hypothesis of §3 is adopted.
- No manuscript, Lean, census or registry change. Findings that bear on manuscript text (for
  example Q2-A against SM:94) are recorded for a separately authorized propagation.
- No reinterpretation of the frozen A5-FEAS records or their labels.
- No new rules beyond §4. No tuning of any member.
- No study of records, memory, computation, confinement, access or protection (#914, NL-DEPTH).
- No conserved-energy search (NL-ENERGY). No hydrodynamic closure (NL-HYD). No gauge-algebra
  derivation (#1694; A5-PHYS node N-c). No Bell route (NL-BELL). No posit audit (POSIT-MIN).
- No universal impossibility claim from finite instances. No claim about observed physics beyond
  §10.

## 13. Review, approval and stop conditions

- **Plan review.** The independent review of draft 0 is answered in §15. A re-review is confined to
  those changes (§A.41). The plan then goes to the owner for the execution decision and,
  separately, for any of §8.
- **Result review.** One independent non-author review of the report, before any landing request.
- **Stop conditions.**
  - A failed control voids the verdicts listed for it and stops the questions it controls.
  - A provenance anomaly stops all work (§A.26).
  - A proof that would need a new premise, a manuscript change or an unapproved computation stops
    at that point and goes to the owner.
- **Owner questions.**
  1. Is η the primary error measure, with finite-q regimes as the primary object, and B-H/B-LW
     reported beside it?
  2. Are H-DITHER and H-ARCH acceptable as physically provisional hypotheses, carried in every
     conclusion, with the support levels of §3?
  3. Is the adopted boundary with NL-DEPTH (§11) confirmed, with Q2b moving here?
  4. Should Q5 be in scope, or parked now with its named gaps?
  5. Is C1 approved now, to run after P1 to P3b, or should every computation wait for the paper
     results?

## 14. Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|-|-|-|
| COMP-2 `0cb7eab1`, STRING-2 `0f882924` | §11's note on the low-amplitude regime | provenance only |
| #1049 comments 7310539318 and 7292348801 | authorization; owner's statement on failed candidates | provenance of authority |
| NL-DEPTH plan draft and the joint overlap review | §11 boundary | provenance; no conclusion depends on them |
| Open PRs #1636, #1574 | §11; P0 | provenance only |

## 15. Review disposition (draft 0 → draft 1)

| Finding | Severity | Disposition | Where |
|-|-|-|-|
| F1: hypotheses not physical-first, no support levels; H-DITHER's warrant over-read from Main:740 (iv); H-ARCH's motivation is a permission | major | §3 rewritten: each hypothesis is stated as a physical property first, with mathematical, physical and empirical support. H-WIN and H-READ are marked as modelling choices; H-READ cites A1-08's SOURCE GAP. H-DITHER's physical support is narrowed to "none beyond the stationary selection, which does not imply it". H-ARCH is recorded as a permission, with the Layer-0 test noted. Carrying rules added | §3; §5 productivity |
| F2: AE false for every rule at fixed q under R-SITE | major | §2.6 makes finite-q regimes the primary object. Q2 is split into Q2-F (the finite-q negative, a stated result), Q2-R (R_q's explicit region), Q2-A (asymptotic, under H-ARCH, carried) and Q2-C. H-ARCH is listed for Q2-A. Q4 is the route that may avoid the 1/3 floor at fixed q | §1.4, §2.6, §3, §5 Q2 |
| F3: POSITIVE-FORCED overclaims | moderate | removed. Q2-C is PROVED-POINTWISE with no provenance consequence. The scale version is stated one direction at a time (Q2-D). Gem item (iii) is narrowed to extensions beyond W-2 | §5 Q2-C, Q2-D, productivity |
| F4 and the overlap review: Q4 underdefined; duplicates NL-DEPTH Q2b | moderate | R-MEAN(m) defined: coarse variable z = ⌊X/m⌋, modulus m, residual ρ, field = conditional mean. Q4a recorded as Hermite's identity [O/EA], not a proof task. Q4b persistence is the task. Boundary adopted: EMERGENT-LIN owns linearity targets (ND Q2b moved here; ND D-EL adopts §2.5–§2.6; C-N3 drops Q2b); NL-DEPTH owns level-structure targets | §2.2, §2.6 ME, §5 Q4, §11; audit §7 |
| F5: T_os not derived from its motivation; "no division" excludes R_q post hoc | moderate | reflection covariance added as (iii), with its source. The derivation from 21 pairs to 3 is shown. Covariance is scoped to the window or H-ARCH. "No division" is dropped: R_q is in the wide class T, as its reference member, and T_os is stated plainly as the subfamily without weighted averages | §4 |
| F6: Round H-A and A1-08 missing | moderate | cited (audit I11, I12). H-A gives control LB-1's known answer. A1-08 sets H-READ's physical support | §1, §3, §6; audit §8 |
| F7: equivalences with one-direction support | minor | the audit's I2 is restated one direction at a time. Q2-D gives each direction its own obligation. §5 general rule added | §5; audit I2 |
| F8: PC-1b and SC-1 known answers; EE horizon | minor | PC-1b reclassified as paper obligation P7, with LB-1 (H-A [K]) as the block control. SC-1's known answer is now the independent axis-plane-wave calculation. EE's horizon is harmonized (T = 2 for Q1; stated otherwise) | §2.5, §6, §7 |
| F9: lattice propagator risk in P3.3 | minor | τ uses an RMS norm, with the ℓ² spectral bound; the sup-norm version is attempted separately | §2.6, §5 Q2-R |
| F10: C1 inconsistent and oversized; exact arithmetic for φ^lin; C4's O_h action | minor | C1: ℓ ∈ {8, 16}, L = 32, 7 amplitudes, about 6.9 × 10⁸ updates; floating point for φ^lin and the diagnostics, with the reason stated. C4 dropped; the O_h action is stated for any later enumeration | §8 |
| F11: no writer check; directory check; adjacent PRs | minor | writer and directory checks recorded; #1636 and #1574 noted | §0, §11, §14 |
| F12: literature for N-a | nit | McKee–Smyth and Smith added to P0, and P6 is based on them | §5 Q5a, §7; audit §8.2 |
| Hand checks (W-1 stronger form; R_q's η exact; stationarity's source; Q5b over ℤ) | — | adopted, with the review's hypotheses, and cited as hand-checked, not as reviewed derivations | §1.5, §5; audit §6, §9 |
| R1 (re-review): R-MEAN's residual law differed from ME's; Q4a's identity transferred only under the dynamically produced law | moderate | R-MEAN's field is now the conditional mean under the residual law the dynamics produces from ν (ν at the initial slices only), the same law as ME; Q4a transfers to φ by the tower property, and Q4b's uniformity question decides whether φ stays the simple coarse readout | §2.2, §2.6 ME, §5 Q4a |
| R2: MC-1's source | nit | source corrected to linearity of expectation, whatever the residual law; MC-2 noted as its contrast | §6 |
| R3: ME-POSITIVE's limiting variable | nit | stated: ε_K = 0 for every K ≤ ⌈ℓ√d⌉, or ε_K → 0 as ℓ → ∞ with K = ⌈ℓ√d⌉ at fixed m | §5 Q4 |
| R4: RMS needs a finite site set | nit | τ's RMS is over the torus, or over the prepared deviation's support and its graph cone up to T on ℤ^d | §2.6 |
| R5: C3(a)'s d = 2 rounding is not reflection covariant | nit | disclosure added: it fails (iii), is not in class T, and no Q3 or class-T inference draws on it; it remains a valid persistence instance by Hermite's identity with n = 2 | §8 |
