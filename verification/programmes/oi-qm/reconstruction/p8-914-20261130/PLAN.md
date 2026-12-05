# P8 under #914: diffusivity of the native LCA at T, plan (rev 1.1)

**Standing.**
- Bounded plan, paper-only, model-written by the drafting agent. It authorizes, adopts and establishes nothing.
- Rev 1 answers the independent review of rev 0 at `bd61c5a2` (PR #1675; REVISE: required 1–3, advised 4 and 6, nits 5 and 7–11) and adds the owner's further guidance (Standing).
- Rev 1.1 applies the three nits of the acceptance of rev 1 at `9c9fa618`: the owner's guidance is cited from its GitHub record; the §2 preamble places the third-kind results; L3's collision wording is completed. Nothing else changes.
- Authorization to plan: owner `amaybaum`, #914 c.7279706105 (2026-11-30T13:20:36Z), quoted in EVIDENCE Standing. Execution follows once this plan passes independent review, as that record states.
- No new physical premise is introduced. P8 is a statement in mathematics about the unchanged native rule (owner, #914 c.7277927374: "without introducing any new physical assumptions").
- Owner decision record: owner `amaybaum`, #914 c.7280089613 (2026-11-30T13:36:30Z), quoted verbatim: "P8 — Proceed following independent acceptance." "Preserve the distinction between: Proving P8. Refuting P8. Establishing convergence or non-convergence independently of P8. Refuting a sufficient condition does not refute the conclusion it would have established." In a later message of the same record: "Complete the three preregistration corrections and proceed with execution after independent acceptance." The same record keeps E-ENUM deferred: "Start with the paper-only mathematical approach. If it stalls at a specific combinatorial obstacle, consider bounded enumeration to help identify patterns or counterexamples." and "E-ENUM remains unauthorized."
- No manuscript, census, registry or Issue edit. No computation, enumeration, simulation or Lean in this unit; a bounded enumeration is proposed separately (§7). R6 stays out of scope.
- Base: `main` at `c0278589`. Inputs: EVIDENCE.md beside this plan; A3-READ and RECFORM-1 at `9ee5726e`; RECFORM-2 REPORT at `6796a9c3` (all off `main`).
- Proposed location: `verification/programmes/oi-qm/reconstruction/p8-914-20261130/`, branch `research/p8-914-20261130`.

**Goal link (§A.47).**
- #914 (Foundational) and #1059 part (b).
- The unit decides whether the sufficient condition P8 for diffusivity of the native LCA at T holds, fails, or stays undecided.
- That decides, or leaves, A3's routing row (B or C), the last undecided entry of 𝒬, and RECFORM-2's conditional Q-B and SF-3.
- The owner's ranking puts P8 next (#914 c.7279706105). No outcome is expected (§9).

## 1. Objects (fixed now)

**The LCA.** At T `= (2, 1, 3)`, the state at site `n ∈ ℤ³` is `(X_n, Y_n) = (x(t−1)_n, x(t)_n)`, so the alphabet is `𝒜 = (ℤ/2)²`. The native rule is the LCA
- `F = Σ_u f_u ∘ σ^u`, with `f_0 = [[0,1],[1,0]]`, `f_{±e_j} = [[0,0],[0,1]]` for `j = 1, 2, 3`, and `f_u = 0` otherwise.

Over the ring `R = 𝔽₂[T_1^{±1}, T_2^{±1}, T_3^{±1}]`, `F` acts on columns `(X, Y)` as `M = [[0, 1], [1, Δ]]`, where `Δ = Σ_j (T_j + T_j^{−1})`.

**Coefficients of `F^N`** (A3-READ §1, re-derived in execution as Lemma L0):
- Define `s_0 = 0`, `s_1 = 1` and `s_{n+1} = Δ s_n + s_{n−1}`. Then `M^N = [[s_{N−1}, s_N], [s_N, s_{N+1}]]`.
- `s_n` contains only monomials `T^m` with `|m|_1 ≡ n − 1 (mod 2)`.
- The coefficient `g^{(N)}_m` of `F^N` at site `m` is:
  - `diag(s_{N−1}(m), s_{N+1}(m))` if `|m|_1 ≡ N`;
  - `antidiag(s_N(m), s_N(m))` otherwise.
- Here `s(m)` denotes the coefficient of `T^m` in `s`.

**Definitions, quoted from Pivato–Yassawi II (§2.3, Proposition 8):**
- "F is called diffusive if, for every nontrivial χ ∈ Â^M, there is some subset J_χ ⊂ ℕ of density 1 so that lim_{j→∞, j∈J_χ} rank[χ ∘ F^j] = ∞."
- "W ⊂ M is called V-separating for G if, for every w ∈ W, g_w ∈ Aut(A), but for all v ∈ V, g_{(w−v)} = 0."
- Proposition 8: "Let M = ℤ^D. An LCA F : A^M ⟲ is diffusive if, for every finite subset V ⊂ M not containing zero, and every R ∈ ℕ, there is a set J(V;R) ⊂ ℕ of density 1 so that, for all j ∈ J(V;R) there is a V-separating set W_j ⊂ M for F^j with card[W_j] > R."
- "Density 1" is natural density on `ℕ`.

**Coefficient conditions in the native form [plan derivation; re-derived as L0].**
- *Automorphism.* `g^{(N)}_w ∈ Aut(𝒜)` iff:
  - `s_N(w) = 1`, when `|w|_1 ≢ N`;
  - `s_{N−1}(w) = s_{N+1}(w) = 1`, when `|w|_1 ≡ N`.
- *Whole coefficient zero.* `g^{(N)}_{u} = 0` iff:
  - `s_N(u) = 0`, when `|u|_1 ≢ N`;
  - `s_{N−1}(u) = 0` **and** `s_{N+1}(u) = 0`, when `|u|_1 ≡ N`.

  The whole matrix must vanish, not just one entry.

**P8 (the exact statement, fixed now).** For every finite `V ⊂ ℤ³ ∖ {0}` and every `R ∈ ℕ` there is a set `J(V;R) ⊂ ℕ` of natural density 1 such that, for each `N ∈ J(V;R)`, there is `W_N ⊂ ℤ³` with `card W_N > R`, satisfying both:
- `g^{(N)}_w` is an automorphism for every `w ∈ W_N`;
- `g^{(N)}_{w−v} = 0` for every `w ∈ W_N` and `v ∈ V`.

**Permitted reductions (quoted from PY II, after Prop. 8 and Thm 9; each to be checked before use).**
- (a) It suffices to construct the sets for an increasing sequence `R_k → ∞` and a sequence `V_k` that is cofinal under inclusion: every finite `V ⊂ ℤ³ ∖ {0}` satisfies `V ⊂ V_k` for some `k`, with no translation. A set that is `V_k`-separating is `V`-separating for every `V ⊂ V_k`. The translate form `V ⊂ V_k + m` is not used: V-separating is not translation-covariant in `V`, and the only valid use of a translate is the choice of `u₀` inside PY's proof of Prop. 8 (the lexicographic minimum of `U`), which a proof may invoke only by reproducing that step.
- (b) It suffices to prove diffusivity of `F^K` for some `K > 0`.

Any other reduction needs its own proof.

## 2. Outcomes (preregistered; exclusive by the first-match rule of §6; the verdict is generated from what is shown)

Following the owner's guidance, three things are kept apart:
- proving P8;
- refuting P8;
- establishing convergence or non-convergence to Haar independently of P8.

This unit decides only the first two. Refuting a sufficient condition does not refute the conclusion it would have established. A result of the third kind would come from a separate argument, and is reported, if it arises, as outside the P8 verdict. Two results of the third kind can arise inside this unit, both derived from a refutation: the failure of convergence in density to Haar that accompanies REFUTED-DIFFUSIVITY, and NON-HAAR-LIMIT-POINTS. Each is reported beside the P8 verdict, not as part of it.

Notation: `ε = 1 − 2p` for a Bernoulli parameter `p ∈ (0,1) ∖ {1/2}`.

- **PROVED.** A complete paper proof of P8 as fixed in §1, or of P8 for `F^K` under reduction (b), with every lemma of §3 at status PROVED and every control of §4 green.

  Consequences, each by citation:
  - H3d becomes MET. `F` at T is diffusive (PY II Prop. 8).
  - With H1 and H2 (A3-READ §3), PY II Theorem 3 gives, for every Bernoulli start with parameter in `(0,1)` on both slices, convergence of `F^j_* β` to product Haar along a density-one set, and Cesàro convergence. So:
    - A3 at T routes to **row C** (limit exists and is Haar at every `p`).
    - IL-A3 adds no non-Haar law.
    - 𝒬's last entry closes (A3 null by O-ACC2 S1⇐).
  - H-A3, read as "readiness supplied by an A3 limit", is rejected. Non-Haar invariant laws that are not A3 limits (LAW-LIFT) are unaffected.
  - RECFORM-2's B becomes unconditional for H-PH(2): B-strong, by the route of its PLAN §3.2.
  - SF-3 at T is YES: H-PH(2)'s Cesàro late-time sector is Haar. It applies also to any harmonically mixing start, H-PH(3) included. H-PH(3) is harmonically mixing because `|µ̂[χ]| ≤ (max_i |1 − 2p_i|)^{rank χ}` with `max_i |1 − 2p_i| < 1` [plan derivation].
- **REFUTED.** An explicit obstruction, shown completely, in one of two forms:
  - **REFUTED-P8:** for some finite `V` and some `R`, the set of `N` that admit a V-separating set of size `> R` does not have density 1; equivalently, its complement has positive upper density. It must be shown by an explicit construction. It refutes P8 for `F` only; P8 for some power `F^K` under reduction (b) may still hold, and the report says so.
  - **REFUTED-DIFFUSIVITY:** a nontrivial character `χ` and a bound `R` with `rank[χ ∘ F^N] ≤ R` for all `N` in a set of positive upper density. This implies REFUTED-P8, since P8 ⇒ diffusive.

  Consequence for both forms: A3 at T **stays undecided (row B)**.
  - Failure of a sufficient condition is not non-convergence.
  - REFUTED-DIFFUSIVITY shows that PY II Theorem 3 does not apply. Under every Bernoulli start with `p ≠ 1/2` it also gives `|µ̂_N[χ]| ≥ c^R > 0` on the exceptional set `B`, with `c = min |β̂| = ε²` over nontrivial pair characters. Every density-one set meets `B` infinitely often, so convergence in density to Haar fails for every such `p`. That is a statement about density convergence; it does not decide the Cesàro limit.
  - **NON-HAAR-LIMIT-POINTS** (an added label, only with REFUTED-DIFFUSIVITY). It requires the inequality `µ̂_N[χ] ≥ 0` for all `N` (real-valued for 𝔽₂ characters), and `µ̂_N[χ] ≥ c^R` on a set of positive **lower** density `δ`. Then every Cesàro limit point `ν` has `ν̂[χ] ≥ δ c^R > 0`, so no Cesàro limit point is Haar. A3 still stays in row B, since existence and slice dependence remain undecided.
- **INCONCLUSIVE.** Neither of the above. The report names the first open step (§3).

  Consequence: nothing changes. A3 stays row B, and RECFORM-2's Q-B and SF-3 stay conditional. INCONCLUSIVE is never read as evidence against P8 or against convergence to Haar.
- **VOID** (a failed control, §6). Consequence: nothing changes, and the result is not evidence either way.

## 3. Proof route (preregistered)

**Route: Lucas-type control of the supports of `s_n(Δ)` mod 2 in three dimensions,** modelled on PY II Example 10. Example 10 is the case `Δ ↦ σ`: one shift on `ℤ`, with `M = [[0,1],[1,σ]]`. There the coefficients are binomials `binom((N+m)/2, m)` mod `p`, controlled by digit patterns in base `p`.

| ID | Lemma | Planned status before execution | Evidence layer in execution |
|---|---|---|---|
| L0 | Cayley–Hamilton form `M^N = [[s_{N−1}, s_N], [s_N, s_{N+1}]]`; parity of degree; the automorphism and whole-zero tests of §1 | Known (A3-READ §1), to be re-derived | exact algebra |
| L1 | Doubling identities over `𝔽₂`: `s_{2n} = Δ s_n²` and `s_{2n+1} = s_n² + s_{n+1}²`, from `M^{2n} = (M^n)²` and Cayley–Hamilton | Checked by hand for `n ≤ 3` at planning; general proof due | exact algebra |
| L2 | Frobenius dilation: `f(T)² = f(T²)` for `f ∈ R`, so squaring maps support `S` to `2S` exactly | Standard | exact algebra |
| L3 | Exact disjoint-union recursion for supports: `supp s_{2n} = supp Δ + 2·supp s_n` and `supp s_{2n+1} = 2·supp s_n ⊔ 2·supp s_{n+1}`, with no cancellation. In the first, `e + 2m = e′ + 2m′` with `e, e′ ∈ supp Δ` and `m, m′ ∈ supp s_n` forces `e = e′` with `m = m′` (no collision) or `e′ = −e` and `m′ = m + e`, of opposite parity, which is impossible since `supp s_n` has one parity. In the second, the two sets have opposite parities before doubling. Hence `|supp s_{2n}| = 2d·|supp s_n|`, `|supp s_{2n+1}| = |supp s_n| + |supp s_{n+1}|`, `s_{2^k} = Δ^{2^k − 1}` and `|supp s_{2^k}| = (2d)^k` | Sketched at planning [plan derivation]; to be written in full | exact algebra |
| L4 | Isolation lemma (the core). For each finite `V` and each `R` there is a finite family of binary words with order and position constraints, for example one marker word followed by `L_R` copies of a second word after position `L_V`, as in PY's "0q1" then copies of "10". Every `N` whose binary expansion contains such a constrained pattern has more than `R` sites `w` with `g^{(N)}_w` an automorphism and `g^{(N)}_{w−v} = 0` for all `v ∈ V`, the whole coefficient vanishing | OPEN; the heart of P8 | paper derivation |
| L5 | Density: for each constrained pattern family of L4, the set of `N` whose binary expansion contains it (counting non-overlapping occurrences) has natural density 1, proved for every `X`, not only along `X = 2^K`. The digits of a uniform `N < 2^K` are i.i.d. fair bits. If the exceptional fraction below `2^K` is `η_K → 0`, the exceptional count below `X ∈ [2^K, 2^{K+1})` is at most `η_{K+1}·2^{K+1} ≤ 2η_{K+1}X` | Standard; to be written in full | paper derivation |
| L6 | Assembly: L4 and L5 give P8; then PY II Prop. 8 and Theorem 3 with H1 and H2 | Citation | citation [O] + paper derivation |

**Requirements on L4.**
- L4 must use a property that fails at G (control C-G). Candidates for the distinguishing property are `d ≥ 2`, or the six-term structure of `Δ`. The report must name it.
- Cancellation is not the difficulty: by L3 the supports are exact disjoint unions. The difficulty is the joint conditions. At diagonal sites (`|w|_1 ≡ N`) both `s_{N−1}(w) = 1` and `s_{N+1}(w) = 1` are needed. At each `w − v` the **whole** coefficient must vanish, which on diagonal positions means `s_{N−1}` and `s_{N+1}` both zero. L4 must control the supports of `s_{N−1}`, `s_N` and `s_{N+1}` jointly.

**Refutation routes (preregistered, so that a REFUTED outcome is reachable).**
- **Bounded-rank character.** Seek `χ` with `rank[χ ∘ F^N] ≤ R` on a positive-upper-density set, as the movers give at G. The glider-exclusion remark from RECFORM-1's drafting (no finite configuration translating along a lattice axis for `d ≥ 2`) is a hint only and not a result.
- **Density failure.** Show that for some `V`, the sites satisfying the automorphism condition always come with some `w − v` in the support of a relevant `s`, for `N` in a positive-upper-density set.

**Size and stop (also §8).** A lemma needing more than about 4 pages of new argument is OPEN, with the step named.

## 4. Controls (evaluated before any outcome; a failure gives VOID)

| ID | Object | Known answer and source |
|---|---|---|
| C-EX10 | The route with `Δ` replaced by `σ`, at `p = 2` (PY II Example 10, `d = 1`, one-sided) | L0–L3 specialized to `Δ ↦ σ` must give PY's coefficients: `s_{N+1}` corresponds to `φ^{(N)}`, with `φ^{(N)}_m = binom((N+m)/2, m)` mod 2 for `m ≡ N (mod 2)` and 0 otherwise. **VOID only if L0–L3 disagree with this.** Whether L4 specializes to Example 10 is reported, not voided. Where L4 claims to apply there, its output must agree with PY's V-separating sets |
| C-G | The native rule at G (`d = 1`, `Δ = T + T^{−1}`) | P8 fails at G. The mover character `(−1)^{Y_0 + X_1}` has `rank[χ ∘ F^N] = 2` for all `N` (A3-READ S3; O-ACC2 G0), so `F` at G is not diffusive. P8 implies diffusive, so P8 is false at G. **Countercontrol:** any argument that would also prove P8 at G is unsound (VOID). The report names the step of L4 that fails at G. Direct check [plan derivation]: at `d = 1`, L3 gives `|supp s_n| = n`, so `supp s_n` is the full parity class of `[−(n−1), n−1]`. For `V = {±1}`, a site `w` with `g^{(N)}_w` an automorphism lies inside the cone of the relevant `s`. Then `w ± 1` lies inside the cone of `s_{N+1}` (if `|w| ≢ N`) or of `s_N` (if `|w| ≡ N`), so `g^{(N)}_{w±1} ≠ 0`. No N has any `{±1}`-separating site, which refutes P8 at G independently of the mover |
| C-HAND | Small `n` by hand | Over `R`: `s_1 = 1`, `s_2 = Δ`, `s_3 = Δ² + 1`, `s_4 = Δ³`. Over `𝔽₂`, `Δ² = Σ_j (T_j² + T_j^{−2})`. **At `d = 1`:** `supp s_2 = {±1}`, `supp s_3 = {0, ±2}`, `supp s_4 = {±1, ±3}`. **At `d = 3`:** `supp s_3 = {0, ±2e_j}`, 7 points. `supp s_4 = supp(Δ·Δ²) = {e + 2e′ : e, e′ ∈ {±e_j}}`, 36 points with no cancellation: `±3e_j`, `±e_j ± 2e_k` (`j ≠ k`) and `∓e_j` (from `e = ±e_j`, `e′ = ∓e_j`) [plan derivation]. Also `s_{2^k} = Δ^{2^k−1}` for `k ≤ 3` |
| C-AUT | `F²` | `M² = [[1, Δ], [Δ, 1 + Δ²]]`. At `m = 0` (`|m| = 0 ≡ 2`): `diag(s_1(0), s_3(0)) = diag(1, 1)`, an automorphism. At `m = ±e_j`: `antidiag(1, 1)`, an automorphism. At `m = ±2e_j`: `diag(0, 1)`, neither an automorphism nor zero. At `m = ±e_j ± e_k` (`j ≠ k`): `diag(0, 0)`, zero [plan derivation] |
| C-SPLIT | Lemma 4 reduction | Not available: `f_0` and `E₂₂` generate `M₂(𝔽₂)` (A3-READ S5). The route uses no splitting |
| C-H12 | H1 and H2 | MET-BY-CITATION (A3-READ S1, S2), re-checked |

C-G is the decisive countercontrol. A proof that does not visibly fail at G is not accepted.

## 5. Skepticism pass (§A.31), required on PROVED or NON-HAAR-LIMIT-POINTS

Before either outcome is reported, the writer records each of the following:
- that every W-site is checked against the **whole** coefficient at `w − v`, with both diagonal entries when `|w − v|_1 ≡ N`;
- that `J(V;R)` is constructed for each `(V, R)` separately, with natural density, as Prop. 8 requires;
- that any reduction used is (a) or (b) of §1 and is correctly applied;
- that the proof fails at G at a named step (C-G), and reproduces Example 10 (C-EX10);
- that L1's identities are re-derived independently in the report;
- that hand cases agree (C-HAND, C-AUT);
- that no step uses a premise outside the quoted theorems and exact algebra;
- that the conclusion is stated for T only. `d = 2` is a diagnostic, and other `q` or `α` are out of scope.

## 6. Decision rule (first match)

1. **VOID** if a control of §4 fails (consequence in §2).
2. **PROVED** if §2's PROVED conditions hold and the §5 pass is recorded.
3. **REFUTED-DIFFUSIVITY** if an explicit bounded-rank character on a positive-upper-density set is shown. Add NON-HAAR-LIMIT-POINTS only if the inequality of §2 is also shown.
4. **REFUTED-P8** if an explicit density failure of Prop. 8's hypothesis is shown.
5. **INCONCLUSIVE** otherwise, naming the first open lemma and its step.

The labels are exclusive by this first-match order. Each verdict text states its consequence from §2 verbatim. INCONCLUSIVE and both REFUTED forms state that A3 remains undecided (row B). INCONCLUSIVE also states that it is not evidence against P8 or against convergence to Haar.

## 7. Computation (not in this unit)

- **Default: paper-only.** No computation in this unit. Under the owner's guidance, enumeration is considered only if the work stalls at a specific, named combinatorial obstacle, and then only by a separate authorization.
- **E-ENUM (proposed for separate owner authorization).** A bounded exact enumeration of `supp s_n(Δ)` over `𝔽₂` at `d = 3` (and `d = 1`, `d = 2` as controls) for `n ≤ 2^k` with a preregistered `k`, together with a direct check of V-separating sets for small `V`.
- **Where it would run.** In CI under §A.40, with its own preregistration, controls (C-HAND, C-AUT, the G countercontrol) and structured output (§A.44).
- **What it could show.** Its results would be finite-range evidence only. They could guide L4 or supply a candidate counterexample, but could not prove P8, and a finite-range absence of isolation would not refute it.
- This unit does not start it.

## 8. Stop and size

- **Stop** at the first of:
  - a failed control (VOID);
  - PROVED;
  - REFUTED;
  - the budget exhausted (INCONCLUSIVE).
- **Budget.** The argument is at most about 16 pages, and a single lemma is limited to about 4 pages of new argument. The review budget is one plan-review round after this one, one argument, and at most two report reviews.
- **Evidence layer.** Every step is labelled exact algebra, paper derivation, citation [O] or conjecture. No kernel check is planned. The report is a model-written paper derivation awaiting independent non-author review. A PROVED result there is a reviewed paper proof, not kernel-checked.

## 9. Disclosure

- **No expectation is held on the outcome.**
  - Facts known in advance: by L3 the supports are exact disjoint unions, and `|supp s_{2^k}| = 6^k` against a ball of about `8^k` sites. That sparsity is suggestive, not evidence (§A.22).
  - P8 is false at G (C-G). The proof must therefore use `d ≥ 2`, or the six-term structure, at some step.
- **What P8 leaves open even if PROVED.** It concerns the sufficient condition of PY II only. It says nothing about convergence of the full sequence `F^j_* β` (not Cesàro and not along `J`), or about other rules.

## 10. What the unit does not establish

- It establishes no physical premise. P8 is mathematics about the native LCA.
- PROVED would not establish:
  - that H-PH is supported;
  - that a record forms;
  - that the stationary law is selected by the dynamics (BSM-1 label (ii) concerns invariant laws and is unchanged);
  - any statement about non-A3 invariant laws.
- REFUTED would not establish that A3 limits are non-Haar or fail to exist. INCONCLUSIVE establishes nothing.
- The infinite `ℤ³` setting is inherited from A3-READ and LAW-LIFT (`papers/SM.md:296` states the rule on a torus); P8 does not introduce it.
- It establishes nothing at `d = 2` beyond a diagnostic, nothing at G beyond the countercontrol, nothing for `q ≠ 2` or `α ≠ 1`, and nothing about the rounded rule.
- It changes no manuscript, nothing about R6, nothing quantum, and nothing about Kari–Taati's conserved-density question (which stays a STEP-NEEDED item).

## 11. Invariant to checkpoint (§A.41)

| Invariant | Checkpoint |
|---|---|
| P8 statement and coefficient conditions fixed before any argument | §1 diffed between plan and report |
| Outcomes distinct; failure never read as a negative; P8 kept apart from convergence questions | §2 preamble and §6 verdict texts; INCONCLUSIVE and REFUTED texts checked |
| Whole-coefficient zero, not one entry | §5 pass; C-AUT reproduced |
| The proof fails at G | C-G names the failing step |
| Route reproduces Example 10 at p = 2 (L0–L3) | C-EX10 |
| Reductions limited to (a) in its inclusion form and (b) | §5 pass |
| No computation or Lean | Branch diff: paper files only |
| No new physical premise | §10; the reviewer checks |
| Consequences stated by citation only | §2 texts compared with PY II Theorem 3 and A3-READ rows |
| Size within budget; over-budget lemmas OPEN | Page count; lemma table statuses |
| No off-`main` proof imported | §12 table |

## 12. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| A3-READ at `9ee5726e` | P8's definition, L0, H1, H2, S3, S5 | Support off `main`; a gap until it lands with or before P8 |
| RECFORM-1 at `9ee5726e`; RECFORM-2 REPORT at `6796a9c3` | Context, and the consequences in §2 | Provenance for consequences; a gap until they land |
| #914 c.7279706105, c.7277927374, c.7280089613 | Authority; outcome distinctions; E-ENUM deferral | Provenance of authority |
| Glider-exclusion remark from RECFORM-1's drafting (not in its report) | Refutation-route hint (§3) | Provenance only; not used as support |
| Review of rev 0 at `bd61c5a2`; acceptance of rev 1 at `9c9fa618` | Rev 1 and rev 1.1 changes | Provenance |
| Pivato–Yassawi I, II; Kari–Taati | Definitions, Prop. 8, Theorem 3, Example 10 | External, confirmed online; support |
