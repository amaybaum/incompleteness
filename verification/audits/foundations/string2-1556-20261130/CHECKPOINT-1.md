# #1556 STRING-2 execution: checkpoint CP-1 (controls and pre-argument commitments)

## 0. Status

- **Stage.** First execution checkpoint. It records:
  - the hand reproduction of the controls (PLAN §5; invariant I3);
  - every choice the plan leaves to the report that a later stage depends on: radii, data, classes, routes, the order of nodes and one stated motivation.

  It precedes every candidate argument. No candidate verdict is given here.
- **Plan.** PLAN.md rev2.1 and EVIDENCE.md rev2.1 at `28ddb10e`.
  - PLAN SHA-256 `94bc5659b84d62d1615eca2ca5073c6d1ca23a22145cfe1427fae1ac01d8779e`.
  - EVIDENCE SHA-256 `a23768693b1d41cbc8aee1772293c8527ea22ca84ef2b44ab9cbf2af971c91f0`.
- **Execution authorization.** Owner `amaybaum`, recorded at #1556 comment 7284223479 (posted 2026-11-30T16:10:05Z), quoted: "STRING-2: Approve execution at `28ddb10e`. Q1 and Q2 are both YES: H-CG and the U(1) phase interpretation H-PH may be investigated provisionally. Q3 retains its dependency requirement, which OI-STRING's accepted result should now satisfy." and "Neither investigation adopts new physical posits into OI." Lane 6.
- **Precondition E-1.** OI-STRING's report at `c21bc3c3` is accepted (#1556 comment 7283687754, `amaybaum`, posted 2026-11-30T15:50:40Z). Branch B1 applies with T_up(r) = 2r + 2 (PLAN §4). The report is not on `main`, so every use of it is support off `main` (EVIDENCE X3), to be closed before landing.
- **Named hypotheses in force.**
  - H-PH and H-CG: investigative only, carried as conditions into every result that uses them. Under H-PH, conservation of winding and stability are derived from the candidate dynamics, not assumed.
  - H-BG and H-R (C3); H-bridge (C1 at L2).
  - No premise is adopted.
- **Computation.** None was run. Every reproduction below is a hand evaluation or a hand proof.

## 1. Controls (PLAN §5), reproduced before any verdict

