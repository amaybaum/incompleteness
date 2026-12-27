# CTRL-COH-3: infinite carrier without point-mass preparations (plan)

**Standing.** Plan only; nothing executed. Freezing and execution each need owner approval (§A.50 item 5). Accountable Issue #865. Authority for planning: owner direction, `amaybaum`, #914 comment 7487438236, item 5 (CTRL-COH): "Infinite carrier without point-mass preparations — High priority — investigate." and "The third direction is particularly relevant to observational incompleteness. We should not assume that observers can prepare individual microscopic configurations." The comment is stored at 2026-12-07T15:44:44Z under `amaybaum`, recording the owner's direction verbatim through the coordinating session (§A.42 item 7); it states "The new successors are approved for planning only." Earlier directions in force: #914 comments 7483395021 (2026-12-07T13:23:23Z) and 7483809737 (2026-12-07T13:39:07Z).

**Goal link (§A.47).** #914 → #865: decides whether, on an infinite carrier, a preparation class that excludes individual microscopic configurations admits exact continuity (X1, X2) or approximate continuity (reversible or stochastic) of the realized transformations of observable states, which CTRL-COH's T2 (point masses admitted, K = conv E) and T2′ (K a polytope) do not cover, and which resource is responsible. It does not decide whether quantum mechanics emerges.

## 0. Overlap check (§A.19)

- **CTRL-COH** (off `main`, head `4361bbee`): §9 states that "a native, operation-closed preparation class on an infinite carrier without point masses is not covered". Reused: `polytope_group_finite`, `dpt_id`, the D1 import detector, countermodel (d).
- **CTRL-COH-2** (planned): finite windows and non-affine rules. Shares no premise with this unit; T-D's controlled-flip idea recurs in B4, proved here independently.
- **Main** (`main`): item (iv), the maximal-entropy measure; item (xv), finite capacity; the Remark that a realization may carry a point-mass hidden prior. That is a realization datum, not an observer preparation, so it does not conflict with this unit.
- **NPREP-1060** (off `main`): heralded preparation as conditioning on records; its open item is refinement closure of records. **02-OBSERVATIONAL-QUOTIENT-PLAN** (`main`): defines quotients relative to stated preparation menus. Neither treats continuity.
- **Literature, checked before closure attempts and not assumed; no cited statement supports a label until it is checked and cited with its exact statement:** surjective cellular automata preserve the uniform Bernoulli measure (usually credited to Hedlund 1969, balance, together with Coven–Paul 1974; to be checked); ergodic and mixing properties of reversible CA (Shereshevsky; Pivato's survey; Kůrka's classification); the uniform-topology closure of dyadic permutation groups and full groups of hyperfinite relations, with their connectedness (Dye; Kechris 2010, *Global aspects of ergodic group actions*); Keane (1970) concerns contractibility of the whole automorphism group Aut(X, μ), not of full groups, and is not cited for X2.

No record found treats bounded-information preparation classes on an infinite carrier.

## 1. Physical property first, then its representation (fixed before any outcome)

**Physical property.** An embedded observer cannot prepare an individual microscopic configuration. It holds finitely many record cells (item (xv)). It prepares by letting the native dynamics act, by applying local interventions in its region Λ, and by selecting runs according to what its records show. It never controls the microstate outside what those records fix, and how rare a selection it can make is limited by how many runs it can perform (H-SEL below).

