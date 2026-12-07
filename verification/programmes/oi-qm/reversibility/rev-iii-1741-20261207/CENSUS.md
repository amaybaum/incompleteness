# REV-III census (plan §4)

**Standing.** Part of the research record of REV-III (#1741) on branch
`research/rev-iii-1741-20261207`, landed on `main` with the record; the independent non-author
review that the plan requires is `REVIEW.md`. The census reads the kernel at `origin/main`
`2f8544bbd283031068d58b85402967915ad7ea9e`.

## 1. Recipe and search path

The Lean environment is a Lake project pinned to Mathlib `v4.33.0` whose `OIBridge` sources are those of
`4a2c1d9bbffd72e13936fa194c1f607e90854a0e`. That commit is an ancestor of the base, and `git diff`
between the two over `verification/lean-mathlib/OIBridge` and `OIBridge.lean` is empty, so the
kernel read is the base's. The predecessor modules are compiled to `.olean` files in a temporary
directory `$OUT`, as in REV-OBS's recipe (in the order `ForwardRootedReturn`, `ForwardChannel`,
`ForwardOrder`, `InterventionNecessity`, `InterventionRealization`, `ReducedAgreement`), and the
search path is

```
LEAN_PATH=<lake env's LEAN_PATH>:$OUT
REV3_CITED=lean/cited.txt lake env sh -c "LEAN_PATH=\$LEAN_PATH:$OUT lean lean/Census.lean"
```

Outcome: exit status 0; output `lean/Census.out`, with the local worktree path prefix stripped from
two compiler-warning lines. SHA-256 before the redaction is
`fc62adeb971f2c3daec60df200313c25dcf27cfe0ee08610328fcb4954cee989`; after it,
`f89b761f7a986e0f7f62b54fbf6ac75ed7cbcfff6bb95145f80228e7e7edf19d`. Its last line is a time and memory
measurement, not compiler output, and is not part of the expected output. `lean/cited.txt` is the output of
`comp/cited_list.py` (669 identifiers).

## 2. C1 totals

| Measure | Count |
|-|-|
| Declarations in scope | 10,868 |
| `OIBridge` declarations | 10,497 |
| Predecessor declarations | 355 |
| `axiom` declarations | 0 |
| Carriers (structures and predicates with a bijective-type field or body) | 58 |
| Typed declarations | 2,181 (2,086 in `OIBridge`) |
| Typed, hits in hypotheses only | 724 |
| Typed, a hit in the conclusion (1,457, of which rows with hits in both positions were treated as hypothesis rows in §4) | 1,457 |
| Typed hypothesis-only rows whose proof uses an inverse-dependent constant (transitively) | 357 |
| Cited declarations whose proof uses one | 161 |

Self-test: `planted_typed_unused` is typed and not using, `planted_symm_user` typed and using,
`planted_untyped` not typed: pass.

## 3. Comparison with REV-MIN's classes

The comparison rule below was not written to a file before the census output was read. It is
recorded here after the run, in the form used then: T-A is reproduced if its two rows do not use;
T-B if its rows either do not use, carrying the return as an explicit hypothesis, or use and are
covered by REV-MIN's forward forms at W4 or W2s; C5 if its row uses.

| REV-MIN row | Census | REV-MIN class | Agreement |
|-|-|-|-|
| `unavoidable_hidden_predictive_memory` | typed, not using | G0 (T-A) | yes |
| `capacity_floor_of_fun` | typed, not using | G0 (T-A) | yes |
| `no_stochastic_divisor_of_return_nonperm` | typed, not using | W4 (explicit return hypothesis) | yes |
| `pIndivisible_of_return_nonperm` | typed, not using | W4 (explicit return hypothesis) | yes |
| `pIndivisible_at_order_of_nonperm` | typed, using (`orderOf`) | W4, return time in place of the order | yes (local) |
| `exists_positive_rooted_period` | typed, using | W2s | yes (local) |
| `EquivalenceChain.permMatrix_mem_unitaryGroup` | typed, using | G (C5) | yes (global) |

## 4. Adjudication of the cited rows

Hand adjudication was done only for the 35 cited declarations that are typed in hypothesis
position and use an inverse-dependent constant. It was made from each row's hit kinds and module,
not from a full reading of each proof. The other 2,146 typed rows keep the mechanical C1
classification: *constructs* (a conclusion hit), *eliminable* (no use), or *uses, not adjudicated*.
Fifteen further cited rows that use an inverse-dependent constant have conclusion-position hits only
and are classed *constructs* without adjudication; several are equivalences whose one direction
consumes a bijective carrier (`RootedClassification.finiteRootedRealizable_iff_pper`,
`Equivalence.finite_horizon_equivalence`).

