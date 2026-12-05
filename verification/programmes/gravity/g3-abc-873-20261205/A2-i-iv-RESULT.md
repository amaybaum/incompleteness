# G3-A, A2(i) and A2(iv) (#873)

**Status.** Draft unit result for one independent non-author review. Paper-only. Not committed.

**Plan and base.** `PLAN.md` and `STAGE0.md` in `verification/programmes/gravity/g3-abc-873-20261205/` at `02429650`. Sources are read on `main` at `63a7fc63`. Paths below are under `verification/programmes/` unless they start with `papers/` or `verification/`. NE = `substratum/nl-energy-1049-20261201/NE-PAPER-RESULT.md`; QET = `substratum/q2r-energy-transfer-1049-20261201/RESULT.md`; CTA = `verification/audits/physical-realization/continuous-time-audit.md`; G4 = `oi-qm/reconstruction/g4-source-1052-20261201/G4-PAPER-TIER1-RESULT.md`.

**Goal link (§A.47).** #873: decides whether (S, φ) selects a phase structure with local content in C-LIN and C-Q2R, and whether the Q2R bond total meets E-b to E-f. Every C-Q2R statement is a result for that comparative model, not for OI's selected update (PLAN §2).

***

## 1. A2(i): phase structure, C-LIN and C-Q2R

