# AUTOPROJ-1 under #1742: autonomous projected dynamics (plan, rev0)

**Standing: draft plan, rev0. Model-written, paper-only, not accepted; nothing is established or authorized by it.** It fixes questions, definitions, controls and a decision rule before any argument. Execution follows independent non-author acceptance of this plan.

## 0. Standing

- **Accountable Issue.** #1742. Parallel, higher-priority work: the reversibility dependency audit, #1741.
- **Authority.** Owner `amaybaum`, "Approved, proceed as suggested", given shortly before 2026-12-03T06:09Z and recorded at #914 comment 7369522074 (posted 2026-12-03T06:09:43Z). The approval answered the designated writer's proposal, which reads in part: "Autonomous projected dynamics. Find the necessary and sufficient conditions for exact or approximate autonomous evolution of an observationally incomplete description. Start from existing Main results, and cover finite reversibility, dependence on hidden state and operational coarse-graining. … Reuse existing results and avoid unnecessary computation. The sourcing audit keeps its priority … No posit-ledger changes, retirement of reversibility, manuscript changes or merges."
- **Writer.** Claude, the coordinating session.
- **Base.** `D` = `main` at `0907679d79ab0dea95e8c17fb87e4632b206ce94`. `Main:n` is line `n` of `papers/Main.md` at `D`.
- **Rules.** AGENTS.md at `D`: §A.29, the Code Review Rules (whole-corpus scope; claim/evidence boundary; negative results only for the class ruled out), §A.19, §A.22, §A.32/§A.33 (for any later manuscript-facing text), §A.34, §A.42 item 8, §A.47.
- **Limits.** No posit-ledger change, no change to the status of reversibility (A5 or Lemma 3), no manuscript edit, no merge, no GitHub write by this unit before acceptance. Advisor hypotheses H1 and H2 below are test objects, not inputs.

## Goal link (§A.47)

- **Item served.** #1742. The work decides, for a finite substratum read through a fixed observation map: which conditions are necessary, which sufficient, for exact and for approximate autonomous visible evolution; whether H1 and H2 hold as stated, hold only narrowed, or fail; and what Main's existing results bound or force. It states the quantum-selection question precisely and decides nothing about it.
- No outcome is expected. A hypothesis refuted or narrowed by controlled argument serves the item as fully as one confirmed.
- **Priority.** The owner ranked #1741 above this unit ("The sourcing audit keeps its priority"); this unit yields to #1741 for reviewer and writer time.

***

## 1. Objects and definitions (fixed now)

- **Substratum.** A finite set `X`; a map `f : X → X` (a bijection `φ` unless stated; non-injective `f` appears only in countercontrols); a surjective observation map `P : X → Y`, with blocks `A = P⁻¹(y)`. The product partition of Main (`X = C_V × C_H`, `P = π_V`, equal blocks) is the special case of Main:115–119.
- **Preparation.** A probability `μ` on `X`. Named cases: `μ_u` uniform (invariant under `φ`; the selected measure of Main:56); `μ` invariant; `μ` arbitrary (e.g. correlated or point-mass preparations as in Main:530–534).
- **Visible process.** `Y_t = P(f^t x_0)`, `x_0 ~ μ`.
- **Autonomy notions** (each a separate target):
  - (AD) *exact deterministic*: some `ψ : Y → Y` with `P∘f = ψ∘P` on all of `X`;
  - (AD-μ) the same on `supp μ` and its forward images only;
  - (AM-μ) *Markov*: `Y_t` is a Markov chain under `μ`, possibly time-inhomogeneous;
  - (AH-μ) *homogeneous Markov*: (AM-μ) with one kernel `K` for all `t`;
  - (AS) *strong*: (AH-μ) with the same `K` for every `μ` (stochastic `f`: the induced chain on `X`);
  - each on all times, or on a finite horizon `K_h`; the horizon is stated in every result.