| Control | Reproduction | Result |
|---|---|---|
| KS1 | E1 with x(0) = 0, x(1) = δ_0 gives x(t) = P_{t−1}(A)δ_0, where A is the nearest-neighbour sum, P_0 = 1, P_1 = αA and P_{n+1} = αA P_n − P_{n−1}. P_n has leading term α^n A^n and other terms of degree ≤ n − 2. Exactly one walk of length t − 1 reaches (t − 1)e_1, so the coefficient there is α^{t−1}, a unit. Hence h_{x(t)}(e_1) = t − 1: inside Tube_r through t = r + 1, outside at t = r + 2 | PASS |
| KS2 | y(0) = x(r + 1), y(1) = x(r), with fronts at r and r − 1, so D ⊆ Tube_r. The reversed sequence of a solution of the second-order form is a solution, so y(s) = x(r + 1 − s) for 0 ≤ s ≤ r + 1 and y(r + 1) = 0. The solution w(k) = −x(k) has w(0) = 0 = y(r + 1) and w(1) = −x(1) = y(r + 2), so y(r + 1 + k) = −x(k). Its front is at k − 1 ≤ r exactly while s ≤ 2r + 2; exit at s = 2r + 3. Not confined | PASS |
| KS3 | α = 0 gives x(t + 1) = −x(t − 1), so x(t + 2) = −x(t) and x(t + 4) = x(t). Every slice is ±x(0) or ±x(1): confined in every tube containing D. No content moves (DY1 fails). The lift x(t + 1) = −x(t − 1) has no k-dependence and no propagation (M-8 fails). Outside 𝓛 | PASS |
| KS4 | S1 on the ring of four sites over Z/5, with x(0) = x(1) = (0,0,0,0) and y(0) = (0,0,0,0), y(1) = (1,0,0,0). By hand: x(2) = (1,1,1,1), x(3) = (3,3,3,3); y(2) = (1,2,1,2), y(3) = (4,3,0,3). The difference z = y − x is z(1) = (1,0,0,0), z(2) = (0,1,0,1), z(3) = (1,0,2,0), and it satisfies z_i(t+1) = z_{i−1}(t) + z_{i+1}(t) − z_i(t−1) at t = 1 and t = 2 at all four sites. In general, subtracting the two update equations cancels the offset | PASS |
| KS5(a) | U₂, data whose cl₂(A_0) is the box tube N_r(γ_0) = [−r, r]² × Z on a parity-uniform background. A site outside the box tube has at most one neighbour inside, so the tube is closed (DELIVER-1 Lemma 2.3(a)). Theorem 2.2's step, by hand: if A_t lies in a closed D, a site i outside D has y_{t−1}(i) = 0 and neighbour sum ≤ 1, so y_{t+1}(i) = g(≤ 1) ⊕ 0 = 0. Hence Δ(t) ⊆ N_r(γ_0) for all t ≥ 0. A fibre at s meeting Δ(t) meets N_r(γ_0) and N_r(γ_t), so ‖f_t(s) − f_0(s)‖_∞ ≤ 2r: RIGID | PASS |
| KS5(b) | Q at c = 2^15, UNIV-1's W1 datum on Ze_1 with o = 0: previous slice −1 at odd sites except +1 at 3; current slice −1 at 2 and +1 at 4, 0 elsewhere. Lemma 2.1, by hand: 3 \| 6c, so x(t+1) = c + y(t+1) while \|y\| ≤ 1. Lemma 2.2, by hand: an off-line site has at most one line neighbour, so its sum is in {−1, 0, 1}, G = 0 and it stays at c. By hand on the line, with G(−2) = −1, G(−1) = G(0) = G(1) = 0 and G(2) = 1, writing u_τ for the active sublattice at step τ (odd sites at even τ): u_2 = 1 except −1 at 3; u_3 = 1 except −1 at 4; u_4 = 0 except +1 at 3 and −1 at 5; u_5 = −1 except +1 at 4; u_6 = −1 except +1 at 5; u_7 = 0 except −1 at 4 and +1 at 6. So (u_6, u_7) is (u_0, u_1) translated by +2, every value is in {−1, 0, 1}, and the background follows z_{τ+1} = z_τ − z_{τ−1} with period 6. By translation invariance this holds for all τ on the infinite line. Measured from c, Δ(t) lies on the line, and the signal moves by 2 per 6 ticks (DY1) | PASS |
| KS5(c) | Finite W2 segment, by hand: inside, each site's two line neighbours carry consecutive alternating values ±1, so the sum is 0; at an end the sum is ±1; just outside, one neighbour gives ±1. Hence G = 0 everywhere, u_{τ+2} = −u_τ, and the segment is frozen with period 4 for all time (DY1 fails). Finite W1 segment: cited at its layer, UNIV-1 [EC E6a], not hand-reproduced (deviation DV-1) | PASS (W2 by hand; W1 by citation) |
| KS5(d) | Q at c = 0, by hand for one step. A site at value 2 among zeros gives each neighbour sum 2, so ⌊3/3⌋ − 0 = 1: all six neighbours change. A deviation −1 is represented as q − 1, giving ⌊q/3⌋ = 21845 at each neighbour: not confined. Growth at the light-cone speed over many steps is cited at its layer, UNIV-1 [EC C1, C2] (deviation DV-1) | PASS (one step by hand) |
| KS5(e) | x(t+1)(i) = ⌊(5c + r + 1)/3⌋ − c mod q. With r = c + 2, ⌊(6c + 3)/3⌋ − c = c + 1 (perturbed); with r = c + 1, ⌊(6c + 2)/3⌋ − c = c (not perturbed). At c = 2^15 = q/2 the same holds mod q | PASS |
| KS10 | q = 8. Values 0, 2, 4, 6 give differences 2, 2, 2, 2 (6 → 0 is 2): sum 8, winding +1. Under k ↦ 3k the values are 0, 6, 4, 2, with differences −2 each: winding −1. Values 0, 4, 0, 4 give differences of exactly 4 = q/2: sum +16 in the convention (−q/2, q/2] and −16 in the convention [−q/2, q/2), so the winding is convention-dependent | PASS |
| KS11 | By KS1's leading-term argument at d = 3, the coefficient of x(r + 3) at (r + 2)e_1 is α^{r+2}, a unit. That site is at ℓ1-distance 2 from N_r(γ_0) = Cyl_r, so XT fails at t = r + 3 ≤ 2r + 4 | PASS |
| KS12 | Block rule (UNIV-1 checks, `bbm_step`): a lone particle in a block moves to the opposite corner; the partition shifts by (1, 1) on odd t. Particle at (4, 4): at t = 0 it is the corner with even coordinates of its block and moves to (5, 5); at t = 1 the shifted partition places it again at its block's corner with coordinates ≡ t mod 2, and it moves to (6, 6). The row {(4, 4 + 4k) : k ∈ Z}: particles in the same row are 4 apart in a_2, so never in one block. Each moves by (1, 1) per tick, and the configuration at t is {(4 + t, 4 + t + 4k)}. With γ_t = {a_1 = 4 + t} and r = 2: SL at every t (gaps 4 ≤ 5, unbounded); ST1 (the stated class is invariant); DY1 (speed 1 along γ_t); DY2 (f_5 − f_0 = 5 = 2r + 1, with Δ(5) meeting the fibres a_2 = 9 + 4k); DY3 (x_k(t) = x_k(0) + t(1, 1)). ST2, reported as found: removing the particle at (4, 4) (a one-unit change in N_2(γ_0)) leaves a gap of 8 > 2r + 1 in every later row. Outside the ball of radius 7 about (4, 4) the gap persists, so SL fails for Δ′(t) \ B(t): FRAGILE. KS12 does not cover ST2 (PLAN D8) | PASS (FRAGILE reported) |