**Representation.**
- Carrier X = F_q^ℤ (one-dimensional, q ∈ {2, 3}).
- Native step φ: a reversible cellular automaton. The observer has words in φ, but not φ⁻¹: time reversal is not an available operation. It also has single-cell symbol permutations at the cells of a finite region Λ.
- Seed π: the uniform product measure, the infinite-carrier analogue of item (iv), invariant under every operation (Hedlund 1969 with Coven–Paul 1974, to be checked; checked for each named rule).
- **Generated class P_R:** the smallest set containing π and closed under
  - pushforward by available words;
  - conditioning on a positive-probability record outcome in Λ read after a word, provided the whole procedure's selection event B (the conjunction of its conditionings, pulled back to the seed) has π(B) ≥ q^{−R};
  - finite mixtures;
  - closure in the weak topology of the tests 𝒯∞ (μ_k → μ when Pr(t | μ_k) → Pr(t | μ) for every t ∈ 𝒯∞).

  R is a fixed finite parameter, the selection budget (log_q of the inverse success probability of the observer's selection). It is not taken to ∞.
- **Sequential class P_R^seq (contrast):** the same closure with at most R record cells per readout and unboundedly many readouts. It is the class that item (xv) bounds directly; B0′ studies it, and it is not adopted.
- **Envelope P_R^box:** every μ ≪ π with dμ/dπ ≤ q^R. Reported beside P_R; never called native.

"No point masses" follows from H-SEL in one line (B0); without H-SEL it is the open question B0′.

**Support levels (§A.29).**
- *Mathematical:* consistent and operation-closed by construction. Productive if B0–B5 run.
- *Physical:* motivated. Item (xv) bounds the records held at one time. That bounds each readout (P_R^seq), but not the cumulative selection, since sequential heralding needs only one further "kept" bit. The selection budget of P_R is motivated instead by a finite number of runs: a selection of probability p needs of order 1/p runs. It is a unit-local hypothesis, introduced and challenged under §A.29, and is not a consequence of item (xv). The canonical seed is the infinite-carrier analogue of item (iv), which is a posit of Main and is cited as such. "Uniform seed" and "selection budget R" are choices, and the challenge below tests their weight.
- *Empirical:* none. No observation fixes R or the seed.

**Unit-local hypothesis H-SEL (selection budget; introduced and challenged, §A.29).**
- *Physical property:* an observer performs finitely many runs, so it cannot select an event rarer than its run budget allows; every preparation procedure succeeds with probability at least the inverse of that budget.
- *Representation:* the selection event B of every procedure in P_R has π(B) ≥ q^{−R}, with R fixed.
- *Support levels:* mathematical, consistent and productive (it gives B0 directly and makes P_R operation-closed); physical, motivated only (finite run number; it is not a consequence of item (xv)); empirical, none (no observation fixes R, and none of its distinctive predictions is confirmed).
- *Status:* a named hypothesis of this unit only. It is not a premise of the framework, does not enter the posit ledger of `papers/Main.md`, and is not presented as derived.
- *Results that depend on it:* B0; B2 and its constants; the B4 bound d_R(g_k, id) ≤ q^{R−k}; B5a and B5b as stated in d_R; KB1's bound and KB3; every native label. Each says "under H-SEL".
- *Challenge, preregistered:* B0′ (the sequential class P_R^seq, without the budget) and the R-dependence of every label. Whether H-SEL is acceptable for this unit is owner question Q1 (§12).

**Weaker or alternative classes considered.**
- Mixtures alone give {π}, which is trivial.
- An unbounded budget lets conditionings on growing cylinders converge weakly to laws singular to π, and to point masses for rules whose words bring every cell to Λ. This reinstates the excluded resource. It is reported as a contrast (B0′), not adopted.
- Smooth finite-parameter families, as in countermodel (d), are admitted only if generated by native operations.
- **Challenge, preregistered:** the B-targets are rerun with the Bernoulli seed of weights {1/3, 2/3} for rules that preserve it. Single-cell interventions do not preserve that seed (a q = 2 flip exchanges the weights), so B0, B2 and their constants are re-derived for that class, or reported as not established. Where an outcome differs, it is reported as seed-dependent.

The class contains no real parameter, complex number or unitary structure. D1 checks this.

## 2. Observable states, distance and continuity (fixed now)

- **Tests 𝒯∞:** cylinder events on Λ read after an available word. A map g acts on response functions p ↦ (Pr(t | g p))_t, and the action is well defined because 𝒯∞ is closed under precomposition.
- **Distance:** for a finite 𝒯 ⊆ 𝒯∞, d_{R,𝒯}(g, h) = sup over p ∈ P_R and t ∈ 𝒯 of |Pr(t | g p) − Pr(t | h p)|. d_R is the same over all of 𝒯∞.
- **Operationally distinct:** g ≠ id when some p ∈ P_R and some t ∈ 𝒯∞ distinguish g from id.
- **Exact continuity:** reported as two separate properties.
  - (X1) Some sequence g_k of realized maps, each operationally distinct from id and each with an inverse that is realized or a limit of realized maps, has d_{R,𝒯}(g_k, id) → 0 for every finite 𝒯.
  - (X2) The closure of the semigroup of realized maps, in the topology given by all d_{R,𝒯}, contains a connected group with more than one element.

  X1 with X2 refuted (a totally disconnected limit, such as a profinite one) and X1 with X2 open are distinct preregistered outcomes.
- **Approximate continuity:** for each finite 𝒯, the sup-norm closure of the realized response functions contains a connected set of more than one point through the identity's response function. It is reported as reversible when that set is a group under composition, and as stochastic otherwise. The precision is (𝒯, ε). No window sequence is used, because the carrier is fixed.
- **Contrast metric:** d_pt is the same distance with point masses admitted. It is reported beside d_R and is never the comparison metric.

## 3. Targets (Lean first; each iff split)

- **B0, no point masses (Lean, finite form).** Every μ ∈ P_R has dμ/dπ ≤ q^R. This follows directly from the selection budget, since every operation preserves π. Hence μ has no atoms, and neither does any weak limit, because {μ : μ ≤ q^R π} is weakly closed. Lean form: on a ring of N cells with the uniform law, every preparation in the finite analogue of P_R gives each configuration mass at most q^{R−N}. One direction.
- **B0′, sequential class.** For each named rule: whether the closure of P_R^seq contains laws singular to π, and whether it contains point masses. For the shift with Λ = {0} and R = 1, k readouts fix k cells, so the density exceeds q^R for k > R, and weak limits fix a half-line. A rule for which point masses lie in the closure shows that finite instantaneous records alone do not exclude point-mass preparations.
- **B1, envelope with finite tests (paper; reuses kernel).** For P_R^box and a finite set of cylinder tests, K is a polytope, so every group of affine bijections of K is finite (`polytope_group_finite`). This bounds the groups of affine bijections of K_𝒯. A realized map induces one only when Pr(t | g p) depends on p through its 𝒯-vector alone, and that is checked. B1 does not bear on X1, whose maps need not induce maps of K_𝒯; B4 gives X1 for finitary maps. Whether K is a polytope for the generated class P_R is computed as evidence (§4) and otherwise stays open.
- **B2, rare-action comparison, two directions.**
  - (→, Lean, finite form) For a π-preserving bijection g, d_R(g, id) ≤ q^R · π(Mov g).
  - (←, separate target) For finitary g, d_R(g, id) ≥ c_R · π(Mov g) with c_R > 0.

  If (←) fails, the operational topology is strictly coarser than the uniform topology, which is a finding.
- **B3, point-mass contrast (Lean).** With point masses admitted, d_pt(g, id) ∈ {0, 1}, so the identity is isolated. This holds where the tests 𝒯∞ separate configurations for the rule, as they do for the shift. CTRL-COH's `dpt_id` covers the finite case; this extends it.
- **B4, mathematical continuity of finitary maps (not native).**
  - (X1, Lean, finite form) Let g_k flip cell 0 when cells 1…k are all 0. Then π(Mov g_k) = q^{−k}, g_k is operationally distinct from id for R ≥ 1, and d_R(g_k, id) → 0 by B2(→).
  - (X2, literature plus paper) Whether the closure of the finitary permutation group under d_R contains a connected subgroup. The candidate is the full group of the hyperfinite relation.

  B4 is an exact-axis result (X1, X2) about finitary maps that are not shown to be realized. It is labelled "mathematical, not shown native" and is not an approximate-continuity result.
- **B5a, native obstruction for affine rules (Lean via locality).** Let φ be affine over F_q, including site permutations (the shift, BP-swap) and linear second-order rules (Main §3.2's displayed rule). Then every realized map with g ≠ id has d_R(g, id) ≥ (q−1)/q for R ≥ 1, so the identity is isolated. The proof conditions on one cell whose output depends on an unconditioned cell, which gives a uniform output, or on a deterministic shift. One direction. The distinguishing test depends on g, so B5a isolates the identity in d_R. An exact-axis obstruction needs X1 refuted (for example, one finite 𝒯 and ε > 0 with d_{R,𝒯}(g, id) ≥ ε for every realized g operationally distinct from id), and that is proved separately.
- **B5b, non-affine native rules.**
  - (i) Finiteness per count: for each φ-count k, finitely many realized maps exist, because the interventions form a finite group. So X1 needs φ-counts tending to ∞.
  - (ii) Necessary condition (paper). X1 for native words needs rigidity of (X, π, φ) along the words, π(g_k⁻¹A ∩ B) → π(A ∩ B) for the cylinder events A, B of a fixed finite 𝒯 and its preparations. Poincaré recurrence, which every π-preserving φ has, is not enough. If (X, π, φ) is mixing, words with long φ-count stay bounded away from id in d_{R,𝒯} for a fixed finite 𝒯, provided the proof handles interleaved interventions. If only powers of φ are covered, the label's scope is stated as words without interleaved interventions.
  - (iii) Named rules: R1 (F = l ∨ r) and R2 (F = l·r), q = 2, in the second-order form x(t+1) = F(x(t)) − x(t−1) of `papers/Main.md` item (xiii), on the line. Mixing or rigidity is established from the literature or from proof, not assumed.

## 4. Computation (finite evidence only)

- **Cases:** named rules (shift, BP-swap, F = l + r, R1, R2); |Λ| ≤ 2; R ∈ {1, 2, 3}; words with φ-count ≤ 6.
- **Method:** exact values on finite light-cone segments of the line, as in CTRL-COH §7 item 3. The computation gives d_R and d_pt for every word, the smallest nonzero d_R per φ-count, and the extreme points of K_𝒯 for P_R at tests on Λ.
- **Reporting:** the values are reported as measured. A decrease with φ-count is not a limit. Computed d_R and d_pt are suprema over the finite subclass of preparations and tests enumerated, and so are lower bounds on d_R and d_pt. Values at a stated finite 𝒯 are reported as d_{R,𝒯} over that subclass.

## 5. Controls (each can fail)

- **KB1, positive.** The verdict generator, fed the proof flags of countermodel (d) (`rotation_infinite_order` and `angle_subgroup_dense` in CTRL-COH's `CtrlCoh.lean`), reports X1, and X2 with closure SO(2). For the planted g_k, the computed d_R(g_k, id) is nonzero and at most q^{R−k} for k ≥ R (B2(→)).
- **KB2, negative.** Under d_pt, the same g_k give 1. The shift and BP-swap give d_R ≥ (q−1)/q for every computed word.
- **KB3, class membership.** Every computed preparation has maximal point mass ≤ q^{R−N}. A planted point-mass law is rejected by the membership checker.
- **KB4, import detector.** CTRL-COH D1 must flag the planted (d) specification and pass P_R's specification.
- **KB5, Lean.** C0 the file builds; C1 no `sorry`, `admit` or `native_decide`; C2 axioms within {propext, Classical.choice, Quot.sound}; C3 a mutant with one proof replaced by `sorry` turns C1 and C2 red.
- **KB6, replay.** An independent implementation, importing nothing from the primary code, reproduces every d_R and d_pt value.
- **KB7, extrapolation guard.** A planted decreasing sequence without a proof flag yields OPEN, and a proof flag over a red control yields VOID.

## 6. Decision rules (preregistered)

Verdict text is generated from proof flags and measurements, only over green controls. Two axes are reported, exact and approximate, each per named rule and per R.

- **Exact axis, per named rule and R:**
  - **NATIVE-CONTINUOUS:** X1 and X2 proved for realized maps.
  - **NATIVE-X1-DISCONNECTED:** X1 proved, X2 refuted.
  - **NATIVE-X1:** X1 proved, X2 open.
  - **NATIVE-OBSTRUCTED:** X1 refuted for a named class with membership proved.
  - **OPEN.**
- **Approximate axis, per named rule and R:**
  - **NATIVE-APPROX-CONTINUOUS (reversible | stochastic):** approximate continuity proved for realized maps at every finite 𝒯.
  - **NATIVE-APPROX-OBSTRUCTED:** for some finite 𝒯, the identity's response function is isolated in the closure of the realized response functions.
  - **OPEN.**
- **ENVELOPE results** (B1, B4) carry the label "mathematical, not shown native" and never a native label.
- **VOID:** any red control, or contradictory proved labels for one case; work halts.

Both outcomes are findings of equal standing (§A.29).
- Continuity without point masses would locate continuity in the observer's bounded-information description, under H-SEL and the seed.
- An obstruction would show that removing point masses is not enough.

A favourable result gets a skeptical replay, with the seed and Λ varied (§A.31). An outcome that depends on R or on the seed is reported as such.

## 7. Hard stops

- The Lean file exceeds 800 lines.
- An axiom outside the three, or any `sorry`, `admit` or `native_decide`.
- Any failed control.
- Free disk below 500 MB.
- A provenance anomaly (§A.26).
- A base mismatch at branching.
- A budget limit is reached.
- Any step that needs a premise change (§A.50 item 6) or a manuscript edit. That step is put to the owner.

## 8. Resources

- **Lean:** run only as `flock <LOCK> lake env lean <absolute path>` in the shared prebuilt environment, one process at a time.
  - Peak memory about 6 GB; abort above 7 GB.
  - 20 minutes wall time per invocation, 12 invocations per target, 3 hours of Lean wall time in total.
  - No `lake build` of the library and no Mathlib download.
- **Computation:** a single process under nice, capped at 4 GB of address space, with a 10-minute timeout per case and at most 2 CPU-hours in total.
- **Disk:** the §A.40 thresholds.
- **Sessions:** one writer and one independent non-author result reviewer.

## 9. Record and branch

- **Record:** `verification/programmes/oi-qm/reconstruction/ctrl-coh-3-865-20261207/` (PLAN.md, RESULT.md, `lean/`, `comp/`). The date is updated to the branching date if later.
- **Branch:** `research/ctrl-coh-3-865-20261207`, from the CTRL-COH head `4361bbeee6f12dae40f67f5e8659f72d24b8f59d`, with single-parent commits. The base is re-verified first.
- **Guiding PR:** a draft PR with base `research/ctrl-coh-865-20261207`, linked to #865 (§A.43). If that branch moves before landing, the successor takes the new head by a merge commit, never by rebase.

## 10. §A.42 item 8 table

| Reference | Claim it is attached to | Class |
|---|---|---|
| #914 c.7487438236, c.7483395021, c.7483809737 | authority; constraints on definitions | provenance |
| #865 | accountable Issue | provenance |
| CTRL-COH record at `4361bbee` (off `main`): `polytope_group_finite`, `dpt_id`, D1, countermodel (d) | B1, B3, KB1, KB4 | support off `main`: a gap, closed by landing CTRL-COH no later than this record |
| CTRL-COH-2 (planned, off `main`) | overlap only | provenance |
| Main items (iv), (xv) and the realization Remark (`main`) | physical motivation; overlap | provenance (motivation, not a derivation) |
| NPREP-1060 (off `main`); observational-quotient plan (`main`) | mechanism motivation; overlap | provenance |

## 11. Governance

- Plan review: one independent non-author review before freeze.
- Result review: one independent non-author review.
- No merge, no manuscript edit and no premise change (§A.50 items 1 and 6). P_R and H-SEL are unit-local and do not enter the posit ledger.

**Freezing and execution each need owner approval (§A.50 item 5).**

## 12. Owner questions

- **Q1.** Is the selection budget H-SEL (every preparation's selection event has π(B) ≥ q^{−R}, motivated by a finite number of runs, not by item (xv)) acceptable as a unit-local hypothesis for CTRL-COH-3, with B0′ as its challenge? If not, the unit runs on the sequential class P_R^seq alone, B0 and every result listed under H-SEL are dropped, and B0′ becomes the main target.
