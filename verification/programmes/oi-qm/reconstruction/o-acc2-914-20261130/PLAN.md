# O-ACC2 under #914: the O-ACC value channel under independently selected laws, plan

**Standing.**
- Paper-only bounded unit under #914. Writer: Claude.
- Authorization: owner `amaybaum`, [#914 c.7272089508][auth] (2026-11-30T07:45:32Z): "Non-product O-ACC successor: authorize a bounded, paper-only investigation under #914, with Claude as writer and independent plan acceptance before the argument."
- An independent non-author review accepts this exact plan before any argument. The report then gets its own review, and merging needs a separate decision.
- No computation and no search over configurations. Hand-checkable algebra only. No Lean, manuscript, census or registry change. No premise is adopted.
- Base `main` `ebf4dcc3`. The evidence review is `EVIDENCE.md` beside this file.

**Goal link (§A.47).** The item served is the O-ACC row of #914 (High, provisional), through its "[C: prior]" exit (c.6563978459 §6), and the owner's probability-law sourcing direction. The unit decides two things:
- whether any probability law that meets an independence criterion fixed below gives the O-ACC previous-slice readout information beyond its address that product Haar does not;
- which property of a law opens that channel at all.

## 1. Objects (fixed now)

- **Carrier and rule.**
  - `Λ = ℤ^d`, `Q = ℤ/q`.
  - Slices `X = x(t−1)`, `Y = x(t)`, `Z = x(t+1)`.
  - `φ(X, Y) = (Y, Z)` with `Z = AY − X` and `A = α Σ_j (T_j + T_j⁻¹)`, as in SM:296,298 and O-ACC H1.
  - LAW-LIFT and R1-INF write the same state as `(u, v) = (Y, X)`.
- **`Inv`.** The Borel probabilities on pairs `(X, Y)` that are invariant under `φ` and every translation.
- **Admissible readout (O-ACC H3 and H4, one fixed setting).** It consists of:
  - `M = m(Y)` and `J = g(Y)`, both finite-valued and Borel;
  - `V(j)`, an ordered tuple of `k` distinct sites of `Λ`, with the same finite `k` for every `j`;
  - `U = Z|_{V(J)}`.
- **VR-stat(μ).** Some admissible readout and some supported `(j, u)` give `Pr_μ(M = · | J = j, U = u) ≠ Pr_μ(M = · | J = j)`.
- **VR-exact(μ).** Some admissible readout has `M` recoverable `μ`-a.s. from `(J, U)` but not from `J` alone.

Both are properties of a law and a readout. Neither is a write, hold or read by an apparatus.

**Tuples.**
- **T** is LAW-LIFT's `(q, α, d) = (2, 1, 3)`.
- **G** is `(2, 1, 1)`. At G, the movers in `(u, v)` coordinates are `a_z = u_z − v_{z+1}` and `b_z = u_{z+1} − v_z` (R1-INF Prop. 6).

## 2. Independence criterion (fixed now; not relaxed, extended or reinterpreted after the argument)

**𝒬 (base criterion).** 𝒬 is LAW-LIFT's Q0 as committed at `ef90421b`: entries A1–A3, every exclusion, the tuning test (P2-MIN `PLAN.md:75-76`) and the component rule. The entries are read on the carrier in question:
- A1: product Haar;
- A2: counting laws of `(ℤ/L)^d` lifted to `L`-periodic configurations, for the `L` NR-1 admits;
- A3: Cesàro limits from Bernoulli product laws with parameter in `(0,1)`.

Each reason traces to a record on `main` that does not mention records, addresses, `M`, `J` or `U`. A law outside the list fails 𝒬.

**𝒬⁺ = 𝒬 ∪ {A4}, a separately named extension.**
- **A4, the generalized Gibbs family at G.** For `(p_a, p_b) ∈ (0,1)²`, `μ_{p_a,p_b}` is R1-INF's fibre-uniform lift of `Bern(p_a)^{⊗ℤ} ⊗ Bern(p_b)^{⊗ℤ}` on the movers.
- **Reason.** Maximal entropy at fixed values of the rule's conserved additive densities is the standard equilibrium-ensemble construction [O] (Jaynes 1957; Rigol et al. 2007). It is the constrained form of Main ledger item (iv). R1-INF Prop. 6 and Kari–Taati Thms. 41–42 [O] give its existence at G.
- **Free parameters.** `(p_a, p_b)` are free and are judged by the tuning test.
- **Endpoints excluded.** A finite-multiplier maximal-entropy law at a fixed density exists only for interior densities, as with A3's `(0,1)`. The reason is independent of records.
- **Why A4 is separate from 𝒬.** No record on `main` states A4 as the content of item (iv) (EVIDENCE §7, item 7).
- **Disclosure.** The writer's reading of R1-INF Prop. 6 before drafting suggested that A4 correlates consecutive slices. A4 is admitted for its stated reason and is decided under the same tuning test as every entry.

**N (noise criterion, separately named; LAW-LIFT's discriminating robustness class).**
- The setting is `q = 2` and the chain `N_ε ∘ φ`, where `N_ε` flips each current-slice site independently with probability `ε ∈ (0,1)`.
- `μ` meets N if it is a weak-* limit as `ε → 0` of stationary laws of the chain.
- The physical reason, unchanged from LAW-LIFT, is the weakest full-support perturbation of the native rule (Kifer 1988 [O] for the notion).

**Diagnostic only.** natprep-1 U4 (a positive on an open parameter set) is reported for A4. It gates nothing.

## 3. Statements

Quantifiers are explicit. Each equivalence is split into its two directions (§A.34). The novelty labels follow `EVIDENCE.md` §§5–6.

| ID | Statement | Provenance | Expected layer |
|---|---|---|---|
| S0 | ∀ μ ∈ Inv, ∀ admissible readouts: VR-exact(μ) ⇒ VR-stat(μ). One direction; the converse is not claimed | New to the corpus, elementary; generalizes the forward direction of O-ACC Prop. 2 | [P] |
| S1⇐ | ∀ d, q, α, ∀ μ ∈ Inv: if `X ⫫ Y` under μ, then ¬VR-stat(μ), and O-ACC eq. (2) holds for every admissible readout | Specializes to prior corpus (O-ACC Props. 1–3); new in this generality | [P], with [O] conditional laws |
| S1⇒ | ∀ d, q, α, ∀ μ ∈ Inv: if `X` and `Y` are not independent under μ, then VR-stat(μ), witnessed by a constant `J` and a two-valued cylinder `M` | New to the corpus, elementary | [P], with [O] π-λ |
| T1 | A1 at every `d`: ¬VR-stat | Prior corpus (O-ACC Prop. 3) | [P] on `main` |
| T2 | ∀ admitted `L`, for the A2 law as a whole: ¬VR-stat. Moreover, the factor `q^{−k}` of eq. (1) holds for a supported `j` (⇐) if the sites of `V(j)` are distinct mod `L`, and (⇒) only if they are | New to the corpus; invariance of the law is prior corpus (R1-INF Lemma 1; NR-1 Prop. 4.3) | [P] |
| T3 | A3 | Not decided. Its identity needs C-ENV D1 (open) | [O] open |
| T4 | ∀ d ≥ 1, `q = 2`, `α = 1`, ∀ ε ∈ (0,1): product Haar is the unique stationary law of `N_ε ∘ φ`. Hence the only law meeting N is Haar, and ¬VR-stat for it | At `d = 3`, LAW-LIFT Q4 [P-off], re-derived here; new to the corpus for `d ≠ 3`; context: Marcovici–Sablik–Taati 2019 | [P] |
| G0 | At G: `a′_z = a_{z−1}` and `b′_z = b_{z+1}`; every `μ_{p_a,p_b} ∈ Inv`; `μ_{1/2,1/2}` is product Haar | Prior corpus (R1-INF Prop. 6, unverified for premise use), re-derived here | [P] |
| G1⇐ | `(p_a,p_b) = (1/2,1/2)` ⇒ ¬VR-stat | From G0 and T1 | [P] |
| G1⇒ | ∀ `(p_a,p_b) ∈ (0,1)² ∖ {(1/2,1/2)}`: VR-stat(μ_{p_a,p_b}). An explicit readout is given, with its posterior as a function of `(p_a, p_b)` | New to the corpus | [P] |
| G2 | ∀ `(p_a,p_b) ∈ (0,1)²`: ¬VR-exact(μ_{p_a,p_b})? Decided as VERIFIED (no exact record) or REFUTED (an exhibited exact record) | New to the corpus | [P] |
| G3 | A4 under 𝒬⁺ | FAILS by the tuning test, fixed now: `(1/2,1/2)` is admissible and null by G1⇐. This follows P2-MIN's ruling on constrained maximal entropy (REPORT `:161-175`). A4 is not in 𝒬 | rule |
| G4 | Every A4 member other than `(1/2,1/2)` | FINE-TUNED under N, fixed now from T4 at `d = 1` | [P] |

**Disclosed now.** The writer already sees elementary proofs of S0 and S1, by direct use of conditional laws and by π-λ on cylinders. So the following values are fixed in advance:
- T1, and G3 and G4 (conditional on G0 and T4);
- T4 at `d = 3`, which is LAW-LIFT's result.

The informative outputs are:
- S1 in both directions, the exact law-level condition that opens the channel;
- T2's mod-`L` scope;
- T4 for `d ≠ 3`;
- G1⇒, with its explicit posterior;
- G2.

**Support layers.**
- [K]: a kernel theorem on `main`. None is expected.
- [P]: a paper argument written in this unit.
- [O]: a cited standard result, stated with its hypotheses (regular conditional laws, the π-λ theorem, Fourier analysis on compact abelian groups, Jaynes and Kari–Taati as named), or a record on `main`.
- [P-off]: LAW-LIFT and O-P2G. These are comparison targets only and are re-derived where used (§A.42 item 8).

## 4. Controls (known answers; each failure is VOID)

Every known answer below comes from direct substitution or from a record on `main`, not from the statement it checks.

| ID | Object | Known answer |
|---|---|---|
| C1 | S1⇐ specialized to product Haar, distinct sites | Reproduces O-ACC eq. (1) with `q^{−k}`, eq. (2), and Prop. 2 in both directions (`main`, [P]) |
| C2 | O-ACC eq. (3): Haar, `q = 2`, `J = M ⊕ s` | `M` is recovered from `J`; ¬VR-stat. The address channel is not credited to `U` |
| C3 | Readiness on T: LAW-LIFT's `μ_{K_σ}` | Direct check: `Z_j = Y_{j+σ₁e₁}`. So `M = Y_0` with constant `J` and `V = (−σ₁e₁)` gives VR-exact. It fails 𝒬: it has zero entropy density and is aperiodic, so it is not A1, A2 or A3 (LAW-LIFT Q0−2, re-derived). The rule must not count it as sourced |
| C4 | Readiness on G: `p_a = 0`, `p_b = 1/2` | `a ≡ 0` gives `Z_z = Y_{z+1}`, hence VR-exact. Excluded by A4's interior rule. The rule must not count it as sourced |
| C5 | Non-Haar law with independent slices on T: uniform on `{c, c+1}²`, with `c_j = j₁ + j₂ + j₃ mod 2` | `Pc = 0` gives `Z = X`, which is independent of `Y`, so ¬VR-stat. It separates "independent slices" from "Haar". It fails 𝒬: it is the equal mixture of two ergodic components of A2 at even `L` (the fixed pair `{(c,c), (c+1,c+1)}` and K-stag), with weights no entry fixes |
| C6 | Dependent slices on T: K-stag | `Z = Y + 1`, so VR-exact. Positive control for S1⇒ and S0 |
| C7 | Lifted A2 at T, `V(j) = (0, L e₁)` | `U₁ = U₂` almost surely: not uniform, yet independent of `(M, J)`. Tests T2's distinction |
| C8 | T4 at `d = 3` | Reproduces LAW-LIFT §5: Haar is the unique stationary law |

## 5. Decision rule (first matching line; the report records every component's status)

1. **VOID** if any of C1–C8 fails its known answer.
2. **GAP-CORE** if S0, S1⇐ or S1⇒ is GAP, naming the step.
3. **CRITERION-POSITIVE** if some law that passes 𝒬, or passes 𝒬⁺, has VR-stat. The finding is stated as: "a law meeting [𝒬 / 𝒬⁺] gives the previous-slice readout information beyond its address", with the law named.
4. **NO-SOURCED-RECORD** if S0, S1⇐, S1⇒, T2 and T4 are VERIFIED. The finding is stated as: "Every law selected by 𝒬, except A3, which is undecided, or by N, has independent consecutive slices. For these laws no admissible previous-slice readout gains information from the next field beyond its address. The channel is open exactly for laws with dependent slices." It is qualified as follows:
   - **G1⇒ VERIFIED:** "the generalized Gibbs family at G opens the channel at every non-uniform parameter and fails 𝒬⁺ by the tuning test and N".
   - **G1⇒ REFUTED or GAP:** stated as such.
   - **G2:** "exact records [are / are not] available in A4", or "open".
   - The U4 diagnostic is reported for A4.
5. **PARTIAL** otherwise, listing each component's status and named step.

Each statement's own verdict follows one rule:
- VERIFIED requires a complete [P] proof, with every [O] item stated with its hypotheses.
- REFUTED requires one instance that meets every hypothesis.
- Otherwise the verdict is GAP, with the step named.

## 6. What the unit does not establish

- **No physical sourcing.** VR-stat and VR-exact are properties of a law. The O-ACC native protocol is unchanged: preparation, setting writer, executing selector, held address and read. Its verdict stays UNSOURCED / NOT PASSED.
- **Not a write.** By invariance, `(Y, Z)` and `(X, Y)` have the same law. Any value-channel information at `t + 1` is therefore a stationary two-time correlation present at every tick, not a record written from a prepared alternative. The report states this beside every positive (§A.31).
- **No law is adopted or selected as physical.** A4's parameters remain unfixed. No statement is made about A3, about `d ≥ 2` conserved densities, about real-lift Gaussian laws, or about noise models other than N.
- **Nothing is proved programme-wide.** F-B (AW-HAAR) is not established programme-wide. Nothing follows about other U-classes, histories, messages depending on `X`, or variable output size.
- **Nothing quantum.** No noncommuting instrument, Born rule, interference or Bell coverage follows (O-ACC C9).

## 7. Size and stop

- **Size.** The report is at most about 10 pages. A step needing more than about 2 pages of new argument is GAP, with the step named.
- **Stop.** One report, at the first of:
  - every component scored and the rule applied;
  - a failed control (VOID);
  - a step needing a premise outside §§1–2 (stop and record it; it is not adopted);
  - one plan, one argument and one review round exhausted without closure (GAP).
- **No second criterion.** A positive outside 𝒬⁺ starts no second criterion. Widening 𝒬⁺ is an owner decision and does not change this unit's verdict.

[auth]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7272089508