- **Approximate-autonomy measures** (under a stated `μ`; all exact rationals for rational `μ`):
  - `ε₁(μ) = 1 − Σ_A max_B μ(A ∩ f⁻¹B)`: one-step error of the best deterministic block rule;
  - `η(μ) = Σ_A μ(A)·(1 − Σ_B (μ(A ∩ f⁻¹B)/μ(A))²)`: probability that two states drawn independently from `μ` within one block diverge in the next observation (the advisor's notion);
  - `M_t = I(Y_{<t}; Y_{t+1} | Y_t)` (Main:175, Main:620–626): conditional memory, the defect of (AM-μ);
  - `r_N = max_y TV(δ_y K^N, δ_y Γ_N)`: return gap between the homogeneous extrapolation `K^N` of the exact one-step law and the exact `N`-step law `Γ_N`.

## 2. What is already on `main` (search record, §A.19)

Search at `D`: `git grep -i` over `papers/*.md`, `book/*.md`, `verification/lean-mathlib/OIBridge/*.lean`, `verification/lean/*.lean`, the census registry and `verification/programmes/`, for `lumpab`, `semiconj`, `factor map`, `autonomous`, `Setoid`, `Quotient`, `invariant partition`, `congruence`, `Markov`, `stochastic inverse`, `itinerar`.

| # | Source at `D` | Content | Bears on | Layer |
|---|---|---|---|---|
| S1 | — | `lumpab`, `semiconj`, `factor map`, `invariant partition`: no hit in papers, book or Lean | H2 is not stated in the corpus | search |
| S2 | Main:115–131 | Non-permutation one-step `T` under uniform hidden prior ⇒ P-indivisible (recurrence `φ^N = id`, strict TV contraction) | stochastic H1 (product partition) | paper proof |
| S3 | Main:133 | Near-return corollary: overlap `m` and return defect `< m` ⇒ not P-divisible | `r_N`, approximate H1 | paper proof |
| S4 | Main:135–137; `isPermMatrix_of_stochastic_inverse` (`OIBridge/EquivalenceChain.lean`) | Stochastic matrix with stochastic inverse is a permutation | stochastic H1 | kernel |
| S5 | Main:139, Main:145 | Readback + recurrence ⇒ indivisibility; overlap-and-return, any shared `μ_H` | (d), non-uniform priors | paper proof |
| S6 | Main:175–177 | (C4) gap `δ` at mass `p₀` ⇒ `M_k ≥ p₀δ²/ln 2` | (d), `M_t` | paper proof |
| S7 | Main:618–626; `unavoidable_hidden_predictive_memory`, `distinguishability_floor` (`OIBridge/HiddenMemory.lean`) | Pushforward identity; gap `δ ≤ TV(μ_p, μ_p')`; capacity floor | (d): non-autonomy is carried by hidden posteriors in every faithful realization | kernel + paper |
| S8 | Main:560–566, Main:530–534; `finite_horizon_equivalence`, `S_imp_D` | `S ⇔ D ⇔ Q_fb` per finite horizon; every finite stochastic law, irreversible Markov laws included, is the visible marginal of a bijection with a correlated non-invariant preparation | countercontrol to an unrestricted stochastic H1 | kernel + paper |
| S9 | Main:551–558, Main:644, Main:751 | Characterization (ii) ⇔ (iii); C1 necessity ("none anywhere ⟹ Markov") | (d), (e) | paper proof |
| S10 | Main:636 | Canonical predictive quotient `T(P)`: terminal faithful realization, shift dynamics, intertwining morphism `q∘φ_R = σ∘q` | (e): minimal autonomous extension of a stochastic law | paper proof |
| S11 | `OIBridge/PassiveQuotient.lean`, `ObservabilityQuotient.lean`: `itiRelInf`, `itiRelInf_greatest_congruence`, `quotPerm`, `passiveMinimal_iff_itinerarySeparating`, `realization_pow`, `minimal_realization_bijective` | For a permutation `φ` and labelling `vis`: the itinerary relation `∼_∞` is the greatest relation invisible to `vis` and respected by `φ`; `φ` descends to a permutation of `X/∼_∞` | deterministic H1 and H2, (e) | kernel; census: "underwrite no manuscript statement" |
| S12 | Main:86 | Reduced law depends on `(φ, partition, μ_H)` | measure-relativity of every autonomy notion | paper |
| S13 | `verification/programmes/oi-qm/approximation/` (incl. #1216 records) | Finite-precision equivalence; records marked WIP / unverified | context only; no premise taken (§A.46 item 7) | records |

**Reading.** Neither H1 nor H2 is stated anywhere at `D`, and nothing at `D` contradicts the deterministic forms. S8 contradicts H1's stochastic conclusion when the preparation is non-invariant or the horizon is finite (see §5, R3). S11 contains the deterministic content of H1 and H2 for the passive itinerary quotient but is not cited by any manuscript.

## 3. Statements to settle

Each item receives a paper proof or a citation (S-row or external), one direction at a time (§A.34). External standard results are cited by source and theorem number at execution; no web access was used in drafting, so those citations are unchecked here.

**(a) H1.**
- (a1) `φ` bijective, `P∘φ = ψ∘P` ⇒ `ψ` bijective on `Y`, and every `y` is `ψ`-periodic. Also state the converse question: does every bijection `ψ` of `Y` arise from some `(φ, P)`? (Expected trivial; recorded as a separate direction.)
- (a2) Stochastic analogue, invariant preparation: `φ` bijective, `μ` invariant, (AH-μ) on all times ⇒ `K` is a permutation on `supp`-blocks and the partition restricted to `supp μ` is `φ`-invariant. Proof route: stationarity, Chapman–Kolmogorov, `Γ_N = I` at `φ^N = id`, S4.
- (a3) Same, without invariance or on a finite horizon: the class in which (a2) fails, with S8 as the witness. State exactly which hypothesis of (a2) each witness drops.
- (a4) H1's conclusion ("apparent irreversibility needs hidden-state dependence, stochastic coarse-graining or approximation"): restate as a list of disjoint sufficient escape routes, each with an example, and test whether the list is complete for finite bijective substrata.

**(b) H2.**
- (b1) Deterministic, (⇐): `ker P` is `f`-invariant ⇒ (AD), `ψ` unique. (⇒): (AD) ⇒ `ker P` invariant. Relate to S11: for `f = φ` a bijection, `ker P` invariant ⇔ `ker P = ∼_∞`.
- (b2) Stochastic, all preparations: (AS) ⇔ strong lumpability (external: Kemeny–Snell, *Finite Markov Chains*, §6.3). Each direction stated separately; the "for every initial law" quantifier is the hypothesis that makes (⇒) hold.
- (b3) Stochastic, one preparation: (AH-μ) under `μ` is weak lumpability (external: Kemeny–Snell §6.4; later characterizations to be cited at execution). Settle whether, for `φ` bijective and `μ` invariant, weak and strong lumpability coincide (route via (a2)).
- (b4) For a non-invariant `μ`: give the class where (AM-μ) holds with `ker P` not invariant (point-mass preparation, §4 K6).

**(c) Approximate autonomy.**
- (c1) Elementary relations among `ε₁`, `η` and `max`-row defects (expected `ε₁ ≤ η ≤ 2ε₁`); each inequality proved or refuted.
- (c2) What Main forces: under `μ_u` on a product partition, a non-permutation `T` with overlap `m` forces `r_N ≥ m/2` at the recurrence time (route: S3's TV argument applied to `K = T`). State the bound on `r_N`, `ε₁` and `M_t` that Main's S2, S3, S6 deliver, and nothing beyond.
- (c3) Approximate H1: does small approximate-autonomy error force a near-bijective block rule? Settle for equal blocks under `μ_u` (doubly stochastic `T`) and for unequal blocks under `μ_u` separately.
- (c4) Converse direction: does small `ε₁` or `η` bound `M_t`, or conversely; state which direction holds and with which constants, or record the gap.

**(d) Dependence on hidden state.**
- (d1) (C4) gap at some order ⇒ ¬(AM-μ) (S6), hence ¬(AH-μ) and ¬(AD-μ).
- (d2) Converse: ¬(AM-μ) ⇒ a (C4)-type gap in the visible law, and in every faithful deterministic realization the gap is carried by differing hidden posteriors (S7 (a),(b)).
- (d3) The non-converse: ¬(C4) at every order does not imply (AH-μ) (inhomogeneous Markov under a non-invariant `μ`, §4 K6); under invariant `μ`, settle whether ¬(C4) at every order ⇔ (AH-μ).
- (d4) Product partition under `μ_u`: settle (AH-μ_u) ⇔ (C1) fails at every step ⇔ `T` is a permutation, each direction separately, with S9's C1 necessity cited for the direction it covers.

**(e) Operational coarse-graining.**
- (e1) For an observer-accessible `P`, the coarsest autonomous refinement: deterministic, `X/∼_∞` (S11), shown to be the coarsest `φ`-invariant refinement of `ker P`; stochastic-law level, `T(P)` (S10). State the relation between the two, or the gap.
- (e2) How much hidden state autonomy costs: the number of classes of `∼_∞` within a block, compared with the capacity floor (S7 (c)) and with S10's history ledger.
- (e3) Coarsening a visible description (a map `Q : Y → Z`): which autonomy notions descend and which do not.

**Open question (stated, not pursued).** Main:18 and S8 make the fixed-basis unitary representation universal for finite laws, so representability does not distinguish quantum from classical stochastic projected dynamics. The question is: which observer-accessible structure beyond one passive partition (for example a menu of actions or of partitions, as in `ControlledQuotient.lean`) would make a projected dynamics, exactly or approximately autonomous on each member, admit no single classical stochastic model of the joint record laws? The plan records the precise form the execution reaches and claims nothing about it.

## 4. Controls (known answers; hand examples)

| Id | Object | Known answer | Purpose |
|---|---|---|---|
| K1 | `X = Z₆`, `φ(x) = x+1`, `P(x) = x mod 2` | `ker P` invariant; `ψ` = swap, bijective; `ε₁ = η = 0` | invariant partition ⇒ exact autonomy |
| K2 | `X = Z₄`, `φ(x) = x+1`, `P` with blocks `{0,1}, {2,3}` | not invariant; under `μ_u`: `T = [[½,½],[½,½]]`, `ε₁ = ½`, `η = ½`, `Γ_4 = I ≠ T⁴` | non-invariant ⇒ non-autonomy with computed divergence |
| K3 | `X = {0,1,2}`, `f ≡ 0`, `P = id` | `ψ = f`, not injective | irreversible map admits an irreversible autonomous projection (countercontrol to H1) |
| K4 | `X = {a,a′,b,b′}`, `φ = (a b)(a′ b′)`, blocks `{a}, {a′}, {b,b′}` | under `μ_u` the `{b,b′}` row splits ½/½; the visible process is not Markov (`a,B,a,B,…`) | unequal blocks: non-autonomy and a (C4) gap |
| K5 | S8 response-table realization of a two-state chain with an absorbing state, horizon `K_h` | irreversible homogeneous Markov visible law from a bijection with non-invariant preparation | countercontrol to unrestricted stochastic H1; (a3) |
| K6 | `X = Z₃`, `φ(x) = x+1`, blocks `{0,1}, {2}`, `μ = δ₀` | visible `A,A,B,A,A,B,…`: Markov, no (C4) gap, not homogeneous | (b4), (d3) |
| K7 | Product partition, `|C_V| = 2`, `|C_H| = 2`, `φ` a permutation of fibres | `T` permutation; (AH) holds; (C1) fails at every step | (d4) |

A control is green when the execution re-derives its known answer from the object, independently of the statement it controls. Any red control voids every verdict that depends on it.

**Computation.** None is planned. One optional exhaustive check E1 is named now: all bijections and all partitions of a set of size ≤ 5, exact rational arithmetic, testing (a2), (b3) and (d4) under `μ_u`. It is a finite control, not a proof of the universal statements, and runs only if a hand proof is disputed in review; if run, its script, command and expected output land beside the result (§A.42 item 1).

## 5. Decision rule (fixed now)

- **Per statement.** Exactly one of: `proved` (paper proof here, each direction separately), `cited` (S-row or external theorem, with the source's hypotheses carried), `refuted` (explicit counterexample; the refuted class stated), `open` (recovery attempt with strongest partial result and precise gap).
- **Per hypothesis.** H1 and H2 each receive: `holds as stated`, `holds narrowed` (the added hypotheses listed, each tied to a witness that fails without it), or `fails` (counterexample within the stated class). A verdict prints only over green controls.
- **Plan-time readings, disclosed (non-predetermination).** The following can be read from the objects before execution and are recorded so they are not credited as findings:
  - R1: (a1) and (b1) are elementary (surjectivity of `ψ` on finite `Y`; descent through `ker P`).
  - R2: (a2) appears to follow from S2/S4 with stationarity.
  - R3: S8 refutes H1's stochastic conclusion without invariance or on finite horizons; the expected H1 verdict is therefore `holds narrowed` unless (a2) fails.
  - R4: (c2)'s bound `r_N ≥ m/2` appears to follow from S3's argument.
  - R5: for (c3), equal blocks under `μ_u` with every row maximum `> ½` force the modal block map to be a permutation (doubly stochastic columns); for unequal blocks a chain of `M` states with two singleton blocks feeding it gives `ε₁ = 2/(M+2)` with a non-injective modal map, so approximate H1 appears to fail there.
  - Content not readable in advance: (c4), (d3) under invariant `μ`, (e1)–(e3), (a4)'s completeness, and the precise form of the open question.

### Owner checklist

| Criterion | How it is met |
|---|---|
| Sensitivity | K3, K5 and the R5 chain would expose H1 failing; K2 and K4 would expose H2's (⇐) failing; each verdict class can be returned. |
| Discriminability | Verdicts are split by invariance of `ker P`, equal vs unequal blocks, invariant vs non-invariant `μ`, finite vs all horizons; K1–K7 separate these cases. |
| Non-predetermination | R1–R5 disclose every reading available at plan time; they are re-derived at execution and not reported as new. |
| Satisfiability | Each autonomy notion is satisfied by some control (K1, K3, K6, K7) and violated by another (K2, K4); every verdict value of §5 is reachable. |

## 6. Scope of conclusions

- Negative results cover only the class tested: finite `X`, a single fixed `P`, the stated `μ` and horizon. Failure for passive single-partition projections says nothing about menus of actions or partitions, continuum substrata or other preparations.
- A deterministic or Markov result for the uniform measure is not a result for the physical preparation unless that preparation is shown invariant (S12).
- Nothing about quantum selection is claimed beyond the precise statement of the open question.
- The external result on bounded operators without invariant subspaces is not used. The only linear fact used is elementary: a linear `P` with `P∘T = S∘P` has `T(ker P) ⊆ ker P`.
- No result changes Main, the posit ledger or the status of reversibility; any manuscript consequence is reported to the owner as a finding.

## 7. Stages

1. **CK-0** plan acceptance (independent non-author review).
2. **CK-1** controls K1–K7 re-derived; red control ⇒ stop.
3. **CK-2** (a), (b) with verdicts on H1 and H2.
4. **CK-3** (c), (d).
5. **CK-4** (e) and the stated open question; result note with every statement's label, then independent result review.

## 8. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| #1742 | accountable Issue | provenance (planning) |
| #914 comment 7369522074 | authority (§0) | provenance; owner text quoted here (§A.42 item 7) |
| #1741 | priority note | provenance |
| #1216 | S13 context | provenance; the records used are on `main` |
| advisor hypotheses H1, H2 | §3 test objects | provenance; not premises |
| external result on bounded operators | §6 | provenance; not used |
