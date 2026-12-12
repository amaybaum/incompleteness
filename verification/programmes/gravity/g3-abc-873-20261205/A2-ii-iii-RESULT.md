# G3-A, A2(ii) and A2(iii) on C-RND (#873)

**Status.** rev1, WIP / UNVERIFIED. It answers the independent review of rev0 at `851aeb6a` (REVISE: blocking findings 1–2, nits 3–11). Rev0 was independently reviewed (REVISE); rev1 was re-reviewed by the same reviewer (ACCEPT WITH NITS, nits applied). Paper-only. Model-written derivation [W]: not kernel-checked, no computation run. Plan and Stage 0: `programmes/gravity/g3-abc-873-20261205/PLAN.md` and `STAGE0.md` at `02429650`. A1: `A1-RESULT.md`, accepted with nits at `130801ee` and recorded on #1783. Base `main` `63a7fc63`. Paths are under `verification/` unless they start with `papers/`. §1.4 and the A2(ii) label apply the owner decision recorded at #1783 comment 7443138984.

**Goal link (§A.47).** #873: decides, on C-RND, whether approximate balance (A2(ii)) or an exactly conserved additive real E (A2(iii), Q-P3's primary question) supplies a G3-A candidate.

**Object.**
- Q is the rule `x' = G(S x̂) − p mod q`, with `G(s) = ⌊(s+1)/3⌋` and `x̂` the representatives 0…q−1 (SM:294, SM:298). It acts on all periodic configurations of ℤ³, which are G3-W1's tori.
- RZ is the same rule over ℤ. `L(p,y) = (y, Ay − p)`, with `A = S/3`, is the real linear rule.
- Write `Fc = Lc + (0, e(c))`, where `e_n = G((Sy)_n) − (Sy)_n/3`. It equals 0, −1/3 and +1/3 when `(Sy)_n` is ≡ 0, 1 and 2 mod 3.
- Densities have a fixed finite range on every torus (ENERGY-INV `PLAN.md` §2.2).

Two facts used throughout [W]:
- `G(s + 6a) = G(s) + 2a`. So Q equals `a +` RZ on configurations whose values, and their images, stay in `[a − B, a + B] ⊂ [0, q−1]` (cf. G3-W1 Lemma 1, re-derived here).
- A configuration on a torus of side L lifts to side kL. Its total is multiplied by k^d, and F commutes with the lift.

**A1's outcome, used here.**
- All of E-a to E-g stay mandatory, and E-c includes exact global conservation (E-c on the whole torus; GR:58, :70).
- No error analysis on `main` shows that approximate conservation would preserve GR:70's identity (`A1-RESULT.md`, A1 outcome).
- A2(ii)'s approximate form is therefore a separately labelled relaxation on C-RND only, and nothing here bears on GR:70.

***

## 1. A2(ii), approximate balance

**1.1 The linear energy has an exact local balance with a rounding source** [W]. Let `ε_n = u_n² + v_n² − u_n(Av)_n` for the state `(u,v) = (x_{t−1}, x_t)`, and let `x' = x_{t+1}`. Substituting `(Av)_n = x'_n + u_n − e_n` gives, at every site,

  `ε_n(v,x') − ε_n(u,v) = −Σ_{m∼n} J_{n→m} + σ_n`, with `J_{n→m} = (1/3)(v_n x'_m − x'_n v_m)` and `σ_n = e_n (x_{t+1} − x_{t−1})_n`.

J is antisymmetric with range 1. So on any region V, the change of E_lin is the boundary flux plus `Σ_{n∈V} σ_n`. On Q this holds wherever no representative wraps. For e ≡ 0 it is the exact balance of the linear rule.

**1.2 Witness** [W, hand-computed].
- Take the axis plane wave of period 2 at background a, starting from `p = y = (a, a+1)`.
- Relative to a, Q passes through the states `(p;y) = (0,1;0,1) → (0,1;1,0) → (1,0;1,0) → (1,0;0,1)` and back.
- So it is a cycle of period 4 with values in {a, a+1}. Then η = 2/q, and there is no alphabet crossing, in space or in time.
- Along the cycle σ = ±1/3 at every site, with the sign alternating each step. So ΔE_lin = ±N/3 per step on the whole torus, and ±|V|/3 + O(|∂V|) on boxes.
- Check against the direct values: E per 2-site cell is 2/3, 4/3, 2/3, 4/3.

