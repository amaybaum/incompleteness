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
  statements and their alternatives) contain no classification of any route and are committed before
  sections 4–9.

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
| C-REF | (i) REFORMULATION (R1); (ii) REFORMULATION (R3); (iii) REFORMULATION (R4) | (i) SM:160 with η = σ/ε² and OI's T yields G_μν + Λg_μν = 8πG T_μν[1 + O(ε²κ²/c⁴)] with Λ undetermined and G fixed only through ε = 2√σ l_p, which uses the calibration: Einstein's equation with the same free constants, R1. (ii) ρ_s = ρ_crit at every H (E11) uses the Friedmann scale as input: R3. (iii) GR:380's counterfamily admits arbitrary B, so the variation family leaves any band: R4 | GREEN (none classed PREDICTIVE) |
| C-PRED | c = 1: passes the form criteria P1–P4 in its given family; c free: P3 fails | c = 1, event horizon, Ω⁰_Λ class E: Q_out = w(z) by eq. (28) (P1); w is not a premise and is not an identity at every H (P2); the given family is the single member c = 1 (P3 passes in form); a band at the precision Li04 states, "only the first two digits are effective" (P4). c free: w₀ = −1/3 − (2/(3c))√Ω⁰_Λ ranges over (−∞, −1/3) as c ranges over (0, ∞), so every finite band is left: P3 fails | GREEN. The general-c form is confirmed (§1); the fallback was not needed |
| C-REL | Configuration-dependent interaction energy is not removed with a common offset and carries mass–energy | F07 (source text) and R05 (abstract) | GREEN: the per-route criterion of P5 flags any T_r that removes configuration-dependent zero-point differences |
| C-NEWT | The Newtonian limit at OI's own G is consistency | GR:699–:701 ("not a new prediction") | GREEN: the Newtonian limit is not in 𝓠 and is not counted as a Q_out |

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

