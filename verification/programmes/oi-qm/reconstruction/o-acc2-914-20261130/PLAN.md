# O-ACC2 under #914: the O-ACC value channel under independently selected laws, plan (rev 1)

**Standing.**
- Paper-only bounded unit under #914. Writer: Claude.
- Authorization: owner `amaybaum`, [#914 c.7272089508][auth], 2026-11-30T07:45:32Z: "Non-product O-ACC successor: authorize a bounded, paper-only investigation under #914, with Claude as writer and independent plan acceptance before the argument."
- An independent non-author review accepts this exact plan before any argument. The report gets its own review, and merging needs a separate decision.
- The unit runs no computation and searches no configurations; only hand-checkable algebra is used. It changes no Lean, manuscript, census or registry, and adopts no premise.
- Base: `main` at `bfb66ac3`. The delta from `ebf4dcc3` is listed in `EVIDENCE.md`, Standing; it changes nothing this plan cites.
- Rev 2 answers the review of rev 0 at `9ef7ad57` (REVISE, R1–R7, N1–N8) and the targeted re-review of rev 1 at `ed0a3a71` (ACCEPT-WITH-NITS, three nits).

**Goal link (§A.47).** The unit serves the O-ACC row of #914 (High, provisional) as the owner-authorized non-product successor. It bears on the [C: prior] exit, which the audit at c.6563978459 §6 item 2 assigns to O-RET's first tick as "O-RDY's question". It serves the owner's probability-law sourcing direction. It decides two things:
- whether any law selected by the independence criterion fixed below gives the O-ACC previous-slice readout information beyond its address that product Haar does not;
- which property of a law opens that channel.

## 1. Objects (fixed now)

- **Carrier and rule.** `Λ = ℤ^d` and `Q = ℤ/q`, with slices `X = x(t−1)`, `Y = x(t)` and `Z = x(t+1)`. The step is `φ(X, Y) = (Y, Z)`, `Z = AY − X`, with `A = α Σ_j (T_j + T_j⁻¹)` (SM:296,298; O-ACC H1). LAW-LIFT and R1-INF write the same state as `(u, v) = (Y, X)`.
- **`Inv`.** The Borel probabilities on pairs `(X, Y)` that are invariant under `φ` and every translation. For `μ ∈ Inv`, the pair `(Y, Z) = φ(X, Y)` has law `μ`.
- **Admissible readout (O-ACC H3–H4, one fixed setting).**
  - `M = m(Y)` and `J = g(Y)`, both finite-valued and Borel.
  - `V(j)`, an ordered tuple of `k` distinct sites of `Λ`, with `k` the same for every `j`.
  - `U = Z|_{V(J)}`.
- **Recovery.** `M` is recoverable from `(J, U)` if some Borel decoder `δ` has `δ(J, U) = M` `μ`-a.s. Recovery from `J` alone is defined the same way.
- **VR-stat(μ).** Some admissible readout and some supported `(j, u)` give `Pr_μ(M = · | J = j, U = u) ≠ Pr_μ(M = · | J = j)`.
- **VR-exact(μ).** Some admissible readout has `M` recoverable from `(J, U)` but not from `J`.

Both are properties of a law. Neither is a write, hold or read by an apparatus.

**Tuples.**
- **T** is LAW-LIFT's `(q, α, d) = (2, 1, 3)`.
- **G** is `(2, 1, 1)`, where the movers are `a_z = u_z − v_{z+1}` and `b_z = u_{z+1} − v_z` (R1-INF Prop. 6).

## 2. Criteria and the probe (fixed now; not relaxed, extended or reinterpreted after the argument)

**𝒬, the independence criterion.** 𝒬 is LAW-LIFT's Q0 as committed at `ef90421b`: entries A1–A3, every exclusion, the tuning test (P2-MIN `PLAN.md:75-76`) and the component rule. Entries are read on the carrier in question:
- A1: product Haar.
- A2: the counting laws of `(ℤ/L)^d`, lifted to `L`-periodic configurations, for the `L` NR-1 admits.
- A3: Cesàro limits from Bernoulli product laws with parameter in `(0,1)`.

Q0's target-dependence exclusion, translated to this unit, excludes any law defined through `V`, `m`, `g`, `M`, `J` or `U`, through recoverability, or through VR-stat or VR-exact. A law outside the list fails 𝒬.

**N, the noise criterion.** This is LAW-LIFT's discriminating robustness class, named separately.
- At `q = 2`, `N_ε` flips each current-slice site independently with probability `ε ∈ (0,1)`.
- `μ` meets N if it is a weak-* limit, as `ε → 0`, of stationary laws of `N_ε ∘ φ`.
- The reason is unchanged from LAW-LIFT: this is the weakest full-support perturbation of the native rule (Kifer 1988 [O]).

**The Gibbs probe (§A.31: a probe, not a candidate; this term is used throughout).** At G, `𝒢 = {μ_{p_a,p_b} : (p_a, p_b) ∈ (0,1)²}`, where `μ_{p_a,p_b}` is R1-INF's fibre-uniform lift of `Bern(p_a)^{⊗ℤ} ⊗ Bern(p_b)^{⊗ℤ}` on the movers.
- **Definition.** `μ_{p_a,p_b}` is the maximal-entropy law at fixed single-mover densities `E a_z = p_a` and `E b_z = p_b`. These are the conserved additive densities of range 2, the range R1-INF counts.
- **Constraint set.** The constraint set is recorded as a **free choice**, fixed now for this unit. Every local function of `a` alone, or of `b` alone, is conserved at G (EVIDENCE §3). Fixing all of them yields an infinite-dimensional class that includes target-selectable laws. Range 2 is motivated as the smallest range at which R1-INF finds nontrivial conserved densities. That minimality rests on exact finite computation on tori, not on a proof, and it is not a reason fixed by any record.
- **Endpoints.** The endpoints `p ∈ {0, 1}` are excluded. A maximal-entropy law at an endpoint density exists, but it lacks the finite-multiplier (Gibbs, full-support) form. The exclusion follows A3's precedent of a parameter in `(0,1)`, which was fixed in LAW-LIFT's Q0 independently of this unit's controls.
- **Standing against 𝒬, fixed now (G4).**
  - The probe is not on 𝒬's closed list, so it fails 𝒬.
  - Judged under Q0's clause (S), it fails on two grounds, each sufficient. First, the constraint set is a free choice not fixed by any record: the same ground as P2-MIN's ruling on constrained maximal entropy (`REPORT.md:161-175`). Second, `(1/2, 1/2)` is admissible and null (G1⇐), so it fails the tuning test.
  - Main ledger item (iv) is not cited as its source (EVIDENCE §7.7).
- **Disclosure.** The writer chose this probe after reading R1-INF Prop. 6 and expecting it to correlate consecutive slices. It is studied for what it shows about the channel, not as a law that could pass.

**Diagnostic only.** natprep-1 U4 (a positive on an open parameter set) is reported for the probe. It gates nothing.

## 3. Statements

Quantifiers are explicit, and each equivalence is split into its two directions (§A.34). Labels follow `EVIDENCE.md` §§5–6.

| ID | Statement | Provenance | Layer |
|---|---|---|---|
| S0 | ∀ μ ∈ Inv: VR-exact(μ) ⇒ VR-stat(μ). One direction only | New, elementary; generalizes the forward direction of O-ACC Prop. 2 | [P-here] |
| S1⇐ | ∀ d, q, α, ∀ μ ∈ Inv: if `X ⫫ Y` under μ, then ¬VR-stat(μ), and O-ACC eq. (2) holds for every admissible readout | Finite counting case prior corpus (P2-G A′; audit H-cur zero; O-ACC Props. 1–3); new in this generality | [P-here], [O] conditional laws |
| S1⇒ | ∀ d, q, α, ∀ μ ∈ Inv: if `X`, `Y` are dependent under μ, then VR-stat(μ), witnessed by a constant `J` and a two-valued cylinder `M`. Invariance moves the dependence of `(X, Y)` to `(Y, Z)` | New, elementary | [P-here], [O] π-λ |
| T1 | A1, every `d`: ¬VR-stat | Prior corpus (O-ACC Prop. 3) | [P-main] |
| T2 | ∀ admitted `L`, the A2 law as a whole: ¬VR-stat (by S1⇐; its slices are independent). The factor `q^{−k}` of eq. (1) holds at a supported `j` (⇐) if the sites of `V(j)` are distinct mod `L`, and (⇒) only if they are | First part from S1⇐; mod-`L` scope new; invariance prior corpus (R1-INF Lemma 1; NR-1 Prop. 4.3) | [P-here] |
| T3 | A3 | Not decided: its identity needs C-ENV D1 (open) | open |
| T4 | ∀ d ≥ 1, `q = 2`, `α = 1`, ∀ ε ∈ (0,1): product Haar is the unique stationary law of `N_ε ∘ φ`. So N selects only Haar, and ¬VR-stat holds for it | Prior-corpus argument (LAW-LIFT §5), stated for general `d` and re-derived | [P-here] |
| G0 | At G: `a′_z = a_{z−1}`, `b′_z = b_{z+1}`; every `μ_{p_a,p_b} ∈ Inv`; each single-site marginal of `Y` is uniform; `μ_{1/2,1/2}` is product Haar | Prior corpus (R1-INF Prop. 6, unverified for premise use), re-derived | [P-here] |
| G1⇐ | `(p_a,p_b) = (1/2,1/2)` ⇒ ¬VR-stat | From G0 and T1 | [P-here] |
| G1⇒ | ∀ `(p_a,p_b) ∈ (0,1)² ∖ {(1/2,1/2)}`: VR-stat(μ_{p_a,p_b}), with an explicit readout and its posterior as a function of `(p_a,p_b)` | New | [P-here] |
| G2 | ∀ `(p_a,p_b) ∈ (0,1)²`: ¬VR-exact(μ_{p_a,p_b}). This covers the finite-cylinder, previous-slice-addressed readouts of §1 | New | [P-here] |
| G3 | ∀ `(p_a,p_b) ∈ (0,1)²`: the completed common σ-algebra `(σ(Y) ∨ 𝒩) ∩ (σ(Z) ∨ 𝒩)` is trivial. Equivalently, by O-P2G L2, no nontrivial function is exactly recovered from Borel current-slice readouts at `t` and `t+1` | New: O-P2G's open class (non-atomic, full support, singular to Haar), on one family. At `(1/2,1/2)` the value is fixed by O-P2G D2 and D3 [P-main] (disclosed below) | [P-here] |
| G4 | The probe against 𝒬 | FAILS, fixed now (§2): it is not listed; the free constraint set fails (S); and the tuning test fails | rule |
| G5 | Every member of `𝒢` other than `(1/2,1/2)` | FINE-TUNED under N, from T4 at `d = 1` | [P-here] |

**Relation to O-P2G.** VR-exact with a constant `J` is O-P2G's two-tick recovery restricted to finite-cylinder readouts at `t+1`.
- **G2** also allows previous-slice addresses, so `(J, U)` is then not a single-slice readout.
- **G3** is O-P2G's full Borel question, with constant address, on the probe.
- O-P2G D1 does not decide either for `(p_a,p_b) ≠ (1/2,1/2)`: these members are singular to Haar, and H-ac is not established for them.

Statements G2 and G3 have separate verdicts.

**Values fixed in advance (disclosed).** The writer already sees elementary proofs of the following:
- S0 and both directions of S1;
- T2's ¬VR-stat (by S1⇐);
- T4 for every `d`: the step `A(0,b) = (b,0)` does not depend on `d`;
- G1⇒ as an existence claim. From G0, `b′_0 = Z_1 − Y_0 ~ Bern(p_b)` and `Y_0` is uniform, so `Y_0` and `Z_1` are dependent when `p_b ≠ 1/2`. Then `M = Y_0`, `J` constant and `U = Z_1` gives VR-stat. Likewise, `a′_0 = Z_0 − Y_1` gives VR-stat when `p_a ≠ 1/2`;
- G0, and G1⇐, which follows from G0 and T1;
- G3 at `(1/2,1/2)`: by G0 this member is product Haar, and O-P2G D2 and D3 on `main` fix the value (trivial completed common σ-algebra), since D3's instance I1 with `d = 1`, `𝔄 = ℤ/2` and unit coefficients is exactly G;
- G4 and G5;
- T1.

**Line 3 cannot fire.** The decision rule's line 3 (CRITERION-POSITIVE) is unreachable in this unit:
- A1 and A2 are null;
- A3 is undecided;
- the components of A2 are blocked by the component rule;
- the probe fails 𝒬;
- N selects only Haar (T4), and Haar is null (T1).

The headline is therefore NO-SOURCED-RECORD unless a proof or a control fails. That finding follows from the criteria chosen. It is not evidence about whether some independently justified law with dependent consecutive slices exists (§A.22, §A.29).

**Informative outputs.** These are the outputs not fixed in advance:
- G1⇒'s explicit posterior;
- T2's (⇒) mod-`L` scope;
- G2;
- G3 for `(p_a,p_b) ≠ (1/2,1/2)`.

**Support layers.**
- [K]: a kernel theorem on `main`. None is expected.
- [P-here]: a paper argument written in this unit.
- [P-main]: a paper record on `main` with model review. LAW-LIFT and O-P2G are preserved on `main` under §A.46 item 8, with independent verification beyond model review outstanding. Every step from them that a verdict relies on is re-derived here (§A.46 item 7).
- [O]: a cited standard result, stated with its hypotheses: regular conditional laws, the π-λ theorem, characters and Haar measure on compact abelian groups, and Jaynes, Kari–Taati and Kifer as named.

## 4. Controls (each failure is VOID)

Every known answer comes from direct substitution, or from a record on `main`, and not from the statement it checks.

| ID | Object | Known answer |
|---|---|---|
| C1 | S1⇐ under product Haar, with distinct sites | Reproduces O-ACC eq. (2) and Prop. 2 in both directions. The factor `q^{−k}` of eq. (1) needs the further step that `X`, and hence `Z` given `Y`, is product-uniform; S1⇐ alone does not give it |
| C2 | O-ACC eq. (3): Haar, `q = 2`, `J = M ⊕ s` | `M` is recovered from `J`; ¬VR-stat. The address channel is not credited to `U` |
| C3 | Rule-application check on a target-selected law at T: `μ_{K_σ}` | `Z_j = Y_{j+σ₁e₁}`, so VR-exact holds with `M = Y_0`, constant `J` and `V = (−σ₁e₁)`. It fails 𝒬 (zero entropy density, aperiodic: LAW-LIFT Q0−2). The rule must not count it as sourced. This checks the rule's application only; it can fail only if the definitions are misapplied |
| C4 | Rule-application check at G: `p_a = 0`, `p_b = 1/2` | `a ≡ 0` gives `Z_z = Y_{z+1}`, so VR-exact holds. It is excluded by the probe's endpoint rule and is in no criterion. Same scope as C3 |
| C5 | A non-Haar law with independent slices at T: uniform on `{c, c+1}²`, `c_j = j₁ + j₂ + j₃ mod 2` | `Pc = 0` gives `Z = X`, independent of `Y`: ¬VR-stat. This separates independent slices from Haar. It fails 𝒬: it is the equal mixture of two ergodic components of A2 at even `L`, the fixed pair `{(c,c), (c+1,c+1)}` and K-stag, with weights that no entry fixes |
| C6 | Dependent slices at T: K-stag | `Z = Y + 1`: VR-exact. A positive control for S1⇒ and S0 |
| C7 | Lifted A2 at T, `V(j) = (0, L e₁)` | `U₁ = U₂` a.s.: `U` is not uniform, yet it is independent of `(M, J)`. Tests T2's distinction |
| C8 | `N_ε ∘ φ` at `ε = 1/2`, every `d` | One step makes the current slice i.i.d. uniform and independent of everything earlier, so two steps send any law to product Haar: Haar is the unique stationary law. T4 at `ε = 1/2` must agree. This answer does not use the label recursion |

## 5. Decision rule (first matching line; the report records every component's status)

1. **VOID** if any of C1–C8 fails its known answer.
2. **GAP-CORE** if S0, S1⇐ or S1⇒ is GAP, naming the step.
3. **CRITERION-POSITIVE** if a law passing 𝒬, or meeting N, has VR-stat. This line is unreachable in this unit (§3); it is kept so that the rule is complete.
4. **NO-SOURCED-RECORD** if S0, S1⇐, S1⇒, T2 and T4 are VERIFIED. The report states: "Every law selected by 𝒬, except A3, which is undecided, or by N has independent consecutive slices. For these laws no admissible previous-slice readout gains information from the next field beyond its address. The channel is open exactly for laws with dependent slices. This follows from the criteria chosen and is not evidence about whether a justified law with dependent slices exists." It is qualified by the following:
   - G1⇒ VERIFIED: "the Gibbs probe opens the channel at every non-uniform parameter, and fails 𝒬 and N"; otherwise its status;
   - G2: "exact previous-slice-addressed records [are / are not] available in the Gibbs probe", or "open";
   - G3: "the probe [does / does not] admit exact two-tick Borel current-slice recovery", or "open";
   - the U4 diagnostic.
5. **PARTIAL** otherwise, listing each component's status and named step.

Each statement's own verdict:
- VERIFIED: a complete [P-here] proof, with every [O] item stated with its hypotheses.
- REFUTED: one instance meeting every hypothesis.
- GAP otherwise, with the step named.

## 6. What the unit does not establish

- **Physical sourcing.** VR-stat and VR-exact are law-level. The O-ACC native protocol (preparation, setting writer, executing selector, held address, read) stays UNSOURCED / NOT PASSED.
- **A write.** For `μ ∈ Inv`, `(Y, Z)` and `(X, Y)` have the same law, so any value-channel information at `t + 1` is a stationary two-time correlation present at every tick. It is not a record written from a prepared alternative. The report states this beside every positive (§A.31).
- **Whether a justified non-product law exists.** NO-SOURCED-RECORD does not show that no independently justified law with dependent slices exists.
- **Laws, constraint sets and models outside the unit.**
  - No law is adopted.
  - The probe's constraint set and parameters remain free.
  - Nothing is claimed about A3, about `d ≥ 2` conserved densities, about real-lift Gaussian laws, or about noise models other than N.
- **Programme-wide or other-class claims.** Nothing about F-B (AW-HAAR) programme-wide, other U-classes, histories, messages that depend on `X`, or variable output size.
- **Anything quantum.** No noncommuting instrument, Born rule, interference or Bell coverage (O-ACC C9).

## 7. Size and stop

- **Size.** At most about 10 pages. A step needing more than about 2 pages of new argument is GAP, with the step named.
- **Stop.** One report, at the first of:
  - every component scored and the rule applied;
  - a failed control (VOID);
  - a step needing a premise outside §§1–2 (recorded, not adopted);
  - one plan, one argument and one review round exhausted without closure (GAP).
- **No widening.** A positive outside 𝒬 and N starts no second criterion. Widening the criteria is an owner decision and does not change this unit's verdict.

[auth]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7272089508