**S_g pairing.** A right-moving body-diagonal plane wave whose profile has minimal period exactly P, P odd, so that the cycle has period P and every j occurs, is exactly d'Alembert (G3-W1 Lemma 2; directly, `S y ≡ 0 mod 3`), and has values in {a, a+1}. Its eigenphases are 2πj/P. Since 4j − P is odd, the nearest of them to π/2 is π/(2P) away.
- So on tori whose sides are multiples of 2P, this cycle's mode at θ = π/2 and a mode of that wave form an S_g pair with δ = 1/(2P) (STAGE0 §5). P = 9, at side 18, gives π/18.
- Pairs therefore exist with arbitrarily small δ on arbitrarily large tori.

**1.3 Lifting: the bound requires exact conservation on Σ** [W].
- *Reading of o(|V|).* The error divided by |V| tends to 0 as |V| → ∞, with the bound uniform in states and tori. The whole-torus clause forces this, because V = the torus has |V| = N, and N grows only along the class's tori.
- *The argument.* The class is closed under k-fold lifting, and lifting keeps η, alphabet crossings and eigenphases. Suppose a slowly varying configuration c on a torus of N sites has `ΔΦ(c) ≠ 0`. Its lift has whole-torus error `k^d|ΔΦ(c)|`, which is not o(k^d N).
- **So the bound requires exact conservation of the total on every slowly varying configuration**, that is, on the F-invariant set Σ of slowly varying cycles.
- *Only one direction is proved.* The converse would need a local current, or a region error that is o(|V|), on Σ. It holds trivially only where Σ is uniform states (reading C-some, 1.4). A follow-up under C-every therefore yields necessary conditions on candidates, not candidates.
- PLAN §5 says "so the exit is not reduced to exact conservation". This holds only in the sense that Σ is not all states. Recorded as assumption-watch marker AW-AB-1: the whole-torus clause on lift-closed tori removes the approximation from the global part.
- *Under another reading* — per-site error that vanishes as η₀ → 0 rather than as |V| → ∞ — lifting does not collapse the exit. The 1.2 witness still excludes E_lin whenever q is unbounded in the class.

**1.4 Readings of the bound, and their literal outcomes under the frozen rule.** C-every governs, with the microscopic rule fixed (owner `amaybaum`, 2026-12-05, recorded at #1783 comment 7443138984, item 4). C-some and S are kept with their outcomes as results conditional on those readings. At fixed q, η is discrete, with step 2/q (STAGE0 §5, *Scope*).
- **C-some (conditional).** Some η₀ may be chosen, as in E-g's "for every κ there is η₀", at fixed q. Then η₀ < 2/q is allowed, and Σ is the spatially uniform cycles `(a,b) ↦ (b, 2b − a)`.
  - E_lin restricts there to N(b−a)², which is invariant.
  - *Literal outcome.* E_lin meets E-a, E-b, E-d and E-e, and meets E-c in its approximate form only. K-TRIV holds. E-f fails: the domain-wall counter `h = 1[y_n ≠ y_{n+e_1}]` is an independent quantity that also passes. E-g fails (STAGE0 §5). Rule 4 therefore gives **PARTIAL-E (E_lin; E-c approximate, tested on uniform states only; E-f and E-g fail)**.
  - If temporal crossings count, Σ is the fixed points and S_g is empty, the vacuous case. The literal outcome is the same, with E-g untestable.
- **S (conditional).** The states are S_g's eigenvectors, evaluated by expectation as STAGE0 fixes. Every configuration function has a stationary expectation in an eigenvector (STAGE0's proof). So every density passes with zero current. *Literal outcome:* **PARTIAL-E** for E_lin, with E-f and E-g failing, as under C-some.
- **C-every (governing).** With the microscopic rule, and so q, fixed, the bound must hold for every η₀ ≤ 1; no unbounded alphabet is required. Σ contains the 1.2 cycle (η = 2/q), so **E_lin fails A2(ii)**. No other candidate is examined. *Literal outcome:* **OPEN**. Theorem R (§2) does not transfer, because its configurations need not have their cycles inside Σ.

**Limits of the conditional readings.**
- C-some and S each pass a quantity with no energetic content (the domain-wall counter), and under S every density passes.
- The counter is not on K-TRIV's frozen reject list, so PLAN §4.2's defect clause does not fire literally.

**A2(ii) label on C-RND: OPEN** (C-every). Under C-some and S the literal outcomes above stand as conditional results. Deciding C-every needs computation, which is gated, and it yields necessary conditions only (1.3). The computation would solve the exact conservation equations, for a stated density class and range, on explicitly constructed slowly varying cycles, with G3-W1-style rank certificates and independent controls. The cycles would be small-period patterns whose RZ orbit stays in a window of radius < q/2, found by orbit enumeration at small amplitude.

***

## 2. A2(iii), a real additive conserved E (Q-P3's primary question)

