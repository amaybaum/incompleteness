# OI-QM-APPROX-2 under #1216: checkpoint CK-2a, controls and plan-time readings

**Standing: WIP / UNVERIFIED.** This is a model-written paper execution of stage CK-2a only, awaiting the independent non-author result review (PLAN §9). It contains no CK-2b to CK-4 content: no dossier is scored, no supply, stability or necessity node is run, and no label is printed. Nothing is adopted. No computation, enumeration or Lean was run.

- **Plan (CK-1).** `PLAN.md` and `EVIDENCE.md` rev1.1 at `c89853f3f5ab0b4c2f3b60a66afffe89998c9c9d` (PR #1686). Both files are unchanged at that commit (SHA-256 `9a9bdc8b…`, `1138ec9a…`).
- **Base.** `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. `Main:n` is a line of `papers/Main.md` at `D`.
- **Execution approval.** #914 c.7286622061 (posted 2026-11-30T17:38:24Z), quoting owner `amaybaum`:
  - "Confirmed. Approve execution of all six investigations at the independently accepted commits." Lane 7 is OI-QM-APPROX-2 at `c89853f3`.
  - "Accept all remaining owner-question defaults specified in the plans."
  - "APPROX-2: Use INTERFACE-2's admissible operations provisionally, then reconcile them with its accepted findings."
  - "Commit required checkpoints before proceeding to subsequent stages."
- **Writer.** Claude, as designated with the approval.
- **Labels.** As in EVIDENCE: [K], [P-main], [P-rec], [P-off], [O], [L], [EA], [PD].
- **Safeguard as applied here.** CK-2a uses only access extension (a), the stated-access group, which AOP-INTERFACE-2 rev2.1 (`9ed62212`) lists as IM-ORB (a). It is used provisionally and is reconciled with that unit's accepted findings before CK-4. Extensions (b) and (c) are not used at this stage.

***

## 1. Controls (PLAN §5)

Each row re-derives the known answer from its object. The objects are fixed independently of this unit's classifications.

| Id | Derivation | Known answer reproduced | Status |
|---|---|---|---|
| K-CL | Finite Markov chain, observed in a fixed basis, with a commuting menu. Each record write is replaced by noise with probability ≤ η. Couple the noisy and noiseless runs on one probability space with the same protocol choices. They agree until the first noise event, and with K writes P(some event) ≤ K·η. So TV ≤ K·η, and the constant is 1, independent of the alphabet and of K [EA; the coupling inequality is [O]]. The menu contains no noncommuting pair, so the object is not 𝔇 of PLAN §1 (the δ-net of all ≤m-outcome instruments). The ladder (PLAN §6) on its table: rule 1 no (controls are evaluated here); rule 2 no (no candidate premise, no representation used as derivation); rules 3–7 need a result at I-2, and there is none; rule 8 fires. | TV ≤ K·η; label INTERFACE-DRIFT, capacity-uniform with C = 1 | green |
| K-BIJ | A bijection φ on finite C, a bijection φ′ that agrees with φ off D, and any initial law. Couple from one initial configuration and the same protocol choices. The two trajectories agree through tick t as long as x_0, …, x_{t−1} ∉ D. So P(they differ by tick K) ≤ Σ_{t<K} P_π(x_t ∈ D) ≤ K·η, with η the size of PLAN §1 (sup over π, max over t ≤ K, under the unperturbed law). Records are functions of the trajectory, so TV ≤ K·η for every adaptive π. No invariance of the law is used [EA]. | TV ≤ K·η | green |
| K-BIJ′ | Take a point mass at x₀, with D = {x₀, y} and φ′ = φ ∘ (x₀ y), the transposition, chosen so that φ(y) and φ(x₀) have different visible parts. Such a y exists whenever the visible alphabet has at least two values, since φ is onto. Then η = 1 (t = 0), φ′(x₀) = φ(y), and the first records differ with certainty, so TV = 1 at K = 1 [EA]. The bound K·η = 1 is attained. | size 1; TV = 1 at K = 1 | green |
| K-QM | Exact QM, with each instrument replaced by one within η in diamond norm. Main:606 (adaptive diamond telescoping) gives TV ≤ Σ_{t≤K} max_a ‖I_t^a − I_t′^a‖_⋄ ≤ K·η [P-main]. U_0 holds because every unitary conjugation is an available single-outcome instrument. The theory lies outside both ceilings: Hadamard conjugation maps \|0⟩⟨0\| to a matrix with off-diagonal entry 1/2. | TV ≤ K·η; U_0 | green |
| K-GPT | Correlators E_xy = P(a = b \| xy) − P(a ≠ b \| xy) satisfy \|E_xy − E′_xy\| ≤ 2·TV_xy, and S = E_00 + E_01 + E_10 − E_11, so \|S − S′\| ≤ 8·max_xy TV_xy. A realization within ε of the PR box in every setting pair has S ≥ 4 − 8ε. Every quantum law has S′ ≤ 2√2 (Tsirelson [O]). Hence max_xy TV_xy ≥ (4 − 8ε − 2√2)/8 = (4 − 2√2)/8 − ε ≈ 0.1464 − ε [EA]. If T_R contains these families, M_C(T_R, Q) is at least that, so (B) fails for every ε′ below it. | TV ≥ (4 − 2√2)/8 − ε; (B) excluded; (A) is equivalence to the supplied theory | green (reading R-GPT, §3) |
| K-dec | T_dec (unit 2 Theorem 5, Proposition 11) [P-rec]. (ii): M_H(T_dec, Q) = 0 at every level, because quantum instruments are decomposable and Lemma 6 realizes every positive effect tree by Lüders instruments. Proposition 11 gives M_C = 0 at K = 1 (a measure-and-prepare partner) and at m = 1 (all laws identically 1). (iii), re-derived [EA]: θ_n ⊗ id applied to a maximally entangled state X (‖X‖₁ = 1) on a two-dimensional subspace and a two-dimensional spectator gives half the swap, with eigenvalue −1/2. Every available G at level 2n is positive, so G(X) ⪰ 0. Hence ‖G(X) − (θ_n ⊗ id)(X)‖₁ ≥ 1/2, and I_δ fails for every δ < 1/2. Law closeness therefore does not give (B). | laws close; I_δ fails for δ < 1/2 | green |
| K-ceil | Under (a), T_dyn lies in 𝒞_diag (δ-record N-ceil-dyn) [P-rec, PD there]. Re-derived [EA]: take basis vectors b₀ ≠ b₁ at a level of dimension ≥ 2, X = \|b₀⟩⟨b₀\| (‖X‖₁ = 1) and U the Hadamard on span{b₀, b₁}. Then (UXU†)_{b₀b₁} = 1/2, while every available Φ gives a diagonal Φ(X). So ‖Φ(X) − UXU†‖₁ ≥ ‖·‖_op ≥ 1/2, and U_δ fails for every δ < 1/2. | U_δ fails for δ < 1/2 | green |
| K-NET | Qubit, single-shot prepare and measure. Take an ε-net {r_i} of the Bloch sphere with O(ε⁻²) points (area 4π over caps of area of order ε²). Map a pure state r to its nearest r_i. Write a mixed state as a convex combination of pure states and map it to the same mixture of net states. Ontic states are net points; responses ξ_E(i) = tr(ρ_i E) ∈ [0, 1] are valid for every effect E. For each pure component, \|tr(ρE) − tr(ρ_i E)\| ≤ ½‖ρ − ρ_i‖₁ = ½\|r − r_i\| ≤ ε/2, and convexity carries this to mixtures. The error is therefore ≤ ε in trace distance, uniformly over effects [EA]. No fixed N is exact by Main:570 [P-main; unboundedness imported from its reference [55]]. | O(ε⁻²) points, error ≤ ε uniformly; no fixed-N exactness | green |

**Non-vacuity.** Every row reproduces a non-trivial answer from an object fixed outside this unit: a bound that is attained (K-BIJ′), a constant 1/2 or (4 − 2√2)/8 with a witness, or a theorem of `main`. None reproduces a formula of this plan by definition. All eight outcome, direction and cell controls are green, so rule 1 does not fire at CK-2a.

***

## 2. PLAN §1 plan-time readings, re-derived [EA]

| Reading | Derivation | Result |
|---|---|---|
| P-dyn | As K-BIJ, for every law and every adaptive π. | TV ≤ K·η, C = 1 |
| P-ins, substratum side | Each φ_a is replaced by φ′_a, which differs from it on D_a. The size is η = sup_π max_{t≤K} P_π(x_t ∈ D_{a_t}), where a_t is the step chosen at t. The same coupling applies. | TV ≤ K·η, C = 1 |
| P-ins, quantum side | Main:606, as in K-QM. | TV ≤ K·η |
| P-prior | The record law is P_π = K_π μ for a Markov kernel K_π that does not depend on the prior (the initial visible configuration and the protocol are fixed). TV(K_π μ, K_π μ′) ≤ TV(μ, μ′) ≤ η (data processing [O]). | TV ≤ η |
| (A) under these classes | Coverage at ε becomes coverage at ε + K·η (or ε + η for P-prior). The coefficient of K·η is 1, independent of the sites and of \|C_H\|. | stable and capacity-uniform |
| P-noise | Read the rate as η ≥ ν({ξ ≠ 0}) for the NC-A single-site law ν (§3, R-RATE). Couple with the noiseless run. The runs agree until the first non-zero noise value among s = \|O ∪ G_reg\| sites over K ticks, so TV ≤ K·s·η. The coefficient grows with s, a scaling resource. | K·s·η; not capacity-uniform; cell open (QT) |
| Plan-time negative under (a) | (i) T_R ⊆ 𝒞_diag (N-ceil-dyn [P-rec]), so U_δ fails for δ < 1/2 (K-ceil). (ii) Each family is F_a(X) = Tr_rest[K_a(X ⊗ \|r₀⟩⟨r₀\| ⊗ μ)K_a†] with Σ_a K_a†K_a = 1 (δ-record N2, N3 [PD]/[P-rec]). X ↦ X ⊗ σ (σ ⪰ 0), conjugation and partial trace are completely positive, and Σ_a tr F_a(X) = tr X. So each family is a quantum instrument and its soundness term is 0. This rests on P-prod from ledger (iv), on (iii), whose permutation unitaries are the ticks, and on (xvi). The history-level M_C needs rule (c), which F3 records as not established. (iii) Under unit 2's structure rules, Theorem 8 (m, K ≥ 2, a full level set, M_C < ε ≤ 1/48) gives U_κ with κ = 184ε, without the factor N_Λ + 1, which attaches to I only. U_κ is impossible for κ < 1/2, that is, ε < 1/368. So M_C(T_R, Q) ≥ 1/368 at some level of any such Λ [EA from P-rec]. | reproduced as stated in PLAN §1; (B) non-trivial only under (b) or (c) |

***

## 3. Readings and precisions disclosed (no expected value amended)

- **R-GPT.** PLAN §5 names the object "gluing machinery with PR-box data (Main:594; #914 row 16)". The corpus's located PR realization is Main:368: the reversible response-table construction, with globally coupled, setting-dependent hidden dynamics, "also realizes PR-box behavior", exactly. #914 row 16 records the same fact. Main:594 states that the same reversible machinery realizes non-quantum finite instrument families, but it names no PR family. The control is therefore evaluated on any realization within ε of the PR box. The response table gives ε = 0. The algebra above does not depend on which construction is used, and the known answer is unchanged.
- **R-RATE.** PLAN §1 names P-noise's rate η without fixing it as a probability. It is read here as the per-site, per-tick probability of a non-zero noise value under NC-A's single-site law. This reading fixes no outcome. It is used only for the union bound above.
- **R-TICKS.** PLAN §1 takes the maximum over t ≤ K. The coupling needs only t < K. The stated bound is unchanged and remains conservative.
- **Threshold.** The coverage threshold is 1/368 from U_κ alone, as the targeted check of rev1 confirmed. It is not 1/(368(N_Λ + 1)).

## 4. Inputs at commit time (PLAN §8; §A.42 item 8)

| Input | Standing at this commit | Use here | Class |
|---|---|---|---|
| Main:368, :570, :606 | [P-main] on `main` | K-GPT source; K-NET; K-QM and P-ins | support on `main` |
| unit 2 `REPORT-r3.md` (Theorem 5, Lemma 6, Proposition 11, Theorem 8) | [P-rec] on `main` | K-dec; plan-time negative (iii) | support on `main`, model-reviewed |
| δ-record `delta-sourcing-o5-20261130/REPORT.md` (N2, N3, N-ceil, N-ceil-dyn, F3) | [P-rec] on `main` | K-ceil; plan-time negative (i), (ii) | support on `main`, model-reviewed |
| AOP-INTERFACE-2 rev2.1 `9ed62212`, IM-ORB (a) | plan accepted, in execution; off `main` | names extension (a), provisionally (owner safeguard) | provenance at this stage; reconciled before CK-4 |
| #914 c.7286622061 | owner decision | authorization; safeguard | provenance |
| Tsirelson's bound; the coupling inequality; data processing for TV | [O] | K-GPT; K-CL, K-BIJ; P-prior | standard external mathematics |

No off-`main` content supports a result of this checkpoint. Its only off-`main` reference, AOP-INTERFACE-2 rev2.1, names the stated-access group, which is also on `main` through the δ-record (its `PLAN.md` §2.2: `permClass` and `substratumClass`).

## 5. What CK-2a does not establish

- It establishes no supply, stability or necessity result for any candidate, scores no dossier, and prints no label.
- The [EA] items above are the writer's derivations, pending the result review.
- The plan-time negative's part (iii) remains conditional on unit 2's structure rules for T_R.
