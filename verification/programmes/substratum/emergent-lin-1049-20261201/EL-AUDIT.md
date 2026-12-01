# EMERGENT-LIN (#1049): audit of observer-level linearity in OI

**Standing.** Planning audit for the EMERGENT-LIN unit, draft 1 (unchanged by the re-review of draft 1, ACCEPT WITH NITS, whose nits concern the plan). Model-written by the designated
writer. Draft 0 was independently reviewed: REJECT, revise and resubmit. This draft applies the
review's findings that bear on the audit; §11 records how each one was handled. Read-only: source reading on `main` and hand algebra. No
computation, no commit, no GitHub write, no manuscript, Lean, premise or registry change. Nothing is
adopted. Items the writer derived while drafting are labelled [W] and are unreviewed; the plan
(`EL-PLAN.md`) carries each of them as a proof obligation, not as a result.

- **Authorization.** Owner `amaybaum`, #1049 comment 7310539318 (2026-12-01T12:01:55Z), quoted:
  "Start EMERGENT-LIN (#1049) and NL-DEPTH (#1010) planning in parallel, with Claude as the
  designated writer, subject to existing writer-ownership checks." and "For EMERGENT-LIN,
  investigate both exact and approximate emergence of linear observer-level dynamics from
  nonlinear microscopic rules." One independent review precedes the owner's execution decision.
