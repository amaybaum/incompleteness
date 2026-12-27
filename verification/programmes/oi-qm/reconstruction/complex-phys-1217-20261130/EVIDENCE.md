# COMPLEX-PHYS under #1217: evidence (plan rev2)

This is the reading record for PLAN.md. Nothing here is a result of this unit. `Main:n` and `SM:n` are lines at `D` = `dac20314b45e5470e736f2ffa21fc9207cc31bb3`.

## 0. Pins

| Input | Pin | Standing |
|---|---|---|
| `main` | `D` = `dac20314` | drafting snapshot |
| AOP-KIN report r1 | `442fca84dbba22b142744d4e9301a6b4c3053b93` on `research/aop-kin-914-20261130` (PR #1678); its PLAN.md blob `7ddbfc4df9c381b1813ef8085d74c2e804d2e200` equals the blob at `44070291` | model-written; accepted by the owner at this commit (#914 c.7284442008); not independently verified (§A.46); off `main` |
| A5-PHYS report rev1.1 | `5990f8fa27616e2d2675bfdc1553d502354bcbe7` on `research/a5-phys-1049-20261130` | model-written; accepted by the owner at this commit (#1049 c.7283686419); not independently verified (§A.46); off `main` |
| Authorization | #914 comment 7284869131, 2026-11-30T16:33:47Z, account `amaybaum` | planning only |
| Owner scope text | #914 comment 7285179493, 2026-11-30T16:45:27Z, account `amaybaum` | scope |

## 1. Records on `main` used

**COMPLEX-CARRIER-1** (`verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/`; REPORT-r2.md authoritative, with PRESERVATION.md). These are paper derivations, model-reviewed and partially verified. All are conditional on LIN and LIFT, and concern the observer-level real lift only.
- **Lemma 0.** F preserves ω and E, and E(x, y) = ω(Dx, y) with D = (F − F⁻¹)/2. So E is fixed by (F, ω).
- **Theorem 1 (T).** A complex structure commuting with F and tamed by ω exists iff E is positive definite (spec A ⊂ (−2, 2)). It is then unique: J_F = D(−D²)^(−1/2).
  - Cubic commutation and compatibility follow.
  - Dropping F-commutation or taming gives counterexamples (§2.3), including the untamed J_F(1 − 2P_θ) and the ultralocal quarter turn.
- **§2.3.** Every conserved symplectic form whose matched energy is positive definite selects J_F. For B indefinite within a degenerate eigenspace, the tamed commuting structures form a family, and E_B is then indefinite.
- **Theorem 1Z (Z).**
  - A bounded J exists iff abs(αμ) < 1/d, and it is then J_F exactly.
  - A closed densely defined J exists iff abs(αμ) ≤ 1/d, and it is unique up to restriction of J_F.
- **Proposition 2.** Site-locality, F-commutation and cubic-equivariant taming never hold together. J_F has infinite range.
- **Proposition 3 (T, αμ = 1/d).** No tamed commuting J exists on V_null, which is V_0, plus V_π for even L. The null sector carries a real O(6), not U(6).
- **Propositions 4–5.**
  - Stationarity confines states on V_null to the static isotropic subspace L_0; this needs b_A1 = 0.
  - The drift coordinate w of the parabolic block grows linearly under F.
  - Exclusion of the null sector needs H-ZM, which is not supplied on `main`. H-ZM states that the static zero modes are gauge: the E-null static subspace (the constant mode, and for even L the staggered mode) is quotiented.
- **Proposition 6 (Z).** No normalizable null modes exist. J_F is closed and unbounded on l², and bounded on the one-particle space K ≠ l² (named H-top).
- **§6.** J is sourced conditionally. Its identification with SM's carrier needs the bridge premise H-PF, and the interacting case is H-PF-int. Audit classification: C, Layer 0, emergent.
- **Owner restriction.** #1169 comment 7187418279 (2026-11-26T09:05Z), quoted in PRESERVATION.md: "Do not promote the conditional sourcing of complex structure into an unconditional derivation from the fundamental substratum."

**HZM-ENERGY-SOURCING, unit C** (`verification/programmes/substratum/hzm-energy-sourcing-20261126/`; REPORT-r3.md authoritative, with PRESERVATION.md). For both static modes, H-ZM is unsourced within the searched scope except through the open SM:232 bridge. For the constant mode it is conditionally sourced. Used only for Q-NULL and K-IMP.

**F-SLICE-HZM** (`verification/programmes/substratum/f-slice-hzm-20261126/`; REPORT-r5 and PRESERVATION.md).
- The outcome is R2: a conditional route, on T at the massless point, for Theorem 5's consumers that does not use H-ZM's unobservability claim. It rests on the candidate premises N-1, N-2, N-8 and N-9.
- The R3 obstructions are retained, R1 is not claimed, and H-ZM is not removed (owner, #1169 comment 7202075726, item 4).

**Manuscripts at `D`.**
- **SM:224.** The form x_i(t+1) = α Σ_{j∼i} x_j(t) − x_i(t−1), at the symbolic level or at an observer-level linear lift. The normalization of α is not fixed.
- **SM:232.** α = 1/d belongs to the observer level. The map φ → L_obs → Δ_g is not proved.
- **SM:240.** A5 is a restriction on the selected lattice model, not a consequence of centre independence.
- **SM:294.** Way out (i): nonlinearity from rounding, which gives the rounded rule.
- **SM:296.** The exact rule F(u, v) = (v, Av − u) conserves E(u, v) = u·u + v·v − u·Av, and the families Q_B and P_C.
- **SM:340, :342.** Theorem 5, the condensate stabilizer in U(6), and its proof step "the unbroken subgroup … is its unitary stabilizer".
- **SM:362, :505.** V_phys ≅ V_link ⊗ C^m (SM:362). The bijection-level carrier is "equipped after-the-fact" with C^6 (SM:505; out of scope).
- **SM:809.** The gauge-measure pushforward is "under-determined at several enumerable joints (the real-to-complex step, the unitarization prescription)".
- **SM:811.** The U(1) reading: a site-independent condensate gives a real positive loop product, and so a zero Berry phase. Any variation would come from the map into H_obs, "where the construction is presently undefined".
- **Main:364, :574, :738.** Complex matrix kinematics is taken as given, and its derivation from operational premises is open (Main:364, :574). Main:738 is the posit ledger, with item (vii) A5.

## 2. Off-`main` inputs

**AOP-KIN r1** (accepted revision). Reused, not re-scored:
- **Scheme:** PLAN §2 (levels Λ-F, Λ-C, Λ-L, Λ-S; O-4, `permTheory` without a quarter phase), §4 (Q0–Q5, I-1 to I-6, the SEL vocabulary), §5 (control format) and §6 (first-match form).
- **PK-LOC (§3.2):** Q1 INDEPENDENT; KF-T and KF-C SEL-W excluding real QM, with classical and boxworld remaining; Q3 PARTIAL; Q3e OBSERVED relative to the Hilbert-space class (E-NET); Q4 OPEN.
- **PK-CONT (§3.1):** Q2 VOID (K-BALL); Q3 PARTIAL (continuity SUPPORTED, transitivity PARTIAL); Q4 NOT-SUPPLIED for the present access, OPEN at Λ-C. Its control cells for real, complex and quaternionic are SAT.
- **PK-ENT (§3.3):** KF-C SEL-W excluding classical and boxworld; real QM remains.
- **PK-SYM (§3.5):** Λ-L only and REPRESENTED-ONLY; Q1 INDEPENDENT; Q3 PARTIAL (no physical support named for positivity of the energy); Q3e OPEN; Q4 REC-UNVERIFIED; not promoted.
- **Σ_MM (§4, §5):** SEL-Q on KF-C, KF-T, KF-R and KF-D at Λ-C, modulo {FP-4}. This is B0.
- **Co-premises:** the scores of FP-1 to FP-5 and CP-SUBS (§3.8). X-HOI is flagged I-1 for its Sorkin motivation.
- **Controls reused in K-IMP:** X-TGT and J-MIX (§2).
- **E-NET (§6) and lead L3 (§11):** L3 states that observability of energy gives complex QT; it was not scored.
- **Lesson DV-0:** two control cells supplied from memory failed. PLAN §7 therefore requires exact algebra or confirmed sources.

**A5-PHYS rev1.1** (accepted revision). Its first match is D1, INCONCLUSIVE.
- Fundamental linearity: not supported.
- Effective linearity (O-law): automatic.
- Approximate linearity (O-lift): supported by observation. At d = 3, under its bridge rule, it is delivered only by R_q about c = q/2, whose leading-order lift is the wave equation with α = 1/3 and speed 1/√3 (§5.4). This carries the MS3 provenance flag.
- Scalar-coupled linear and affine members fail M-8 under H-bridge (§5.1), recorded as marker AW-A5PHYS-1.
- N-c: no six-link rounded rule is stated.

## 3. Baseline for the productivity test

These are already established, scored or observed at drafting, so restating them is a non-gem:
1. The availability and uniqueness of J_F at Λ-L on T and Z, its nonlocality, and its failure on V_null (COMPLEX-CARRIER-1).
2. H-ZM is unsourced within the searched scope; F-SLICE's R2 is conditional.
3. PK-LOC excludes real QM; PK-CONT and PK-ENT do not; PK-SYM is Λ-L only (AOP-KIN).
4. B0: Masanes–Müller selects complex QT at Λ-C, modulo FP-4.
5. BMU: energy observability, with three postulates, gives complex QT. This is a statement only; it has not been scored.
6. The drafting observations of §5.

## 4. Literature (bound)

[R]: confirmed against the arXiv record in AOP-KIN r1 §1; the statement used is re-confirmed. [O]: cited from memory, to be confirmed against the text before use, and otherwise unused.

| Source | Use | Mark |
|---|---|---|
| Barnum, Müller, Ududec, arXiv:1403.4147; NJP 16, 123029 | CX-EOBS; the three postulates as co-premises; whether classical theory survives | [R] |
| Baez, arXiv:1101.5690 | three-fold way; comparison class | [R] |
| Hardy, Wootters, arXiv:1005.4870 | K-RLOC | [R] |
| Barrett, quant-ph/0508211; Hardy, quant-ph/0101012 | PK-LOC and FP-3 motivation | [R] |
| Masanes, Müller, arXiv:1004.1483 | B0 | [R] |
| Renou et al., arXiv:2101.10873; Chen et al., arXiv:2103.08123; Li et al., arXiv:2111.15128 | E-NET | [R] |
| Garner, Müller, Dahlsten, arXiv:1412.7112 | real d = 2 allowed under relativity of simultaneity (context for CX-PHASE) | [R] |
| Sorkin, gr-qc/9401003 | X-HOI comparison for BMU's interference postulate | [R] |
| Alfsen, Shultz, *Geometry of State Spaces of Operator Algebras* (2003), dynamical correspondence | CX-EOBS algebraic form | [O] |
| Ashtekar, Magnon, Proc. R. Soc. A 346, 375 (1975) | CX-OSC: complex structure from positive energy | [O] |
| Stueckelberg, Helv. Phys. Acta 33, 727 (1960) | real QT and a central J | [O] (unconfirmed in AOP-KIN DV-4) |
| Barnum, Graydon, Wilce, "Composites and categories of Euclidean Jordan algebras", arXiv:1606.09331 | quaternionic composites (CX-COMP H cell) | [O] |
| Adler, *Quaternionic Quantum Mechanics and Quantum Fields* (1995) | quaternionic dynamics (K-QUAT context) | [O] |
| Peres, Phys. Rev. Lett. 42, 683 (1979) | proposed test of commuting phase shifts, complex versus quaternionic (CX-PHASE Q3e) | [O] |
| Kaiser, George, Werner, Phys. Rev. A 29, 2276 (1984) | neutron-interferometric test of that proposal (CX-PHASE Q3e) | [O] |

## 5. Drafting observations (reading and hand algebra; not results of the unit)

- **Q-NULL is forced by observation.** Any lift reproducing M-8 is massless, a(0) = 2, the parabolic point at which COMPLEX-CARRIER-1 Proposition 3 places the null-sector obstruction on T. R_q (α = 1/3 at d = 3; A5-PHYS §5.4) is an instance. Q-NULL is therefore not a boundary case.
- **The commutant of F.** On one elliptic frequency eigenspace W ⊗ R², with W the A-eigenspace of real dimension m, the commutant of F = I_W ⊗ f_θ is End(W) ⊗ span{1, f_θ} = M_m(C). J_F = I_W ⊗ j is central in it, so clauses on (F, ω, E) cannot separate descriptions (PLAN §2).
- **No quaternionic structure with I tamed.** If (I, J, K) commutes with F and I is tamed, then I = J_F by Theorem 1. J_F is central in the commutant, so J_F J = J J_F, while the quaternion relations need J I = −I J. Hence J_F J = 0, which is impossible for invertible J.
- **When a right-H structure exists.** A unital copy of H in M_m(C) exists iff m = 2n is even. With six components and M = I_6, m = 6 × (spatial multiplicity), which is even. The H-linear unitaries form Sp(n). The ones that also commute with the central J_F, which is what G_H requires, form a group ≅ U(n), not Sp(n).
- **The K-OSC example (m = 2, n = 1).** Take ε = [[0, −1], [1, 0]], I = diag(1, −1) ⊗ j, J = ε ⊗ 1 and K = I·J = −σ_x ⊗ j.
  - Then K² = −1 and J·I = −K.
  - The elements of G_C commuting with I, J and K are x + y J_F, so G_H ≅ U(1). G_R ≅ O(2) and G_C ≅ U(2) differ from it.
- **CX-OSC.** On T at αμ = 1/d, E is only semidefinite and the drift mode grows, so CX-OSC is INAPPLICABLE there. Its single clause is a property of (F, ω, E), so by K-OSC (c) it is SEL-NONE wherever it applies.
- **No selection at Λ-F.** No continuous phase structure exists at Λ-F (AOP-KIN K-POLY; O-4). A selection of complex structure can only be stated at Λ-C, Λ-L or Λ-S.

## 6. §A.42 item 8 trace (planned; carried and re-run in the REPORT before landing)

| Reference | Use | Class |
|---|---|---|
| #914 c.7284869131, c.7285179493, c.7278823197 | authorization; scope; method | provenance |
| #914 c.7284442008; #1049 c.7283686419 | owner acceptance of the AOP-KIN and A5-PHYS revisions used | provenance |
| #1217 body and #1211 NQ1, as quoted in the Goal link | goal | provenance |
| AOP-KIN r1 at `442fca84`, PLAN blob `7ddbfc4d` (PR #1678) | reused scheme and cells; B0 | support off `main`, a gap. It closes when the accepted revision lands on `main` no later than this REPORT, or by narrowing the cells that use it. Until then the reused cells are inputs at their accepted, unverified status |
| A5-PHYS rev1.1 at `5990f8fa` | PLAN §3 | support off `main`, a gap, closed in the same way |
| COMPLEX-CARRIER-1 REPORT-r2 and PRESERVATION.md; #1169 c.7187418279 | Q-AV, Q-NULL, K-OSC, K-NULL; the owner's restriction | support on `main`; partially verified, model-reviewed |
| Unit C REPORT-r3 and PRESERVATION.md; F-SLICE-HZM REPORT-r5 and PRESERVATION.md | H-ZM status | support on `main`, at their stated status |
| Main and SM lines at `D` | inputs | support on `main` |
| External literature (§4) | Q1–Q3e; cells | external published support, confirmed before use |
