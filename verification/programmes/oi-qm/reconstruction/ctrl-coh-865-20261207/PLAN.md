# CTRL-COH: physically available coherent transformations (plan)

**Changes since the posted plan (targeted review covers these only).**
- Standing, Accountable Issue, Goal link: host #865; related #1236, #1509; execution starts on #865 after the targeted-review fixes, per #914 c.7483830948.
- §1.2 (rewritten): exact versus approximate continuity, with the fixed window relation (a) and the common operational distance d₀ (b).
- §1.3 (changed): BORN-NAT relation, stated without dependence.
- §2 (reordered): new main targets E1–E3 on physically emergent continuity (E1 the transport-polytope theorem with metrics d₀, d_pt, d_fine; E2 the polytope finiteness theorem, which makes the reversible approximate label unreachable under H-res). The elementary rotation result is cited as L-rot. Countermodel (e) moved into E1.
- §1.2(b) H-res: support levels, dependants, unit-local status and a preregistered challenge. §3.2 (new): the refining-window computation, bounded for q = 3. §4 D5 (new): d₀ implementation control.
- §5 (changed): two verdict axes; APPROX-CONTINUOUS (stochastic) and APPROX-OBSTRUCTED. §7: Lean ordering within the cap.
- §6: paths with #865. §10 (new): interpretation. §A.42 item 8 table: new rows.

**Standing.** Plan revised under #914 comment 7483809737, with its changed sections independently reviewed; nothing executed. Authority: owner direction, `amaybaum`, 2026-12-07T13:13:28Z, #914 comment 7483140555, item 4: "Continuous controllability: Investigate physically available coherent transformations." Owner direction at #914 comment 7483830948 (`amaybaum`, 2026-12-07T13:39:58Z): "#865 — Physical source of the operational drive. This is the appropriate accountable Issue for CTRL-COH. I recommend starting the approved execution there, with cross-references to #1236 and #1509." As recorded with that direction, execution starts on #865 (branch `research/ctrl-coh-865-20261207`) once the targeted review's fixes are applied and the final plan text is posted on #865. The designated writer (§A.45 rule 3) is the WP-2 writer (coordinating session) for amaybaum, executing through one execution agent; the designation is recorded on #865 before the first push.

**Accountable Issue.** #865 (physical source of the operational drive), per #914 comment 7483809737. Related research: #1236 (TUNE-1), #1509 (OPRES).

**Goal link (§A.47).** #914 → #865: decides whether finite sequences of native updates, interventions and readouts generate, exactly or at finite observational precision, a continuous group of reversible effective transformations for an embedded observer, and which resource is necessary. It does not decide whether quantum mechanics emerges.

## 0. Prior work (§A.19)