- **Base.** `main` at `29e3f44b1e624b66fa7e289b5e11afb80cd2019d` (the A5 retirement landed:
  #1692 as `c38d3162`, #1693 as `29e3f44b`). `Main:n`, `SM:n`, `Sub:n`, `GR:n` are lines of
  `papers/Main.md`, `papers/SM.md`, `papers/Substratum.md`, `papers/GR.md` at that commit.
  `A5-DA` is `verification/programmes/substratum/a5-linear-affine-20261104/a5-feas-1049-20261130/A5-DEPENDENCY-AUDIT.md`;
  `A5-FEAS` is the feasibility study in the same directory (plan, checkpoints S1 to S5, the S6
  corrections); `A5-PHYS` is `.../a5-phys-1049-20261130/REPORT.md`; `UNIV-1`, `UNIV-2` are
  `verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md` and
  `.../univ-2-20261120/RESULT.md`.
- **Labels.** [K] kernel on `main`; [EA] exact algebra, reviewed where its source says so;
  [EC] exact finite computation (supports the instances computed); [P] paper derivation;
  [W] writer's derivation in this draft, unreviewed; [O] external literature from memory, not
  re-read.
- **Goal link (§A.47).** #1049 (Foundational): which observer-level linearity OI's results
  consume, and what is on record about obtaining it from nonlinear substratum rules. This audit
  fixes the starting inventory for EMERGENT-LIN; it decides no status.

## 1. Status after the A5 retirement

- A5 is linearity of the update map; for the alphabet ℤ/q, additivity of the update. It is a
  named conditional assumption, not a framework premise, and nonlinear updates are admissible
  (Sub:100; Main:370; Main:740 no longer lists it; #1049 comment 7306540086).
- The retirement changed no proof, Lean statement or identifier. Results that use linearity of
  their model's whole update cite A5; observer-level and sector-level results state their
  narrower condition.
- The owner's framing of the open question (#1049 comment 7306540086): "whether linearity of the
  observable dynamics can be derived from nonlinear substratum dynamics." The owner also directed
  (c.7302596688) that OI impose neither linearity nor nonlinearity by default, and that linearity
  may be introduced as an explicit local hypothesis where it enables progress.
- Posits that still shape the question (Main:740): (viii) site factorization; (x) nearest
  neighbour on the reference class; (xi) centre independence; (xiii) the second-order form
  x(t+1) = F(x(t)) − x(t−1) over a finite abelian group; (vi) isotropy (E4). EMERGENT-LIN works
  inside these unless a question says otherwise.

## 2. What "linear" means in the corpus

The five notions the owner fixed (#1049 c.7289373663; A5-FEAS plan §1) are kept apart throughout:

| Label | Notion | Holds for |
|-|-|-|
| NL1 | fundamental update linearity: F additive over the alphabet group (A5) | the linear models only |
| NL2 | affine dynamics (`AFF`) | affine models |
| NL3 | cross-level linearity: the map from substratum observables to observer observables is linear (a conditional expectation, a linear projection P) | every rule, by construction of P |
| NL4 | Koopman linearity, f ↦ f∘φ | every bijection |
| NL5 | emergent physical linearity: an observer-level linear evolution law on a physically identified field, exact or to leading order | posited at the observer level; supplied by no rule exactly |

Two separate axes of approximation occur and must not be merged:
- **approximation in wave number** (lattice corrections at O(k⁴), Corollary 1a (ii), SM:258; the
  "bounded low-momentum envelope" of SM:268). This is present even for an exactly linear law;
- **approximation in amplitude** (nonlinear corrections). This is EMERGENT-LIN's subject, together
  with the choice of readout.

## 3. Observer-level linearity in existing results: three senses

### 3.1 Exact closure (posited NL5)

- **Lemma 1c (iii)** (SM:252): on the companion realization (current field visible, retarded
  register hidden) the memory kernels are K₀ = −I, K_{m≥1} = 0, so the visible law is exactly a
  memoryless reversible second-order linear update. This is the closure the wave and gauge
  results consume (A5-DA F1, CONFIRMED-WITH-QUALIFICATION).
- **Corollary 1b** (SM:270): an observer-level Markov part that is scalar, translation-invariant,
  nearest-neighbour, O_h-equivariant and constant-preserving is p₀ + p Σ; with observer-level
  centre-freedom it is A/(2d). The normalization 1/d is a theorem conditional on observer-level
  CI (SM:276).
- **Theorem 1** (SM:278): given Corollary 1b *and the reversible second-order temporal update*,
  the normalized branch has a massless Klein–Gordon limit with speed 1/√d.
- **SM §4.4** (SM:312 to :340): the K-component linear update is "stated on the observer-level
  branch of Corollary 1b, so its components are observer-level field values, not the ℤ/qℤ
  alphabet of the substratum" (SM:312). Theorem 4, Lemma 4a, Proposition 4b and Theorem 5 are
  proved on that observer-level update. SM:428 and SM:511 now place the stabilizer computation on
  the observer-level update of §4.4 (the retirement applied A5-FEAS F9).
- **The bridge** (SM:232): "the map φ → L_obs → Δ_g is not proved anywhere in this framework";
  until it is supplied the dispersion results, the 2σ/15 coefficient, the Lorentz argument and
  Theorem 6's mode count "rest on an operator whose relation to φ is assumed rather than
  derived".

### 3.2 Effective linearity (automatic, NL3 and NL4)

- **Theorem 1a** (SM:242): for the Koopman operator of any bijection and a linear projection
  commuting with the spatial symmetry, the exact projected evolution is a Markov term plus memory
  kernels plus an initial term (Mori–Zwanzig structure, SM:250). Exact, for every rule, with
  memory.
- **Lemma 1c (i), (ii)** (SM:252): the conditional-expectation projection is invariant under
  measure-preserving visible-fixing relabellings; the observer-level dispersion is the zero set of
  the memory-resummed Schur complement. Exact, for every rule.
- **Linearity of the represented state.** The finite-horizon representation, unitarity and the
  characterization theorem (Main §2.3, §3.1 to §3.4; [K] `obsTheory_rule_independent`) are linear
  in distributions or density operators for every bijection. This is the linearity of quantum
  evolution in the state; it is NL3/NL4 and is not EMERGENT-LIN's target. A5-FEAS labels K1 to K3
  "NONE" (no linearity beyond NL4).

### 3.3 Approximate linearity (NL5 to leading order in amplitude)

- **SM:298:** "Away from alphabet-boundary crossings its [the rounded rule's] error relative to
  the real linear update is at most 1/3 per site and step; a boundary crossing can change that
  comparison by order q/3."
- **UNIV-1 Lemma 2.1** [W, EC D1, one direction]: about the uniform background c = 2^15, the
  rounded rule Q = R_{2^16} is exactly the integer rule RZ, y(t+1) = ⌊(Σ_nn y(t) + 1)/3⌋ − y(t−1),
  for |y| < 2^15. About c = 0 the vacuum is explosive.
- **A5-PHYS §5.4** [P, model-reviewed, on `main`]: about c = q/2 the leading-order lift of R_q is
  the d = 3 wave equation with α = 1/3, massless, speed 1/√3, "over times short against A".
- **A5-FEAS S3**: R_q at c = q/2 is RECOVERED-LO-FLAGGED under both bridge readings B-H and B-LW
  (flag MS3: R_q is built as a rounding of the linear formula); X-NL and S1 are NOT-RECOVERED.
  This is the only amplitude-approximate NL5 on record, for any rule.

## 4. Which results consume which sense

| Result | Location | Linearity consumed | Supplied by a rule? |
|-|-|-|-|
| Finite-horizon representation, characterization theorem, unitarity, recurrence | Main §2.3, §3.1–§3.4 | NL4 only | yes, every bijection |
| Causal cone, Bell ceiling | Main:370, Main:426 | none (stencil of (x), (xiii)) | yes |
| State-independence of G_φ^K | Main:370 | NL1 (or NL2) | linear/affine models only; a state-dependent graph needs a non-linear update |
| Exact projected identity; Schur-complement dispersion | SM:242, SM:252 (i)(ii) | NL3, NL4 | yes, every bijection (with memory) |
| Quadratic isotropy of any surviving quadratic term | SM:258 Corollary 1a | NL3 + O_h equivariance; nondegeneracy b_A ≠ 0 separate | yes for isotropy; b_A ≠ 0 not supplied |
| Normalized kernel A/(2d) | SM:270 Corollary 1b | observer-level CI and constant preservation | no rule shown |
| Massless KG branch, speed 1/√d, Lorentz argument, 2σ/15, Theorem 6 mode count | SM:278, SM:230–:232 | exact NL5 closure (Lemma 1c (iii)) | exactly: no; to leading order: R_q only, flagged |
| Wave-form lemma | SM:224; Sub:159 | NL1 (form selection; A5 named) | linear models; under B-H no scalar affine ℤ/q rule supplies α = 1/d (A5-PHYS §5.1, AW-A5PHYS-1) |
| Same wave equation for visible and hidden lattice sectors | Sub:50 | via Sub:159 (A5 named) | linear models |
| Multi-component mass spectrum, one cone, custodial scalarity, stabilizer | SM:318–:340 (Theorems 4, 5; Lemma 4a; Prop. 4b) | exact multi-component NL5 at observer level; H-link, H-cust | no rule shown; Prop. 4b's product argument is rule-agnostic |
| Determination Proposition | SM:1432 | "wave-equation dynamics" in the constitution C, and the observer-level update of §4.4 | as above |
| Strong-CP: T-invariance, θ ∈ {0, π} | SM:625, SM:633, SM:651 | none for T; θ̄ not fixed (A5-FEAS C1) | T yes, every (xiii) rule |
| Weak-field equipartition | GR:699 | "the emergent boundary modes are harmonic (the [SM] wave equation)": NL5 at leading order, plus an assumed energy shell | no rule shown |
| Stationary law, scalar Gaussianization | SM:292–:298, SM:1416, SM:1225 | not linearity; full-shell sampling and a real conserved energy | neither the linear rule nor R_q (MIX-PHYS E6; A5-FEAS F7) |
| Alphabet-size hypothesis | SM:94 | none stated; the dispersion's q-independence "applies to the observer-level operator" (SM:232) | hypothesis |

Two consequences for EMERGENT-LIN:
1. Every physical result that the A5-FEAS controls K5 (propagation) and SM §4.4 (gauge chain)
   need consumes **exact or leading-order NL5 on an observer field**, never NL1 directly
   (A5-FEAS: K5 NEEDS-NL5-ONLY; Theorem 5's stabilizer B1 RESOLVED-OBSERVER).
2. NL5 is supplied by no rule exactly, and to leading order by R_q alone, under a flag.

## 5. What the A5 feasibility study found (accepted INCONCLUSIVE at `f44fcc75`, c.7302596688)

- **Verdict INCONCLUSIVE** (S5 as corrected by S6): O1 fails (no NEC label for any control); O2
  fails on K4 and K6 (UNDETERMINED); O3 unreachable at freeze.
- **Q-A:** K1–K3 NONE; K5 NEEDS-NL5-ONLY, with K5's necessity of NL1 or NL2 refuted by R_q
  (conditional on A5-PHYS §5.4); K4, K6 UNDETERMINED; R9, R17, R23 NEC only definitionally.
- **Q-B:** R_q RECOVERED-LO-FLAGGED (B-H, B-LW); X-NL and S1 NOT-RECOVERED. S1 fails because the
  maximum is idempotent (a uniform shift A gives F-shift A, not 2A).
- **Findings carried forward (CHECKPOINT-S5 §3, corrected by S6 C14):**
  - F1: for a (xiii) rule, the readout mod 2^m depends on digits at or above m iff the site map
    fails to preserve digit levels (2-adic non-1-Lipschitz). Linear, affine and integer-polynomial
    rules preserve levels; R_q, X-NL, S1 do not.
  - F3: two notions of "deeper level": digit depth (profinite) and amplitude scale (archimedean).
    R_q couples them through a threshold on amplitude.
  - F6: a massless uniform mode in the (xiii) form needs F(c + A·1) − F(c) = 2A at leading order
    (under B-H and B-LW).
  - F7: no real local conserved density at the windows tested, for the linear rule and the three
    nonlinear members alike (20 ABSENT certificates).
  - F10: the B-LW reading fixes the leading-order operator only at k = 0.
- **Owner, quoted (c.7292348801):** "Failure to identify a successful nonlinear replacement is not
  evidence that fundamental linearity is necessary."

## 6. The rounded rule R_q (SM:294)

- Definition: x(t+1) = ⌊(Σ_nn x(t) + 1)/3⌋ − x(t−1) mod q on the representatives 0, …, q − 1;
  measured at L = 20, q = 2^16.
- Two distinct nonlinearities, which the corpus already separates (SM:298): the **rounding**
  (error at most 1/3 per site and step) and the **alphabet-boundary crossing** (order q/3).
- Numerics (SM:294) [EC/N]: a unit perturbation stays order one for tens of steps, then jumps at
  the first boundary crossing; broadband spectra, decorrelation, cycle consolidation; no
  polynomial invariant of degree ≤ 2 at the computed instances; real energy drift 3.6 × 10⁻³ over
  400 steps.
- Not affine under any relabelling of its pair alphabet into any abelian group (UNIV-1 Prop. 1.4,
  [W, EC A4]); so it is outside `AFF_*` and its K5 role is not a relabelled linear rule.
- Nonlinear phenomena it hosts at amplitude one about c = q/2 (off `main` unless stated): native
  AND, fan-out and composition (COMP-2, [EC]); confined stationary breather lines (STRING-2,
  [P]); line-sector signals, memory trits, frozen lines (UNIV-1, [EC], on `main`). These all lie
  in the low-amplitude regime, where the rounding is not small against the dynamics.
- **Writer's observation [W], to be checked in the plan (P3).** In the RZ deviation dynamics,
  with equal slices y(t−1) = y(t) = y, y(t+1) = y + ⌊(Δ_lat y + 1)/3⌋ where Δ_lat y = Σ_nn y − 6y.
  For Δ_lat y ∈ {−1, 0, 1} at every site the floor is 0, so every such configuration is
  stationary. Smooth profiles of amplitude A and wavelength ℓ have |Δ_lat y| ≈ A/ℓ²; the linear
  law predicts motion of that size per step, R_q predicts none when A/ℓ² ≲ 1. The approximate
  NL5 of §3.3 therefore needs A/ℓ² ≫ 1, and with A < q/4 also ℓ ≪ √q. The property it rests on
  is recorded in UNIV-1 ("Properties of RZ": `G(s) = ⌊(s+1)/3⌋` is the nearest integer to s/3,
  is odd, and G(s) = 0 iff |s| ≤ 1). The stationarity lemma itself, and the regime bound it
  gives, are not stated in the corpus (searched: "pinn", "dead zone", "Laplacian in" across
  `papers/` and `verification/`). It is consistent with UNIV-1's frozen lines and its 196 606
  fixed points.
- **Exact defect of R_q under the site readout** (independent review's hand check). Since
  ⌊(s + 1)/3⌋ − s/3 ∈ {0, −1/3, +1/3}, δ_abs = 1/3 on any generic class, so η = ℓ²/(3A) exactly.
  At fixed q, with A < q/4, η ≥ 4ℓ²/(3q), which grows without bound in ℓ. Under the site readout,
  approximate NL5 at arbitrarily long wavelength is therefore impossible at any fixed q. A regime
  exists only at bounded ℓ, or along q → ∞.

## 7. Level preservation and its bearing on emergence

- Audit §4.2 of A5-DA and A5-FEAS F1: linearity over the group defining the levels preserves
  fully invariant filtrations (p-adic digits); every A5 or affine rule, and every rule whose site
  map is an integer-coefficient polynomial, descends to each quotient mod 2^m. NATIVE-PADIC-1
  (`verification/programmes/substratum/recursive-substates/native-padic-bridge/`) and
  `OIBridge/NativePadicReduction.lean` [K] prove the instance for the wave stencil.
- **Bearing.** A level-preserving rule has an exactly closed factor at each level, and for a
  linear rule that factor is again linear mod 2^m: exact emergence of a linear law *on a factor*,
  but over ℤ/2^m, which is NL1 on the factor, not NL5 on a real field. A non-level-preserving rule
  (R_q) has no such factor, yet R_q has the only leading-order real NL5 on record. Exact digit-level
  closure and approximate amplitude-scale linearity are therefore different properties carried by
  different rules (A5-FEAS F3).
- **Division of labour** (adopted from the joint overlap review of the EMERGENT-LIN and NL-DEPTH
  drafts). The boundary is drawn by target, not by level type:
  - **linearity targets belong to EMERGENT-LIN**, on any carrier and any level structure. This
    includes mean-linearity under sub-resolution structure, which was NL-DEPTH's Q2b and is now
    EMERGENT-LIN's Q4;
  - **level-structure targets belong to NL-DEPTH**: backflow, memory, coherence and protection on
    digit, amplitude and product levels. NL-DEPTH keeps only Q2a (attribution of R_q's
    leading-order linearity to level mixing), answered from EMERGENT-LIN's records, and adopts
    EMERGENT-LIN's definitions (plan §2.5–§2.6) by reference.

  "Amplitude scale versus digit depth" (A5-FEAS F3) is not a usable boundary: sub-resolution
  digits of an amplitude carrier are amplitude scale in F3's sense, and both drafts claimed them.

## 8. What is known about emergence, inside and outside the corpus

### 8.1 Inside the corpus

| # | Item | Layer | Bearing |
|-|-|-|-|
| I1 | Exact projected identity with memory for every bijection (Theorem 1a) | [P]; standard | exact emergence *with memory* is automatic; memorylessness is the content |
| I2 | Lemma 1c (iii): memoryless closure holds exactly on the companion realization when the visible field's own update is linear | [P] | one direction only: under the value readout, a linear visible update gives exact memoryless closure. The converse (exact closure on a box forces F to be integer-affine there) is W-1's argument, [W] (§9) |
| I3 | No scalar linear or affine ℤ/q rule supplies α = 1/d under B-H at d ≥ 2 (A5-PHYS §5.1; integer increments give L̂(0) = 2d·a with a ∈ ℤ) | [P], model-reviewed | linearity of F does not give NL5 under the value readout |
| I4 | R_q about c = q/2 has a stable massless isotropic leading-order lift (A5-PHYS §5.4; A5-FEAS S3) | [P] + [EC] identity check | the only approximate NL5; flagged MS3 |
| I5 | F6: masslessness needs doubling of a uniform shift | [P] | S1 (idempotent max) and X-NL (XOR of equal values) fail it |
| I6 | B-LW fixes L only at k = 0 (F10) | [P] | the frozen weak reading cannot test the k² term |
| I7 | No local real conserved density at tested windows (F7); ENERGY-INV T2 for the linear rule (on `main`, `verification/programmes/gravity/energy-inv-873-20261130/`) | [EC]; [P] | no hydrodynamic route is available from the members tested |
| I8 | Reversible hexagonal lattice gas with exact mass and momentum conservation and fourth-order stencil isotropy, outside A5 (round H-B, `verification/programmes/hydrodynamics/round-h-b-reversible-fluid-substratum/`) | [K] | a conserving nonlinear witness, outside the (xiii) form and the cubic lattice |
| I9 | Proposition 4b: a component-local rule acting identically on six components gives a scalar complete response; SM:338 states that "the substratum's own nonlinearity is component-local" | [P] | the gauge chain already allows component-local substratum nonlinearity |
| I10 | Level preservation (§7) | [EA], reviewed | exact factor closure is NL1 on a factor |
| I11 | Round H-A (`verification/programmes/hydrodynamics/round-h-a-source-audit/result.md`; module `OIBridge/HydroSourceAudit.lean`). `h3a_block_state_not_closed` and `h3a_no_closure`: for the modular wave rule (α = 1) at d = 1, L = 6, b = 3, no coarse rule closes on the block-sum variable, for every q ≥ 2. `h3a_control_L4_closes`: at L = 4, b = 2 the block sum closes, since there it is α times the total sum. H0-a and H0-b: under an additive coarse map and an additive rule the coarse evolution is additive, and any closing coarse rule is additive on its range | [K] | exact closure of block readouts fails even for the linear rule. Block readouts can give NL5 only approximately, or in the mean |
| I12 | A1-08 (`verification/audits/foundations/a1-08-observer-field/FIELD-SOURCE.md`): SOURCE GAP for "a source-backed assignment of a particular real scalar site family to the actual observed phase registers"; disposition "Physical source remains NOT PASSED" | audit record on `main` | the physical source of a real scalar observer field, which every EMERGENT-LIN readout posits, is an open gap on record |

### 8.2 Outside the corpus [O], to be checked at the plan's literature step

- Mori–Zwanzig projection and memory kernels; Koopman operators; finite-dimensional
  Koopman-invariant subspaces containing the state coordinates are rare for nonlinear maps.
- Small-amplitude linearization in nonlinear lattices (Fermi–Pasta–Ulam–Tsingou): linear phonons
  at small amplitude, with a nonlinear time scale that grows as the amplitude falls. On a finite
  integer alphabet the ordering inverts: the rounding makes small amplitudes the nonlinear regime.
- Hydrodynamic sound in deterministic lattice gases (Frisch–Hasslacher–Pomeau and successors):
  linear sound at small amplitude and long wavelength, from exact conservation laws, with
  nonlinear and dissipative corrections.
- Gapless hydrodynamic modes arise from conservation laws or broken continuous symmetries.
- Dither: with a uniform random dither, the mean error of a uniform quantizer is zero for every
  input (Schuchman; Gray–Stockham), so the conditional mean of a rounding is exactly linear.
- Factor maps and conjugacies of cellular automata (Hedlund); additive cellular automata; exact
  lumping of nonlinear dynamics.
- Integer symmetric matrices with every eigenvalue in [−2, 2] are classified as the cyclotomic
  matrices (McKee and Smyth, 2007), extending Smith's classification of graphs of spectral
  radius at most 2. This bears directly on A5-PHYS node N-a: a stable massless multi-component
  integer symbol needs eigenvalues in [−2, 2], including 2 at k = 0.
- Hermite's identity, Σ_{r=0}^{2} ⌊(s + r)/3⌋ = s for integer s: under a uniform dither over the
  three residues, the rounding ⌊(s + 1)/3⌋ is exact in mean.

### 8.3 What has not been examined on record

- Exact emergence for multi-site readouts other than block sums, and for ensemble means. Round
  H-A (I11) settles exact closure of block sums negatively for the modular wave rule at one
  witness size.
- Mean-linearity under sub-resolution structure, beyond the one-step Hermite identity.
- An error measure scaled to the dynamical term: B-H and B-LW measure the defect against εA, the
  size of the field, while the wave dynamics is the second time difference, of order A/ℓ².
- The regime boundaries of R_q's approximate NL5 (§6 [W]).
- Multi-component integer couplings (A5-PHYS node N-a).
- Whether any nonlinear rule, under any readout, supplies NL5 with a derivation that does not use
  the linear formula (A5-PHYS node N-b).

## 9. Writer's preliminary derivations [W] (unreviewed as derivations; hand-checked by the independent review; carried into the plan as proof obligations)

- **W-1 (exact, site-wise readout).**
  - *Hypotheses actually used:* a scalar (xiii) rule that is centre-free, O_h-symmetric and
    nearest-neighbour at d ≥ 2; a site-wise readout with values in a lattice hℤ whose single-site
    increments generate hℤ; a stationary uniform background, F(c·1) = 2c; a box of amplitude
    A ≥ h, so that a unit single-site step stays in the box.
  - *Statement:* if the visible field obeys φ(t+1) = Lφ(t) − φ(t−1) exactly on the box, with L
    real and translation-invariant, then every increment n(y + e_k) − n(y) equals ℓ_ik ∈ ℤ (in
    units of h). So F is integer-affine on the box, and ℓ = a·1[k ∼ i] with a ∈ ℤ.
  - *Consequence:* L̂(0) = 2d·a, and the normalized massless branch (L̂(0) = 2) needs a = 1/d,
    which is not an integer at d ≥ 2. No rule, linear or not, has exact normalized NL5 under such
    a readout.
  - *Contrast:* at d = 1, a = 1 is an integer, and the exact linear rule x_{i−1} + x_{i+1} − x(t−1)
    is an exact massless wave.
  - *Relation to the record:* this generalizes A5-PHYS §5.1 from affine F to arbitrary F, because
    only the integrality of the increments is used.
- **W-2 (approximate, site-wise readout, d = 3; pointwise).**
  - *Statement:* with L = (1/3)Σ_nn, if |n(y) − Σ_j y_j/3| < 2/3 for every integer y in the box
    (𝒫_box), then n(y) = ⌊(Σ_j y_j + 1)/3⌋. Each residue class of Σ mod 3 leaves exactly one
    integer within that distance. The minimum absolute defect is 1/3.
  - *Scope:* the statement constrains values, and only under this absolute-defect criterion on
    the full box. It says nothing about how a rule is built. MS3 is a provenance flag. A5-PHYS's
    own (L1) allows defect up to εA, which is much larger than 2/3, and under that criterion
    other rules qualify. So W-2 does not empty node N-b as N-b was posed.
- **W-3 (order statistics).**
  - *Statement:* for F = x_(k) + x_(7−k), k ∈ {1, 2, 3}, on a smooth field Ag(n/ℓ),
    F = 2Ag + A ∂²_a g/ℓ² + o(A/ℓ²), where a is the axis of the k-th largest |∂_j g|.
  - *Conditions:* gaps between the |∂_j g| large against 1/ℓ, and A/ℓ² ≫ 1 so that rounding the
    preparation is negligible.
  - *Independent special case (review):* on an axis plane wave the other four neighbour values
    equal the centre value exactly. Then k = 1 gives the one-dimensional sum of the two axial
    neighbours wherever the centre lies between them, which is speed 1 against the target's
    1/√3. k = 2 and k = 3 give no propagation.

## 10. Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|-|-|-|
| COMP-2 report `0cb7eab1` (#1220); STRING-2 report `0f882924` (#1556); MIX-PHYS `13929ede` | §6 phenomena list; §4 stationary-law row | provenance only; no row or conclusion here rests on them |
| #1049 comments 7310539318, 7306540086, 7302596688, 7292348801, 7289373663 | authorization and owner framing | provenance of authority |
| Open PRs #1636 (Approximate LIFT, #914: a scoped robustness bound against a real-wave defect) and #1574 (SM Corollary 1a nondegeneracy wording, touching b_A ≠ 0) | adjacent work noted for the plan | provenance only; nothing here rests on them |

Everything else cited is on `main` at the base.

## 11. Review disposition (draft 0 → draft 1)

The independent review of draft 0 returned REJECT, revise and resubmit. It checked more than
twenty anchors and found them exact. Findings that bear on the audit:

| Finding | Disposition |
|-|-|
| F6: Round H-A and A1-08 not cited; §8.3 partly false | added as I11 and I12; §8.3 corrected |
| F7: I2 stated an equivalence with support for one direction only | I2 now states the proved direction and assigns the converse to W-1 [W] |
| F3 (audit part): W-2's consequence for N-b overstated | §9 W-2 is narrowed to the pointwise statement, with no provenance consequence |
| Overlap review: the boundary drawn as amplitude versus digit | §7 restates it as linearity targets versus level-structure targets; NL-DEPTH Q2b moves into this unit |
| Hand checks: W-1 gives the stronger integer-affine statement; R_q's η is exact; stationarity rests on UNIV-1's G(s) property | §6 and §9 updated, with the review's hypotheses and the source cited |
| F12: McKee–Smyth / Smith literature for N-a | added to §8.2 |
| F11: adjacent open PRs | added to §10 |
