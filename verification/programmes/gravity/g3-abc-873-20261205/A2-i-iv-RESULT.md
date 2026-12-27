# G3-A, A2(i) and A2(iv) (#873)

**Status.** A2(i)/(iv) unit result, rev1. It answers the independent review of rev0 at `47e6f742`: REVISE, findings 1–3, nits 4–12. WIP / UNVERIFIED until accepted. Paper-only.

The labels below use the criteria as A1 leaves them: A1, accepted with nits at `130801ee` by the independent review recorded at #1783, keeps all of E-a to E-g mandatory. The class labels also depend on A3 (§3).

**Plan and base.** `PLAN.md` and `STAGE0.md` in `verification/programmes/gravity/g3-abc-873-20261205/` at `02429650`. Sources are read on `main` at `63a7fc63`. Paths below are under `verification/programmes/` unless they start with `papers/` or `verification/`. The short names are:
- NE = `substratum/nl-energy-1049-20261201/NE-PAPER-RESULT.md`;
- QET = `substratum/q2r-energy-transfer-1049-20261201/RESULT.md`;
- CTA = `verification/audits/physical-realization/continuous-time-audit.md`;
- C5 = `verification/audits/foundations/c5-discovery-audit.md`;
- G4 = `oi-qm/reconstruction/g4-source-1052-20261201/G4-PAPER-TIER1-RESULT.md`.

**Goal link (§A.47).** #873: decides whether (S, φ) selects a phase structure with local content in C-LIN and C-Q2R, and whether the Q2R bond total meets E-b to E-f. Every C-Q2R statement is a result for that comparative model, not for OI's selected update (PLAN §2).

***

## 1. A2(i): phase structure, C-LIN and C-Q2R

Both classes are two-slice rules `φ(p, c) = (c, F(c) − p)` with a finite abelian per-site value type:
- C-LIN: F linear, which is SM's form with D = −I (CTA:36-43);
- C-Q2R: values in ℤ/2 and F_i(c) = [S_i(c) = 0]. This is NE:45's w_i = a_i f_i(b), written additively.

On a torus, U_φ is a real permutation matrix in the configuration basis.

**1.1 Branches are not selected by (S, φ).** U_φ fixes its eigenphases modulo 2π and its eigenprojectors. Its Hermitian logarithm is not unique (Main:276; GR:86; kernel countermodel `flows_agree_integer`, `flows_differ_half`, CTA:5-8).

Any two logarithms give flows equal to U_φ^k at every integer k. G4's induction over native operations (G4:72-76) therefore gives identical joint record laws on every native-tick menu with branch-independent interventions and records. The induction uses only that equality, so it applies to any two branches, not only to the three-cycle it is stated for.

Branches are distinguished only by supplied operations that use the interpolation, such as G4's fractional-time readout (G4:78ff). Such an interpolation is not selected by (S, φ) (PLAN §3 item 9).

**1.2 Locality supplies no spectral orientation.** This is a paper lemma of this unit.

*Setting.* Let `𝓛 = {H Hermitian : e^{−iH} = U_φ}`. Let R be the on-site slice swap, with `U_R U_φ U_R⁻¹ = U_φ⁻¹` (G4:53 for the two-slice form; NE:47 for Q2R).

*Lemma.* For H ∈ 𝓛:
- `−H̄ ∈ 𝓛`, since U_φ is real;
- `−U_R H U_R⁻¹ ∈ 𝓛`;
- both have spectrum `−spec(H)`;
- if `H = Σ_x h_x` with each h_x supported in a finite window, then `−H̄ = Σ_x (−h̄_x)` has the same supports, and `−U_R H U_R⁻¹` has the same site supports, because U_R acts site by site.

G4:41 and G4:53 already contain the two maps and their action on the spectrum. The content added here is that both maps preserve the locality class.

*Consequence.* Take a locality criterion (finite range, or a support-defined quasi-locality) that is invariant under both maps, as finite range is.
- Whenever it admits some H, it also admits a generator with the reflected spectrum.
- If it admits exactly one generator, that generator is fixed by both maps. It is then `iA` with A real antisymmetric (B-REAL), which requires φ to be even (G4:39), and its spectrum is reflection-symmetric about zero (G4:41).

So such a criterion selects no generator whose spectrum is not reflection-symmetric, and it supplies no spectral orientation. In the B-REAL case H itself is fixed by the reflection.

This is a paper analogue, for the locality criterion, of GR's operational orientation no-go (GR:200). It is not covered by the kernel theorem `operational_orientation_noGo`.

*Existence is open.*
- CT3 is open on the 1D corpus rule (CTA:407, :511).
- On that rule, the spectral (function-of-P) branch is nonlocal at every width below L (CTA:452).

The class coverage was checked by a search of `papers/`, `book/` and `verification/` at `63a7fc63` for "static generator", "static local generator", "local Hamiltonian embedding", "time-independent finite-range interaction" and "CT3", reading each hit in context. `papers/GR.md:290` and `verification/audits/manuscript/lean-manuscript-census.md:138` state, without restriction on dimension, that a time-independent finite-range interaction is open. The only records that decide or probe existence are CTA, its probes (`verification/lean/static_generator_probe.py`, `spectral_logarithm_probe.py`, `centralizer_basis_probe.py`, `wave_period_probe.py`), `ct3-r2b-q2-period-and-cycles.md` and `verification/README.md`'s summary. All of them concern the 1D corpus rule. None treats d = 2, 3 class P or Q2R.

