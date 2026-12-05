# OI-QM-APPROX-2 under #1216: evidence review (rev1.1)

Base `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. Every file was read with `git show` at `D` unless an off-`main` commit is named. rev1 applies R4, R7, R8, R10 and N1, N2, N7, N9 of the plan review of rev0 (`c6549ce7`). rev1.1 re-pins AOP-INTERFACE-2 to rev2.1 and adds Decision N's primary record; nothing else changes.

## Labels

- [K] a kernel theorem on `main`, cited by identifier.
- [P-main] a paper proof in `papers/` at `D`.
- [P-rec] a preserved research record on `main`: a reviewed paper derivation, not independently verified (§A.46 item 8).
- [P-off] a record off `main`: provenance, U* if used.
- [O] standard external mathematics, for the statement named.
- [L] literature recalled and not read; supports nothing.
- [EA] exact algebra, re-derived at CK-2a. [PD] a paper derivation at execution.

## 1. Main at `D`

| Item | Location | Content used |
|---|---|---|
| Readback lemma | Main:175–176 | accessible conditional memory I(X_{<k}; X_{k+1} \| X_k) ≥ p₀δ²/ln 2 under a (C4) gap |
| Finite-horizon equivalence | Main:558–564; `finite_horizon_equivalence`, `S_imp_D` [K] | S ⇔ D ⇔ Q_fb at I-1 |
| Interface boundary remarks | Main:566, :574 | Q_fb is universal; representability does not discriminate |
| Classical-dimension obstruction | Main:570 [P-main], unboundedness imported from [55] | no fixed N reproduces one qubit's behaviour exactly |
| ε-gluing theorem | Main:576–586 | clause (1): TV ≤ K(\|O_max\|−1)/G under exact arithmetic; the finite-b law bound "remains open" (:578); composition (:584, clause (4)); capacity (:586), whose fixed-point form depends on that open bound |
| Rounding Lemma; construction; single dynamics | Main:588, :590, :592 | per-step raw bound; seeds, predecessor stack, program register |
| What gluing delivers | Main:594 | realization, not uniqueness; also realizes non-quantum finite families |
| Adaptive diamond telescoping | Main:606 | TV(P_π, P_π′) ≤ Σ_t max_a ‖I_t^a − I_t′^a‖_⋄ |
| Uniform continuum; density corollary | Main:608–612 | δ-net in diamond norm; TV ≤ Kδ + K(m−1)/G; mutual ε-density for one R at fixed ρ₀, d, m |
| Posit ledger | Main:738 | (iii) part-empirical; (iv) measure selection posited; (xv) finite capacity of the observer, stipulated; (xvi) composition, not implied by Axiom 2 |
| Definition; product model; measure | Main:42, :54, :60 | observer interface; correlated preparations admitted; measure as realization datum |
| Stated interventions; cone | Main:82 clause (4); Main:370 | read-write access, with the (iv) negative under it; coupling-graph causal cone |

## 2. Approximation records on `main` [P-rec]

**δ-conditions record** (`verification/programmes/oi-qm/approximation/delta-sourcing-o5-20261130/`, landed through PR #1664; accepted at #1216 c.7282167590).
- *Verdict D1 (RELOCATED).* I_δ is DUNH with new provenance under H-obs (G→) and (G←). On the dynamical reading it is OPEN beyond the parking capacity, and within it I_0 holds under H-perm. V_δ is DUNH with δ = 0 under ledger (iv), using only P-prod; it also consumes (iii) and (xvi).
- *Ceilings.* Every sourced theory lies inside a ceiling and fails U_δ for δ < 1/2 (N-ceil). T_dyn lies in 𝒞_diag (N-ceil-dyn). Its families are induced by Kraus products with Σ K†K = 1 followed by a partial trace (N2, N3).
- *Findings.* F3: rules (c) and (d) are not established for T_dyn. F6: uniformity of the prior is idle. Markers: parking capacity and finite capacity; rule (c) and hidden memory. §10 does not establish "a physical error model".

**Unit 2** (`.../unit2/REPORT-r3.md`).
- δ-forms in the family induced trace norm (PLAN §3); norm equivalence at fixed dimension (§1.1).
- Theorem 4 (Direction 1). Its pressure test, §3.5, states that C_δ "is not a finitely testable property" and that the exact readout and feed-forward are hidden exact inputs.
- Theorem 5 (M_H converse fails). Theorem 8 (M_C converse: m, K ≥ 2, full level set, κ = 184ε, U_κ, I_{(N_Λ+1)κ}). Propositions 9 and 11.

**Unit 3** (`.../unit3/REPORT-r3.md`): the η-model of approximate structure rules. Theorem 4η: soundness is independent of η, and coverage gains η_e, η_c, η_b, η_d and η_f terms. Theorem 8η under (Hg).

**SD-1** (`.../soundness-dimension-20261130/`): Theorem S, dist_Q(F) ≤ (12m+3)δ for δ ≤ 1/(6m+2), from V_δ and I_δ with no structure rule. A paper proof with model review, conditional on N1 and Sion's theorem.

**Uniform-norm control; UN-1** (`.../uniform-norm-control-20261126/`, `.../un1-identity-partner-20261127/`): the converse under M_C reduces to the identity partner; an idle step is a candidate premise, not adopted.

**cenv-screen** (`verification/programmes/oi-qm/reconstruction/cenv-screen-20261127/PRESERVATION.md`, D1 R3): the native rule conserves the entropy density of translation-invariant laws and does not lower it in weak limits (Q-ENT).

## 3. Sibling plans (off `main`)

- **BRIDGE-2 rev2.1, `65cda9e5`** (`verification/programmes/oi-qm/reconstruction/bridge2-1211-20261130/PLAN.md`, §1–§2). Its I-2 cites this plan's §1 and re-pins after rev1. Its §2 categories (E, E-PUB, H, IQ, U, U*, REPRESENTED-ONLY, OPEN), its physical support scale (SUPPORTED, PARTIAL, ABSENT-AT-BOUND, UNDETERMINED) and its import test (vocabulary guard; I-1 to I-6) are adopted by reference. C-4: the gluing realization is REPRESENTED-ONLY for T-* links.
- **AOP-INTERFACE-2 rev2.1, `9ed62212`, accepted** (`.../aop-interface-2-914-20261130/PLAN.md`; IM-ORB unchanged from rev2 at `6d733e56`).
  - IM-ORB fixes the admissible G_avail: (a) the stated-access group; (b) the control premises of #914 rows 6, 8 and 9; (c) MM-4, for Σ_MM only.
  - Under stated access the ceilings place every operation in the monomial class.
  - IM-FIN takes finite capacity, finite reach and read resolution, with a rate prediction. IM-REC takes retention as an availability condition.
  - Hence HR-RES is dropped and HR-REC is narrowed.

## 4. Inputs off `main`

| Record | Commit | Standing | Content relevant here |
|---|---|---|---|
| COMP-2 r1 (#1220) | `1306366a` | WIP / UNVERIFIED | AW-COMP2-1: R_q's non-affine bit rests on unit read resolution and single-site encoding (now IM-FIN's concern) |
| AOP-KIN r1 (#914) | `442fca84` | accepted, #914 c.7284442008; FP-4 not adopted | FP-4 NOT-INDEPENDENT, ABSENT-AT-BOUND; marker: no record on `main` excludes a restricted effect set |
| MIX-PHYS r1.2 (#914) | `13929ede` | accepted and closed, #914 c.7284538982: "No further diffusivity investigation is authorized." | NC-A, NC-A′, NC-B/C-mix, NC-D1/2 defined; NC-A rejected under the external reading by (xvi), PENDING Layer-0 under the internal reading |
| BSM-2 rev2 (#1059) | `0ff05200` | accepted at #1059 c.7283687083 (cited from the plan review; #1059 not read here) | NC-A: additive i.i.d. site noise on the current slice, single-site law not a point mass, tending to δ₀; NC-A′ the same on the previous slice or both. G-1 PROVISIONAL; physical ABSENT overall. Stat(ε) = {Haar} is stationary and asymptotic, and not consumed |
| RECFORM-2 rev1 (#914) | `6796a9c3` | accepted INCONCLUSIVE, #914 c.7279706105 | H-PH as low-entropy start; record budget P1 (readiness at most D_0 = 2\|W\|(1 − h(p))); support mathematical CONSISTENT-ONLY, physical F-1 and F-3 PROVISIONAL, empirical OPEN; relocation class, nothing sourced |

**Owner records used as provenance.** #914 c.7280802292, CAP-PHYS: "A finite observer capacity does not necessarily imply a finite underlying state space." Decision N on E3: primary record #1245 c.7276768866, owner-quoted at #914 c.7279708462 ("E3 remains a named, unjustified posit, not an established consequence of OI ... Any existing result dependent on E3 remains conditional on it."); restated at #914 c.7278145390 ("No count, entropy or admissibility reading is privileged."). #945 (F945-R note r1) and #1307 are named in the plan review as the owners of the finite-register arithmetic; they were not read here.

## 5. Plan-time readings, re-derived at CK-2a

- **P-dyn [EA].** Run φ and φ′ from one initial configuration under the same protocol choices. They agree until the first tick at which the configuration lies in D. A union bound over K ticks gives TV ≤ K·η. No invariance is needed. On a point mass in D, η = 1 and TV = 1 is attained (K-BIJ′).
- **P-prior [EA].** The record law is a fixed Markov kernel applied to the prior, so TV ≤ η.
- **K-GPT [EA].** With E_xy the correlators, |E_xy − E′_xy| ≤ 2 TV_xy, so |S − S′| ≤ 8 max_xy TV_xy. With S ≥ 4 − 8ε for the realization and S′ ≤ 2√2 for every quantum law, max_xy TV_xy ≥ (4 − 2√2)/8 − ε.
- **K-NET [EA].** Take an ε-net {r_i} of the Bloch sphere, of O(ε⁻²) points. A pure state r maps to its nearest r_i, and a mixed state to the corresponding mixture of net states. Responses are ξ_E(i) = tr(ρ_i E). For every effect E, |tr(ρE) − tr(ρ′E)| ≤ ½‖ρ − ρ′‖₁ = ½|r − r_i| on each pure component, and convexity extends this to mixtures. The scope is single-shot prepare and measure, in trace distance.
- **Plan-time negative under (a) [EA from P-rec].** From N-ceil-dyn, N3 and unit 2 Theorem 8; conditional on structure rules for T_R.
- **Q-ENT [L].** Aharonov, Ben-Or, Impagliazzo and Nisan (1996): noisy reversible computation without fresh low-entropy bits loses information after logarithmic depth. Recalled, not read; to be confirmed first-hand before any use.

## 6. What could not be determined

- The current standing of #945 and #1307, and the content of #1059 c.7283687083 (outside the Issues read).
- Execution states of AOP-INTERFACE-2 and RECFORM-2 beyond the commits named.
- Whether T_R satisfies unit 2's structure rules under (b) or (c). This is open (δ-record F3) and is carried as a condition.
