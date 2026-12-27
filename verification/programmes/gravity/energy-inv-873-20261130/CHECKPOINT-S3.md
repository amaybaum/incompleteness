# ENERGY-INV (#873): stage S3 checkpoint (Lemma P and controls)

## 0. Header

- **Frozen plan.** `ea0c350bf7c1adeaf9216efc8524f55fed72d226`. S2 checkpoint at `c1c494beaa3d573d9fc1acc1cd60d390aefe3ffb`.
- **Base.** D is `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`. Line numbers are at D.
- **Stage.** S3 only:
  - Lemma P (PLAN §2.2), written out and checked by hand before any E1 run;
  - the controls of PLAN §5, run with E1 and E2 locally under OQ-4.
- **Not here.** No S4 derivation and no label.
- **Status.** Writer's checkpoint. Nothing here is established on `main`, and no premise is adopted (§A.50 item 6). E3 stays closed under decision N.
- **Script.** `s3_controls.py` in this directory, standard library only, run as `python3 -I s3_controls.py`.
  - All arithmetic is exact: integers, `fractions.Fraction`, or residues mod P = 2^61 − 1 (prime). No floating point is used.
  - Exit status 0 means every control passed.
  - Two runs gave byte-identical output.

## 1. Lemma P (period lifting), with proof

**Statement.** Let ρ be a density on a box window W.
- (a) If a configuration s of ℤ^d has period L in every direction, then for every k ≥ 1 its total on the kL-torus equals k^d times its total on the L-torus.
- (b) The torus dynamics commute with this lifting.
- (c) Hence, for any L₀, conservation on every torus with L ≥ L₀ is equivalent to conservation on every torus.

**Proof.**
- (a) The torus map on (ℤ/L)^d is, by definition (PLAN §2.2), the rule on ℤ^d restricted to Lℤ^d-periodic configurations. For L ≤ 2 this is why a neighbour is counted with multiplicity. The window reading ρ(s|_{x+W}) of a periodic s depends only on x mod L. Each residue class mod L has exactly k^d representatives in (ℤ/kL)^d. So Q_{kL}(s) = k^d·Q_L(s).
- (b) An L-periodic s is also kL-periodic. The rule on ℤ^d commutes with translations, so F(s) is L-periodic. The L-torus map and the kL-torus map are both F applied to the same configuration of ℤ^d, so they commute with the lifting.
- (c) Suppose conservation holds on every torus with L ≥ L₀. Given any L, choose k with kL ≥ L₀. Then Q_L(F s) = k^{−d}·Q_{kL}(F s) = k^{−d}·Q_{kL}(s) = Q_L(s). The converse is immediate. For a Γ′-periodic family the same argument runs over the L that Γ′ divides. ∎

**Hand check.** Done before any E1 run.

**Exact spot check (script, LEMMA-P).** 100 trials, seed 20261131, at (d, L, k) ∈ {(1, 3, 2), (1, 4, 3), (2, 2, 2), (2, 3, 2), (3, 2, 2)}. These include L = 2, where neighbours have multiplicity. Totals multiply by k^d, and F commutes with lifting: PASS.

**Consequence for E1.** Every true T2 density satisfies every torus equation at every L, so E1's solution space contains the true space at any sampled L (PLAN §4.2).

## 2. The E1 certificate as implemented

- **The equations.** For a box window W with n = k^{|W|} unknowns (k = q² site symbols u·q + v for the second-order rule), each state s on a torus gives one integer row: the window-pattern counts of F(s) minus those of s.
- **Deduplication.** Rows are deduplicated as integer vectors, and the rank mod P of the unique rows is computed.
- **The known set.** T is the §2.2 generators: the constant, plus g∘σ_j − g with g of range r − 1 in direction j. K is T, plus any explicit densities the control expects. Every vector in K is checked against every unique row in exact integer arithmetic. The count of failures is reported as `known_violations` and must be 0.
- **Exact ranks.** rank_Q(T) and rank_Q(K) are computed exactly, by Gaussian elimination over `Fraction`.
- **Certificate.** If rank_P(rows) + rank_Q(K) = n, then the conserved space over ℚ at that window is exactly span(K). The reason: nullity over ℚ ≤ n − rank_ℚ(rows) ≤ n − rank_P(rows) = rank_Q(K), and K lies in the null space.
  - The number of nontrivial densities is then rank_Q(K) − rank_Q(T), exactly.
  - With K = T, a certified run is NONE-AT-RANGE-r.
- **States.** States are enumerated exhaustively when k^N ≤ 4·10⁶. Otherwise 4n states are sampled, seeded with the control's base seed plus L.