**1.3 The native drive is not a branch.** `driveQ_isContinuousPath` (Main:276) is stated for sites ι with `DecidableEq` and a finite `AddCommGroup` per-site value type V (`SecondOrderDrive.lean:78`, `:130-135`).
- C-LIN fits with V = (ℤ/q)^K.
- Q2R fits `Rule ι (ZMod 2)`.

This instantiation is a paper reading, not a kernel-checked instance.

For the composite drive, no group law is established and no generator is exhibited (Main:276; CTA:407-408, :515 list CT3 and CT3′ as open). The per-gate factor `1 + (e^{iπt} − 1)p` (`SecondOrderCircuit.lean:336`) fixes an orientation. The factor `1 + (e^{−iπt} − 1)p` also equals 1 at t = 0 and g at t = 1 (paper observation, by the same algebra).

**1.4 No native continuous phase on the carrier.**
- The configuration set of a torus is finite and discrete, so any continuous circle action on it is trivial. NE:108 states this for Q2R, and the same argument applies to C-LIN's mod-q carrier.
- **C-LIN, real lift.** A complex structure exists relative to a supplied real lift, linear dynamics and symplectic form (NE:110).
- **C-LIN, polarization route.** C5's candidate 2 (C5:91-110; T3–T6 at C5:132-165, outcomes at C5:246-249) polarizes the per-site phase space into a position half and a momentum half. The shear and swap layers then act by the Weil representation: a shear with a quadratic generating form becomes a local diagonal phase in the positions, and the swap becomes the finite Fourier transform.
  - On the two-valued alphabet the kernel gives the quarter phase, the Hadamard matrix and the half-time point of the swap-layer flow at level one (T4).
  - The flow beyond Clifford times is undecided (T5).
  - T3: the update-level symplectic fact, reached through the stipulated sourcing, is inert.
  - T6: the corpus does not supply the polarization map. Main §2's partition splits sites, not the per-site phase space.
  - The route needs a linear shear with a quadratic generating form, so it applies to C-LIN only. It is distinct from the real lift.
- **C-Q2R.** QET:27 leaves phase selection unevaluated pending a sourced physical coupling, which (S, φ) alone does not provide (QET:23, :29).

**1.5 Candidate status.** A generator H, or an operator obtained from a lift or a polarization, is not a configuration function. Under STAGE0 §5 ("Other maps"), using one as an energy candidate is a new premise. A conserved configuration function of fixed range is a T2 density:
- on C-LIN, MOD-Q-ONLY (K-A1) leaves only N;
- on C-Q2R, it falls under A2(iv).

**A2(i) disposition, both classes.** The generator and phase routes need a premise. None of the following is adopted:
- **P-BR.** A selection principle for a branch of log U_φ or a continuous interpolation (PLAN §3 item 9; Main:276).
- **P-OP.** Admission of a candidate that is not a configuration function, or of a state-to-eigenphase map other than Stage 0's (STAGE0 §5).
- **P-OR.** An orientation bridge, as GR:202-211 names it (`OperationalTransitionIdentification`, an oriented shell representation) or H-orientation transport (GR:186). §1.2 shows that locality does not discharge it.
- **P-LIFT** (C-LIN only). A supplied real lift carrying NE:110's complex structure.
- **P-POL** (C-LIN only). A supplied position/momentum polarization of the per-site phase space with the Weil action of the layers (C5 T6: the corpus does not supply it).

## 2. A2(iv): the Q2R bond total beyond the conserved count (C-Q2R only)

The candidate is `ρ_i(a, b) = −a_i S_i(b)`, `E = Σ_i ρ_i`, on tori with d = 2, 3 and L ≥ 3 (NE:49-53).

| Criterion | Result | Support |
| --- | --- | --- |
| E-a native | Met | Defined from the rule's own neighbourhood and slices. No §3 item and no interface input |
| E-b real | Met | Integer-valued. The counting β is non-constant on an extensive occupied interval (NE:67-78). This is counting only, not equilibration |
| E-c local balance | Met, exactly | `ρ_i∘F − ρ_i = −Σ_{j∼i} J_ij` with `J_ij = b_i w_j − w_i b_j`, antisymmetric and `|J_ij| ≤ 2` (NE:55). Summed over V, interior pairs cancel over the symmetric neighbour multiset, and the flux across ∂V remains with no error term |
| E-d nontrivial | Met | On a fixed V the regional total is −2d·\|V\| with both slices all plus, and +2d·\|V\| with a all minus and b all plus. On the torus E takes ±2dN, while trivial totals are constant (NE:53) |
| E-e composition | Met, exactly | The site-density total is additive over disjoint regions, so the boundary term is zero. NE's bond-based total has at most 2 per crossing edge (NE:55). Non-interacting copies add exactly |
| E-f uniqueness | **Open** beyond degree two | See below |
| E-g correspondence | **Not met** | Per STAGE0 §5, E-g either fails or is untestable because the windows are empty; which of the two holds is not decided. NE:102 records T4d as not evaluated |

