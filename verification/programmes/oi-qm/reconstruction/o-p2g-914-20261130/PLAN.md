# O-P2G under #914: the measure-theoretic form of P2-G's exact claim, brief plan (rev 1)

**Standing.** Paper-only bounded Supporting unit under #914, writer Claude, authorized by the owner on 2026-11-30 (the authorization is to be quoted with author and time in #914 before the argument starts; the planning checkpoint #914 c.7270669930 still reads "not authorized"). An independent plan review at this plan's exact commit precedes the argument; a separate independent review covers the result. No Lean, computation, manuscript, census or registry change. Drafting base: `main` at `f076f4c2`. The evidence review is `EVIDENCE.md` beside this file.

**Goal link (§A.47).** Item served: Branch I of the #914 route (O-ACC → O-RET), through O-P2G (#914 matrix row MM:176). What the unit decides: whether P2-G's verified exact obstruction (no nontrivial exact current-slice recovery at two consecutive ticks) holds on infinite lattices and continuous alphabets, under which measure-theoretic replacement of "full support", and whether topological full support is enough. It sources nothing physically; the prior stays a hypothesis (assumption-watch marker AW-HAAR, #914 c.7270573248).

**Prior result reused, not re-proved as new.** Claim E of #914 c.6563955678, independently confirmed in c.6563965955 (finite `S`, copy-form bijection, full-support prior, current-slice single-time readouts, consecutive ticks; one direction). Its text is off `main` and is provenance: the unit re-derives the finite case as control C1 inside its own argument, so no off-`main` premise is used (§A.42 item 8).

## 1. Objects (fixed before the argument)

- `X` a standard Borel space; `S = X × X`; `φ(x, y) = (y, F(x, y))` a Borel bijection of `S` (copy form; `φ⁻¹` Borel by Lusin–Souslin, cited [O]). Slices `(x_t, y_t) := φ^t(s₀)`, `t ∈ ℤ`.
- `μ` a Borel probability on `S`, `s₀ ~ μ`, `μ_t := φ^t_*μ`, `ν_t` the law of `y_t`, `μ_t(dx | y)` a regular conditional law of `x_t` given `y_t` (exists on standard Borel spaces, [O]). `P_{t+1}` the law of `y_{t+1}`.
- Readouts `R_t = ρ_t(y_t)` with `ρ_t : X → O_t` Borel into a standard Borel `O_t`, fixed for each `t`, single time, no retention. `f : S → Z` Borel, `Z` standard Borel. **Exactly recovered at `t`**: some Borel `g` has `f = g ∘ R_t` `μ`-a.e. **Nontrivial**: `f` is not `μ`-a.e. constant.
- **H-ac(t).** There is a Borel `B ⊆ X` with `ν_t(B) > 0` such that `P_{t+1} ≪ F(·, y)_* μ_t(·|y)` for every `y ∈ B` (a positive-measure form; a condition at one `y` is not version-independent).
- **H-eq(λ).** `λ` a σ-finite Borel measure on `X`; `F(·, y)_*λ ~ λ` (mutual absolute continuity) for `λ`-a.e. `y`; and `μ ~ λ ⊗ λ`. On finite `X` with `λ` counting, H-eq is exactly "every `F(·, y)` bijective and `supp μ = S`".
- **Instances `𝓘`** on `Λ = ℤ^d`, `d ≥ 1`, product Haar `λ = β_A` on `X = A^Λ`: (I1) K1, `F(x, y) = Ay − x`, `A` a finite-range translation-invariant integer-coefficient map, site alphabet `ℤ/q` (`q ≥ 2`) or `ℝ/ℤ`; (I2) rule h, `F(x, y) = x ⊕ H̃(y)`, site alphabet `𝔽₂³`, `H` arbitrary (IC:35–36 of the source note, read on the infinite lattice); (I3) the SM ring rule (SM:112) on the infinite line, `L(i) = i − 1`, `R(i, y) = i + 2` if `y_{i+1} = 0`, else `i + 1`, alphabet `ℤ/q`.

## 2. Statements (support layer of each step recorded as [K]/[P]/[O])

