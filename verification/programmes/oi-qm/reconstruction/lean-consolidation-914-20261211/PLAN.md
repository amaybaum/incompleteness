# Focused Lean inventory and minimal formalization plan (draft r0, unreviewed)

Sources read at `main` 8374dd4e. "Kernel" means a `lake env lean` build with no `sorry`, `admit`
or `native_decide`, as recorded by the unit's result. "CI" means built by a workflow: only
`OIBridge` modules are; every programme-level file below is a recorded local build with a recipe.

## 1. Inventory by priority area

### A. Conservation, transfer and concentration of departures (very high)

| Result | Where | Layer |
|---|---|---|
| Conservation of D(p‖μ) for φ-invariant μ, every t ∈ ℤ | `OIBridge/PrepRegressBudget.lean` `relEnt_evolve`, `relEnt_evolve_unif` | kernel, CI |
| Exact transfer identity D(p‖u) = K(H) + D(p_Rest‖u_Rest), conserved in t | same, `transfer_identity`, `transfer_identity_evolve`, `heldContent_change` | kernel, CI |
| Held-predictability budget D ≥ Σ(1 − h₂(ε_k)) (disjoint, jointly balanced) | same, `held_predictability_budget(_bits)`, `multi_record_bound` | kernel, CI |
| Concentration: a region's departure after t steps ≤ the departure of its backward cone (any bijection with a coupling graph; any second-order rule) | `readiness-budget-1794-20261206/lean/ReadinessBudget.lean` `cone_budget`, `cone_budget_leap`, attained by `cone_budget_tight` | kernel, local |
| Marginals cannot exceed the total; balanced maps | same, `relEnt_marg_le`, `balanced_comp`, `coneMap_balanced` | kernel, local |
| Readiness cost (CO-1), conditioning cost, location cost, copy cost | same, `cone_ready_cost`, `cond_is_cone_departure`, `cond_cost`, `located_ready_cost`, `location_gap`, `retained_copies_cost`, `retained_copies_cone` | kernel, local |
| Invariant laws: frozen readiness, no record, no setting dependence | same, `invariant_ready_frozen`, `invariant_ready_no_record`, `invariant_readout` | kernel, local |
| Advisory Theorem 3.1 (#914 c.7596688569, domain-of-dependence deficit bound) | is `cone_budget` / `cone_budget_leap` | kernel, local (already) |
| Cold-block formation time T ≥ k(η−δ)/(2δ) + 1/2 (same advisory, 3.2) | arithmetic on `cone_budget_leap` plus a ball count | paper, advisory, not reviewed as a record |
| Fresh-cell monotonicity, local/infinite-volume form, readiness ceiling (PR1 2.7, 2.6, 2.4) | PREP-REGRESS-1 | reviewed paper |
| Entropy density conserved for translation-invariant laws on ℤ^d (C-ENV AW-CENV-2) | C-ENV REPORT | paper, standard (sliding block codes), WIP record |
| Sharp-pair conservation in the additive class (advisory 3.4) | #914 c.7596688569 | paper, advisory |

Finding: the area is already almost entirely kernel-checked. Nothing new here is consequential
enough to formalize now except possibly the cold-block bound (candidate C2 below).

### B. RC-REC (high)

| Result | Where | Layer |
|---|---|---|
| B1's arrangement, update, response table, no-signalling, CHSH witness, admixture signal | `bell/postqm-s2-1060-20261207/lean/PostQMS2.lean` (`b1_table`, `b1_ns`, `b1_signature`, …); `bell/postqm-1060-20261207/lean/PostQM.lean` `admixture_sig` | kernel, local |
| At t = 1, before the settings, five non-wing neighbours of P hold ω exactly | RC-REC §3 | paper (one-step hand evaluation), reviewed |
| sig(r) = 2P(ω = 0 | r) − 1 for any setting-independent pre-setting record | RC-REC §2 | paper, reviewed |
| Cell exposure: conditioned on (8,1,0) at t = 1, B's readout at b = 1 determines a | RC-REC §4 | paper over kernel table, reviewed |

RC-REC's own record declined Lean (§A.47 item 5: "would certify the same finite evaluation").
Under the restored method the durability gain now justifies it: the result closes B1 and is cited
as the exemplar of record exposure.

### C. Observer-relative sampling (high)

| Result | Where | Layer |
|---|---|---|
| Time sampling along one cycle: orbit frequencies, shift invariance, single-cycle ⇒ counting marginal | `OIBridge/CycleFibreHull.lean` `freq`, `freq_shift`, `freq_pow`, `transitive_freq_eq_countMarginal`, `ergodicShell_readout_unique` | kernel, CI |
| Spatial sampling of one configuration: the empirical law over translates, μ_{F(x)} = F_*μ_x, and its departure bounds | OBS-SAMPLE §3 | paper, reviewed |
| Unweighted spatial sampling of a finitely supported seed sees vacuum at fixed t | OBS-SAMPLE §3 | paper, reviewed (ℤ^d only) |
| Per-event weighting for a given observer | S-1 addendum r0 | withdrawn by review (R1): the kernel record notions are counterfactual over a preparation set and do not fix events in one history |

### D. Simple-seed parity and revivals (medium)

| Result | Where | Layer |
|---|---|---|
| Parity support of the Chebyshev evolution on every properly 2-coloured graph, including even tori d = 2, 3; ring form | `born/born-graph-1059-20261206/lean/GraphParity.lean` `U_parity`; `born/born-parity-lean-1059-20261206/lean/Parity.lean` `u_parity` | kernel, local |
| Closed form of the second-order additive evolution in Chebyshev polynomials (x(t) = a·E_{t−1}(S)δ) | `ObsFoundRecord.lean` `leap_cheb` | kernel, local |
| Two-layer window obstruction: TV ≥ (q − 1)²/q² for parity-separated seeds | ASSESS §3 | paper, hand-checked in review |
| d = 1 excited sector constant; q = 2, d = 3 density → 0 | ASSESS §3 | paper |
| Revivals at t = p^k (value a·c^k) | REPORT-r3:292–317 via ASSESS | paper, source unreviewed |

### Other rows of the owner's table, checked

- **Additive complementarity.** Its quantitative core, Theorem G (g_Z + g_X ≤ 1 under (H1)–(H4);
  #914 c.7600653718), is an advisory analysis. Only its step 3 is kernel (`OICopy1.pairing_of_mem_sup`,
  cited, not re-checked there). Steps 1, 2, 4 and 5 are paper with exact computations. The r4 result
  (#914 c.7617459502) is paper ([W]) over it. So this row is not "existing Lean results" for its
  central bound.
- **Commuting-information counterexample, Bell robustness.** Kernel, but local builds not in CI
  (PREP-REACH records "local build, not in CI").

## 2. Formalization plan (prioritized; nothing authorized)

Each unit states its Lean proposition in advance. Kernel results certify the stated implication
only; every physical hypothesis stays named and unjustified by the proof.

**L1 (high). Spatial sampling inherits the law-level theorems.** New file importing `ReadinessBudget`.
- `empirical_push`: on sites ι = a finite additive group, for a bijection Φ of configurations that
  commutes with every translation, the empirical law over translates satisfies μ_{Φx} = push Φ μ_x.
- `empirical_relEnt_const`: D(μ_{Φ^t x}‖u) = D(μ_x‖u) for all t (from `relEnt_evolve_unif`).
- `empirical_cone_budget`: the window law of μ_{Φ^t x} on R has departure ≤ the window law of μ_x on
  `ball G R t` (from `coneMap_glob`, `cone_budget`).
- Content: one configuration, sampled uniformly over positions, obeys every conservation and
  concentration bound proved for ensembles; spatial sampling creates no departure. Scope: the
  uniform weighting over translates is a hypothesis of the statement, not derived (review R2).
- Controls: a non-equivariant bijection where `empirical_push` fails (countercontrol); the
  identity map (trivial instance).

**L2 (high). RC-REC in the kernel.** New file importing `PostQMS2`.
- `b1_records_omega`: for each of the five non-wing neighbours n of P,
  `(updT hB1 (x0 (hv ω)) n).2 = if ω = 0 then 0 else 2`; (8,1,0) is one of them.
- `b1_sig_formula`: for every law ν on `Fin 2` (the setting-independent conditional law of ω in a
  record cell), B's b = 1 marginal moves with a by ν 0 − ν 1 (from `admixture_sig`, `b1_table`).
- `b1_cell_exposure`: in each cell of the (8,1,0) record at t = 1 the signal is ±1.
- Scope: conditional on (xiv) and on H-REC-R or the complete-record criterion; arrangement-relative.
- Control: A's readout table gives zero signal in every cell (`b1_ns`-consistent).

**L3 (medium). Parity obstruction corollary.** New file importing `GraphParity` and `leap_cheb`.
- `parity_seed_support`: on a properly 2-coloured graph, a seed with its two layers on opposite
  classes keeps one entry of every site's pair zero at every t.
- `parity_window_tv`: every empirical law of such pairs gives weight 0 to the (q − 1)² pairs with
  both entries nonzero, so its TV distance from uniform on (ℤ/q)² is ≥ (q − 1)²/q².
- Scope: site-resolution two-layer windows only; says nothing about the excited sector or coarser
  maps (ASSESS §3).

**Candidates held for an owner ruling (not proposed for execution now).**
- **C1. Theorem G** (additive gain bound, non-adaptive core first). Consequential and reused, but
  belongs to the concluded additive investigation. Formalizing it verifies rather than reopens it;
  the standing instruction is the owner's to interpret.
- **C2. Cold-block formation time.** Needs a ball-cardinality lemma for the ring coupling graph;
  moderate infrastructure for a bound whose attainability is not shown.
- **C3. Revivals.** Needs Chebyshev identities in characteristic p; source unreviewed; resource
  status open. Low consequence.

**Not formalized:** per-event weighting and reference-class questions (interpretive, and R1 shows
the definitions are not fixed); H-REC-R, (xiv), ledger (iv) (physical premises); the Kac restriction
and dwell/copier examples (incidental); infinite-volume entropy density (heavy infrastructure,
standard result).

## 3. Execution form (for approval)

- One research branch and one guiding draft PR (§A.43), three Lean files plus `RESULT.md` under one
  new programme directory, each with recipe and expected `#print axioms` output (§A.42 item 1).
- Local `lake env lean` builds as in RB and MEAS-MOVE; no new workflow, no `OIBridge` or census
  change.
- One independent non-author review of the Lean statements before building, and one of the result.
- No merge, no manuscript change, no premise adopted. Order: L1, L2, L3; stop on any statement that
  fails as written, and report it.

## 4. Method from here

- Every plan for a substantive mathematical investigation names its intended Lean proposition(s),
  or gives one line saying why Lean does not apply (§A.47 item 5).
- Every result is reported in four separate columns: kernel-checked; independently reviewed;
  paper-proved; unresolved.
- Every result also states the hypotheses that kernel certification does not justify physically.
