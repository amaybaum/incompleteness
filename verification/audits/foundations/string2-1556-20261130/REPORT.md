# #1556 STRING-2: execution report (r1)

## 0. Status, authorization, pins

- **Stage.** Execution report, revision r1. It applies the three nits of the independent result review of r0 at `7fc8d71d` (ACCEPT-WITH-NITS): the classification of the breather lines (§3.1, §3.2, §9, §10), the scope of the C2-Q verdict (§5), and the standing of Theorem M under branch B3 (§4, §11). It then goes to the owner.
  - Paper-only: source reading, hand evaluation and hand proof. No computation was run.
  - No Lean, manuscript, ledger, registry or premise change is made. Nothing is adopted.
- **Plan.** PLAN.md and EVIDENCE.md rev2.1 at `28ddb10e`.
  - PLAN SHA-256 `94bc5659b84d62d1615eca2ca5073c6d1ca23a22145cfe1427fae1ac01d8779e`.
  - EVIDENCE SHA-256 `a23768693b1d41cbc8aee1772293c8527ea22ca84ef2b44ab9cbf2af971c91f0`.
- **Checkpoints.**
  - CP-1 (controls and commitments) at `4d9c0a0d4478779099952e6dda3bfd27fe857b27`.
  - CP-2 (reading of DY2) at `10a29790b1ac3401e534c833662c2cae5ee74df4`.
  - Both are in this unit's directory on `research/string2-1556-20261130`.
- **Execution authorization.** Owner `amaybaum`, #1556 comment 7284223479 (posted 2026-11-30T16:10:05Z), quoted: "STRING-2: Approve execution at `28ddb10e`. Q1 and Q2 are both YES: H-CG and the U(1) phase interpretation H-PH may be investigated provisionally. Q3 retains its dependency requirement, which OI-STRING's accepted result should now satisfy." and "Neither investigation adopts new physical posits into OI." Lane 6.
- **Reading R-γ0.** Owner `amaybaum`, recorded at #1556 comment 7284699050 (posted 2026-11-30T16:27:27Z), quoted: "Approve R-γ₀ for STRING-2. The starting curve must be the curve specified with each datum in advance, consistent with CP-1." and "This is a clarification of the intended geometric reference, not a relaxation of the transverse-motion requirement."
  - Safeguards, applied throughout:
    - the starting curve is never repositioned after observing the dynamics;
    - one interpretation is used for all candidates and controls;
    - the threshold 2r + 1 and the support witness are kept;
    - SK3 is applied to favourable starting geometries, including edge placement;
    - R-γ0 and its effect on the literal reading are documented (§1).
  - Further rulings:
    - preserve the stationary breather-line finding for independent review;
    - absence of transverse motion in the examined cases is not a general impossibility;
    - no additional computational search;
    - confinement alone does not establish string-like behaviour.
- **Precondition E-1.** OI-STRING's report at `c21bc3c3` is accepted (#1556 comment 7283687754, `amaybaum`, posted 2026-11-30T15:50:40Z). Branch B1 applies, with T_up(r) = 2r + 2 (PLAN §4). The report is not on `main`, so its use here is support off `main` (§11).
- **Pin.** `main` at `dac20314`. A5-PHYS report revision 1.1 at `5990f8fa` (under review).
- **Support layers used.**
  - *Hand proof*: a derivation in this report, not kernel-checked, not yet independently reviewed.
  - *Hand evaluation*: exact finite arithmetic done by hand.
  - *Corpus input*: a statement with its own corpus status.
  - *[background]*: external, not verified here.

## 1. Controls and the reading of DY2

**Controls.** KS1–KS5 and KS10–KS12 were reproduced by hand in CP-1 §1 before any verdict, and all pass.
- KS5(c)'s finite W1 segment and KS5(d)'s multi-step growth are cited at their [EC] layer (DV-1).
- D8 and D10 are usable. The unit outcome is not VOID.