- **D1** (∀; the a.e. Claim E, one direction, §A.34). For every `(X, F, μ, t, ρ_t, ρ_{t+1}, f)` as in §1: if H-ac(t) holds and `f` is exactly recovered at `t` and at `t + 1`, then `f` is `μ`-a.e. constant. Proof obligation: transport by `φ^t`; disintegrate the two a.e. identities over `y`; choose `y₀` in `B` intersected with the full-measure set where the conditional identity holds; use H-ac to pass from the fibre law to `P_{t+1}`. The converse is not claimed and is tested only as a refusal (C7).
- **D2** (∀; sufficiency and propagation). H-eq(λ) implies `μ_t ~ λ ⊗ λ` for every `t ∈ ℤ` and H-ac(t) for every `t`. Hence, with D1, no nontrivial `f` is exactly recovered at any consecutive pair. Obligation includes `φ_*(λ⊗λ) ~ λ⊗λ` and `φ⁻¹_*(λ⊗λ) ~ λ⊗λ` from the fibre condition (Fubini–Tonelli, [O]).
- **D3** (∀ over `𝓘`, per instance). Each of I1–I3 is a Borel copy-form bijection of `S` and satisfies the fibre condition of H-eq(β_A) (each `F(·, y)` is a translate of `±x`). So D2 applies to every prior `μ ~ β_A ⊗ β_A`. Each instance gets its own verdict. R1-INF Lemma 1 (`verification/audits/foundations/r1-inf-20261119/RESULT.md:83`) is context only; D3 is proved without it.
- **D4** (∃; sharpness). On I1 with `d = 1`, `q = 2`, unit coefficients, there exist a Borel probability `μ` on `S` with topological full support (every nonempty open set has positive mass) and a nontrivial `f` exactly recovered at ticks 0 and 1 with `ρ_0 = ρ_1 = id`. Candidate witness: a countable dense set of atoms on which `y_0` and `y_1` are each injective, built by enumerating cylinder pairs. The favourable reading (that singular priors supply records) is withheld: such a prior is tailored to recovery and is readiness in the sense of Z1.
- **D5** (∀; A′ on infinite lattices, approximate side, uniform prior only). If `λ` is a probability measure, `F(·, y)_*λ = λ` for `λ`-a.e. `y`, and `μ = λ ⊗ λ`, then `μ_t = λ ⊗ λ` for every `t`, `R_t ⫫ R_{t+1}`, and the two A′ bounds of c.6563955678 §4 hold verbatim: `τ₀(f) ≤ δ_t + δ_{t+1} + min(δ_t, δ_{t+1})` for countable `Z`, and `H(f) ≤ H(f | R_t) + H(f | R_{t+1})` when `H(f) < ∞`. No claim for `μ ~ λ ⊗ λ` with `μ ≠ λ ⊗ λ` (C2 shows it fails).

**Verdict semantics.** A ∀ statement is VERIFIED by a complete paper proof at [P] with every [O] citation stated with its hypotheses, and REFUTED by one instance meeting every hypothesis. D4 is VERIFIED by an explicit witness with every hypothesis checked, REFUTED by a proof that every topologically full-support prior on that instance forbids nontrivial two-tick recovery. Anything else is GAP, naming the step. **Support layers:** [K] a kernel-checked theorem on `main` (none expected); [P] a paper argument written in this unit; [O] a cited standard theorem (disintegration, Lusin–Souslin, Fubini–Tonelli, Radon–Nikodym) or a record on `main`, stated with its hypotheses. Off-`main` material (Issue comments, branches) is provenance only and is never support.

## 3. Controls (known answers; C1–C7 are VOID-bearing, C8 is a scope probe)

