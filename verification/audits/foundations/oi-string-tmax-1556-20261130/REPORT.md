# #1556 OI-STRING T_max unit: execution report

## 0. Status, authorization, pin

- **Stage.** Execution report of the accepted plan, for independent non-author result review and then the owner. Paper-only: hand derivation and source reading. No computation was run, and no Lean, manuscript, ledger or premise change is made.
- **Execution authorization.** Owner decision recorded at #1556 comment 7282546438 and #914 comment 7282543616 (`amaybaum`, 2026-11-30T15:08:10Z): "Also approve OI-STRING execution under its existing accepted plan at e29c73a6, using lane 5. This can establish the mathematical baseline while STRING-2 is being planned." No new physical premise is introduced (§6).
- **Plan.** The owner's decision approves execution "under its existing accepted plan at e29c73a6" (rev2, `e29c73a6c36edd946d39981bc3383d3e30a33187`). The coordinating session relayed that the three non-blocking nits of the plan's acceptance be applied before the argument, as rev2.1. Rev2.1 differs from rev2 only by those three nits (the source of the sumset form in N1 and N2 × Π-V, the time reading of Π-M, and the scope of the Π-V containment condition) and its revision labels; the decision rules, controls, routes and stop conditions are byte-identical. Every verdict of this report is the same under rev2: the nits touch only Part C, where the Π-V derivations of §4 hold for the rev2 wording (Proposition A gives the sumset form either way), and the Π-M cells are UNDETERMINED under either time reading, since each needs the native-to-φ map.
- **Plan files on the branch.** The rev2.1 files are on `research/oi-string-tmax-1556-20261130` at commit `f0947fb39b7a8957b2c2d721aeb8a6dfdc49b97f`, whose parent is the commit that first carried this report (`2fe3469a`); they reached the branch after the report commit. Rev2.1 was first committed as a sibling of `2fe3469a` (same parent `e29c73a6`, same commit timestamp) that was not pushed and is not in the repository. Commit history therefore does not show rev2.1 predating the argument.

| File | rev2 blob at `e29c73a6` | SHA-256 rev2 | rev2.1 blob at `f0947fb3` | SHA-256 rev2.1 |
|---|---|---|---|---|
| PLAN.md | `f55ea479dd17e0d2fc2c18916794a8425898a4c3` | `ab5e1cba637379e52eb2f121ba62ed5546a74fdf3f4a46934d0562bd4e37e097` | `6595434e1420418ac43839c46617df59a79796a9` | `3c23c1fabc822432d78d5c45aa3876a4d94746fc71f178a672636b67d0456a18` |
| EVIDENCE.md | `add9158a8dc97033e14fd86a55eac54a0abb149e` | `15cb26fa60ed6a57a72b4c75096f7a386f7ff59a2a1072226a47acceb86a323e` | `8df32685332f44ad2193900ac86f327eeeac69e1` | `9f73d74898ebffcfea648a73ac79cc4f5b1c062037cc873ba21d8f4159e819e0` |

  The plan executed is PLAN.md rev2.1 as it stands at `f0947fb3` (I6).
- **Deviation from the plan.** The bounded literature check that the plan requires before a novelty claim (PLAN, Productivity test) was not made. The novelty claim of §3.4 is accordingly limited to "new to the corpus", the limit the plan states for an unchecked claim.
- **Pin.** `main` at `73341899b6b1d65c7ca9b60b763b18e5c9c93102`, as the plan fixes it (I11); line citations resolve there. The plan states no re-pin rule, so the pin is kept. `main` has since moved to `dac20314`; between the two commits no cited line of `papers/Main.md`, `papers/SM.md` or `papers/GR.md` changes its number, and Main:738 gains ledger items (xv) and (xvi) while the quoted text of items (vii) and (xiii) is unchanged at `dac20314`.
- **Notation.** As in PLAN (D1–D11) and EVIDENCE (E1–E20). For a configuration f, σ_k f is its slice at a_1 = k, a function Z^{d−1} → Z/q (or on (Z/L_T)^{d−1} on a torus). For a solution, e_t = max{a_1 : a ∈ supp x(t)} and f_t = min{a_1 : a ∈ supp x(t)}, with e_t = −∞ and f_t = +∞ on a zero slice. t·oct is the lattice ℓ1 ball {b ∈ Z^d : |b|_1 ≤ t}, and D + t·oct the lattice sumset. P' is the transverse neighbour sum Σ_{j≥2} (shift by +e_j and by −e_j).
- **Support layers used.** *Hand proof* (paper derivation in this report, not kernel-checked, not yet independently reviewed); *exact hand evaluation* (a finite exact calculation done by hand); *corpus input* (with its own corpus status); *standard algebra*.

## 1. Controls (reproduced by hand before any verdict)

Every control is an exact hand evaluation. Result: all pass.