**R-γ0 and the literal reading.**
- Read literally, PLAN D7 lets the family's initial curve γ_0 be chosen freely for each datum. Two consequences follow (CP-2 §1):
  - DY2 can be met by a one-site shift of the support;
  - KS5(a)'s RIGID answer would not be established.
- Under R-γ0, γ_0 is the curve stated with the datum in advance: the line for line data, the box-tube axis for box-tube data, and the curve carrying x(0) for the alternating data of §3.3.
- Then DY2 implies that, at the supported fibre, every point of Δ(T) lies at ℓ∞-distance ≥ r + 1 from f_0(s), outside the stated initial tube.

**A second gap, found in execution (§3.3).** D4 bounds the slope of γ_t in s but places no bound on |f_{t+1} − f_t|. Data that alternate between two separated static patterns therefore meet DY2 formally under R-γ0, without any transport. The skepticism pass flags this (SK2), and DY2 met only in this way is not credited. No label below depends on it.

## 2. Guard and preserved results

| Candidate | Statement level | P1 hypothesis circumvented or used |
|---|---|---|
| C1 | L0 (E1; W1 by KS4 reduction) | Fixed tube: inside P1 (REJECTED(P1)). Moving family: outside P1, decided by N-MOVE (§4) |
| C2 | L2 (H-PH readout) | Level |
| C3 | L0 (Q, U₂) | Linearity (rule outside 𝓛) |
| C4 | L2 (H-CG, H-PH) | Level |

- No statement asserts a contradiction of P1, so there is no GUARD-CONFLICT.
- P2 (light cone) holds for every object below; every support moves at most one site per tick.
- P4 and P3 are reported as costs in §§3–7.

## 3. Node C3: nonlinear stabilization

### 3.1 Q at c = 2^15, r = 1 (CP-1 CM-1 to CM-3)