- **C1** Finite specialization: `X` finite, `λ` counting. D1 + D2 must reproduce Claim E of c.6563955678 (copy-form bijection, `supp μ = S`, consecutive ticks) and, through H-ac, its sharper form (nontrivial recovery ⇒ every `x`-set at fixed `y` is proper). The K1 case must agree with P2 (`K_t + K_{t+1} = S_Σ`, finite `ℤ/q`).
- **C2** Claim A's refutation under its original assumptions: K1, `q = 2`, one site, `φ(x, y) = (y, x + y)`, `f = y₀`, `y₀` uniform, `P(x₀ = 1) = ε`. Full support holds; tick 0 is exact; tick-1 error is exactly `ε` and `H(f | R₁) = h₂(ε)`, so no prior-uniform bound holds for any `δ > 0`. D5's hypothesis must fail here (prior not uniform) and its bounds must be violated.
- **C3** `φ = id` (not copy form): `f = y₀` recovered at every tick; no D-statement may apply.
- **C4** `(y, y − 2x)` on `ℤ/4` (not bijective, so outside §1): with `μ` uniform, H-ac(0) fails (fibre image `y + 2ℤ/4`) and `y₀ mod 2` is recovered at ticks 0, 1; the argument must break at a named step.
- **C5** Readiness prior, K1 `q = 3`, `a = 1`, `x₀ = 0`: H-ac fails and recovery holds (3 components).
- **C6** Infinite-lattice readiness prior: I1 on `ℤ`, `q = 2`, unit coefficients, `μ = δ₀ ⊗ β_A` (`x₀ = 0`). H-ac fails (each fibre law is a point mass), and the nontrivial `f = Ay₀` is recovered at ticks 0 and 1 (`y₁ = Ay₀`).
- **C7** Converse refusal: K1 `q = 3`, `a = 1`, one site (`F(x, y) = y − x`), `μ` uniform on `{0, 1}²`. H-ac fails at tick 0 (fibre images `{0, 2}` and `{0, 1}`, `P₁` supported on `{0, 1, 2}`), yet only constant functions are recovered (1 component). H-ac is not necessary. A further known answer for C1: on support `{x ≠ y}` (every `x`-set proper, 1 component, review HR1) H-ac holds, so D1 must decide this case, which the sharper form does not.
- **C8** Scope probe `{t, t + 2}`: I1 with `A = 0` (`F(x, y) = −x`) under `β_A ⊗ β_A` recovers `y₀` at ticks 0 and 2, so consecutiveness stays load-bearing on infinite lattices.

Hand checks, if any, are labelled illustrations on finite instances (`|S| ≤ 4096`, exact arithmetic, no files); no verdict rests on them.

## 4. Decision rule (first matching line; the outcome records all five verdicts)

1. **VOID** if any of C1–C7 does not reproduce its known answer.
2. **AE-REFUTED** if D1 is REFUTED: an instance meeting H-ac(t) with nontrivial exact recovery at `t, t + 1`.
3. **EQ-INSUFFICIENT** if D1 is VERIFIED and D2 is REFUTED: H-eq does not deliver H-ac at some `t`; D1 is reported alone.
4. **GAP** if D1 or D2 is GAP, naming the step.
5. **AE-VERIFIED** otherwise, stated as: for standard Borel copy-form bijections, under any prior `μ ~ λ ⊗ λ` with `λ`-nonsingular fibres, no nontrivial function is exactly recovered from current-slice single-time readouts at two consecutive ticks (one direction). Qualified by:
   - D3: the instances of `𝓘` with VERIFIED verdicts are listed as covered; any other is named with its verdict, and the coverage clause omits it;
   - D4 VERIFIED: "topological full support does not suffice on infinite lattices"; REFUTED: "topological full support suffices on I1 (`d = 1`, `q = 2`)"; GAP: "open";
   - D5 VERIFIED: "A′ holds under product Haar with Haar-preserving fibres"; REFUTED or GAP: stated as such.

The rule is fixed at this commit and is not relaxed after the argument.

## 5. What the unit does not establish

No physical claim and no prior selection: `μ ~ β_A ⊗ β_A` is a hypothesis, not a sourced law, and A1 (total finiteness) stays open and unadopted (`papers/Main.md` gives no construction for infinite `S`). Nothing about adaptive readouts, H-2s, retention, observers with memory, non-copy-form or non-bijective rules, non-consecutive ticks, or approximate recovery under non-uniform priors. No converse of D1. No manuscript, Lean or matrix change; the MM:176 wording item stays with the owner. A VERIFIED outcome is a paper result with independent review, not established on `main` until a separately authorized landing (§A.46).

## 6. Stop condition

One report at the first of: all five statements scored and the rule applied; a VOID-bearing control fails (VOID); the argument needs a premise outside §1 (stop, GAP naming it); or the bounded effort of one plan, one argument and one review round is exhausted without closure (GAP).