**All controls pass.** D8 and D10 are usable as written. The unit outcome is not VOID on account of the controls.

**Observation from KS5(b), recorded for C3 (not a verdict).** SL (PLAN D5) is evaluated on single slices Δ(t). On W1's line, both line sublattices are at c at the steps τ ≡ 1, 4 (mod 6), except for the signal's two sites. At those steps Δ(t) is the signal alone. W2's background is nonzero on its active sublattice at every step.

## 2. Commitments (fixed before any candidate argument)

**CM-1. Backgrounds.**
- E1 (C1, C2, C4, N-MOVE): b = 0.
- Q: c = 2^15, with c = 0 as the control (PLAN §3).
- U₂: the sixteen parity-uniform backgrounds (PLAN §3).
- C2 data are phase fields about b = 0 (E1) or c = 2^15 (Q), read under H-PH.

**CM-2. Radii.**

| Object | Radius |
|---|---|
| Q line objects (W1, W2) | r = 1 |
| U₂ | the r of the box tube or tube family stated with each datum |
| C2 | r = 4 |
| C4 | r = 1, so cubes of side b = 3 |
| C1 at L2 | evaluated for every r ≥ 1 |

C1 at L2 is rejected only if PLAN §3's criterion holds at every r ≥ 1. "Every transversely localized solution" includes every r.

**CM-3. Classes, stated in advance.**
- **C3-Q-W1:** the W1 datum of KS5(b), its translates along the line and its mirror image, on Ze_j for any axis j.
- **C3-Q-W2s:** W2 data on an infinite axis line, with or without UNIV-1's W2 signal.
- **C3-Q-W2f:** finite W2 segments (KS5(c)).
- **C3-Q-P:** the plane sector. An RZ configuration (deviation from c = 2^15) that is zero off one axis plane, with values in {−1, 0, 1} on the plane at both slices.
- **C3-U₂:** all data on the sixteen backgrounds, divided into box-tube data (KS5(a)) and the rest.
- **C2-E1(q, α):** E1 at d = 3, q ≥ 8, α a unit, with the datum V of CM-6.
- **C2-Q:** Q at q = 2^16 with the datum V of CM-6.
- **C4-E1:** E1 at d = 3, q even, α a unit, with the datum T of CM-7.

**CM-4. Routes, fixed before any argument.**
- **R3-Q-ST1.** ST1 for C3-Q-W1 and C3-Q-W2f by the hand proofs of KS5(b) and KS5(c). For C3-Q-W2s, the same route, by hand over one period of the signal (UNIV-1 [EC E2] for comparison only).
- **R3-Q-ST2.** P_min and the two-unit diagnostic on C3-Q-W1 and C3-Q-W2s, by hand. Perturbations: one line site, one off-line neighbour of the line, and one site at ℓ1-distance ≥ 3. Each is followed for one period, and further only while the evaluation stays within {−1, 0, 1} on a stated set; otherwise the item stops UNDETERMINED.
- **R3-Q-DY2.**
  - Step 1: a plane-sector lemma for C3-Q-P, by the argument of UNIV-1 Lemma 2.2. An off-plane site has exactly one plane neighbour.
  - Step 2: a line excitation in the plane that is uniform along an in-plane axis reduces to a one-dimensional rule with a centre term, y_{t+1}(k) = G(y_t(k−1) + y_t(k+1) + 2y_t(k)) − y_{t−1}(k).
  - Step 3: a hand check of at most 20 explicitly listed ternary data of width ≤ 3 for a translating pattern. A pattern found gives a candidate for DY2; none found leaves DY2 UNDETERMINED. A search beyond the listed data is computation C-2, not authorized.
- **R3-U₂-DY2.** Hand derivation from DELIVER-1 Theorem 2.2 (cl₂(A_t) = cl₂(A_0) for all t). It tests whether any datum confined to a tube family (PLAN D4) can have a displacement ≥ 2r + 1 at a supported fibre, first for straight axis-parallel families and then for bounded-slope families.
- **R-NM (node N-MOVE).**
  - Class (F), d ≥ 2: from the landed record's Proposition (b) (eventual growth in every direction u; confirmed by OI-STRING, A-b) and the light cone (a). Together they put the convex hull of supp x(t) within a bounded distance of t times the octahedron. The hull is then compared with the reach of a tube N_r(γ_t) about a bounded-slope graph or a translated rectangle.
  - Classes (X) and (P_{L_z}): one hand attempt. If it needs a rule outside 𝓛 (the z-invariant reduction carries a centre term) or a computation, the item stops UNDETERMINED.