| Object | ST1 | SL (r = 1, every t) | ST2 (P_min) | DY1 | DY2 (R-γ0) | Label |
|---|---|---|---|---|---|---|
| C3-Q-W1 (UNIV-1's W1 signal on its period-6 line) | All time: (u_6, u_7) = shift_{+2}(u_0, u_1), all values ternary (CP-1 KS5(b)) | **Fails** at τ ≡ 1, 4 (mod 6), where Δ(t) is the signal alone | Distant site: passes (period-4 one-site oscillator). Line hole: ternary for one period, a defect spreading along the line; UNDETERMINED beyond that | Yes: 2 sites per 6 ticks | RIGID: support on one line for all time, so the displacement at a supported fibre is ≤ 2r under every reading | CONFINED-NOT-STRING (NOT-SL, RIGID; ST2 UNDETERMINED) |
| C3-Q-W2s, no signal | All time: every line sum 0, so u_{τ+2} = −u_τ | Holds (gaps 2 ≤ 3, unbounded) | **FRAGILE**: the one-unit line change +1 → 0 leaves a permanent hole and a gap of 4 > 3. Off-line neighbour and distant site: pass. Two-unit diagnostic (distant site, value 2): spreads at t = 1 | **No** (frozen) | RIGID | CONFINED-NOT-STRING (NO-DY1, FRAGILE, RIGID) |
| C3-Q-W2s with UNIV-1's signal | All time: by hand (u_3, u_4) = −shift_{−1}(u_0, u_1), all values ternary; G is odd and the rule translation-invariant | **Fails**: at τ = 2 the active sublattice has zeros at 1 and 3, giving a gap of 6 > 3 | Not evaluated beyond the W2 base case | Yes: speed 1/3 | RIGID | CONFINED-NOT-STRING (NOT-SL, RIGID) |
| C3-Q-W2f (finite W2 segment) | All time: frozen, period 4 (CP-1 KS5(c)) | Holds for segments of length ≥ 24 | Not evaluated | **No** | RIGID | CONFINED-NOT-STRING (NO-DY1, RIGID) |
| C3-Q-P breather lines (§3.2) | All time (periodic orbit plus the plane-sector lemma) | Holds for members that are nonzero at every step and of width ≤ 3, for example (δ_0 − δ_1, δ_1 − δ_2). Fails for the (0, P) members, which pass through zero slices as W1's background does. (δ_0 + δ_1 + δ_2, shifted) spans four columns | Not evaluated | **No** (uniform along the line, stationary) | RIGID (support in fixed columns) | CONFINED-NOT-STRING (NO-DY1, RIGID; NOT-SL for the (0, P) members and for (δ_0 + δ_1 + δ_2, shifted), whose slice −δ_0 + δ_3 spans four columns; ST2 not derived) |

**DY2 for Q (R3-Q-DY2).**
- No transversally transporting datum was found among the 15 listed data of CP-2 §3.
- That list is the only search authorized. DY2 by transport is therefore **UNDETERMINED within the listed data**. This is not a statement that transverse motion is impossible in Q.
- DY2 is met formally by alternating data (§3.3), which is not credited.

### 3.2 The plane-sector lemma and the stationary breather lines (preserved for independent review)

- **Lemma P (plane sector), hand proof.** Let an RZ configuration (the deviation from c = 2^15, inside UNIV-1 Lemma 2.1's window) be zero off an axis plane Π and take values in {−1, 0, 1} on Π at times t − 1 and t.
  - At t + 1 it is zero off Π, and on Π it follows y_{t+1} = G(sum of the four in-plane neighbours) − y_{t−1}.
  - *Proof.* An off-plane site has exactly one neighbour in Π, so its neighbour sum lies in {−1, 0, 1}, G = 0, and its previous value is 0. A site in Π has its two off-plane neighbours at 0. ∎
  - The lemma applies while values stay ternary.
- **Reduction, hand proof.** For data on Π uniform along an in-plane axis e_2, the rule is y_{t+1}(k) = G(y_t(k−1) + y_t(k+1) + 2y_t(k)) − y_{t−1}(k), with k the coordinate along e_1.
- **Breathers, hand evaluation (CP-2 §3).** Twelve of the 15 listed data are stationary periodic orbits of the reduced rule (period 4 or 6) and stay ternary. Example: (δ_0 − δ_1, δ_1 − δ_2), with orbit {0:1, 1:−1}, {1:1, 2:−1}, {0:−1, 1:1}, {1:−1, 2:1}, period 4.
- **In Q these are infinite axis lines or ribbons in a plane, confined for all time.** They are stationary across the line and carry no content along it.
- **Relation to known objects.**
  - Lemma P is the proof of UNIV-1 Lemma 2.2 with "plane" in place of "line".
  - The period-4 members are the G ≡ 0 regime, where y(t + 1) = −y(t − 1). They are the decoupled inertness of KS3 and UNIV-1's period-4 memory block and frozen line, and SK2 applies to them.
  - The width-1 period-6 member (0, δ_0) is UNIV-1's W1 line background.
  - Only the width-2 and width-3 ribbons oscillating as one block, (0, δ_0 + δ_1) and (0, δ_0 + δ_1 + δ_2), are new to the corpus. Like W1's background, they pass through zero slices, so they fail SL at r = 1 (§3.1).
- **Class.** ELABORATING on UNIV-1 Lemma 2.2. No literature check was made.

### 3.3 U₂ (R3-U₂-DY2), on its parity-uniform backgrounds

- **(a) RIGID, hand proof, for every datum whose stated initial tube contains both initial slices.** Take γ_0 an axis line with Δ(0) ∪ Δ(1) ⊆ N_r(γ_0).
  - N_r(γ_0) is a box tube, which is closed (DELIVER-1 Lemma 2.3(a)).
  - By DELIVER-1 Theorem 2.2, supp y_t ⊆ cl₂(A_0) ⊆ N_r(γ_0) for all t.
  - So at any supported fibre ‖f_t(s) − f_0(s)‖_∞ ≤ 2r. This extends KS5(a) from box-tube closures to every datum inside its stated axis tube.
- **(b) NO-DY1, hand proof, for data bounded along γ.**
  - cl₂(A_t) = cl₂(A_0) ⊆ BB(A_0), where BB is the bounding box, which is closed and contains A_0.
  - So A_t ⊆ BB(A_0) for all t, and the support never leaves its initial bounding box. No content moves along γ with nonzero velocity.
  - For data unbounded along γ, DY1 is **UNDETERMINED**: closure invariance does not exclude a shifting periodic pattern whose closure is the whole tube.
- **(c) DY2 met only by alternation, hand evaluation.**
  - Take β = 0, x(0) = 1 on P_a = {(0, 0, 3k)}, x(1) = 1 on P_b = {(D, 0, 3k)}, D ≥ 3.
  - No site has neighbours in both sets, and no site has two neighbours in one set. Hence x(2) = 1_{P_a} and x(3) = 1_{P_b}, and the datum alternates with period 2.
  - With r = 1 and γ_0 = ℓ_a (the axis carrying x(0), stated in advance): SL holds at every t (gaps 3 ≤ 3, unbounded), and the family γ_t = ℓ_a (t even), ℓ_b (t odd) meets DY2 at t = 1 (displacement D ≥ 3).
  - The support never moves: each component is static and reappears every second step. **SK2 flag: not credited.** The same construction works in Q (period-4 alternation of ±P_a and ±P_b), also flagged.
  - Interleaved alternation on one line (spacing 6, offset 3) gives zero mean velocity along γ and is not credited as DY1.
- **Label.** CONFINED-NOT-STRING:
  - RIGID for data inside their stated axis tube;
  - NO-DY1 for data bounded along γ;
  - DY1 UNDETERMINED for extended data;
  - DY2 only by alternation (SK2).

### 3.4 C3: motivation, costs, mechanism label

- **CM-5 motivation, tested (SK4, A5-PHYS K7).** "A site registers its neighbourhood only in whole units of its finite alphabet …"
  - With the finer response unspecified, the statement yields only the existence of a dead zone for responses below one unit.
  - Q's threshold |s| ≤ 1 follows only when the finer response is s/3, the linear rule at α = 1/3. This is A5-PHYS's MS3 flag (provenance as a rounding of the linear rule).
  - Ledger (xv) concerns the observer's capacity, not a site's response. Citing it here is a transfer, not an independent motivation.
  - **Physical support: plausible mechanism stated; independent motivation not established.** The premise does not by itself imply confinement, which also needs closed geometry, background and amplitude (MQ1). SK4 does not fire.
- **P4 (isotropy), cost recorded.**
  - Every confined object on record and found here is pinned to lattice axes: Q's lines and plane ribbons, and U₂'s boxes.
  - The rejection criterion needs "every confined excitation", which is not shown, so C3 is not rejected.
  - [background], not verified: closed sets of 2-neighbour bootstrap percolation are unions of boxes. If verified, this would make U₂'s confined regions axis-aligned in general.
- **P3, M-8 regime cost (support off `main`, X4a).** A5-PHYS report §5.4 derives R_q's M-8 content in the amplitude regime 1 ≪ A ≪ q. Every confined Q object here lies in |y| ≤ 1, disjoint from it. U₂ has no M-8 account (not assessed).
- **H-BG.** Every Q result holds at c = 2^15. At c = 0 confinement fails (KS5(d)).
- **Mechanism label: CONFINED-NOT-STRING** (L0; rules Q at c = 2^15 and U₂; hypotheses H-R, H-BG; guard: outside linearity).
- **Support levels.**
  - Mathematical: consistent and productive for confinement. The only family new to the corpus is the block-oscillating ribbons (§3.2).
  - Physical: plausible mechanism, not independently motivated.
  - Empirical: P4 and M-8-regime costs; no distinctive consequence observed.

## 4. Node N-MOVE: E1 and moving tube families

**Theorem M (hand proof).** Let E1 have d ≥ 2 and α a unit, with nonzero finitely supported data (class (F)). For every tube family of PLAN D4 there is a finite t with supp x(t) ⊄ N_r(γ_t). The family may be a graph over a fixed axis with |f_t(s+1) − f_t(s)|_∞ ≤ 1 and arbitrary time dependence, or translates of a closed rectangle.

*Proof.* We use the landed Proposition (a) (light cone) and (b) (eventual growth), with c(u) = max_j |u_j|. OI-STRING also confirms both (A-a, A-b CONFIRMED), but the proof does not need that confirmation. Take γ_t a graph over the a_d-axis, transverse coordinate a_1.
1. By (b) with u = ±e_1, there are a constant C and, for t > T* (the larger transient), points p, q ∈ supp x(t) with p_1 ≥ t − C and q_1 ≤ −(t − C).
2. By (a) with u = e_1 ± e_d, p_1 ± p_d ≤ h_D(e_1 ± e_d) + t, so |p_d| ≤ K for a constant K. Likewise |q_d| ≤ K, using u = −e_1 ± e_d.
3. A point a ∈ N_r(γ_t) lies within ℓ∞-distance r of a curve point (f_t(s′), s′) with |s′ − a_d| ≤ r. By the slope bound, |a_⊥ − f_t(a_d)|_∞ ≤ 2r.
4. Hence p_1 − q_1 ≤ 4r + |f_t(p_d) − f_t(q_d)| ≤ 4r + 2K. This contradicts p_1 − q_1 ≥ 2t − 2C once t > max(T*, C + 2r + K).
5. Graphs over another axis use a transverse direction in place of e_1. For translates of a rectangle, N_r(γ_0 + v) has bounded diameter while p_1 − q_1 grows without bound. ∎

- **Layer.** Hand proof, from corpus inputs on `main` only: landed record §5.2 (a) and (b) (paper proof, one review, preserved). It therefore survives the B3 fallback. OI-STRING's re-derivation (accepted, off `main`) corroborates its inputs and is not a premise. Fixed tubes are the case γ_t = γ_0, consistent with P1.
- **Classes (X) and (P_{L_z}): UNDETERMINED.**
  - Theorem M's step 1 needs (b), which the landed record states for class (F).
  - OI-STRING's Theorem 1 gives one advancing front for class (X), which a family moving at speed 1 can follow.
  - The z-invariant reduction carries a centre term (outside 𝓛), so the CM-4 stop applies.
  - The corpus has a moving confined E1 solution at d = 1 (K5, x(t) = δ_t), so the question is not empty.
- **Class.** NEW: P1's fixed-tube no-go extends to moving families for class (F), d ≥ 2. New to the corpus; no literature check was made.

## 5. Node C2: conserved winding under H-PH (L2 by construction)

- **Lemma W (R2-0, hand proof).** Let λ be a closed loop outside N_r(γ). Suppose that at times t and t + 1 every link of λ has representative difference of modulus ≤ εq, and every site of λ changes by at most δq, with 2ε + 2δ < 1. Then the windings of λ at t and t + 1 are equal integers.
  - *Proof.* Write c_i for the representative of x_{t+1}(i) − x_t(i), so |c_i| ≤ δq.
  - For a link i → j, rep d_{t+1} − rep d_t − (c_j − c_i) ≡ 0 (mod q), and its modulus is ≤ (2ε + 2δ)q < q. So it is 0.
  - Summing around λ, the c terms telescope.
  - The winding is an integer because Σ rep d ≡ Σ d ≡ 0 (mod q).
  - Plaquettes with all links outside N_r(γ) have modulus ≤ 4εq = q/2 < q and hence winding 0, so the winding is the same for all encircling loops outside the tube. ∎
  - At ε = δ = 1/8 (CP-1), admissibility A implies conservation. Conservation is derived, not assumed, and holds only while A holds.
- **ST1 under E1 (R2-E1), hand evaluation.** Datum V of CM-6 at q = 64 (r = 4, winding +1 on loops at radius ≥ 5; admissible at t = 0 and t = 1).
  - At t = 2, x(2) − x(1) ≡ (6α − 2)v(i) + αL(i) (mod q), where L(i) = Σ_j rep(v(j) − v(i)).
  - Site i = (7, 2): v = 3, with neighbour values 2 (at (8,2)), 3 (at (6,2)), 4 (at (7,3)), 1 (at (7,1)) and 3, 3 (along a_3). So L = −2.
  - For α = 1 the change is 4·3 − 2 = 10 > q/8 = 8.
  - For α = 43 (= 3^{-1} mod 64, the normalization α = 1/d at d = 3) the change is 43·(−2) ≡ −22, and |−22| > 8.
  - A is left at t = 2 at a site outside N_4(γ_0). **Members (64, 1) and (64, 43) are REJECTED.** Other members (q, α) are UNDETERMINED: no general argument was found.
- **ST1 under Q (R2-Q), hand evaluation.** Q at q = 2^16, x = c + v with c = 2^15.
  - On the ray θ = π, c + v crosses q, so the representatives jump.
  - Site i = (−7, 0) has x = 0. Its neighbours are 0, 0 (along a_1), 64056 (at (−7,1)), 1480 (at (−7,−1)) and 0, 0 (along a_3). The sum is q.
  - So x(2)(i) = ⌊(q + 1)/3⌋ − 0 = 21845. The per-tick change is 21845 > q/8 = 8192, while every link difference of V there is ≤ 1480.
  - **C2-Q is REJECTED for datum V.** Q acts on representatives, not on phases, and every configuration with nonzero winding has a representative jump on each encircling loop. That such a jump breaks A is shown here only for datum V.
- **REPRESENTATIONAL.** KS10 shows the winding changes under k ↦ uk. H-PH fixes the identification by a readout choice (SM:811), not by a physical premise, so the flag applies to every C2 verdict.
- **Label.** At L2, conditional on H-PH: REJECTED for C2-Q and for C2-E1 members (64, 1) and (64, 43); UNDETERMINED for the other C2-E1 members. Flag REPRESENTATIONAL. No EFFECTIVE-STRING. P6 is not reached, since no tension or density is derived.

## 6. Node C1: collective excitations

- **L0.**
  - Fixed tubes: REJECTED(P1) under B1, for E1 and for W1 members whose linear part is in 𝓛 (KS4).
  - Moving families, class (F): REJECTED by Theorem M.
  - Moving families, classes (X) and (P_{L_z}): UNDETERMINED (§4).
- **L2 (R1-L2), on the lattice lift x(t+1) = (1/3)Σ_nn x(t) − x(t−1).**
  - **Dispersion, hand proof.** cos ω = (cos k_1 + cos k_2 + cos k_3)/3. Every critical point of the cosine sum with sin ω ≠ 0 has zero group velocity. At (π, π, 0), cos ω = −1/3: a transverse extremum of ω at nonzero frequency.
  - The homogeneous continuum wave equation has no such point. So a continuum local-energy-decay result does not cover the lattice lift, and **the rejection criterion is not met by citation**.
  - The continuum result was therefore not checked or used (DV-9).
  - Persistence of a packet near (π, π, k_3) for times > 4r, and its SL, ST and DY, would need dispersive estimates not derived here. **UNDETERMINED.**
  - The heuristic spreading time is of order r², not a result.
  - P3 cost (X4a): under H-bridge no scalar Z/q linear or affine member supplies this lift (A5-PHYS report §5.1), so the L2 object rests on W3's posited lift.
- **Label.** L0: REJECTED, (F) and fixed tubes; UNDETERMINED(N-MOVE-X), moving (X) and (P_{L_z}). L2: UNDETERMINED(R1-L2 persistence).

## 7. Node C4: coarse-graining (L2; H-CG, H-PH)

- **Datum T** (CM-7, r = 1, b = 3). Values stay in {0, q/2}, since α is odd. The solution is E1 mod 2 with α ≡ 1. By z-invariance, it is the 2D rule y(t+1) = Σ_{4 nn} y(t) + y(t−1) (mod 2), with y(0) = 0 and y(1) the 3 × 3 block.
- **Π-C.** The cubes are 3 × 3 × 3, aligned so that N_1(γ_0) is one cube column (DV-7). A cube deviates iff its mean of (−1)^y is below 3/4, that is, iff at least 2 of the 9 sites of its square carry 1.
- **Hand evaluation.** y(2) = A·B (mod 2) is 1 at (±1, 0), (0, ±1), (±2, 0), (±2, ±1), (0, ±2), (±1, ±2).
  - The central cube (4 ones) and the four adjacent cube columns (3 ones each) deviate. At t = 2 the Π-C deviation support spans [−4, 4] in a_1, outside every translate of N_1.
  - In general, the column a_1 = t carries ones at (t, −1), (t, 0), (t, 1), since exactly one walk of length t − 1 from the block reaches each. So the cube containing them deviates at every t.
  - The coarse feature spreads with the native front at one site per tick.
- **Label.** At L2, conditional on H-CG and H-PH: REJECTED for C4-E1 with datum T. The feature does not persist as a localized line: it fails at t = 2 < 4(2r + 3) = 20. Other data and rules were not tested.
- This is consistent with D10: the native deviation fails XT relative to the fixed tube by t ≤ 2r + 4 = 6.

## 8. Unit outcome (first match, PLAN §6)

| Clause | Check | Result |
|---|---|---|
| U0 | KS1, KS2, KS11, KS12 | Pass |
| U1 | Branch | B1 |
| U2 | NATIVE-STRING | None |
| U3 | EFFECTIVE-STRING | None |
| U4 | CONFINED-NOT-STRING present, no STRING | **Yes (C3)** |

**Unit outcome: U4, CONFINEMENT-WITHOUT-STRING.**
- C3 has native confinement for all time in Q (lines, plane ribbons) and in U₂ (stated axis tubes). Each object lacks at least one of SL, DY1, ST2 and transport DY2. Transport DY2 is UNDETERMINED within the listed data, and DY2 by alternation is not credited.
- C1 is REJECTED at L0 for (F) and for fixed tubes, and UNDETERMINED otherwise.
- C2 and C4 are REJECTED for the members and data shown, and UNDETERMINED otherwise.

No label is a statement about S1′ beyond these mechanisms, members and levels. Confinement alone is not presented as string-like behaviour.

## 9. Skepticism pass (PLAN §7)

| Flag | Finding |
|---|---|
| SK1 horizon | Every ST1 above is an all-time proof. W1's ST2 is UNDETERMINED |
| SK2 inertness | W2, W2f, the breather lines and U₂'s bounded data are stationary or frozen (NO-DY1). The period-4 breather members are the decoupled G ≡ 0 regime (as KS3). DY2 by alternation in U₂ and Q is flagged and not credited |
| SK3 tuning | Backgrounds, radii, data and routes were fixed in PLAN, CP-1 and CP-2. γ_0 is the curve carrying the stated data (R-γ0); no edge placement was used. Two choices were made at execution time and are disclosed: the step-3 list (DV-5) and the Π-C alignment (DV-7). W2 with signal fails SL at the committed r = 1 and would pass at r = 3; this is not used |
| SK4 target-citing | C3's motivation does not imply confinement by itself. It depends on the linear finer response (MS3) |
| SK5 representation | Confinement statements are invariant under site-uniform relabelling (Δ is preserved). C2 carries REPRESENTATIONAL |
| SK6 preserved content | P2 holds throughout. P4 cost (axis pinning). M-8 regime cost (X4a) |
| SK7 scope loophole | None. No degenerate member is used |
| SK8 relabelled spreading | C4's feature follows the spreading native front: rejected on that ground |

## 10. Productivity (§A.31) and items for the owner

- **Gem.** Several facts here are strictly stronger than those known before the argument, and they constrain S1′ for the named mechanisms:
  - Theorem M;
  - Lemma W, with the witnesses that the α = 1 and α = 3^{-1} members and Q leave admissibility at t = 2;
  - C4's spreading;
  - the inapplicability of the continuum citation to the lattice lift;
  - the two gaps in DY2 (§1).
- **ELABORATING, not among the facts above.** Lemma P and the breather lines (§3.2), of which only the block-oscillating width-2 and width-3 ribbons are new to the corpus.
- **§A.31 class.** NEW, reported to the owner. Novelty is "new to the corpus" only, since no literature check was made.
- **Assumption-watch.**
  - (i) D4 places no time-continuity bound on tube families.
  - (ii) Q's dynamics on representatives is incompatible with the H-PH phase reading at a vortex.
  - (iii) Lattice zero-group-velocity points invalidate continuum dispersion citations for the lift.
- **For the owner** (no correction made here):
  - the D4/DY2 alternation gap;
  - preservation of the breather-line finding for review (as ruled);
  - #1556's stale planning block (EVIDENCE O6).

## 11. Hypotheses, deviations, trace, invariants, stop record

**Hypotheses** (none adopted):

| Hypothesis | Status | Used by |
|---|---|---|
| H-BG | Open | C3 |
| H-R | Named | C3 |
| H-PH | Investigative (owner) | C2, C4 |
| H-CG | Investigative (owner) | C4 |
| H-bridge | Unproved | C1 at L2 |
| R-γ0 | Owner reading | Every DY2 |

**Deviations.**
- DV-1 to DV-4: as in CP-1.
- DV-5 and DV-6: as in CP-2.
- **DV-7.** The Π-C cube alignment, which neither PLAN nor CP-1 fixes, was set to the one in which N_1(γ_0) is one cube column. It was fixed before evaluation. Under any alignment, at least two of the three front ones (t, −1), (t, 0), (t, 1) lie in one cube square, so the cube containing them deviates, and the C4 verdict does not depend on the alignment.
- **DV-8.** C2-E1 is rejected only for the members (64, 1) and (64, 43); no general witness was found.
- **DV-9.** The continuum [background] result of R1-L2 was not checked, being inapplicable to the lattice lift.
- No computation was run.

**Off-`main` trace (§A.42 item 8).**

| Reference | Claim | Classification |
|---|---|---|
| OI-STRING report `c21bc3c3` (accepted, #1556 comment 7283687754) | B1, T_up = 2r + 2, Theorem 1 (D10's bound in §1 and §7; C1's fixed-tube rejection in §6). Theorem M (§4) does not use it: it rests on the landed (a) and (b), on `main`, and survives the B3 fallback | Support off `main`, a gap. Closed by landing OI-STRING's report before this one; otherwise the affected verdicts narrow to branch B3 (landed record only) |
| A5-PHYS report `5990f8fa` (under review) | P3 costs in §3.4 and §6 | Support off `main`, a gap. Otherwise these costs read "not assessed" |
| CP-1 `4d9c0a0d`, CP-2 `10a29790` | Controls, commitments, list, reading | On this unit's branch; land with this report |
| #1556 comments 7284223479 and 7284699050 | Authorization; reading | Owner decisions, quoted in §0 with their records (#1556 comments 7284223479 and 7284699050) |
| UNIV-1, DELIVER-1, MEAS-Q on `main` | Corpus inputs | Support on `main` |

**Invariants.**

| # | Checkpoint | Result |
|---|---|---|
| I2 | Hypothesis table above | Met |
| I3 | Controls in CP-1 before any verdict | Met |
| I5 | Guard table, §2 | Met |
| I6 | Every verdict carries one level; no L0 no-go is restated at L2 | Met |
| I7 | Branch B1, report `c21bc3c3`, accepted | Met |
| I8 | Trace above | Met |

**Stop record.**
- **C2-E1, general (q, α):** UNDETERMINED; no general argument.
- **C1 at L2:** dispersive estimates not derived.
- **N-MOVE (X), (P):** stopped; reduction outside 𝓛.
- **Q DY2 by transport:** listed data exhausted; search beyond is computation C-2, not authorized.
- **W1 ST2:** followed one period.
- **U₂ DY1 for extended data:** not derived.

Every candidate has a label at each level it states, and the skepticism pass is recorded. Nothing beyond PLAN §3 was opened. String-theory correspondence is not opened (PLAN §10).
