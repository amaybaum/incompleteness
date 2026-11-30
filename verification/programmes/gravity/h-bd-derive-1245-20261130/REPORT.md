# #1245 H-BD derive-or-eliminate unit: report (rev1)

## Status

- **Stage.** This is the argument against the accepted plan rev2, committed at `5602c0431c7c90997d72dff67859401c84ad5268` on `research/hbd-derive-1245-20261130`. PLAN.md has SHA-256 `46219caa…d936` and EVIDENCE.md has SHA-256 `549dc9d8…6b15`; both match the committed blobs. Independent result review comes next.
- **Revision.** rev1 answers the independent result review of the report at `7671685` (verdict REVISE; the review's hand check confirmed K1–K8, W0, L-lin, L-obs, R-tri, R-low, B-up, the firing arithmetic and the numerical values). It applies two text findings: B1, the sufficiency of the missing statement, and B2, the scope of the verification-record search. It also applies five nits. No verdict label, control or derivation is changed.
- **Authorization.** Paper-only (owner amaybaum, #1245 comment 7272956920, 2026-11-30T08:28:44Z): "investigate whether H-BD can be derived or eliminated. Keep E3-VOL deferred."
- **Pin.** `main` at `bfb66ac3`. All line numbers are at the pin.
- **Method.** Hand-checkable algebra and read-only source reading only. No computation, no Lean, no manuscript edit and no premise change.
- **Scope of every verdict.** Every verdict concerns counting-measure H-BD. It addresses mathematical possibility within the stated model, and neither physical selection nor operational realization. L10 (measure-form H-BD with a non-uniform normalized deep law) is excluded as the writer's scope choice and remains the open derivation-side route under #1245.

## Goal link (§A.47)

- **Item served.** #1245, tier High (owner, 2026-11-25, c.7163939634).
- **What this work decides for it.**
  - (i) Whether GR §3.2's conclusion, and every statement that cites H-BD or one-layer content, needs H-BD.
  - (ii) Whether a statement weaker than H-BD that keeps a fixed thin layer holds in the selected model.

## Verdicts

- **Main verdict: GAP (counting-measure H-BD).** Rule 5 of the plan applies.
  - Every consumer clause of H-BD is either UNCONSUMED, CONE-CARRIED or EXCLUDED, except a set U* of five clauses.
  - The clauses of U* need a relevant sector of fixed one-layer size, and each needs it only through an E3-cardinality consumer:
    - GR:589's clause "finite by holographic entropy bounds";
    - Substratum Corollary (effective finiteness and gauge-class transfer) (i), at Sub:268;
    - book ch18:178.
  - U* is {U1, U3a, U5a, U10a, U12g} (table below).
  - **Missing statement.** For the visible law on accessible windows, a relevant sector of thickness fixed independently of t. This is "N3" content.
  - **N3 is necessary but not sufficient for the U* consumers.** The landed record REPORT-r5 (§3, E3-VOL, on `main` at `6c970356`) states that under ledger (viii) the E3 cardinality reading is "contradicted by the model's own visible configuration space, independently of B's thickness": log|C_V| ≈ 1e183 against A/4 ≈ 2e122. A t-independent layer B would therefore not make |C_V × C_B| ≤ e^{S∂} hold. The gap is conditional on the E3 cardinality reading, and N3 alone cannot close it. This unit does not resolve E3-VOL, which stays deferred.
  - **Every non-E3 consumer meets the ELIMINATED condition.** Every clause outside U* is UNCONSUMED, CONE-CARRIED or EXCLUDED, with each EXCLUDED need named. The GAP arises only because the preregistered precedence (NEEDS-N3 over EXCLUDED) places the E3-coupled clauses in U*.
  - Rule 2 (REFUTED) does not fire, because every U* clause states its one-layer content under the H-BD condition. Rule 3 (ELIMINATED) does not fire, because U* is nonempty. Rule 4 (WEAKER-SUFFICES) does not fire, because no W-HOLDS was proved for any model class, and in φ_sel W fails.
- **Part 2 sub-verdict for φ_sel at the GR cut: W-FAILS(k′) for every fixed k′ with 8k′ + 14 ≤ N_acc.** That is, k′ ≲ 9.5e26 at ε_lat = √6 l_p, or k′ ≲ 2.3e27 at ε = l_p.
  - The smallest m proved is m_{k′} = 8k′ + 14. For k′ = 1 this is m = 22.
  - At m_{k′}, ‖T_i·(mΔt) − T^ψ_i·(mΔt)‖_1 ≥ 1 for every map ψ of C_V × C_{B_{k′}} and every row x_i.
  - For m ≥ m_{k′} + 1, the bound is ≥ 2(1 − 2^{−1−(R−2)²}).
- **Productivity test (§A.31).** Part 2 gives an obstruction for every ψ, at the level of the transition law. This is strictly stronger than "H-BD fails for φ_sel" (GR:128), which is pointwise. Output class: NEW (see Novelty record).
- **Reading.**
  - Every use of H-BD outside the E3-coupled clauses is eliminated by the cone/collar form with stated scope.
  - The residual dependence lies entirely in uses that feed the E3 cardinality reading. Supplying N3 would not close it, because the E3 cardinality reading is already contradicted by |C_V| alone under ledger (viii) (REPORT-r5 §3, E3-VOL). E3-VOL, the question whether that bound counts states or measures entropy, is deferred by the owner.
  - Proved in φ_sel at the GR cut: for each fixed k′ with 8k′ + 14 ≤ N_acc, no map of C_V × C_{B_{k′}} reproduces the visible law at any m with 8k′ + 14 ≤ m ≤ N_acc; the ℓ1 distance is at least 1 for every row.

## Controls (run first; all pass)

All controls are hand computations over F_2 (⊕ is addition mod 2).

| # | System | Computation | Known answer | Result |
|---|---|---|---|---|
| K1 | φ_0(v, b, d) = (v⊕b, b⊕d, d) | φ_0 = (v⊕b, b⊕d, d); φ_0² = (v⊕d, b, d); φ_0³ = (v⊕b⊕d, b⊕d, d); φ_0⁴ = id. T(mΔt) = ½J for m = 1, 2, 3 and I at m = 4. The clamped maps ψ_{d*}(v, b) = (v⊕b, b⊕d*) give ψ_0² = id and ψ_1² = (v⊕1, b), so I and X at m = 2. The V×B output (v⊕b, b⊕d) differs from any fixed value on half of d, so the H-BD fraction is ½, while d never changes. ψ(v, b) = (v⊕b⊕1, 0) gives ψ^m = (v⊕b⊕1, 0) for odd m and (v⊕b, 0) for even m, so T^ψ = ½J for all m ≥ 1 | ½J, ½J, ½J, I; clamps I and X; fraction ½; W(1, 3, 0) holds, and this ψ misses at m = 4 by ℓ1 = 1 | pass |
| K2 | φ_0, coupling path v–b–d | B_1 = {b}, D_1 = {d}, B_2 = {b, d}. T^{(B_1)}(Δt; d*) is the law of v⊕b over b, which is ½J for d* = 0, 1. T^{(B_2)}(2Δt) is the law of v⊕d, which is ½J. T^{(B_1)}(2Δt; d*) is the law of v⊕d*, which is I or X | Cone exact at m ≤ n; misses at m = 2 > n = 1 | pass |
| K3 | φ_0 | The V×B component is A(v, b) + Ld with L(d) = (0, d), so \|im L\| = 2 and the fraction is 1 − ½ = ½ (GR:128) | ½ | pass |
| K4 | φ_1 = (v⊕b, b, d⊕b) | v_m = v⊕(m mod 2)b, so T alternates ½J (odd m) and I (even m), and ψ(v, b) = (v⊕b, b) reproduces it. The V×B output does not depend on d, so the fraction is 0. \|im M_m\| ≤ \|C_V\| = 2 < 2\|C_B\| = 4 | H-BD with fraction 0; W(1, N, 0); L-obs silent | pass |
| K5 | φ_2 = (v, b⊕d, d) | T = I = T^{id}; the output b⊕d depends on d, so the fraction is ½ | W(1, N, 0) without H-BD | pass |
| K6 | V = {v1, v2}, B = {b}, D = {d}; φ = (v1⊕b, v2⊕v1, b⊕d, d) | φ is bijective by back-substitution. Distances are b: 1 and d: 2. φ² gives v1⊕d and v2⊕b, so M_2(b, d) = (d, b) and im M_2 = C_V, of size 4 ≥ 2\|C_B\| = 4. By L-supp, ℓ1 ≥ 2(1 − 2/4) = 1 | L-obs fires | pass |
| K7 | Main:298 update on Z; V = {0..9}; m = 5; e = +1 | u(t+1) = Au(t) + u(t−1) gives P_0 = I, P_1 = A, P_2 = A² + I, P_3 = A³, P_4 = A⁴ + A² + I, P_5 = A⁵ + A (mod 2). (A^s)_{x,y} counts walks of length s, so it is 1 at \|y − x\| = s, C(s, (s−d)/2) at distance d < s of the same parity, and 0 otherwise. Mod 2, (A⁵)_{d=3} = 5 → 1 and (A⁵)_{d=1} = 10 → 0, while A contributes 1 at d = 1. So the entry is [d ∈ {1, 3, 5}]. The block rows 5..9 by columns u_10..u_14 has rows [1,0,0,0,0], [0,1,0,0,0], [1,0,1,0,0], [0,1,0,1,0], [1,0,1,0,1]. It is lower unit-triangular, so rank ≥ 5 and \|im M_5\| ≥ 32 ≥ 2\|C_{B_1}\| = 2·2⁴ = 32 | L-obs fires | pass |
| K8 | Same update; V = {0, 1}; m = 2 | P_2 = A² + I. The block rows u_0, u_1 by columns u_2, u_3 is the identity, so the R-tri bound is 4. The hidden parts of (u_0, v_0, u_1, v_1)(2) are u_{−2}+u_2+v_{−1}, u_{−1}, u_{−1}+u_3+v_2 and u_2, which have rank 4, so \|im M_2\| = 16 < 32 | L-obs silent | pass |

K1–K3 pass, so the main verdict is not void. K4–K8 pass, so Part 2 is not void.

## Inputs (cited, not re-proved)

- **S-A, the cone.** GR:112–114 and :124, and App. B Lemma B.3 [P-main]. The pointwise dependence step is RegionTower `iterate_dependsOnlyOn_ball` [K], for a single alphabet; `OIBridge.lean`:165 imports it, and it contains no `sorry`.
- **S-A′, transfer.** App. B Lemma B.2(c) and GR:901 [P-main], for any normalized deep law ν under (D5).
- **R-a.** GR:126 [P-main], under counting measure.
- **One-step results.** Main Lemma 2(iii) (Main:308–310) gives the coset law at m = 1 [P-main]. Main Lemma 1 (Main:302–306) gives the one-step rank upper bounds, [K] via BoundaryRank `lemma_1_boundary_bound` and `lemma_1_sharpened`.
- **r5's R1/R2 (E2–E8).** These informed the route choice only. They are premises of no proof here.

## Part 1: elimination

**Fixed quantities.**
- t_acc = τ_S ~ 1e-15 s (GR:48).
- Δt = ε_lat/c. At σ = 1, ε_lat = √6 l_p ≈ 3.96e-35 m (GR:104), so Δt ≈ 1.32e-43 s and N_acc ≈ 7.6e27. At ε = l_p, N_acc ≈ 1.9e28.
- The horizon radius in lattice units is R = R_H/ε_lat ≈ 3.5e60 (8.5e60 at l_p), with R_H ≈ 1.37e26 m.
- tH at t_acc is about 2.2e-33, with H0 = 67.4 km/s/Mpc ≈ 2.18e-18 s⁻¹ (GR:480), which also gives R_H = c/H0 ≈ 1.37e26 m.

**Collar statement used by every CONE-CARRIED clause (c′).**
- For a window of N steps, the visible transition data on [0, NΔt] depend only on the update on V ∪ B_{N−1} and on the uniform prior on C_{B_N}. They do not depend on the configuration, cardinality or law of the deep sector beyond B_N, and they are equal for every system with the same update on V ∪ B_{N−1}. This is S-A and S-A′.
- **Thickness.** N layers, which is tH relative to R_H (≈ 2.2e-33 at t_acc).
- **Count.** 2^{2|B_N|}, with |B_N| ≤ 4π(N + √3)(R + N + 1)². This is proved in Part 2 (bound B-up) and replaces the planning estimate.
- **Precision.** Exact, in place of O(t/τ_BD).
- **Sensitivity at t = 1/H.** N ≈ R, so the collar has horizon size (tH = 1) and is not thin; the B-up bound still holds, but it no longer describes a thin shell. No CONE-CARRIED clause below has a conclusion that needs windows of order 1/H.

**Labels.** One label per clause; mirrors carry the label of their source clause.

| Clause | Site | Content (short) | Citing derivations found | Label | c′ or need |
|---|---|---|---|---|---|
| U1 | GR:116–126 | Lemma (b), H-BD (GR:122) and the proof of (b) | U2c, U3a, U3b, U3d, U4a, U5a, U7–U12 | NEEDS-N3, inherited from U3a, U5a, U10a and U12g; E3 need recorded | Elsewhere replaced by c′ |
| U2a | GR:130; ch07:46; appendix-b:192; FULL:1913, :5873 | "of order 10^{-32} for laboratory processes when τ_BD ≳ 1/H" | None | UNCONSUMED | — |
| U2b | GR:130 | "Ω_eff [...] depends only on that local update and its causal cone" | GR:32, U14 | CONE-CARRIED | This is S-A; c′ as above |
| U2c | GR:130 | "under H-BD those data agree with the one-layer law [...] within 2t/τ_BD" | None: "Steps 2 and 3 are consistency checks [...] no result of §8.5(b) uses them" (GR:130; GR:679) | UNCONSUMED | — |
| U3a | GR:132, :134; appendix-b:194; FULL:5875 | Under H-BD, T does not depend on \|C_D\| to within O(t/τ_BD) (with its proof clause) | GR:589 (U5a); ch18:170 (U12g); ch19:200 via ch02 §2.3 | NEEDS-N3, through U5a and U12g; E3 need recorded | For ch19:200, c′ suffices (U17) |
| U3b | GR:132 | Under H-BD, systems with the same C_V × C_B dynamics share the data to within O(t/τ_BD) | Transfer remarks U8, U9, U10b, U11, U12d–f | CONE-CARRIED | c′: the same update on V ∪ B_{N−1} gives equal data on the window |
| U3d | GR:138 | Under H-BD, the leading-order law T^(B) is shared, and statements transfer only if insensitive to O(t/τ_BD) | None beyond the Substratum cross-reference | CONE-CARRIED | c′, exact on the window |
| U4a | GR:144; appendix-b:210; FULL:5891 | "Under H-BD, Step 2's boundary-only dependence shows [...]; the matching does not use it" | None, by the site's own statement | UNCONSUMED | — |
| U4b | GR:144 | "the same physical degrees of freedom: the boundary modes V × B" | Step 4 matching | EXCLUDED | Needs H-slope (GR §2.3), not the cone or N3 |
| U5a | GR:589 | "at leading order under H-BD [...] only C_V and C_B enter" | The same sentence's holographic finiteness clause (U5b) | NEEDS-N3; E3 need recorded | The theorem's finiteness requirement is carried by U5c |
| U5b | GR:589 | "these two finite by holographic entropy bounds" | — | EXCLUDED | E3-VOL |
| U5c | GR:589 | "only C_V and the causal-cone sector C_{B_n}, a finite set of sites, need be finite" | GR:589 theorem | CONE-CARRIED | Already c′; \|C_{B_N}\| is finite by B-up |
| U6 | GR:679 | Steps 2–3 under H-BD are a check that part (b) does not use | None | UNCONSUMED | — |
| U7 | Sub:56 | "The finite visible sector and boundary layer can determine the leading-order accessible-time law under [...] H-BD" | None found; CENSUS:935 notes it only | CONE-CARRIED | c′: the finite C_V and collar C_{B_{N_acc}} determine the law on [0, t_acc] exactly. The remark's own conclusion ("a comparison of observed laws, not a proof that total-carrier finiteness is physically unnecessary") needs finiteness only. Thinness test: geometric (tH), not count |
| U8 | Sub:62; ch02:46 (U12d) | A deep sector coupled under H-BD preserves only the leading-order law | None | CONE-CARRIED | c′: a deep sector attached beyond B_{N−1} preserves the window law exactly; one coupled within the cone is not covered |
| U9 | Sub:262 | A coupled enlargement falls outside Theorem 24(iii); GR supplies only T = T^(B) + O(t/τ_BD) | None | CONE-CARRIED | Same c′; the conclusion (outside the identity) is unchanged |
| U10a | Sub:268(ii), H-BD clause | "the leading-order description for t ≪ τ_BD uses only visible and boundary data" | Corollary (i): E3 "bounds the observationally relevant space by \|C_V × C_B\| ≤ e^{S∂}" | NEEDS-N3; E3 need recorded | With c′ the relevant space is C_V × C_{B_N}, of count 2^{2\|B_N\|}, which (i) does not bound |
| U10a′ | Sub:268(ii), cone clause | "without H-BD, the law after n update steps uses exactly the visible data and the hidden sites within n steps of them" | — | CONE-CARRIED | Already c′ |
| U10b | Sub:268, transfer sentence | Across H-BD-coupled extensions, only statements insensitive to O(t/τ_BD) transfer | GR:138 | CONE-CARRIED | c′: exact transfer across extensions that leave the update on V ∪ B_{N−1} unchanged |
| U11 | Meth:353 | An extension coupled under H-BD preserves only the leading-order law and "is not a generator" | None | CONE-CARRIED | c′; "not a generator" is unchanged |
| U12a | appendix-b:16; FULL:5697 | "spatial locality and boundary dependence, deep-sector gauge equivalence" | — | CONE-CARRIED | c′ |
| U12b | appendix-b:169; FULL:5850 | "Steps 1–2 assume [...] for the one-layer boundary, [...] H-BD" | None: "Step 4 [...] does not use Steps 1–3" | UNCONSUMED | — |
| U12c | appendix-b:173; FULL:5854 | B is the boundary layer; "a deep hidden-sector mode must propagate through the boundary layer B before influencing the visible sector" | — | CONE-CARRIED | This is graph separation, S-A at n = 1 |
| U12d | ch02:46; FULL:678 | As U8 | None | CONE-CARRIED | As U8 |
| U12e | ch02:144; FULL:776 | Enlargements coupled under H-BD change the law by the stated correction | None | CONE-CARRIED | As U8 |
| U12f | ch03:220; FULL:1083 | Coupling under H-BD gives only an approximation, not exact equivalence | None | CONE-CARRIED | As U8; the conclusion (not exact equivalence) is unchanged |
| U12g | ch18:170, H-BD clause; FULL:4905 | "at leading order on accessible timescales under [...] H-BD" | ch18:178: "[Substratum §4] bounds only the visible-plus-boundary sector, \|C_V × C_B\| ≤ e^{10^122} [...]; the deep sector's cardinality is gauge (above)" | NEEDS-N3; E3 need recorded | — |
| U12g′ | ch18:170, exact clause | Same data "exactly for a deep sector beyond the reach of the dynamics" | ch18:170's own conclusion | CONE-CARRIED | Already c′ |
| U13 | GR:32 | "boundary-only dependence of the transition data is consistent with it" | None | CONE-CARRIED | c′. Thinness test: consistency with the calibration needs no count |
| U14 | GR:110 | "The transition data are structural, not volumetric" | GR:130 (U2b) | CONE-CARRIED | c′. Thinness test: the data do not depend on the deep volume, and the collar's relative thickness is tH. At fixed t, \|B_N\| ≤ 4π(N + √3)(R + N + 1)² scales with the area. GR:130's use is geometric. A reading as a one-layer count is consumed by no derivation |
| U15 | Sub:54 | "The boundary-only dependence approximation alone does not supply such an extension." | None | CONE-CARRIED | It is true with c′: neither form supplies an infinite extension |
| U16a | ch07:46, first sentence; FULL:1913 | The data depend on the hidden sites in the causal cone, "a layer whose depth grows with t" | — | CONE-CARRIED | Already c′ |
| U16b | ch07:46; FULL:1913 | "depend at leading order only on the boundary modes — the degrees of freedom at the horizon itself — under [...] H-BD" | None: "this step does not bear on ħ: with Step 3 it is a consistency check" | UNCONSUMED | Its content is N3; see Part 2 |
| U17 | ch19:200; FULL:5274 | "The deep hidden sector's cardinality is gauge [...] in the cases Chapter 2 §2.3 states" | Open-problem remark | CONE-CARRIED | The exact gauge case of c′ suffices for the remark |

**Thinness test, applied where the plan requires it.**
- GR:32 (U13), GR:110 (U14), Sub:54 (U15) and Sub:56 (U7) need only geometric thinness, so they are CONE-CARRIED with tH stated.
- GR:589 (U5a) and Sub:268(ii) (U10a) feed count-thin E3 claims, so they are NEEDS-N3.
- ch07:46's count-thin clause (U16b) is UNCONSUMED.

**§A.31 pressure test on the favourable labels.** The favourable outcome for the framework was ELIMINATED. Each CONE-CARRIED label was checked for a hidden consumer that reads "boundary layer" as a count.
- That check found U10a, consumed by Sub:268(i), and U12g, consumed by ch18:178. Both were moved to NEEDS-N3.
- U5a was likewise moved to NEEDS-N3. GR:589 offers the cone clause as sufficient for its theorem, but U5a's own sentence continues into the holographic clause.
- **Verification records (full list, rev1).** `git grep -l H-BD -- verification` at `bfb66ac3` returns 63 files. Each was read at its H-BD lines for consumption. None uses H-BD as the premise of an established claim. The table below gives the dispositions. This agrees with the r1-l8 trace, which is WIP and unverified and cited as provenance only: "every one concerns the invisibility of the deep sector's cardinality".

| Group | Files (under `verification/`) | Disposition |
|---|---|---|
| The landed H-BD round | `programmes/gravity/h-bd-1245-20261125/` REPORT.md, REPORT-r2..r5.md, CHANGES-r2..r5.md, P3-EVIDENCE.md (10 files) | Analysis of H-BD itself (non-derivability, R1, R2, cone sufficiency). It consumes no H-BD clause as a premise. Route choice only (§ Inputs) |
| H-BD stated as insufficient, bounded-error or not available for the record's purpose | `audits/foundations/` a1-05-p8-observer-selection/SOURCE-MATRIX.md (:32, :36); a1-09-dependency-census/CENSUS.md (:90, :487, :545, :570, :935); a1-finiteness-classes-20261117/CLASSIFICATION.md (:24); a1-free-p12b-observer/TRACE.md (:26); a1-free-p7-coupled/DECISION.md (:16); a1-main-roots-20261118/AUDIT.md (:113–114); a1-recovery-matrix-20261116/RECOVERY-MATRIX.md (:66); a1-remainder-20261119/REMAINDER.md (C3, C4, L10); p7-boundary-count-20261116/P7-BOUNDARY-COUNT.md (:189, :201); p7-shell-calibration-20261116/P7-SHELL-CALIBRATION.md (:84); r1-inf-20261119/RESULT.md (:37, :387); r1-l8-stage0-20261120/AUDIT.md and PREREG.md (12 records, 13 files) | Each record states H-BD's scope (finite, uniform fibres, counting) or its insufficiency for a different need: log-ratio error, a shell law, observer identification, or an equilibrium shell. No derivation in them rests on H-BD |
| Status ledgers and coverage records | `audits/foundations/a1exit-ledger-20261120/` LEDGER.md (X-73) and rows.json; `programmes/oi-qm/reconstruction/drafts/unified-ledger-20261114/` LEDGER-r1..r9.md, COVERAGE-AUDIT-r1..r4.md (15 files) | Status rows: X-73 "printed with its counting condition", L10 open; "CD[H-BD] for GR part (b)". The ledger row "E3 bounds only C_V × C_B under H-BD" records the same E3-coupled use as U10a. No new consumer |
| Quotation, snapshot and mechanical records | `audits/foundations/` a1-scope-phase0-20261120/PREREG.md and sites.json; a1-scope-phase2-20261120/PREREG.md and phase2_controls.py; a1exit-deletion-20261121/PREREG.md, edits.json, ledger.json and execution/item2i-result.json; a1exit-evidence-20261130/ hslope-classification, item2ii-classification-47ab8c0d, item2ii-classification-d2c8d803, mechanical-verification-47ab8c0d (two files) and scientific-final-e5fa0b46 (two files); a1exit-regression-20261121/snapshot.json; a1exit-design-r6-20261125/generator-round4/records-1169.json; `audits/infrastructure/claims-check-redesign-20261125/` DESIGN-r4.md and results-r4/treeM-hypothesis-token.txt; `audits/manuscript/bell-operational-reconciliation-20261029/sc42-integration-result.json` (20 files) | They quote or classify manuscript sentences, count hypothesis tokens, or quote owner decisions. They make no derivation. The deletion records keep "the E3 bound under H-BD" unchanged, which is the same E3-coupled use as U10a |
| Result notes with scope statements | `audits/foundations/a1exit-r6-20261120/RESULT.md` (:58, :393: "H-BD at leading order" is "not claimed"); `audits/manuscript/a1exit-s2c-20261121/RESULT.md` (:308, candidate text for Sub, with the E3 bound under H-BD: the same E3-coupled use as U10a) (2 files) | Not consumers beyond U10a |
| Planning and source lists | `programmes/oi-qm/reconstruction/drafts/unified-ledger-20261114/` QUEUE-PROPOSAL-r3.md and r4.md; `programmes/physical-realization/w1-1-20261112/W1-1-REPORT.md` (:213–214, sources read) (3 files) | No derivation |

The UNCONSUMED labels in the Part 1 table are therefore stated over `papers/`, `book/` and all 63 verification files that cite H-BD at the pin. Records that cite only a paraphrase, without the token `H-BD`, were traced through the papers/ and book/ pattern set P of EVIDENCE §4, not through verification/.

## Part 2: the law-level weakening in φ_sel at the GR cut

**Setting.**
- φ_sel is u′_x = Σ_{z∼x} u_z + v_x, v′_x = u_x on Z³ over F_2 (Main:298).
- Its coupling graph is the cubic nearest-neighbour graph: each u′_x reads every neighbour with coefficient 1, and Main:424 shows every edge is a nearest-neighbour edge. Graph distance is therefore the ℓ1 distance.
- V = {x ∈ Z³ : |x| ≤ R} (Euclidean), and B_k = {y ∉ V : dist_1(y, V) ≤ k}.
- The bounds below assume R ≥ 1e59 and 1 ≤ k ≤ 1e28, m ≤ 1e29, which the GR cut satisfies.

**Lemma W0 (cone ⇒ W(k, k, 0), for every update)** [new as stated; P-here].
- Let ψ(v, b) = π_{V∪B_k} φ(v, b, d*).
- Compare the ψ-trajectory, with its deep part reset to d* at every step, against the φ-trajectory from (v, b, d*).
- At t = 1 they can differ only on D_k, which lies at distance ≥ k + 1. Each later step moves a difference at most one graph edge, and new differences arise only on D_k. So at time t ≥ 1 the differences lie at distance ≥ k + 2 − t.
- For m ≤ k, the V components therefore agree, so T^ψ_i·(mΔt) = T^{(B_k)}_i·(mΔt; d*). By S-A with n = k, this equals T_i·(mΔt).
- The difference bound gives agreement of the V components for m ≤ k + 1. The statement uses m ≤ k, which is conservative.

W thus has content beyond the cone only for N > k.

**Lemma R-b (W does not imply H-BD)** [new; P-here]. W(1, 3, 0) holds for φ_0 (K1) and W(1, N, 0) holds for φ_2 (K5), while both have H-BD fraction ½.

**Lemma L-lin** [prior at m = 1: Main Lemma 2(iii); new for m ≥ 2; P-here].
- Take n := m. By S-A, π_V φ_sel^m(x_i, b, d*) = a_m(x_i) + M_m b for b ∈ C_{B_m}. M_m is F_2-linear, because φ_sel is linear and S-A removes the deep part.
- With b uniform, each fibre of M_m has |ker M_m| points, so T_i·(mΔt) is uniform on a_m(x_i) + im M_m.
- Under Σ_∞ the same holds through S-A's restriction to the cone, with (D5) and any ν on the deep sector.

**Lemma L-supp** [O]. Let p be uniform on S and p′ supported on P with |P| ≤ K. Then ‖p − p′‖_1 ≥ 2 p(S \ P) ≥ 2(1 − K/|S|).

**Lemma L-obs** [new; P-here]. T^ψ_i·(mΔt) is the pushforward of the uniform law on C_{B_k}, so it has at most |C_{B_k}| support points. Hence |im M_m| ≥ 2|C_{B_k}| gives ℓ1 ≥ 1 for every ψ. More precisely, ℓ1 ≥ 2(1 − |C_{B_k}|/|im M_m|).

**Lemma R-tri** [new: a multi-step rank lower bound. Main Lemma 1 gives only the one-step rank upper bound. Main:326 leaves open the many-step entanglement-breaking question, which is a question about the channel, not about rank].
- **Setting.** Take e = e_3 and R := R_m(e_3) = {i ∈ V : i + m e_3 ∉ V}. Use rows u_i(m) for i ∈ R and columns u_{i+me_3}(0). The column sites lie outside V and within distance m of V, so they lie in B_m.
- **The polynomial.** u(m) = P_m(A)u(0) + Q_m(A)v(0), with P_0 = I, P_1 = A and P_{t+1} = AP_t + P_{t−1} over F_2. P_m has leading term A^m with coefficient 1, and its other terms have degree ≤ m − 2.
- **Diagonal entries are 1.** Only A^m reaches distance m. The number of walks of length m from i + me_3 to i is 1, since every step must be −e_3.
- **Off-diagonal entries.** For j ≠ i, dist_1(i, j + me_3) = |i_1 − j_1| + |i_2 − j_2| + |i_3 − j_3 − m|. If j_3 ≥ i_3, this exceeds m: when j_3 > i_3 the third term is > m, and when j_3 = i_3 the transverse part is > 0. The entry is then 0.
- **Conclusion.** Order rows and columns by the x_3-coordinate. The submatrix is block lower-triangular with identity diagonal blocks, so it is invertible over F_2. Hence rank M_m ≥ |R_m(e_3)| and |im M_m| ≥ 2^{|R_m(e_3)|}.
- **Controls.** K7 and K8 check this structure on the 1D instance.

**Bound R-low.**
- For a column (x_1, x_2) with ρ² = x_1² + x_2² ≤ R², V meets the column in x_3 ∈ [−h, h] with h = ⌊√(R² − ρ²)⌋. The column contributes its top min(m, 2h + 1) sites to R_m(e_3).
- If ρ² ≤ r² := R² − m²/4, then h ≥ ⌊m/2⌋, so 2h + 1 ≥ m.
- The number of lattice points in a disc of radius r is at least π(r − √2/2)². Each point of the smaller disc of radius r − √2/2 lies in the unit square of a lattice point within distance √2/2 of it, and that lattice point lies in the disc of radius r.
- Using √(R² − a) ≥ R − a/R for a ≤ R², with a/R = m²/(4R) ≤ 0.025:

  |R_m(e_3)| ≥ mπ(√(R² − m²/4) − 1)² ≥ mπ(R − 2)².

  Here −1 replaces −√2/2. This gives a weaker bound, which is still valid.

**Bound B-up.**
- If y ∈ B_k, there is x with |x| ≤ R and |y − x|_2 ≤ |y − x|_1 ≤ k, so R < |y| ≤ R + k.
- The unit cubes centred at these lattice points are disjoint and lie in the shell R − √3/2 < |p| < R + k + √3/2. Hence

  |B_k| ≤ (4π/3)(b³ − a³) ≤ 4π(k + √3)(R + k + 1)², with a = R − √3/2 and b = R + k + √3/2,

  because b³ − a³ = (b − a)(b² + ab + a²) ≤ 3(k + √3)b².
- The same bound gives the collar count used in Part 1.

**Firing condition.**
- L-obs fires at m if |R_m(e_3)| ≥ 2|B_k| + 1. A sufficient condition is mπ(R − 2)² ≥ 8π(k + √3)(R + k + 1)² + 1.
- Write ρ = (R + k + 1)/(R − 2) ≤ 1 + 1e-31, so ρ² ≤ 1 + 3e-31.
- The right-hand side divided by π(R − 2)² is at most 8(k + √3) + 8(k + 2)·3e-31 + 1/(π(R − 2)²) ≤ 8k + 13.86 + 0.025 < 8k + 14.
- Hence **m_k := 8k + 14 suffices**. For m = m_k + 1 the excess |R_m| − 2|B_k| − 1 is at least (R − 2)², which gives the second bound in the sub-verdict.
- The condition m_k ≤ N_acc holds for k ≤ ⌊(N_acc − 14)/8⌋, which is about 9.5e26 (√6 l_p) or 2.3e27 (l_p).

**Sub-verdict.** W(k′, N, η) fails for every η < 1, every N ≥ 8k′ + 14 and every such k′. So W-FAILS(k′), with m_{k′} = 8k′ + 14 as the smallest m proved. These values are upper bounds on the true first failure.

## Support layers and provenance

| Result | Layer | Provenance |
|---|---|---|
| K1–K8 | P-here (hand) | K1–K3 from #1244 c.6817631738 and GR:128 (prior); K4–K8 new |
| Part 1 labels and c′ | P-here (paper trace) over S-A and S-A′ (P-main; K for the single-alphabet pointwise step) | Direction prior in r5 Q4 (trace) and the r1-l8 AUDIT C4 (WIP, provenance); per-clause statements new |
| W0, R-b | P-here | New |
| L-lin | P-main at m = 1 (Main Lemma 2(iii)); P-here for m ≥ 2 | Technique also in BH-01 C4 (provenance) |
| L-supp | O (elementary) | Standard |
| L-obs, R-tri, R-low, B-up, firing condition | P-here | New. The one-step upper bounds of Main Lemma 1 and BoundaryRank are prior and are not used as premises |
| Lattice-point covering (disc and shell) | O (elementary; proved inline) | Standard |

No result here is kernel-checked beyond the cited RegionTower step. The new results are hand derivations that independent review has not yet checked.

## Novelty record (§A.19; EVIDENCE §6, extended)

- **The law-level obstruction for every ψ (L-obs with R-tri, R-low and B-up): NEW.**
  - Prior obstructions in the corpus are pointwise: GR:128, P3(b), and r5's R1/R2.
  - The only T-level item in the corpus is the single C0 clamp example. No multi-step rank lower bound was found. Main:326 leaves the many-step entanglement-breaking question open; that is not a rank question.
- **Cone ⇒ W(k, k, 0) and R-b: NEW as stated.** They are elementary.
- **Part 1: ELABORATING.**
  - r5 Q4 traced cone sufficiency at site level and placed the E3 row outside its claim.
  - The r1-l8 AUDIT (WIP) traced the consumers to deep-cardinality invisibility.
  - This unit writes c′ for each clause and finds that the residual H-BD content (U* = {U1, U3a, U5a, U10a, U12g}) is consumed only by E3-cardinality uses (GR:589's holographic clause, Sub:268(i), ch18:178).
  - For those uses N3 is necessary but not sufficient. REPORT-r5's E3-VOL record already shows the E3 cardinality reading contradicted by |C_V| alone under ledger (viii). The finding is ELABORATING on that record, not a resolution of it.

## Findings for a separate owner decision (not edited; §A.25, §A.27)

1. The H-BD clauses at GR:130, :132–138, :144, :679, Sub:54–62, :262, :268(ii)–transfer, Meth:353 and the book mirrors can be stated in the exact collar form c′ with no loss to any identified consumer, except the three E3-coupled uses. Every non-E3 consumer meets the ELIMINATED condition.
2. GR:589 (U5a), Sub:268(ii) (U10a) and ch18:170 (U12g), with U1 and U3a by inheritance, carry H-BD only for the E3 cardinality reading. For those uses N3 is necessary but not sufficient: by REPORT-r5's E3-VOL record, that reading is contradicted by |C_V| alone under ledger (viii), independently of B's thickness. The gap is conditional on that reading, and its resolution belongs with E3-VOL, which is deferred.
3. ch07:46 and GR:144 describe the transition data as fixed "at leading order" by "the boundary modes — the degrees of freedom at the horizon itself", under H-BD. In φ_sel, H-BD fails (GR:128), and Part 2 shows that no fixed-thickness layer carries the law, even at law level, from m = 22 for one layer.
4. GR:116's "within the interaction range of H_int" is carried forward from r5 §8 item 5.

## Deviations

- **D1.** The planning sketch (m ≈ 13 for k′ = 1, ≈ 12k′ in general) is replaced by the proved m_{k′} = 8k′ + 14, which comes from cruder but rigorous bounds. The decision rule does not depend on m, as preregistered.
- **D2.** U1 and U3a are labelled by inheritance from their consumers: NEEDS-N3 through U5a, U10a and U12g. The plan's label definitions refer to "any derivation that cites it", and this is how they are read for source clauses.
- **D3.** The precedence rule (NEEDS-N3 over EXCLUDED) was applied to U5a, U10a and U12g, each of which also needs E3.
- **D4.** Clauses were split beyond the EVIDENCE list where a site holds both an H-BD clause and a cone clause: U5c, U10a′, U12g′ and U16a. The plan's splitting rule provides for this.
- **D5.** Verification records were read for consumption during the P1 trace (Part 1, pressure test). This is within route P1.
- No computation was run.

## Does not establish

- The physical truth of H-BD or of its negation. No physical selection, no operational realization, and no movement of a correctness band.
- Anything about L10 or measure-form H-BD; rules outside (vii); q > 2; cuts other than the GR cut; or W-HOLDS for any model class.
- Whether E3-coupled uses can be repaired. That is E3-VOL, which is deferred.
- A.5 and A.7, the 1/H scale, or the c-calibration of tH.
- Entanglement breaking over many steps (Main:326). R-tri bounds rank only.
- Any manuscript, Lean or ledger change.