| Control | Hand reproduction | Disclosed answer | Status |
|---|---|---|---|
| K0 | Data (0, 0): E1 gives x(2) = αP·0 − 0 = 0, and inductively x(t) = 0, so τ = ∞ for every S. Excluded by D2. Nonzeroness enters D1 at Fact Z (§2.2), D2 at "no zero pair" (§2.3), Step 1 at the minimal valuation v (§2.4) | As disclosed | PASS |
| K1 | x(0) = 0, x(1) = δ_0. By Lemma F1 (§2.2; or directly: one walk of length t − 1 reaches (t − 1)e_1, and x(t − 2) is supported within ℓ1 distance t − 3), σ_{t−1} x(t) = α^{t−1} σ_0 x(1), a unit multiple of the transverse point mass. So h_{x(t)}(e_1) = t − 1 for t ≥ 1, and by reflection h_{x(t)}(−e_1) = t − 1. D = {0}: stays in Tube_r through t = r + 1, first exits at t = r + 2 | As disclosed | PASS |
| K2 | T0 ≥ 0, y(0) = x(T0+1), y(1) = x(T0), x from K1. supp x(T0+1) has a_1-range exactly [−T0, T0] (front coefficients α^{T0}), supp x(T0) range [−(T0−1), T0−1], so width_{e_1}(D) = 2T0 and D ⊆ Tube_{T0}; D lies in the ℓ1 ball of radius T0, so D ⊆ Cyl_{T0} for d ≥ 2. E1 read backward is x(t−1) = αP x(t) − x(t+1), the same rule (SM:1227), so y(s) = x(T0+1−s) for 0 ≤ s ≤ T0+1 and y(T0+1) = x(0) = 0. Then y(T0+2) = −y(T0) = −x(1), and since −x solves E1 with data (0, −x(1)), y(T0+1+k) = −x(k). For 1 ≤ s ≤ T0+1, supp y(s) lies in the ℓ1 ball of radius T0 − s + 1 ≤ T0; for s = T0+1+k with k ≤ T0+1, supp y(s) = supp x(k) lies in the ℓ1 ball of radius k − 1 ≤ T0. So y stays in Tube_{T0} and in Cyl_{T0} through s = 2T0+2. At s = 2T0+3, k = T0+2 and σ_{T0+1} y(s) = −α^{T0+1} times the transverse point mass, nonzero: first exit. At T0 = 5, 8, 11 the widths are 10, 16, 22 | As disclosed: T_lo(r) = 2r + 2 | PASS |
| K3 | d = 2, q = 7, α = 0: x(t+1) = −x(t−1), so x(2) = −x(0), x(3) = −x(1), x(4) = x(0): period 4, τ = ∞ for every tube containing D | As disclosed | PASS |
| K4 | q = 10, α = 5. On 2Z/10Z, 5·2k = 10k ≡ 0, so the P-terms vanish and x(t+1) = −x(t−1): period 4, confined. On 5Z/10Z = {0, 5}, 5·5 = 25 ≡ 5, so α acts as 1 on this copy of Z/2 and the solution is the q = 2, α = 1 solution: spreads as in K1 | As disclosed | PASS |
| K5 | d = 1, α = 1, any q; x(0) = δ_0, x(1) = δ_1. E1 with x(t) = δ_t, x(t−1) = δ_{t−1} gives δ_{t−1} + δ_{t+1} − δ_{t−1} = δ_{t+1}. So x(t) = δ_t, h(e_1) = t, h(−e_1) = −t. For r ≥ 1, D ⊆ Tube_r; stays through t = r, exits at t = r + 1 ≤ 2r + 2. N = 1 − (x + x^{−1})x + x² = 0 | As disclosed | PASS |
| K6 | d = 3, q = 2, α = 1; x(0) = 0, x(1) = δ_0. x(2) = Pδ_0 = Σ_j (δ_{e_j} + δ_{−e_j}). x(3) = P²δ_0 − δ_0. In the Laurent ring P² = Σ_j (x_j² + 2 + x_j^{−2}) + 2 Σ_{i<j} (x_i + x_i^{−1})(x_j + x_j^{−1}); mod 2 the twelve mixed terms and the constant 6 vanish, so x(3) = δ_0 + Σ_j (δ_{2e_j} + δ_{−2e_j}): \|supp x(3)\| = 7, h_{x(3)}(e_1) = 2 | As disclosed | PASS |
| K7 | d = 1, q = 2, α = 1. P_2 = A² + I, P_3 = A³ + 2A = A³, P_4 = A⁴ + A² + I, P_5 = A·P_4 + P_3 = A⁵ + 2A³ + A = A⁵ + A (mod 2). With A = S + S^{−1} (S the shift), mod 2 A⁴ = S⁴ + S^{−4}, so A⁵ = S⁵ + S³ + S^{−3} + S^{−5} and A⁵ + A = Σ_{m ∈ {1,3,5}} (S^m + S^{−m}): entry (x, y) is 1 exactly when \|y − x\| ∈ {1, 3, 5}; leading coefficient 1 | As disclosed | PASS |

**Countercontrols against the routes** (PLAN "What each countercontrol must defeat").

| Control | Required defeat | Found |
|---|---|---|
| K3 | Injectivity steps of D1, D2, Step 1 | D1: σ_{e_t+1} x(t+1) = 0·σ_{e_t} x(t) = 0, so Lemma F1 fails. D2: P = 0, so in_u(P) = 0 and front monotonicity fails. Step 1: α ≡ 0 is not a unit mod 7. No route concludes exit. Defeated |
| K4 | Same steps on the mod-5 component; routes apply on the mod-2 component | Multiplication by 5 on Z/10 kills 2Z/10Z, so D1's injectivity fails there; on the invariant submodule 5Z/10Z multiplication by 5 is the identity, so D1 applies with that coefficient module (D1 needs only injectivity of α on the module of values), giving exit by 2r + 3, consistent with the K1 exit at r + 2. Step 1 sends the 5Z/10Z data to p = 2 with α ≡ 1, a unit. Defeated / consistent |
| K5 | A-b and D2 fail in −e_1 at the step using d ≥ 2 (N ≠ 0); D1 consistent | N = 0 (above), and the −e_1 front retreats forever. The d ≥ 2 step of D2 (sign constancy on the connected sphere, §2.3) fails for d = 1: h_A − h_B = −1 at u = +1 and +1 at u = −1. D1: e_0 = 0 ≤ e_1 = 1, so the upper front advances at every step (e_t = t) as Lemma F1 states, and the exit at r + 1 ≤ 2r + 2 is consistent with Theorem 1. Defeated / consistent |
| K0 | Nonzeroness step of every route | Located in the K0 row. Defeated |

No control failed, so no VOID scope applies.

## 2. Part A: independent assessment of the landed obstruction

### 2.1 Route D for A-a (light cone) and A-tor

**Proposition A (route D).** For any rule of the form E1 on Z^d (any d ≥ 1, q ≥ 2, any α ∈ Z/q) and any data, supp x(t) ⊆ D + t·oct for t ≥ 0 (and ⊆ D + (t−1)·oct for t ≥ 1).

