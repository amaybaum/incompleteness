# Phase and complex amplitudes: is the vacuum law natively selected? — plan

**Standing.** Revision 3 of a paper-only research plan under #914 decision 5, lane "quantum phase
and complex-amplitude sourcing" (stage 2; native preparation and probability selection keep the
higher priority). Revisions 0 (`d83d4086`), 1 (`0fe49f9e`) and 2 (`a5ae9ba9`) each received an independent REVISE;
§14 maps every finding to its disposition. The plan executes nothing, adopts no premise, changes no manuscript, Lean module or
registry, and requests no merge. Execution needs one independent non-author acceptance of this
exact file (recorded in [PLAN-REVIEWS.md](PLAN-REVIEWS.md)) and then a separate owner execution
approval. Physical measurement sourcing is **NOT PASSED** and is not tested here. Every verdict of
this unit carries the clause "conditional on unqualified access hypotheses; not a physically
qualified phase comparison" (§13, OQ-1).
[Owner decision, #914 comment 7359862656](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7359862656)

**Owner framing, quoted from the lane instruction.** Even with individual detection events
explained, OI must explain why quantum mechanics uses complex amplitudes, relative phase and
noncommuting transformations; coordinate G4-SOURCE (#1052) and COMPLEX-CARRIER (#1217). "Reuse
established mathematical results wherever their hypotheses are satisfied. Avoid duplicating
existing proofs." "Check for completed or overlapping work before starting." "Look for common
mechanisms and transferable mathematical results." "No further scope expansion."

**Goal link (§A.47).** OI–QM reconstruction (#914, highest priority), through #1217
(Foundational). On the observer-level real lift, under translation invariance (TI), every
stationary background law has, off the null sector, a per-frequency covariance of the form
λ(k)·g_J(k)⁻¹ (with J_F-Hermitian blocks on degenerate frequencies); without TI it is a positive J_F-complex-linear
operator commuting with F. The vacuum member is c·g_J⁻¹ with c > 0. Gaussianity of the law is used
only where SMD-sourcing Theorem P applies (Z^d, 0 < abs(μ) < 1, its full hypotheses TP); at
αμ = 1/d and on finite tori the unit works with covariances only. The corpus has shown that the
vacuum is not selected by maximal entropy, by relaxation from the corpus's initial laws or by
symmetry, and that choosing it is target-motivated (P2-MIN). For the candidates fixed in §4, the
unit decides whether a knowledge floor (H-FLOOR, or a weaker alternative) is sourced natively,
conditionally or not at all, whether it is uniform across modes and what it reaches, and whether
selection of the vacuum member then reduces exactly to the saturation premise H-SAT. Within the
listed candidates the vacuum member cannot be shown natively selected, since none supplies
saturation (§4, "Anticipated headlines"); this is stated in advance. It does not decide
selection of complex over real or quaternionic descriptions (COMPLEX-PHYS), and it is not revised
once results are in.

Drafting snapshot `D`: `main` at `0907679d79ab0dea95e8c17fb87e4632b206ce94`. All repository links
are pinned to `D`.

***

## 1. Reconciliation of existing work

Read-only reconciliation of #1052, #1217, #914 comments through 2026-12-02 21:50 UTC, the records on
`main` at `D`, the open pull requests and the remote branches. Searches of `papers/`, `book/` and
`verification/` covered G4-SOURCE, COMPLEX-CARRIER, KVP, Kähler, vacuum, "complex structure",
"relative phase", symplectic, U(1), noncommut-, Weil, Spekkens, epistemic restriction, Wigner and
Liouville.

### 1.1 Established within stated scope, on the construction this unit uses

| Record | Scoped result | Layer |
| --- | --- | --- |
| COMPLEX-CARRIER-1 r2, [Theorem 1](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/REPORT-r2.md#L80-L130), [preservation §2](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/PRESERVATION.md#L36-L68) | A complex structure commuting with F and tamed by ω exists iff E is positive definite, and is then unique, J_F; g_J(x, y) = ω(J_F x, y) = E(s(A)⁻¹x, y), so per mode g_J = E/sin θ. Under an indefinite changed form ω_B on a degenerate eigenspace the tamed commuting structures form a family S_t. Proposition 2: J_F is not site-local. Proposition 3: J fails on the null sector at α = 1/d. Proposition 7: F-stationary second moments are J-Hermitian off the null sector. | Paper, conditional on LIN and LIFT; model-reviewed. |
| P2-MIN, candidate x6 KVP ([amendment](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/p2-min-20261127/amendments/AMENDMENT-1.md#L37); [r1 §3.4](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/p2-min-20261127/REPORT.md#L150-L180); [r2/r3 §3.4](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/p2-min-20261127/REPORT-r2.md#L290-L325)) | KVP (the observer's maximal-knowledge background is the F-stationary Gaussian with covariance c·g_J⁻¹) fails Q0. (G): Cesàro limits have covariance λ(k)·g_J(k)⁻¹ with λ(k) = ½ tr(g_J(k)C₀(k)); KVP needs λ constant; white noise gives the thermal law E⁻¹, the thermal law is a fixed point, the vacuum gives 0. (S): maximal entropy at a fixed conserved quadratic form Q gives covariance ∝ Q⁻¹, and the conserved forms include E, g_J, Q_B, P_C and every ω_B; "choosing g_J is the vacuum choice, which is target-motivated, and the scale c is free". NC BLOCKED: the native process is a Wigner-nonnegative sampler with finite-resolution reads (Mari–Eisert, cited not re-read). CS ASSUMES. | Paper, model-reviewed; conditional on white noise as the lift of product Haar (a LIFT reading), abs(αμ) < 1/d and full translation invariance of the laws; the NC cell's finite-q companion (Lemma P) is stated for odd prime q. |
| SMD-sourcing, [Theorem P](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/smd-sourcing-20261126/REPORT.md#L111-L121) | On Z^d, for the nearest-neighbour offset-free update at M = μI_6 with 0 < abs(μ) < 1, a law on configuration space X that is F-stationary, has uniformly bounded moments of all orders and clustering cumulants (K2) is a centred Gaussian. No translation, cubic or J-invariance is used ([setting](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/smd-sourcing-20261126/REPORT.md#L56-L67); [premise audit](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/smd-sourcing-20261126/REPORT.md#L428-L437)). The massless point αμ = 1/d is outside its range. | Paper. |
| MECH-1, [§6.5](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/mechanism-1-20261107/DESIGN.md#L1070-L1075) and [Theorem W](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/mechanism-1-20261107/DESIGN.md#L465-L480) | Theorem W, using Gross: for q an odd prime, under the R-W identification, and when every ancilla law has a quantum state as its R-W image, every finite native protocol acts as a quantum stabilizer instrument. The continuum counterpart is the Bartlett–Rudolph–Spekkens epistricted Liouville theory; a qubit rotation would still need non-Gaussian, Wigner-negative resources. | Paper. |
| O-ACC2, [evidence row](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/o-acc2-914-20261130/EVIDENCE.md#L59) | Thermal and KVP laws: "(S) fails", the choice of form and scale free; real carrier. | Paper. |
| MR★ S-L7, [MR-star.md](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/measurement-record-formation/amendments/MR-star.md#L603-L618); apparatus-1, [SA-1](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/apparatus-1-20261107/DESIGN.md#L277-L310) and [ladder](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/apparatus-1-20261107/DESIGN.md#L1025-L1068) | Single-time current-slice reads are isotropic; consecutive reads are conjugate (conditional on access). Under SA-1 (reciprocal native coupling; per-edge arming P3; terminal registration; half-known ready cells) and E-iso the restriction survives retention and gives the toy bit. Its continuum rung is MP-2, a classical-spin S² cell; open items include the odd-q case (since decided by MECH-1 Theorem W). "A bound read off from the quantum target is a reconstruction, not a source." | Paper. |
| COMPLEX-PHYS, [CX-OSC and N-OE](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/complex-phys-1217-20261130/REPORT.md#L341-L357) with [L470–L478](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/complex-phys-1217-20261130/REPORT.md#L470-L478) | Structures defined from (F, ω) alone hold for real, complex and quaternionic descriptions (SEL-NONE); the positive-branch generator H = ½E(θ s⁻¹x, x) is positive exactly when E is. | Paper, model-reviewed. |

### 1.2 Established on other carriers (bounding, not reused as obstructions here)

- Phase-source audit and C5/polarization closure (kernel): stated access on the configuration
  carrier is ones-fixing and lacks the quarter phase; a Weil polarization map would supply it with
  no layer flow; the corpus does not supply the map. This unit concerns a background law on the
  lift, not an intervention on the configuration carrier, and claims no map to `PhasesAvailable`.
- No finite carrier carries a continuous phase or an exact irrational rotation (apparatus-1 §5.3;
  NL-ENERGY); over F_q no stationary Lagrangian background exists (C-ENV Theorem 1, via P2-MIN).
- Quarter-phase-native: no encoded quarter phase for non-adaptive native processes at q = 2 on
  bipartite graphs.
- G4-SOURCE tier 1 (the earlier G4-SOURCE plan: accepted, executed and preserved for P1, P3, P5;
  Q2 and K1–K3 deferred): a real generator's spectrum is symmetric about zero, so (G2) fails for
  operator dimension n ≥ 3 and (G4) for n ≥ 4 with distinct levels
  ([L50–L54](https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/g4-source-1052-20261201/G4-PAPER-TIER1-RESULT.md#L50-L54));
  branches agree on the integer-tick menu.

### 1.3 What is open, and which part this unit takes

J_F comes from (F, ω) alone (Theorem 1), and every F-stationary second moment, the thermal law
E⁻¹ included, is J_F-Hermitian (Proposition 7). So the complex structure, and relative phase as a
J_F rotation, do not depend on which stationary law is the background. What the vacuum member adds
is the pure (Fock-type) background and its scale: the minimum-uncertainty Gaussian fragment in
which the recorded BRS-type complementarity (MECH-1 §6.5, apparatus-1, S-L7) and the Gaussian,
simulable boundary (P2-MIN NC; MECH-1 §6.5) are stated. The one link no record supplies is a native
reason for that member: KVP was examined only as a posit and found target-motivated. This unit
takes that link and nothing else.

Overlapping open threads, not duplicated: approximate LIFT (#1636); AOP-QDIST-1 (#1665);
finite-precision operational equivalence (#1738), which owns resolution limits as such; native
preparation (#1735); probability selection (#1736); NL-ENERGY (#1049).

***

## 2. Choice of investigation

**Criterion, fixed before choosing.** (S1) not decided on `main` or owned by an open thread;
(S2) bears on complex structure, relative phase and noncommutation through one mechanism;
(S3) reuses results whose hypotheses can be checked; (S4) informative either way and transferable;
(S5) decidable on paper at bounded cost.

| Candidate | S1 | S2 | S3 | S4 | S5 | Disposition |
| --- | --- | --- | --- | --- | --- | --- |
| Existence of J from the symplectic pair | no: COMPLEX-CARRIER Theorem 1 | partly | — | — | — | input |
| Gaussian rung (J, complementarity, boundary) under posited restriction (revision 0) | no: P2-MIN x6, MECH-1 §6.5, COMPLEX-CARRIER | yes | yes | — | yes | consequences cited (§1.3) |
| Principle selecting complex over real or quaternionic QT | no: COMPLEX-PHYS | no | — | — | — | not chosen |
| Weil polarization at q = 2; odd-q stabilizer rung | no: C5, polarization closure; MECH-1 Theorem W | — | — | — | — | not chosen |
| G4 Q2(c) spectral sign | no: branch-dependent, principal branch indistinguishable at integer ticks (G4 tier 1 §2); positivity recorded in COMPLEX-PHYS N-OE | — | — | — | — | not chosen |
| **Native selector of the vacuum member c·g_J⁻¹ (c > 0), with non-fitted scale** | yes: KVP examined only as a posit | partly: complex structure and relative phase do not depend on it (§1.3); the minimum-uncertainty fragment and its complementarity do | yes | yes (§10) | yes | **chosen** |

***

## 3. Named hypotheses (§A.29, "Introduce, then challenge")

Each hypothesis is stated as a physical property, then its mathematical form, with its support now
at the mathematical (M), physical (P) and empirical (E) levels, weaker alternatives sought, and the
verdicts that depend on it. None is adopted. Every conclusion carries every hypothesis it uses; P3,
TI, TP and H-SAT are carried into every headline that uses them.

| Id | Physical property | Mathematical form | Support (M / P / E) | Weaker alternatives sought | Verdicts depending on it |
| --- | --- | --- | --- | --- | --- |
| LIN | Small disturbances of the observer-level field superpose. | F linear on the lift. | M: consistent, used throughout COMPLEX-CARRIER. P: explicit local hypothesis (A5 withdrawal). E: none specific. | Leading-order linearity (EMERGENT-LIN), not used here. | All. |
| LIFT | The observer-level description of the substratum is a real field on Z^d or T. | Existence of the real lift; for NS-4 the lift map family ℓ_s of §4. | M: consistent. P: open (COMPLEX-CARRIER; #1636). E: none. | Approximate LIFT (#1636). | All. |
| TI | The background looks the same at every site. | The law is invariant under lattice translations. | M: consistent; needed for the λ(k) parametrization. P: the corpus's measure selections (Main Lemma 3; P2-MIN's laws) are translation invariant. E: none specific. | No TI: the covariance is a positive J_F-complex-linear operator commuting with F, and the vacuum member is still c·g_J⁻¹; statements without TI are marked. | Every λ(k) statement. |
| TP | The background is exactly stationary under the same dynamics, has bounded moments of all orders and short-range correlations. | Theorem P's full hypotheses: Z^d; F nearest-neighbour, offset-free (b = 0), M = μI_6, 0 < abs(μ) < 1; the law on configuration space X; L-SDS; moments of all orders; K2. | M: Theorem P. P: stationarity is the background reading of SMD; clustering is unsourced. E: none specific. | Stationarity with second moments only: Gaussianity is then not concluded. This is the case at αμ = 1/d, on finite tori and on fixtures F1–F6. | Gaussianity of the background and every Gaussian-dependent corollary. |
| P3 | The observer can switch individual couplings on and off per tick. | Per-edge, per-tick arming of the update's coefficient (SA-1(a′)). | M: consistent. P: not native; the owner's Lane 1 instruction "do not import an external controller" applies. E: none. | The fixed native coupling only (generated group F^t). | NS-3(b) with P3 only. |
| E-iso | Protocol cells interact only through the armed edges. | Neighbour contributions absent during a protocol. | M: consistent. P: idealization, not derived. E: none. | — | NS-3(b), NS-5. |
| H-FLOOR | The observer cannot localize any conjugate pair of the field below a fixed phase-space area. | σ + (iκ/2)Ω ≥ 0 on second moments, κ > 0 (no Gaussianity needed). | M: consistent (Robertson–Schrödinger form). P: target-read unless one of NS-3 to NS-5 sources it; it is not the continuum form of SA-1(c), which states one known functional per ready cell. E: the empirical uncertainty relations are those of the quantum target, so cited as target, not support. | (i) floor on the observer's own record cells only; (ii) the literal SA-1(c) analogue (one known functional per ready cell); (iii) a floor on symplectic eigenvalues only. | NS-3 to NS-5 ask whether H-FLOOR or a weaker alternative is sourced; no verdict assumes it. |
| H-SAT | The background carries as much knowledge as the floor allows, in every mode: it is pure. | All symplectic eigenvalues of σ equal κ/2 (σ + (iκ/2)Ω ≥ 0 with maximal kernel). | M: consistent. P: target-read: it is KVP's "maximal-knowledge background", which P2-MIN found target-motivated; no independent mechanism is known at `D`. E: none; vacuum fluctuations are the quantum target. | (i) saturation only on a subset of modes; (ii) saturation within a fixed factor; (iii) saturation only on the observer's own cells. | The N2 verdict of NS-3, NS-4 and NS-5: a floor alone gives λ(k) ≥ κ/2, not constant λ. |

Gaussianity is not a separate hypothesis: where used, it follows from TP by Theorem P, and is
otherwise not used.

**Posited access and N1, fixed now.** "Stated observer access" in N1 means access as Main and SM
state it. P3, E-iso and H-FLOOR's alternatives (i) and (ii) are posited access: they may enter a
candidate only as named conditions, and a selector that depends on one is reported "NATIVE-SELECTOR
conditional on ⟨condition⟩, not native access". H-SAT is subject to N1: a candidate whose N2 needs
H-SAT fails N1 and is REPRESENTABLE-ONLY, with "reduces to H-SAT" stated. No mechanism for H-SAT is
introduced during execution (§A.29; the candidate list is closed).

***

## 4. The question, the native-selector criterion and the candidates

**Question.** On the real lift, under LIN and LIFT, with TI and TP where stated, does any
candidate below force the stationary background to be the vacuum member — covariance c·g_J⁻¹ with
c > 0, that is λ(k) constant and positive and every degenerate-frequency Hermitian block equal to c
times the identity — with c fixed by native data rather than fitted? At αμ = 1/d and on finite tori
the question concerns covariances only.

**What counts as a native selector, fixed now.** A candidate is a native selector iff:
- (N1) it is stated from the substratum dynamics, the corpus's measure selection (Main Lemma 3) or
  the stated observer access (§3, "Posited access and N1"), without reference to g_J, J_F-vacuum,
  ħ, an uncertainty bound read from quantum mechanics, or any quantum target;
- (N2) it forces the vacuum member on the stated carrier and sector (constant positive λ and
  identity blocks), not merely constant trace or a bound;
- (N3) it fixes c natively: as a dimensionless ratio to another quantity defined by the same lift
  map (for example the variance of product Haar lifted by that map), never in absolute lift units;
  without a fixed lift map N3 is undecidable and the candidate is SCALE-FREE by rule;
- (N4) the consequence listed for it below, beyond N2, is checked; a candidate with no listed
  consequence cannot reach NATIVE-SELECTOR;
- (N5) its guarding controls (§7) are green.

**Anticipated headlines, stated in advance.** NS-3(b), NS-4 and NS-5 are floors, whose N2 needs
H-SAT (§3, H-SAT row); none of them supplies saturation, and the natural measure for NS-4 (Main
Lemma 3's counting measure) is maximum-entropy, not saturating. Within the listed candidates the
possible headlines are therefore VOID, OBSTRUCTED, REPRESENTABLE-ONLY and INCONCLUSIVE.
NATIVE-SELECTOR and SCALE-FREE would need a mechanism for H-SAT outside this unit's scope; they are
kept in §8 so the rule is complete, not because they are reachable here. The informative content
of the unit is the floor sub-verdict of §8.

**Candidates, fixed now; candidates outside this list are not examined.**

| Id | Candidate | Status at `D` | Work in this unit | N4 consequence checked |
| --- | --- | --- | --- | --- |
| NS-0 | Symmetry: translation, cubic, time reversal, J_F-invariance | Implied free by P2-MIN | Hand check that each leaves λ(·) free. | none: cannot reach NATIVE-SELECTOR |
| NS-1 | Main Lemma 3 maximal entropy through LIFT; Cesàro relaxation from the corpus's initial laws | Decided negative in P2-MIN r2 (E⁻¹, fixed point, 0) | Cited, not re-derived. | none |
| NS-2 | Maximal entropy at a fixed conserved quadratic form | Decided negative in P2-MIN ((S) fails) | Cited, not re-derived. | none |
| NS-3(a) | A floor stated only through symplectic invariants of the observer's operations | Not examined | Stated now: this is H-FLOOR in Robertson–Schrödinger form, uniform across modes; with H-SAT it gives constant λ by construction, without H-SAT only λ(k) ≥ κ/2. Its N2 verdict therefore reduces to H-SAT, and execution records it as such without further work. | none: cannot reach NATIVE-SELECTOR |
| NS-3(b) | The group G generated by native couplings, without P3 (F^t only) and with P3: must a G-invariant floor be the same on every mode? | Not examined | Compute G's action on frequency modes and record cells, in each case. | Whether G-invariance forces the same floor on the observer's record cells and on every field mode G connects to them. |
| NS-4 | Alphabet cell area: each site's conjugate pair has q² states, hence an area per state on the lift | Not examined | First step: does any F-stationary law saturate a site-local floor? A site-by-site saturated law is ultralocal, and no site-local tamed structure commutes with F (Proposition 2); OBSTRUCTED is a possible verdict here. Then: is the induced floor mode-independent; with the lift map fixed as the family ℓ_s (a Z_q symbol x ∈ {0, …, q − 1} ↦ s·(x − (q − 1)/2), which is centred for every q, half-integer for even q including q = 2; product Haar lifts to the discrete uniform law on the image, as in P2-MIN's reading of LIFT, with variance s²(q² − 1)/12), is the floor fixed as a ratio to that variance? The conversion from area per state to κ/2 (factor 1, 1/2, 1/2π or 1/4π) is not fixed by native data at `D` and is not chosen here; it is the h versus ħ/2 convention, target-read, so N3 is SCALE-FREE by rule and the ratio is reported up to that factor. | The on-site variance implied by the floor, as a function of q and a(k), compared with the lifted product-Haar variance under ℓ_s. |
| NS-5 | Observer's own cells: a floor (alternative (i) or (ii)) only on the observer's record cells, coupled to the field by native symplectic steps | Not examined | Decide which modes the transferred constraint reaches, given J_F's non-locality (Proposition 2), on F6. | The set of modes the constraint reaches, and the absence of any constraint outside it. |

**Consequences recorded before execution, as consistency corollaries.** If a candidate is a native
selector, the following follow from cited results with no new work and are not presented as this
unit's results: the background is the minimum-uncertainty member whose covariance is J_F-Hermitian
(Proposition 7 holds for every stationary law; J_F itself comes from (F, ω) alone, Theorem 1);
conjugate reads disturb one another at the Gaussian level (MECH-1 §6.5, apparatus-1, S-L7); the
reachable fragment is Gaussian and Wigner-nonnegative, with no Bell violation and no qubit rotation
without non-Gaussian resources (P2-MIN NC; MECH-1 §6.5). By the §A.31 productivity test, these
restatements are not gems.

***

## 5. Reused results, with hypotheses checked in P0

| Result | Hypotheses | Check |
| --- | --- | --- |
| COMPLEX-CARRIER Theorem 1, Propositions 2, 3, 7; preservation §2 (S_t family) | LIN, LIFT, A symmetric; E > 0 for Theorem 1 | Carriers T (abs(αμ) < 1/d, or V_rest) and Z; null sector to CT-NULL. |
| P2-MIN x6 (G), (S), NC | white noise as lift of product Haar; abs(αμ) < 1/d | Reused verbatim at r3; any mismatch is recorded, not repaired. |
| SMD-sourcing Theorem P | TP in full (§3) | Each hypothesis matched to the lift used; outside them (αμ = 1/d, finite tori, fixtures) Gaussianity is not used. |
| Bartlett–Rudolph–Spekkens, arXiv:1111.5057 | ideal continuous quadrature reads | Cited only for the corollaries; the mismatch with OI's finite-resolution reads (the reason P2-MIN replaced Bartlett et al. by Mari–Eisert) is stated wherever cited. Confirmed against full text before use, or not used. |
| Williamson normal form; Robertson–Schrödinger inequality (standard) | finite-dimensional symplectic space | Applied mode by mode on T; on Z on spectral subspaces as Theorem 1Z allows. |

***

## 6. Fixtures

- **F1.** One site, A = a ∈ (−2, 2): one mode; F = [[0, 1], [−1, a]] acting on (u, v).
- **F2.** Two sites with distinct frequencies; and, for CT-DEGEN and CT-FAMILY, the degenerate case
  A = aI: two identical uncoupled oscillators.
- **F3.** T at α = 1/d (null sector). **F4.** A = a with abs(a) > 2 (hyperbolic).
- **F5.** The q = 2 finite carrier of Main §3.2, for CT-FIN.
- **F6.** A torus larger than the protocol region (L ≥ 5 in d = 1), for NS-5's locality check.

F1–F6 are finite, so Theorem P does not apply to them: they test covariance statements only. All
work is by hand on paper. No script is written or run under this plan.

***

## 7. Controls (each can fail; a failed control voids the verdicts it guards)

| Id | Guards | Fixture | Fails when |
| --- | --- | --- | --- |
| CT-DIRECT | the λ-parametrization | F1, solving F C Fᵀ = C for symmetric C directly, without Theorem 1 | the solution set is not the one-parameter family λ·G⁻¹ with G the directly computed g_J, or E⁻¹ is not in it with λ ∝ 1/sin θ |
| CT-THERM | every candidate | thermal E⁻¹ and the white-noise limit | either is classified as the vacuum member |
| CT-TARGET | (N1) | KVP itself ("covariance ∝ g_J⁻¹"); a floor κ set equal to a quantum constant | either is accepted as native |
| CT-HYP | NS-3, NS-4 | F4 | a stationary law with finite non-zero covariance, or a vacuum member, is reported on a hyperbolic mode |
| CT-NULL | all | F3 | a vacuum member or g_J is reported on the null sector |
| CT-FAMILY | any candidate using a conserved form other than ω | F2 degenerate, indefinite ω_B | uniqueness is reported where the S_t family exists |
| CT-DEGEN | (N2) | F2 degenerate | constant λ is accepted where a non-identity J_F-Hermitian block is also stationary and allowed by the candidate |
| CT-κ0 | NS-3, NS-4, NS-5 | the floor taken to zero | the candidate still forces a member c·g_J⁻¹ with c > 0 (the zero covariance is not a vacuum member) |
| CT-FIN | NS-4 | F5 | a finite-q vacuum or stationary Lagrangian background is claimed (contradicting C-ENV Theorem 1) |
| CT-SCALE | (N3) for NS-4 only | ℓ_s with s rescaled | c is reported native in absolute lift units, or its ratio to the lifted product-Haar variance moves with s |

***

## 8. Outcomes

**Per candidate**, combining its criteria with precedence VOID > OBSTRUCTED > REPRESENTABLE-ONLY >
SCALE-FREE > NATIVE-SELECTOR (conditional) > INCONCLUSIVE:
- **VOID:** a guarding control failed.
- **OBSTRUCTED (scoped):** proved that the candidate forces a specific non-vacuum member, or no
  stationary member, on the stated carrier and sector.
- **REPRESENTABLE-ONLY:** fails (N1) (target reference), or leaves λ(·) or the degenerate blocks
  free, or its N2 reduces to H-SAT (§3); the vacuum member remains
  admissible and is not selected.
- **SCALE-FREE:** (N1), (N2), (N4), (N5) hold and (N3) fails or is undecidable: the vacuum form is
  forced, its scale is not.
- **NATIVE-SELECTOR (conditional):** (N1)–(N5) hold; where it depends on posited access it reads
  "conditional on ⟨P3, E-iso or H-FLOOR alternative⟩, not native access".
- **INCONCLUSIVE:** a decisive step undecided; the step named.

**Floor sub-verdict, per candidate, separate from N2.** For NS-3(b), NS-4 and NS-5 the result
records: (f1) is the floor sourced natively, conditionally (the condition named: P3, E-iso, or
H-FLOOR alternative (i) or (ii)) or not at all; (f2) is it uniform across modes; (f3) what it
reaches. Specifically: NS-3(b), whether G-invariance forces a uniform floor, without P3 and with P3;
NS-4, whether a site-local floor is compatible with stationarity (OBSTRUCTED possible) and whether
it is mode-independent; NS-5, which modes it reaches. Each candidate's N4 consequence (§4) is
attached to its sub-verdict. The unit's question then reads: is H-FLOOR, or a weaker alternative,
natively sourced, and does vacuum selection then reduce exactly to H-SAT?

**Overall.** VOID if any control guarding a reported verdict failed. Otherwise the per-candidate
table is the result, with the headline: NATIVE-SELECTOR (conditional) if at least one candidate
attains it, with any posited-access condition in the headline; otherwise SCALE-FREE if at least one
candidate attains that; REPRESENTABLE-ONLY if every candidate is OBSTRUCTED or REPRESENTABLE-ONLY;
otherwise INCONCLUSIVE, naming the undecided candidates. Every headline carries LIN and LIFT, and
TI, TP, P3, E-iso and H-SAT wherever used; the clause of the Standing; and the sentence "uniqueness of J_F given these
posits is not selection of complex over real or quaternionic descriptions (COMPLEX-PHYS SEL-NONE
stands)"; and the floor sub-verdicts (f1)–(f3) of each candidate. A negative is stated for the
listed candidate, carrier and access only.

**First unsupported link, per target.** Targets: (T1) complex structure, (T2) relative phase,
(T3) noncommuting transformations. Links: L1 LIN; L2 LIFT; L3 P3 (where used); L4 E-iso (where
used); L5 TI and TP; L6 the vacuum selector with native scale (this unit); L7 native preparation of the
background (#1735); L8 a non-Gaussian element; L9 the event law. The result lists the support status
of every link separately (posited, open, explicit local hypothesis, derived), then, with L1–L5
granted as posits, the first failing link for each target.

***

## 9. Execution (after acceptance and owner approval)

1. **P0.** Confirm §5 rows; record CT-DIRECT, CT-THERM, CT-TARGET, CT-NULL, CT-HYP, CT-FIN.
2. **P1.** NS-0, NS-1, NS-2 recorded from their sources (cited verdicts).
3. **P2.** NS-3 (a), then (b) without P3, then with P3; CT-κ0, CT-FAMILY, CT-DEGEN.
4. **P3.** NS-4; CT-κ0, CT-SCALE. **P4.** NS-5 on F6; CT-κ0.
5. **Result.** `RESULT.md`: control record, per-candidate table, headline generated from §8, the
   hypothesis table with support levels, the link table, §A.42 item 8 trace.

A favourable verdict on any candidate gets a second written check by a different route before it
is recorded (§A.31). **Stopping rule:** stop at a voiding control failure, when every candidate has
a verdict, or at a step needing an ingredient outside §3, named as the gap.

***

## 10. Transfer to other lanes (coordination only)

| Lane | Bearing |
| --- | --- |
| COMPLEX-CARRIER, COMPLEX-PHYS (#1217) | Whether the background law, not (F, ω) alone, carries a native datum; if none, the vacuum stays a target-read choice. |
| Native readiness (#1735) | A selected background law is what a native stationary preparation would have to produce (L7). |
| Finite-precision equivalence (#1738) | NS-4 concerns the alphabet's area per state as a knowledge floor; resolution of reads stays with #1738. |
| Probability selection (#1736), detection–erasure (#1733), H-Bell (#1734) | With or without a selector, the Gaussian fragment supplies no event law and no Bell violation (cited corollaries); L8–L9 are theirs. |

***

## 11. Invariant → checkpoint table (§A.41, proportionate)

| Invariant asserted | Checkpoint |
| --- | --- |
| No premise adopted; hypotheses carried | Result hypothesis table; reviewer checks each headline lists LIN, LIFT, and TI, TP, P3, E-iso, H-SAT where used. |
| Reused results within their hypotheses; unconfirmed sources unused | P0 §5 table completed before P1; a source not confirmed is marked unused. |
| Verdicts only over green controls | The per-candidate table cites the control record; VOID rule of §8. |
| Depth-first order | Result records each candidate's verdict before the next candidate's section begins, in §9 order. |
| Paper only, no scripts | Execution diff touches only this directory and adds no code. |
| Negatives scoped | Reviewer checks every negative names its candidate, carrier and access. |
| Stopping rule | Result states which stop condition ended the unit. |
| Physical measurement sourcing not claimed | Result states NOT PASSED and the OQ-1 clause. |

***

## 12. Review and authority

One independent non-author review of this exact file (recorded in PLAN-REVIEWS.md with its SHA-256),
then a separate owner execution approval; one independent non-author review of the result. Any
computation, merge or premise adoption needs its own owner decision. Writer: the designated writer of
#914 comment 7359862656; branch `research/phase-complex-amplitudes-914-20261202`.

## 13. Owner question

- **OQ-1.** The NL-ENERGY lane instruction (#914 comment 7319857495) allows "phase and
  complex-structure comparisons" only after physical coupling and observable operations are
  qualified. The independent reviewer reads the gate as sequencing that lane only, while noting its
  rationale applies here. Does it apply to this lane's execution? Until decided, every verdict
  carries the Standing's clause.

***

## 14. Disposition of the review findings

Revision 0 (`d83d4086`) review:

| Finding | Disposition |
| --- | --- |
| R1 missing prior work | P2-MIN x6, MECH-1 §6.5 and Theorem W, SMD-sourcing Theorem P and O-ACC2 added (§1.1); the false gap claim and S1 entry removed; §2 re-run. |
| R2 favourable classes follow from hypotheses | Revision 0's K-J, K-NC, K-FB are now cited consistency corollaries (§4); controls with reachable negatives added (CT-HYP, CT-FAMILY, CT-THERM, CT-κ0); CT-DIRECT replaces CT-POS without Theorem 1; CT-SCALE restricted to NS-4. |
| R3 re-target | Adopted: the unit is the native-selector question of §4, with Theorem P as input and the criterion fixed in advance. |
| R4 introduce, then challenge | §3 states property, form, three-level support, weaker alternatives and dependents now; P3 split from access; H-FLOOR replaces H-RESTRICT, Gaussianity split out (via TP); H-FLOOR's physical support stated as target-read; SA-1(c) analogy withdrawn. |
| R5 "SELECTED" | Renamed NATIVE-SELECTOR (conditional) for the background law only; headline carries the COMPLEX-PHYS sentence. |
| R6 K-DR(b) | Dropped. (i) branch dependence and N-OE positivity cited in §1.2 and §2; (ii) the action-versus-energy statement was wrong (g_J = E/sin θ per mode; generator ½E(θ s⁻¹x, x)) and is removed with its transfer row. |
| R7 link chain | §8: support status of each link listed separately; first failing link with L1–L5 granted, per target. |
| R8 outcome precedence | §8: VOID added, precedence stated, every per-candidate combination mapped; ABSENT and CLASSICAL-NONCOMMUTING are moot with K-NC removed. |
| R9 K-PH | Moot: K-PH removed; §1.2 states no map to `PhasesAvailable`; J_F non-locality enters NS-5 with F6. |
| R10 §A.41 gaps | Each now has a checkpoint in §11, or the assertion is dropped (scripts: none written). |
| N1 | Odd-q row attributed to MECH-1 Theorem W. |
| N2 | G4 wording restated with operator dimension and distinct levels. |
| N3 | apparatus-1 open items and the MP-2 S² rung stated as recorded. |
| N4 | Moot: the density fixture is removed with K-PH. |
| N5 | #1738, #1636, #1665 cross-referenced (§1.3). |
| N6 | BRS ideal-quadrature mismatch stated (§5). |
| OQ-1 | Kept open; clause carried in every verdict. |

Revision 1 (`0fe49f9e`) review:

| Finding | Disposition |
| --- | --- |
| A unnamed saturation premise | H-SAT named in §3 with property, form, three-level support (physical: target-read), weaker alternatives and dependents; N1 applied to it; NS-3(a) stated now as H-FLOOR restated, its N2 reducing to H-SAT; H-SAT carried in every headline using it. |
| B Theorem P hypotheses | TI added; TP written in full (Z^d, nearest-neighbour, b = 0, M = μI_6, 0 < abs(μ) < 1, law on X, L-SDS, moments, K2); Goal link, §4 and §6 state covariances only at αμ = 1/d, on finite tori and on the fixtures. |
| C N4 not fixed | A consequence is listed per candidate in §4; candidates without one cannot reach NATIVE-SELECTOR. |
| D NS-4 scale and locality | Lift map fixed as the family ℓ_s; N3 defined as a ratio to the lifted product-Haar variance, SCALE-FREE by rule otherwise; site-local saturation added as NS-4's first step with OBSTRUCTED possible. |
| E N1 and posited access | §3 "Posited access and N1": P3, E-iso and H-FLOOR (i), (ii) only as named conditions; headline wording fixed in §8. |
| F SCALE-FREE | Own per-candidate class and headline in §8. |
| G c > 0 | Vacuum member defined as c·g_J⁻¹ with c > 0; CT-κ0 reads accordingly. |
| H vacuum dependence | §1.3, the S2 cell and the corollary paragraph restated: J_F and relative phase come from (F, ω) and Proposition 7 for every stationary law; the vacuum adds the pure member and its scale. |
| n1 | Theorem W summary gives odd prime q, R-W identification and quantum-state images of ancilla laws. |
| n2 | P2-MIN conditions add full translation invariance and odd prime q for the finite-q NC companion. |
| n3 | F2 degenerate case is A = aI. |

Revision 2 (`a5ae9ba9`) review:

| Finding | Disposition |
| --- | --- |
| R-a H-SAT mechanism clause | Option (ii): the clause admitting an H-SAT mechanism during execution is deleted; §4 "Anticipated headlines" and §8 state that within the listed candidates the possible headlines are VOID, OBSTRUCTED, REPRESENTABLE-ONLY and INCONCLUSIVE, and that NATIVE-SELECTOR and SCALE-FREE would need an H-SAT mechanism outside scope. |
| R-b informative content | §8 floor sub-verdict (f1)–(f3) per candidate, separate from N2, with N4 consequences attached and carried into the headline; the Goal link's "decides" wording restated before any result. |
| Nit ℓ_s | Centring convention x − (q − 1)/2 fixed for every q, q = 2 included; lifted law stated discrete with variance s²(q² − 1)/12; the area-to-κ/2 factor is stated as not fixed natively, so N3 is SCALE-FREE by rule and the ratio is reported up to that factor. |
| Nit Goal link | "off the null sector" added. |
