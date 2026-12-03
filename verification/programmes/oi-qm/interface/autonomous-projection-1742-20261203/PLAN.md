# AUTOPROJ-1 under #1742: autonomous projected dynamics (plan, rev4)

**Standing: draft plan, rev4. Model-written, paper-only, not accepted; nothing is established or authorized by it.** It fixes questions, definitions, controls and a decision rule before any argument. Execution follows independent non-author acceptance of this plan. rev2 applies the independent plan review of rev1 (`181150d3`, REVISE) on PR #1744, after checking each finding against the sources at `D`; rev4 applies fixes A–C and the nits of the re-review of rev3 (`1e0f9b8b`, ACCEPT WITH NITS).

## 0. Standing

- **Accountable Issue.** #1742. Parallel, higher-priority work: the reversibility dependency audit, #1741.
- **Authority.** Owner `amaybaum`, "Approved, proceed as suggested", given shortly before 2026-12-03T06:09Z and recorded at #914 comment 7369522074 (posted 2026-12-03T06:09:43Z). The approval answered the designated writer's proposal, which reads in part: "Autonomous projected dynamics. Find the necessary and sufficient conditions for exact or approximate autonomous evolution of an observationally incomplete description. Start from existing Main results, and cover finite reversibility, dependence on hidden state and operational coarse-graining. … Reuse existing results and avoid unnecessary computation. The sourcing audit keeps its priority … No posit-ledger changes, retirement of reversibility, manuscript changes or merges."
- **Writer.** Claude, the coordinating session.
- **Base.** `D` = `main` at `0907679d79ab0dea95e8c17fb87e4632b206ce94`. `Main:n` is line `n` of `papers/Main.md` at `D`.
- **Rules.** AGENTS.md at `D`: §A.29, the Code Review Rules (whole-corpus scope; claim/evidence boundary; negative results only for the class ruled out), §A.19, §A.22, §A.32/§A.33 (for any later manuscript-facing text), §A.34, §A.41, §A.42 item 8, §A.47.
- **Limits.** No posit-ledger change, no change to the status of reversibility (A5 or Lemma 3), no manuscript edit, no merge, no GitHub write by this unit before acceptance.

### 0.1 Hypotheses under test (test objects, not inputs)

**Source.** An advisor text in the owner's session, relayed by the writer. It is not owner text. Verbatim:

- **H1 (exact deterministic case).** "Let φ be a bijection of a finite set and P a surjective observation map with P∘φ = ψ∘P. Then every observed state is ψ-periodic, so ψ is a bijection on the observed states. Exact autonomous deterministic projection therefore cannot show irreversibility; apparent irreversibility needs hidden-state dependence, stochastic coarse-graining or approximation."
- **H2 (lumpability).** "Exact autonomy holds iff the observational equivalence relation is φ-invariant, meaning Px=Py implies Pφx=Pφy. For a stochastic description this is the standard lumpability condition of Markov chains."
- **Open question.** "What would select quantum, rather than merely classical stochastic, projected dynamics?"

