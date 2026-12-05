# G3-A, A1(i)–(iv): what physical energy must be (#873)

**Status.** A1 result draft, rev1 (answers the independent review of rev0 at `4ce9e2df`: REVISE, B1–B5, N1–N7). WIP / UNVERIFIED, for re-review. Paper-only: source reading and derivation on paper. No computation, no Lean, no manuscript change. A1 outcome: **all of E-a to E-g stay mandatory.**
- Forced by observation at finite precision: E-b, E-d and E-e; E-g in its interface form ΔE = h·Δν (B1).
- Needed by stated results that are conditional: E-b, E-d and E-e (GR:58); exact global conservation, which is E-c on the whole torus (GR:58, :70).
- Neither: E-a and E-f.
- Open: whether E-c's lattice local form is needed.
- All three stay mandatory under PLAN §4.1 unless the owner decides otherwise.

A1(ii)'s work channel is DEPENDS (#1781/#1778).

**Goal link (§A.47).** #873 (High, owner), G3-A: fixes which criteria a physical energy must meet before A2 and A3 judge candidates. It does not choose an energy, a zero or a coupling.

**Base.** `main` at `63a7fc6320259a74d290446ee329805c30d468a2` (= D). "PLAN" and "STAGE0" are `verification/programmes/gravity/g3-abc-873-20261205/PLAN.md` and `STAGE0.md` at `024296504f8f215fe6601f336e1fd242719eb714`. Other paths are in full from the repository root.

"Needed by a conditional result" cites that result as a *consumer* of the property. Its hypotheses are not inputs here: H-count, H-slope, the horizon first law (PLAN §3 items 2 and 7), and, for the continuum consumers `verification/programmes/gravity/drafts/g3-coupling-feasibility-20261118/G3-COUPLING-FEASIBILITY.md` (G3-CF below) and `papers/GR.md:354`, Einstein's equations and a supplied continuum stress tensor (PLAN §3 items 1 and 6).

***

## A1(i) Fundamental: which properties are forced or needed

| Criterion | Forced by observation | Needed by a stated OI result | A1 outcome |
| --- | --- | --- | --- |
| E-a native | No. Observation cannot tell a native energy from a supplied one | No established result. OI's research target requires it (`AGENTS.md:63-68`, a hypothesis, not a result). G3-CF:49 asks for a source "from the same fixed (S, φ)" | Neither. Mandatory (§4.1). Dropping it makes G3's question vacuous |
| E-b real | Yes. Calibrated work-to-heat comparisons are real, ordered readings: Joule, as recorded at `verification/programmes/substratum/q2r-energy-transfer-1049-20261201/RESULT.md:15` | Yes, conditional: β = s′(E) (`papers/GR.md:58`, `:70`). A ℤ/q quantity gives no ordering, β or real flux (`verification/programmes/gravity/energy-inv-873-20261130/VERDICT-S5.md:96-97`) | Forced, and needed (conditional). Mandatory |
| E-c local balance | Regional balance only, at finite precision: Joule accounts for source, receiver and losses across a cut (same RESULT.md:15). The lattice local form is not forced | Exact global conservation, which is E-c at V = the whole torus, is needed by the conserved shell (`papers/GR.md:58`, `:70`; conditional). G3-CF:20-22 needs continuum conservation of *supplied* tensors, which coarse-grained approximate balance might give. Whether any result needs the lattice local form is open | Global part needed (conditional). Local form open. Mandatory |
| E-d configuration dependence | Yes, for inertial mass: preparations of the same constituents differ in mass (mass defect, G3-CF:41; Rainville et al., `verification/programmes/gravity/g3-scope-873-20261130/EVIDENCE.md:200`) | Yes, conditional: GR:58 needs e_i to vary with i. GRAV-PHYS's C-REL is a criterion that agrees, not a result (`verification/programmes/gravity/grav-phys-873-20261130/PLAN.md:248`) | Forced (inertial), and needed (conditional). Mandatory |
| E-e composition | Yes, up to interaction energy: composite = parts + binding (G3-CF:41) | Yes, conditional: E_H = E − e_i "if the boundary interaction is negligible at the shell scale" (GR:58) | Forced, and needed (conditional). Mandatory. The c·\|∂A∩∂B\| form holds automatically for finite-range densities (`verification/programmes/gravity/energy-inv-873-20261130/PLAN.md:70`), so it does not discriminate |
| E-f uniqueness | No. Observation shows further additive conserved charges besides energy, such as electric charge and baryon number [external, standard physics; not recorded on `main`] | No established result. SM's shell-sampling candidate needs it: further invariants defeat full-shell sampling (`papers/SM.md:294`, `:811`, a candidate). GR:58 posits uniform counting on one shell and does not derive it | Neither. Mandatory (§4.1). Failure is a selection problem, not an absence of energy. It caps the label at PARTIAL-E, with E-f named |
| E-g correspondence | Yes, in interface form at finite precision: transition energies and frequencies are related by one universal constant, ΔE = h·Δν [external, standard physics; not recorded on `main`]. Rainville et al. (EVIDENCE.md:200, which records only the citation) is an example of such a comparison. That paper was not read for this note, and the independent review supplied the description of its method: a Penning-trap mass difference times c² against a γ-ray energy obtained from its wavelength through h. STAGE0 §5's lattice-mode form is not forced | None found, on a search of `papers/` and the FULL book. GR:70 and :74 *derive* E_n = ħω_n + E_0, conditionally, from the identification of shell and detector transitions. That identification is their input, not E-g. GR:78 states the form `H_phys = a_* Ω_eff`; GR:108 consumes the derived calibration | Forced (interface form). Mandatory. Under STAGE0 §5's map no configuration function meets it in C-LIN, C-RND or C-Q2R. A1 does not relax it |