| Rows | Hit | Adjudication | Class |
|-|-|-|-|
| `CanonicalMeasure.invariance_does_not_select` | `Perm`, `Invariant` | substratum update (Lemma 3) | local, none on the eventual-image representative (K1, `k1_eventual_image`) |
| `Equivalence.D_imp_Qfb` | `RevRealizable` | realization class (D) | local, none: the forward class has the same laws (`k0_fwd_equivalence`) |
| `EquivalenceChain.isDiag_Phi` | `Perm` | substratum update | none (REV-MIN `PhiF_isDiag`) |
| `EquivalenceChain.permMatrix_mem_unitaryGroup`, `DilationChoice.permMatrix_mem_unitaryGroup` | `Perm` | substratum update | global (C5; REV-MIN, REV-FR C3) |
| `RootedClassification.rootedMap_periodic`, `pper_of_finiteRootedRealizable` | `RootedRealization` | substratum update | local, W2s (REV-FR FR-1) |
| `QuasilocalAlgebra.heisQ_mul`, `heis_iterate_emb`, `norm_heisQ`; `QuasilocalCharacterization.canon_dyn`, `phaseQ_ne_heisQ`, `systemEquiv_dyn`; `SecondOrderDrive.heisQ_of_comp` | `ReversibleDynamics`, `OISystem` | the item (xiii) update | bijective by construction under (xiii) (K4, `a2_every_substratum`); retiring (iii) while keeping (xiii) moves the commitment to (xiii) and does not remove it |
| `LiftAudit.*` (5), `LiftSource.avail_one_not_layerFlowExecutable`, `LiftSource.reversibleExtension_conj_monomial`, `DerivedQ3.*` (4), `ExecSource.*` (2) | `Perm`, `LayerFlowExecutable`, `IsMonomial` | a permutation of an operator basis or layer, not the substratum update | outside item (iii) |
| `PhysicalC4Discharge.routed_forces_indivisible_somewhere`, `PhysicalC4StorageReadback.routedAtStorage_forces_indivisible_somewhere` | `RootedRealization` | substratum update | uses, not adjudicated |
| `Reciprocity.theorem_19`, `PairIdentification.twoBranch_of_signed_spectral_classification`, `ThermalOrientation.transported_gibbs`, `StructuralClosure.bijectiveOperator_conjTranspose`, `MinimalRepertoire.phaseFree_of_cyclic`, `LiftSource.correlationExtension_preservesDiag` | `Perm`, `EquivEndo`, `CyclicRichness` | not read | uses, not adjudicated |

## 5. C2 manuscript trace

**Main, load-bearing passages** (`papers/Main.md` at the base):

| Passage | Statement | Proof site | Support layer | Class |
|-|-|-|-|-|
| §4.5 Falsifiability | the hidden sector is "a deterministic bijection on a set" | the statement itself | none (a claim about nature) | G (the posit's own content) |
| §4.5 theorem-level falsifiability, §1.2 Remark | the physical identification of nature with the deterministic ontology; the law-level equivalence holds for every finite-horizon law | §3.4; `Equivalence.finite_horizon_equivalence` | kernel | none at law level (`k0_fwd_equivalence`) |
| §1.2 Lemma 3, ledger (iv) | the counting measure is selected as the maximal-entropy invariant law on the finite representative | `CanonicalMeasure`; K1 | kernel | none on the eventual-image representative; G for the counting measure on the whole carrier |
| §1.2 Remark, the two prongs | injectivity from record preservation and from the eventual image | prose; K1 | kernel for the eventual-image restriction (`evImg_bijOn`) | the record prong is (iii)'s empirical input, not traced further here |
| §2.3 recurrence theorem ("requires only bijective dynamics (Lemma 3)") | recurrence-scale P-indivisibility | `RootedRecurrenceBridge`; REV-MIN forward forms | kernel | FI∞ ∧ W4 (W4 at the return) |
| §3.2 reverse-direction Lemma and Remark | the doubly stochastic marginal under the uniform prior; (IP) on a measurable carrier | prose; K3 | kernel (finite) | G under the uniform full-support prior; local: uniform marginal at every step (K3) or (IP) |
| §3.2 channel and CP-indivisibility | CP-indivisibility of the hidden-prior channel family | REV-MIN `PhiF_cpIndivisible`; `k0_cp_indivisible` | kernel | FI∞ ∧ W4 as a channel family |
| §3.4 characterization theorem, (iii) | "marginalizing a deterministic bijection" | `Equivalence.S_imp_D` | kernel | constructs; the forward class has the same laws |
| §3.4 C1-witness theorem ("the common uniform prior makes `T` doubly stochastic") | first-step hidden influence | prose | paper | not traced |
| §4.5 ledger (xiii) | the second-order form | `ruleDynamics`, `a2_every_substratum` | kernel | constructs (bijective by construction) |

**Mechanical match counts** for the plan's term list (case-insensitive lines), by file:
`book/The-Incompleteness-of-Observation-FULL.md` 391, `papers/Main.md` 178, `papers/SM.md` 109,
`papers/Structure.md` 104, `papers/GR.md` 82, `papers/Substratum.md` 70, `book/ch01-observation.md`
44, `book/ch09-universality.md` 37, `papers/Methodology.md` 32, `book/ch02-substratum.md` 31,
`book/ch18-beyond.md` 29, `book/ch19-open-problems.md` 28, `papers/Introduction.md` 25,
`book/ch05-gauge-structure.md` 18, `book/ch03-structural-realism.md` 17,
`book/ch04-methodology.md` 17, `book/ch07-gravity.md` 16, `book/ch06-matter-content.md` 14,
`papers/Computation.md` 13, `book/ch14-quantum-computing.md` 13, `papers/Juno.md` 9,
`book/ch00-introduction.md` 8, `papers/Complexity.md` 7, `papers/Medicine.md` 5,
`book/ch08-juno.md` 4, `book/ch16-medicine.md` 3, three further chapters 2 each,
`book/ch15-quantum-engineering.md` 1. The hits outside Main are not traced to proof sites.
