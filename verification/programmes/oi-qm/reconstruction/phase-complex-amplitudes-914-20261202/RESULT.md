# Phase and complex amplitudes: is the vacuum law natively selected? — result

**Standing.** Execution record of [PLAN.md](PLAN.md) revision 3 (commit `d333cf6c2e76f7dd1956fcf0ab7db6f819c90049`,
SHA-256 `eafbd49a7d8ef8d20aaea779ae21dfd5a941715ae42e2dad7ac53ca7d20ce26e`, verified unchanged at the
execution base `05f890b3`; independent acceptance recorded in [PLAN-REVIEWS.md](PLAN-REVIEWS.md)).
Owner execution authorization (amaybaum, 2026-12-03, #914 comment 7366688339): "Execute #1737. OQ-1:
the qualification principle applies; mathematical investigation of the floor may proceed, but
conditional results must not be presented as physically established." and "Retain independent
result reviews while minimizing verification and procedural complexity. No new premises, manuscript
changes, scope expansions or merges are authorized."

- Evidence layer of every result below: mathematical derivation on paper, by the executor. No
  script was written or run and no computation was performed (PLAN §6, §11). No Lean module,
  manuscript or registry is changed. Nothing is adopted.
- Physical measurement sourcing: **NOT PASSED**; not tested here.
- Every verdict below carries the clause: **conditional on unqualified access hypotheses; not a
  physically qualified phase comparison.** OQ-1 is answered (the qualification principle applies);
  accordingly no conditional result here is presented as physically established.
- Verification status: unreviewed. One independent non-author review of this result is required
  (PLAN §12). Accountable Issues: #1217 through #914 (PLAN, Goal link).
- Drafting snapshot `D`: `main` at `0907679d79ab0dea95e8c17fb87e4632b206ce94`. Corpus references are to
  files at `D`; paths below are relative to `verification/programmes/oi-qm/reconstruction/`.

**Conventions.** Notation of COMPLEX-CARRIER-1 r2 §1 (`complex-carrier-20261126/REPORT-r2.md`).
Phase-space points x = (u, v) = (φ(t−1), φ(t)); F(u, v) = (v, Av − u), A = α Σ_j (T_j + T_j⁻¹) ⊗ M,
M = μI_6; ω(x, x') = u·v' − v·u', with matrix Ω = [[0, I], [−I, 0]] in these coordinates. Since
Ω⁻¹ = −Ω there, σ + (iκ/2)Ω ≥ 0 and σ + (iκ/2)Ω⁻¹ ≥ 0 are complex conjugate conditions and are
equivalent. A covariance σ transforms as σ ↦ gσgᵀ. Per mode with a = 2 cos θ, θ ∈ (0, π):
f = [[0, 1], [−1, a]], E = [[1, −a/2], [−a/2, 1]], s = sin θ. g_J(x, y) = ω(J_F x, y); its matrix is
G = J_Fᵀ Ω. "Vacuum member": covariance c·g_J⁻¹, c > 0. "Pure marginal" on a symplectic subsystem
V_R, under a floor with constant κ: all symplectic eigenvalues of σ_R equal κ/2. V_R for a set R of
sites is the span of the (u_n, v_n), n ∈ R; distinct V_R are ω-orthogonal.

***

## 1. P0: reused results and the P0 controls

### 1.1 Reused results (PLAN §5), hypotheses checked

| Result | Read at `D` | Hypotheses as used here | Status in this unit |
| --- | --- | --- | --- |
| COMPLEX-CARRIER Theorem 1, Props 2, 3, 4, 7; §2.3 ω_B robustness and S_t family (`complex-carrier-20261126/REPORT-r2.md` §2.2–§4.1; `PRESERVATION.md` §2) | yes | LIN, LIFT; A symmetric; E > 0 (T with abs(αμ) < 1/d, or V_rest; F1, F2, F6) | used |
| P2-MIN x6 (G), (S), NC (`p2-min-20261127/REPORT.md` §3.4; `REPORT-r2.md` §3.4, revised in place as r3) | yes | white noise as the lift of product Haar; abs(αμ) < 1/d; TI | cited verbatim for NS-1, NS-2 and the corollaries; no mismatch found |
| SMD-sourcing Theorem P (`smd-sourcing-20261126/REPORT.md` §1.1, §2) | yes | TP in full | not used: every derivation below is at covariance level (PLAN §3, "Gaussianity is not a separate hypothesis") |
| Bartlett–Rudolph–Spekkens, arXiv:1111.5057 | not read first-hand | — | **unused**; supports nothing here |
| Mari–Eisert (via P2-MIN NC) | not read first-hand | — | cited only as P2-MIN's statement inside the corollary list; supports no result here |
| Williamson normal form; Robertson–Schrödinger inequality (standard) | standard | finite-dimensional symplectic space | used on T, F1, F2, F6 only; no Z statement is made |
| Main:606 (uncertainty relations) | yes | — | used for (f1): Main states that no uncertainty relation constrains the finite stochastic laws, and that the relations bind only where non-commuting observables are operationally available |

MECH-1 §6.5 and Theorem W, apparatus-1 SA-1 and S-L7 enter only through the consistency corollaries
of PLAN §4, which are not results of this unit and are not re-derived. SA-1(a′) (`apparatus-1-20261107/DESIGN.md`
§3.1) fixes the reading of P3: "The coefficient `k` on each edge is loaded classically per tick
from a controller." On the lift this is read as a real (or {0, α}-valued) scalar coefficient per
edge multiplying M; the internal factor is not armed separately (§3.3 records what changes if it is).

### 1.2 Lemma R1 (per-mode stationary covariances) — CT-DIRECT

On a mode, F C Fᵀ = C for symmetric C = [[p, r], [r, s]] reads, entrywise,
p = s, r = −r + a·s, s = p − 2a·r + a²·s. Hence **C = s·[[1, a/2], [a/2, 1]], s ∈ R**, for every a.

Directly from the definition of J_F (+i on the e^{iθ}-eigenvector (1, e^{iθ}) of f):
J_F = (1/sin θ)[[−cos θ, 1], [−1, cos θ]]; check J_F² = −I and J_F(1, e^{iθ}) = i(1, e^{iθ}).
Then G = J_Fᵀ Ω = (1/sin θ)[[1, −a/2], [−a/2, 1]] = E/sin θ and G⁻¹ = (1/sin θ)[[1, a/2], [a/2, 1]].
So the solution set is {λ·G⁻¹ : λ ∈ R} with λ = s·sin θ, positive covariances for λ > 0, and
E⁻¹ = (1/sin²θ)[[1, a/2], [a/2, 1]] = (1/sin θ)·G⁻¹, that is λ = 1/sin θ.

Under TI on T the Fourier block Ĉ(k) is Hermitian with Ĉ(−k) = conj Ĉ(k); its real part satisfies
the same equation (F̂(k) is real), and its imaginary part is antisymmetric, t(k)Ω, which F̂(k)
preserves (det F̂ = 1). So Ĉ(k) = λ(k)G(k)⁻¹ + i t(k)Ω with t(−k) = −t(k): the t-part is the
J_F-Hermitian block pairing the degenerate frequencies k and −k (PLAN Goal link; Prop 7).

**CT-DIRECT: green.** The family is one-parameter, equal to λ·G⁻¹ with G computed directly, and
E⁻¹ is in it with λ ∝ 1/sin θ.

### 1.3 CT-THERM

White noise (covariance V·I on a mode) has Cesàro limit λG⁻¹ with λ = ½ tr(G·VI) = V/sin θ (P2-MIN
r2 §3.4 formula; tr E = 2), that is V·E⁻¹: the thermal law. On a carrier where abs(a(k)) takes at
least two values (F2 with distinct frequencies; T with α ≠ 0 and L ≥ 3; Z), λ(k) = V/sin θ(k) is
not constant, so neither the thermal law nor the white-noise limit is a vacuum member, and neither
is so classified below. **CT-THERM: green.**

Observation (not a verdict): on F1, on F2 degenerate (A = aI) and on any carrier with abs(a(k))
constant, E⁻¹ = (1/sin θ)G⁻¹ is a vacuum member. The vacuum question is vacuous there, so no
candidate verdict below is decided on such a carrier.

### 1.4 CT-TARGET

KVP ("covariance ∝ g_J⁻¹") references g_J, and a floor with κ set to a quantum constant references
ħ; both fail N1 by definition, and neither is accepted as native below (NS-2 and NS-3(a) record
this). **CT-TARGET: green.**

### 1.5 CT-HYP (F4) and CT-NULL (F3)

- **F4, abs(a) > 2.** Lemma R1's algebra holds for every a, so the stationary symmetric C are
  s·[[1, a/2], [a/2, 1]], with determinant s²(1 − a²/4) < 0 for s ≠ 0: indefinite. The only
  stationary covariance is 0, and no tamed commuting J exists (Theorem 1, hyperbolic case). No
  stationary law with finite non-zero covariance and no vacuum member is reported on a hyperbolic
  mode. **CT-HYP: green.**
- **F3, α = 1/d on T, null sector.** On a = ±2, Lemma R1 gives C = s·[[1, ±1], [±1, 1]], rank one,
  supported on the static E-null vector (1, ±1) (agreeing with Prop 4(a)); g_J is undefined
  (Prop 3(a)). No vacuum member and no g_J is reported on the null sector. **CT-NULL: green.**

**Lemma R9 (H-FLOOR is incompatible with stationarity on the null sector).** On T at αμ = 1/d with
b = 0, every F-stationary second moment restricted to V_0 (and V_π) vanishes on the drift
directions (Prop 4(a)); V_0 is a symplectic subsystem (ω-orthogonal to V_rest), so the marginal
Robertson–Schrödinger condition with κ > 0, which requires σ_{V_0} > 0, fails. Hence no F-stationary
covariance on the whole of T at αμ = 1/d satisfies H-FLOOR with κ > 0. Every floor statement below
is therefore made on V_rest, or on carriers with abs(αμ) < 1/d.

### 1.6 CT-FIN (F5)

No finite-q vacuum, stationary Lagrangian background or finite-q floor is claimed anywhere in this
record; every statement is on the real lift. C-ENV Theorem 1 (`cenv-screen-20261127/REPORT.md` §4)
stands untouched. **CT-FIN: green.**

***

## 2. P1: NS-0, NS-1, NS-2

### 2.1 NS-0 (symmetry) — hand check

Let S be linear with S F S⁻¹ = F or S F S⁻¹ = F⁻¹ (translations, cubic rotations, J_F and its
U(1), internal symmetries commute with F; time reversal R(u, v) = (v, u) satisfies RFR = F⁻¹, by
direct substitution). Then S A S⁻¹ = S(F + F⁻¹)S⁻¹ = A, so S preserves every eigenspace of A.
Invariance of a stationary covariance under S therefore constrains it only inside each frequency
eigenspace, and λ(·) on distinct frequencies is left free: λ(A)·g_J⁻¹ is translation invariant,
cubic invariant (λ a function of a(k)), time-reversal invariant (G(k)⁻¹ is symmetric under the swap
of u and v; R maps Ω to −Ω, so it removes the t(k) blocks of §1.2 and nothing else) and
J_F-invariant (Prop 7 for every stationary law), for every λ ≥ 0. A symmetry acting as the full
unitary group of a degenerate frequency eigenspace would force an identity block there, but no
symmetry commuting with F (or inverting it) relates λ on different frequencies.

**Verdict NS-0: REPRESENTABLE-ONLY** (leaves λ(·) free; on T, Z and F2 with distinct frequencies).
N4: none listed (cannot reach NATIVE-SELECTOR). Controls guarding it: CT-THERM, CT-TARGET, CT-NULL
green.

### 2.2 NS-1 (Main Lemma 3 through LIFT; Cesàro relaxation) — cited

P2-MIN r2/r3 §3.4 (G): Cesàro limits of the second moments have covariance λ(k)·g_J(k)⁻¹ with
λ(k) = ½ tr(g_J(k)C₀(k)); white noise (the lift of product Haar, a reading of LIFT) gives the thermal
law E⁻¹; the thermal law is a fixed point; "the vacuum gives 0" (quoted as recorded, not
re-derived). Conditions recorded there: white noise as the lift of product Haar; abs(αμ) < 1/d.
§1.3 confirms on a mode that white noise relaxes to V·E⁻¹.

**Verdict NS-1: OBSTRUCTED (scoped)**: the candidate's relaxation reading forces a specific
non-vacuum member, the thermal law (or the zero covariance), on T and Z with abs(αμ) < 1/d and α ≠ 0, conditional on
white noise as the lift of product Haar and TI (P2-MIN's conditions). N4: none listed.

### 2.3 NS-2 (maximal entropy at a fixed conserved quadratic form) — cited

P2-MIN r2/r3 §3.4 (S): maximal entropy at a fixed mean of a conserved quadratic Q gives covariance
∝ Q⁻¹; the conserved forms include E, g_J, SM:296's Q_B and P_C, and the forms ω_B; "choosing g_J
is the vacuum choice, which is target-motivated, and the scale c is free".

**Verdict NS-2: REPRESENTABLE-ONLY**: the member depends on the choice of Q; the vacuum member
results only for Q = g_J, which fails N1 (CT-TARGET). N4: none listed. CT-FAMILY: no uniqueness is
reported (the selected member is not unique across Q).

***

## 3. P2: NS-3

### 3.1 Lemma R2 (vacuum member ⇔ H-SAT, among F-stationary covariances)

Carriers: T with abs(αμ) < 1/d, V_rest, F1, F2, F6 (finite-dimensional, E > 0). No TI, no
Gaussianity, no TP. Directions proved separately (§A.34):

- **(⇒)** σ = c·g_J⁻¹ with c > 0. J_F is ω-compatible (Theorem 1), so there is a symplectic basis
  that is g_J-orthonormal, that is G⁻¹ = S Sᵀ with S symplectic, and the symplectic eigenvalues of
  σ all equal c. H-SAT holds with κ = 2c.
- **(⇐)** σ F-stationary with all symplectic eigenvalues equal to κ/2 > 0. Williamson gives
  σ = (κ/2) S Sᵀ with S symplectic. Put J' = S Ω S⁻¹: J'² = −I, and J'ᵀΩ = S⁻ᵀ ΩᵀΩ S⁻¹ = (S Sᵀ)⁻¹
  using SᵀΩ = Ω S⁻¹ and ΩᵀΩ = I, so σ = (κ/2) g_{J'}⁻¹ with g_{J'} = J'ᵀΩ positive definite:
  J' is ω-compatible and tamed. Stationarity F σ Fᵀ = σ is equivalent to Fᵀ g_{J'} F = g_{J'},
  and, with FᵀΩF = Ω, Fᵀ J'ᵀ Ω F = (F⁻¹ J' F)ᵀ Ω, so to F⁻¹J'F = J'. Theorem 1's uniqueness gives
  J' = J_F, hence σ = (κ/2) g_J⁻¹.

So on these carriers the vacuum members are exactly the F-stationary covariances satisfying
H-SAT, with c = κ/2. H-FLOOR alone gives only σ ≥ (κ/2)g_J⁻¹ as quadratic forms on J_F-Hermitian
σ, that is λ(k) ≥ κ/2 and every degenerate block ≥ κ/2 (for J_F-Hermitian σ, T = σG commutes with
J_F and is g_J-self-adjoint; its eigenvalues are the symplectic eigenvalues).

### 3.2 NS-3(a)

As stated in PLAN §4 and recorded without further work: NS-3(a) is H-FLOOR, uniform across modes;
with H-SAT it gives the vacuum member (Lemma R2), without H-SAT only λ(k) ≥ κ/2. N2 reduces to
H-SAT, which fails N1 (PLAN §3).

**Verdict NS-3(a): REPRESENTABLE-ONLY** ("reduces to H-SAT"). N4: none listed.

**CT-DEGEN (F2 degenerate, A = aI).** F acts on the degenerate block as the scalar e^{iθ} in the
J_F-complex structure, so every positive J_F-Hermitian H on C² gives a stationary covariance; with
H = diag(κ/2, κ) it satisfies H-FLOOR and is not a vacuum member. A floor-only candidate therefore
does not force identity blocks, and none is accepted as doing so. Under H-SAT, H has all
eigenvalues κ/2, so H = (κ/2)I. **CT-DEGEN: green.**

**CT-FAMILY (F2 degenerate, indefinite ω_B).** For a floor stated with ω_B in place of ω, with
h_B = diag(1, −1) on the degenerate block, J_t = J_F·S_t, S_t = [[cosh t, sinh t], [−sinh t, −cosh t]],
satisfies S_t² = I and h_B S_t = [[cosh t, sinh t], [sinh t, cosh t]] > 0 (Hermitian), so each J_t is
an ω_B-compatible complex structure commuting with F (`PRESERVATION.md` §2), and (κ/2)g_{J_t}⁻¹,
with g_{J_t} = ω_B(J_t·, ·), is a stationary covariance saturating that floor, for every t. No
uniqueness is reported for any floor stated with an indefinite ω_B. **CT-FAMILY: green.**

### 3.3 NS-3(b): G-invariant floors

A floor is σ + (i/2)K ≥ 0 with K real antisymmetric; it is G-invariant when g K gᵀ = K for every
g ∈ G. For g symplectic, gᵀ = Ω⁻¹g⁻¹Ω, so g K gᵀ = K ⇔ g Y g⁻¹ = Y with **Y = KΩ⁻¹**: G-invariant
floors correspond to the elements Y of the commutant of G with YΩ antisymmetric. The symplectic
form whose Poisson matrix is K is ω_B = ω(B·, ·) with B = ±Y⁻¹ for the symmetric Y commuting with Ω
used below (the sign changes neither the floor nor its saturating covariances).

**Without P3: G = {F^t}. Lemma R3.**
- (a) For every function κ > 0 of the frequency, K = κ(A) ⊗ Ω is antisymmetric and F-invariant
  (κ(A) ⊗ I commutes with F, and FΩFᵀ = Ω). More generally Y ranges over the J_F-Hermitian
  commutant of F (`REPORT-r2.md` §2.3: the F-invariant antisymmetric forms are ω_B with B in that
  commutant), which includes non-identity blocks on degenerate frequencies.
- (b) A floor of (a) with Y positive is saturated by the stationary covariance ½ κ(A) g_J⁻¹ (per
  mode λ(k) = κ(k)/2; κ(A) ⊗ I commutes with g_J⁻¹ + iΩ ≥ 0, so the product is ≥ 0), which is unique
  among saturating stationary covariances by the ω_B robustness statement of `REPORT-r2.md` §2.3
  (B = ±Y⁻¹ definite selects ±J_F, and both give the same g_J).
- (c) On T with α ≠ 0, abs(αμ) < 1/d: an F-invariant K has Fourier blocks K̂(k, k') = 0 unless
  a(k) = a(k'). *Proof:* F̂(k)K̂(k, k')F̂(k')ᵀ = K̂(k, k'); in eigenbases of F̂(k), F̂(k') the
  coefficient of the (ε, ε') entry is multiplied by e^{i(εθ_k + ε'θ_{k'})}, which equals 1, with
  θ ∈ (0, π), only for ε' = −ε and θ_k = θ_{k'}. ∎ On F6 (d = 1), a(k) = a(k') iff k' = ±k; if K is
  supported on R × R with R inside a window of r consecutive sites and L ≥ r + 2, then for fixed k,
  K̂(k, ·) is (after a monomial factor) a polynomial of degree ≤ r − 1 in e^{ik'} vanishing at
  ≥ L − 2 ≥ r roots of unity, hence zero; so K = 0. **No nonzero floor supported on record cells in
  such a window is F-invariant.**

Floor sub-verdict, without P3: (f1) not sourced: G-invariance admits K = 0 and every κ(·);
(f2) not uniform: κ(·) and the degenerate blocks are free (R3(a)); (f3) G maps each frequency
eigenspace to itself and connects no two distinct frequencies; no record-cell floor is G-invariant
(R3(c)). N4: G-invariance does not force the same floor on record cells and field modes. N2: the
saturated member of an F-invariant floor is ½κ(A)g_J⁻¹; it is the vacuum member only if κ is
constant and the blocks are scalar, which is H-SAT (Lemma R2).

**With P3. Lemma R4.** G = ⟨F_S⟩, F_S(u, v) = (v, A_S v − u), A_S = Σ_e k_e E_e ⊗ M over armed edges
e = {n, m}, E_e = e_n e_mᵀ + e_m e_nᵀ.
- Under E-iso on a protocol set R (no other neighbour contributions), F_∅ = Q, Q(u, v) = (v, −u),
  and F_S Q⁻¹ = L_S, L_S(u, v) = (u, v + A_S u); Q L_S Q⁻¹ = U_S, U_S(u, v) = (u − A_S v, v). Write
  Y = [[P, Q'], [R', S]] (blocks on the sites of R, internal factor suppressed). Commutation with
  L_e for each edge gives Q'E_e = E_eQ' = 0 and S E_e = E_e P; with U_e, E_eR' = R'E_e = 0 and
  P E_e = E_e S; with Q, R' = −Q' and S = P. If every site of R lies on an edge, Q' = 0. P commuting
  with E_e makes the {n, m} block of P equal to [[p, r], [r, p]] and decouples rows and columns
  n, m from all other sites. If R is connected with at least three sites, a second edge at n or m
  forces r = 0, and connectedness forces one value p: **P = pI, and Y = I_{2|R|} ⊗ X with X ∈ M_6(R)**
  (the commutant of G_1 ⊗ I_6 is comm(G_1) ⊗ M_6(R)). K = YΩ = Ω ⊗ X is antisymmetric iff X is
  symmetric. For R a single edge (two sites) the commutant is two-dimensional: Y = (p + r)Π_+ + (p − r)Π_−
  on the symmetric and antisymmetric modes.
- Native coupling outside the armed set, on F6 (d = 1): G contains F and the shears L_e (from
  F_S F⁻¹ with one edge's coefficient changed). Commutation with F gives R' = −Q', S = P + AQ',
  AS = SA and AQ' = Q'A; with L_e, Q'E_e = 0 and S E_e = E_e P. Q' commutes with A and vanishes on
  e_n for armed-edge sites n; for two adjacent sites n, n + 1, the A-cyclic span of {e_n, e_{n+1}}
  is the whole of C^L (on each eigenvalue 2αμ cos k with k ≠ 0, π the projections
  (e^{ikn}, e^{−ikn}) and (e^{ik(n+1)}, e^{−ik(n+1)}) are independent), so Q' = 0 and S = P commutes
  with A. With at least two armed edges sharing a site, P e_n = p e_n for the armed sites, and the
  same cyclic-span argument gives P = pI. With one armed edge only, P can differ on the two
  sectors of the reflection through the edge midpoint.
- If arming acted on each internal component separately (not stated in SA-1(a′)), X would be
  forced diagonal, not scalar.

*Second route (§A.31, favourable sub-result).* Under E-iso, Y also commutes with N_e = L_e − I and
N'_e = U_e − I, hence with N'_e N_{e'} = diag(−A_e A_{e'}, 0), so P commutes with every A_e A_{e'}.
A_e² is proportional to E_nn + E_mm, and for edges {n, m}, {m, p}, A_e A_{e'} ∝ E_np. On a connected
R with ≥ 3 sites the products of the E_nn + E_mm give every E_nn, so P is diagonal; S = P and
S E_e = E_e P then give P_nn = P_mm along every edge, so P = pI, as above.

Saturation of a P3-invariant floor Ω ⊗ X (X > 0): ½ g_{J}⁻¹(I ⊗ X) is stationary and saturating
(as in R3(b)), unique by the ω_B robustness statement with B = I ⊗ X⁻¹ definite; it is the vacuum
member only if X ∝ I. For X indefinite, the S_t family of CT-FAMILY applies inside the 6-fold
internal degeneracy and no uniqueness holds.

Floor sub-verdict, with P3 (conditional on P3, and on E-iso where used; not native access):
(f1) not sourced: G-invariance admits K = 0 and leaves X free; (f2) uniform across sites and spatial
frequency modes of a connected armed set with ≥ 3 sites (under E-iso), and of F6 when ≥ 2 armed
edges share a site with native coupling elsewhere; not uniform across internal components (X a
free symmetric 6 × 6 block; three free block values a P_T1 + b P_E + c P_A1 if cubic invariance is
added, by Schur); not uniform on a single armed edge; (f3) under E-iso it reaches the cells of the
armed set and nothing outside; with native coupling elsewhere on F6 it reaches every site and mode.
N4: under P3, G-invariance forces the same floor (common X) on the record cells and on every field
mode G connects to them. N2: saturation of that floor gives the vacuum member only with X ∝ I, which
is H-SAT.

**Verdict NS-3(b): REPRESENTABLE-ONLY**, without P3 and with P3 (the latter conditional on P3 and
E-iso, not native access). CT-κ0: as κ → 0 (K → 0) the floor is vacuous and no member c·g_J⁻¹ with
c > 0 is forced. **CT-κ0 (NS-3): green.** CT-FAMILY, CT-DEGEN: green (§3.2). CT-HYP, CT-NULL: green
(§1.5; statements made on V_rest).

***

## 4. P3: NS-4 (alphabet cell area)

Lift map ℓ_s: x ∈ {0, …, q − 1} ↦ s·(x − (q − 1)/2). Product Haar lifts to the discrete uniform law
with per-coordinate variance V_H = s²(q² − 1)/12 and, per site and component, covariance V_H·I_2.
A site's conjugate pair has q² states in area (qs)², so the area per state is s². The site-local
floor reads: per site n and internal component, σ_n + (i·f s²)Ω_1 ≥ 0 (marginal symplectic
eigenvalue ≥ f s²), with f ∈ {1, 1/2, 1/(2π), 1/(4π)} not fixed natively (PLAN §4).

**Lemma R5 (decoupling obstruction).** Let A_{R,R^c} ≠ 0 (α ≠ 0, M invertible, R a proper nonempty
set of sites of a connected carrier: T, F6, F2 coupled, or Z with bounded operators). From
F C Fᵀ = C, blockwise with D = C_uu: C_vv = D and C_uv + C_vu = D A = A D.
- (a) If C has no cross-covariance between V_R and V_{R^c} and D_RR > 0, the (R, R^c) block of
  D A is D_RR A_{R,R^c} = 0, a contradiction. In particular: **under H-FLOOR (σ > 0), no
  F-stationary covariance has a pure marginal on any proper nonempty R at the same κ** (a pure
  marginal under H-FLOOR at the same κ forces the cross-covariance to vanish: the kernel of
  H_RR = σ_R + (iκ/2)Ω_R is a complex Lagrangian L with L ⊕ L̄ = C^{2|R|}, and H ≥ 0 gives
  H_{R^c R} = σ_{R^c R} = 0 on L and on L̄).
- (b) If C is ultralocal (D, C_uv, C_vu site-diagonal), the (n, m) block of D A is D_n A_nm = 0 for
  neighbours n, m, so
  D = 0 and C = 0 (when every site has a neighbour m with A_nm invertible, as for M = μI_6,
  αμ ≠ 0): **no nonzero ultralocal F-stationary covariance exists**, with or without a floor.

*Corollary (R6).* The vacuum member satisfies H-FLOOR at κ = 2c with equality, so its marginal on
every proper nonempty R, a single site included, is strictly mixed: the vacuum member does not
saturate a site-local or record-cell floor at its own κ. Second route on F6: if J_F preserved V_R,
then from J_F(e_n, 0) = (−s(A)⁻¹Ae_n/2, −s(A)⁻¹e_n), s(A)⁻¹ and then A would preserve C^R, which
fails on a connected ring.

**Lemma R7 (site-local and record-cell floors induce no per-mode floor).** On F6 (d = 1, L ≥ 5,
0 < abs(αμ) < 1), let R be r ≤ L − 2 consecutive sites and k* any mode. With λ > 0 and h the
indicator of a ≠ a(k*), C = λ·h(A)g_J⁻¹ is F-stationary and positive semidefinite with λ(k*) = 0.
The plane waves with k ≠ ±k* restricted to R span C^r (Vandermonde in distinct e^{ik}); their sum
Σ b_k b_k^† is real (closed under k ↦ −k) and positive definite, and each G(k)⁻¹ ≥ m_k I_2 with
m_k = (1 − abs(a_k)/2)/sin θ_k > 0. So σ_R ≥ λε·I for some ε > 0, and for λ ≥ κ/(2ε),
σ_R + (iκ/2)Ω_R ≥ σ_R − (κ/2)I ≥ 0. For a single site (r = 1) a single frequency pair suffices:
C = λ_0 g_J⁻¹ restricted to ±k_0 (k_0 ∉ {0, π}) gives σ_n = (2λ_0/(L sin θ_0))[[1, a_0/2], [a_0/2, 1]],
with symplectic eigenvalue 2λ_0/L.

**The four NS-4 questions.**
- *Does any F-stationary law saturate a site-local floor?* Product (site-by-site) laws: no
  (Lemma R5(b)). Non-product laws together with H-FLOOR at the same κ: no, not at a single site
  (Lemma R5(a)). Without H-FLOOR: yes, by non-vacuum stationary laws (Lemma R7 at r = 1 with
  λ_0 = L f s²/2; also the thermal law scaled so that its site marginal has symplectic eigenvalue
  f s²). The implication "site-by-site saturated ⇒ ultralocal" stated in PLAN §4 holds for product
  laws and, for non-product laws, only jointly with H-FLOOR at the same κ.
- *Is the induced floor mode-independent?* It induces no per-mode floor (Lemma R7): λ can vanish
  on every mode but one frequency pair.
- *N4: on-site variance against the lifted product-Haar variance.* For a TI stationary covariance
  with scalar internal blocks, σ_n = W·[[1, ā/2], [ā/2, 1]] with W = Σ_k λ_k/(L sin θ_k) and ā the
  W-weighted mean of a_k (the t(k) blocks cancel in σ_n). The site floor gives
  Var(u_n) = W ≥ f s²/√(1 − ā²/4) ≥ f s², so Var(u_n)/V_H ≥ 12f/(q² − 1)·(1 − ā²/4)^{−1/2}. The vacuum
  member saturating H-FLOOR at κ/2 = f s² has Var(u_n) = f s²·⟨1/sin θ⟩ (⟨·⟩ the average over modes)
  and Var(u_n)/V_H = 12f⟨1/sin θ⟩/(q² − 1). The lifted product-Haar law meets the site floor iff
  (q² − 1)/12 ≥ f: for q = 2 only f ∈ {1/(2π), 1/(4π)}; for q = 3, f ≤ 1/2; for q ≥ 4, all four
  values.
- *N3 and CT-SCALE.* Every ratio above is independent of s: **CT-SCALE: green** (no c is reported
  in absolute lift units). Each ratio depends on f, which is not fixed natively, so N3 is
  SCALE-FREE by rule and the ratio is reported up to f.

Floor sub-verdict NS-4: (f1) not sourced natively: Main:606 states no uncertainty relation for the
finite stochastic laws, and read resolution as such belongs to #1738; it enters only as a posited
site-local floor with f unfixed; (f2) not mode-independent (Lemma R7); site-local saturation is
OBSTRUCTED for product laws and jointly with H-FLOOR at the same κ (Lemma R5), and is attained
without H-FLOOR by non-vacuum laws; (f3) reaches each site's marginal, a joint constraint on all
modes with positive weights, and no individual mode.

**Verdict NS-4: REPRESENTABLE-ONLY.** The candidate's floor does not force a specific member or
the absence of stationary members (it is met and saturated by stationary non-vacuum laws); its N2
needs saturation of a uniform floor, which is H-SAT. OBSTRUCTED holds for the two scoped
sub-readings of (f2). The headline is the same under either classification (§6.4). CT-κ0: f → 0 (or
s → 0) makes the floor vacuous; no member is forced. **CT-κ0 (NS-4): green.** CT-FIN: green (§1.6).

***

## 5. P4: NS-5 (observer's own cells, on F6)

Setting: F6 (d = 1, L ≥ 5, 0 < abs(αμ) < 1, M = μI_6), record cells R (r consecutive sites,
r ≤ L − 2), native coupling F (no P3).

- **Alternative (i)** (floor on the record cells only: σ_R + (iκ/2)Ω_R ≥ 0). Transport: the floor at
  tick t on the law at time 0 is a floor on the symplectic subspace F^{−t}V_R; over all t it
  involves the Fᵀ-cyclic span of the record functionals, which on F6 has a non-zero component on
  every frequency. For a stationary law the constraint is the same at every tick. It reaches no
  individual mode: for every k* there are stationary covariances meeting it with λ(k*) = 0
  (Lemma R7). Jointly with H-FLOOR at the same κ its saturation is impossible (Lemma R5(a)), and the
  vacuum member's R-marginal is strictly mixed (R6), so the R-floor yields only the lower bound
  c ≥ κ_R/(2ν_R), ν_R > 1 the least symplectic eigenvalue of the R-marginal of g_J⁻¹.
- **Alternative (ii), floor reading** (at most one known functional per record cell, "known"
  meaning zero variance). Every TI stationary covariance with non-zero components has a positive
  definite site marginal (§4, σ_n = W·[[1, ā/2], [ā/2, 1]]), so the vacuum member and the thermal law
  meet it; it selects nothing.
- **Lemma R8 (the exact SA-1(c) state condition on a stationary background).** If an F-stationary
  covariance C gives zero variance to a functional ℓ = p·u_n + q·v_n, (p, q) ∈ R^12 non-zero, of one record
  cell, then Cℓ = 0, and from FCFᵀ = C, C(Fᵀ)^{±1}ℓ = F^{∓1}Cℓ = 0: ker C contains the Fᵀ-cyclic
  span of ℓ, hence ℓ's spectral component on the k = 0 eigenspace of A (non-degenerate:
  a(k) = a(0) only at k = 0), which is non-zero, and its image under F̂(0)ᵀ, which is not parallel
  to it (F̂(0) has no real eigenvector for abs(a(0)) < 2). So C vanishes on the two-dimensional
  subspace of the k = 0 mode spanned by the k = 0 components of ℓ and Fᵀℓ (the whole k = 0 mode
  for a single internal component); in particular Var(Σ_n (p·u_n + q·v_n)) = 0. No TI is used. **The vacuum member, positive definite, is
  excluded**, as is every covariance positive on the k = 0 mode. (The same argument holds on T for
  any d with abs(αμ) < 1/d.)

Floor sub-verdict NS-5: (f1) conditional on H-FLOOR alternative (i) or (ii) (posited access), not
native; (f2) not uniform: no per-mode floor (Lemma R7); (f3) N4 consequence: the set of modes the
constraint reaches individually is empty; it is one joint constraint involving every frequency with
non-zero amplitude on R (on F6, all), and imposes no constraint on any single mode, inside or
outside the protocol region. The literal SA-1(c) state condition, imposed on a stationary
background, excludes the vacuum member (Lemma R8): half-known ready cells are not part of any
F-stationary background positive on k = 0.

**Verdict NS-5: REPRESENTABLE-ONLY** under both floor readings (i) and (ii) (vacuum admissible, not
selected; N2 needs H-SAT). The exact SA-1(c) state condition is not a floor; it is recorded in (f3)
and does not enter the row. CT-κ0: κ_R → 0 makes alternative (i) vacuous; no member is forced.
**CT-κ0 (NS-5): green.**

***

## 6. Result

### 6.1 Control record

| Control | Fixture | Status | Where |
| --- | --- | --- | --- |
| CT-DIRECT | F1 | green | §1.2 |
| CT-THERM | F2 distinct, T, Z | green (vacuous on F1 and F2 degenerate, as recorded) | §1.3 |
| CT-TARGET | KVP; κ = quantum constant | green | §1.4 |
| CT-HYP | F4 | green | §1.5 |
| CT-NULL | F3 | green; Lemma R9 added | §1.5 |
| CT-FAMILY | F2 degenerate, indefinite ω_B | green | §3.2 |
| CT-DEGEN | F2 degenerate | green | §3.2 |
| CT-κ0 | NS-3, NS-4, NS-5 | green | §3.3, §4, §5 |
| CT-FIN | F5 | green | §1.6 |
| CT-SCALE | ℓ_s rescaled (NS-4) | green | §4 |

No control failed; no verdict is VOID.

### 6.2 Per-candidate table

| Id | N1 | N2 | N3 | N4 | N5 | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| NS-0 | holds | fails: λ(·) free | — | none listed | green | REPRESENTABLE-ONLY |
| NS-1 | holds | forces thermal E⁻¹ (or 0) | — | none listed | green | OBSTRUCTED (scoped; P2-MIN's conditions) |
| NS-2 | fails for Q = g_J | member depends on Q | — | none listed | green | REPRESENTABLE-ONLY |
| NS-3(a) | H-SAT fails N1 | reduces to H-SAT | undecidable (no lift map) | none listed | green | REPRESENTABLE-ONLY |
| NS-3(b) no P3 | holds | fails: κ(·), blocks free | undecidable | checked: no | green | REPRESENTABLE-ONLY |
| NS-3(b) P3 | conditional on P3, E-iso | fails: X free; reduces to H-SAT | undecidable | checked: yes (common X) | green | REPRESENTABLE-ONLY, conditional on P3 and E-iso, not native access |
| NS-4 | posited site floor; f target-read | fails: no per-mode floor; reduces to H-SAT | SCALE-FREE by rule (f) | checked (§4) | green | REPRESENTABLE-ONLY |
| NS-5 | conditional on alternative (i)/(ii) | fails: no per-mode floor; reduces to H-SAT | undecidable | checked: empty individual reach | green | REPRESENTABLE-ONLY |

### 6.3 Floor sub-verdicts (f1)–(f3)

| Candidate | (f1) sourced? | (f2) uniform across modes? | (f3) what it reaches |
| --- | --- | --- | --- |
| NS-3(b), no P3 | no | no: any κ(A), any positive J_F-Hermitian commutant block | each frequency eigenspace separately; no record-cell floor is G-invariant |
| NS-3(b), P3 | no (G-invariance constrains form, admits K = 0) | spatially yes on a connected armed set with ≥ 3 sites (E-iso), and on F6 with ≥ 2 armed edges sharing a site; internal 6 × 6 block X free; no on a single edge | E-iso: the armed set only; native coupling elsewhere (F6): every site and mode |
| NS-4 | no (Main:606; resolution with #1738); posited with f unfixed | no per-mode floor; saturation OBSTRUCTED for product laws and with H-FLOOR at the same κ | each site marginal; no individual mode |
| NS-5 | conditional on alternative (i) or (ii) | no per-mode floor | joint constraint on all frequencies; individual reach empty; exact SA-1(c) excludes the vacuum |

The unit's question, answered within the listed candidates: **H-FLOOR, or a weaker alternative,
is not natively sourced** by NS-3(b), NS-4 or NS-5; under P3 a G-invariant floor is forced to be
spatially uniform but not internally scalar; **vacuum selection reduces exactly to H-SAT**
(Lemma R2, both directions, on T with abs(αμ) < 1/d, V_rest and F1, F2, F6, covariance level).
H-SAT contains two separable parts: saturation of an F-invariant floor, and uniformity of that floor
(κ constant across frequencies and scalar on every degenerate block, the internal block included).
Under P3, G-invariance forces the spatial part of the second; it forces neither the internal part
nor the first, and it sources no floor.

### 6.4 Headline (generated from PLAN §8)

No control failed. Every candidate is OBSTRUCTED (NS-1) or REPRESENTABLE-ONLY (all others), so the
headline is:

**REPRESENTABLE-ONLY.** Conditional on LIN and LIFT; on TI where λ(k) is used (NS-0, NS-1, NS-4's
variance formulas); on P2-MIN's conditions for NS-1; on P3 and E-iso for NS-3(b) with P3; with
N2 reducing to H-SAT for NS-3, NS-4 and NS-5. TP is not used (covariance level throughout).
Conditional on unqualified access hypotheses; not a physically qualified phase comparison.
Uniqueness of J_F given these posits is not selection of complex over real or quaternionic
descriptions (COMPLEX-PHYS SEL-NONE stands). Floor sub-verdicts: §6.3. Each negative is stated for
the listed candidate, carrier and access only.

The headline lies in the set anticipated in PLAN §4. It does not depend on whether NS-4's
site-local saturation sub-readings are entered as the row (OBSTRUCTED) or recorded in (f2)
(REPRESENTABLE-ONLY), since both classes give the same headline.

### 6.5 Hypotheses (PLAN §3), as used

| Id | Support (M / P / E), unchanged from PLAN §3 | Used by |
| --- | --- | --- |
| LIN | M consistent; P explicit local hypothesis; E none specific | all |
| LIFT | M consistent; P open (#1636); E none | all; ℓ_s for NS-4 |
| TI | M consistent; P corpus measure selections are TI; E none specific | NS-0, NS-1, NS-4 variance formulas |
| TP | M Theorem P; P clustering unsourced; E none specific | not used |
| P3 | M consistent; P not native; E none | NS-3(b) with P3 |
| E-iso | M consistent; P idealization; E none | NS-3(b) with P3 (armed-set case) |
| H-FLOOR | M consistent; P target-read, not sourced by NS-3 to NS-5 (§6.3); E target only | conjunctive sub-results R5(a), R6, NS-4 N4 comparison; no verdict assumes it |
| H-SAT | M consistent; P target-read; E none | N2 reductions of NS-3, NS-4, NS-5; Lemma R2 |

### 6.6 First unsupported link, per target

Support status: L1 LIN, explicit local hypothesis. L2 LIFT, posited (open, #1636). L3 P3, posited.
L4 E-iso, posited. L5 TI posited; TP posited (clustering unsourced). L6 vacuum selector with native
scale, open: not supplied by NS-0 to NS-5; reduces exactly to H-SAT, which is target-read. L7 native
preparation of the background, open (#1735). L8 non-Gaussian element, open. L9 event law, open
(#1736).

With L1–L5 granted as posits:
- **T1 (complex structure):** J_F follows from (F, ω) under L1, L2 (Theorem 1) for every stationary
  law; L6–L9 are not on its chain. No link in L1–L9 fails; what remains open for T1 lies outside
  this list (selection of complex over real or quaternionic descriptions, COMPLEX-PHYS; physical
  qualification, NOT PASSED).
- **T2 (relative phase, as a J_F rotation):** same chain as T1 (Prop 7 for every stationary law); no
  link in L1–L9 fails, with the same outside items.
- **T3 (noncommuting transformations, in the minimum-uncertainty form in which the recorded
  complementarity is stated):** first failing link **L6**; L7, L8 and L9 are also open.

### 6.7 Stopping rule and order

The unit stopped because every candidate has a verdict. Order followed PLAN §9: P0, P1 (NS-0,
NS-1, NS-2), P2 (NS-3(a), NS-3(b) without P3, with P3), P3 (NS-4), P4 (NS-5), each verdict recorded
before the next section. No step needed an ingredient outside PLAN §3. No H-SAT mechanism was
introduced.

### 6.8 Execution notes

- PLAN §4's NS-4 first step presumes "a site-by-site saturated law is ultralocal"; this holds for
  product laws and, for non-product laws, only jointly with H-FLOOR at the same κ (Lemma R5, R7). The
  candidate row is decided on the candidate's floor as stated; the two OBSTRUCTED sub-readings are
  recorded in (f2). The plan is otherwise executed as written.
- PLAN §8's per-candidate classes do not name "excludes the vacuum member without forcing a specific
  member". It arises only for the exact SA-1(c) state condition (Lemma R8), which is not a floor and
  is recorded in NS-5's (f3), not as a row.
- The caller's request mentioned scripts; PLAN §6 and §11 state that no script is written or run, so
  none was.

### 6.9 §A.42 item 8 trace

| Reference | Attached claim | Classification |
| --- | --- | --- |
| #914 comments 7359862656, 7366688339 | authorization, OQ-1 answer | provenance; owner decisions quoted in the Standing |
| PR #1737; PLAN.md and PLAN-REVIEWS.md on this branch (`d333cf6c`, `05f890b3`) | decision rules, candidate list, controls | support in this record's own directory; not on `main`; lands with this record if it lands |
| Corpus records at `D` (COMPLEX-CARRIER r2 and preservation, P2-MIN r1 and r2/r3, SMD-sourcing, C-ENV, apparatus-1, Main:606) | the cited inputs of §1.1 | support on `main` at `D` |
| arXiv:1111.5057; Mari–Eisert | none | unused |