- Main §3.2: permutation unitarity; the continuous path `driveQ_isContinuousPath`, `driveQ_one_eq_heisQ` (`SecondOrderDrive.lean`), with no group law and not an available family. REV-III lists it among its Layer-0 controls.
- GR substratum-source and layer-flow forms: current substratum + continuous off-diagonal controllability ⟺ exact finite endomorphic operational QM. The resource is not supplied by the substratum class (`substratumGen_not_control`, `monomialSource_not_control`, `substratumTheory_not_layerFlowExecutable`, `permClass_onesFixing`).
- Sufficiency: `denseUnitaryControl_of_fixedGate`, `krausDense_of_fixedGate`, `universalReachability_of_lieRank_unconditional`, `controlLie_trivial`, `dense_angles` (`DiscreteCompletion.lean`: ℤβ + 2πℤ dense for irrational β/π).
- Real pair-flow audit (`audits/foundations/real-pair-flow-audit.md`, `RealPairFlow.lean`): a nontrivial continuous orthogonal action on one pair is a rotation family; no corpus source is found. CTRL-COH asks the representation-free form of that question.
- `ControlledQuotient.ctrlPerm`: on a finite carrier, menu actions descend to permutations of the controlled quotient.
- OPRES Theorem C (#1509): in the Born-form representation, a non-monomial transformation needs a coherence creator and a coherence detector. CTRL-COH does not assume that representation.
- Classical rigidity: `isPermMatrix_of_stochastic_inverse` (`EquivalenceChain.lean`).
- Paper: MECH-2 DESIGN §6.4 (finite frame and H-LIFT ⇒ finite group); operational-quotient-v3 (24 Clifford actions); coherent-continuum source audit ("no current source").
- Known mathematics, cited and not a target: finite rotation groups of growing order approximate SO(2); permutations of refining grids approximate isometries in a spatial (Wasserstein-type) metric.

**Open.** No record checked treats an infinite hidden carrier with a representation-free K, nor native refining windows under a fixed coarse-graining.

## 1. Physical-first statement

### 1.1 Operations and coherent transformations

The observer holds finitely many record cells. Available operations are finite words in the native update φ on V × H (H possibly infinite), local interventions from a stated class, and readouts that write a record. Preparations are finite procedures from that class, with no single-site restriction. The effective description is the operational quotient K: outcome-probability vectors of finitely many record tests over the admitted preparations, a finite-dimensional compact convex set; no Hilbert space is assumed. A word induces an effective map on K only when its output probabilities depend on the K-point alone (checked).

A *coherent transformation* is an affine bijection of K whose inverse is realized or is a limit of realized maps. The term names reversibility on K only. Every K here is a linear image of classical measures on V × H, so an infinite G does not by itself indicate non-classical structure. *Continuous controllability* means that the identity is not isolated in the closure of the generated group G. The *response set* E is the set of test-probability vectors of single hidden microstates.

### 1.2 Exact versus approximate continuity (rewritten)

Owner direction (#914 comment 7483395021): "A discrete substratum need not possess a literally continuous microscopic transformation group to support effectively continuous observable dynamics." Owner direction (#914 comment 7483809737): the question is "whether ordinary physical dynamics generates such a sequence of transformations naturally at the operational level", and "the approximation could arise merely from choosing a convenient mathematical embedding."

**(a) Window relation, fixed in advance.** Physically, a finer observer resolves more cells and can forget the extra detail by its own readout. Window n has fine cells X_n. A refinement map r_n: X_{n+1} → X_n, given by the observer's coarse-graining of its readout (merging adjacent cells), is fixed before any dynamics is examined. The coarse map is c_n = c₀ ∘ r₀ ∘ … ∘ r_{n−1} onto the fixed coarse cells Y₀. Two coarse-grainings are fixed now and reported separately:
- block occupation: the block contains a nonzero cell;
- block sum mod q.

Window n is the native rule on a ring with m_n substratum sites per coarse cell, with the native time step fixed. The sequence is a ratio of observer scale to lattice scale, not one system refined. No other identification between windows is admitted. A relation defined by reference to the maps being compared is classed as *embedded* and is excluded by this definition.

**(b) Common operational distance.** Physically, two operations are ε-indistinguishable to an observer at coarse resolution when, for every preparation it can make at that resolution and every coarse test, the outcome probabilities differ by less than ε. This unit's own hypothesis H-res (introduced and challenged, §A.29): the observer's coarse preparations are the laws of maximal entropy given a coarse constraint, i.e. mixtures of uniform laws on the fibres c_n⁻¹(y). H-res is a unit-local hypothesis. It is not a premise of the framework and does not enter the posit ledger of `papers/Main.md`. Physical property: the observer cannot steer the fine state within a coarse cell, and maximal entropy is one representation of that. Support: mathematical (consistent; gives E1's convergence and K₀ = Δ(Y₀)); physical (motivated only; "cannot steer" does not imply "uniform"); empirical (none). Results that depend on it: E1's coarse-image and convergence statements, E2(ii), E3, §3.2, the APPROX labels and §10. Each verdict that uses it says "under H-res". Challenge, preregistered: §3.2 also reports δ_m and the composition defect under the §3.1 Bernoulli priors conditioned on each fibre. Any change of approximate verdict between these classes is reported as H-res-dependent. With these, d₀(g, h) = max over coarse preparations p and coarse tests t of |Pr(t | g p) − Pr(t | h p)|. One coarse operation M_n(w) is: prepare coarsely, apply word w, read coarsely. The fine-record total-variation distance d_fine, which admits point-mass preparations, is reported beside d₀ and is not the comparison metric.

**Definitions, fixed now.**
- *Exact continuity:* continuous controllability on one fixed K.
- *Approximate continuity:* there is a compact connected family C of affine maps of K₀ of positive dimension such that, for every ε > 0, there is N with, for all n ≥ N:
  - the coarse operations M_n of window n are ε-dense in C and lie within the ε-neighbourhood of C in d₀;
  - if C is a group (*reversible*), coarse operations of composed words also lie within ε of the corresponding compositions in C.

  Otherwise C is a non-invertible continuous family (*stochastic*), and the composition defect is reported, not required to vanish. The substratum stays discrete; no limit object is assumed to be realized.
- *Weak form:* the minimal displacement δ_n = min{d₀(M_n(w), id) : M_n(w) ≠ id} tends to 0.

### 1.3 Relation to BORN-NAT (changed)

Owner direction (#914 comment 7483395021): the two units "may address two aspects of the same underlying physical mechanism"; and (c.7483809737) the connection is retained "without making either investigation dependent on the other". The shared object is the effective action of available operations on K, specifically its part outside the permutation maps of the record basis. A non-permutation action is necessary for a positive result in either unit and sufficient for neither. Joint outcomes:
- both negative: a common obstruction in the native class;
- mixing without continuity: non-permutation actions at discrete angles only;
- continuity without mixing: the classical shift of E1 (a stochastic, non-invertible family; `stochastic`, not `mixing`, in BORN-NAT's labels). Countermodel (d) is continuous and mixing, with a classical realization;
- both positive: a candidate common mechanism, still subject to the classical-realization caveat.

The units share no assumptions. H-res is stated here independently, and neither result is a premise of the other.

## 2. Targets, in priority order (Lean-first; reuse the kernel)

**Physically emergent continuity (main).**
- **E1, metric dependence of the permutation obstruction (Lean, §A.34 per direction).** Setting: finite X_n with the fixed refinement and coarse maps of §1.2(a), fibres F_y = c_n⁻¹(y). For a preparation class P, d_P(g, h) = max over p ∈ P and coarse tests t of |Pr(t | g p) − Pr(t | h p)|; d₀ = d_P for the H-res class, and d_pt = d_P for point masses on X_n.
  - *Coarse image (general, main):* under H-res the coarse operation of σ ∈ Perm(X_n) is A_σ[y′, y] = |σ(F_y) ∩ F_{y′}| / |F_y|, and d₀(σ, τ) = max_y ½‖A_σ[·, y] − A_τ[·, y]‖₁. Forward direction (required): every A_σ is a lattice point of the transport polytope with marginals (|F_y|). Converse (optional): every such lattice point is some A_σ. Consequence: as min_y |F_y| → ∞, permutation coarse operations are d₀-dense in that polytope.
  - *Separation:* d_pt(σ, id) ∈ {0, 1}, with 0 exactly when c_n ∘ σ = c_n. Separately, d_fine(σ, id) = 1 for every σ ≠ id. No permutation family is approximately continuous in d_pt or d_fine. This absorbs countermodel (e).
  - *Convergence witness (one-excitation sector, where both coarse-grainings are the block index):* on ℤ/(L₀m) with blocks of m cells, A_{shift^k} = T_{k/m} for k ≤ m, where T_s = (1−s)I + sS, d₀(shift^k, id) = k/m, and the family converges in d₀ to {T_s : s ∈ [0, 1]}.
  - *Configuration counterpart (paper, with §3.2 values):* under block sum mod q, d₀(shift¹, id) = (q−1)/q for every m ≥ 2. The fine shift on configurations is not approximately continuous under (a), (b).
- **E2, reversibility of the limit (Lean).** (i) If K₀ is a polytope, every subgroup of Aff(K₀) under composition is finite: its identity e is idempotent, and it acts by affine bijections on the polytope e(K₀). (ii) Under H-res with coarse record tests, K₀ = Δ(Y₀) for every n, so every approximately continuous family is *stochastic* and APPROX-CONTINUOUS (reversible) is unreachable under §1.2. The simplex case reuses `isPermMatrix_of_stochastic_inverse`. Witness: for 0 < s < 1, T_s has no inverse among the affine maps of Δ(Y₀), and T_s ∘ T_t ≠ T_{s+t} for s, t > 0. A reversible approximately continuous family requires a coarse description whose K₀ has infinitely many extreme points, which H-res with finitely many fibres excludes.
- **E3, native realization (paper plus §3.2).** For native rules under the fixed relations (a), (b): does δ_n → 0, and what composition defect does the (necessarily stochastic, E2) limit carry? A proof for every n is required for a label. Finite windows give evidence only.

**Exact continuity on a fixed K.**
- **T2′, preparation-class characterization (main exact target).** For a preparation class P closed under the available operations, with finitely many tests, G is finite iff the subgroup of Aff(K) generated by the available maps is finite. Sufficient for finiteness: K is a polytope (finitely generated P, a finite carrier, or bounded words). One witness per direction, or the sufficient direction only.
- **T2, pointwise obstruction (lemma).** Suppose single-microstate preparations are admitted (K = conv E), maps are induced pointwise (T e(h) = e(σh)) and E is finite. Then G ↪ Perm(E) is finite. With cylinder tests E ⊆ {0,1}^k. The hypothesis that carries the result is the admission of single-microstate preparations, not the size of H.
- **T1, dichotomy.** In a compact Hausdorff group, a subgroup's closure has an isolated identity iff the subgroup is finite; one witness per direction. Aff(K) is compact for compact spanning K (stated lemma).
- **T3, which group.** In O(2), an infinite subgroup's closure contains SO(2), reusing `dense_angles`. The step from a compact group of affine maps of a 2-dimensional K into O(2) (invariant inner product) is stated, and is formalized or labelled as a paper step. Simplex: G ⊆ Perm via `isPermMatrix_of_stochastic_inverse` on the transposed barycentric matrix.
- **L-rot (known; cited, not formalized).** Rotations by multiples of 2π/m are (π/m)-dense in SO(2) (nearest multiple). `dense_angles` concerns irrational angles and is not used here.

**Sharpness countermodels.**
- (a) Infinite E: the rational 3-4-5 rotation has infinite order ((3+4i)^n ≡ 3+4i mod 5).
- (b) Square K: Aff = D₄; being non-classical is not sufficient.
- (c) A disc with finitely many rotation generators, each by an angle in πℚ: G is finite. The group of all πℚ rotations is infinite and dense, so finiteness of the generating set is needed.
- (d) Non-pointwise map with finite E (required): H = S¹, rotation by α with α/π irrational; preparations with density (1 + a cos θ + b sin θ)/2π, a² + b² ≤ 1; tests {cos θ > 0}, {sin θ > 0}. K is a disc, and the rotation acts with infinite order. The model is classical.
- (e) See E1, separation witness.

**Necessity statement.** Exact continuous controllability requires one of the following:
- an infinite E;
- E not affinely spanning K, or not contained in K;
- a map that is not induced pointwise.

It also requires K to have infinitely many extreme points. Reversible approximate continuity requires a non-simplex K₀ (E2).

## 3. Exact computation

**3.1 Fixed-K enumeration.** Every K in this search space is a polytope and every ring carrier is finite, so every G is finite (T2′). The computation decides no positive case. It counts which words induce well-defined maps, and which groups are permutations, finite non-permutations or non-invertible.

Search space, fixed now:
- q ∈ {2, 3};
- one-dimensional reversible radius-≤ 1 rules in block-permutation and second-order form;
- rings of length ≤ 8, and the line under Bernoulli priors with weights in {1/2, 1/3, 2/3};
- windows of 1–2 cells; cylinder tests in windows ≤ 3, deterministic or read through a native apparatus cell whose response is computed from the rule;
- rational cylinder preparations on windows ≤ 3; local permutation interventions; words of length ≤ 6.

Order is decided exactly on the homogeneous (dim K + 1) matrix. A bounded rational matrix has finite order iff its minimal polynomial is squarefree and a product of cyclotomic Φ_d with φ(d) ≤ dim K, equivalently iff it divides x^N − 1 for N = lcm{d : φ(d) ≤ dim K}. Infinite order is tested only on the operation-closed class of T2′ and countermodel (d), on paper or in Lean.

**3.2 Refining windows (new; finite evidence only).**
- Coarse ring length L₀ ∈ {2, 3}; refinement m ∈ {1, 2, 3, 4} fine cells per coarse cell, fine ring length ≤ 12 for q = 2 and ≤ 8 for q = 3 (at most 4096 and 6561 configurations).
- The same rules as §3.1, with both coarse-grainings of §1.2(a) and the H-res preparations.
- For each (rule, coarse-graining, m), in exact rationals:
  - the coarse operations of words of length ≤ 6;
  - δ_m in d₀;
  - the composition defect max d₀(M(w₁w₂), M(w₁)M(w₂));
  - whether each M is invertible on K₀;
  - d_fine for comparison.

The sequences are reported as measured, never extrapolated. Counts and values only; none are expected.

## 4. Import detector (controls)

- **D1, specification scan** of the rule, preparation class, prior and tests. A real parameter, trigonometric function, complex number, or orthogonal or unitary matrix classes the candidate as *imported*.
- **D2, planted positive and negative.**
  - (i) The S¹ class of (d), in the pipeline's input format, must be flagged by D1, and the order test must return infinite order for it on the paper/Lean path.
  - (ii) A finite-alphabet block-permutation rule with rational cylinder preparations must pass D1.
  - Both run before any classification.
- **D3, finite-carrier control.** Every ring case has finite order (`ControlledQuotient.ctrlPerm`); an infinite result is a failed control.
- **D4, classical control.** A simplex K gives permutations only.
- **D5, d₀ implementation control (one-excitation sector, fine ring lengths 4 and 8).** σ_m = b ∘ shift ∘ b⁻¹, with b the bit-reversal permutation, must give d₀(σ_m, id) = 1. The plain shift must give d₀(shift^k, id) = k/m exactly. At configuration level, under block sum mod q, the plain shift must give (q−1)/q for m ≥ 2 (E1). A relation relabelled by b is excluded by the definition in §1.2(a), not detected; D5 checks only that d₀ is computed correctly.

## 5. Decision rule (preregistered) and controls

**Controls.**
- C0: the Lean file builds.
- C1: no `sorry`, `admit` or `native_decide`.
- C2: axioms within {propext, Classical.choice, Quot.sound}.
- C3: a copy with one proof replaced by `sorry` turns C1 and C2 red.
- C4: D1–D5 are green.
- C5: an independent implementation replays the counts and the §3.2 values.

**Outcomes.** Verdict text is generated from the measurements, only over green controls.
Two verdict axes, each reported: *exact* ∈ {OBSTRUCTION, NATIVE-POSITIVE, INCONCLUSIVE}; *approximate* ∈ {APPROX-CONTINUOUS (stochastic), APPROX-OBSTRUCTED, INCONCLUSIVE}.

- **OBSTRUCTION:** T2 and T2′ (sufficient direction) hold in Lean, and the record states the necessary resource as T2′'s preparation-class condition. The enumeration is reported as counts over its stated space and is not cited as evidence outside it.
- **NATIVE-POSITIVE (exact):** a candidate that passes D1, with a preparation class derived from native operations and not chosen, induces a well-defined map of exact infinite order. The closure group is given via T3, or "open" beyond dimension 2, and the realization is stated as classical with restricted preparations unless shown otherwise.
- **APPROX-CONTINUOUS (stochastic), under H-res:** a native family under §1.2(a), (b) is proved approximately continuous for every n, while each window's set of operations stays finite. The reversible sub-label is unreachable by E2(ii) and is not a possible verdict.
- **APPROX-OBSTRUCTED, under H-res:** for a named native rule and each fixed coarse-graining, δ_n ≥ c > 0 is proved for every n.
- **INCONCLUSIVE:** otherwise, on that axis, naming the undecided cases. The §3.2 sequences alone reach neither APPROX label.

Owner direction (#914 comment 7483395021): "If the underlying physical conditions produce a different operational theory, that is itself a scientific finding." An outcome that yields a non-quantum operational theory is recorded as a finding on the same footing (§A.29). Examples: a continuous classical group as in (d), a stochastic continuous family as in E2, or a finite non-permutation group. No assumption is added to steer toward unitary structure. A favorable outcome gets a skeptical replay with the prior and tests varied (§A.31).

## 6. Record and branch

- **Record:** `verification/programmes/oi-qm/reconstruction/ctrl-coh-865-20261207/` (PLAN.md, RESULT.md, `lean/`, `comp/`). The unit sources an operational resource for the OI↔QM reconstruction, beside `opres-20261121` and the source audits (§A.36).
- **Branch:** `research/ctrl-coh-865-20261207` from origin/main `3bc7a92607d793196d4be94d2a38f09d34bff0d4`, present as origin/main in the inspected clone. The writer re-verifies the base before branching; a mismatch is a stop.
- **Guiding PR:** a draft PR after the first commit, linked to #865 (§A.43).

## 7. Hard stops

- The Lean file exceeds 800 lines; the unformalized targets are then named as gaps. Order within the cap: E1 coarse image (forward) and separation, E2(i)–(ii), T2, T2′ (sufficient direction); then T1 and T3. The O(2) step and the converse of E1 may stay paper steps.
- An axiom outside {propext, Classical.choice, Quot.sound}.
- Any `sorry`, `admit` or `native_decide`.
- Any failed control: the verdict is void and work halts.
- Free disk below 500 MB.
- A provenance anomaly (§A.26).

## 8. Resources

- Lean runs only as `flock <lock-dir>/lean.lock lake env lean <file>` in the shared prebuilt environment. No `lake build` of the library; no Mathlib download or update.
- Memory: one Lean process at a time; each computation is capped at 4 GB of address space, within the shared 15 GB.
- Disk: below 500 MB free, start no agent or build (hard stop); below 250 MB, suspend and preserve (§A.40).
- Budget: at most two sessions (one writer, one reviewer); at most 12 Lean check invocations per target; at most 2 CPU-hours of computation in total. Exceeding a limit stops the work and publishes the partial state.
- Computations run under nice, single-process, with per-case timeouts.

## 9. Governance

- Plan review: one targeted independent review of the sections marked at the top (owner, #914 c.7483809737).
- Result review: one independent non-author result review.
- No merge, no manuscript edit, no premise adoption or retirement (§A.50 items 1, 6).

**§A.42 item 8 table**

| Reference | Claim it is attached to | Class |
|---|---|---|
| #914 c.7483140555, c.7483395021, c.7483809737 | authority; continuity, BORN-NAT, hosting and emergence directions | provenance |
| #865, #1236, #1509 | accountable and related Issues | provenance |
| BORN-NAT plan (#1059, off `main`) | §1.3 only | provenance; never a premise |
| Kernel modules named in §0 (`main`) | prior-work boundary; E2 and T3 simplex (`isPermMatrix_of_stochastic_inverse`), T3 (`dense_angles`), D3 (`ControlledQuotient`) | support on `main` for the named uses; provenance otherwise |
| GR boxed characterization (`main`) | prior-work boundary | provenance |
| Real pair-flow audit; OPRES note (`main`) | novelty boundary | provenance |
| MECH-2 DESIGN §6.4 (`main`, paper) | novelty boundary of T2 | provenance (not a premise) |
| operational-quotient-v3; coherent-continuum source audit (`main`) | comparison; open routes | provenance |
| FINCAP-3 and REV-III branches (off `main`) | motivation only | provenance; never a premise |

Any reference that becomes support off `main` is a gap, closed before landing.

## 10. Interpretation (new)

Owner direction (#914 comment 7483809737) frames the reading of the outcomes: "whether continuity and coherence are properties of reality itself or properties of its accessible observational description." This is a question the outcomes bear on, not a premise. NATIVE-POSITIVE places exact continuity in the effective description of a discrete substratum with a native preparation class. APPROX-CONTINUOUS places continuity in the observer's finite precision under H-res. By E2(ii), that continuity is stochastic: under H-res, reversibility (and hence any coherence) does not survive coarse-graining at a fixed finite coarse resolution. APPROX-OBSTRUCTED locates where native dynamics fails to produce even stochastic continuity. E1 shows that the answer depends on the operational metric: point-mass preparations or coarse-resolution preparations. Quantum, classical and other operational structures are equally legitimate outcomes.
