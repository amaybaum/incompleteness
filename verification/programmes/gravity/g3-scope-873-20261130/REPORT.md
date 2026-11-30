# #873 G3 coupling target: scoping report

## Header

- **Unit.** G3 coupling-target scoping (#873), executed under the accepted plan. Paper reading and
  hand-checkable algebra only. No manuscript, Lean, registry or Issue-block change; no premise is
  adopted.
- **Rule frozen before analysis (I2).** PLAN.md at commit `b91abfca` (rev4, accepted; review record
  PR #1663 c.7281182338): SHA-256 `c12eb8fc9f2f1e859a8d49721c10030bd34153aa55168184546dd9f3a887cd45`,
  git blob `7c837b94feecde30acd6293814352124d806d463`. EVIDENCE.md at the same commit: SHA-256
  `b2621e5441f28560eb27b020014cfa8f3c1f547eaf295b5fc8e46c79c058799a`.
- **Authority (I1).** Execution approved by owner `amaybaum`, 2026-11-30T14:00:15Z, recorded at #873
  c.7280724333 and #914 c.7280723092: "G3: Approve the scoped #1169 lift and execution under its
  accepted plan." The plan was accepted at `b91abfca` (PR #1663 c.7281182338, 2026-11-30T14:19:04Z),
  before this report.
- **Pin (I9).** `main` at `c5f36e50aa1b70c0c7d558407e8154d5a496c03c`, unchanged at the start of
  execution. SHA-256 at the pin: `papers/GR.md`
  `b7aa7ca6dabb444296eb9e2c3de75e8ab690512c0335550812dce8c5ca742c25`; `papers/Main.md`
  `2b6fd8f67a964ee1abd20a5431b3e1eb25eb66d021b6894cbb4bf14ee1cab3ae`. Both match EVIDENCE.md §0.
  PLAN.md §7 says the re-pin clause was "applied in rev3"; the re-pin is the content of rev3 and rev4
  together.
- **Concurrency (I21).** Records read: #873 c.7123396974 (three lanes); #1169 c.7078857457 (four
  successors); #914 c.7270338427, c.7276608775, c.7278823197, c.7279706105 (three-lane cap);
  #914 c.7280723092 (owner, 2026-11-30T14:00:15Z: "Concurrency cap: Increase to five", with the lane
  table); #914 c.7280802292 (owner, 2026-11-30T14:04:20Z: "Existing five execution lanes: Unchanged"
  and "Maintain the five-lane execution cap. Planning remains outside the cap"); #914 c.7280910024
  (P8⁺ as lane 2). The latest records govern. Lanes: 1 targeted verification, 2 P8⁺, 3 BSM-2
  (reserved; execution not yet approved), 4 G3, 5 δ-conditions. Count 5 against a cap of 5: the check
  passes. OI-AOP-1 holds no lane (#914 c.7278823197 item 6; not in the lane list).
- **Named conditions carried by every verdict.** E3-VOL (neither reading adopted) and decision N
  (#1245 c.7276768866: "E3 remains a named, unjustified posit, not an established consequence of OI";
  "No count, entropy or admissibility reading is privileged"; "Any existing result dependent on E3
  remains conditional on it").
- **Support layers.** [K] kernel-checked; [EA] exact algebra on `main`; [EA-here] hand algebra written
  in this report, not independently checked; [EC] exact or exhaustive computation on `main`; [P-main]
  paper derivation in a manuscript; [P-rec] research record on `main`, not independently verified;
  [stmt] manuscript statement; [O] external literature, not adopted; [E] measured constant. Ambient
  QFT and GR content is labelled [O] or [stmt] and is never a native OI prediction. No computation was
  run.
- **Staging (I16, I18).** The Header and sections 1–3 (source confirmations, controls, target
  statements and their alternatives) contain no classification of any route and were committed before
  sections 4–9: stage 1 at `6b2cdf02` (2026-11-30T14:27:59Z), stage 2 at `12ed4652`
  (2026-11-30T14:28:06Z). I16's frozen checkpoint, commit order, is met; the two commits are seconds
  apart, so the checkpoint shows order only. I18 is not met in form: the Li04, F07 and PP14
  confirmations of §1 and their first uses (§2 C-PRED and C-REL, §4 R-A) are in the same commit,
  `6b2cdf02`. The requirement was established directly by the independent result review, which
  confirmed Li04 eq. (28) and (29) and both F07 quotations from the source text. Replacing the failed
  checkpoint by that direct check needs the owner's approval (AGENTS.md §A.41); the failed checkpoint
  is kept as stated here.

## 1. Source-text confirmations (I18)

| Item | Source read | Result |
|---|---|---|
| Li04 general-c form | Li04, arXiv:hep-th/0403127v4, eq. (8)–(9) and eq. (28) | Confirmed from the source text. Eq. (28): w = −1/3 − (2/(3c))√Ω⁰_Λ + (1/(6c))√Ω⁰_Λ(1 − Ω⁰_Λ)(1 + (2/c)√Ω⁰_Λ) z, "valid for arbitrary c"; with c = 1 and Ω⁰_Λ = 0.73, eq. (29): w = −0.903 + 0.104z. The paper argues for c = 1 from black-hole mass matching (eq. (10)) and from the second law and de Sitter symmetry (text after eq. (29)) |
| F07 | F07, arXiv:hep-th/0702091v2, abstract and opening section | Confirmed from the source text: for parallel perfectly conducting plates, electromagnetic field, weak field, "the inertial and gravitational masses of a system possessing Casimir energy E_c are both E_c/c²". The constant divergent term "present both between and outside the plates, and also in the absence of plates" is omitted as having no physical significance: the reference is fixed by assertion |
| W89 hypotheses | Not retrieved | Not confirmed. Fallback (PLAN.md §4 R-B, I18): the W89 flag is not used for any classification |
| PP14 (CosMIn, used in the R-A steelman) | PP14, arXiv:1404.2284v1, abstract and §§1, 8 | Read in the source text: Λ appears as an integration constant of field equations invariant under a constant shift of the matter Lagrangian; its value is related to CosMIn through "the postulate that CosMIn = 4π" (a "new physical principle"), and ρ_Λ is then a function of ρ_inf and ρ_eq |

Literature levels used below: Li04, F07 and PP14 at source text; J95, J16, CGM16, KP14, ADGS04,
CLPW23 and EvEMU11 at abstract level; CKN99 and W89 at background level. No classification below rests
on a background-level item (I17).

## 2. Controls (run first, I3)

Each control is evaluated on the classifier of PLAN.md §2 as frozen.

| Control | Known answer | Result | Classifier test |
|---|---|---|---|
| C-OFF | No criterion from the data the two completions of GR:354 share selects one; in a Clausius route ρ_C g_μν drops out of T_μν k^μ k^ν; E8's construction does not meet G3-a | The shared data (substratum, partition, reduced transition law, fixed-basis representation, calibration) enter no criterion of §2 that distinguishes the completions; E1 [K] makes every transition statistic C-blind. g_μν k^μ k^ν = 0 for null k [EA]. E8 holds T^ref and Λ_* as inputs (E8 [P-rec]), so it meets the difference clause only and fails G3-a by PLAN.md §1 | GREEN |
| C-UNIV | Representability is universal; thermality is not | Q_fb representability holds for every finite law (E4, Main:16–:18, :562–:566); the classifier treats it as common to all finite laws (R5). The two-gap family of GR:76 is OI-realizable and nonthermal, so H-balance and H-slope are not common; the classifier treats them as non-universal | GREEN |
| C-REF | (i) REFORMULATION (R1); (ii) REFORMULATION (R3); (iii) REFORMULATION (R4) | (i) SM:160 with η = σ/ε² and OI's T yields, conditional on SM:160's hypotheses, G_μν + Λg_μν = 8πG T_μν[1 + O(ε²κ²/c⁴)] with Λ undetermined and G fixed only through ε = 2√σ l_p, which uses the calibration: Einstein's equation with the same free constants, R1. (ii) ρ_s = ρ_crit at every H (E11) uses the Friedmann scale as input: R3. (iii) GR:380's counterfamily admits arbitrary B, so the variation family leaves any band: R4 | GREEN (none classed PREDICTIVE) |
| C-PRED | c = 1: passes the form criteria P1–P4 in its given family; c free: P3 fails | c = 1, event horizon, Ω⁰_Λ class E: Q_out = w(z) by eq. (28) (P1); w is not a premise and is not an identity at every H (P2); the given family is the single member c = 1 (P3 passes in form); a band at the precision Li04 states, "only the first two digits are effective" (P4). c free: w₀ = −1/3 − (2/(3c))√Ω⁰_Λ ranges over (−∞, −1/3) as c ranges over (0, ∞), so every finite band is left: P3 fails | GREEN. The general-c form is confirmed (§1); the fallback was not needed |
| C-REL | Configuration-dependent interaction energy is not removed with a common offset and carries mass–energy | F07 (source text) and R05 (abstract). Probes, classified on paper: (a) a T_r whose source subtracts every zero-point contribution, the plate-separation-dependent E_c of F07 included: P5's C-REL criterion fails, so the classifier flags it; (b) a T_r whose source subtracts only the common term F07 omits and retains E_c = −π²ħc/(720a³) per unit area, with inertial and gravitational mass E_c/c²: the criterion holds and it is not flagged; (c) a T_r with a uniform source only, as B2′ (§4): flagged | GREEN: (a) flagged, (b) not flagged, (c) flagged, as the known answer requires |
| C-NEWT | The Newtonian limit at OI's own G is consistency | GR:699–:701 ("not a new prediction"). Probe, classified on paper: a T_r whose only output is a = GM/r² and the Poisson equation at the framework's G (GR:699): the Newtonian limit is not a member of 𝓠 and its G is fixed through ε = 2√σ l_p (calibration), so P1 fails and the classifier counts no Q_out; the C-NEWT criterion of P5 fails for it | GREEN: the probe is not counted as a Q_out |

No control failed or was vacuous. Rule 1 (VOID) does not fire.

Observation recorded with C-REL: F07 fixes the reference by asserting that the common divergent term has
no physical significance. The benchmark therefore tests the difference clause of G3-a, as C-OFF expects
of E8, and not the full-source clause.

## 3. Target statements and alternatives (written before classification, I16)

Each T_r carries its construction rule. The alternatives are the steelman alternatives of PLAN.md §7.

**R-A. T_A.** On local Rindler horizons of a supplied local geometry, δQ = T dS holds with dS = η δA,
η = σ/ε², ε² = A/N_modes the area per boundary mode (GR:98), T = ħκ/(2πck_B) from the lattice
Bisognano–Wichmann form, ħ a class-E input, and δQ = ∫T_μν k^μ dΣ^ν; then G_μν + Λg_μν = 8πG T_μν,
with G related to ε by ε = 2√σ l_p. *Construction rule:* η from the boundary count; T from
τ_K = 2πc/κ and the measured ħ; T_μν as supplied by R-B or by a supplied matter theory.
*Alternatives.* A1′: the entanglement-equilibrium form (J16): vacuum entanglement of small balls at
fixed volume stationary under first-order variations, with η the entanglement density. A2′ (CosMIn
variant, PP14): Λ fixed as an integration constant through CosMIn = 4π.

**R-B. T_B.** A native map X ↦ S_μν[g; X] from complete configurations of φ to a conserved symmetric
source, built from an additive conserved quantity E = Σ_i e(window_i) of the rule and its current, with
reference sector the φ-state of least E, and response 𝓡[g] = G_μν so that G_μν = 8πG S_μν; Q_out the
gravitating density of the reference sector, Λ_* = ⟨e⟩_ref per site volume. *Construction rule:* e
from the rule's local conservation laws; S_μν its coarse-grained density and current. *Alternatives.*
B1′: the same with the source supplied by a covariant matter theory (E8) and the reference held fixed.
B2′: the source built from the one conserved additive quantity found in the tested classes of the
published rule, λN (E10).

**R-C. T_C.** The von Neumann closure of the quasilocal algebra (Main:724) in a state selected by φ at
the cosmological partition, with an observer adjoined, is type II₁; its renormalized entropy fixes the
contribution of the vacuum sector to the gravitating source. *Construction rule:* CLPW23's construction
transported to the closure. *Alternatives.* C1′: the observer-with-clock cancellation of the de Sitter
sphere phase (GR:366) fixes the vacuum sector. C2′: the observer-dependent Hilbert-space dimension
d_Ob·e^{2S₀} (Main:722) bounds the vacuum sector.

**R-D. T_D.** The gravitating vacuum density is the horizon thermal energy attributed to the Hubble
volume, ρ_s = E_s/V_H (GR:422–:432). *Construction rule:* E_s = T_cl S_H on the de Sitter horizon.
*Alternatives.* D1′: off de Sitter, the event-horizon attribution rule R3 of G3-HOM (E9), the Li04
form with c = 1. D2′: a zero-point sum cut off at the horizon scale by an infrared–ultraviolet bound,
with the density set equal to the bound.

**R-E. T_E.** The lattice's fixed site count, and on a finite representative the finite length of the
recurrence period, supply a global 4-volume functional; imposed as a unimodular constraint, it makes Λ
a Lagrange multiplier fixed by the history average of the trace of the source. *Construction rule:*
4-volume = (sites) × (ticks per recurrence period) × ε³ c Δt. *Alternatives.* E1′: sequestering (KP14)
with matter-sector scales functionals of the 4-volume. E2′: trace-free Einstein equations (EvEMU11)
with Λ an integration constant.

**R-F. T_F.** Λ fluctuates with magnitude Λl_p² ∼ N^{−1/2}, N the number of site updates in the past
causal cone (Main §3.3; ledger (xvi)), through unimodular conjugacy of Λ and the 4-volume.
*Construction rule:* N = (sites in the past cone) × (ticks), converted to Planck units through
ε = 2√σ l_p. *Alternatives.* F1′: N the number of boundary modes of the horizon, N_modes = A/ε². F2′:
the fluctuation amplitude set by the uncertainty of the 4-volume in the emergent description.

## 4. Route classification

For each route: premise and vocabulary ledger (I5, I6), conjectured properties kept apart from the
construction rule (I19), strip flag, R1–R5, P1–P5, and the E3-C and E3-S columns.

**Earliest import.** The earliest import is the first 𝓘 item met along the route's chain from native
objects to the curvature response; an 𝓘 item that enters only after the response is stated, in
converting its output to other units, is listed in the ledger and is not earliest. In R-E and R-F the
𝓘2 of ε = 2√σ l_p enters only in converting the 4-volume or N to Planck units, after the unimodular
step (𝓘1) has related Λ to the 4-volume; 𝓘1 is therefore earliest for both.

### R-A

**Node A1 (decided on paper).** Can η and the Unruh temperature be fixed without 𝓘2? η = σ/ε² with
ε² = A/N_modes (GR:98) is a count definition: it contains the one-mode-per-area counting hypothesis at
a positive counting scale (GR:90, :98, :589) and the supplied area, and no first law; σ is not fixed by
the count (GR:98). T_A does not use H-count (GR:58), whose clause "the shell energy E being the energy
of the horizon first law" makes it an 𝓘2 item: H-count fixes the energy dependence of the hidden-sector
entropy, which T_A does not need, while η needs only the count per area. τ_K = 2πc/κ contains no first
law. The first law enters only through β_E, T_cl and the calibration ħ = τ_K/β_E (GR:78), which T_A
does not use when ħ is taken as measured (class E). Answer: yes, conditional on the counting
hypothesis, the lattice Bisognano–Wichmann hypothesis and H-Hawking. The 𝓘2 that PLAN.md's §1 table
attaches to ε belongs to ε's relation to l_p (ε = 2√σ l_p), not to its definition. [EA-here, by reading
the definitions]

| Premise or item | Source | Layer and status | 𝓘 inside |
|---|---|---|---|
| Proportional entropy law δS = η δA | SM:160 | Open over ℤ/qℤ: only I(V;V^c) ≤ \|∂V\| log₂ q is proved | Unestablished hypothesis of Jacobson's implication: 𝓘1 |
| η = σ/ε², ε² = A/N_modes | GR:90, :98, :589 | [P-main], conditional on the one-mode-per-area counting hypothesis, motivated by holographic bounds (GR:589); σ free. H-count (GR:58) and its first-law energy clause are not used | None in the definition |
| Unruh temperature from lattice Bisognano–Wichmann; H-Hawking | SM:160; GR §8.5 | Open hypotheses | Unestablished hypotheses of the implication: 𝓘1 |
| ħ | Measurement | [E] | None |
| δQ = ∫T_μν k^μ dΣ^ν | SM:160 input (iii) | A definition given T_μν; T_μν not native (R-B) | Source supplied |
| Raychaudhuri identity | SM:160 (iv) | Mathematical identity | None |
| Local Rindler geometry | Supplied metric (PLAN.md §1 row 2) | Kinematic input | 𝓘3 only where outputs depend on its dynamics |

*Conjectured properties:* local equilibrium at every local Rindler horizon. *Construction rule:* as in
§3. There is no Q_out in either list.

- *Strip.* Removing the 𝓘1 hypotheses (proportional law over ℤ/qℤ, lattice Bisognano–Wichmann,
  H-Hawking) removes the Clausius premise; no curvature response remains. **IMPORT-DEPENDENT**;
  earliest import 𝓘1, the proportional entropy law over ℤ/qℤ.
- *R/P.* R1 holds. The conclusion is Einstein's equation with Λ an undetermined integration constant:
  g_μν k^μ k^ν = 0 removes any term proportional to g_μν from the null Clausius relation, and with the
  Bianchi identity and ∇^μT_μν = 0 the remainder is a constant [EA-here]. G is fixed only through the
  calibration relation. These are the free constants of J95. P1 fails (no Q_out ∈ 𝓠); G3-a would hold,
  conditional on T_A, at the cost of a free Λ, and by P2's N5 clause decoupling alone is not a
  prediction (I11). **REFORMULATION.**
- *Steelman.* A1′ (J16, abstract level): Einstein's equation with free Λ for conformal fields at first
  order, modulo a conjecture for nonconformal fields with which CGM16 report holographic results in
  conflict; the emergent sector contains massive fields; the vacuum state belongs to a supplied field
  theory on a supplied metric. R1; strip IMPORT-DEPENDENT (𝓘1, the entanglement-equilibrium
  hypothesis). A2′ (CosMIn, source text): the postulate CosMIn = 4π is an imported numerical factor
  (𝓘4, R2); the value of ρ_Λ also needs ρ_inf, which PP14 expect from high-energy models; the
  shift-invariant field equations are 𝓘1; strip IMPORT-DEPENDENT. No cosmic-information postulate,
  unimodular or sequestering construction occurs in `papers/` or `book/` at the pin (corpus search);
  Introduction.md:161 names trace-free Einstein equations and vacuum-energy sequestering as "related
  approaches", not as constructions of the framework. Both alternatives are negative. T_A has fewer
  imports than A2′, and no form has a native Q_out.
- *E3.* Under E3-C, |C_B| ≤ e^{A/4} bounds N_modes·ln q, and so bears on σ and ε, not on the strip flag or class; the labels are unchanged. Under E3-S, insensitive. T_A uses the one-mode-per-area counting hypothesis, which
  `main` motivates by the bounds and does not take from E3 (GR:589; ch07:61 bars the bounds as a premise
  of the count). H-count's first-law clause is not used. The 10^122 reading of GR:364 is not used by
  T_A.
- *P5 criteria.* C-OFF: the full source is C-independent only because Λ is free; T_A names no native
  data beyond the shared data that fixes the reference. C-REL: configuration differences are kept in
  T_μν. C-NEWT: not counted.

### R-B

| Premise or item | Source | Layer and status | 𝓘 inside |
|---|---|---|---|
| Additive conserved E of the rule, with a local current | E9 node 1.2; E10; SM:292 | For the published rounded rule, every conserved additive quantity in 47 tested classes is trivial, λN [EC, P-rec]. The exact linear rule (ledger (vii)) conserves its quadratic E only modulo q (SM:292). Existence of a nontrivial local real E for the published rule outside the tested classes: open | None defined |
| Reference sector: least-E φ-state | This T_r | Selection rule not on `main` | None |
| Response 𝓡 = G_μν | E8's conditional field equation | Physical premise | 𝓘1 |
| Metric g | Supplied (PLAN.md §1 row 2) | Kinematic | 𝓘3 where its dynamics enter |
| Lattice, site factorization, composition | Main ledger (viii), (xvi) | Posits | None |

*Conjectured properties:* existence of a nontrivial local conserved real E; covariance of its
coarse-grained density and current. *Construction rule:* as in §3. Q_out (Λ_*) is not among the
conjectured properties; it follows from the rule if E exists.

- *Energy-zero freedom [EA-here].* If E is an additive conserved quantity of a bijective rule on a
  fixed site set, E + λN is also additive and conserved for every λ, because N is conserved (E10 lists
  λN as the trivial quantity of every class). The value ⟨e⟩_ref per site is therefore fixed by
  conservation and additivity only modulo λ: the reference rule "least E" selects a state but not the
  zero of E. Whether the λN term enters the covariant source as a multiple of g_μν is not established
  here.
- *Strip.* Removing 𝓘1 (the response G_μν) leaves no curvature response. **IMPORT-DEPENDENT**;
  earliest import 𝓘1. The source step is also named: a native conserved local energy for the published
  rule outside the tested classes (a computation) or a rule change (a Layer-0 posit), both outside
  scope.
- *R/P.* No R criterion is settled. R1 and R4 would hold if the λN term entered the covariant source
  as a multiple of g_μν, leaving Λ_* free as in E8; that is not established, and neither is the
  existence of a native conserved E outside the tested classes. P1 for G3-b is not settled for the same
  reason. **UNDECIDED**; the step: whether a nontrivial conserved local real E exists for the published
  rule outside the tested classes (a computation) or through a rule change (a Layer-0 posit), and how
  its λN freedom enters the covariant source. Both lie outside scope. The label rests on the plan's stop condition (an affected flag or class is UNDECIDED when its step lies outside scope), not on class 3, since no R criterion is settled.
- *Steelman.* B1′ (E8): supplied tensors and a reference fixed by fiat meet the difference clause only
  (C-OFF): R1, IMPORT-DEPENDENT (𝓘1). B2′ (λN source): the only conserved additive quantity in the
  tested classes is common to every rule on the lattice, so R5 holds; as a uniform density it carries
  no configuration dependence and fails C-REL's criterion: REFORMULATION, IMPORT-DEPENDENT. Both are
  negative. T_B dominates as the only form with a candidate native Q_out.
- *E3.* Insensitive: no step of T_B, B1′ or B2′ bounds the zero-point sum by a count or an entropy. A
  cutoff on the zero-point sum drawn from E3 would be an E3 premise (decision N); none is used.
- *W89.* Not used (§1).

### R-C

| Premise or item | Source | Layer and status | 𝓘 inside |
|---|---|---|---|
| Finite-region matrix algebras; quasilocal C*-completion, no state selected | Main:724; GR:366 | [stmt] | None |
| von Neumann closure; state selection from φ | — | Not on `main` | None defined |
| Type II₁ algebra with renormalized entropy | CLPW23 (abstract, as cited at Main:722) | [O]: QFT on a fixed de Sitter background with the gravitational constraint imposed | 𝓘3 (supplied de Sitter metric with its dynamics); 𝓘1 (the constraint) |

*Conjectured properties:* that the closure reproduces CLPW23's algebra. *Construction rule:* as in §3.

- *Strip.* Removing 𝓘1 and 𝓘3 removes the background and the constraint; no curvature response
  remains. **IMPORT-DEPENDENT**; earliest import 𝓘3.
- *R/P.* No R criterion holds as written: T_C restates no 𝓘 item and uses no 𝓘4 or 𝓘5 item. P1 fails:
  the renormalized entropy is defined up to a state-independent additive constant (Main:722) and fixes
  no ρ_vac. **NON-PREDICTIVE.**
- *Steelman.* C1′: the cancellation concerns a phase of the gravitational sphere partition function
  (𝓘1) and fixes no Q_out: NON-PREDICTIVE, IMPORT-DEPENDENT. C2′: the scaling d_Ob·e^{2S₀} is computed
  in two-dimensional Jackiw–Teitelboim gravity (Main:722; 𝓘1 for that theory) and gives a dimension,
  not ρ_vac: NON-PREDICTIVE, IMPORT-DEPENDENT. Both are negative.
- *E3.* Insensitive: T_C uses no bound from E3; C2′ bears on the E3 question but is not an E3 reading.

### R-D

| Premise or item | Source | Layer and status | 𝓘 inside |
|---|---|---|---|
| E_s = T_cl S_H; ρ_s = E_s/V_H | GR:422–:432 (E11) | [EA] | 𝓘2 (T_cl, first law); 𝓘3 (Friedmann scale) |
| Attribution surface, temperature and exchange law off de Sitter | E9 | Unselected | — |

*Conjectured properties:* that the horizon energy gravitates as a bulk density. *Construction rule:* as
in §3.

- *Strip.* Removing 𝓘2 (T_cl) and 𝓘3 removes the density. **IMPORT-DEPENDENT**; earliest import 𝓘2.
- *R/P.* R3: ρ_s = ρ_crit at every H, an identity with the input scale (E11). **REFORMULATION.**
- *Steelman.* D1′: the event-horizon choice and c = 1 are 𝓘5 (R2); its w(z) is the C-PRED form, and the
  class rests on 𝓘5, not on the resemblance: REFORMULATION, IMPORT-DEPENDENT. D2′: a density set equal
  to an infrared–ultraviolet bound is holographic saturation, and the infrared length is chosen (𝓘5,
  R2): REFORMULATION, IMPORT-DEPENDENT. Both are negative.
- *E3.* Insensitive for the classes, which rest on 𝓘2, 𝓘3 and 𝓘5. A horizon-scale cutoff taken from E3
  in place of the bound would make E3 a premise of D2′. Under E3-C it would bound configurations, in
  unresolved conflict with ln|C_V| (E17, decision N). Under E3-S, whether it restricts lattice modes
  needs an admissibility criterion or probability law, which decision N records as open. Either step
  lies outside scope, and the 𝓘5 classification stands.

### R-E

| Premise or item | Source | Layer and status | 𝓘 inside |
|---|---|---|---|
| Fixed site count; recurrence on a finite representative | Main §1.2 Remark, §2.3; ledger (i), (xvi) | Property of a finite representative, not a claim about the physical universe | None |
| Physical finiteness of the spacetime history | — | Not on `main`; A1 is retired (#1477) and is not reintroduced | — |
| Unimodular constraint with Λ a multiplier; sequestering action | EvEMU11, KP14 (abstract) | [O]; no such construction on `main` (corpus search) | 𝓘1 |
| ε in Planck units | ε = 2√σ l_p | Calibration | 𝓘2 |

*Conjectured properties:* that the finite-representative period is a physical 4-volume. *Construction
rule:* as in §3.

- *Strip.* Removing 𝓘1 removes the constraint's coupling to curvature. **IMPORT-DEPENDENT**; earliest
  import 𝓘1.
- *R/P.* R1: unimodular gravity is the trace-free Einstein equation with Λ an integration constant, the
  same free constant. R4: a value set by a history average depends on the whole history, initial
  condition included, so the variation family leaves any band. **REFORMULATION.**
- *Steelman.* E1′ (KP14): R4, IMPORT-DEPENDENT (𝓘1). E2′ (EvEMU11): R1, IMPORT-DEPENDENT (𝓘1). Both
  are negative.
- *E3.* E3-S: insensitive; whether E3-S restricts any configuration needs an admissibility criterion
  or probability law, which decision N records as open. E3-C: the quantity is affected. Under E3-C,
  ln|C_V × C_B| = (sites)·ln q ≤ A/4 bounds the site count and the configuration count, and so the
  recurrence period entering the 4-volume of T_E, in unresolved conflict with ln|C_V| ∼ 10^183 (E17,
  decision N). The strip flag and class do not change: they rest on 𝓘1 and on R1 and R4, whatever the
  count.

### R-F

| Premise or item | Source | Layer and status | 𝓘 inside |
|---|---|---|---|
| Past causal cone; site updates | Main §3.3; ledger (viii), (xvi) | [P-main] on posits | None |
| Conversion of N to Planck units | ε = 2√σ l_p | Calibration; σ not fixed (GR:98) | 𝓘2 |
| Unimodular conjugacy of Λ and the 4-volume | ADGS04 (abstract) | [O] | 𝓘1 |
| Fluctuation of N | ADGS04 (background: Poisson discreteness) | OI's lattice is regular and its update deterministic; no native counterpart is stated on `main` | — |

*Conjectured properties:* a fluctuation of N of order N^{1/2}. *Construction rule:* as in §3.

- *Strip.* Removing 𝓘1 removes the Λ–4-volume relation. **IMPORT-DEPENDENT**; earliest import 𝓘1.
- *R/P.* The 4-volume of the past cone scales as H^{−4}, so N^{−1/2} ∝ H² at every H and the magnitude
  Λ ∼ H² is the ambient scale up to a coefficient: R3 for the magnitude [EA-here]. The coefficient and
  sign carry the content, and the coefficient is free in T_F: R4. **REFORMULATION.**
- *Steelman.* F1′ (boundary modes): N_modes = A/ε² ∝ H^{−2}, so N^{−1/2} ∝ H and Λ is of order H/(c l_p),
  far above the ambient scale. The same 𝓘1 and 𝓘2 apply, and σ and the coefficient are free (R4):
  REFORMULATION, IMPORT-DEPENDENT. F2′: the uncertainty of the 4-volume in the emergent description is
  not defined on `main`; the step is outside scope: class UNDECIDED, strip IMPORT-DEPENDENT (𝓘1). No
  alternative is positive.
- *E3.* E3-S: insensitive, as for R-E. E3-C: the quantity is affected. Under E3-C,
  ln|C_V × C_B| = (sites)·ln q ≤ A/4 bounds the number of sites of the visible and boundary sectors,
  and with it the site factor of N in T_F and N_modes in F1′, in unresolved conflict with
  ln|C_V| ∼ 10^183 (E17, decision N). The strip flag and class do not change: they rest on 𝓘1 and on
  R3 and R4 with a free coefficient, whatever the count.

## 5. Route table

| Route | Strip flag | Earliest import | Class | Criterion | E3-C | E3-S |
|---|---|---|---|---|---|---|
| R-A | IMPORT-DEPENDENT | 𝓘1 (proportional entropy law over ℤ/qℤ; lattice Bisognano–Wichmann; H-Hawking) | REFORMULATION | R1 | Boundary count bounded; labels unchanged | Insensitive |
| R-B | IMPORT-DEPENDENT | 𝓘1 (response G_μν) | UNDECIDED | Step named (§4 R-B) | Insensitive | Insensitive |
| R-C | IMPORT-DEPENDENT | 𝓘3 (supplied de Sitter background) | NON-PREDICTIVE | P1 fails | Insensitive | Insensitive |
| R-D | IMPORT-DEPENDENT | 𝓘2 (T_cl) | REFORMULATION | R3 | Insensitive | Insensitive |
| R-E | IMPORT-DEPENDENT | 𝓘1 (unimodular constraint) | REFORMULATION | R1, R4 | Recurrence period bounded; labels unchanged | Insensitive |
| R-F | IMPORT-DEPENDENT | 𝓘1 (unimodular conjugacy) | REFORMULATION | R3, R4 | Site factor of N bounded; labels unchanged | Insensitive |

Every recorded alternative is negative (§4). One alternative, F2′, has class UNDECIDED with strip flag
IMPORT-DEPENDENT. The E3 columns above replace the hypothesis cells of PLAN.md §3 (I4).

## 6. Verdict (first match, PLAN.md §6)

- Rule 1: no control failed.
- Rule 2: no route is NATIVE and PREDICTIVE; the §A.31 pressure test is not triggered.
- Rules 3 and 4: no route has strip flag NATIVE or UNDECIDED.
- Rule 5 fires.

**Under E3-C: NOT-FORMULABLE-WITHOUT-IMPORT. Under E3-S: NOT-FORMULABLE-WITHOUT-IMPORT.** The readings
agree, so the headline is not split. **Headline: NOT-FORMULABLE-WITHOUT-IMPORT**, for the T_r and
alternatives written for R-A to R-F at `c5f36e50`, conditional on E3-VOL and decision N as named
conditions. Earliest imports: R-A 𝓘1, R-B 𝓘1, R-C 𝓘3, R-D 𝓘2, R-E 𝓘1, R-F 𝓘1.

The verdict concerns formulation only. It does not establish that no OI-native coupling exists, that
the 10^122 discrepancy is or is not a category error, or any value of ρ_vac, Λ_eff, w(z) or ν
(PLAN.md §8).

## 7. Skepticism applied to the outcome

No branch was favourable to the framework, so the TARGET-STATED pressure test did not run. The negative
labels were checked for the opposite error, an import counted where a native object exists:
- R-A: node A1 removes 𝓘2 from η and τ_K; the remaining imports are hypotheses that SM:160 itself
  lists as open, not definitions read uncharitably.
- R-B: the strip flag rests on the response law, not on the missing source, and the class is left
  UNDECIDED rather than REFORMULATION because R1 and R4 depend on the unsettled covariant form of the
  λN term; with a native source the flag would remain IMPORT-DEPENDENT unless the response law were
  native.
- R-F: the magnitude argument uses dimensions only; the ADGS04 coefficient (background) is not used.

## 8. Productivity test (§A.31, applied verbatim, I22)

- (i) TARGET-STATED: no.
- (ii) An earliest-import map in which at least one route's earliest import, or a definition-level
  import, is not already stated in E8–E11, N1–N4 or the §1 vocabulary table: **met.** R-A's earliest
  import is 𝓘1, through the unestablished hypotheses of the Jacobson step, and not 𝓘2 as N2
  anticipated: ε's definition (GR:98) and the counting hypothesis carry no 𝓘2, and T_A does not use
  H-count's first-law clause (node A1). Limitation: SM:160 already lists R-A's conditions on `main`, and
  GR:98 itself states that "σ enters only the relation between ε and l_p"; nothing new reaches the
  corpus and nothing propagates. The gem is a correction of PLAN.md's own §1 row for ε only.
- (iii) A route classed differently from what N1–N4 imply: no. The classes match the disclosed
  expectation, which allowed UNDECIDED for R-B at the native stress map; R-A's import differs in kind,
  not its class.
- (iv) A hidden assumption exposed in an existing statement on `main`: no. No statement on `main`
  asserts that a native conserved source fixes the reference (GR:342 and :354 leave the reference
  open).

**Gem**, by item (ii), limited to the correction of the plan's §1 row stated above.

**§A.31 output classification.**
- Node A1 (the circularity of R-A lies in the calibration, not in η or τ_K): ELABORATING.
- The energy-zero freedom of native conserved quantities (λN): ELABORATING, with an assumption-watch
  marker. Any G3-b route that fixes the reference through a native conserved energy needs a selection
  of the zero beyond conservation and additivity, which would be a posit judged under §A.29.
- No route's strip flag or class depends on the E3 reading at the pin; under E3-C the site and
  configuration counts entering R-E and R-F are bounded, in unresolved conflict with ln|C_V|, without
  changing their labels: CONFIRMING.
- F07 fixes its reference by assertion, so the C-REL benchmark tests the difference clause only:
  CONFIRMING.

No NEW finding.

## 9. Off-`main` references, stop condition and findings (I12, I13)

| Reference | Use | Classification |
|---|---|---|
| #873 c.7280724333; #914 c.7280723092, c.7280802292, c.7280910024; PR #1663 c.7281182338 | Authority, concurrency, acceptance | Provenance of authority, quoted with author and time |
| #1245 c.7276768866 (decision N) | Named condition | Provenance of an owner status decision |
| #1477 (A1 retirement) | R-E's ledger: A1 is retired and not reintroduced | Provenance; the retirement's deletion record is on `main` at `verification/audits/foundations/a1exit-deletion-20261121/` |
| Li04, F07 and PP14 (source text), and the other literature of EVIDENCE.md §5 | Controls and steelman | [O], not adopted |

Stop condition: every route has its two labels under both readings, the steelman is recorded, and §6
and the productivity test are applied. No route was extended beyond its T_r and alternatives, and no
T_r was proved. No step needed a new posit, a computation, E3-VOL content or a manuscript change to
reach its label; the steps named as outside scope (R-B's native conserved energy and the covariant form
of its λN freedom, which leave R-B's class UNDECIDED; F2′) are recorded where they arise.

**Findings for separate owner decisions (none edited).**
- PLAN.md §1's row for ε attributes 𝓘2 to its definition; by GR:98 the 𝓘2 lies in ε = 2√σ l_p, not
  in ε² = A/N_modes (node A1).
- GR:342's proposed pre-trace-out coupling "would obtain a local conserved source from the complete
  classical configurations". For the published rule in the tested classes the only such additive
  quantity is λN (E10), and any additive conserved quantity carries the λN zero-point freedom (R-B).