Both classes are two-slice rules `φ(p, c) = (c, F(c) − p)` over a finite abelian site group: C-LIN with F linear (SM's form with D = −I, CTA:36-43); C-Q2R over ℤ/2 with F_i(c) = [S_i(c) = 0], since w_i = a_i f_i(b) is that form written multiplicatively (NE:45). On a torus, U_φ is a real permutation matrix in the configuration basis.

**1.1 Branches are not selected by (S, φ).** U_φ fixes its eigenphases modulo 2π and its eigenprojectors; the Hermitian logarithm is not unique (Main:276; GR:86; kernel countermodel `flows_agree_integer`, `flows_differ_half`, CTA:5-8). Any two logarithms H, H′ give flows equal to U_φ^k at every integer k. G4's induction over native operations at integer ticks (G4:72-76) then gives identical joint record laws on every native-tick menu; its argument uses only that equality, so it holds for any two branches, not only the three-cycle it is stated for. The branches are distinguished only by a supplied fractional-time readout (G4:78ff), which is a continuous interpolation that (S, φ) does not select (§3 item 9).

**1.2 No orientation is selected, and locality does not supply one.** Paper lemma (this unit). Let `𝓛 = {H Hermitian : e^{−iH} = U_φ}`, and let R be the on-site slice swap, with `U_R U_φ U_R⁻¹ = U_φ⁻¹` (G4:53 for C-LIN's form; NE:47 for Q2R). Then for H ∈ 𝓛:
- `−H̄ ∈ 𝓛`, since U_φ is real: `conj(e^{−iH}) = e^{iH̄} = U_φ`.
- `−U_R H U_R⁻¹ ∈ 𝓛`, since `e^{−iU_R H U_R⁻¹} = U_φ⁻¹`.
- Both have spectrum `−spec(H)`.
- If `H = Σ_x h_x` with each h_x supported on a finite window, `−H̄ = Σ_x (−h̄_x)` has the same supports, and `−U_R H U_R⁻¹` has the same site supports because U_R acts site by site.

So whenever a finite-range (or support-defined quasi-local) generator exists, one with reversed spectrum exists in the same locality class. A locality criterion can select a unique generator only if it is fixed by both maps; such an H is `iA` with A real antisymmetric (B-REAL), which needs φ even (G4:39), and its spectrum is symmetric about zero (G4:41). Locality therefore never fixes which sign of the generator is positive energy. This extends GR's operational orientation no-go (GR:200, kernel `operational_orientation_noGo`) from operational data to the locality criterion. Existence of a static local generator is itself open: CT3 is open on the 1D corpus rule, its spectral (function-of-P) branch is nonlocal at every width below L there (CTA:452), and nothing on `main` treats d = 2, 3 class P or Q2R.

**1.3 The native drive is not a branch.** The depth-two drive (`driveQ_isContinuousPath`, Main:276) instantiates on both classes, since the kernel statements are for an arbitrary finite `AddCommGroup` site type and finite-range F (`SecondOrderDrive.lean:130-135`). This instantiation is a paper reading, not a kernel-checked instance. The drive carries no group law and no generator (Main:276; CTA:407), and its per-gate factor `1 + (e^{iπt} − 1)p` (`SecondOrderCircuit.lean:336`) fixes an orientation. The factor `1 + (e^{−iπt} − 1)p` also equals 1 at t = 0 and g at t = 1, so the conjugate drive joins the identity to the same update (paper observation, by the same algebra).

**1.4 No native continuous phase on the carrier.** On a finite torus the configuration set is discrete, so a continuous action of the circle on it is trivial; NE:108 records this for Q2R, including the product topology on the infinite carrier. The argument uses only finiteness, so it applies to C-LIN's mod-q carrier unchanged. A complex structure on C-LIN exists relative to a supplied real lift, linear dynamics and symplectic form (NE:110); the lift is not part of (S, φ). For C-Q2R, QET:27 leaves phase selection unevaluated pending a sourced physical coupling, which is not available from (S, φ) alone (QET:23, :29).

**1.5 What a phase structure could feed into G3-A.** A generator H is not a configuration function, so any energy read from it lies outside PLAN §4.1's candidate definition. STAGE0 §5 ("Other maps") fixes that using one is a new premise. A configuration function obtained from a phase structure and conserved with finite range is a T2 density: on C-LIN only N by MOD-Q-ONLY (K-A1); on C-Q2R it falls under A2(iv).

**A2(i) disposition, both classes: NEEDS-PREMISE**, with the premises named:
- **P-BR.** A selection principle for a branch of log U_φ or for a continuous interpolation (PLAN §3 item 9; Main:276).
- **P-OP.** Admission of an energy candidate that is not a configuration function, or of a state-to-eigenphase map other than Stage 0's (STAGE0 §5).
- **P-OR.** An orientation bridge, as GR:202-211 names it: `OperationalTransitionIdentification`, an oriented shell representation, or H-orientation transport (GR:186). By §1.2, locality does not discharge it.
- **P-LIFT** (C-LIN only). A supplied real lift carrying the complex structure of NE:110.

None is adopted here.

## 2. A2(iv): the Q2R bond total beyond the conserved count (C-Q2R only)

Candidate: `ρ_i(a, b) = −a_i S_i(b)`, `E = Σ_i ρ_i`, on the tori d = 2, 3, L ≥ 3 (NE:49-53).

| Criterion | Result | Support |
| --- | --- | --- |
| E-a native | Met | Defined from the rule's own neighbourhood and slices; no §3 item, no interface input |
| E-b real | Met | Integer-valued. The counting β is non-constant on an extensive occupied interval (NE:67-78), which is counting only and not equilibration |
| E-c local balance | Met, exactly | `ρ_i∘F − ρ_i = −Σ_{j∼i} J_ij`, `J_ij = b_i w_j − w_i b_j`, antisymmetric, `|J_ij| ≤ 2` (NE:55). Summing over a region V, the interior pairs cancel by antisymmetry over the symmetric neighbour multiset, leaving the flux across ∂V with no error term |
| E-d nontrivial | Met | On a fixed V the regional total takes −2d·|V| (both slices all plus) and +2d·|V| (a all minus, b all plus). On the torus E takes ±2dN, while trivial totals are constant (NE:53) |
| E-e composition | Met, exactly | The site-density total is additive over disjoint regions with zero boundary term. NE's bond-based regional total gives at most 2 per crossing edge (NE:55). Non-interacting copies add exactly |
| E-f uniqueness | **Open** beyond degree two | See below |
| E-g correspondence | **Not met** | STAGE0 §5: no configuration function meets E-g under the fixed eigenvector map; NE:102 records T4d not evaluated |

**E-f.** Stage 0 fixes the admitted charges as empty. NE:82-98 proves that every conserved real multilinear polynomial total of degree ≤ 2 in (a, b), with arbitrary site-dependent coefficients, is c + μE. Three facts bound what that proves:
- **Higher-degree invariants occur in the same rule family.** The d = 1 member has the degree-four additive invariant `Σ_i p_i p_{i+1}`, independent of E (NE:61). Degree-two uniqueness therefore does not extend to all degrees on structural grounds.
- **Uniqueness depends on the tick.** On even tori the two bipartite copy energies E₁, E₂ are exchanged by F and each is conserved by F² (NE:59). Under F, only E₁ + E₂ = E is conserved, consistent with NE:82. Under F², E₁ and E₂ are two independent quadratic additive invariants, and E-f fails. PLAN fixes φ = F, so this does not decide E-f. It records the tick as a hidden choice the E-f verdict depends on, an assumption-watch marker for A2(iii) and A3.
- **Non-additive invariants are excluded by E-c and E-e.** For example `(E₁ − E₂)²` is conserved by F but is not a total of a finite-range density.

Deciding E-f over all finite ranges needs either a paper classification of conserved densities of range ≥ 2, which is not on `main`, or an enumeration of the conserved-density space at range ≥ 2 on small tori. Enumeration is computation, so it stops here and goes to the owner (PLAN §6, §8). A literature check for known higher-degree local invariants of Q2R in d = 2, 3 (audit Step 4) is not done in this unit.

**Controls.**

| Control | Result |
| --- | --- |
| K-TRIV | Passes. E is real, not the mod-q E. It is not a multiple of N or a coboundary (E-d), and it has a range-1 density, so it is not an orbit function. Criteria-level marker: orbit functions are excluded only because densities have finite range (ENERGY-INV `PLAN.md:52`, "Not a density"). If E-c admitted unrestricted densities, ρ_i = Q/N would let every conserved Q meet E-c and E-e. A3's quasi-local reading must keep that exclusion |
| K-A1 | Consistent. The Q2R drive is nonaffine and is not affine under a site-wise relabelling (NE:47), so Q2R lies outside class P |
| K-A2 | Not applicable; the rounded-rule classes have no overlap with this candidate |
| K-A3 | Passes. No shell state is identified with a Gibbs state. Stage 0's E-g map and NE's counting use no such identification |
| K-C1 | Stated. On a torus, λN is a constant. μ, including its sign, is not fixed: the slice flip T(a, b) = (−a, b) sends E to −E (NE:71), so s(E) = s(−E) and counting orients nothing. Moreover F∘T = T′∘F and F∘T′ = T∘F, with T′(a, b) = (a, −b), so T commutes with F² (paper check: F(−a, b) = (b, −a f(b)) = T′(F(a, b))) |
| K-C2 | Unaffected. E is a configuration function, and no transition-data claim is made |
| K-C3 | Passes. No selection is claimed |
| K-REL-C, K-BIND, K-LOC | Not applicable at G3-A; these are coupling controls |

## 3. Labels (PLAN §5, first match)

- **C-Q2R (comparative model only): PARTIAL-E.**
  - Rules 1 and 2 do not match: the A2(iv) route needs no premise or import.
  - Rule 3 is unreachable by STAGE0 §5.
  - The bond total meets E-a to E-e, K-TRIV and the applicable controls.
  - E-g fails by STAGE0 §5. E-f is open beyond degree two and has not failed.

  This is not a result for OI's selected update. Any G3-B or G3-C label built on it carries the E-g failure and the E-f openness.
- **C-LIN, on the routes of this unit: NEEDS-PREMISE**, with P-BR, P-OP, P-OR and P-LIFT named in §1. The class-level label also depends on A1 and on A3's exits on C-LIN:
  - If A3 closes those exits without a premise, rule 1 no longer matches.
  - The label is then NONE-IN-CLASS only if a proof covers the whole class (K-A1 covers finite range), and OPEN otherwise.

## 4. Scope and checks

No §3 input is used, no premise is adopted, no branch or interpolation is chosen, and no computation is run. No manuscript or other file is changed.

Points for review:
- the §1.2 lemma, including the claim that U_R preserves site supports;
- the reading of §3 item 9 and STAGE0 §5 as making every A2(i) route premise-dependent;
- the PARTIAL-E reading with E-f open rather than failed;
- the transfer of the drive and the G4 induction to these classes, which is by paper reading only.