*Proof.* The phase-space map Φ(x(t−1), x(t)) = (x(t), x(t+1)) has site states (x(t−1)_i, x(t)_i), and the i-th output is a function of the site states in the finite reading set N_i = {i} ∪ {i ± e_j}. Main:370 (the clause for "a site set V of any cardinality") gives: two states that agree on N^k(R) have k-step images that agree on R, and every site of N^k({i}) lies within ℓ1 distance k of i. Take R = {i} with i ∉ D + k·oct: the data and the zero data agree on N^k({i}), and Φ maps the zero state to the zero state (E1 is linear), so the k-step image (x(k), x(k+1)) vanishes at i. Hence x(k)_i = 0 and x(k+1)_i = 0 outside D + k·oct. ∎

Taking support functions, h_{x(t)}(u) ≤ h_D(u) + t·max_{b ∈ oct} ⟨b, u⟩ = h_D(u) + t·c(u), which is E4. *Layer:* hand proof from a corpus result (Main:370, paper; its single-alphabet pointwise step is kernel-checked as `iterate_dependsOnlyOn_ball`, present at the pin). *Independence:* D. The route gives the lattice sumset form used in Part C (PLAN rev2.1, N1).

**A-tor (route D).** On (Z/L_T)^d the rule is E1 with periodic shifts. For finitely supported data D on Z^d, the periodization x_T(t)(a mod L_T) = Σ_{k ∈ Z^d} x(t)(a + L_T k) is a finite sum, and by linearity and translation invariance it solves the torus rule with the periodized data. If each coordinate extent of D + t·oct (max − min over D, plus 2t + 1) is at most L_T, each coordinate of D + t·oct takes at most L_T consecutive values, so reduction mod L_T is injective on D + t·oct ⊇ supp x(t) (Proposition A), and supp x_T(t) is the bijective image of supp x(t). This is E15. *Layer:* hand proof. *Independence:* D.

### 2.2 Route D1 for A-C1, A-C2 and Part B

Hypotheses for this subsection: any d ≥ 1, q ≥ 2, α ∈ (Z/q)^×; data of class (X) (any pair, not both zero, supported in Tube_r), or on the lift Z × (Z/L_T)^{d−1}. Only one property of α is used: multiplication by α is injective on Z/q, hence pointwise on slices.

**Fact C (a_1-cone).** supp x(t) ⊆ {|a_1| ≤ r + t}: by induction, supp x(t+1) ⊆ (supp x(t) ± e_j) ∪ supp x(t−1), and the shifts change a_1 by at most 1. So e_t and f_t exist in Z ∪ {∓∞} for every t, with no finiteness in other coordinates.

**Fact Z (nonzeroness).** No two consecutive slices vanish: x(t−1) = x(t) = 0 gives, by E1 read backward, x(s) = 0 for all s ≤ t, contradicting nonzero data.

