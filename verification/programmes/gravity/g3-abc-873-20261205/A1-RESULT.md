# G3-A, A1(i)–(iv): what physical energy must be (#873)

**Status.** A1 result draft, WIP / UNVERIFIED, for one independent non-author review. Paper-only: source reading and derivation on paper, no computation, no Lean, no manuscript change. A1 outcome: **all of E-a to E-g stay mandatory.** E-b, E-d and E-e are forced by observation and needed by stated OI results; E-c, E-g and exact conservation are needed by stated OI results that are conditional; E-a and E-f are neither, and stay mandatory under PLAN §4.1 unless the owner decides otherwise. A1(ii) is partly DEPENDS (#1781/#1778).

**Goal link (§A.47).** #873 (High, owner), G3-A: fixes which criteria a physical energy must meet before A2 and A3 judge candidates. It does not choose an energy, a zero or a coupling.

**Base.** `main` at `63a7fc63` (= D; PLAN and STAGE0 at `02429650`). Paths are under `verification/programmes/` unless they start with `papers/`, `verification/` or `AGENTS.md`. "Needed by a conditional result" cites the result as a *consumer* of the property: its hypotheses (H-count, H-slope, the horizon first law; PLAN §3 items 2 and 7) are not used as inputs here.

***

## A1(i) Fundamental: which properties are forced or needed

| Criterion | Forced by observation | Needed by a stated OI result | A1 outcome |
| --- | --- | --- | --- |
| E-a native | No. Observation cannot tell a native energy from a supplied one | No established result. OI's research target requires it (`AGENTS.md:63-68`, a hypothesis, not a result); G3's coupling question asks for a source "from the same fixed (S, φ)" (`gravity/drafts/g3-coupling-feasibility-20261118/G3-COUPLING-FEASIBILITY.md:47-49`; `papers/GR.md:354`) | Neither. Mandatory (§4.1). Dropping it makes G3's question vacuous |
| E-b real | Yes: calibrated work-to-heat comparisons are real, ordered readings (Joule, as recorded at `substratum/q2r-energy-transfer-1049-20261201/RESULT.md:15`) | Yes, conditional: β = s′(E) in the shell marginal and rate ratio (`papers/GR.md:58`, `:70`). A ℤ/q quantity gives no ordering, β or real flux (`gravity/energy-inv-873-20261130/VERDICT-S5.md:96-97`) | Forced and needed. Mandatory |
| E-c local balance | Only regional balance at experimental precision: Joule accounts source, receiver and losses across a cut (`…/q2r-energy-transfer…/RESULT.md:15`). The exact or boundary-bounded lattice form is not forced | Yes, conditional: the offset cancellation needs complete conserved tensors, ∇·ΔT = 0, with interface exchange carried by stress (`G3-COUPLING-FEASIBILITY.md:20-22`, `:43`, `:49`; `papers/GR.md:354`) | Needed (conditional). Mandatory |
| E-d configuration dependence | Yes: bound and unbound preparations of the same constituents differ in inertial mass (mass defect, `G3-COUPLING-FEASIBILITY.md:41`; Rainville et al., `gravity/g3-scope-873-20261130/EVIDENCE.md:200`) | Yes: `papers/GR.md:58` needs e_i varying with i; GRAV-PHYS rejects a source that is λN alone (C-REL, `gravity/grav-phys-873-20261130/PLAN.md:248`; `VERDICT-S5.md:56`, `:60`) | Forced and needed. Mandatory |
| E-e composition | Yes, up to interaction energy: composite energy is the sum of parts plus binding (`G3-COUPLING-FEASIBILITY.md:41`) | Yes, conditional: E_H = E − e_i "if the boundary interaction is negligible at the shell scale" (`papers/GR.md:58`) | Forced and needed. Mandatory. Its c·\|∂A∩∂B\| form holds automatically for finite-range densities (`gravity/energy-inv-873-20261130/PLAN.md:70`) and does not discriminate |
| E-f uniqueness | No, on the search made. Nothing on `main` records an observation that singles out one additive conserved quantity; observed physics carries other additive conserved charges, which is why §4.1 admits named charges (set empty, STAGE0 §5) | No established result. SM's shell-sampling proposal needs it: further invariants defeat full-shell sampling (`papers/SM.md:294`, `:811`, a candidate, not a result). GR:58 assumes uniform counting on one shell and does not derive it | Neither. Mandatory (§4.1). Owner safeguard: failure is a selection problem (ambiguity), not absence of energy; it caps the label at PARTIAL-E and names E-f |
| E-g correspondence | Not recorded on `main` as an observation. Its form is GR's: `H_phys = a_* Ω_eff` (`papers/GR.md:78`) | Yes, conditional: the ħ calibration equates shell energy differences with frequency differences on "the same operational transitions", giving E_n = ħω_n + E_0 (`papers/GR.md:70`, `:74`) | Needed (conditional). Mandatory. Under STAGE0 §5's map no configuration function meets it in C-LIN, C-RND, C-Q2R; A1 does not relax it |

Gem-mode check (§A.31) on the favourable readings: "E-c is forced by observation" fails (only regional balance at finite precision); "E-f is forced by thermal equilibrium" fails (GR:58 posits the shell measure; it does not need uniqueness to state it). Both are recorded as not forced. Lower boundedness (the positive-definiteness that SM:811's energy fails on the full space, `substratum/hzm-energy-sourcing-20261126/REPORT-r3.md:52`) is not among E-a to E-g; A1 adds no criterion.

## A1(ii) Measured: what an embedded observer's energy measurement reads

1. **Transition data read differences only.** With a continuous emergent U(t) = e^{-iHt}, transition probabilities determine the Bohr-frequency set {E_a − E_b} (`papers/GR.md:168`; kernel `gaps_determined`, `verification/lean-mathlib/OIBridge/BohrFrequency.lean:146`) and no eigenvalue (`papers/GR.md:136`; `shift_modsq`, `BohrFrequency.lean:235`). Converting frequency to energy needs the action scale, which no transition data fix (`papers/GR.md:172`). That continuous form is conditional on an interpolation choice (`papers/Main.md:276`); in C-EMG the data are eigenphase differences mod 2π (PLAN:108).
2. **Rate ratios read β·ΔE.** Under GR's shell conditions, ln(P_ij/P_ji) = −β_E(e_j − e_i) + … (`papers/GR.md:70`): again a difference, scaled by an unknown β.
3. **The read generator is the interface image.** The visible generator is H_eff = H_V + Tr_H[V_int ρ_H], dressed by the hidden state, and exactly Hamiltonian only at t = 0 (`papers/Main.md:348`). What is read is not the bare substratum quantity.
4. **Energy as transferred work: not established on `main`.** Q2R-ENERGY-TRANSFER stopped at source admission: no physical realization of the carrier, and units, sign and conversion κ unevaluated (`substratum/q2r-energy-transfer-1049-20261201/RESULT.md:3`, `:17`, `:23-29`). Whether an OI observer reads work at the interface (#1112's #1781/#1778) is **not on `main`: DEPENDS**, and A1(ii) stops there for the work channel.

A1 outcome: measurement on `main` reads differences of an interface image, in frequency units, with a_* and the zero free. This is what E-g compares with, so it confirms E-g's difference form and E-d; it supports no absolute value. Exposed assumption [W, elementary]: U_φ's characteristic polynomial is Π_cycles(x^p − 1), so the spectrum of the bare permutation is a function of its cycle type alone. Its frequency content is orbit data, which K-TRIV rejects as an energy. E-g's target with configuration content can therefore only be the traced visible evolution (A2(v)), not U_φ's own spectrum. Classification: BORDERLINE (it elaborates STAGE0 §5 and `papers/GR.md:84`).

## A1(iii) Conserved: exact, or only the interface image?

- **Observation** forces conservation of measured transfers to the precision of their calibration (Joule, `…/RESULT.md:15`). Finite precision cannot force exactness of the fundamental quantity [W].
- **The interface image is not exactly conserved for a subsystem** in OI anyway: the visible generator acquires dissipative terms at second order (`papers/Main.md:348`). Observed subsystem balance is accounted by exchange with the rest of the total.
- **Stated results needing exact conservation of the total:** GR's shell restricts to "a conserved energy shell" and counts φ-transitions inside it, N_ij = N_ji (`papers/GR.md:58`, `:70`; its status list, `:88`); both are conditional. The continuum offset cancellation uses exactly conserved tensors (`G3-COUPLING-FEASIBILITY.md:20-22`).
- **Native source of exactness:** not time-translation Noether. No generator is exhibited (`papers/Main.md:276`), and a fixed-step discrete Lagrangian gives no exact energy law (`substratum/nl-energy-1049-20261201/NE-PAPER-RESULT.md:35-37`). Exactness must come from an identity, as in Q2R (`NE-PAPER-RESULT.md:49-55`).
- E-c at V = the whole torus already forces exact global conservation (PLAN:197); A2(ii)'s approximate form is a separately labelled relaxation on C-RND only.

A1 outcome: observation forces approximate conservation of interface images. Exact conservation of the fundamental quantity is needed by stated, conditional results, so it stays mandatory through E-c. Not established: whether approximately conserved fundamental quantities with controlled error would preserve GR:70's rate-ratio identity. No error analysis exists on `main`. That question would be new work.

## A1(iv) Zero point (K-C2)

- **Ordinary measurements.** A uniform shift of the emergent spectrum multiplies U(t) by a global phase and leaves every |U_ij(t)|² unchanged (kernel `shift_modsq`, `BohrFrequency.lean:235`; `papers/GR.md:136`, `:581`). For discrete eigenphases, e^{iθ₀}U leaves |U_ij|² unchanged trivially. K-C2 holds at the strength of the kernel statement.
- **Substratum side (K-C1).** Any native additive conserved E carries E → μE + λN. On a fixed site set λN is a constant, so λ is invisible to the dynamics (`gravity/g3-scope-873-20261130/REPORT.md:211-215`). No tested principle selects λ (`gravity/grav-phys-873-20261130/VERDICT-S5.md:54`). That λN maps to the emergent uniform shift E_0, or enters a source as a multiple of g, is not established (`REPORT.md:215`).
- **Gravity.** Observation forces the opposite direction only: a shift confined to one region or preparation must change the response (K-LOC, `G3-COUPLING-FEASIBILITY.md:43`; `papers/GR.md:579`), and configuration-dependent differences must gravitate (K-REL-C, K-BIND; `:41-42`). Whether a *uniform* offset must be gravitationally invisible is neither forced by observation nor needed by a stated OI result. Two completions share all quantum data and differ in it (`papers/GR.md:354`); the question is G3-C's.

A1 outcome: zero-invariance of ordinary measurements is a kernel-checked fact and stays a control (K-C2). No zero-fixing or offset-removing property is added to E-a to E-g. Safeguard check: energy is not defined so as to eliminate vacuum energy.

## Controls

| Control | Result |
| --- | --- |
| K-TRIV | Unaffected: no criterion dropped. Orbit functions fail E-a/E-c locality; mod-q E fails E-b; λN and coboundaries fail E-d |
| K-A1, K-A2 | Not engaged (no candidate) |
| K-A3 | GR:70's classical rate ratio is cited, not ρ_shell = e^{-βH}; GR:84-86 untouched |
| K-C1, K-C2, K-C3 | Stated in (iv); no selection from C-OFF-shared data |
| K-REL-C, K-BIND, K-LOC | Used only as observational anchors for E-d and (iv) |
| PLAN §3 | No item used as an input; GR:58/70/78 cited as consumers only (see Base) |
| Premises | None adopted; no manuscript change |

## Not established, and owner items

- Each "needed by a stated result" inherits that result's conditional status (H-count, H-slope, horizon first law). None is an established claim (§A.46 item 1).
- The work-measurement channel of (ii) waits on #1781/#1778 landing on `main`.
- §6 owner question: E-a and E-f are neither forced nor needed. Under §4.1 they stay mandatory unless the owner decides otherwise.
- E-g is needed and, by STAGE0 §5, unreachable for configuration functions in C-LIN, C-RND and C-Q2R. A1 changes neither fact. Correspondence is necessary evidence only: meeting E-g would not identify a candidate with physical energy.
- Productivity (§A.31): BORDERLINE overall; the cycle-type observation in (ii) is the only fact beyond restatement.