- **R2-0 (C2, H-PH).** A hand derivation, from the definitions, of whether admissibility A on an encircling loop at times t and t + 1 implies equal winding at those times. It is not assumed.
- **R2-E1, R2-Q (C2 ST1).** By hand, the change from t = 1 to t = 2 of V (CM-6) at one site outside N_4(γ_0) away from the branch cut and at one site next to the cut. A change of modulus > q/8 at an admissible site is a witness that A is left. If no witness is found, ST1 is attempted as a proof.
- **R1-L2 (C1 at L2).**
  - The lift is the SM:224 form at α = 1/3, x(t + 1) = (1/3)Σ_nn x(t) − x(t − 1), real-valued on Z³, with z-invariant data supported in N_r(γ_0).
  - Energy density e_i(t) = x_i(t)² + x_i(t−1)² − x_i(t−1)·(A x(t))_i with A = (1/3)Σ_nn, so that Σ_i e_i is the conserved energy of SM:296 at α = 1/3.
  - The rejection criterion is decided by a cited [background] result on the homogeneous linear wave equation, checked before use (PLAN §3).
  - A hand derivation of the lattice dispersion (points of zero group velocity) is used only to decide whether that continuum result covers the lattice lift. If it does not, the criterion is not met by citation. The node then proceeds to SL/ST/DY on the lattice by hand, or stops UNDETERMINED.
- **R4 (C4).** By hand, of the Π-C deviation support of the datum T (CM-7) for 0 ≤ t ≤ 4(2r + 3) + 1 = 21. The window W is [0, 21]. Π-C's threshold 1/4 and b = 3 are as in PLAN. If hand evaluation is not feasible, the item stops UNDETERMINED (computation C-3, not authorized).

**CM-5. C3's physical motivation, stated before its target-citing test (PLAN §3, SK4).** "A site registers its neighbourhood only in whole units of its finite alphabet (finite resolution of each site, cf. ledger (xv)); a response computed at finer resolution is therefore rounded, and a response below one unit is lost." It is tested in the report against A5-PHYS K7: whether the statement, with every reference to a group operation, a distinguished state or linearity removed, still yields the threshold. It is also tested for whether its "response computed at finer resolution" is the linear rule (A5-PHYS report §7, MS3).

**CM-6. C2 datum V (r = 4).**
- x(0) = x(1) = v, where v(a) = ⌊q·θ(a_1, a_2)/(2π) + 1/2⌋ mod q outside N_4(γ_0), and 0 inside.
- θ is the polar angle in [0, 2π), with the branch cut on the ray θ = 0.
- γ_0 is the a_3-axis.
- E1: q ≥ 8, α a unit. Q: q = 2^16, measured from c = 2^15, with v added to c.

**CM-7. C4 datum T (r = 1).** x(0) = 0, and x(1)(a) = q/2 for a ∈ N_1(γ_0), 0 elsewhere (class (X), z-invariant). The rule is E1 at d = 3, q even, α a unit.

**CM-8. Order of nodes (depth-first, §A.12; highest decision value first).**
1. C3: R3-Q-ST1, R3-Q-ST2, R3-Q-DY2, R3-U₂-DY2. These decide U2.
2. N-MOVE (R-NM).
3. C2 (R2-0, R2-E1, R2-Q).
4. C1 at L2 (R1-L2).
5. C4 (R4).

Each node is closed by its stated check, with its verdict recorded at the node, before the next node starts.

## 3. Deviations disclosed

- **DV-1.** Two parts of KS5 are cited at their [EC] layer on `main` and not reproduced by hand: KS5(c)'s finite W1 segment, and KS5(d)'s growth over many steps. Each control's known answer is unchanged, and every hand-reproducible part passes.
- **DV-2.** CM-2 to CM-7 fix radii, data, classes and routes that the plan leaves to the report ("a stated class", "a stated window", "stated in advance"). They are fixed here, before any argument, so that SK3 (tuning) can be checked against this commit.
- **DV-3.** R1-L2 adds a hand dispersion check to decide the scope of the cited continuum result. The plan's decision method (a cited [background] result) is kept, and the dispersion check cannot by itself reject C1.
- **DV-4.** None other. No computation was run. No premise is adopted.

## 4. Next stage

After this checkpoint is committed, execution proceeds in the order of CM-8. The next checkpoint is required only if a route of CM-4 must be changed before its node is decided. Otherwise the remaining output is the report (PLAN, Output).
