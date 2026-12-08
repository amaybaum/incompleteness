# Unit plan REV-III: formal reassessment of posit (iii) (#1741)

Planning only. Owner direction (`amaybaum`, 2026-12-07, #914 comment 7479733543): "I recommend preparing a formal reassessment of posit (iii), with retirement or weakening as possible outcomes. There is now enough mathematical evidence to justify that reassessment. It should determine which established results would retain reversibility as a local theorem hypothesis, rather than as a general commitment. This does not yet authorize retirement."

Base: `origin/main` at `2f8544bbd283031068d58b85402967915ad7ea9e`; predecessor records REV-FR `6944afc7`, REV-MIN `98fe7c7e`, REV-OBS `cc82efdc`, REV-RED `2ac7986f`.

## 1. Goal link (§A.47)

Serves #1741 (foundational, provisional tier) and §A.29's rule that a posit is kept only where observation forces it or a stated result needs it. Decides which recommendation §6's rule returns for item (iii); changes no ledger item.

## 2. Authority and outcome type

The unit produces a recommendation only. Any change to item (iii), or to item (iv), whose measure selection is stated on the bijective carrier, is a separate owner decision under §A.50 items 2 and 6, with its own propagation unit (§A.25). As it could change the posit ledger, freezing, executing and any trial need owner approval each time (§A.50 items 2 and 5). No manuscript, `OIBridge`, registry or `AGENTS.md` change.

## 3. Object

Item (iii) of Main §4.5 (record preservation plus eventual-image restriction, with one empirical input; or (REV) as postulate). Physical property: no two substratum states share a successor.

## 4. Dependency census (method fixed in advance)

**C1. Kernel.** A Lean metaprogram (`lean/Census.lean`) enumerates every declaration of `OIBridge` and the predecessor modules and records:
- *typed*: the statement contains, in hypothesis or conclusion position (recorded as a polarity column), an `Equiv.Perm _` or `α ≃ α` on any type, a field of such type in a structure, or a `Function.Bijective`/`Injective`/`Surjective` predicate on any endomap `α → α`; each hit is adjudicated by hand as substratum update (including an update composed with an intervention, as in `CombRealization.orbit_cancel`) or not, with the reason recorded. A conclusion-position hit (a constructed bijective realization) is classed *constructs*, not eliminable;
- *uses*: the proof term's constant set contains an inverse-dependent constant (`Equiv.symm`, `.injective`, `.surjective`, `.bijective`, `Equiv.sum_comp`, `Equiv.Perm` group operations and their simp lemmas; list frozen with the plan);
- transitive closure of *uses*, restricted to declarations cited by the registry or the manuscripts.

The predecessor modules are standalone record files; the census and `RevIII.lean` build them with `OIBridge` on one stated search path (`LEAN_PATH` recorded in `CENSUS.md`), and the census reports their declarations separately from `OIBridge`'s.

Each typed declaration not classed *constructs* is **eliminable** (no transitive use; re-typed proofs only as K5 states), **local** (uses, and a menu condition or a stated local hypothesis suffices, by kernel proof), or **global** (uses, and a kernel or exact countermodel shows that no menu condition weaker than bijectivity suffices). Menu: G ⇒ W2s ⇒ FI∞, W4 (REV-MIN's order), plus NR, IP, IL and §5's conditions.

**C2. Manuscript trace.** Every result Main §1.2's Remark lists as using the finite representative, every ledger row citing (iii) or Lemma 3, and every passage restating them (grep: *bijecti*, *injectiv*, *reversib*, *invertib*, *permutation*, *eventual image*, *finite order*, *recurrence time*, *Koopman*, *doubly stochastic*, *counting measure*, *counting law*, *unitar*, *information-conservation*, *Liouville*, *measure-preserving*, *(REV)*, *(NR)*, *(IP)*, *(IL)*, *Lemma 3*, across `papers/`, `book/ch*.md` and `book/The-Incompleteness-of-Observation-FULL.md`), traced to its proof site and classed as in C1, taking its weakest link (§A.19). Each row gives proof site, support layer and class. Item (iv) and its kernel (`CanonicalMeasure`) are census rows in their own right.

**Pre-scan (exploratory; re-derived by C1).** No `OIBridge` signature takes `Function.Bijective` of a substratum update as a hypothesis; `SubstratumInterfaceAudit`'s `A2` is only discharged (`a2_every_substratum`). Injectivity is taken as a hypothesis on an update in `CombRealization.orbit_cancel` and in `CanonicalMeasure.injective_imp_bijective` (Lemma 3's structural prong), where the update is an `Equiv.Perm S` on a generic finite `S`. Otherwise bijectivity enters by typing: by a signature regex (counts depend on it), 118 theorem signatures in 18 files mention one of the four bijective carriers `RootedRealization`, `Realization`, `RevReal`, `ReversibleDynamics`. Under item (xiii) the update is a bijection by construction (`ruleDynamics`), so within (xiii)'s scope bijectivity follows from the posited second-order form (`a2_every_substratum`); retiring (iii) while keeping (xiii) relocates the commitment for that model rather than removing it, and the census records that row as such. REV-MIN's classes are reused.

## 5. Lean targets (§A.47 item 5)

Module `lean/RevIII.lean`; a witness per direction for each equivalence (§A.34). Priority order:

*Literature (Step 4).* On the infinite lattice a cellular automaton preserves the uniform Bernoulli measure iff it is surjective (Hedlund), and on `ℤ^d` surjectivity is equivalent to pre-injectivity (Moore–Myhill); on a finite carrier both coincide with G. Under Main's finite-representative scope this candidate is excluded, stated as excluded, not as refuted.

- **K0 (the input the rule reads).** For each Layer-0 control and each `Nat` result (§6) that the census marks *uses*, prove or refute sufficiency of W2s and of FI∞ ∧ W4, with a countermodel for each refutation.
- **K1 (eventual image).** For finite `f : X → X`, every invariant probability is supported on `E = ⋂ f^n(X)`; the maximal-entropy one is uniform on `E`.
- **K2 (eventual return; settled).** Every finite map satisfies `f^{n+L} = f^n` for all `n ≥ N_f`, so eventual return cannot replace W4 in T-B: REV-MIN's M3 (`tb_return_countermodel`) is the countermodel. Cited, not re-proved.
- **K3 (doubly stochastic marginal, §3.2).** The visible marginal is the one-step kernel `P_k(v→v')` of the joint law `ν_k = f_*^k(unif_V ⊗ μ_H)` at each step `k`; K3 proves: `P_k` is doubly stochastic for every `k` iff `ν_k` has uniform visible marginal for every `k` (both directions), and records that one-step double stochasticity under the fixed prior `μ_H` does not imply it (countermodel `f(v,h) = (h, a)` on `{0,1}×{a,b}`, uniform `μ_H`: step-2 visible marginal `δ_0`); sharpness also on a non-injective map with doubly stochastic marginals (REV-OBS's six-state map, passive).
- **K4 (the (xiii) discharge).** Cited: `a2_every_substratum`, `ruleDynamics`.
- **K5 (eliminable confirmations).** Re-typed proofs only for the Layer-0 controls classed eliminable; other eliminable rows stay at C1's mechanical classification, so labelled.
- **K6 (stretch).** Sufficiency of tree-stationarity (REV-RED L4) for the §3.2 marginal and the rooted period.

Existing countermodels (REV-FR, REV-MIN, REV-OBS, REV-RED) are reused where they apply. A replacement condition's standing is stated at §A.29's three levels.

## 6. Decision rule (preregistered)

**Layer-0 controls (preserved by any non-keep outcome).** S ⇔ D ⇔ Q_fb and the characterization theorem of Main §3.4; the stochastic-inverse and readback lemmas of §2.3; recurrence-scale P-indivisibility and the CP-indivisibility theorem of §3.2; the doubly stochastic marginal of §3.2; the measure selection of Lemma 3; the cone of §3.3; §4.6; the continuous path of §3.2/§3.4; REV-FR FR-1–FR-3, REV-MIN's verdicts, REV-OBS's necessity and separations, REV-RED L1–L4. "Preserved" means each holds with its conclusion unchanged and with at most an added local hypothesis strictly weaker than G drawn from {W2s, FI∞ ∧ W4, NR, IP, IL, the conditions of §5}; a control that holds only with G added is classed global, and is preserved only as a conditional theorem carrying G locally, outside `Nat`.

**"Most basic" (fixed now).** Global commitments are ranked on the chain G ⇒ W2s ⇒ FI∞ ∧ W4 ⇒ none (total by REV-MIN O1/O3); the most basic admissible one is the weakest the rule below returns. NR, IP, IL and the §5 conditions enter only as local hypotheses, not as global candidates.

**Rule.** `Glob` (results classed global) is reported as the list of results that keep G as a local hypothesis. Let `Nat` the results that are claims about the actual substratum rather than conditional theorems (fixed now: Main §4.5's falsifiability statement, the physical identification of §3.4's characterization theorem, and item (iv) applied to nature), and `Obs` REV-OBS/REV-RED's verdict on what observation forces (currently FI∞ ∧ W4, not G). For each result in `Nat ∪ controls`, let `need(r)` be the weakest condition in the chain G ⇒ W2s ⇒ FI∞ ∧ W4 ⇒ none proved sufficient for it, with a kernel or exact countermodel for the next weaker one.
- **Keep** iff some `r ∈ Nat` has `need(r) = G`, or a new proof shows observation forces G.
- Otherwise **weaken to X** iff X = the strongest `need(r)` over `r ∈ Nat` is W2s or FI∞ ∧ W4, and the Layer-0 test passes; every control with a stronger need carries it as a local hypothesis.
- Otherwise **retire with local hypotheses** iff every `r ∈ Nat` has `need(r) = none`, and the Layer-0 test passes; every control carries its own `need` (G included) as a local hypothesis.
- Otherwise **undecided**, with the blocking census rows named.

**Layer-0 test (§A.29).** A non-keep outcome must (a) preserve the controls above; (b) state at least one observable difference between G and the proposed outcome, fixed now as the sole candidate: a hidden merge is invisible to passive statistics and visible under intervened step orders (REV-OBS), stated as a finite intervention protocol whose outcome differs under G; no candidate is added after freeze. A consequence that asserts no observable difference does not satisfy (b); (c) name X from the frozen menu, not one fitted to the census. Failure returns undecided, not keep.

Verdict text is generated from measured outputs over green controls; favourable readings get maximum skepticism (§A.31).

## 7. Controls

- Specialization: each new theorem reduces in one line to its bijective statement.
- Census self-test: a planted typed-but-unused lemma is classed eliminable, a planted `Equiv.symm` user as using, and REV-MIN's T-A/T-B/C5 classes are reproduced.
- Exact enumeration (`comp/rev3_enum.py`, independent of the kernel, `|V| = 2`, `|H| ≤ 3`): K3's equivalence and its countermodel on every member; REV-OBS's 642/1,482/104 tally replays.

## 8. Record and branch

Record `verification/programmes/oi-qm/reversibility/rev-iii-1741-20261207/` (`PLAN.md`, `RESULT.md`, `CENSUS.md`, `lean/`, `comp/`) on branch `research/rev-iii-1741-20261207` cut from REV-RED's head `2ac7986f` (which contains `origin/main` at `2f8544bb`), no merge; the census reads the `origin/main` tree. §A.42 item 8: REV-FR, REV-MIN, REV-OBS and REV-RED are support off `main`; this record lands no earlier than all four. A retire or weaken recommendation also needs the local-hypothesis theorems Main would cite on `main`, supported within Main.

## 9. Stops and resources

Stop at once on: more than about 1,500 new Lean lines; any `sorry`, `admit`, `native_decide` or `axiom` declaration, or any `#print axioms` line outside `propext`, `Classical.choice`, `Quot.sound`; any failed control; a contradicted predecessor verdict or Main statement; a step outside the approval; §A.40's disk thresholds. One writer, one independent non-author reviewer; no dispatch.