## 3. Controls

| Control | Result | Key measurements |
|---|---|---|
| C-N | PASS | **d = 1:** rank_Q(T) = k^{w−1} (w ≥ 2) and 1 (w = 1), as derived in §4: 1, 4, 16 for q = 2 at w = 1, 2, 3, and 9 for q = 3 at w = 2. **Independent character count** (the trivial-space lemma in character form, CHECKPOINT-S2 §3.4): rank_Q(T) equals n minus the number of nonzero translation classes of character patterns on W, at every window tested: d = 1 as above; d = 2, q = 2: W = (2,1) gives 4 and W = (2,2) gives 28; d = 3, q = 2, W = (2,1,1) gives 4; d = 2, q = 3, W = (2,1) gives 9. **Conservation of T:** 0 violations on the d = 2, W = (2,2), L = 5 torus (1024 sampled states, seed 20261145) |
| C-POS-1, relation | PASS | a′_z = αa_{z+1} and b′_z = αb_{z−1} hold on 30 random states for each (q, α, L), L = 3–8, (q, α) ∈ {(2,1), (3,1), (3,2), (5,4), (7,6), (5,1)}; seed 20261150. Hand: a′_z = v_z − α(α(v_z + v_{z+2}) − u_{z+1}) = α(u_{z+1} − αv_{z+2}) = αa_{z+1} when α² = 1; b likewise |
| C-POS-1, E1 counts | PASS | All certified, with known_violations = 0. Nontrivial counts: q = 2, α = 1: 0, 2, 4 at w = 1, 2, 3; q = 3, α = 1, w = 2: 4; q = 3, α = 2, w = 2: 2. These equal G3-HOM's counts and R1-INF's prediction. L = w+3 to w+6; exhaustive except q = 3 at L = 7, 8 (324 sampled states each, seeds 20261261+L and 20261262+L). The D1 half of this control ("D1 returns these orbits") is completed at S4, before any label |
| C-POS-2, E1 | PASS | Rule 184, encoded as a first-order map on {0,1}^L with windows of x: at w = 2, rank_Q(K) = 3 (conserved dimension), rank_Q(T) = 2, nontrivial = 1, certified; L = 4–8 exhaustive |
| C-POS-2, E2 | PASS | Exact solve over ℚ of ρ_z(F s) − ρ_z(s) + J(window_z) − J(window_{z−1}) = 0, with ρ = x and J on 3 sites, over 3552 equations (L = 4–8, exhaustive). A solution exists, namely J = x_z(1 − x_{z+1}); the known flux satisfies every equation; the null space has dimension 1 (an additive constant) |
| C-POS-3 | PASS | Translation: every row is exactly zero (one unique row, the empty one), so every one of the n = 16 densities at w = 2 is conserved. L = 5, 6 exhaustive. The `certified` flag is not used here, since K is only T |
| C-NEG-1 | PASS (E1 and hand parts) | d = 1, q = 2, α = 1, w = 1: certified, nontrivial = 0 (L = 4–7 exhaustive). Hand facts checked exactly at L = 7: (0, e₀) takes (N_u, N_v, N_uv) to (1, 2, 0); (e₀, 0) takes it to (0, 1, 0); from (e₀, e₀), N_uv goes 1 → 3 in two steps. With ρ = c + a[u=1] + b[v=1] + e[u=1][v=1], these give a + b = 0, b − a = 0 and e = 0. The D1 half is completed at S4, before any label |
| C-NEG-2 | PASS | A seeded bijection (seed 20261630) of the 4⁶ states of the L = 6 ring: certified, nontrivial = 0 at w = 1 and at w = 2; exhaustive |
| C-MOD | PASS | E, Q_B (B = Σ_j(T_j + T_j⁻¹)) and P_C (C = Σ_j(T_j − T_j⁻¹)) are conserved mod q on 900 random states (seed 20261730): d = 1–3, q ∈ {2, 3, 5, 7}, α ∈ {1, 1/d where it exists}. Countercontrol: (Av)_i = v_{i+1} at d = 1, q = 2, L = 3 violates E's conservation on 24 of 64 states |
| C-LIFT | PASS | In the stated convention (representatives 0, …, q − 1; Av over ℤ), the q = 3 witness gives E from 8 to 5. With Av reduced mod q first, E′ = 17 (recorded only). At q = 2, α = 1: 2E = N_L + N_R on every state for L = 3–8 (exhaustive), and the integer E is conserved there |
| C-T4-1 | PASS | d = 1, q = 2, α = 1: N_L and N_R are independent modulo trivial on the L = 6 ring (exact determinant, seed 20261830). The T4 rule returns T4b NOT-MET by (ii) and T4d NOT-EVALUATED; headline EXISTS-MATHEMATICAL-ONLY |
| C-T4-2 | PASS | d = 1, α = 1, q = 5 and 7 (seeds 20261935, 20261937): ρ = ½(ℓ(a_z)² + ℓ(b_z)²) is conserved; ℓ(a_z)ℓ(a_{z+1}) is conserved and independent of ρ modulo trivial; the explicit current J_z = −½ℓ(a_{z+1})² + ½ℓ(b_z)² is verified exactly. T4d: on states with symmetric lifts \|u\|, \|v\| ≤ 1, the total of ρ equals the real wave energy E = u·u + v·v − u·Av exactly (μ = 1, λ = 0, no coboundary). The T4 rule returns T4d MET and T4b NOT-MET; headline EXISTS-MATHEMATICAL-ONLY |
| C-D2 | PASS | Hand re-derivation: CHECKPOINT-S2 §3.5. Exact check: d = 1, α² = 1 gives roots αx^{±1} for (q, α) ∈ {(2,1), (3,1), (3,2), (5,4), (7,6)}. For d = 2, 3, q ∈ {2, 3, 5, 7} and α ∈ {1, 1/d where it exists}, D_n(A) for n = 1–12 carries every corner x_j^{±n} with coefficient α^n and has at least 2d monomials |