**Gem-mode check (§A.31) on the favourable readings.**
- "E-c is forced" fails: observation forces regional balance only.
- "E-f is forced by thermal equilibrium" fails: GR:58 posits the shell measure rather than using uniqueness.
- "E-g is needed by GR's calibration" fails (B2): GR derives the correspondence conditionally; it does not consume it.

Lower boundedness is not among E-a to E-g. It is the positive-definiteness that SM:811's energy fails on the full space (`verification/programmes/substratum/hzm-energy-sourcing-20261126/REPORT-r3.md:52`). A1 adds no criterion.

## A1(ii) Measured: what an embedded observer's energy measurement reads

1. **Transition data read differences.** Take a continuous emergent U(t) = e^{-iHt} with non-degenerate eigenvalues and non-vanishing configuration-basis overlaps (positive weights in the kernel statement). Its transition probabilities determine the Bohr-frequency set {E_a − E_b} (`papers/GR.md:168`; `gaps_determined`, `verification/lean-mathlib/OIBridge/BohrFrequency.lean:146`). They determine no eigenvalue (`papers/GR.md:136`; `shift_modsq`, `BohrFrequency.lean:235`). Converting frequency to energy needs the action scale, which transition data do not fix (`papers/GR.md:172`). The continuous form is conditional on an interpolation choice (`papers/Main.md:276`). In C-EMG the data are eigenphase differences mod 2π (PLAN:108).
2. **Rate ratios (conditional, not load-bearing here).** Under GR's shell conditions, ln(P_ij/P_ji) = −β_E(e_j − e_i) + … (`papers/GR.md:70`). This too is a difference, with β unknown.
3. **The read generator is an interface image.** Under Main:348's conditions (the specified interpolation, a product preparation, t ≪ τ_B), the visible generator is H_eff = H_V + Tr_H[V_int ρ_H], dressed by the hidden state. It is exactly Hamiltonian at t = 0 (`papers/Main.md:348`).
4. **Energy as transferred work is not established on `main`.** Q2R-ENERGY-TRANSFER stopped at source admission. Units, sign and the conversion κ are unevaluated (`verification/programmes/substratum/q2r-energy-transfer-1049-20261201/RESULT.md:3`, `:17`, `:23-29`). The #1112 results (#1781, #1778) are not on `main`: **DEPENDS**, and the work channel stops there.

**A1 outcome.** Measurement on `main` reads differences of an interface image in frequency units, with a_* and the zero free. This confirms the difference form of E-g and E-d, and supports no absolute value.

**BORDERLINE [W, elementary].** U_φ's own spectrum carries only cycle-type data, since its characteristic polynomial is Π_cycles(x^p − 1). A target with non-orbit configuration content would therefore need another map, which is NEEDS-PREMISE under STAGE0 §5, or the visible evolution, where STAGE0 §5 makes E-g non-discriminating. K-TRIV rejects orbit functions as candidates; it does not rule on the target. This elaborates STAGE0 §5 and `papers/GR.md:84`.

## A1(iii) Conserved: exact, or only the interface image?

- **Observation.** Observation forces conservation of measured transfers to the precision of their calibration (Joule, RESULT.md:15 as above). Finite precision cannot force exactness of the fundamental quantity [W].
- **Interface image.** Under Main:348's conditions, the visible generator of a subsystem gains dissipative terms at second order, so the interface image of a subsystem is not exactly conserved there. Observed subsystem balance is accounted for by exchange with the rest of the total.
- **Stated results that need exact conservation.** GR restricts to "a conserved energy shell" and counts φ-transitions inside it, N_ij = N_ji (`papers/GR.md:58`, `:70`; status list `:88`). Both are conditional. This is exact global conservation. G3-CF:20-22 needs exactly conserved continuum tensors, which are supplied; it does not show that the substratum quantity must be exactly conserved.
- **Source of exactness.** Exactness cannot come from time-translation Noether. No generator is exhibited (Main:276), and a fixed-step discrete Lagrangian gives no exact energy law (`verification/programmes/substratum/nl-energy-1049-20261201/NE-PAPER-RESULT.md:35-37`). It can come from an identity, as in Q2R (same file, `:49-55`).
- **E-c and A2(ii).** E-c at V = the whole torus forces exact global conservation (PLAN:197). A2(ii)'s approximate form is a separately labelled relaxation on C-RND only.