**Recorded form.** The writer's note at #914 comment 7369522074 (posted 2026-12-03T06:09:43Z from the `amaybaum` account; writer's text, not owner text) records the hypotheses as: "the all-time obstruction on a fixed finite reversible carrier, and the result that an exactly autonomous deterministic projection of a finite bijection is a bijection on the observed states". **The H1 verdicts attach to this recorded form**: its second clause is H1's first two sentences. Its first clause is not an object of this unit: the writer who wrote the note states that it is the reversibility audit's sketched result (#1741, the all-time obstruction on a finite bijective carrier), and it is classified there. The all-time stochastic statements (a2)/(a2′) are this unit's own questions and attach to no recorded hypothesis. The recorded form does not state H2, so the H2 verdict attaches to the advisor wording above.

**Classes quantified over.**
- H1, first two sentences: finite `X`; `φ` a bijection; `P` surjective; deterministic `ψ` with `P∘φ = ψ∘P` on all of `X`.
- H1, third sentence: informal ("apparent irreversibility"); it receives no hypothesis verdict; (a4) labels it per statement.
- H2, deterministic: finite `X`, a map `φ` (bijective in the advisor's notation), autonomy (AD).
- H2, stochastic: a Markov chain on finite `X` with a partition; "standard lumpability" read as strong lumpability (for every initial law), with weak lumpability (one initial law) settled separately in (b3).

## Goal link (§A.47)

- **Item served.** #1742. The work decides, for a finite substratum read through a fixed observation map: which conditions are necessary, which sufficient, for exact and for approximate autonomous visible evolution; whether H1 and H2 hold as stated, hold only narrowed, or fail; and what Main's existing results bound or force. It states the quantum-selection question precisely and decides nothing about it.
- No outcome is expected. A hypothesis refuted or narrowed by controlled argument serves the item as fully as one confirmed.
- **Priority.** The approved proposal ranks #1741 above this unit ("The sourcing audit keeps its priority"); this unit yields to #1741 for reviewer and writer time.

***

## 1. Objects and definitions (fixed now)

- **Substratum.** A finite set `X`; a map `f : X → X` (a bijection `φ` unless stated; non-injective `f` appears only as a hypothesis witness); a surjective observation map `P : X → Y`, with blocks `A = P⁻¹(y)`. The product partition of Main (`X = C_V × C_H`, `P = π_V`, equal blocks) is the special case of Main:115–119.
- **Preparation.** A probability `μ` on `X`. Named cases: `μ_u` uniform (invariant under `φ`; the selected measure of Main:56); `μ` invariant; `μ` a product preparation (visible prior times one hidden prior shared by every root, as in Main:139, Main:145); `μ` arbitrary (correlated or point-mass preparations, as in Main:530–534).
- **Visible process.** `Y_t = P(f^t x_0)`, `x_0 ~ μ`.
- **Autonomy notions** (each a separate target):
  - (AD) *exact deterministic*: some `ψ : Y → Y` with `P∘f = ψ∘P` on all of `X`;
  - (AD-μ) the same on `supp μ` and its forward images only;
  - (AM-μ) *Markov*: `Y_t` is a Markov chain under `μ`, possibly time-inhomogeneous;
  - (AH-μ) *homogeneous Markov*: (AM-μ) with one kernel `K` for all `t`;
  - (AS) *strong*: (AH-μ) with the same `K` for every `μ`. For deterministic `f` the induced chain on `X` is the point-mass kernel `δ_{f(x)}`, its strong lumpability is exactly `ker P` being `f`-invariant, and (AS) reduces to (AD). A general stochastic kernel `Q` on `X` is admitted only in (b2), and is marked there as outside the substratum class;
  - each on all times, or on a finite horizon `K_h`; the horizon is stated in every result.
- **Approximate-autonomy measures** (under a stated `μ`; all exact rationals for rational `μ`):
  - `ε₁(μ) = 1 − Σ_A max_B μ(A ∩ f⁻¹B)`: one-step error of the best deterministic block rule;
  - `η(μ) = Σ_A μ(A)·(1 − Σ_B (μ(A ∩ f⁻¹B)/μ(A))²)`: probability that two states drawn independently from `μ` within one block diverge in the next observation (the advisor's notion);
  - `M_t = I(Y_{<t}; Y_{t+1} | Y_t)` (Main:175, Main:620–626): conditional memory, the defect of (AM-μ);
  - `r_N = max_y TV(δ_y K^N, δ_y Γ_N)`: return gap between the homogeneous extrapolation `K^N` of the exact one-step law and the exact `N`-step law `Γ_N`.

## 2. What is already on `main` (search record, §A.19)

**Scope.** `git grep -i` at `D` over `papers/*.md`, `book/*.md`, `verification/lean-mathlib/OIBridge/*.lean`, `verification/lean/*.lean`, `verification/lean-manuscript-census.json`, `verification/audits/` and `verification/programmes/`. **Terms.** `lumpab`, `semiconj`, `factor map`, `autonomous`, `autonomous factor`, `Setoid`, `Quotient`, `invariant partition`, `congruence`, `Markov`, `stochastic inverse`, `itinerar`, `recurren`, `P-indivisib`, `return`. The broad terms (`Markov`, `recurren`, `P-indivisib`, `return`) return more than a hundred record files; the rows below are those whose content bears on (a)–(e). Every hit of the narrow terms (`lumpab`, `semiconj`, `factor map`, `autonomous factor`, `invariant partition`) is dispositioned in S1.

| # | Source at `D` | Content | Bears on | Layer |
|---|---|---|---|---|
| S1 | Narrow-term hits | `verification/audits/foundations/a1-ds-20261117/A1-DS.md:272` (row S14); `verification/audits/foundations/C1C4-MINIMALITY-AUDIT.md:40–52` (row S15); `verification/programmes/substratum/continuous-substates/solenoid-countercontrol.md:45` (row S16); `verification/programmes/oi-qm/reconstruction/oa-2-20261112/OA-2-REPORT-r4.md:213–216`, `:221` (row S17); `verification/programmes/physical-realization/hidden-sector-route-selection/result.md:238` (a lumpable partition used as a countercontrol for a closure predicate; context only); `Function.Semiconj` at `ObservableRigidity.lean:234` (an internal step: the coordinate projection intertwines the joint indicator step with composition by `T`; it is not a factor theorem for visible dynamics; module in S19); "factor maps" at `OrbitGeometrySelector.lean:1876`, `OrbitLawNaturalityFactorization.lean:63, :161`, `ProductStratum.lean:721` (factors of a product or tensor factorization in Track B orbit geometry, not dynamical factor maps; census families 71, 69, 81, kernel-only; no bearing); remaining hits (`EL-AUDIT.md:258`, `cenv-screen-20261127/REPORT.md:243`, `GAUGE-S1.md:162`, `a1-09-dependency-census/CENSUS.md:852`) concern cellular-automaton factors, entropy, gauge data or Track B product loci (no bearing). No paper or book chapter states H1 or H2 | (a1), (b1), (b2), (a2′) | search |
| S2 | Main:115–131 | Non-permutation one-step `T` under uniform hidden prior ⇒ P-indivisible (recurrence `φ^N = id`, strict TV contraction) | stochastic H1 (product partition) | paper proof |
| S3 | Main:133 | Near-return corollary: overlap `m` and return defect `< m` ⇒ not P-divisible. The near-return condition (NR) is a hypothesis of the corollary and is not adopted | `r_N`, approximate H1 | paper proof |
| S4 | Main:135–137; `isPermMatrix_of_stochastic_inverse` (`OIBridge/EquivalenceChain.lean`) | Stochastic matrix with stochastic inverse is a permutation | stochastic H1 | kernel |
| S5 | Main:139, Main:145; `pIndivisible_of_rooted_identity_return_of_overlap` (`OIBridge/RecurrenceHorizon.lean`; census family 37, current, carried by Main) | Readback + recurrence ⇒ indivisibility; overlap-and-return for any hidden prior shared by every root, full support not required | (a2′), (d), product preparations | kernel + paper |
| S6 | Main:175–177 | (C4) gap `δ` at mass `p₀` ⇒ `M_k ≥ p₀δ²/ln 2` | (d), `M_t` | paper proof |
| S7 | Main:618–626; `unavoidable_hidden_predictive_memory`, `distinguishability_floor`, `capacity_floor` (`OIBridge/HiddenMemory.lean`) | Pushforward identity; gap `δ ≤ TV(μ_p, μ_p')`; capacity floor. Caveat carried from Main:626: the kernel proves these for a joint law of history, present and hidden state; reading a realization's time-`t` law as that joint law is a step not formalized | (d): non-autonomy is carried by hidden posteriors in every faithful realization | kernel (with the stated unformalized step) + paper |
| S8 | Main:560–566, Main:530–534; `finite_horizon_equivalence`, `S_imp_D` | `S ⇔ D ⇔ Q_fb` per finite horizon; every finite stochastic law, irreversible Markov laws included, is the visible marginal of a bijection with a correlated non-invariant preparation. Finite horizon only | countercontrol to the stochastic H1 conclusion on finite horizons | kernel + paper |
| S9 | Main:551–558, Main:644, Main:751 | Characterization (ii) ⇔ (iii); C1 necessity ("none anywhere ⟹ Markov") | (d), (e) | paper proof |
| S10 | Main:636 | Canonical predictive quotient `T(P)`: terminal faithful realization, shift dynamics, intertwining morphism `q∘φ_R = σ∘q` | (e): minimal autonomous extension of a stochastic law | paper proof |
| S11 | `itiRelInf` (`OIBridge/ObservabilityQuotient.lean:83`); `itiRelInf_greatest_congruence`, `quotPerm`, `passiveMinimal_iff_itinerarySeparating`, `realization_pow`, `minimal_realization_bijective` (`OIBridge/PassiveQuotient.lean`) | For a permutation `φ` and labelling `vis`: the itinerary relation `∼_∞` is the greatest relation invisible to `vis` and respected by `φ`; `φ` descends to a permutation of `X/∼_∞` | (b1), (e) | kernel; census: "underwrite no manuscript statement" |
| S12 | Main:86 | Reduced law depends on `(φ, partition, μ_H)` | measure-relativity of every autonomy notion | paper |
| S13 | `verification/programmes/oi-qm/approximation/` (incl. #1216 records) | Finite-precision equivalence; records marked WIP / unverified | context only; no premise taken (§A.46 item 7) | records |
| S14 | `verification/audits/foundations/a1-ds-20261117/A1-DS.md:272` (§3.3; record status: independently reviewed and accepted, per its Status section) | For a bijection `F` of a carrier `X` and `π` onto a finite set: an autonomous factor requires `πx = πy ⇒ πFx = πFy` (necessity); if the implication holds for `F` and `F⁻¹`, the factor `f` is a bijection; conversely a bijective factor gives the `F⁻¹` compatibility. Each direction stated separately. `X` need not be finite | (b1) both directions; (a1) under two-sided compatibility | paper proof in an audit record |
| S15 | `verification/audits/foundations/C1C4-MINIMALITY-AUDIT.md:40–47` (countermodel), `:49–52` (coin-and-die control); probe `verification/lean/partition_coupling_probe.py` | Product partition `ℤ/3 × ℤ/4`, `φ(v,h) = (v+1, h+1)`: visible matrix a permutation at every time, C1 fails, divisible. Coin-and-die `{0,1} × {1..6}`, `φ(v,h) = (v ⊕ [h ≤ 2], h)`, an involution with C1: one-step matrix `[[2/3,1/3],[1/3,2/3]]`, full return at `t = 2` | (d4) positive and negative instances | exact rational probe + audit |
| S16 | `verification/programmes/substratum/continuous-substates/solenoid-countercontrol.md:45` (research-only paper proof with finite regression; not Lean) | A bijective solenoid automorphism with a many-to-one circle factor and an exactly Markov, P-divisible, non-permutation visible law on all times | witness that finiteness of `X` is load-bearing for (a1)/(a2); not independently verified, so re-proved at execution or the item is `open` | paper proof in a research record |
| S17 | `OA-2-REPORT-r4.md:213–216`, `:221` (WIP / unverified) | Induced map on record classes is well defined under a fixed lift, or under strong lumpability | (b2) context only | record |
| S18 | `RootedRecurrenceBridge.lean`: `rootedMap_eq_one_of_iterate_return`, `pIndivisible_of_iterate_return_of_overlap` (census family 117, kernel-only, no manuscript) | Exact microscopic return gives the rooted identity map for the actual common hidden prior, without uniform prior or full support; with an earlier overlap, P-indivisible on the return horizon | (a2′) | kernel-only |
| S19 | `ObservableRigidity.lean` (census family 124, kernel-only; formalizes the conditional paper proof preserved by #1396) | Measured setting: probability-preserving bimeasurable bijection, finite readout, compact orbit closure ⇒ near-returns; overlap plus near-return ⇒ rooted P-indivisibility | (a2′) beyond finite `X`; not used for finite `X` | kernel-only, conditional |
| S20 | `ObservableFactorRecurrence.lean`: `pIndivisible_of_visible_identity_return_nonperm`; `ObservableMeasureReturn.lean` (census family 123, kernel-only, research-only) | Row-stochastic family with exact identity return and an earlier non-permutation matrix is P-indivisible, carrier-independent; measured identity return iff zero visible-change mass (ENNReal ratio matrices) | (a2), (a2′) | kernel-only |

**Reading.** No paper or book chapter states H1 or H2. S14 already proves, in an audit record, both directions of deterministic H2 and the bijectivity of the factor under two-sided compatibility; finite `X` adds that forward compatibility alone suffices (R1). S11 contains the same content for the passive itinerary quotient. Nothing at `D` contradicts the deterministic forms. S8 contradicts the stochastic conclusion of H1 on finite horizons; on all times, S5, S18 and S20 bear on whether invariance is needed (R3). S16 shows that finiteness is load-bearing.

## 3. Statements to settle

Each item receives a paper proof or a citation (S-row or external), one direction at a time (§A.34). **Effort allocation (writer decision).** The deterministic results (a1) and (b1) are cited from A1-DS §3.3 (S14) and the Lean quotient modules (S11) and are not re-derived. Execution effort goes to the stochastic items: autonomy despite ongoing hidden-state influence, and its persistence over arbitrarily long horizons ((a2), (a2′), (c), (d)). External standard results are cited by source and theorem number at execution; no web access was used in drafting, so those citations are unchecked here.

**(a) H1.**
- (a1) `φ` bijective on finite `X`, `P∘φ = ψ∘P` ⇒ `ψ` bijective on `Y`, and every `y` is `ψ`-periodic. Cited, not re-derived: S14 for bijectivity under two-sided compatibility; S11 for finite X: an invariant ker P equals ∼_∞ (`itiRelInf_greatest_congruence`; ∼_∞ ⊆ ker P at k = 0), φ⁻¹ respects it by `itiRelInf_symm_evolve` (PassiveQuotient.lean:118; finiteness enters here), and `quotPerm` is a permutation of X/∼_∞. Identifying Y ≅ X/∼_∞ via P, ψ with the transported `quotPerm`, and ψ-periodicity are paper steps (elementary: ψ∘P = P∘φ is surjective on finite Y). Converse question, recorded separately: does every bijection `ψ` of `Y` arise from some `(φ, P)`?
- (a2) Stochastic analogue, invariant preparation: `φ` bijective, `μ` invariant, (AH-μ) on all times ⇒ `K` is a permutation on the blocks visited under `μ`, and the partition restricted to `supp μ` is `φ`-invariant. Proof route: stationarity, Chapman–Kolmogorov, `Γ_N = I` at `φ^N = id`, S4, S20.
- (a2′) Can invariance be dropped from (a2)? Settle separately for product preparations (route: S5, S18) and for correlated preparations.
- (a3) For each hypothesis of (a2) — bijectivity, finiteness, invariance or product form of `μ`, all-time horizon — give one witness in which (a2)'s conclusion fails without it, or a proof that none exists. Known candidate witnesses: K3 (bijectivity), S16 (finiteness), S8/K5 (all-time horizon). S16 is not independently verified (§A.46 item 7); the finiteness witness is re-proved at execution (label `proved`), or that (a3) item is `open`. An elementary alternative: the two-sided shift on {0,1}^ℤ factoring onto the one-sided shift (deterministic, for (a1)); for (a2), reading coordinate 0 of the two-sided shift under the uniform Bernoulli measure gives an i.i.d. visible process on a finite `Y`.
- (a4) H1's third sentence: restate as a list of disjoint sufficient escape routes, each with an example, and test whether the list is complete for finite bijective substrata.

**(b) H2.**
- (b1) Deterministic, (⇐): `ker P` is `f`-invariant ⇒ (AD), `ψ` unique. (⇒): (AD) ⇒ `ker P` invariant. Cited from S14 for both directions, not re-derived. Relate to S11: for `f = φ` a bijection, `ker P` invariant ⇔ `ker P = ∼_∞`.
- (b2) For deterministic `f`, (AS) ⇔ strong lumpability of `δ_{f(x)}` ⇔ `ker P` invariant, so (b2) reduces to (b1). For a general stochastic kernel `Q` on `X` (outside the substratum class): (AS) ⇔ strong lumpability, cited from Kemeny–Snell, *Finite Markov Chains*, §6.3, with its hypotheses carried; each direction stated separately; the "for every initial law" quantifier is what makes (⇒) hold.
- (b3) Stochastic, one preparation: (AH-μ) under `μ` is weak lumpability (Kemeny–Snell §6.4; later characterizations cited at execution). Settle whether, for `φ` bijective and `μ` invariant, weak and strong lumpability coincide (route via (a2)).
- (b4) For a non-invariant `μ`: give the class where (AM-μ) holds with `ker P` not invariant (K6).

**(c) Approximate autonomy.**
- (c1) Relations among `ε₁`, `η` and maximum-row defects (R6); each inequality proved or refuted.
- (c2) What Main forces: under `μ_u` on a product partition, a non-permutation `T` with overlap `m` forces `r_N ≥ m/2` at the recurrence time (route: S3's TV argument applied to `K = T`). State the bound on `r_N`, `ε₁` and `M_t` that S2, S3 and S6 deliver, and nothing beyond.
- (c3) Approximate H1: does small approximate-autonomy error force a near-bijective block rule? Settle for equal blocks under `μ_u` (doubly stochastic `T`) and for unequal blocks under `μ_u` separately.
- (c4) Converse direction: does small `ε₁` or `η` bound `M_t`, or conversely; state which direction holds and with which constants, or record the gap.

**(d) Dependence on hidden state.**
- (d1) (C4) gap at some order ⇒ ¬(AM-μ) (S6), hence ¬(AH-μ) and ¬(AD-μ).
- (d2) Converse: ¬(AM-μ) ⇒ a (C4)-type gap in the visible law, and in every faithful deterministic realization the gap is carried by differing hidden posteriors (S7 (a),(b), with S7's caveat).
- (d3) The non-converse: ¬(C4) at every order does not imply (AH-μ) (K6); under invariant `μ`, settle whether ¬(C4) at every order ⇔ (AH-μ).
- (d4) Product partition under `μ_u`: settle (AH-μ_u) ⇔ (C1) fails at every step ⇔ `T` is a permutation, each direction separately, with S9's C1 necessity cited for the direction it covers; K7 and K8 as positive and negative instances.

**(e) Operational coarse-graining.**
- (e1) For an observer-accessible `P`, the coarsest autonomous refinement: deterministic, `X/∼_∞` (S11), shown to be the coarsest `φ`-invariant refinement of `ker P`; stochastic-law level, `T(P)` (S10). State the relation between the two, or the gap.
- (e2) How much hidden state autonomy costs: the number of classes of `∼_∞` within a block, compared with the capacity floor (S7 (c)) and with S10's history ledger.
- (e3) Coarsening a visible description (a map `Q : Y → Z`): which autonomy notions descend and which do not.

**Open question (stated, not pursued).** Main:18 and S8 make the fixed-basis unitary representation universal for finite laws, so representability does not distinguish quantum from classical stochastic projected dynamics. The question is: which observer-accessible structure beyond one passive partition (for example a menu of actions or of partitions, as in `ControlledQuotient.lean`) would make a projected dynamics, exactly or approximately autonomous on each member, admit no single classical stochastic model of the joint record laws? The execution states its precise form only.

## 4. Controls (known answers; hand examples)

| Id | Object | Known answer | Purpose |
|---|---|---|---|
| K1 | `X = Z₆`, `φ(x) = x+1`, `P(x) = x mod 2` | `ker P` invariant; `ψ` = swap, bijective; `ε₁ = η = 0` | tests H2 (⇐) |
| K2 | `X = Z₄`, `φ(x) = x+1`, blocks `{0,1}, {2,3}` | not invariant; under `μ_u`: `T = [[½,½],[½,½]]`, `ε₁ = η = ½`, `m = ½`, `Γ_4 = I ≠ T⁴ = T`, `r_4 = ½` | tests H2 (⇒); (c2) |
| K3 | `X = {0,1,2}`, `f ≡ 0`, `P = id` | `ψ = f`, not injective | bijectivity is load-bearing (hypothesis witness, not an H1 counterexample); (a3) |
| K4 | `X = {a,a′,b,b′}`, `φ = (a b)(a′ b′)`, blocks `{a}, {a′}, B = {b,b′}` | under `μ_u` the `B` row splits ½/½; `ε₁ = η = ¼`; `M₁ = ½` bit; visible process not Markov (`a,B,a,B,…`) | tests H2 (⇒); unequal blocks; (C4) gap |
| K5 | S8 response-table realization of a two-state chain with an absorbing state, horizon `K_h` | irreversible homogeneous Markov visible law from a bijection with non-invariant preparation, finite horizon | tests (a3) |
| K6 | `X = Z₃`, `φ(x) = x+1`, blocks `{0,1}, {2}`, `μ = δ₀` | visible `A,A,B,A,A,B,…`: Markov, no (C4) gap, not homogeneous | (b4), (d3) |
| K7 | `X = {0,1} × {0,1}`, `φ(v,h) = (v⊕1, h⊕v)`, `P = π_V` | bijection; visible value flips at every step whatever `h`; `T` the swap; (AH-μ_u) holds; (C1) fails at every step | (d4) positive |
| K8 | Coin-and-die (S15): `{0,1} × {1..6}`, `φ(v,h) = (v ⊕ [h ≤ 2], h)` | involution; `T = [[2/3,1/3],[1/3,2/3]]`, `Γ_2 = I ≠ T²`; (C1) holds; ¬(AH-μ_u) | (d4) negative |
| K9 | R5 chain: `X = {a, a′} ∪ B`, `B = {b₁,…,b_M}`, `M ≥ 4`, `φ = (a b₁…b_k)(a′ b_{k+1}…b_M)` with `k, M−k ≥ 1`; blocks `{a}, {a′}, B` | under `μ_u`, `ε₁ = 2/(M+2)`; modal block map `a ↦ B`, `a′ ↦ B`, `B ↦ B`, not injective | tests (c3) |

A control is green when the execution re-derives its known answer from the object, independently of the statement it controls. Any red control voids every verdict that depends on it.

**Computation.** None is planned. One optional exhaustive check E1 is named now: all bijections and all partitions of a set of size ≤ 5, exact rational arithmetic, testing (a2), (b3) and (d4) under `μ_u`, and (a2) also under the cycle-uniform invariant measures and their mixtures with weights in {1/3, 1/2, 2/3}. It is a finite control, not a proof of the universal statements. It runs only if the plan reviewer declares a dispute over a hand proof in a recorded finding; if run, its script, command and expected output land beside the result (§A.42 item 1).

## 5. Decision rule (fixed now)

- **Per statement.** Exactly one of: `proved` (paper proof here, each direction separately), `cited` (S-row or external theorem, with the source's hypotheses carried), `refuted` (explicit counterexample; the refuted class stated), `open` (recovery attempt with strongest partial result and precise gap).
- **Per hypothesis.** H1 (recorded form, §0.1) and H2 (advisor wording) each receive: `holds as stated`, `holds narrowed`, or `fails` (counterexample within the stated class). A verdict prints only over green controls.
- **Narrowing menu (fixed now).** The added hypotheses of `holds narrowed` come only from: `f` bijective; `μ` invariant; `μ` a product preparation; all-time horizon; equal blocks or product partition; `μ = μ_u`. Each added hypothesis is tied to a witness that fails without it. A narrowing outside this list yields `fails` for the stated form, and the narrowed statement is reported separately as a new statement.
- **Plan-time readings, disclosed (non-predetermination).** The following can be read from the objects before execution and are recorded so they are not credited as findings:
  - R1: (a1) and (b1) are elementary (surjectivity of `ψ` on finite `Y`; descent through `ker P`), and are already proved at A1-DS:272 (S14), (a1) there under two-sided compatibility; the H1 verdict on the recorded form is therefore expected `holds as stated`; disclosed, not a finding.
  - R2: (a2) appears to follow from S2/S4/S20 with stationarity.
  - R3: S8 refutes the stochastic conclusion on finite horizons. On all times, S5 suggests invariance is not needed for product preparations; whether invariance is needed for correlated preparations is execution content.
  - R4: (c2)'s bound `r_N ≥ m/2` appears to follow from S3's argument.
  - R5: for (c3), equal blocks under `μ_u` with every row maximum `> ½` force the modal block map to be a permutation (doubly stochastic columns); for unequal blocks K9 gives `ε₁ = 2/(M+2)` with a non-injective modal map, so approximate H1 appears to fail there.
  - R6: (c1) `ε₁ ≤ η ≤ 2ε₁`, blockwise from `Σq² ≤ max q` (lower) and `Σq² ≥ (max q)²`, `1 − (max q)² ≤ 2(1 − max q)` (upper).
  - R7: (d4) under `μ_u` with full support is elementary.
  - Content not readable in advance: (a2′) for correlated preparations, (c4), (d3) under invariant `μ`, (e1)–(e3), (a4)'s completeness, and the precise form of the open question.

### Owner checklist

| Criterion | How it is met |
|---|---|
| Sensitivity | K1/K7 test H2 (⇐); K2/K4 test H2 (⇒); K3 shows bijectivity is load-bearing (hypothesis witness, not an H1 counterexample); K5 tests (a3); the R5 chain (K9) tests (c3). Each verdict class can be returned. |
| Discriminability | Verdicts are split by invariance of `ker P`, equal vs unequal blocks, invariant vs non-invariant and product vs correlated `μ`, finite vs all horizons; K1–K9 separate these cases. |
| Non-predetermination | R1–R7 disclose every reading available at plan time; they are re-derived at execution and not reported as new. |
| Satisfiability | Each autonomy notion is satisfied by some control (K1, K3, K6, K7) and violated by another (K2, K4, K8); every verdict value of §5 is reachable. |

### Invariants and checkpoints (§A.41)

| Invariant | Checkpoint |
|---|---|
| No manuscript or posit-ledger edit | CK-4: `git diff --name-only D..E` lists only paths under this unit's directory |
| Controls green before verdicts | CK-1 records K1–K9 green before CK-2 opens; each verdict names the controls it depends on |
| R-items not credited as findings | CK-4 result note lists every R-item with its re-derivation and marks none as new |
| Horizon stated in every result | CK-2 to CK-4: every statement's label carries its horizon (finite `K_h` or all times); reviewer check at result review |
| External citations unverified until checked | CK-4: each external citation carries `checked` (source and theorem number confirmed) or `unchecked`; an `unchecked` citation cannot support `cited`. With no web access, the Kemeny–Snell citations stay `unchecked`, so (b2)'s general-kernel part and (b3) are `proved` or `open`; (b2)'s deterministic part reduces to (b1) and stays `cited` from A1-DS |

## 6. Scope of conclusions

- Negative results cover only the class tested: finite `X`, a single fixed `P`, the stated `μ` and horizon. Failure for passive single-partition projections says nothing about menus of actions or partitions, continuum substrata or other preparations.
- A deterministic or Markov result for the uniform measure is not a result for the physical preparation unless that preparation is shown invariant (S12).
- Stochastic autonomy is not by itself quantum structure: a result showing autonomous stochastic dynamics does not bear on quantum selection unless it states a further, separate link. Nothing about quantum selection is claimed beyond the precise statement of the open question.
- The external result on bounded operators without invariant subspaces is not used. The only linear fact used is elementary: a linear `P` with `P∘T = S∘P` has `T(ker P) ⊆ ker P`.
- No result changes Main, the posit ledger or the status of reversibility; any manuscript consequence is reported to the owner as a finding.

## 7. Stages

1. **CK-0** plan acceptance (independent non-author review).
2. **CK-1** controls K1–K9 re-derived; red control ⇒ stop.
3. **CK-2** (a), (b) with verdicts on H1 and H2.
4. **CK-3** (c), (d).
5. **CK-4** (e) and the precise form of the open question only; result note with every statement's label, then independent result review.

## 8. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| #1742 | accountable Issue | provenance (planning) |
| #914 comment 7369522074, owner approval | authority (§0) | provenance; owner text quoted here (§A.42 item 7) |
| #914 comment 7369522074, writer's note | recorded form of H1 (§0.1), to which the H1 verdicts attach | support; the verbatim quote in §0.1 lands with this plan, so the content is on `main` at landing |
| #1741 | priority note | provenance |
| #1744 and its plan review | revision history (standing line) | provenance |
| #1216 | S13 context | provenance; the records used are on `main` |
| #1396 | S19 provenance of the formalized paper proof | provenance; S19 is not used for finite `X` |
| advisor text (owner's session, relayed by the writer) | H1, H2 and the open question, quoted in §0.1 | provenance; test objects, not premises |
| external result on bounded operators | §6 | provenance; not used |