**Slice form of E1.** σ_k x(t+1) = α(σ_{k+1} x(t) + σ_{k−1} x(t) + P' σ_k x(t)) − σ_k x(t−1). (The j = 1 terms of E1 shift a_1 by ±1; the j ≥ 2 terms act within the slice.) P' is a finite sum at each point, so it is defined for slices of any support.

**Lemma F1 (leading slice).** If x(t) ≠ 0 and e_{t−1} ≤ e_t, then e_{t+1} = e_t + 1 and σ_{e_t+1} x(t+1) = α σ_{e_t} x(t).

*Proof.* At k = e_t + 1: σ_{k+1} x(t) = σ_k x(t) = 0 and σ_k x(t−1) = 0 (since e_{t−1} ≤ e_t < k), so σ_k x(t+1) = α σ_{e_t} x(t), which is nonzero because σ_{e_t} x(t) ≠ 0 and α is injective. At k ≥ e_t + 2 every term vanishes. ∎ The mirror statement (f_{t−1} ≥ f_t implies f_{t+1} = f_t − 1) follows from the reflection a_1 ↦ −a_1, which maps solutions to solutions.

**Lemma F2 (persistence).** If e_{t−1} ≤ e_t with x(t) ≠ 0, then e_{s+1} = e_s + 1 for every s ≥ t; likewise for f. (Induction: Lemma F1 gives e_t < e_{t+1} and x(t+1) ≠ 0.) A front that has passed ±r never returns.

**Theorem 1 (tube exit).** Under the hypotheses of this subsection, supp x(t) ⊄ Tube_r for every integer t ≥ 2r + 3.

*Proof.* Let T_e = min{t ≥ 1 : e_{t−1} ≤ e_t}, T_f = min{t ≥ 1 : f_{t−1} ≥ f_t} and m = min(T_e, T_f), a priori possibly ∞. For 1 ≤ s < m the upper front strictly decreases and the lower strictly increases.

(1) *x(s) ≠ 0 for 0 ≤ s ≤ m − 2.* If x(0) = 0 then e_0 = −∞ ≤ e_1, so m = 1. If x(s) = 0 with 1 ≤ s ≤ m − 2, then x(s−1) ≠ 0 (Fact Z) and x(s+1) = −x(s−1), so e_{s+1} = e_{s−1} > e_s = −∞ and T_e ≤ s + 1 < m, a contradiction.

(2) *m ≤ r + 2.* For 0 ≤ s ≤ m − 2, (1) gives finite fronts with f_0 + s ≤ f_s ≤ e_s ≤ e_0 − s, so 2s ≤ e_0 − f_0 ≤ 2r. If m ≥ r + 3, s = r + 1 is admissible and violates this.

(3) *Bound at m.* By reflection assume T_e = m.
- If m = 1: x(1) ≠ 0 (else e_1 = −∞ ≥ e_0 forces x(0) = 0, contradicting Fact Z), so e_1 ≥ f_1 ≥ −r.
- If m ≥ 2 and x(m−1) ≠ 0: e_m ≥ e_{m−1} ≥ f_{m−1} ≥ f_0 + (m − 1) ≥ −r + m − 1.
- If m ≥ 2 and x(m−1) = 0: x(m) = −x(m−2), so e_m = e_{m−2} ≥ f_{m−2} ≥ −r + m − 2.

In every case e_m is finite, x(m) ≠ 0 and e_m ≥ m − r − 2.

(4) By Lemma F2, e_t = e_m + (t − m) ≥ t − r − 2 for all t ≥ m. Since m ≤ r + 2 ≤ 2r + 3, every t ≥ 2r + 3 has e_t ≥ r + 1 (or, in the reflected case, f_t ≤ −r − 1). ∎

*Layer:* hand proof; standard algebra only. *Independence:* D (no step shared with record §5.3). *Equality case:* K2 realizes case (3), third bullet, with m = r + 2.

**On the torus.** The slices on Z × (Z/L_T)^{d−1} take values in configurations on (Z/L_T)^{d−1}, and Theorem 1 holds there unchanged. The torus solution is the a_1-periodization of that solution; while the a_1-range of the lift, at most (2r + 1) + 2t values, is at most L_T, the periodization is injective on the support. At t = 2r + 3 this is L_T ≥ 6r + 7 (PLAN D8).

### 2.3 Route D2 for A-b

Over F_p (composite q by Step 1, §2.4), with R = F_p[x_1^±, …, x_d^±] a domain and P = α Σ_j (x_j + x_j^{−1}) with 2d monomials.

- **Conservation (D).** With x_2 = P x_1 − x_0: N(x_1, x_2) = x_1² + x_2(x_2 − P x_1) = x_1² − x_0 x_2 = x_1² − x_0(P x_1 − x_0) = N(x_0, x_1). So N(x(t), x(t+1)) is constant in t ∈ Z (the solution extends backward by E1 read backward and stays finitely supported).
- **Front monotonicity (D).** For u ≠ 0 let in_u denote the top face (the terms attaining h(u)). in_u(P) = α Σ_{±e_j : ⟨±e_j, u⟩ = c(u)} x^{±e_j} ≠ 0, and in_u(P x(t)) = in_u(P) in_u(x(t)) ≠ 0 (domain), at level h_t + c. If x(t) ≠ 0 and h_{t−1} < h_t + c, then h_{t+1} = h_t + c, and the condition holds again at t + 1. So either the u-front eventually advances by c at every step, or h_{t−1} ≥ h_t + c for every t, so h_t → −∞. (A zero slice x(t) = 0 gives x(t+1) = −x(t−1) ≠ 0 and the advance from t + 1 on.)
- **The d ≥ 2 step (D).** If h_t → −∞, then h_N(u) ≤ max(2h_t, h_t + h_{t+1} + c, 2h_{t+1}) → −∞ while N is constant, so N = 0. It remains to show N ≠ 0 for nonzero data when d ≥ 2. The planned Newton-polytope argument closes:

  **Lemma N (hand proof).** For d ≥ 2 and nonzero finitely supported data over F_p, N ≠ 0.

  *Proof.* Suppose N = 0. If some slice vanished, N = (the next slice)² would force two zero slices; so every slice is nonzero. Write A_t = supp x(t). From x(t)² + x(t+1)² = P x(t) x(t+1) and the domain property, compare support functions in each direction u: the right side has h = c(u) + h_{A_t}(u) + h_{A_{t+1}}(u) exactly; the left side has h ≤ max(2h_{A_t}, 2h_{A_{t+1}}), with equality when they differ. Equal values would give c + 2h ≤ 2h, impossible since c(u) > 0; so |h_{A_t}(u) − h_{A_{t+1}}(u)| = c(u) for every u ≠ 0. The difference is continuous on the unit sphere, which is connected for d ≥ 2, and never zero, so it has one sign: write ε_t = + if h_{A_{t+1}} = h_{A_t} + c for all u, and ε_t = − if h_{A_{t+1}} = h_{A_t} − c for all u.
  - (ε_{t−1}, ε_t) = (+, −) is impossible: h_{t−1} < h_t + c, so front monotonicity gives h_{t+1} = h_t + c.
  - (−, +) is impossible: from N(x(t−1), x(t)) = 0 with h_{t−1} = h_t + c, the top-level terms give in_u(x(t−1))² − in_u(P) in_u(x(t−1)) in_u(x(t)) = 0, so in_u(x(t−1)) = in_u(P) in_u(x(t)) (domain). Then the level h_t + c part of x(t+1) = P x(t) − x(t−1) is in_u(P) in_u(x(t)) − in_u(x(t−1)) = 0, so h_{t+1} < h_t + c, contradicting ε_t = +.
  - So ε is constant on Z. If ε ≡ −, width_{e_1}(A_t) = h(e_1) + h(−e_1) decreases by 2 per step forward; if ε ≡ +, it decreases by 2 per step backward. Either way it becomes negative, which is impossible for a nonempty finite set. ∎

  For d = 1 the sphere {±1} is disconnected and the sign may differ between u = ±1; K5 is this case (§1).
- **What D2 yields.** For prime q and every u ≠ 0, the u-front eventually advances by exactly c(u) at every step; through Step 1, eventual growth in every direction for every admissible q. D2 does not give the explicit transient T*_u.

### 2.4 Hand re-derivations of the record's steps (H)

- **Step 1 (H).** Over Z/p^k with minimal coefficient valuation v < k, x(i) = p^v g(i) with g(i) defined mod p^{k−v}; the solution y mod p^{k−v} with data g gives a solution p^v y mod p^k with the same data, so x(t) = p^v y(t) by uniqueness, and its reduction ȳ mod p has nonzero data and solves E1 over F_p with α mod p ≠ 0. Since k − v ≥ 1, supp x(t) ⊇ supp ȳ(t), and D̄ ⊆ D. (b)'s right side and T*_u are monotone in D in the needed direction. CRT gives the composite case. Nonzeroness is used at v < k; the unit hypothesis at α mod p ≠ 0.
- **Step 3 (H).** A root λ ∈ K of X² − PX + 1 is integral over the UFD R, hence in R, and λ(P − λ) = 1 makes it a unit c·m; then P = cm + c^{−1}m^{−1} has at most two monomials, against 2d ≥ 4. Distinctness of the roots does not need Step 3: λ = λ^{−1} gives λ = ±1 and P = ±2 constant, impossible.
- **Step 4 (H).** In a splitting field L of X² − PX + 1 over K, with roots λ ≠ λ^{−1}: A_+ + A_- = x(0) and A_+λ + A_-λ^{−1} = x(1) are checked directly, and A_+A_- = (x1 − λ^{−1}x0)(λx0 − x1)/(λ − λ^{−1})² = (P x0 x1 − x0² − x1²)/(λ − λ^{−1})² = −N/(λ − λ^{−1})². With Lemma N (or Step 3), N ≠ 0, so A_± ≠ 0.
- **Step 5 (H).** v_u(f) = −h_f(u) is a valuation on R (initial forms multiply in a domain), extends to K and to a real valuation w on the finite extension L (standard algebra). v(P) = −c. With w(λ_±) = ∓s: s < c gives w(P) ≥ −s > −c; s > c gives w(P) = −s ≠ −c; so s = c. The two terms of x(t) = A_+λ_+^t + A_-λ_-^t have valuations w(A_+) − tc and w(A_-) + tc, and for t > T_u = (w(A_+) − w(A_-))/(2c), h_{x(t)}(u) = tc − w(A_+). This is (c), with κ_u = w(A_+).
- **Step 6 (H).** w(A_+) + w(A_-) = v(N) − 2w(λ_+ − λ_-) = v(N) + 2c. w(A_-) = w(λ_+x(0) − x(1)) + c ≥ min(v(x(0)), v(x(1)) + c), so −w(A_-) ≤ h_D(u). supp N ⊆ D + D + {0, ±e_j}, so v(N) ≤ 2h_D(−u) + c (N ≠ 0). Hence w(A_+) ≤ 2h_D(−u) + h_D(u) + 3c and 2c·T_u ≤ 2 width_u(D) + 3c, i.e. T_u ≤ T*_u, and for t > T*_u, h_{x(t)}(u) ≥ tc − h_D(u) − 2h_D(−u) − 3c. This is E5's constant and transient as stated.
- **Step 7 (H, for A-C3 (a), (b)).** For p ∤ L_z, z^{L_z} − 1 is separable over F_p (its derivative L_z z^{L_z−1} is coprime to it), so F_p[z]/(z^{L_z} − 1) ≅ Π F_{p^{m_i}}, acting coefficientwise; the transverse support is the union of the component supports. In component i, P_i = α Σ_{transverse} (x_j + x_j^{−1}) + α(ζ_i + ζ_i^{−1}) has at least 2(d − 1) ≥ 4 transverse monomials, and for transverse u, v(P_i) = −c. Steps 3–6 apply unchanged; Step 1 preserves z-periodicity, and gcd(L_z, q) = 1 gives p ∤ L_z.

### 2.5 Part A verdicts

| Id | Steps and marks | Label (first match) | §A.31 class | Level | Scope |
|---|---|---|---|---|---|
| A-a | Proposition A: D | CONFIRMED | CONFIRMING | NATIVE | E1, every d ≥ 1, q, α; any data; Z^d. The landed hypotheses E7 are not needed |
| A-b | Step 1: H. Conservation, front monotonicity, Lemma N: D. Steps 3–6: H (Step 3 not needed given Lemma N) | CONFIRMED | CONFIRMING | NATIVE | E7 as landed: d ≥ 2, α unit, class (F), Z^d |
| A-c | Step 5: H; qualitatively also D (front monotonicity with Lemma N) | CONFIRMED | CONFIRMING | NATIVE | E7, q prime |
| A-C1 | Theorem 1: D | CONFIRMED | CONFIRMING | NATIVE | E7, class (F); Theorem 1 covers every d ≥ 1 and class (X) |
| A-C2 | Theorem 1 (exit for every t ≥ 2r + 3, which contains every t ≥ 4r + 4): D | CONFIRMED | CONFIRMING | NATIVE | E7, class (F), Tube_r, Z^d; Theorem 1 covers every d ≥ 1 and class (X) |
| A-C3 | Tube exit: Theorem 1, D (every L_z). (a), (b) transverse: Step 7, H | CONFIRMED | CONFIRMING | NATIVE | d ≥ 3, class (P_{L_z}), gcd(L_z, q) = 1 |
| A-sc | Hand check (§2.6) | CONFIRMED | CONFIRMING | NATIVE | As in §2.6 |
| A-tor | §2.1: D | CONFIRMED | CONFIRMING | NATIVE | Class (F), torus within E15's window |
| A-d1 | K5 evaluation; λ = αx gives λ² − Pλ + 1 = 1 − α² ≡ 0 when α² ≡ 1 | CONFIRMED | CONFIRMING | NATIVE | d = 1, α² ≡ 1 mod p |

**Aggregate (core A-a, A-b, A-C1, A-C2): CONFIRMED, NATIVE, CONFIRMING (record-only).** No REFUTED datum exists for A-C2: by Theorem 1 no datum in its hypotheses has support inside Tube_r at any t ≥ 2r + 3.

### 2.6 A-sc

- Main:298: "u′_x = Σ_{z∼x} u_z + v_x, v′_x = u_x" over F_2 on a lattice Λ. Then u(t+1) = Σ_z u(t)_z + u(t−1) = Σ_z u(t)_z − u(t−1) mod 2, which is E1 with q = 2, α = 1 when Λ is the hypercubic lattice. Main:298 does not itself fix the dimension; Main:738 states that the reference coupling graph is the simple-cubic graph, which gives d = 3 and the member (3, 2, 1). For a hypercubic Λ of dimension d ≥ 2 the update is the member (d, 2, 1); this precision changes no statement.
- SM:92, SM:106, SM:224, SM:232 and SM:240 carry at the pin the content EVIDENCE §4 quotes.

## 3. Part B: the finite-time extension

### 3.1 Primary quantity, QB1–QB4

- **Upper bound with persistence.** Theorem 1: T_up(r) = 2r + 2, every member of 𝓛, every d ≥ 1, class (X) ⊇ (F).
- **Lower bound.** K2 with T0 = r: a class (F) datum with D ⊆ Tube_r that stays through t = 2r + 2 (§1); T_lo(r) = 2r + 2, every member of 𝓛, every d ≥ 1.
- **Decision rule.** A-C2 is CONFIRMED, so the mapping sends Part B to T-EXACT, T-BRACKET or T-KNOWN by first match. T-EXACT holds: T_up(r) = T_lo(r) = 2r + 2 for every r ≥ 0 and every member of 𝓜 = 𝓛 with d ≥ 2; the upper bound has persistence (Lemma F2), and each direction has its own witness (§A.34: upper, Theorem 1; lower, the K2 datum).

**Verdict: T-EXACT(2r + 2). NATIVE.** Scope: rule E1; d ≥ 2; q ≥ 2; α ∈ (Z/q)^×; data class (F); Tube_r; infinite lattice Z^d.

- QB1: T_max(r; d, q, α) is finite for every r ≥ 0 and every member with d ≥ 2.
- QB2: T_lo(r) = T_up(r) = 2r + 2.
- QB3: T_max(r) = 2r + 2: linear with slope 2, and both bounds are sharp. The record's 4r + 3 is not sharp for any r ≥ 0.
- QB4: f(r) = 2r + 2 involves neither q, α nor d, and 𝓜 is all of 𝓛 with d ≥ 2; so T_max^sup(r, q) = 2r + 2.

### 3.2 QB5–QB8

| Question | Case | Sub-verdict | Upper witness | Lower witness |
|---|---|---|---|---|
| QB5 | (P_{L_z}), every L_z (including p \| L_z for p \| q), d ≥ 2 | EXTENDS(2r + 2, 2r + 2) | Theorem 1 (class (X) ⊇ (P_{L_z})) | K2 applied to the a_d-periodized point source, x(1)(a) = 1 iff a_1 = … = a_{d−1} = 0 and L_z \| a_d: it lies in (P_{L_z}), its slices obey the same a_1-ranges (translation in a_d does not move a_1), and time reversal holds for any data, so it stays in Tube_r through 2r + 2 |
| QB5 | (X), d ≥ 1 | EXTENDS(2r + 2, 2r + 2) | Theorem 1 | K2 (class (F) ⊆ (X)) |
| QB6 | Cyl_r, class (F), d ≥ 2 | EXTENDS(2r + 2, 2r + 2) | Cyl_r ⊆ Tube_r: leaving Tube_r is leaving Cyl_r, so τ(x; Cyl_r) ≤ τ(x; Tube_r) ≤ 2r + 2 | K2: every slice through s = 2r + 2 lies in the ℓ1 ball of radius r ⊆ Cyl_r |
| QB6 | Cyl_r, classes (P_{L_z}) and (X), d ≥ 3 | EXTENDS(2r + 2, 2r + 2) | As above | The a_d-periodized K2 datum (a_d is neither a_1 nor a_2), which lies in Cyl_r through s = 2r + 2 |
| QB7 | Torus (Z/L_T)^d, L_T ≥ 6r + 7, any data with D ⊆ Tube_r | EXTENDS(2r + 2, 2r + 2) | Theorem 1 on Z × (Z/L_T)^{d−1} and a_1-periodization within the window (§2.2): exit at t = 2r + 3 | K2 on Z × (Z/L_T)^{d−1} (the slice and time-reversal steps hold for any transverse ring), a_1-periodized within the window. Below the window no torus T_max is stated |
| QB8 | d = 1, every q ≥ 2, α unit, finitely supported data | EXTENDS(2r + 2, 2r + 2) | Theorem 1 (d ≥ 1) | K2 (d ≥ 1) |

For d = 2 the class (P_{L_z}) has no nonzero data in Cyl_r (Cyl_r is bounded in a_2), so no Cyl_r statement is made for it. QB8 has no bearing on QB1–QB4. Every row is NATIVE.

### 3.3 Favourable-branch scrutiny (§A.31)

| Point | Check | Result |
|---|---|---|
| (i) zero slices | Fact Z; −∞/+∞ conventions; case (3), third bullet, handles x(m−1) = 0, and (1) shows that among slices 0 … m−1 only slice m − 1 can vanish | Holds; the zero slice is exactly K2's equality case |
| (ii) composite q | Only injectivity of α on Z/q is used (Lemma F1). K4: on 2Z/10Z injectivity fails and the solution is confined, consistent with α = 5 not being a unit | Holds |
| (iii) class (X) | Fact C bounds the a_1-range without any condition on the other coordinates; slices are arbitrary functions; P' is pointwise finite | Holds |
| (iv) torus window | a_1-periodization of the lift; injective while (2r + 1) + 2t ≤ L_T; the transverse torus enters only as the slice ring | Holds for L_T ≥ 6r + 7 |
| (v) countercontrols | §1: K3, K4 defeat the injectivity steps; K5 defeats A-b and D2 at the d ≥ 2 step and is consistent with D1 (e_t = t, exit at r + 1) | Holds |
| (vi) consistency with K2 | K2 stays through exactly 2r + 2 and exits at 2r + 3; Theorem 1 forbids any stay beyond 2r + 2. Small case by hand, r = 0, data (f, g) on the slab a_1 = 0: g ≠ 0 exits at t = 2 (σ_{±1} x(2) = αg); g = 0 gives x(2) = −f and exit at t = 3; so T_max(0) = 2 | Consistent |

### 3.4 Productivity test (§A.31)

- **Strictly stronger than the known bracket [2r + 2, 4r + 3]:** yes. An exact value, 2r + 2, and proved bounds for (P_{L_z}) with p | L_z and for (X).
- **Constrains the S1 row:** yes, both preregistered criteria hold.
  - (i) Tube exit is proved without d ≥ 2 and without gcd(L_z, q) = 1. Those conditions of the S1 row (E20, E10) are needed for every-direction growth (A-b; Lemma N uses d ≥ 2, Step 7 uses p ∤ L_z), not for tube exit.
  - (ii) Tube exit is proved for class (X). The S1 row's exclusion covers native solutions of E1 that are extended without bound along the tube, the string-like case, and not only finitely supported or coprime-periodic ones. The record lists p | L_z and non-periodic extended data as not covered (E14, E18), so (ii) extends the stated scope; it does not expose an assumption the record left unstated. This also settles O1: the record's "z-invariant data that are not periodic" are covered by (X).
- **Classification:** gem; §A.31 class NEW for Part B, as a statement new to the corpus. It rests on the extended scope (d = 1 in (i); class (X), including p | L_z, in (ii)) together with the exact value 2r + 2. The literature check the plan requires before a novelty claim was not made (§0, Deviation), so no novelty beyond the corpus is claimed. The leading-slice argument is elementary and of the kind standard for additive cellular automata ([background]: Martin-Odlyzko-Wolfram 1984).
- **Assumption-watch marker (criterion (i) only).** A hypothesis needed for a strong lemma (every-direction growth, d ≥ 2) was carried into a corollary (tube exit, Corollary 2) that does not need it. Corpus corollaries derived from stronger lemmas can carry the lemma's hypotheses into their stated scope in the same way.

## 4. Part C: native excitations and effective strings

| Native result | Π-V | Π-L | Π-M |
|---|---|---|---|
| N1 (A-a) | TRANSFERS | UNDETERMINED (fixed) | UNDETERMINED |
| N2 (A-C2, Part B) | TRANSFERS | UNDETERMINED (fixed) | UNDETERMINED |
| N3 (A-b) | TRANSFERS | UNDETERMINED (fixed) | UNDETERMINED |
| E-def objects | NOT-COVERED (fixed) | NOT-COVERED (fixed) | NOT-COVERED (fixed) |

Every label is EFFECTIVE and names its Π.

- **N1 × Π-V, TRANSFERS (EFFECTIVE, Π-V).** Restriction to V is linear, so δ_V(t) = x_Δ(t)|_V and supp δ_V(t) = supp x_Δ(t) ∩ V ⊆ (supp Δ + t·oct) ∩ V by Proposition A (lattice sumset, route D). Π-V's corpus status (restriction to a finite visible region, GR App. B (D1)) is carried; the statement uses the restriction map only and none of the hidden prior. Scope: E1, any d, q, α; any data; all t.
- **N2 × Π-V, TRANSFERS (EFFECTIVE, Π-V).** For class (F) data Δ ⊆ Tube_r and V ⊇ D + (2r + 3)·oct (T_up(r) + 1 = 2r + 3): by Proposition A, supp x_Δ(2r + 3) ⊆ V, so supp δ_V(2r + 3) = supp x_Δ(2r + 3), which by Theorem 1 is not contained in Tube_r. Scope: E1, d ≥ 1, α unit, class (F), Tube_r, under the cell's condition on V.
- **N3 × Π-V, TRANSFERS (EFFECTIVE, Π-V).** If a point of supp x_Δ(t) attaining h_{x_Δ(t)}(u) lies in V, then h_{δ_V(t)}(u) ≤ h_{x_Δ(t)}(u) (subset) and is at least that point's value, so the u-fronts are equal. With A-b this transfers eventual growth to δ_V while the native u-front lies in V. Scope: E7 (d ≥ 2, α unit, class (F)).
- **Π-M cells, UNDETERMINED (EFFECTIVE, Π-M).** Each derivation needs the map from native data to φ, and with it the readout's locality and its injectivity on differences. That map is under-determined (SM:809). Fixing a Π-M instance or its measure to produce a derivation or a witness is a stop trigger (PLAN Stop condition). The cell's stipulated single-time reading (PLAN rev2.1) defines the object assessed; it does not supply the map.
- **Π-L cells:** UNDETERMINED, fixed in advance (SM:232).
- **E-def row:** NOT-COVERED, fixed in advance.

No label is a no-go for effective, observer-level or emergent strings. S1′ (E20) stays "unsupported; the earliest unsupported OI → strings step". No label concerns physical selection or operational realization.

## 5. Verdict summary

| Item | Verdict | Level | Π / cell | Scope (rule, d, q, α, class, tube, setting) |
|---|---|---|---|---|
| Part A aggregate | CONFIRMED (CONFIRMING) | NATIVE | — | E1; E7 as landed |
| A-a, A-b, A-c, A-C1, A-C2, A-C3, A-sc, A-tor, A-d1 | CONFIRMED each (§2.5) | NATIVE | — | §2.5 |
| QB1–QB4 | T-EXACT(2r + 2); T_max^sup(r, q) = 2r + 2 | NATIVE | — | E1; d ≥ 2; q ≥ 2; α unit; (F); Tube_r; Z^d |
| QB5 | EXTENDS(2r + 2, 2r + 2) | NATIVE | — | (P_{L_z}) every L_z, d ≥ 2; (X), d ≥ 1; Tube_r; Z^d |
| QB6 | EXTENDS(2r + 2, 2r + 2) | NATIVE | — | Cyl_r; (F), d ≥ 2; (P_{L_z}), (X), d ≥ 3; Z^d |
| QB7 | EXTENDS(2r + 2, 2r + 2) | NATIVE | — | Torus, L_T ≥ 6r + 7; Tube_r |
| QB8 | EXTENDS(2r + 2, 2r + 2) | NATIVE | — | d = 1; α unit; finite data; Tube_r; Z |
| Part C | TRANSFERS ×3 (Π-V); UNDETERMINED ×3 (Π-M); UNDETERMINED ×3, fixed (Π-L); NOT-COVERED ×3, fixed (E-def) | EFFECTIVE | As named | §4 |

**Does not establish:** that nature's update is E1 or lies in 𝓛; anything about rules outside 𝓛 (centre terms, anisotropic or non-unit coefficients, non-cyclic groups, affine, nonlinear, rounded or state-dependent F); the existence or absence of effective, observer-level or emergent strings, flux tubes or gauge confinement in the SM §6.5 sense; kernel verification of any statement here.

## 6. Premise table (I3)

| Step | Inputs | Anchor |
|---|---|---|
| Proposition A | Phase-space map with finite reading sets; zero maps to zero | Main:370 (paper; kernel `iterate_dependsOnlyOn_ball` for the pointwise step); E1 (record §5.1) |
| Fact C, Fact Z, Lemmas F1, F2, Theorem 1 | E1; injectivity of multiplication by a unit; E1 read backward | E1; standard algebra |
| Conservation of N, front monotonicity, Lemma N | Laurent ring over F_p a domain; continuity of support functions; connectedness of S^{d−1} for d ≥ 2 | Standard algebra and topology |
| Steps 1, 3–7 (H) | CRT; a UFD is integrally closed; units of a Laurent ring; extension of valuations to finite extensions; separability of z^{L_z} − 1 for p ∤ L_z | Standard algebra |
| K2, QB5 witnesses | Time reversal of the second-order form | SM:1227 |
| A-sc | Main:298, Main:738 (simple-cubic reference graph), SM:92, 106, 224, 232, 240 | Corpus at the pin |
| Part C | Π-V: GR App. B (D1); Π-M: SM:809, SM:811; Π-L: SM:232 | Corpus at the pin |

No input is a new physical premise, mechanism or selection principle.

## 7. For the owner (not corrections made here)

- **Possible additions to the preserved record** (REPORT-r3, preserved under §A.46 item 8; corrected only as §A.42 item 6 and §A.46 provide): the tube-exit time is exactly 2r + 3 (T_max = 2r + 2), against the record's 4r + 4; the cases the record lists as unanswered (E14, E18: p | L_z, data extended non-periodically along the tube) are answered with the same value; the "z-invariant non-periodic" class is empty as worded (O1). None of these contradicts a statement of the record; the record lists sharpness of 4r + 4 as not shown.
- **Manuscripts:** no manuscript passage treats tube confinement of native excitations (EVIDENCE §1, corpus search), so no manuscript change is indicated.
- **Planning record:** O5 (stale planning block of #1556) stands.

## 8. Off-`main` reference trace (§A.42 item 8)

| Reference | Claim | Classification |
|---|---|---|
| #1556 comment 7282546438 and #914 comment 7282543616 (`amaybaum`, 2026-11-30T15:08:10Z) | Execution authorization | Owner decision quoted in §0 with author and time (§A.42 item 7) |
| #1556 comment 7275954043 | Planning authorization and writer | Quoted in PLAN and EVIDENCE §0 |
| Commit `e29c73a6` (rev2) and the plan acceptance on PR #1666 | The decision rules executed | The rules applied here are in PLAN.md rev2.1 (blob `6595434e`), on the branch at `f0947fb3` in this report's directory; the acceptance is provenance. Support on `main` once landed with the report; a gap if the report lands without PLAN.md |
| PR #1666 | Guiding draft PR | Provenance |
| PR #1563 comments; #1169 comments 7184808247, 7185991140 | Review and acceptance standing of the record | Provenance; no verdict uses their mathematics |
| REPORT-r3 §5.7 scratch scripts | Record's spot checks | Provenance; not used |
| #1245 record (R-tri, K7) | Pattern for D1; control K7 | Support on `main` (preserved record), used as a pattern and a control only |
| #1558 findings | Operational-realization row | Context |

No row is "support off `main`" except the plan files, which close by landing with this report.

## 9. Invariants (§A.41)

| # | Status at this report |
|---|---|
| I1 | No computational artifact; no computation run; only the I6 file digests are cited |
| I2 | The unit writes only its own directory |
| I3 | §6 |
| I4 | §5: every row carries NATIVE or EFFECTIVE; EFFECTIVE rows name Π |
| I5 | §1 precedes all verdicts |
| I6 | §0: rev2 and rev2.1 git blob ids and SHA-256; the executed plan is PLAN.md rev2.1 at `f0947fb3` (blob `6595434e1420418ac43839c46617df59a79796a9`), which landed on the branch after the report commit |
| I7 | §2.5, D/H/S column |
| I8 | T-EXACT and every EXTENDS row name upper and lower witnesses separately (§3.1, §3.2) |
| I9 | §5, scope column |
| I10 | §8 |
| I11 | §0: pin `73341899`; no re-pin |
| I12 | No push beyond the branch, no launch. The report was pushed to `research/oi-string-tmax-1556-20261130` by the coordinating session; no `workflow_dispatch`, freeze or merge |
| I13 | §10 |
| I14 | §2.5, class column |

## 10. Stop record

| Trigger | Met | Effect |
|---|---|---|
| Failed control | No | — |
| Step needing computation, a new premise, a rule outside 𝓛 or kernel work | No | — |
| Step needing a fixed choice of Π-M or its measure | Yes, in each Π-M cell | UNDETERMINED (§4) |
| Step needing a relation between φ and L_obs | Fixed in advance | Π-L cells UNDETERMINED |
| Literature check before a novelty claim | Not made (deviation from the plan, §0) | Novelty limited to "new to the corpus" (§3.4) |
| Completion | Every Part A statement labelled and classed; QB1–QB4 verdict; QB5–QB8 sub-verdicts; every Part C cell labelled | Unit stops; nothing further opened |
