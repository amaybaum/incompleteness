# OI-QM-APPROX-2 under #1216: evidence review (rev0)

Base `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. Every file was read with `git show` at `D` unless an off-`main` commit is named.

## Labels

- [K] a kernel theorem on `main`, cited by identifier.
- [P-main] a paper proof in `papers/` at `D`.
- [P-rec] a preserved research record on `main`: a reviewed paper derivation that is not independently verified (§A.46 item 8).
- [P-off] a record off `main`: provenance, U* if used.
- [O] standard external mathematics, for the statement named.
- [L] literature recalled and not read; supports nothing.
- [EA] exact algebra to be written at execution. [PD] a paper derivation at execution.

## 1. Main at `D`

| Item | Location | Content used |
|---|---|---|
| Finite-horizon equivalence | Main:558–564; `finite_horizon_equivalence`, `S_imp_D` [K] | S ⇔ D ⇔ Q_fb at I-1 |
| Remark, the interface boundary | Main:566, :574 | Q_fb is universal, so representability does not discriminate |
| Classical-dimension obstruction | Main:570 [P-main] (the unboundedness is imported from [55]) | no fixed N reproduces even one qubit's behaviour exactly |
| ε-gluing theorem | Main:576–586 | clause (1): TV ≤ K(\|O_max\|−1)/G under exact arithmetic; the finite-b law bound "remains open"; capacity (5) |
| Rounding Lemma | Main:588 | per-step bound C_{d,R}·2^{−b} on raw digitized steps |
| Construction; single dynamics | Main:590, :592 | seeds, predecessor stack, program register |
| Remark, what gluing delivers | Main:594 | realization, not uniqueness; also realizes non-quantum finite families |
| Uniform continuum; density corollary | Main:608–612 | δ-net, TV ≤ Kδ + K(m−1)/G; mutual ε-density at fixed ρ₀, d, m |
| Posit ledger | Main:738 | (iii) part-empirical; (iv) measure selection posited; (xv) finite capacity stipulated; (xvi) composition not implied by Axiom 2 |
| Definition; product model; measure | Main:42, :54, :60 | observer interface; correlated preparations admitted; measure as realization datum |
| Stated interventions; cone | Main:82, :370 | read-write access; coupling-graph causal cone |

## 2. The δ-conditions record and related approximation records on `main`

**δ-conditions record** (`verification/programmes/oi-qm/approximation/delta-sourcing-o5-20261130/`, landed through PR #1664; accepted at #1216 comment 7282167590) [P-rec, model-reviewed]:
- **Verdict D1 (RELOCATED).**
  - I_δ: DUNH with new provenance, under H-obs (G→) and (G←). On the dynamical reading it is OPEN beyond the parking capacity, and within that capacity I_0 holds under H-perm.
  - V_δ: DUNH, δ = 0, under ledger (iv). Only P-prod is used. It also consumes (iii) and (xvi).
  - Every sourced theory lies inside a ceiling and fails U_δ for δ < 1/2 (N-ceil).
- **Findings and markers.**
  - F3: rules (c) and (d) are not established for T_dyn, because of hidden memory.
  - F6: uniformity of the prior is idle.
  - Watch markers: parking capacity and finite capacity; rule (c) and hidden memory.
- §10 lists what it does not establish, including "a physical error model".

**Unit 2** (`.../unit2/REPORT-r3.md`) [P-rec]:
- The δ-forms V, L, I, U and C are defined in the family induced trace norm (PLAN §3).
- Theorem 4: Direction 1 under M_C and M_H. Its pressure test states that C_δ "is not a finitely testable property" and that the exact Lüders readout and feed-forward are hidden exact inputs.
- Theorem 5: the converse fails under M_H.
- Theorem 8: the converse under M_C, needing m, K ≥ 2 and a full level set.
- Propositions 9 and 11: counterexamples.

**Unit 3** (`.../unit3/REPORT-r3.md`) [P-rec]:
- The η-model of approximate structure rules.
- Theorem 4η: soundness does not depend on η; coverage gains terms in η_e, η_c, η_b, η_d and η_f.
- Theorem 8η holds under (Hg).
- This is the earlier "unit B" (approximate preparation, readout and feed-forward). HR-DIST consumes it and does not redo it.

**SD-1** (`.../soundness-dimension-20261130/`) [P-rec]:
- Theorem S: dist_Q(F) ≤ (12m+3)δ for δ ≤ 1/(6m+2).
- Support: a paper proof with non-author model review, conditional on N1 and Sion's minimax theorem.
- The δ-planning record's instruction applies: conclusions through it stay conditional.

**Uniform-norm control and UN-1** (`.../uniform-norm-control-20261126/`, `.../un1-identity-partner-20261127/`) [P-rec]:
- They reduce the converse under M_C to the identity partner φ.
- An idle step (an available family near the identity) is a candidate premise and is not adopted. It is relevant to HR-DIST and HR-ACCUM as a consumed input.

## 3. Coordination records (off `main`)

- **BRIDGE-2 plan rev0, `4146c6b6`** (`verification/programmes/oi-qm/reconstruction/bridge2-1211-20261130/PLAN.md`).
  - It defines interface levels I-1, I-2 and I-3.
  - Its categories E, H, IQ and U*.
  - Control C-4: the gluing realization is REPRESENTED-ONLY.
  - Default claim level I-3 (its Q-O2).
  - This unit restates the levels and does not use the categories as support.
- **AOP-INTERFACE-2 plan rev0, `0e2cdf38`** (`.../aop-interface-2-914-20261130/PLAN.md`).
  - Mechanisms IM-COUP, IM-REC, IM-COND, IM-ORB, IM-RAND and IM-FIN.
  - IM-FIN already cites AW-COMP2-1 and finite capacity for finite access per stage.
  - IM-REC covers retention as a condition of availability.
  - Hence the deduplication rule of PLAN §3.

## 4. Inputs named by the owner (off `main`)

| Record | Commit | Standing found | Content relevant here |
|---|---|---|---|
| COMP-2 r1 (#1220) | `1306366a` | WIP / UNVERIFIED, awaiting result review | AW-COMP2-1: R_q's non-affine bit rests on (a) unit read resolution and (b) single-site encoding. At resolution coarser than the linear part, the response is affine. |
| AOP-KIN r1 (#914) | `442fca84` | accepted (#914 comment 7284442008): QM-SELECTED-MODULO {FP-4} | FP-4 NOT-INDEPENDENT and ABSENT-AT-BOUND. Marker: no record on `main` excludes a restricted effect set for an embedded observer. |
| MIX-PHYS r1.2 (#914) | `13929ede` | accepted and closed (#914 comment 7284538982); "No further diffusivity investigation is authorized." | NC-A, NC-A′, NC-B/C-mix and NC-D1/2 defined. The NC-A entry is rejected under the external reading (ledger (xvi)) and PENDING Layer-0 under the internal reading. Native diffusivity unresolved. |
| BSM-2 rev2 (#1059) | `0ff05200` | revision 2 after a delta check; no acceptance record found in #914 or #1169 | Verdict INCONCLUSIVE. NC-A and NC-A′: Stat(ε) = {Haar}, UNIVERSAL. Other classes INCONCLUSIVE. Physical support ABSENT overall. G-1 PROVISIONAL. |

## 5. Plan-time readings to be re-derived at execution

- **K-BIJ.** Under the uniform law, φ's invariance makes each tick's probability of lying in D equal to \|D\|/\|C\|. A union bound over K ticks bounds the probability that the trajectories of ψ and ψ′ differ, and with it TV.
- **K-NET.** For an ε-net {r_i} of the Bloch ball, the classical model sends each preparation to its nearest r_i and answers effect E with tr(ρ(r_i)E). The error is at most ‖ρ − ρ(r_i)‖₁ ≤ O(ε), and the number of states is O(ε⁻²).
- **Q-ENT.** [L] Noisy reversible computation without fresh low-entropy bits loses information after logarithmic depth (Aharonov, Ben-Or, Impagliazzo and Nisan, 1996). Not read; it is to be confirmed first-hand before any use.
- **Fixed-point fragility.** In a b-bit register, one high-order bit error changes an entry by O(1). The test case for HR-ACCUM is therefore not graded by the Rounding Lemma.

## 6. What could not be determined

- The current standing of #945 (not read: outside the permitted Issues).
- Whether BSM-2 rev2 has been accepted.
- The execution state of AOP-INTERFACE-2 (only its plan was read).
- BRIDGE-2's answer to its Q-O2.