**Theorem R** [W]. Let G be a torus with every side ≥ 3, and let Φ be a real polynomial on ℤ^{2N} with `Φ∘F = Φ` for RZ on G. Then Φ is constant.

*Proof.*
- (i) If y ∈ 3ℤ^N, then `G(Sy) = Sy/3`, so `F(3c) = L(3c)`. Conservation gives `Φ(3Lc) = Φ(3c)` for all c ∈ ℤ^{2N}. A polynomial that vanishes on ℤ^{2N} is zero, so `Φ∘L = Φ` on ℝ^{2N}.
- (ii) Fix c₀. On `c = c₀ + 3z`, e(c) = e₀ is constant, because e depends only on `S(y mod 3)`. By (i), `Φ(Lc₀ + 3Lz + (0,e₀)) = Φ(Lc₀ + 3Lz)` for all z ∈ ℤ^{2N}. L is invertible, so `Φ(w + (0,e₀)) = Φ(w)` for all real w. A polynomial that is periodic along t is constant along ℝt. So Φ is invariant under translation by the real span U_G of the achievable `(0, e₀)`.
- (iii) U_G = {0}×ℝ^N.
  - Let N(m) be the indicator of the six neighbours of m. Then `Sδ_m ≡ N(m)`, whose rounding vector is −N(m)/3, so N(m) ∈ U_G.
  - For m′ = m + e₁ + e₂, N(m) ∩ N(m′) = {m+e₁, m+e₂} when every side is ≥ 3. `S(δ_m + δ_{m′})` is 1 on the symmetric difference and 2 on the overlap. Its rounding vector is −1/3 on the 1-entries and +1/3 on the 2-entries, that is `−(1/3)(N(m) + N(m′) − 3·1_overlap)`.
  - So `δ_{m+e₁} + δ_{m+e₂} ∈ U_G`, and likewise for the pairs (e₁,e₃) and (e₂,e₃). Combining the three sums gives every δ.
  - Sides ≥ 3 are sufficient for this step; whether they are necessary is not examined here.
- (iv) So `Φ(p,y) = φ(p)`. Then `Φ∘L = Φ` reads `φ(y) = φ(p)` for all p and y, so φ is constant. □

**Corollaries** [W].
- **(a) Polynomial densities.** Let a density of any finite range be a real polynomial, of any degree, in its window values, and let it be conserved by RZ. Then on every torus with sides ≥ 3 its total is constant, whether or not it is translation-invariant (Theorem R).
  - For translation-invariant densities and Γ′-periodic families, the constant is λN on every torus, and tori with smaller sides follow by lifting. Only this normalization across tori uses translation invariance.
  - No current is assumed: the statement concerns totals.
  - That such a density is a constant plus a coboundary would need the zero-sum lemma in d = 3, which is not proved here.
- **(b) Transfer to Q.** Suppose a Q-density is conserved by Q on a torus with sides ≥ 3, and agrees with a polynomial of total degree ≤ D on values in `[a − B, a + B]`, where `B ≥ 6D + 5` and `B ≤ a ≤ q − 1 − B`. Then its total is constant on every configuration in that window.
  - The proof of (i) and (ii) needs conservation only on the grid `c ∈ {0,…,D}^{2N}` and its 3-translates. Their configurations and images lie in `[−3D−2, 6D+5]`, and a polynomial of degree ≤ D that vanishes on `{0,…,D}^M` is zero.
  - For q = 2^16 this allows D ≤ 5460.
- **Countercontrols.**
  - The proof uses e ≠ 0 in step (iii). For L itself (e ≡ 0) it stops at (i). This is consistent with E_lin and the real Q_B and P_C being conserved by L.
  - On body-diagonal waves `Sy ≡ 0 mod 3`, so sector invariants (G3-W1 P1) are untouched, consistent with their existence.
  - Theorem R implies that witnesses of the kind G3-W1's control C1 uses (non-conservation of the linear energy) exist on tori with sides ≥ 3. C1's own witness is on 1×1×2. Section 1.2 gives one explicitly.

