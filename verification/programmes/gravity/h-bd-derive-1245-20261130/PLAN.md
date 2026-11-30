# #1245 H-BD derive-or-eliminate unit: plan (rev2)

## Status

- **Stage.** Plan for independent acceptance. The independent plan review of rev0 (at `d9fa32b6`) returned REVISE, and rev1 applies it. The review of rev1 (at `96d9e747`) returned ACCEPT-WITH-NITS, and rev2 applies its four nits and changes nothing else. RESPONSE.md maps each item to its change. No argument has been made yet.
- **Authorization.** Paper-only (owner amaybaum, #1245 comment 7272956920, 2026-11-30T08:28:44Z): "investigate whether H-BD can be derived or eliminated. Keep E3-VOL deferred."
- **Pin and home.** The pin is `main` at `bfb66ac3`. The evidence is in EVIDENCE.md (rev2), and its labels are used below. The branch is `research/hbd-derive-1245-20261130`.
- **Exclusions.** No computation, no new physical postulate, no manuscript, Lean or premise change, and no E3-VOL content.

## Goal link (§A.47)

- **Item served.** #1245, tier High (owner, 2026-11-25, c.7163939634).
- **What the work decides for it.**
  - (i) Whether the conclusion of GR §3.2, and every statement that cites H-BD or one-layer content, needs H-BD at all. §A.29 keeps a posit only where a stated result needs it.
  - (ii) Whether a statement weaker than H-BD that keeps a fixed, thin boundary layer holds in the selected model.
- **Expected outcome.** The link names no expected outcome.

## Which requirement each verdict addresses

The owner separates mathematical possibility, physical selection and operational realization.
- Every verdict of this unit, main or sub-verdict, addresses **mathematical possibility within the stated model** only.
- No verdict addresses physical selection, that is, whether nature's update or prior is the one tested.
- No verdict addresses operational realization.

## The question

Can every consumed use of H-BD, or of one-layer content, be eliminated in favour of the exact cone/collar form, with a stated scope? Where a use cannot, is a strictly weaker statement available for the selected model that keeps a boundary layer of fixed thickness k′ (independent of t), or is it obstructed there?

**Derivation of H-BD itself: not pursued, with conditions.**
- The landed round r5 found the following (E2, E8). Each condition applies:
  - **Conditions:** counting-measure H-BD on finite C_H; site-local, bounded-range rules satisfying ledger (viii), (ix), (x) and (xi); the single GR cut.
  - **Below 1/q:** H-BD is contradicted.
  - **Above 1/q:** the hidden sector is inert per link (E4–E7).
- Routes 1–5 are closed (E1, E9–E13).
- These results were reviewed by a model reviewer and are not independently verified mathematics (§A.46 item 8). This unit uses them **only to choose its route**; no proof here takes them as a premise.
- Outside those conditions, two derivation-side questions remain open:
  - counting-measure H-BD for rules outside (viii)–(xi), for which no existing premise is available and no new one is authorized;
  - measure-form H-BD (L10), treated in the next subsection.

**Scope choice: L10.** Measure-form H-BD with a non-uniform normalized deep law ν (EVIDENCE E16, O4) is the remaining open derivation-side route. It is a mathematical-possibility question: GR App. B (D5) already admits any ν on C_{D_n}.

This unit excludes it as **the writer's scope choice**, for two reasons:
- it needs a measure-theoretic replacement for GR:126's counting step (REMAINDER L10, a fibrewise non-expansion property of the deep law), which is a technique different from Parts 1 and 2 below;
- it is an open lemma of undetermined size inside a unit meant to stay bounded.

It is not excluded on physical-selection grounds, and it is recorded as open under #1245. Accordingly:
- every statement this unit makes about H-BD itself, and the scope of any ELIMINATED or GAP verdict, is **counting-measure H-BD** (uniform prior on the hidden sector, or on C_{B_n} under (D5));
- the cone statements S-A and S-A′ hold for any ν under (D5), so Part 1's replacement statements are not limited to counting measure on the deep sector.

**The route.** The route is elimination (Part 1), together with the one weakening the evidence leaves untested: law-level rather than pointwise (Part 2; O2, NS3).

## Setting and notation

- **Σ_fin.** A finite site set with finite nonempty alphabets, a bijective update φ with step Δt, visible sites V, and the uniform prior on C_H.
- **Σ_∞.** GR App. B (D1)–(D5).
- **The transition matrix.** T_ij(mΔt) = μ_H{h : π_V φ^m(x_i, h) = x_j}.
- **The cone and the boundary layer.** B_n and D_n are as in GR (a). B := B_1, the operative reading of GR:116 (r5 §8 item 5).
- **The selected model φ_sel.**
  - Each site of Z^3 carries (u_x, v_x) ∈ F_2², and one step is u′_x = Σ_{z∼x} u_z + v_x, v′_x = u_x. This is Main:298, the instance of ledger (xiii)'s (c, F(c) − p) form (Main:424, :738) with q = 2 and F the nearest-neighbour sum with unit coefficients. At q = 2 the sign difference between +v and −p does not matter.
  - Over Z_q with q > 2, Part 2 additionally needs the link coefficients to be units; this unit decides only q = 2.
- **The GR cut.**
  - V is the digitized ball {x : |x| ≤ R}, with R the horizon radius in lattice units.
  - B_k is the set of sites at graph distance 1..k from V.
  - |C_{B_k}| = 2^{2|B_k|}.
- **The accessible window, fixed in advance.**
  - t_acc = τ_S ~ 1e-15 s (GR:48), with N_acc = t_acc/Δt.
  - Δt = ε_lat/c, one cell per step. At σ = 1, ε_lat = √6 l_p (GR:104), which gives N_acc ≈ 8e27. At ε = l_p it gives 1.9e28, as r5 Q3 has. The O(1) calibration between graph speed and wave speed is open (r5 Q3).
  - A sensitivity row at t = 1/H is reported where a consumer refers to cosmological times.

## Fixed statements

Labels:
- provenance: **prior** (prior corpus), **[O]** (standard external), **new** (new to the corpus);
- support: [K] (kernel-checked), [P-main] (paper proof on `main`), [P-here] (paper proof to be given in this unit).

**Inputs (cited, not re-proved).**
- **S-A (cone)** [prior; P-main GR:112–114, :124, App. B Lemma B.3; K for the pointwise step, RegionTower `iterate_dependsOnlyOn_ball`, single alphabet only].
  - For all n ≥ 1, all m ≤ n, all x_i, x_j and all d* ∈ C_{D_n}:
  - T_ij(mΔt) = |C_{B_n}|^{-1} Σ_{b ∈ C_{B_n}} δ[π_V φ^m(x_i, b, d*) = x_j].
- **S-A′ (transfer)** [prior; P-main App. B Lemma B.2(c), GR:901]. Two systems with the same update on V ∪ B_{n−1} (GR:132) have equal T_ij(mΔt) for all m ≤ n, under Σ_fin, or under Σ_∞ with any ν.
- **R-a** [prior; P-main GR:126]. H-BD with fraction ε (GR:122, B = B_1) implies Σ_j |T_ij(mΔt) − T^{φ^{VB}}_ij(mΔt)| ≤ 2mε for all m and x_i. This holds for counting measure.

**Part 1: elimination.** The consumer list 𝒰 = U1–U17 and the dispositions of every search hit are fixed in EVIDENCE §4.
- The search pattern set P includes the paraphrases `boundary-only`, `one-layer`, `boundary layer`, `leading order`, `structural, not volumetric`, `T^{(B)}`, `τ_BD`, `deep sector` and `deep hidden sector`.
- It is reconciled with r5's Q4 site list and with #1244 item 3's list.

For each U_k, c_k is the content that the site, or any derivation in the corpus that cites it, uses from it. Each U_k receives exactly one label. A site whose clauses need different things is split into clauses, each with its own label, as is done for GR:589 (the H-BD clause is U5; the holographic clause is X-E3) and Sub:268 ((ii) is U10; (i) is X-E3). If a single clause, after splitting, is both NEEDS-N3 and EXCLUDED, it is labelled NEEDS-N3, and the EXCLUDED need is recorded beside it. The labels are:

- **(a) UNCONSUMED.** No derivation uses c_k.
- **(b) CONE-CARRIED.** There is a written statement c_k′ [new; P-here] with (S-A ∧ S-A′) ⇒ c_k′ under the site's hypotheses, and every citing derivation, and the site's own conclusion, goes through with c_k′ in place of c_k. Each c_k′ states:
  - the collar's thickness, as N = t/Δt layers and as tH relative to R_H (about 2e-33 at t_acc);
  - its configuration count, 2^{2|B_N|}. The relation |B_N| ≈ N·|B_1| for N ≪ R is a planning estimate, which the REPORT replaces with explicit bounds;
  - exact equality in place of O(t/τ_BD).
- **(c) NEEDS-N3.** The site's conclusion, or that of a citing derivation, depends on a relevant sector whose state count scales with the one-layer (area) count, or on a B fixed independently of t.

  This includes the claims "structural, not volumetric", "the boundary layer determines", and "depends only on the boundary modes at the horizon itself" when they are read as a count. **Thinness test:**
  - geometric thinness alone (thickness relative to R_H ≪ 1) is supplied by the cone through tH, so it is CONE-CARRIED with tH stated;
  - thinness of the count is not supplied, so it is NEEDS-N3.

  The test is applied explicitly at least at GR:32 (U13), GR:110 (U14), Sub:54 (U15), Sub:56 (U7), GR:589 (U5) and ch07:46 (U16).
- **(d) EXCLUDED.** The site needs something other than the cone or N3. The label names what it needs: E3-VOL; H-count, H-slope or W1; or A.5 and A.7.

**Directions (§A.34).** Only (S-A ∧ S-A′) ⇒ c_k′ is claimed. No converse, and no equivalence with H-BD, is asserted.

**Part 2: law-level weakening.** For k ≥ 1, N ≥ 1 and η ≥ 0:

- **W(k, N, η)** [new]. There is ψ : C_V × C_{B_k} → C_V × C_{B_k}, arbitrary, not required to be local or bijective, such that ‖T_i·(mΔt) − T^ψ_i·(mΔt)‖_1 ≤ η for all m ≤ N and all x_i. Here T^ψ_ij(mΔt) = |C_{B_k}|^{-1} Σ_b δ[π_V ψ^m(x_i, b) = x_j].

W sits between the cone and H-BD. Each direction is stated separately:
- **Cone ⇒ W(k, k, 0)** [new as stated; P-here, one paragraph], for every update.
  - Take ψ(v, b) = π_{V∪B_k} φ(v, b, d*), the clamp at d*.
  - Deep values at time s ≥ 1 reach V only at times ≥ s + 1 + k.
  - Hence π_V ψ^m = π_V φ^m(·, ·, d*) for m ≤ k, and S-A applies.
  - So W(k, N, ·) has content beyond the cone only for N > k.
- **H-BD(ε) ⇒ W(1, N, 2Nε)** (R-a, counting measure).
- **W(1, N, 0) does not imply H-BD(ε) for any ε < 1/2** [new; P-here]. The witnesses are K1 (with N = 3) and K5.

The supporting lemmas:
- **L-lin** [prior at m = 1: Main Lemma 2(iii), Main:308–310, P-main. New only for m ≥ 2; P-here].
  - Let φ be an affine bijection of a finite abelian group with C_V and C_{B_m} direct summands, and let the prior be uniform on C_{B_m} (with n := m, and any ν on the deep sector under (D5)).
  - Then T_i·(mΔt) is uniform on a coset a_m(x_i) + im M_m, where M_m : C_{B_m} → C_V is the hidden-to-visible part of φ^m. Under Σ_∞ this goes through S-A's restriction to the cone.
- **L-supp** [O]. If p is uniform on a set S and p′ is supported on at most K points, then ‖p − p′‖_1 ≥ 2(1 − K/|S|).
- **L-obs** [new]. If |im M_m| ≥ 2|C_{B_k}| for some m ≤ N, then W(k, N, η) fails for every η < 1.
- **R-tri** [new: a multi-step lower bound. Prior: one-step upper bounds only, Main Lemma 1 (Main:302–306) and BoundaryRank `lemma_1_boundary_bound` and `lemma_1_sharpened`, K. Main:326 leaves the many-step case open].
  - Fix an axis e and m ≥ 1, and let R_m(e) = {i ∈ V : i + me ∉ V}.
  - Claim, for φ_sel: the submatrix of M_m with rows u_i(m), i ∈ R_m(e), and columns u_{i+me}(0) is lower triangular with unit diagonal over F_2, when the rows are ordered by the e-coordinate.
  - The reason: u(m) = P_m(A)u(0) + Q_m(A)v(0), where P_m has leading term A^m and its other terms have degree ≤ m − 2. Graph distance m is reached only by A^m, and along the axis geodesic by exactly one walk.
  - Hence |im M_m| ≥ 2^{|R_m(e)|}.
  - **Decision.** Compare |R_m(e)| with 2|B_k| + 1, using explicit hand bounds on both counts for the digitized ball, for m ≤ N_acc.

## Candidate routes, fixed in advance

1. **P1.** The per-site consumption trace, with the trace patterns of P plus each site's section, theorem or corollary name, and written c_k′. This decides the label of every U_k.
2. **P2.** For φ_sel: L-lin, L-supp, L-obs and R-tri, for each fixed k′ the count decides. No other rank route is used. If R-tri cannot be completed on paper, Part 2 is UNDECIDED.

No other route is opened. In particular, these are not opened: L10, rules outside (vii), cuts other than GR's, and q > 2.

## Controls with known answers (hand-computed; the answers are disclosed)

Each control is reproduced by hand before any verdict.

| Control | System | Known answer |
|---|---|---|
| **K1.** #1244's frozen-D counterexample C0 | φ_0(v, b, d) = (v⊕b, b⊕d, d) on bits | φ_0² = (v⊕d, b, d) and φ_0⁴ = id. T(mΔt) = ½J for m = 1, 2, 3 and I at m = 4. The clamps give I and X at m = 2. The H-BD fraction is ½ while d never changes. ψ(v, b) = (v⊕b⊕1, 0) gives T^ψ = ½J for every m ≥ 1, so W(1, 3, 0) holds and this ψ misses at m = 4 by ℓ1 = 1 per row |
| **K2.** The cone under its original assumptions | φ_0 | T(Δt) = T^{(B_1)}(Δt; d*) = ½J for d* = 0, 1. T(2Δt) = T^{(B_2)}(2Δt) = ½J. T^{(B_1)}(2Δt; d*) ∈ {I, X}, outside (a)'s window |
| **K3.** GR:128 dichotomy | φ_0 | L(d) = (0, d), \|im L\| = 2, fraction ½ |
| **K4.** Countercontrol | φ_1 = (v⊕b, b, d⊕b) | H-BD with fraction 0. W(1, N, 0) holds with ψ = (v⊕b, b). L-obs does not fire |
| **K5.** Strictness witness | φ_2 = (v, b⊕d, d) | T = I = T^{id}; the fraction is ½ |
| **K6.** Positive control for L-obs | V = {v1, v2}, B = {b}, D = {d}; φ = (v1⊕b, v2⊕v1, b⊕d, d) | im M_2 = C_V (size 4) ≥ 2\|C_B\| = 4; ℓ1 ≥ 1 for every ψ |
| **K7.** R-tri positive control on the actual update, d = 1 | The Main:298 update on Z over F_2; V = {0,…,9}, B_1 = {−1, 10}, m = 5, e = +1, R_5(+1) = {5,…,9}, columns u_10..u_14 | P_0 = I, P_1 = A, P_{t+1} = AP_t + P_{t−1} give P_5 = A⁵ + A (mod 2). Entry (x, y) = [y − x ∈ {1, 3, 5}]. The block, rows 5..9 by columns 10..14, has rows [1,0,0,0,0], [0,1,0,0,0], [1,0,1,0,0], [0,1,0,1,0], [1,0,1,0,1]: lower unit triangular. \|im M_5\| ≥ 2⁵ = 32 ≥ 2\|C_{B_1}\| = 32, so L-obs fires and ℓ1 ≥ 1 for every ψ |
| **K8.** R-tri countercontrol | Same update; V = {0, 1}, m = 2, e = +1 | P_2 = A² + I. The block (rows u_0, u_1 at t = 2; columns u_2, u_3) is the identity, so R-tri gives \|im M_2\| ≥ 4. The full hidden parts are u_{−2}+u_2+v_{−1}, u_{−1}, u_{−1}+u_3+v_2 and u_2, so rank 4 and \|im M_2\| = 16 < 2\|C_{B_1}\| = 32. L-obs does not fire; the count gives no verdict |

- A failure of K1, K2 or K3 makes the main verdict VOID.
- A failure of K4–K8 makes the Part 2 sub-verdict VOID. A void Part 2 supplies no W-FAILS, so REFUTED(ii) cannot be reached while Part 2 is void.

## Decision rule (first match; not relaxed after results)

1. **VOID.** A main-verdict control fails, or an input (S-A, S-A′ or R-a) is found mis-cited.
2. **REFUTED: \<object\>.** The object is named:
   - (i) "S-A" or "S-A′" fails for a system within its stated hypotheses; or
   - (ii) "unconditional N3 content at site U_k in φ_sel": the site states N3 content without the H-BD condition, and Part 2 returns W-FAILS(k′) for every fixed k′ the site's reading allows.
3. **ELIMINATED (counting-measure H-BD).** Every U_k is UNCONSUMED, CONE-CARRIED or EXCLUDED, and each EXCLUDED item names what it needs.
4. **WEAKER-SUFFICES.** ELIM fails exactly on a nonempty set U* of NEEDS-N3 items, and for every k ∈ U*:
   - c_k follows from W(k′, N, η) with k′ a fixed integer independent of t and of N, k′ < N, and η = O(t/T) for a stated T;
   - and W is proved, by W-HOLDS(k′), for the model class the site states.

   With k′ ≥ N the statement is implied by the cone, and the item is classified CONE-CARRIED or GAP.
5. **GAP (counting-measure H-BD).** Otherwise. U* and the missing statement are recorded.

**Part 2 sub-verdict for φ_sel at the GR cut**, for each k′ it decides:
- **W-FAILS(k′).** L-obs is proved to fire at some m ≤ N_acc. The smallest m proved is reported.
- **W-HOLDS(k′).** Proved only by an explicit ψ.
- **UNDECIDED.** Otherwise. A count that fails to fire proves nothing.

**Productivity test (§A.31).** Part 2 is a gem only if it yields more than "H-BD fails for φ_sel" (GR:128): an obstruction for every ψ, at the level of the transition law. Otherwise it is recorded as CONFIRMING.

## Outcomes fixed in advance (disclosure)

- **Known before the argument.**
  - K1–K8.
  - r5's results and conditions (E2–E14).
  - The text's own statements that §8.5(b) and the Step 4 matching do not use Step 2 (GR:130, :144, :679), which makes several items likely UNCONSUMED.
  - That GR:32, GR:110, Sub:54, Sub:56, GR:589 and ch07:46 contain thinness or one-layer wording, which makes NEEDS-N3 candidates of them.
- **Expected Part 2 outcome.** The planning-time sketch of R-tri gives:
  - |R_m(e)| ≈ πR²m against |B_1| ≲ 6πR² (the crossing-link count (3/2)A);
  - so L-obs fires for k′ = 1 at m ≈ 13, and for fixed k′ at m ≈ 12k′, against N_acc ~ 1e28.

  **W-FAILS(1), and W-FAILS(k′) for every fixed k′ ≪ N_acc/12, is therefore expected.** The sketch is not evidence; the argument redoes it with explicit bounds.
- **Reachable verdicts.**
  - With the routes fixed, WEAKER-SUFFICES is reachable only for sites whose model class is φ_sel, and only through an explicit ψ (W-HOLDS). Given the expected W-FAILS, it is expected to be unreachable.
  - The reachable main verdicts are therefore ELIMINATED, GAP, REFUTED(ii) and VOID.
  - The decision rule does not depend on the value of m.

## Does not establish

- The physical truth of H-BD or of its negation, or any physical-selection or operational claim. No correctness band moves.
- Anything about L10 or measure-form H-BD, rules outside (vii), q > 2, or cuts other than the GR cut in Part 2.
- A.5 or A.7 bounds (C-4), the 1/H scale, or the c-calibration of tH.
- E3-VOL, holographic finiteness, or the H-count/H-slope boundary-mode picture. These are only labelled EXCLUDED.
- Main:326's many-step question about entanglement breaking. R-tri bears on the rank, not on the channel's separability.
- Any manuscript, Lean or ledger change. Findings are listed for a separate owner decision (§A.25, §A.27).

## Stop condition

The unit stops in any of these cases:
- at the first failed control (VOID, or a VOID Part 2);
- at any step that would need a new posit, a computation, E3-VOL content or L10: the step is recorded, and the affected item is GAP (Part 2: UNDECIDED);
- once every U_k has a label and Part 2 has a sub-verdict for k′ = 1 and for every fixed k′ the same count decides. There is no extension beyond 𝒰, R-tri and the GR cut.

The output is one REPORT.md in the unit directory: controls first, then the per-site table, then the proofs. It goes to independent result review before any owner decision.
