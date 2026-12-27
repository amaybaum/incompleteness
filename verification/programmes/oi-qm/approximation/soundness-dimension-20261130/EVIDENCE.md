# OI-QM-APPROX-1: evidence review for the next unit (2026-11-30), revision 2

Evidence review written before any argument of the next #1216 unit. It records what `main` holds
toward Levels A and B, every open obligation recorded in the approximation records, their order by
logical dependence, the obligation chosen, and the novelty and literature searches. It contains no
derivation and no computation. Revision 2 applies the re-review of revision 1 (REVISE, minor);
revision 1 applied the independent plan review of r0 (verdict REVISE, R1–R9 and nits 1–7). The
item map is `RESPONSE.md`.

- **Accountable Issue:** #1216 (OI-QM-APPROX-1), programme #1169.
- **Authorization:** owner `amaybaum`, 2026-11-30, recorded at #1216 comment 7272838097 (posted
  2026-11-30T08:22:55Z): "Resume from the latest accepted results, including UN-1. Identify the
  earliest unresolved, scientifically meaningful obligation and investigate it through a bounded
  paper-only unit. The objective is to determine whether OI–QM equivalence can survive realistic
  finite precision, rather than requiring mathematically exact preparations, transformations and
  observations." The same record fixes the sequence: evidence review and plan, independent plan
  acceptance, argument, independent result review; merging needs a separate owner decision.
- **Pinned source:** `main` = `bfb66ac35435cb89bcb898167a103d3132d641a9` (2026-11-30 10:05:25
  +0200). "Main" = `papers/Main.md` at that commit; all `Main:line` citations are at that commit.
  "OB/" = `verification/lean-mathlib/OIBridge/`. Record paths are relative to
  `verification/programmes/oi-qm/approximation/`.
- **Labels.**
  - [K]: kernel-checked on `main`.
  - [P-main]: a paper derivation in `papers/Main.md`.
  - [P-rec]: a paper derivation in a preserved research record on `main` (units 1–3, the
    uniform-norm-control record "UNC", UN-1). Each is model-reviewed and recorded as partially
    verified in its `PRESERVATION.md`; none is independently verified (§A.46 items 1 and 8).
  - [O]: standard external mathematics, cited for the statement named only.
  - [A]: an unreviewed argument.
- **Inherited steps (§A.46 item 7).** Any result that uses an inherited [P-rec] step is
  conditional on that step. This covers the norm lemmas N1–N5 of unit 2, the theories T_dec and
  T_s, and Theorem 2's chain, including N2, which `unit2/PRESERVATION.md` §3 records as "checked by
  the first review by recall only".

***

## 1. What is established on `main`

### 1.1 Level A ("any specified finite quantum experiment's observable law is reproduced within ε")

