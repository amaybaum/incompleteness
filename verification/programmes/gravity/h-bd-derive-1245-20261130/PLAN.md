# #1245 H-BD derive-or-eliminate unit: plan

## Status

- **Stage.** Plan for independent acceptance. No argument has been made yet.
- **Authorization.** Paper-only (owner amaybaum, #1245 comment 7272956920, 2026-11-30T08:28:44Z): "investigate whether H-BD can be derived or eliminated. Keep E3-VOL deferred."
- **Pin and home.** The pin is `main` at `bfb66ac3`. The evidence is in EVIDENCE.md, and its labels E1–E16, O1–O5 and NS1–NS7 are used below. The branch is `research/hbd-derive-1245-20261130`.
- **Exclusions.** No computation, no new physical postulate, no manuscript, Lean or premise change, and no E3-VOL content.

## Goal link (§A.47)

- **Item served.** #1245, tier High (owner, 2026-11-25, c.7163939634).
- **What the work decides for it.**
  - (i) Whether the conclusion of GR §3.2, and every statement that cites H-BD, needs H-BD at all. §A.29 keeps a posit only where a stated result needs it.
  - (ii) Whether any statement weaker than H-BD that keeps a fixed, thin boundary layer holds in the selected model.
- **Expected outcome.** The link names no expected outcome.

## The question

Can every consumed use of H-BD be eliminated in favour of the exact cone/collar form, with a stated scope? Where a use cannot be eliminated, is a strictly weaker statement that keeps a fixed boundary layer of thickness k available for the selected model, or is it obstructed there?

Deriving H-BD itself is not reopened:
- In the selected model, at the single GR cut, r5 decided the matter under ledger (xi). Below the 1/q threshold H-BD is contradicted (E2, E8), and above it the hidden sector is inert per link (E4–E7).
- Routes 1–5 are closed (E1, E9–E13).
- Outside the ledger, no existing premise is available, and no new one is authorized.

So DERIVED is not an available verdict for H-BD itself. This is disclosed as fixed in advance.

The route is elimination (Part 1), checked against the one weakening that the evidence leaves untested (Part 2; O2, NS3). It is the most decisive route for three reasons:
- the derivation side is already decided;
- r5's sufficiency result is a trace without written statements (O1);
- every prior obstruction is pointwise (GR:128, R1, R2), so a law-level weakening is the only candidate left that could keep a thin layer.

## Setting and notation

- **Σ_fin.**
  - Finite site set ι with finite nonempty alphabets.
  - A bijective update φ with step Δt.
  - Visible sites V, and the uniform prior on the hidden configurations C_H.
- **Σ_∞.** Hypotheses (D1)–(D5) of GR App. B.
- **The transition matrix.** T_ij(mΔt) = μ_H{h : π_V φ^m(x_i, h) = x_j}.
- **The cone and the boundary layer.** B_n and D_n are as in GR (a). Following r5 sec. 8 item 5, B := B_1 (the operative reading of GR:116).
- **The selected model φ_sel.**
  - Ledger (vii), (viii), (x), (xi) and (xiii); Main §3.2.
  - The sites of Z^3 carry pairs (p_i, c_i) in G^2, with G = Z_q (q = 2 selected).
  - One step is (p, c) ↦ (c, Ac − p), where (Ac)_i is the sum of c_j over the six neighbours j of i.
- **The GR cut.** V is the digitized ball {x : |x| ≤ R} for the horizon radius R in lattice units, and B_k is the set of sites at graph distance 1..k from V.

## Fixed statements

Labels:
- provenance: **prior** (prior corpus), **[O]** (standard external), **new** (new to the corpus);
- support: [K] (kernel-checked), [P-main] (paper proof on `main`), [P-here] (paper proof to be given in this unit).

**Inputs (not re-proved; only re-checked as cited).**
- **S-A (cone)** [prior; P-main GR:112–114, :124, App. B Lemma B.3; K for the pointwise step, RegionTower `iterate_dependsOnlyOn_ball`, single alphabet].
  - Quantifiers: for all n ≥ 1, all m ≤ n, all x_i, x_j and all d* in C_{D_n},
  - T_ij(mΔt) = |C_{B_n}|^{-1} Σ_{b ∈ C_{B_n}} δ[π_V φ^m(x_i, b, d*) = x_j].
- **S-A′ (transfer)** [prior; P-main App. B Lemma B.2(c), GR:901]. Two systems with the same update on V ∪ B_{n−1}, in the sense of GR:132, have equal T_ij(mΔt) for all m ≤ n. This holds under Σ_fin, and under Σ_∞ for a deep sector of any cardinality.
- **R-a** [prior; P-main GR:126]. If H-BD holds with fraction ε (GR:122, B = B_1), then there is ψ = φ^{VB} with Σ_j |T_ij(mΔt) − T^ψ_ij(mΔt)| ≤ 2mε for all m and all x_i.

**Part 1: elimination.** The consumer list 𝒰 is fixed now from EVIDENCE §4. It has 12 items; mirrors are bundled with their source.

| Item | Sites |
|---|---|
| U1 | GR:116–126, (b) and H-BD |
| U2 | GR:130 (the 10^-32 figure; the one-layer clause) and its mirrors ch07:46 and appendix-b:192 |
| U3 | GR:132, :134, :138 (the corollary's H-BD clauses) and appendix-b:194 |
| U4 | GR:144 (Step 4) and appendix-b:210 |
| U5 | GR:589, the H-BD clause only; the holographic clause is E3-VOL |
| U6 | GR:679 |
| U7 | Sub:56 |
| U8 | Sub:62 |
| U9 | Sub:262 |
| U10 | Sub:268(ii) and its transfer sentence |
| U11 | Meth:353 |
| U12 | ch02:46, :144; ch03:220; ch18:170; appendix-b:169, :177–185 |

The FULL.md mirrors listed in EVIDENCE §4 go with their sources. Verification records are traced for consumption only.

- For each U_k, let c_k be the content that any citing derivation in the corpus uses from the H-BD clause.
- **ELIM_k** states that one of the following holds:
  - (a) **UNCONSUMED.** No derivation uses c_k.
  - (b) **CONE-CARRIED.** There is a written statement c_k′ [new; P-here] such that S-A ∧ S-A′ ⇒ c_k′ under the site's hypotheses, and every citing derivation goes through with c_k′ in place of c_k. The scope change is stated: B_n in place of a fixed B, and exact in place of O(t/τ_BD).
- A scope change is admissible only if no downstream conclusion changes. For a claim over all accessible times t ≤ t_acc, the fixed finite sector B_N with N = t_acc/Δt is admissible.
- If c_k needs a fixed, thin layer for all t, that is NEEDS-N3.
- **Directions (§A.34).** Only (S-A ∧ S-A′) ⇒ c_k′ is claimed. No converse, and no equivalence with H-BD, is asserted.

**Part 2: law-level weakening.** For k ≥ 1, N ≥ 1 and η ≥ 0:

- **W(k, N, η)** [new]. There is ψ : C_V × C_{B_k} → C_V × C_{B_k}, arbitrary and not required to be local, such that ‖T_i·(mΔt) − T^ψ_i·(mΔt)‖_1 ≤ η for all m ≤ N and all x_i. Here T^ψ_ij(mΔt) = |C_{B_k}|^{-1} Σ_b δ[π_V ψ^m(x_i, b) = x_j].

The two directions are stated separately:
- **R-a:** H-BD(ε) ⇒ W(1, N, 2Nε).
- **R-b** [new; P-here]: W(1, N, 0) does not imply H-BD(ε) for any ε < 1/2. The witness is K5.

The supporting lemmas, all [P-here]:
- **L-lin** [technique prior, BH-01 C4 (NS4); O].
  - Let φ be an affine bijection of a finite abelian group with C_V and C_{B_n} direct summands, and let the prior be uniform on C_{B_n} with any ν on the deep sector.
  - Then for m ≤ n, T_i·(mΔt) is uniform on a coset a_m(x_i) + im M_m.
  - Here M_m : C_{B_n} → C_V is the hidden-to-visible part of φ^m.
- **L-supp** [O]. If p is uniform on a set S and p′ is supported on at most K points, then ‖p − p′‖_1 ≥ 2(1 − K/|S|).
- **L-obs** [new]. If |im M_m| ≥ 2|C_{B_k}| for some m ≤ min(N, n), then W(k, N, η) fails for every η < 1. The reason is that T^ψ_i·(mΔt) has at most |C_{B_k}| support points.
- **R-tri** [new; route fixed, outcome undecided].
  - Fix an axis e and m ≥ 1, and let R_m(e) = {i ∈ V : i + me ∉ V}.
  - Claim: in φ_sel, the submatrix of M_m with rows c_i(m) for i in R_m(e) and columns c_{i+me}(0) is triangular with unit diagonal over G, ordered by the e-coordinate. Hence |im M_m| ≥ q^{|R_m(e)|}.
  - **Decision for φ_sel at the GR cut.** Compare |R_m(e)| with 2|B_k| + log_q 2, using explicit hand bounds on both counts for the digitized ball, for m ≤ N = τ_S/Δt (GR:48).

## Candidate routes, fixed in advance

1. **P1. Per-site consumption trace and replacement statements.** This route decides ELIM_k for every k.
   - The trace patterns are fixed: the site's section, theorem or corollary name; `H-BD`; `τ_BD`; `one-layer`; `T^{(B)}`; `leading order`; `accessible-time`; and `boundary-only`.
2. **P2. Part 2 by L-lin, L-supp, L-obs and R-tri for φ_sel.** This route decides W(k, N, ·) for each fixed k.
   - No other rank route is used.
   - If R-tri cannot be completed on paper, Part 2 is UNDECIDED.

No other route is opened: measure-form H-BD (L10, E16), nonlinear rules, cuts other than GR's, and a new prior are all excluded.

## Controls with known answers

Each control is reproduced by hand before any verdict. All were computed by hand during planning; their answers are disclosed here.

| Control | System | Known answer |
|---|---|---|
| **K1.** #1244's frozen-D counterexample C0 | φ_0(v, b, d) = (v⊕b, b⊕d, d) on bits; V = {v}, B = {b}, D = {d} | T(2Δt) = ½J; the clamps d = 0, 1 give I and X; the H-BD fraction is ½ at every fiber, while d never changes |
| **K2.** The cone under its original assumptions | φ_0, coupling path v–b–d | T(Δt) = T^{(B_1)}(Δt; d*) = ½J for d* = 0, 1; T(2Δt) = T^{(B_2)}(2Δt) = ½J; T^{(B_1)}(2Δt; d*) ∈ {I, X}, where (a) makes no claim (m > n) |
| **K3.** GR:128 dichotomy | φ_0 | L(d) = (0, d); \|im L\| = 2; fraction ½ |
| **K4.** Countercontrol | φ_1(v, b, d) = (v⊕b, b, d⊕b) | H-BD with fraction 0; W(1, N, 0) holds with ψ(v, b) = (v⊕b, b); L-obs does not fire, since \|im M_m\| ≤ 2 < 2\|C_B\| |
| **K5.** Strictness witness | φ_2(v, b, d) = (v, b⊕d, d) | T = I = T^ψ with ψ = id, so W(1, N, 0) holds; the H-BD fraction is ½ |
| **K6.** Positive control for L-obs | V = {v1, v2}, B = {b}, D = {d}; φ = (v1⊕b, v2⊕v1, b⊕d, d) | Bijective; d is at distance 2. At m = 2, v1 ↦ v1⊕d and v2 ↦ v2⊕b, so im M_2 = C_V (size 4) ≥ 2\|C_B\| = 4. L-obs fires: W(1, 2, η) fails for η < 1, with ℓ1 ≥ 1 for every ψ |

If any of K1–K6 fails, the verdict is void (VOID). If K4, K5 or K6 fails, the Part 2 sub-verdict is void.

## Decision rule (first match; not relaxed after results)

1. **VOID.** A control fails, or an input (S-A, S-A′, R-a) is found mis-cited.
2. **REFUTED.** One of the following holds:
   - (i) S-A or S-A′ fails for a system within its stated hypotheses;
   - (ii) a consumer site states one-layer (N3) content without the H-BD condition, and Part 2 returns W-FAILS(1) for φ_sel at that site's cut.
3. **ELIMINATED.** ELIM_k holds, as UNCONSUMED or CONE-CARRIED, for every k in 𝒰.
4. **WEAKER-SUFFICES.** ELIM fails exactly on a nonempty set U*, and for every k in U*, c_k follows from some W(k′, N, η) that is proved, from existing premises, for the model class the site states.
5. **GAP.** Otherwise. U* and the missing statement are recorded.

**Part 2 sub-verdict for φ_sel at the GR cut.** It is reported for each k it decides, whatever the main verdict:
- **W-FAILS(k).** L-obs is proved to fire at some m ≤ N. The smallest m proved is reported.
- **W-HOLDS(k).** Proved only by an explicit ψ.
- **UNDECIDED.** Otherwise. A count that fails to fire L-obs proves nothing and yields UNDECIDED.

**Productivity test (§A.31).** Part 2 is a gem only if it yields a fact strictly stronger than "H-BD fails for φ_sel" (GR:128): an obstruction for every ψ, at the level of the transition law. Otherwise it is recorded as CONFIRMING.

## Outcomes fixed in advance (disclosure)

- **Already known.**
  - K1–K6.
  - That H-BD is not derivable, and is contradicted under (xi) at the GR cut below 1/q (E2, E8).
  - r5's trace-level verdict that the cone suffices for each identified use (E14).
  - The text's own statements that §8.5(b) and the Step 4 matching do not use Step 2 (GR:130, :144, :679), which makes several items likely UNCONSUMED.
- **Planning-time feasibility sketch of R-tri.** To judge decidability, the writer checked informally two steps:
  - (i) the coefficient of c_{i+me}(0) in c_i(m) is 1. Only the leading A^m term of the second-order recursion reaches graph distance m, and the axis path is the unique geodesic.
  - (ii) ordering by the e-coordinate makes the submatrix triangular.

  A rough count suggested that L-obs fires for k = 1 at m of order ten. The sketch is not evidence; the argument redoes and checks it. The decision rule does not depend on the value of m.

## Does not establish

- The physical truth of H-BD or of its negation. No correctness band moves; this is consistency-axis work.
- Anything for nonlinear rules, for measure-form H-BD or a non-uniform deep law (L10), or for cuts other than the GR cut in Part 2.
- A.5 or A.7 channel and purity bounds (C-4), the 1/H scale, or the c-calibration factor of tH.
- E3-VOL, holographic finiteness, or the H-count/H-slope boundary-mode picture. The Step 4 sentence is only classified.
- Any manuscript, Lean or ledger change. Findings are listed for a separate owner decision under §A.25 and §A.27.

## Stop condition

The unit stops in any of these cases:
- at the first failed control (VOID);
- at any step that would need a new posit, a computation, E3-VOL content or a non-uniform prior: the step is recorded, and the affected item is GAP (Part 2: UNDECIDED);
- once every U_k has a classification and Part 2 has a sub-verdict for k = 1, plus any further k the same count decides. There is no extension beyond 𝒰, R-tri and the GR cut.

The output is one REPORT.md in the unit directory: controls first, then the per-site table, then the proofs. It goes to independent result review before any owner decision.
