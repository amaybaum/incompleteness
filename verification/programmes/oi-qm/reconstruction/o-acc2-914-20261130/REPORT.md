# O-ACC2 under #914: the O-ACC value channel under independently selected laws, report

**Standing.**
- Paper-only argument under the plan committed at `e8e8cd45d67a9e5c5e8d63d77f9e5a10853e7c0c` (`PLAN.md` sha256 `4aa1a83dfbc6721317e9f8b1daf89f0a75ce416f3deeab8dc5769d5319add515`). The plan was accepted by an independent non-author review before this argument.
- Authorization: owner `amaybaum`, [#914 c.7272089508][auth] (2026-11-30T07:45:32Z). Writer: Claude. Base: `main` at `bfb66ac3`.
- Method: hand-checkable algebra only. No computation of any kind was run, and no example was found by search. No Lean, manuscript, census or registry change is made, and no premise is adopted.
- The plan's objects, criteria 𝒬 and N, the Gibbs probe, statements, controls and decision rule are used unchanged.
- Revision r1: text-only revision after the independent result review of `719f60a6` (REJECT, text only: B1–B3, N1–N9). No proof, control or verdict changes. N10 is left as the review records it.
- This is the author's argument. An independent result review is required before any use.

**Support layers (as fixed by the plan).**
- [K]: none.
- [P-here]: argued in this report.
- [P-main]: a paper record on `main` with model review. This covers O-ACC (`o-acc-native-record-20261117/O-ACC.md`), LAW-LIFT and O-P2G (both preserved under §A.46 item 8, with independent verification beyond model review outstanding), and C-ENV. Every [P-main] step a verdict relies on is re-derived here.
- R1-INF is not [P-main]: it is a writer's research record whose status line asks for a delta review (`r1-inf-20261119/RESULT.md:3-8`). It is cited as provenance, its Prop. 6 is re-derived here (G0), and it is not used as a premise.
- [O]: a standard result, stated with its hypotheses where used.

**Notation (plan §1).**
- State `(X, Y)` with `φ(X, Y) = (Y, Z)`, `Z = AY − X`, and `A = α Σ_j (T_j + T_j⁻¹)`.
- `Inv`: laws invariant under `φ` and every translation.
- Admissible readout: `M = m(Y)`, `J = g(Y)` finite-valued Borel, and `U = Z|_{V(J)}`, where `V(j)` is an ordered tuple of `k` distinct sites. `(J, U)` is finite-valued, so all conditioning below is elementary.
- Tuples: T = `(2,1,3)` and G = `(2,1,1)`.

## 0. Outcome

All controls C1–C8 reproduce their known answers (§5). The plan's rule (§6) gives **NO-SOURCED-RECORD**, with A3 undecided (T3).

| Component | Verdict | Layer | Fixed in advance? |
|---|---|---|---|
| S0 | VERIFIED | [P-here] | yes |
| S1⇐ | VERIFIED | [P-here] | yes |
| S1⇒ | VERIFIED | [P-here], [O] π-λ | yes |
| T1 | VERIFIED | [P-main] (O-ACC Prop. 3), re-derived via S1⇐ | yes |
| T2 (¬VR-stat) | VERIFIED | [P-here] | yes |
| T2 (⇐ factor `q^{−k}` at distinct residues) | VERIFIED | [P-here] | no |
| T2 (⇒ factor fails at a coincidence mod `L`) | VERIFIED | [P-here] | no |
| T3 (A3) | not decided (open, C-ENV D1) | open | yes |
| T4 | VERIFIED for every `d ≥ 1` | [P-here], re-deriving [P-main] LAW-LIFT §5 | yes |
| G0 | VERIFIED | [P-here], re-deriving R1-INF Prop. 6 | yes |
| G1⇐ | VERIFIED | [P-here] | yes |
| G1⇒ | VERIFIED, with explicit posterior: binary symmetric channels with crossover `p_b` and `p_a` | [P-here] | existence yes; posterior no |
| G2 | VERIFIED: ¬VR-exact for every `(p_a,p_b) ∈ (0,1)²` | [P-here] | no |
| G3 | VERIFIED: the completed common σ-algebra of `σ(Y)` and `σ(Z)` is trivial for every `(p_a,p_b) ∈ (0,1)²` | [P-here], [O] product-measure facts | no (fixed only at `(1/2,1/2)`) |
| G4 | FAILS 𝒬 | rule | yes |
| G5 | FINE-TUNED under N | [P-here] | yes |

## 1. The law-level characterization

**S0 (∀ μ ∈ Inv: VR-exact(μ) ⇒ VR-stat(μ); one direction).** [P-here]

Suppose ¬VR-stat(μ). Take any admissible readout with a Borel decoder `δ`, `δ(J, U) = M` `μ`-a.s.
1. For each supported `(j, u)`, `Pr(M = δ(j,u) | J = j, U = u) = 1`.
2. By ¬VR-stat, `Pr(M = δ(j,u) | J = j) = 1`.
3. Fix, for each supported `j`, one supported `u_j`, and put `h(j) := δ(j, u_j)`. Then `M = h(J)` a.s. So recovery from `(J, U)` implies recovery from `J`, which is ¬VR-exact. ∎

The converse is not claimed.

**Invariance fact used throughout.** If `μ ∈ Inv` and `(X, Y) ~ μ`, then `(Y, Z) = φ(X, Y) ~ μ`. In particular, "the two coordinates of `μ` are independent" means both `X ⫫ Y` and `Y ⫫ Z`.

**S1⇐ (∀ d, q, α, ∀ μ ∈ Inv: `X ⫫ Y` ⇒ ¬VR-stat(μ), and O-ACC eq. (2) holds for every admissible readout).** [P-here]

By the invariance fact, `Y ⫫ Z`. For an admissible readout and any `(m, j, u)`, the event `{M = m, J = j}` lies in `σ(Y)`, and `{Z_{V(j)} = u}` lies in `σ(Z)`. Hence

`Pr(M = m, J = j, U = u) = Pr(M = m, J = j) · Pr(Z_{V(j)} = u)`. (1′)

For supported `(j, u)`, divide by `Pr(J = j, U = u) = Pr(J = j) Pr(Z_{V(j)} = u)`. This gives `Pr(M = m | J = j, U = u) = Pr(M = m | J = j)`, which is eq. (2) and hence ¬VR-stat. ∎

*Provenance.* The finite counting-measure case is prior corpus:
- P2-G A′ (independence of consecutive current slices under the uniform prior);
- the audit's H-cur zero, `I(cur_t; cur_{t+1}) = 0` (c.6563978459 §3);
- O-ACC Props. 1–3.

The closest prior is O-P2G D5 (REPORT §6), whose A′ argument uses only independence of consecutive readouts. New to the corpus is the address/posterior form, eq. (2) for previous-slice-addressed readouts, for every invariant law with independent slices.

**S1⇒ (∀ d, q, α, ∀ μ ∈ Inv: `X`, `Y` dependent ⇒ VR-stat(μ), with constant `J` and a two-valued cylinder `M`).** [P-here], [O]

By invariance, `(Y, Z)` has the law of `(X, Y)`, so `Y` and `Z` are dependent. The finite cylinders of `Y` form a π-system generating `σ(Y)`, and likewise for `Z`. If `Pr(B ∩ C) = Pr(B) Pr(C)` held for every cylinder `B` of `Y` and `C` of `Z`, then Dynkin's π-λ theorem [O] would make `σ(Y)` and `σ(Z)` independent.

So there are a cylinder `B` of `Y` and a cylinder `C = {Z_W ∈ c}` with `Pr(B ∩ C) ≠ Pr(B) Pr(C)`. Here `W` is a finite set of sites, nonempty because `C` cannot be trivial, and `c ⊆ Q^W`. Take:
- `M = 1_B(Y)`;
- `J` constant;
- `V` an ordering of `W`, with `k = |W|`;
- `U = Z_W`.

If `Pr(M = 1 | U = u) = Pr(M = 1)` held for every supported `u`, summing over `u ∈ c` would give `Pr(M = 1, U ∈ c) = Pr(M = 1) Pr(U ∈ c)`, a contradiction. So some supported `u` has a posterior different from `Pr(M | J) = Pr(M)`: VR-stat. ∎ New to the corpus, elementary. This is a stationary two-time correlation of the law, present at every tick. It is not a record written, held or read, and it establishes no measurement, memory or observation.

**Consequence (S1⇐ with S1⇒).** For `μ ∈ Inv`, the O-ACC value channel is closed for every admissible readout if consecutive slices are independent, and open in the VR-stat sense (a stationary correlation) for some admissible readout otherwise. The two directions are proved separately above. This is a stationary two-time correlation of the law, present at every tick. It is not a record written, held or read, and it establishes no measurement, memory or observation.

## 2. The laws of 𝒬 and N

**T1 (A1, every `d`): ¬VR-stat.** [P-main] (O-ACC Prop. 3). Re-derived: product Haar has `X ⫫ Y`, so S1⇐ applies. ∎

**T2 (the lifted A2 law at side `L`, as a whole law).** [P-here]

The A2 law is the counting law on states of the torus `(ℤ/L)^d`, lifted to `L`-periodic configurations. Torus states are pairs of torus slices, so the counting law is uniform on `Per_L × Per_L`, where `Per_L` is the set of `L`-periodic configurations of `Q^{ℤ^d}`. This is a product law, so `X ⫫ Y`.

It lies in `Inv`, re-derived from R1-INF Lemma 1(a) (NR-1 Prop. 4.3 gives its marginals and limit):
- `φ` commutes with translations, so it maps `Per_L × Per_L` into itself.
- `φ` is a bijection with inverse `(Y, Z) ↦ (AY − Z, Y)`, which also preserves periodicity. So `φ` permutes this finite set and preserves the counting law.
- Translations permute `Per_L`.

Then:
- **¬VR-stat** by S1⇐. ∎
- **(⇐) the factor `q^{−k}`.** By invariance `Z` has the law of `Y`, which is uniform on `Per_L`, and `Per_L ≅ Q^{(ℤ/L)^d}`. If the sites of `V(j)` are pairwise distinct mod `L`, then `Z_{V(j)}` is the restriction of a uniform torus configuration to `k` distinct torus sites. It is therefore uniform on `Q^k`, and (1′) gives O-ACC's eq. (1) with factor `q^{−k}`. ∎ For sites inside a box smaller than `L` this uniform factor is prior corpus (R1-INF Lemma 1(b); NR-1 Prop. 4.3); only the extension to sites distinct mod `L` is new.
- **(⇒) only at distinct residues.** If two sites `v ≠ v′` of `V(j)` are congruent mod `L`, then `Z_v = Z_{v′}` a.s. Every `u` with `u_v ≠ u_{v′}` has `Pr(Z_{V(j)} = u) = 0 ≠ q^{−k}`, since `q ≥ 2`. ∎

So O-ACC's H2-F scope (distinct torus sites) is exactly the scope of its uniform factor under the lifted law. The independence conclusion holds without it.

**Component remark.** At even `L` the A2 law has ergodic components with dependent slices. One example is K-stag (C6), which has VR-exact. The whole law is null because of the averaging. Under 𝒬's component rule, judging one component is a free choice, and the zero configuration is a degenerate component, so no component passes (LAW-LIFT Q0−3 [P-main]; re-derived: `δ_{(0,0)}` is an ergodic component, its slices are trivially independent, so ¬VR-stat (S1⇐), and the tuning test over components fails).

**T3 (A3).** Not decided. Both possible outcomes are already determined by this report: if the A3 limits have independent slices they are null (S1⇐), and if not they open the channel in the VR-stat sense (S1⇒): a stationary two-time correlation of the law, present at every tick, not a record written, held or read, and establishing no measurement, memory or observation. Which case holds needs the existence and identity of the Cesàro limits from Bernoulli product laws for the two-slice rule (C-ENV D1, open; the Pivato–Yassawi diffusivity hypothesis). The plan does not attempt this.

**T4 (∀ d ≥ 1, `q = 2`, `α = 1`, ∀ ε ∈ (0,1): product Haar is the unique stationary law of `N_ε ∘ φ`).** [P-here], re-deriving [P-main] LAW-LIFT §5 for general `d`.

The chain is `(X, Y) ↦ (Y, AY + X + ξ)`, with `ξ` i.i.d. Bernoulli(`ε`) over sites and independent of the past (signs are immaterial mod 2). For a finitely supported label `w = (a, b)`, write `χ_w(X, Y) = (−1)^{a·X + b·Y}` and `ν̂(w) = E_ν χ_w`.
1. `A` is symmetric. So `χ_w` of the new state equals `(−1)^{b·X + (a + Ab)·Y} (−1)^{b·ξ}`.
2. Stationarity of `ν` gives `ν̂(a, b) = (1 − 2ε)^{|b|} ν̂(B(a, b))`, with `B(a, b) := (b, a + Ab)`. `B` is invertible, with inverse `(c, e) ↦ (e + Ac, c)`.
3. If `w ≠ 0` and `b = 0`, then `B(w) = (0, a)` has nonzero second component. So along `w_s = B^s w`, with every `w_s ≠ 0`, at least one of any two consecutive `s` has `b_s ≠ 0`.
4. Iterating, `|ν̂(w)| ≤ |1 − 2ε|^{⌊S/2⌋} → 0`. So `ν̂(w) = 0` for every `w ≠ 0`.
5. A Borel probability on the compact abelian group `(𝔽₂^{ℤ^d})²` is determined by its Fourier coefficients [O], so `ν` is product Haar.
6. Haar is stationary, because for `w ≠ 0` both sides vanish (`B(w) ≠ 0`).

No property of `d` is used. ∎

Hence the only law meeting N is product Haar, and it is null (T1).

*Context.* The first-order analogue is attributed in LAW-LIFT §9 to Toom et al. (1990) and to Lebowitz, Maes & Speer (1990); Marcovici, Sablik & Taati (2019) treat algebraic CA under noise. None of these is used as support.

## 3. The Gibbs probe at G

At G (`d = 1`, `q = 2`, `α = 1`), a state is written as (current `c`, previous `p`). The movers are `a_z = c_z + p_{z+1}` and `b_z = c_{z+1} + p_z`.

**G0.** [P-here], re-deriving R1-INF Prop. 6.

1. **Transport.** One step sends `(c, p)` to `(c′, p′) = (c_{z−1} + c_{z+1} + p_z, c)`. Then:
   - `a′_z = c′_z + c_{z+1} = c_{z−1} + p_z = a_{z−1}`;
   - `b′_z = c′_{z+1} + c_z = c_{z+2} + p_{z+1} = b_{z+1}`.
2. **Coordinates.** Define `Θ(a, b, p_0, c_0)` by the recursions `p_{z+1} = a_z + c_z` and `c_{z+1} = b_z + p_z`, together with their backward forms `c_z = p_{z+1} + a_z` and `p_z = c_{z+1} + b_z`.
   - `Θ` is an `𝔽₂`-linear bijection from `(𝔽₂^ℤ)² × 𝔽₂²` onto the state space, continuous in both directions, since each coordinate is a finite function.
   - The fibre over a mover pair `(a, b)` is the four states `Θ(a, b, ·, ·)`, a coset of the kernel `K`. `K` has order 4 and consists of the states with `p_{z+1} = c_z` and `c_{z+1} = p_z`.
   - R1-INF's fibre-uniform lift of `λ = Bern(p_a)^{⊗ℤ} ⊗ Bern(p_b)^{⊗ℤ}` is therefore `μ_{p_a,p_b} = Θ_*(λ ⊗ Unif(𝔽₂²))`. The movers have law `λ`, and `(p_0, c_0)` is uniform and independent of them.
3. **`μ_{p_a,p_b} ∈ Inv`.**
   - *Under `φ`.* The new coordinates are `(Ra, Lb, c_0, c′_0)`, where `(Ra)_z = a_{z−1}`, `(Lb)_z = b_{z+1}`, and `c′_0 = c_{−1} + c_1 + p_0 = (p_0 + a_{−1}) + (b_0 + p_0) + p_0 = p_0 + a_{−1} + b_0`. Given `(a, b, c_0)`, `p_0` is uniform and independent, so `c′_0` is uniform and independent of `(a, b, c_0)`. Since `(Ra, Lb) ~ λ`, the new coordinates have law `λ ⊗ Unif`.
   - *Under the unit translation.* The movers shift, and `(p_0, c_0) ↦ (p_1, c_1) = (a_0 + c_0, b_0 + p_0)`. Given `(a, b)` this map is a bijection of `𝔽₂²`, so the pair stays uniform and independent of `(a, b)`, hence of the shifted movers. The inverse translation is handled the same way. ∎
4. **Uniform single-site marginal.** `Y_0`, the current slice at site 0 of a `μ`-distributed state, is `c_0`, which is uniform. By translation invariance every site is uniform.
5. **`μ_{1/2,1/2}` is product Haar.** `Θ` is a topological group isomorphism of compact groups, and so maps Haar to Haar [O].
6. **The measure class of the other members** (used for G3's relation to O-P2G). For `(p_a,p_b) ≠ (1/2,1/2)`, `μ_{p_a,p_b}` has three properties:
   - it is non-atomic (`λ` is);
   - it has full support (`Θ` is a homeomorphism and `λ ⊗ Unif` has full support);
   - it is singular to Haar. By the strong law of large numbers [O], the frequency of `a_z = 1` is a.s. `p_a` under `μ` and `1/2` under Haar, and likewise for `b`.

**G1⇐.** `μ_{1/2,1/2}` is product Haar (G0.5), so ¬VR-stat by T1. ∎

**G1⇒ (∀ (p_a,p_b) ∈ (0,1)² ∖ {(1/2,1/2)}: VR-stat, with explicit posterior).** [P-here]

Represent the state at `t + 1`, which has law `μ`, as `Θ(a′, b′, p_0, c_0)`, with current `c = Z` and previous `p = Y`.
- **Case `p_b ≠ 1/2`.** `Z_1 = c_1 = b′_0 + p_0` and `Y_0 = p_0`. Here `p_0` is uniform and independent of `b′_0 ~ Bern(p_b)`. So `(Y_0, Z_1)` is a binary symmetric channel: `Z_1` is uniform, and
  - `Pr(M = u | U = u) = 1 − p_b`;
  - `Pr(M = u + 1 | U = u) = p_b`.

  Take `M = Y_0`, `J` constant, `V = (1)` and `U = Z_1`. The posterior differs from the prior `1/2` whenever `p_b ≠ 1/2`: VR-stat. The mutual information is `1 − h₂(p_b)` bits.
- **Case `p_a ≠ 1/2`.** `Z_0 = c_0` is uniform and independent of `a′`, and `Y_1 = p_1 = a′_0 + c_0`. So `M = Y_1` and `U = Z_0` give `Pr(M = u | U = u) = 1 − p_a`, with mutual information `1 − h₂(p_a)`. ∎

This is a stationary two-time correlation of the law, present at every tick. It is not a record written, held or read, and it establishes no measurement, memory or observation.

**G2 (∀ (p_a,p_b) ∈ (0,1)²: ¬VR-exact).** [P-here]

Use the representation of G1⇒. Write `ω = (a′, b′, p_0, c_0)`. Its coordinates are independent; each `a′_z` and `b′_z` is a non-degenerate Bernoulli variable, and `p_0`, `c_0` are uniform. The proof has four steps.

1. **`Y` is a function of `(p_0, p_1, d)`.** Here `p_1 = a′_0 + c_0` and `d_z = a′_{z+1} + b′_z`. This follows from `p_{z+2} = a′_{z+1} + c_{z+1} = p_z + d_z` and its backward form.
2. **A finite move that keeps `Y` fixed.** For a finite set `W` and a pattern `w ∈ 𝔽₂^W`, let `T_w` do three things:
   - set `a′_W := w`;
   - change `b′_{z−1}` by the same amount as `a′_z`, for each `z ∈ W`;
   - change `c_0` by the same amount as `a′_0`, if `0 ∈ W`.

   Then `d`, `p_1` and `p_0` are unchanged, so `Y(T_w ω) = Y(ω)`. `T_w` alters only the finite block `π = (a′_W, b′_{W−1}, c_0)`, and maps a block value `f` to a block value `f′` determined by `f` and `w`.
3. **Positive probability survives the move.** Let `E ∈ σ(Y)` with `Pr(E) > 0`. Some block value `f` has `Pr(E, π = f) > 0`. Write `R_f` for the set of values of the coordinates outside the block that lie in `E` together with `f`. By independence, `Pr(R_f) > 0`. Since `Y` is unchanged by the move, `{π = f′} × R_f ⊆ E ∩ {a′_W = w}`. Its probability is `Pr(π = f′) Pr(R_f) > 0`, because every block value has positive probability when `p_a, p_b ∈ (0,1)`.
4. **Conclusion.** Since `Z_z = Y_{z+1} + a′_z`, refine `E` by a positive-probability value `y*` of `Y_{V(j)+1}`. Then for every `u ∈ Q^{V(j)}`, `Pr(E, U = u) ≥ Pr(E ∩ {Y_{V(j)+1} = y*} ∩ {a′_{V(j)} = u + y*}) > 0`.

Apply this with `E = {M = m, J = j}` and with `E = {M = m′, J = j}`, for any `m ≠ m′` that are both supported at `j`. Every `u` then has positive probability under both. A decoder `δ(j, u)` cannot equal both `m` and `m′`. So each supported `j` carries a unique supported message `h(j)`, and `M = h(J)` a.s.: recovery from `(J, U)` implies recovery from `J`. ∎

G2 covers the plan's finite-cylinder readouts, including addresses selected from the previous slice. The proof fails only where some block value has probability 0, which is the case at the endpoints (C4).

**G3 (∀ (p_a,p_b) ∈ (0,1)²: the completed common σ-algebra `(σ(Y) ∨ 𝒩) ∩ (σ(Z) ∨ 𝒩)` is trivial).** [P-here], [O]

By O-P2G L2 [P-main] (both directions, re-stated with the completed σ-algebra), triviality is equivalent to the absence of nontrivial exact recovery from Borel current-slice readouts at `t` and `t + 1`. The direction the qualifier uses is re-derived here. If `f = c(ρ(Y)) = c′(ρ′(Z))` a.s. for Borel readouts `ρ`, `ρ′` and Borel `c`, `c′` into a standard Borel space, then for each Borel `W` the event `{f ∈ W}` agrees a.s. with a set in `σ(Y)` and with a set in `σ(Z)`, so it lies in the completed common σ-algebra. If that σ-algebra is trivial, each such event has probability 0 or 1, and taking `W` over a countable separating family makes `f` a.s. constant. Conversely, a member `A` with `0 < Pr(A) < 1` gives the nontrivial recovered `f = 1_A`. The proof of triviality has five steps.

1. **`Z` is a function of `(c_0, c_1, e)`.** Here `c_1 = b′_0 + p_0` and `e_z = a′_z + b′_{z+1}`. This follows from `c_{z+2} = b′_{z+1} + p_{z+1} = c_z + e_z`.
2. **Two families of single moves.** These are translations of the ingredient space `(a′, b′, p_0, c_0)` by finitely supported vectors.
   - `n_z = e(a′_z) + e(b′_{z−1})`, plus `e(c_0)` if `z = 0`. These preserve `Y`: `a′_z` and `b′_{z−1}` enter only `d_{z−1}`, and `a′_0` enters `p_1` with `c_0`.
   - `m_z = e(a′_z) + e(b′_{z+1})`, plus `e(p_0)` if `z = −1`. These preserve `Z`: `a′_z` and `b′_{z+1}` enter only `e_z`, and `b′_0` enters `c_1` with `p_0`.

   Translation by a finitely supported vector is nonsingular for this product law, with a bounded Radon–Nikodym derivative, since every coordinate is non-degenerate.
3. **Invariance.** Let `A` lie in the completed common σ-algebra, so `A ≈ {Y ∈ A₁} ≈ {Z ∈ B₁}`. Each `n_z` fixes `Y` pointwise and maps null sets to null sets, so `1_A ∘ n_z = 1_A` a.s. Likewise `1_A ∘ m_z = 1_A` a.s. Hence `1_A ∘ h = 1_A` a.s. for every `h` in the group `H` generated by the `n_z` and `m_z`.
4. **Each single coordinate can be isolated, up to flips far away.**
   - `n_z + m_z = e(b′_{z−1}) + e(b′_{z+1})` for `z ≠ 0, −1`. Chaining these, `e(b′_w) + e(b′_{w+2N}) ∈ H` for `w ≥ 0` (rightward) and `e(b′_w) + e(b′_{w−2N}) ∈ H` for `w ≤ −1` (leftward), for every large `N`; the pairs `(−1, 1)` and `(−2, 0)` are not available, which fixes the direction.
   - With `n_z`, this gives `e(a′_z) + e(b′_{z−1±2N}) ∈ H`, with the direction set by the sign of `z − 1` as above.
   - `n_0 + m_0 = e(b′_{−1}) + e(b′_1) + e(c_0)`. Pushing `b′_1` to the right and `b′_{−1}` to the left gives `e(c_0) + e(b′_{1+2N}) + e(b′_{−1−2N}) ∈ H`.
   - Similarly `e(p_0) + e(b′_{2N}) + e(b′_{−2−2N}) ∈ H`.

   So for every single coordinate `κ` and every `R`, there is `h = e(κ) + h_far ∈ H` with `h_far` supported outside `[−R, R]` and of weight at most 2.
5. **Single coordinates leave `A` unchanged.**
   - Approximate: given `ε > 0`, choose a cylinder `C` on a window `[−n, n]` with `Pr(A △ C) < ε`. For `R > n`, `C ∘ h_far = C`. The Radon–Nikodym derivative of translation by `h_far` is bounded by `K = (max(p, 1−p)/min(p, 1−p))²` over the relevant `p`. So `‖1_A ∘ h_far − 1_A‖_{L¹} ≤ (K + 1)ε`.
   - Combine: `1_A = 1_A ∘ h = (1_A ∘ h_far) ∘ e(κ)` a.s. With the bound on the Radon–Nikodym derivative of `e(κ)`, this gives `‖1_A ∘ e(κ) − 1_A‖_{L¹} ≤ K′(K + 1)ε`. As `ε → 0`, `1_A ∘ e(κ) = 1_A` a.s. for every single coordinate `κ`.
   - Conclude: by Fubini over a finite block `F` [O], `A` agrees a.s. with an event that depends only on coordinates outside `F`, and is therefore independent of the block `F`. As this holds for every finite `F`, `A` is independent of the π-system of finite cylinders, hence of itself, so `Pr(A) ∈ {0, 1}` [O]. ∎

*At `(1/2, 1/2)`.* The value is fixed by O-P2G D2 and D3 [P-main] (disclosed in the plan): D3's instance I1 with `d = 1`, `𝔄 = ℤ/2` and unit coefficients is exactly G, and the member is product Haar. The proof above covers this case too.

**Relation to O-P2G.** For `(p_a,p_b) ≠ (1/2,1/2)` the members are non-atomic, have full support and are singular to Haar (G0.6). That is exactly the class O-P2G's PRESERVATION lists as open, and O-P2G D1 does not decide it, because H-ac is not established for these members. G3 settles one subfamily of O-P2G's open class: within `𝒢`, non-atomicity, full support and singularity to Haar do not by themselves permit exact two-tick recovery, and the atomic witness of O-P2G D4 has no non-atomic analogue within `𝒢`. Whether any such prior permits recovery stays open. G3 is new to the corpus and is scoped to G and this family.

**G4 (the probe against 𝒬): FAILS.** This was fixed in advance; the reasons are given in the plan.
- It is not on 𝒬's closed list.
- Under clause (S), the range-2 constraint set is a free choice that no record fixes. This is the same ground as P2-MIN's ruling on constrained maximal entropy.
- It fails the tuning test: `(1/2, 1/2)` is admissible and null (G1⇐).

**G5: every member other than `(1/2,1/2)` is FINE-TUNED under N.** By T4 at `d = 1`, every stationary law of `N_ε ∘ φ` is product Haar, so the zero-noise limit is Haar, which is not `μ_{p_a,p_b}`. ∎

**U4 diagnostic (natprep-1; gates nothing).**
- U1 (translation and reflection invariance): holds iff `p_a = p_b`. Reflection `z ↦ −z` exchanges the `a` and `b` fields, up to reflection of the index.
- U2 (site product): fails for every non-uniform member. Under a site-product law, `c_z` and `p_{z+1}` would be independent with `c_z` uniform, which forces `a_z` to be uniform.
- U3: holds.
- U4: holds for VR-stat, which is positive on the open set `(0,1)² ∖ {(1/2,1/2)}`. This is a stationary two-time correlation of the law, present at every tick. It is not a record written, held or read, and it establishes no measurement, memory or observation.

So natprep-1's own reading would classify the probe as special by U2.

## 4. §A.31 pressure test

**The favourable reading under test.** "The Gibbs probe supplies a non-Haar law under which the next field natively records the previous slice."

**It does not survive.**
1. **The information is a stationary correlation, not a write.**
   - `Z_1 = Y_0 + b′_0` holds because the left-mover field carries a fixed relation between consecutive slices. By invariance, the same channel links `X` and `Y` at every tick.
   - No prepared alternative is written, held or read, so O-ACC's native protocol is untouched.
2. **The law is not selected.**
   - Its constraint set is a free choice.
   - Its parameters are free, and the uniform point is null.
   - It fails 𝒬, and it is FINE-TUNED under the weakest full-support noise, whose only stationary law is Haar. This ground is not special to the probe: by T4 every non-Haar law in `Inv` is FINE-TUNED under N.
3. **The correlations are statistical only.**
   - Every interior member admits no exact previous-slice-addressed recovery (¬VR-exact, G2) and no exact two-tick Borel current-slice recovery (G3).
   - Among the laws examined here, VR-exact holds only at the excluded endpoint (C4) and on target-selected laws (C3, C6). VR-exact is law-level recoverability, not a physical record.
4. **The scope is `d = 1`.** Whether the rule has nontrivial conserved additive densities for `d ≥ 2` is not determined (R1-INF, open).
5. **A3 remains open.** If its Cesàro limits have dependent slices, they carry VR-stat (S1⇒) and could make line 3 fire, subject to 𝒬's tuning test. Nothing here bears on which case holds.

**The structural reading is kept, with its grade.** S1 is elementary. Its content is that the O-ACC obstruction is a property of the independence of consecutive slices, not of uniformity. C5 shows a non-Haar law with independent slices that is null.

The NO-SOURCED-RECORD headline follows from the criteria chosen, as the plan disclosed. It is not evidence that no independently justified law with dependent slices exists (§A.22, §A.29).

## 5. Controls (all green)

| ID | Known answer | Result |
|---|---|---|
| C1 | O-ACC eq. (1)–(2) and Prop. 2 under product Haar | eq. (2) and ¬VR-stat follow from S1⇐. Prop. 2 forward is S0's argument applied with eq. (2); the reverse is trivial. For the factor `q^{−k}`: `X` is product-uniform and independent of `Y`, so given `Y = y`, `Z = Ay − X` is a translate of a reflected Haar variable and is product-uniform, giving `q^{−k}` on `k` distinct sites. **Green** |
| C2 | O-ACC eq. (3), with `J = M ⊕ s` | Under Haar, eq. (2) gives `Pr(M \| J, U) = Pr(M \| J) = δ_{J⊕s}`, so recovery is through `J`. Also `Pr(J = j, U = u \| M = m) = 1/2·[j = m ⊕ s]`. ¬VR-stat. **Green** |
| C3 | Rule-application check on `μ_{K_σ}` at T | `K_σ = {Y_j = g(j·σ), X_j = g(j·σ − 1)}` with `σ ∈ {±1}³` (LAW-LIFT REPORT:154) and `g` i.i.d. fair. `(AY)_j = 3[g(s+1) + g(s−1)] = g(s+1) + g(s−1)` mod 2, with `s = j·σ`. So `Z_j = g(s+1) = Y_{j+σ₁e₁}`, and the step acts as the shift `g ↦ g(· + 1)`. VR-exact holds with `M = Y_0`, constant `J`, `V = (−σ₁e₁)`. `μ_{K_σ}` fails 𝒬. It has zero entropy density, because a box of side `n` is fixed by `O(n)` values of `g`, so it is not A1, and not A3 (A3 limits have density at least `h(μ₀) > 0`, since `φ^{±1}` are sliding block codes and entropy density is affine and upper semicontinuous: C-ENV R3 [P-main], re-derived here). It gives probability 0 to every `Per_L`, because periodicity would force `g` to be periodic, so it is not A2. It does not meet N (T4). The rule does not count it. This is a stationary two-time correlation of the law, present at every tick. It is not a record written, held or read, and it establishes no measurement, memory or observation. **Green** |
| C4 | Rule-application check at `p_a = 0`, `p_b = 1/2` | `a′ ≡ 0` gives `Z_z = Y_{z+1} + a′_z = Y_{z+1}`. VR-exact holds with `M = Y_1` (uniform), constant `J` and `U = Z_0`. The law is excluded by the endpoint rule and meets no criterion. The rule does not count it. This is a stationary two-time correlation of the law, present at every tick. It is not a record written, held or read, and it establishes no measurement, memory or observation. **Green** |
| C5 | Uniform on `{c, c+1}²` at T | Each of the six neighbours of `j` has parity opposite to `c_j`, so `Ac = 6(1 + c) = 0` and `A(c+1) = 0` mod 2. Hence `Z = AY − X = X`, which is independent of `Y`: ¬VR-stat. The law is in `Inv`: `φ` acts as the swap `(X, Y) ↦ (Y, X)`, and unit translations map `c ↦ c + 1` in both coordinates. It fails 𝒬: it is the equal mixture of the A2 components `{(c,c), (c+1,c+1)}` (with `φ(c,c) = (c,c)`) and K-stag, with weights that no entry fixes, and it has zero entropy. **Green** |
| C6 | K-stag at T: VR-exact | The support is `{(X, Y) = (c+1, c), (c, c+1)}`. `Z = AY − X = X = Y + 1`. `M = Y_0` is fair, and `U = Z_0 = Y_0 + 1` recovers it. A constant `J` does not. Since `X`, `Y` are dependent, this agrees with S1⇒ and with S0. This is a stationary two-time correlation of the law, present at every tick. It is not a record written, held or read, and it establishes no measurement, memory or observation. **Green** |
| C7 | Lifted A2 at T, `V(j) = (0, Le₁)` | `Z` is `L`-periodic, so `U₁ = U₂` a.s.: `U` is not uniform. `Y ⫫ Z`, so `U` is independent of `(M, J)`. This agrees with T2 (⇒). **Green** |
| C8 | `ε = 1/2`, every `d` | One step: `Y′ = AY + X + ξ` with `ξ` product Haar and independent, so `Y′` is product-uniform and independent of everything earlier. Two steps: `(X″, Y″) = (Y′, Y″)`, with `Y″` independent and uniform given the past, so the pair is product Haar from any initial law. So Haar is the unique stationary law, without the label recursion. T4 at `ε = 1/2` agrees. **Green** |

## 6. Decision rule applied (plan §5, first match)

1. VOID: C1–C8 are all green. Not matched.
2. GAP-CORE: S0, S1⇐ and S1⇒ are VERIFIED. Not matched.
3. CRITERION-POSITIVE: no law passing 𝒬 or meeting N is exhibited with VR-stat.
   - A1 and A2 are null (T1, T2).
   - A3 is undecided (T3).
   - A2's components do not pass.
   - The probe fails 𝒬 (G4).
   - N selects only Haar (T4).

   Not established; A3 is open. No law passing 𝒬 or meeting N is exhibited with VR-stat, so the line does not fire, and the rule proceeds to line 4.
4. **NO-SOURCED-RECORD**: S0, S1⇐, S1⇒, T2 and T4 are VERIFIED. Matched. The statement, as fixed by the plan:

   > "Every law selected by 𝒬, except A3, which is undecided, or by N has independent consecutive slices. For these laws no admissible previous-slice readout gains information from the next field beyond its address. The channel is open exactly for laws with dependent slices. This follows from the criteria chosen and is not evidence about whether a justified law with dependent slices exists."

   Qualifiers:
   - **G1⇒ VERIFIED:** "the Gibbs probe opens the channel at every non-uniform parameter, and fails 𝒬 and N". The explicit channel is binary symmetric, with crossover `p_b` (`Y_0 → Z_1`) and `p_a` (`Y_1 → Z_0`). This is a stationary two-time correlation of the law, present at every tick. It is not a record written, held or read, and it establishes no measurement, memory or observation.
   - **G2:** "exact previous-slice-addressed records are not available in the Gibbs probe".
   - **G3:** "the probe does not admit exact two-tick Borel current-slice recovery".
   - **U4 diagnostic:** positive on the open set. The probe also fails natprep-1 U2.

## 7. What the report does not establish

- **No physical sourcing.** VR-stat and VR-exact are properties of a law. The O-ACC native protocol (preparation, setting writer, executing selector, held address, read) stays UNSOURCED / NOT PASSED.
- **No write.** Under an invariant law, information about the previous slice in the next field is a stationary two-time correlation present at every tick (§4.1).
- **Nothing about other justified laws.** It is not shown that no independently justified law with dependent slices exists. NO-SOURCED-RECORD follows from 𝒬 and N.
- **No law is adopted or selected.** The probe's constraint set and parameters remain free.
- **No persistence.** Only one tick is examined. No write, hold, multi-tick retention or read is derived.
- **A3 open (C-ENV D1).** A3 is a 𝒬 entry inside the unit's scope with an undecided verdict. If its limits have dependent slices, they carry VR-stat (T3, S1⇒).
- **Out of scope, untouched:**
  - conserved densities for `d ≥ 2`;
  - Gaussian laws on the real lift;
  - noise models other than N;
  - other probe constraint sets, such as range greater than 2 or non-product mover laws.
- **G3 is narrow.** It settles one subfamily of O-P2G's open class (`𝒢` at G). Whether any non-atomic, full-support prior singular to Haar permits recovery stays open, and no claim is made for other such priors.
- **Nothing programme-wide.** Nothing about F-B (AW-HAAR), other U-classes, histories, messages depending on `X`, or variable output size.
- **Nothing quantum.** No noncommuting instrument, Born rule, interference or Bell coverage (O-ACC C9).
- **Nothing established on `main`.** This is an author argument awaiting independent review (§A.46).

## 8. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| #914 c.7272089508 | Authorization | Provenance; quoted with author and time |
| #914 c.6563978459 (the audit) | The H-cur quantity, the [C: prior] exit, and the attribution in S1⇐ | Provenance. The audit's finite fact is re-proved as the counting-measure case of S1⇐ |
| #914 c.6563955678 (P2-G A′) | Attribution in S1⇐ | Provenance. Its use on `main` is through O-P2G D5 [P-main], and S1⇐ is proved here |
| Plan commit `e8e8cd45` | Objects, criteria, rule, controls | The plan record. Support carried when it lands with this report |

All other sources cited are on `main` at `bfb66ac3`, or are standard results cited [O].

[auth]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7272089508