**A1 outcome.** Observation forces approximate conservation of interface images. Exact global conservation of the fundamental quantity is needed by stated, conditional results, so it stays mandatory through E-c. Not established: whether a fundamental quantity that is only approximately conserved, with controlled error, would preserve GR:70's identity. No error analysis exists on `main`.

## A1(iv) Zero point (K-C2)

- **Ordinary measurements.** In the finite spectral model, a uniform shift of the emergent spectrum multiplies U(t) by a global phase and leaves every fixed-basis transition probability |U_ij(t)|² unchanged (`shift_modsq`, `BohrFrequency.lean:235`; `papers/GR.md:136`, `:581`). For discrete eigenphases, e^{iθ₀}U leaves |U_ij|² unchanged. K-C2 holds at that scope.
- **Substratum side (K-C1).**
  - Any native additive conserved E has the freedom E → μE + λN (λN: `verification/programmes/gravity/g3-scope-873-20261130/REPORT.md:211-215`; μ: GRAV-PHYS's C-ZERO, `verification/programmes/gravity/grav-phys-873-20261130/PLAN.md:245`).
  - No tested principle selects λ (`verification/programmes/gravity/grav-phys-873-20261130/VERDICT-S5.md:54`).
  - A1's own claim, after a search of `papers/`, `book/` and `verification/programmes/gravity/` for λN together with E_0, global phase or uniform shift: no record on `main` maps λN to the emergent uniform shift E_0. REPORT.md:215 states that the covariant form of λN is not established.
- **Gravity.** The controls point the other way:
  - K-LOC: a shift confined to one region must change the response. This is a continuum-consistency control (G3-CF:43; `papers/GR.md:579`).
  - K-REL-C: configuration-dependent differences must gravitate. This is a theoretical benchmark (G3-CF:42; GRAV-PHYS PLAN:248).
  - K-BIND is observed for inertial mass only (G3-CF:41).

  None of these is a gravitational observation. Whether a *uniform* offset must be gravitationally invisible is neither forced by observation nor needed by a stated OI result. Two completions share all quantum data and differ in it (`papers/GR.md:354`); the question belongs to G3-C.

**A1 outcome.** For fixed-basis transition probabilities in the finite spectral model, zero-invariance is kernel-checked, and it stays a control (K-C2). No property that fixes or removes the zero is added to E-a to E-g. Energy is not defined so as to eliminate vacuum energy.

## Controls

| Control | Result |
| --- | --- |
| K-TRIV | Unaffected, since no criterion is dropped. Orbit functions fail E-a/E-c locality; the mod-q E fails E-b; λN and coboundaries fail E-d |
| K-A1, K-A2 | Not engaged (no candidate) |
| K-A3 | GR:70's classical rate ratio is cited, not ρ_shell = e^{-βH}. GR:84-86 is untouched |
| K-C1, K-C2, K-C3 | Stated in (iv). No selection from data that C-OFF shows to be shared |
| K-REL-C, K-BIND, K-LOC | Cited at their status: theoretical, inertial-only and continuum-consistency respectively |
| PLAN §3 | No item used as an input. GR:58, :70 and :78, G3-CF and GR:354 are cited as consumers only (see Base) |
| Premises | None adopted. No manuscript change |

## Not established, and owner items

- Each "needed" inherits its consumer's conditional status. None is an established claim (§A.46 item 1).
- E-g's interface form is forced only by standard physics not recorded on `main` (ΔE = h·Δν). Rainville et al. is cited as an example and was not read for this note. No stated OI result consumes E-g.
- Whether any result needs E-c's lattice local form, rather than global conservation or coarse-grained balance, is open.
- The work channel of (ii) waits on #1781/#1778 landing on `main`.
- **Owner (PLAN §6).** E-a and E-f are neither forced nor needed; under §4.1 they stay mandatory unless you decide otherwise. For E-f in particular, observation positively shows further additive conserved charges, so STAGE0 §5's empty admitted-charge set is stronger than observation supports.
- E-g is forced in interface form. By STAGE0 §5 it is unreachable for configuration functions in C-LIN, C-RND and C-Q2R. Correspondence is necessary evidence only: meeting it would not identify a candidate with physical energy.
- Productivity (§A.31): BORDERLINE. The cycle-type statement of (ii) is the only fact beyond restatement.