**All controls are green (19 checks, 0 failures).** No label depends on a failed control.

**Controls with a remaining half.** The D1 halves of C-POS-1 and C-NEG-1 are completed at S4, before S5 assigns any label.

## 4. Two hand derivations used above

- **C-N, d = 1.** The coboundary map g ↦ g∘σ − g acts on functions of w − 1 sites (dimension k^{w−1}). Its kernel is the constants, since g(c₁…c_{w−1}) = g(c₀…c_{w−2}) for every word forces g to be constant. So its image has dimension k^{w−1} − 1. The constant function is not in the image, because coboundaries average to 0 under the uniform weighting. Hence rank_Q(T) = k^{w−1}, and 1 at w = 1.
- **C-T4-2, T4d.** On states without wrap of the differences, let ũ and ṽ be the symmetric lifts. Then ℓ(a_z) = ũ_z − ṽ_{z+1} and ℓ(b_z) = ũ_{z+1} − ṽ_z. Summing:
  - Σ ½[(ũ_z − ṽ_{z+1})² + (ũ_{z+1} − ṽ_z)²] = Σ(ũ_z² + ṽ_z²) − Σ ũ_z(ṽ_{z+1} + ṽ_{z−1}) = E(ũ, ṽ) at α = 1.
  - This is an identity of totals. The script checks it exactly.

## 5. Artifacts

| File | SHA-256 |
|---|---|
| `s3_controls.py` | `fcfda04642ade138d19135cca25834640053450c1389cbc96d9e33810c3e6b5b` |
| Its standard output | `bbdfa28a5af64f43aa4d2a64222c1ef02ed943cbb2e69d95e7813ad4452fd42a` |

- **Run.** `python3 -I s3_controls.py` in an empty directory. It ran in about 50 seconds locally, without CI.
- **Recorded parameters.** P = 2^61 − 1. Base seed 20261130; each control's seed is printed with its result. Exhaustive bound 4·10⁶ states. Sample count 4n where a torus is sampled.

## 6. Checkpoint CK-D (prepared)

- **This commit.** It carries the controls and Lemma P, separately from and before any S4 derivation or S5 label. The ancestry check is made at S5.
- **Exactness (CK-E, prepared for S4).** Integer, rational and mod-P arithmetic only; seeds, P and sample counts recorded; trivial generators checked against every equation.

## 7. Off-`main` trace (§A.42 item 8), S3

| Reference | Used for | Classification |
|---|---|---|
| This checkpoint and `s3_controls.py`, on `research/energy-inv-873-20261130` | The controls | The unit's own records; they land with the unit |
| The plan and the S2 checkpoint on the same branch | Definitions and sources | The unit's own records |

The known answers come from records on `main`: G3-HOM §1.2, R1-INF Prop. 6, SM:296. Literature is used only as recorded at S2.

## 8. Next

S4 derivations: D1 (including the trivial-space lemma and the D1 halves of C-POS-1 and C-NEG-1), D1′, D2 assembly, D3, then D4 and D5. E1 runs at the PLAN §4.2 bounds, and E2 where a T2 density is found.