**Comparison with G3-W1's 47 classes** (`programmes/gravity/drafts/g3-w1-20261120/RESULT.md` §0, §3, §4). That record is WIP/UNVERIFIED and is used as a consistency check only (K-A2). Corollary (a)'s class 𝒫 is all 3D polynomial densities of any degree and any finite range.
- **Contained, for the integer rule:** 3D-RZ:P3(2) and P3(3), the star polynomials of degree ≤ 3. Theorem R gives a paper proof of their exclusion, independent of the computation and consistent with it.
- **Not contained:** 3D-RZ:P3r(2) and G2, whose coefficients depend on residues mod 3, and G3, whose densities are functions of the values mod μ.
- **Incomparable:** G1. G1 covers 3D densities, polynomial or not, whose restriction to axis and face-diagonal plane waves is polynomial with D ≤ 4 and extent ≤ 4, and it concludes triviality on those plane waves only. 𝒫 requires a 3D polynomial and concludes triviality everywhere.
- **"Strictly larger" holds for the integer rule only.** There 𝒫 strictly contains G3-W1's polynomial 3D classes and is incomparable with its residue and mod-μ classes.
- **On the windowed mod-q statement it does not.** G3-W1's Lemma 6 transfers on windows B ≤ 160 for the 1D classes and B ≤ 18 for the 3D classes. At B = 18, Corollary (b) reaches only D ≤ 2. So it does not reproduce the P3(3) transfer, which would need B ≥ 23.
- This record makes no claim about G3-HCOUNT §2.2.

**Not excluded:**
- Quasi-polynomial densities, whose coefficients depend on residues. For μ coprime to 3, a sketch of step (i) gives `P_{L̃κ}∘L = P_κ` between coset polynomials. Step (ii) then links different cosets rather than giving translation invariance. Undecided.
- Q-densities that are not polynomial on a window of radius ≥ 6D + 5. Every Q-density is a polynomial of degree ≤ q − 1 in each variable, so (b) does not reach the general class.
- Polynomial densities on tori with a side < 3 that are neither translation-invariant nor Γ′-periodic, since lifting is not available for them.
- AW-EI-1's quasi-local, sector and non-additive exits, which belong to A3.

**A2(iii) label on C-RND: OPEN.**
- No candidate exists in 𝒫, in G3-W1's classes or elsewhere in the corpus.
- NONE-IN-CLASS needs exclusion over all finite-range real Q-densities, which Theorem R does not give. That class has about q^{2|W|} unknowns per window, which is out of reach of enumeration at q = 2^16.
- The next paper step is a route that is not enumerative: extending (ii) to quasi-polynomials, or a finite-alphabet analogue of the scaling in (i).
- A computational route is gated. It would be G3-W1-style rank certificates for residue classes mod μ with gcd(μ, 3) = 1, at range ≥ 2, on Q directly.

**Q-P3 (STAGE0 §3 table).** OPEN maps to **none, and Q-P3 stays open on C-RND.**
- Corollary (a) is not an (X): the fixed map gives (X) only from NONE-IN-CLASS. It is reported as an exclusion for 𝒫 alone. It needs no local-current lemma, because it concerns conserved totals.
- GRAV-PHYS's labels that depend on Q-P3 (`VERDICT-S5.md:50-60`) are unchanged, and the "if no real E exists" branch is not entered.

***

## 3. Controls and classification

| Control | Status |
| --- | --- |
| K-TRIV | Orbit functions are not finite-range. SM:292–296's E, Q_B and P_C are not real and are not conserved by Q. The domain-wall counter is not on the frozen list. It passes under C-some and S (§1.4, limits of the conditional readings) |
| K-A1 | C-RND is outside class P. Step (i) uses the real linear map, not the mod-q rule. No conflict with MOD-Q-ONLY |
| K-A2 | Consistent. No exactly conserved candidate. P3(2) and P3(3) are reproduced on paper for the integer rule |
| K-A3 | Not engaged |
| K-C1 | For the literal PARTIAL-E under C-some and S: E_lin has the freedom μE + λN, and the counter adds further freedom |
| K-C2, K-C3 | Not engaged |
| §3 forbidden inputs, premises | None used. No criterion or parameter changed. The governing reading in §1.4 is fixed by owner decision; the other readings keep their literal outcomes as conditional results |

**§A.31.**
- Theorem R: NEW. It is an obstruction for 𝒫, of any degree and range, for the integer rule; for C-RND it holds only on windows, per (b).
- AW-AB-1 (§1.3) and the dependence of A2(ii) on its reading (§1.4): NEW, as hidden assumptions in the fixed bound.
- Sections 1.1 and 1.2: ELABORATING.
- Fixed point not reached; one pass.

**Review must check.**
- Theorem R step (iii): the overlap N(m) ∩ N(m+e₁+e₂) for sides 3 and 4, and the rounding vector `−(1/3)(1 on 1-entries, −1 on 2-entries)` for representatives 0…q−1.
- The window bounds in (b).
- The four-state cycle of 1.2, and the δ = 1/(2P) pairing.
- The one-directional statement of 1.3, against PLAN §5's wording.
- The literal outcomes in 1.4, against PLAN §5's rule 4.