**E-f.** Stage 0 fixes the admitted charges as empty. NE:82-98 proves that every conserved real multilinear total of degree ≤ 2 in (a, b), with arbitrary site-dependent coefficients, is c + μE. Three further points bear on E-f:

- **The d = 1 calibration.** The d = 1 member is affine (NE:61) and has the additional degree-four invariant `Σ_i p_i p_{i+1}`. It shows that the higher-degree question is not vacuous in the rule family. It is not evidence for d = 2, 3.
- **The tick.**
  - On even tori, the bipartite copy energies are `E₁ = −Σ_{i even} a_i S_i(b)` and `E₂ = −Σ_{i odd} a_i S_i(b)`. F exchanges them and F² conserves each (NE:59).
  - Their difference is nonconstant. With b all plus, a all plus gives E₁ − E₂ = 0, and a minus exactly on the even sites gives E₁ − E₂ = 2dN.
  - Under F only E₁ + E₂ = E is conserved, consistent with NE:82. Under F², E₁ and E₂ are independent quadratic additive invariants, and E-f fails.
  - PLAN fixes φ = F, so this decides nothing for E-f. It records the tick as a choice the E-f verdict depends on, an assumption-watch marker for A2(iii) and A3.
- **Non-additive invariants.** `(E₁ − E₂)²` is conserved by F and nonconstant (0 and 4d²N² in the witness above). That it is not the total of a fixed-range density is asserted, not proved here; on that assertion E-c and E-e exclude it.

Deciding E-f at all ranges needs either a paper classification of conserved densities of range ≥ 2, which is not on `main`, or an enumeration on small tori. Enumeration is computation, so it stops here and goes to the owner (PLAN §6, §8). A literature search for known higher-degree local invariants of Q2R in d = 2, 3 (audit Step 4) must precede any closure attempt on E-f. It is not done in this unit.

**Controls.**

| Control | Result |
| --- | --- |
| K-TRIV | Passes. E is real, so it is not the mod-q E, and it is not a multiple of N or a coboundary (E-d). Like every conserved function, E is constant on orbits; what separates it from the orbit functions K-TRIV names is that it is the total of a fixed-range density (range 1). Period functions and orbit indicators are not shown to be such totals. Their rejection by the criteria rests on ENERGY-INV `PLAN.md:52`'s assertion ("Not a density"), not on a proof here. That exclusion needs a density range fixed independently of the torus, ENERGY-INV §2.2's fixed window W, with conservation on every torus. Otherwise ρ_i = Q/N would let every conserved Q meet E-c and E-e. A3's quasi-local reading must keep a torus-independent locality bound |
| K-A1 | Consistent. The Q2R drive is not affine under any site-wise relabelling (NE:47), so Q2R lies outside class P |
| K-A2 | Not applicable. The rounded-rule classes do not overlap this candidate |
| K-A3 | Passes. No shell state is identified with a Gibbs state |
| K-C1 | Stated. λN is constant on a torus. μ, including its sign, is not fixed. The slice flip T(a, b) = (−a, b) sends E to −E (NE:71), so s(E) = s(−E) and counting orients nothing. Also F∘T = T′∘F and F∘T′ = T∘F, with T′(a, b) = (a, −b), so T commutes with F² (paper check: F(−a, b) = (b, −a f(b)) = T′(F(a, b))) |
| K-C2 | Unaffected. E is a configuration function, and no claim about transition data is made |
| K-C3 | Passes. No selection is claimed |
| K-REL-C, K-BIND, K-LOC | Not applicable at G3-A; these are coupling controls |

## 3. Labels (PLAN §5, first match)

**C-Q2R (comparative model only): PARTIAL-E.**
- Rules 1 and 2 do not match, because the A2(iv) route needs no premise or import.
- Rule 3 is unreachable by STAGE0 §5.
- The bond total meets E-a to E-e, K-TRIV and the applicable controls.
- E-g is not met (STAGE0 §5).
- E-f is open beyond degree two; it has not failed.

This is not a result for OI's selected update. Any G3-B or G3-C label built on it carries the E-g failure and the E-f openness.

**C-LIN: OPEN on current routes**, pending A3.
- The A2(i) generator and phase routes need P-BR, P-OP, P-OR, P-LIFT or P-POL (§1).
- The configuration-function route is closed at finite range by K-A1 (MOD-Q-ONLY) without a premise.
- Rule 1 therefore does not match, and rules 2 to 4 do not match either.
- NONE-IN-CLASS (rule 5) would need a proof covering A3's quasi-local, sector and non-additive exits.

## 4. Scope and checks

This unit uses no §3 input, adopts no premise, chooses no branch or interpolation, runs no computation, and changes no manuscript.

Points for review:
- the §1.2 lemma, including the claim that U_R preserves site supports;
- the reading of STAGE0 §5 for non-configuration candidates;
- PARTIAL-E with E-f open rather than failed;
- the paper-level transfer of the drive and of G4's induction to these classes.