Source of the classification: `unit1/APPROX-UNIT1.md` r4b §2 and `unit1/STATUS.md` ("Level A is
met in three forms, none OI-derived, within exact-ring arithmetic, and the finite-b realized-law
bound is open").

| Result | Source on `main` | Layer | Accuracy | Resources | Horizon |
| --- | --- | --- | --- | --- | --- |
| A1. Action-labelled comb with a product prior carrying the quantum conditionals | Main:492–:494 (theorem, proof), :530 (Extension, arbitrary kernels), :610 ("the intervention dilation also realizes the finite net exactly when given its real conditional probabilities as prior weights"); unit 1 §2.1, which cites the same passages at its earlier snapshot | [P-main]; passive half [K] `S_imp_D` | exact | hidden capacity exponential in K (unit 1 §2.1) | fixed K; one table per experiment |
| A2. Finite operational realization and gluing, ε-form | Main:576–:592 (theorem, clauses (1)–(5), Rounding Lemma, proof, single-dynamics Corollary) | [P-main] with exact-ring probe checks (unit 1 §2.1); no Lean module formalizes gluing or rounding | TV ≤ K(\|O_max\|−1)/G in exact-ring arithmetic; at finite b the realized-law bound is open (Main:578, clause (1)) | log₂\|C_H\| ≤ (K+1)log₂\|V_reach\| + K log₂ G (Main:586) | fixed K |
| A3. Uniform continuum realization, mutual ε-density | Main:606 (adaptive diamond telescoping), :608 (theorem), :612 (density Corollary) | [P-main]; floating-point instances only for checks 8–9 | TV ≤ Kδ + K(m−1)/G ≤ ε, δ = ε/(2K), with no dimension factor in the accuracy at fixed (d, m) | net size \|N\| ≤ exp(C m d⁴ log(1/δ)); O(m d⁴ log(2K/ε)) visible bits per step (Main:608) | fixed K |

Scope recorded by unit 1 §2.2: finite-dimensional systems, finitely many outcomes, horizon fixed in
advance; A1 is the "preloaded table" the #1216 body warns about; A2/A3 import the quantum
formalism (Main:590–:594) and are a comparison control, not an OI mechanism. Main:612 states that
the union of the classes over (d, m) "is a further limit, not taken here"; that concerns the union
of classes, while A3's accuracy bound is free of dimension and its resources grow with d. The
finite-b repair is #945's (F945-R: written proof note r1 independently reviewed, R1 met, #945
comment 6893781528; controls C1–C5 not run by owner decision, #945 comment 6894121076; no verdict).
This unit does not touch it.

### 1.2 Toward Level B ("one reusable mechanism and rule family approximates a whole specified class of experiments, including adaptive measurement and composition")

Unit 1 records Level B as not met as the accountable OI-derived target (B-1 to B-5, unit 1 §3.2).
The subsequent units study the stability of the exact characterization that Main states as the
compositional target, row D13 of unit 1: on a finite carrier, within complex matrix kinematics
taken as given, the operational theories whose available families are exactly the finite Kraus
instruments are those satisfying the five conditions (Main:574; [K] `exactAll_iff_physical_general`,
OB/GeneralCarrier.lean, with `physical_of_exactAll` and `exactAll_of_physical_general`);
Main:596–:600 restate it as OI⁺ ⇔ exact finite endomorphic operational QM ([K]
`carrier_general_oiPlus`). Every result below is [P-rec], with no computation and no Lean. All hold
inside the given complex matrix kinematics, at fixed (d, m, K), at one ancilla level n (carrier
dimension N = d·n) or a declared finite level set, with histories of horizon exactly K, and under
the metrics M_H (behaviour-set Hausdorff) and M_C (fixed family correspondence) of `unit2/PLAN.md`
§2. The last column states whether the result's constant depends on the carrier dimension, and
through which step.

| Result | Verbatim source | Statement and scope | Dependence on N |
| --- | --- | --- | --- |
| Q0, Proposition 1 | `unit2/REPORT-r3.md` §1 | δ-forms V_δ, L_δ, I_δ, U_δ, C_δ refer to no quantum instrument set; "the conjunction 'C_δ for every δ > 0' is strictly weaker than the exact conditions" (T_alg) | none (qualitative) |
| Theorem 2 (soundness from V ∧ I) | ibid. §3.1 | V_δ and I_δ on {n, N·n} with η := δ(N(m+1)+1) < 1 give, for every available F at level n with ≤ m outcomes, a quantum instrument F̃ with ‖F − F̃‖ ≤ ε_s := δ(4N(m+1)+3) | linear in N, constant and smallness condition: the hypothesis bounds the negativity of the normalized Choi state J/N (steps 1–2), and N2, ‖Φ‖_⋄ ≤ ‖J‖₁, is applied to the unnormalized Choi matrix (step 3) |
| Theorem 3 (coverage) | ibid. §3.2 | U_δ at L = n·2^k, I_δ, C_δ give ‖G − J‖ ≤ ε_c := (1+δ)^{3k+1} − 1 + δ ≤ (3k+2)δe^{(3k+1)δ} | logarithmic: k = ⌈log₂(mN²)⌉ from the size of the Kraus register in the dilation |
| Theorem 4 (Direction 1) | ibid. §3.3 | C_δ[max(m,2), Λ₁(n,m)], Λ₁(n,m) = {n, N·n, 2, n·2^k}: M_H ≤ M_C ≤ ½((1+ε₁)^K − 1), ε₁ = max(ε_s, ε_c) | through ε_s (linear) and ε_c (logarithmic); §3.4: "ε_s grows linearly in N(m+1) = d n(m+1), ε_c grows as log₂(m d² n²) δ" |
| Theorem 5, Lemma 6 | ibid. §4.1 | Direction 2 under M_H disproved: T_dec has M_H = 0 at every level, while I_δ fails for every δ < 1/2 | none |
| Lemma 7 (soundness from M_C) | ibid. §4.2 | m, K ≥ 2, M_C < ε ≤ 1/48 at a level: ‖F − c(F)‖ ≤ 160ε and ‖c′(J) − J‖ ≤ 184ε | **none**: the same constants at every level |
| Theorem 8 | ibid. §4.2 | M_C < ε ≤ 1/48 on Λ: V_κ, U_κ, I_{(N_Λ+1)κ}, C_{2κ}, L_{2κ}, κ = 184ε | only in the I-clause, through N3 (‖Φ‖_⋄ ≤ N‖Φ‖_{1→1}); the other clauses are dimension-free |
| Propositions 9, 11; Corollary 10 | ibid. §4.3–§5 | m, K ≥ 2 and the level-set condition are necessary; under M_C (m, K ≥ 2) the δ-relaxation characterizes the closure of the available sets | none in the statements; Corollary 10 applies Theorem 8 instance by instance |
| Theorems 3η, 4η | `unit3/REPORT-r3.md` §4 | Direction 1 survives relaxation of all six structure rules to accuracies η_r; "ε_s = δ(4N(m+1)+3) does not depend on η"; coverage gains terms in η_e(2), η_c(L), η_b(L) | as Theorems 2–4, plus the factor 2d in β = δ + 2d·η_e(2), through N3 (§4.5: "The dimension factor 2d comes from N3") |
| Lemma 7η, Corollary 7c, Theorem 8η | ibid. §5 | Converse verbatim where the padding-defect floor τ_min = 0 (160ε, 184ε); in general 88ε + 16μ, μ = 6ε + ω′(τ_min)g, under (Hg), which a crude validity bound V_{δ0} supplies (§5.2 condition (ii)); obstruction B4 for bounds uniform over class(η) at fixed η > 0 | Lemma 7η and Corollary 7c: no dimension constant (the level enters only through the theory's τ_min and g); Theorem 8η: N_Λ in the I-clause, through N3 |
| Theorem G, Lemma 7G, Corollary G1, Theorem U | `uniform-norm-control-20261126/REPORT-r4.md` §2–§3 | ‖Φ^{-1}∘F‖ ≤ C_G = 8(1+2ε)/(1−16ε); the converse's residual is φ = ‖c′(id) − id‖ | none: C_G, κ_snd, κ_cov are the same at every level |
| Theorem D, Corollary D1, Prop I | `un1-identity-partner-20261127/REPORT-r2.md` §1–§2 | In class(η) at small η the converse's residual is the large branch ‖c′(P)‖ ≥ ν_+ = (1/8 − 6ε)/(ω′C_G); bounded identity-partner norm forces φ → 0; the idle step is not a consequence of the six rules alone at levels | none: ν_+ contains no dimension constant |

**Not on `main` and not used as support:** PREP-MIN-ROB-1 (#1229), NATIVE-PRED-1 and
NATIVE-FACTOR-SRC-1 (#1222), INTERVENE-1 (#1230), the Bell-scope draft (#1231), F945-R (#945).
They are cited here as provenance only (§A.42 item 8).

**Summary of the standing.** At fixed (d, m, K) and fixed level, Direction 1 holds with explicit
bounds under approximate conditions and approximate structure rules. The converse under M_C holds
for exact rules, wherever τ_min = 0 and under (Hg), and is open only on UN-1's large branch.
Dimension constants enter the landed results at three places:
- Theorem 2 (and hence 3η/4η's soundness term): linear in N, through the normalization of the
  Choi state and N2;
- Theorem 3 (and 3η): logarithmic in N, through k = ⌈log₂(mN²)⌉;
- N3, the conversion between the induced trace norm and the diamond norm: Theorem 3η's factor 2d
  and the I-clause of Theorems 8 and 8η.

Lemma 7, Corollary 7c, Lemma 7η, Theorems G, 7G and U, and Theorem D carry no dimension constant.
So map-level soundness is dimension-free under the M_C hypothesis (Lemma 7: ‖F − c(F)‖ ≤ 160ε at
every level). Under V ∧ I, the hypothesis of Direction 1, the only bound on `main` is Theorem 2's,
linear in N, and whether a dimension-free bound holds there is open (O1).

***

## 2. Recorded open obligations

| ID | Obligation | Recorded at | Recorded status |
| --- | --- | --- | --- |
| #945 / O8 / D4 | Finite-b realized-law bound of Main's simulator; F945-R; complex-entry Rounding constant; #1307 initial-state rounding | #945; `unit1/STATUS.md` "Remaining obligations"; `unit2/REPORT-r3.md` §8 | owned by #945; blocked on owner question |
| D12 / O5 | Selection; whether any OI-derived theory satisfies C_δ for small δ | `unit1/APPROX-UNIT1.md` §7; `unit2/REPORT-r3.md` §8 | open; outside these units (#1169, #1211) |
| O6 / W3 | Derivation of the complex matrix kinematics (Main:574) | `unit2/REPORT-r3.md` §7–§8 | open; outside |
| NX-1 ⇒ FI-1 (general) | Proved at level one only | #1216 comment 6793397036; unit 1 D17 | open |
| D19, D22, D23, D24 | Discrete generation with adaptive error; native non-Clifford, repeated composition; composite rules; H-Bell | `unit1/APPROX-UNIT1.md` §7 | open; #1210, #1169 |
| OQ1–OQ5 | Owner questions on recipe evidence, routes, resource envelope | `unit1/APPROX-UNIT1.md` §10 | open questions to the owner |
| O1 | "Optimal dimension dependence of the soundness constant (upper N(m+1)δ, lower of order δ)" | `unit2/REPORT-r3.md` §8 and §3.5 item 3 | "open; not needed for any status above" |
| O4 | "A converse under M_C uniform in the level" | `unit2/REPORT-r3.md` §8, §4.5 | open |
| O7 | "Histories with preparations other than the inputs" | `unit2/REPORT-r3.md` §8 | open |
| O9 | Optimal constant in Lemma 7 | `unit2/REPORT-r3.md` §8 | open; not needed |
| Corollary 10 system case | Final-review finding 1, one sentence | `unit2/PRESERVATION.md` §3 | recorded, not applied |
| O2-a | Lemma 7η / Theorem 8η uniform over class(η) at fixed η > 0 | `unit3/REPORT-r3.md` §10 | open (reduced to UN-1, then UN1-a) |
| O2-b | Necessity of the factor 2d on η_e(2) in Theorem 4η | ibid. | open |
| O2-c | Whether an η_r can be removed under M_H | ibid. | open |
| O2-e | Lower bound on the η-dependence of Theorem 4η | ibid. | open |
| D1 (unit 3) | T_s verification | `unit3/PRESERVATION.md` §3, §7 | partially verified |
| UN-1 → UN1-a | Exclude the large branch ‖c′(P)‖ ≥ ν_+ or construct a D3 theory | `uniform-norm-control-20261126/REPORT-r4.md` §7; `un1-identity-partner-20261127/REPORT-r2.md` §6 | open |
| UN-2 = UN1-c | Idle step ⇒ φ_min small | same | open; candidate premise, not adopted |
| UN1-b | Idle step on the large branch | `un1-identity-partner-20261127/REPORT-r2.md` §6 | open |
| UN1-d | Constants of the K = 2 tail-effect route | ibid. | sketch only |
| UN-3 | CC-L theory | `uniform-norm-control-20261126/REPORT-r4.md` §7 | open |
| UN-4 | Theorem G at levels with an independently chosen gauge | ibid. | open |
| UN-5 | Optimal constants in Theorem G and Lemma 7G | ibid. | open; not needed |
| Coverage log factor | ε_c's k = ⌈log₂(mN²)⌉ | `unit2/REPORT-r3.md` §3.4 (stated, no node) | not given a node |
| Verification debt | Independent non-model review of every result above; re-derivation of inherited steps (including N2, recall-checked only); exact finite controls; Lean where applicable | each `PRESERVATION.md` §3; #1169 comment 7189139613 item 3 | open; remediation plans recorded |
| SYNTHESIS row | Reclassify SYNTHESIS-r3:734 | `unit1/STATUS.md`; draft PR #1311 | bookkeeping |

***

## 3. Order by logical dependence, and the obligation chosen

### 3.1 The dependency order

The owner's objective concerns the survival of the equivalence (row D13, Main:574, :596–:600)
under finite precision. On the records, its stability has this structure:

1. **Fixed size, Direction 1** (approximate conditions ⇒ approximately QM): proved, with exact and
   with approximate structure rules (Theorems 4, 4η).
2. **Fixed size, converse** (closeness of laws ⇒ approximate conditions, under M_C): proved for
   exact rules (Theorem 8), where τ_min = 0 (Corollary 7c), and under (Hg), which a crude validity
   bound V_{δ0} supplies (unit 3 §5.2). Open: UN1-a, the large branch, for theories with τ_min > 0
   and no a priori norm or validity bound. UN1-b, UN1-c, UN-3, UN-4 and the class-uniform form of
   O2-a depend on it.
3. **Size uniformity** (the same bounds with constants independent of the carrier dimension N and
   the level). Its Direction-1 half has two links on the Theorem-2/3 route: the soundness constant
   from V ∧ I (O1) and the coverage constant's log₂(mN²) factor. Its converse half is O4, whose
   only dimension constant is N3's in the I-clause; for exact rules its fixed-size prerequisite is
   settled (Theorem 8), for class(η) it waits on UN1-a.
4. **Preparations in the history class** (O7), **horizon** (K enters only through the hybrid bound
   N4), and **sharpness questions** (O2-b, O2-c, O2-e, O9, UN-5): none is a prerequisite of 1–3.
5. **OI sourcing and kinematics** (O5, O6, D12, NX-1 ⇒ FI-1, D19–D24): outside the stability
   question; owned by #1169, #1210, #1211.
6. **Simulator finite-b** (#945): bears on Main's Level-A simulator only (unit 1 §7, "Independence
   of #945"); owned by #945.

In this order the fixed-size converse (item 2) precedes size uniformity (item 3). The open nodes
with no open prerequisite and with dependents are UN1-a and O1: two roots, one on each chain. O1 is
therefore not the unique earliest obligation; it is a root with dependents, alongside UN1-a.

### 3.2 Choice: O1, soundness from V ∧ I uniformly in the carrier dimension

**Chosen obligation:** under V_δ and I_δ, is every available family within c(m)·δ of a quantum
instrument in the family induced trace norm, with c(m) independent of d and n, or does the distance
grow with N?

Reasons:
- **A root with dependents on the Direction-1 chain.** O1 has no open prerequisite. It is a link of
  the Theorem-2 route to a size-uniform Direction 1; a negative answer under V ∧ I alone would
  leave a size-uniform Direction 1 under the full conditions open, so the route, not Direction 1
  itself, depends on it.
- **Bearing on the objective.** The question is one of mathematical possibility: whether the
  δ-forms, as the corpus states them, control the distance to quantum instruments independently of
  size. The motivation is the owner's "realistic finite precision", read as a precision that does
  not shrink as the system grows; this unit does not establish anything about physical error
  models. The δ-forms put one δ on every available family at every carrier size, global operations
  included, which is not a per-operation local-gate error model.
- **Not bookkeeping.** Unit 2 recorded O1 as "not needed for any status above"; that is true of the
  fixed-(d, m, K) statuses unit 2 set. Unit 2 §1.1 states that "under another choice of norm the
  results below change only in their constants"; those constants depend on dimension (N3), so the
  choice of norm is an assumption-watch item for size uniformity. The plan therefore declares the
  norm of the conclusion and records the diamond-norm form as a separate node.
- **UN1-a, compared.** It has the same rank. The writer's judgement that its residual matters
  less for the objective is a physical-selection judgement, not a mathematical one: UN-1 §3 places
  the residual at available families of norm of order 1/τ_min, and unit 3 §5.2 shows the converse
  converges under a crude validity bound V_{δ0}. Assuming V_{δ0} in the converse presupposes part
  of what the converse derives (V_κ in Theorem 8), so that judgement does not settle UN1-a. UN1-a
  stays open and deferred, and is not narrowed here.
- **Why not O4.** O4 is related: its only dimension constant is N3's. It is recorded as a related
  node, not attempted.
- **Why not #945, O5, O6.** Owned elsewhere or outside the #1216 boundaries ("Do not duplicate
  #945's repair work"; O5/O6 are #1169/#1211).

**Owner confirmation.** The owner (`amaybaum`) confirmed O1 for SD-1, "as already authorized"
(2026-11-30, coordinating conversation; a GitHub record is cited when the record lands). UN1-a
stays open and deferred.

***

## 4. §A.19 internal novelty search

- **Time:** 2026-11-30, 08:31:04Z to 08:33:30Z.
- **Scope:** every tracked file at `main` `bfb66ac3` (`papers/`, `book/`, `verification/` including
  the Lean trees, tools, records), by `git grep -I -i`; plus the list of open pull requests and the
  remote branches whose names match approximation, uniform, norm or #1216.
- **Patterns:** "dimension-free", "dimension-independent", "independent of the dimension",
  "independent of N", "uniform in the level", "level-uniform", "uniform in N", "uniform in the
  carrier", "size-uniform", "uniform over levels", "N(m+1)", "Choi bound", "approximately
  completely positive", "near-CP", "ε-CP", "CP projection", "nearest CP", "distance to CP",
  "dimension dependence", "dimension factor"; and "union over (d, m)", "withSpectator" in papers.
- **Result.** The V ∧ I soundness dimension question appears only in unit 2 (`REPORT*.md` §3.5 item
  3, §8 O1; `PRESERVATION.md` §3), and the factor 2d in `unit3/REPORT*.md` §4.5 ("whether it is
  necessary is open"). O4 appears only in unit 2. "Dimension-free" hits concern unrelated results
  (native-gate ball NB-1, IdempotentTrace, SM lattice identities).
- **Soundness under the two hypotheses, kept apart.** Under M_C, a dimension-free map-level
  soundness bound is on `main`: Lemma 7 (‖F − c(F)‖ ≤ 160ε at every level), with Corollary 7c and
  Lemma 7η. Under V ∧ I, the only bound is Theorem 2's, linear in N; no file on `main` contains a
  dimension-free bound or a family showing growth with N under V ∧ I.
- **Branches and pull requests.** Draft PR #1636 (approximate LIFT, #914, a different question) is
  the only open approximation-named work; no open branch or pull request works on O1 or O4.
- **Conclusion.** The novelty of the unit's question is narrowed to soundness from V ∧ I, in the
  quantified form of `PLAN.md` §2.

## 5. External literature search (bibliographic records only)

Run 2026-11-30 by web search of bibliographic records and abstracts. Each source is used only for
the statement named.

| Source | Used for |
| --- | --- |
| A. Yu. Kitaev, "Quantum computations: algorithms and error correction", Russian Math. Surveys 52(6) (1997), doi 10.1070/rm1997v052n06abeh002155 | origin of the diamond norm (stabilized induced trace norm) |
| D. Aharonov, A. Kitaev, N. Nisan, "Quantum circuits with mixed states", STOC 1998, arXiv:quant-ph/9806029 | diamond metric on superoperators; submultiplicativity under composition (attributed in secondary records) |
| A. Gilchrist, N. K. Langford, M. A. Nielsen, "Distance measures to compare real and ideal quantum processes", Phys. Rev. A 71, 062310 (2005), arXiv:quant-ph/0408063 | criteria for process distances |
| C. M. Dawson, M. A. Nielsen, "The Solovay-Kitaev algorithm", QIC 6(1), 81–95 (2006), arXiv:quant-ph/0505030 | finite-precision universality: gate sequences of length O(log^3.97(1/ε)) from a finite set, single qubit and SU(d) |
| J. Watrous, "Semidefinite programs for completely bounded norms", Theory of Computing 5, 217–238 (2009), arXiv:0901.4709 | the diamond norm as an SDP |
| J. Watrous, *The Theory of Quantum Information*, Cambridge University Press (2018) | induced trace norm and completely bounded trace norm as distinct norms; the transpose on M_d has induced trace norm 1 and diamond norm d (textbook fact, recalled; the section was not checked) |
| N. Johnston, D. W. Kribs, V. I. Paulsen, "Computing stabilized norms for quantum operations via the theory of completely bounded maps", QIC 9 (2009), arXiv:0711.3636 | Smith's stabilization: for φ: M_n → M_k, ‖φ‖_cb = ‖id_k ⊗ φ‖ |
| V. I. Paulsen, *Completely Bounded Maps and Operator Algebras*, Cambridge Studies in Advanced Mathematics 78 (2002) | standard reference for completely bounded maps |
| B. Regula, R. Takagi, M. Gu, "Operational applications of the diamond norm and related measures in quantifying the non-physicality of quantum maps", Quantum 5, 522 (2021), arXiv:2102.07773 | measures of the non-physicality of linear maps |
| J. Jiang, K. Wang, X. Wang, "Physical implementability of linear maps and its application in error mitigation", Quantum 5, 600 (2021), arXiv:2012.10959 (journal reference verified against the arXiv record) | the physical-implementability measure of a linear map |
| G. Chiribella, G. M. D'Ariano, P. Perinotti, "Informational derivation of quantum theory", Phys. Rev. A 84, 012311 (2011), arXiv:1011.6451 | an exact axiomatic reconstruction; the search found no robustness or approximate-axiom result attached to it |

Two records returned by the search (arXiv:2506.09631 and arXiv:2602.17748) could not be verified
as bibliographic records and are not cited.

**Finding.** The records found supply the norms, their stabilization, composition bounds,
non-physicality measures and finite-precision universality. None found states a bound on the
induced-trace-norm distance to the completely positive maps in terms of approximate validity on
all ancilla-extended inputs, with or without a dimension factor. Absence from a bibliographic
search is not evidence that no such result exists; PLAN §6 step 1 repeats the search with the
terms "physical implementability", "Choi negativity", "distance of Hermitian-preserving
trace-preserving maps to CPTP", "almost completely positive", "approximately completely positive"
and "stability of complete positivity" before any closure attempt.

***

## 6. Conflicts and points for the planning record

1. The #1216 body's Authorization and Status-source entries describe unit B (2026-11-26) and
   unit 2; they do not list the uniform-norm-control and UN-1 records or the 2026-11-30
   authorization. Planning-status maintenance, not addressed here.
2. #1216 comment 6775038456 (2026-11-10) moved #1216 to Backlog; #1169 comment 7184425769
   (2026-11-26) "explicitly supersedes the previous decision to park #1216". The 2026-11-30
   authorization is consistent with the later decision.
3. #1169 comment 7215619316 (2026-11-27) records "science paused under completion-first". The
   2026-11-30 owner authorization post-dates it; whether it lifts that pause generally is for the
   owner.
4. The owner's direction reads UN-1 as part of the base from which to resume. O1 and UN1-a are both
   roots with dependents (§3.1); the choice between them rests partly on a physical-selection
   judgement (§3.2). The owner (`amaybaum`) confirmed O1 for SD-1, "as already authorized"
   (2026-11-30, coordinating conversation; a GitHub record is cited when the record lands); UN1-a
   stays open and deferred.
5. Record files cite AGENTS.md §A.50–§A.52, which are on `main`; no conflict.
