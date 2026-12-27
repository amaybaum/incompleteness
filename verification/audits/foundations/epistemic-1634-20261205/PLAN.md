# OI-EPISTEMIC-1 (#1634): residual-scope paper plan

**Standing.** This is a planning record for #1634. It was drafted under the owner decision of 2026-12-05 (`amaybaum`, #914 comment 7438942660, item 4): "Independent paper-only research plans for #873 and #1634, beginning with duplicate-scope checks." The same decision states: "No new physical premises, computational experiments or manuscript changes are authorized." The plan starts nothing. Any execution it proposes returns to the owner, and #1634's own block requires an independent exact-head plan acceptance before any argument. The plan was written by a model. One independent review is recorded in §11; after one revision it accepted the plan with nits.

**Goal link (§A.47).** #1634 (Foundational, provisional). This work would decide which of #1634's objectives are already answered on `main`, and for the rest, which targets an embedded observer's records identify, under which equivalence relation and at which data level. It is not revised once results are in.

**Pin.** `main` at `47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2` (abbreviated `@M` below).

***

## 1. Duplicate-scope check

### 1.1 Completed #1634 unit (decisive finding)

#1634 already has a completed bounded paper unit: plan accepted before the argument, report accepted independently, and preserved on `main` through #1637 (merge `e720532a9e6892b1576f195cda8d635bc7842ceb`, 2026-12-05).

- `verification/audits/foundations/epistemic-1634-20261128/REPORT.md@M:1-79`: instance and uniform exact recovery, proved one direction at a time. A target is recovered at record `o` iff it is constant on the fibre `F_A(o)`, and uniformly iff it factors through `π|_A`. It also covers the zero-record boundary, the count bound `|q(A)| ≤ K`, semantic entailment kept apart from effective derivation, a latch pair that varies the warranted premises at a fixed readout, and the T-duality orbit for a two-sector circle spectrum.
- `PRESERVATION.md@M` records its evidence level: a paper proof and literature synthesis with independent model review, preserved under §A.46 item 8, **not established**. It names the open remainder: "Empirical claims about an embedded observer in #1634 would also require a sourced premise class and record protocol, together with a realizable inference rule."
- The accepted plan (`PLAN.md@M`) excluded "a general account of complete self-knowledge or the physical capacity of actual observers".

That unit fully covers objective 4 (deduction), the string case study (comment 7239921352), and objective 3 at the level of a single record. Repeating any of these would duplicate it.

### 1.2 Related results already in the corpus

| Result | Location @M | Layer / status |
|---|---|---|
| Record-fibre criterion for passive records in a known finite permutation; `L=max(1,N−1)` saturation; pigeonhole limit | `papers/Substratum.md:348-361` (Prop 24.5; swap model and pigeonhole limit at :359, :361) | Paper proof; set-theoretic core of (i) partly in Lean: `verification/lean-mathlib/OIBridge/RecordFibreIdentification.lean`, census `verification/lean-manuscript-census.json:1652`; bounded exact controls in `verification/audits/manuscript/hidden-state-identifiability-20261028/` |
| The exact passive word law to length `B` determines the predictive quotient up to unique conjugacy, given a known state bound `B` | `papers/Substratum.md:331` (Prop 24.4), scope at `:344` | Paper proof |
| Block-word rigidity (hidden-unitary conjugacy, fixed carrier) | `papers/Substratum.md:280` (Prop 24.2) | Paper proof |
| Gauge families (i), (iii) leave every visible channel unchanged; **completeness of the generators open** | `papers/Substratum.md:251-276` (Thm 24) | Exact algebra for the families; completeness open |
| Exact transfer across decoupled extensions of any cardinality; finite-window transfer | `papers/Substratum.md:268` (Corollary); `papers/GR.md:138` ("cardinality of the deep hidden sector is gauge" in scope) | Paper; window transfer conditional on GR §3.2 hypotheses |
| Specific-substratum realism: fixed-interface data do not select among the Theorem 24 representatives | `papers/Substratum.md:437` | Interpretive scope statement |
| Every finite-horizon law has a finite OI realization; `S ⇔ D ⇔ Q_fb` | `papers/Main.md:443-445, 530-534` | Constructive paper proof; kernel `finite_horizon_equivalence`, `verification/lean-mathlib/OIBridge/Equivalence.lean:462` |
| Per-process capacity bound `m ≥ 2^{I*}` | `papers/Main.md:526`, (C3) at `:78` | Paper derivation (data processing) |
| Observational equivalence (Def 9.3), universality classes; Thm 24 (i), (iii) ⊂ `∼_obs`; converse open | `papers/Structure.md:618-637` (Prop 9.5, Cor 9.6) | Proof sketch; converse open |
| Transition data fix frequency content; `ħ` not fixed by such data; D-gauge completeness | `papers/GR.md:166-176` | Two-branch form conditional on H-BG |
| Generative/limitative faces of the observation map; fixed versus fluctuating missing information | `papers/Main.md:676-692` | Lemma (one direction) and interpretive remark |
| Record identification versus Gödel/Turing scope; proper observer; Breuer pointer | `papers/Computation.md:72-76`; `papers/Introduction.md:38`; `papers/Substratum.md:60` | Expository, citing Prop 24.5 |
| Wolpert [9] and Breuer [55] "establish barriers of the same type for any embedded inference device under far weaker assumptions" | `papers/GR.md:364` | Manuscript assertion; its scope is checked under Q3 |
| Completed #1723 comparison: Breuer's "proper inclusion and meshing conditions concern contemporaneous apparatus restrictions of global states"; verdict "known diagonalization in a bounded reversible model" | `verification/programmes/oi-qm/reconstruction/hobs-readiness-self-reference-914-20261202/2-H-SR-RESULT.md@eaac62352200ec907c0ec18f656f173897d3527d:44-48` | Paper result, independent ACCEPT (#1724) |
| Fixed causal diamond admits unboundedly many ideal timing records | `verification/audits/foundations/unify-capacity-20261128/REPORT.md@M` | Paper result, preserved; material bound open |

### 1.3 Overlapping threads

| Thread | Overlap with #1634 | Authorization (as recorded) |
|---|---|---|
| #1037 OI-CARD | **Strong.** U1: finite-record underdetermination with no prior size bound, `∀K∃F_K` versus `∃F∀K`. U3: operational equivalence versus cardinality, relative to an interface. U2: reversible undecidability (Kari–Ollinger). These are objectives 3 (law level) and 6 | Not authorized; Supporting (provisional) |
| #1723 OI-SELFREF-1 | Self-reference, Breuer, Wolpert (objective 5) | Two paper scopes complete; blocked pending a new mechanism |
| #1558 Witten–Everett | Definitions of physical registration, conditioning and knowing (objectives 1–2) | Stages 1–2 complete |
| #1062 OBS-EMERGE, #866 (O-REC), #1032 (O-RET) | Physical realization of records (objective 2) | Bare formation exhausted; recording not authorized |
| #1007, #1055 | Observer-relative finiteness without A1 (objective 6) | Bounded paper-only scopes |
| #1602 OI-UNIFY-1 (capacity component) | Geometric record capacity | Deferred (owner, 2026-12-05) |
| #1069 HIDDEN-ACCESS | Empirical discriminability of the hidden sector | Not authorized |
| #983, #979 | Theorem 24 completeness and relabelling | Separate recovery threads |
| #1216 APPROX | Finite-precision operational equivalence | Paper-only execution under its own unit |

### 1.4 What remains of #1634

| Objective | Disposition |
|---|---|
| 1 Definitions | Covered by the completed unit and #1558; no separate unit |
| 2 Physical realization | Owned by O-REC / #1062 / #866; non-goal |
| 3 Epistemic equivalence | Single record: done. **Law level (exact multi-time law, with or without a size bound, with or without interventions): not stated as one result; overlaps #1037 U1/U3** |
| 4 Deduction | Done |
| 5 Self-knowledge | Pointer only (Computation:72-76); scope versus Breuer not checked directionally; overlaps #1723 |
| 6 Limits without A1 | Ingredients exist (Main:526, 530; Substratum:268; GR:138) but are not assembled as a knowability statement; overlaps #1037, #1007 |
| 7 Novelty | Partly done (Halpern–Moses, Rothenberg, Breuer); automata, HMM and spacetime literatures unchecked |

The only part not already covered is assembling the existing law-level results into a knowability ladder and checking its directions, together with a reconciliation of the self-knowledge scope against Breuer. Both border on #1037 and #1723, so scope is an owner question (§7, Stage 0).

***

## 2. Questions

- **Q1 (ladder).** For OI's finite passive class (deterministic readout `r = π_V`, full-support prior), with known `P` (K-KNOW) and unknown `P` treated as separate columns so that each cell's admitted class is defined, which targets `q` are identified at each data level? The levels are (D1) one retained word; (D2) the exact word law to length `L` with a known state bound; (D3) the exact law at all lengths, with no bound; (D4) D3 plus a declared intervention menu. For each level the plan asks which equivalence relation the identifiable targets are invariant under. Candidates are: the fibre, conjugacy of predictive quotients, `∼_obs` (Def 9.3), and the orbit of `G_sub`.
- **Q2 (capacity).** From an exact finite-horizon passive law, is the predicate `|C_H| ≥ 2^{I*}` identified while no predicate `|C_H| ≤ N` is? Does this already follow from Main:526 and Substratum:268, and is it already stated (GR:138)?
- **Q3 (self-knowledge scope).** Check the scope of GR:364's Wolpert/Breuer assertion against the #1723 comparison (2-H-SR-RESULT:48); a mismatch goes to the owner under §8. In Prop 24.5's setting with the observer's own record registers inside `Ω`, which identifications survive? Does Breuer's result restrict uniform identification, instance identification, or neither? Each direction is checked separately.

Observable, knowable and uniquely inferable are kept apart. *Observable*: sampled at its locus by a declared primitive. *Knowable at level Dk*: constant on the Dk-equivalence class of the admitted set. *Uniquely inferable*: uniform recovery over the admitted class.

A definition of "knowable at Dk" makes no claim by itself. The nontrivial content of each cell is the identification of the Dk class with an independently defined relation: the fibre, conjugacy of predictive quotients, `∼_obs`, or the `G_sub` orbit. Each such identification is checked one direction at a time (§A.34).

## 3. Hypotheses (named, with status)

| Name | Content | Status |
|---|---|---|
| K-PASS | Passive, nondisturbing readout; deterministic `r` | Hypothesis of Props 24.4/24.5 (posited for these results) |
| K-FIN | Finite `Ω` for each compared model, without a known bound | Weaker than A1 per model; A1 itself is not assumed |
| K-BND | Known state bound `B` | Hypothesis of Prop 24.4; dropped at D3 |
| K-SUPP | Full-support quotient prior | Hypothesis of Prop 24.4 |
| K-MENU | A declared intervention menu (D4 only) | Open; Main:492-494 supplies the comb form; the physical menu is not sourced |
| K-KNOW | Known permutation `P`, known initial law and support `A` | Hypothesis of Prop 24.5 (Substratum:348); underlies D1, the swap-model control and the Prop 24.5 preserved control. Cells are split into known-`P` and unknown-`P` columns |
| K-REAL | Realization class: deterministic-bijection realizations, read through the hidden-prior channel | Scope of Main:526; Q2 holds only within it |

No hypothesis outside this table may be used. Using one is a stop (§8).

**Inherited statuses.** These carry into every cell that uses them (§5):
- A cell using `∼_obs` inherits Prop 9.5's proof-sketch status.
- Def 9.3 is stated for operator-algebraic observers, so applying it to the classical passive class needs an explicit formal map, written out in the cell. Without that map the cell is STOP-SCOPE.
- A cell resting on GR:138 or Substratum:268's finite-window transfer carries H-BD, or GR App. B's (D1)–(D5).

## 4. What would be derived

- A table in which each cell (data level × target class) cites an existing theorem, or a short corollary of one with its proof, or is marked open with the first missing step.
- For each displayed "identifiable iff invariant under ∼" a separate witness for each direction (§A.34). Neither an extension theorem nor a uniqueness theorem counts as a converse.
- Q2 as a corollary (two directions) or an overlap finding.
- Q3 as a scoped reconciliation or a recorded gap.

No new theorem is presumed. The productivity test (§A.31) is fixed now. A cell is a gem only if it is strictly stronger than a restatement of Props 24.4/24.5, Theorem 24 or Main:526/530 and either constrains a stated claim or exposes a hidden assumption. Otherwise it is recorded as synthesis.

## 5. Preregistered decision rule

For each cell and direction:

1. **Already stated** at its scope → attribute; verdict OVERLAP.
2. **Follows** from cited results by an argument checkable on paper, using only §3's hypotheses → verdict SYNTHESIS (or GEM, if §4's test passes), with the argument written out.
3. **Requires** a hypothesis not listed in §3, a computation, or argument inside #1037 U1/U3 or #1723 without a Stage 0 assignment → verdict STOP-SCOPE, recording the first missing step.
4. **Counterexample** exhibited on paper with records equal and targets different → verdict REFUTED for that cell. A countermodel that uses an unlisted input invalidates itself.

Each verdict carries the inherited statuses of §3: Prop 9.5's proof-sketch status for `∼_obs`, the explicit formal map for Def 9.3, and H-BD or (D1)–(D5) for GR:138 or Substratum:268. Verdict text is generated from these outcomes, not drafted in advance.

## 6. Controls

- **Preserved results** (must be reproduced unchanged): Prop 24.5(i) and (ii); the instance/uniform directions of the completed #1634 report; Prop 24.4 under K-BND; Theorem 24(i)/(iii) channel invariance; Main:526; the `S ⇔ D ⇔ Q_fb` equivalence.
- **Positive controls**: the swap model and shifted-bit store (Substratum:359), where every bit is identified by `m+1` readings; the decoupled-spectator case, where the passive class is not a singleton.
- **Negative controls**: a decoupled extension of different cardinality with an identical channel family (cardinality must come out unidentified at D1–D3); the delayed-revival family (Main:453), where `T^{(1)}` alone must not identify P-indivisibility; the latch countermodel (#1634 report), where the record is fixed and the premises vary; the Substratum:344 countermodel, in which full-support uniform laws on binary de Bruijn cycles of orders `k` and `k+1` agree through length `k` and differ later, which controls the D2/D3 boundary and the quantifier control.
- **Quantifier control**: no cell may state `∃F∀K` from `∀K∃F_K`.
- **Directional control**: every "iff" is checked against its witnesses one direction at a time.

## 7. Stages

- **Stage 0: owner scope decision (no work).** The owner decides whether Q1 at D3/D4 and Q2 belong to #1634 or to #1037 U1/U3, and whether Q3 belongs to #1634 or #1723. Verdict: assignment recorded by the owner. The stages below work under either assignment. Recorded at #914 comment 7439048549 (owner `amaybaum`, 2026-12-05): "#1634: epistemic interpretation and synthesis. #1037: technical law-level, cardinality and intervention questions. #1723: remains deferred." Under it, the technical content of Q1 at D3/D4 and of Q2 is #1037's, and #1634 interprets existing results. On this plan's reading of the owner's assignment, Q3, the general limits on self-knowledge, is epistemic and stays in #1634; physical self-reference as a source of quantum structure is #1723's and is not touched. Q3 is limited to synthesizing existing results (Prop 24.5, 2-H-SR-RESULT, Breuer), and any new technical argument is a stop. The placement is confirmed with the owner when Stage 2 is authorized.
- **Stage 1: cheapest decisive step (paper; about one session).** Assemble the D1–D2 rows from §1.2 sources only, applying rule §5. Q2 is included according to the Stage 0 assignment. If Q2 is assigned to #1634, it is treated in full. If it is assigned to #1037, Q2 is limited to interpreting existing results, and the no-upper-bound claim is stated only as an open #1037 question, with its conditions (K-REAL; H-BD or (D1)–(D5)) named. This is decisive because if Q2 and D1–D2 all come out OVERLAP, the remaining value of #1634 lies in Q3; under the assignment, D3/D4 are #1037's and do not run in #1634. The unit then narrows to Q3 or closes. Verdict: per-cell OVERLAP / SYNTHESIS / GEM / STOP-SCOPE / REFUTED.
- **Stage 2 (Q3 only).** Under the Stage 0 assignment, the D3/D4 rows are #1037's and do not run in #1634. Stage 2 is Q3, within the limits stated in Stage 0. Verdicts as for Stage 1.
- **Stage 3: literature attribution (§ Step 4 of the audit method).** This stage applies only to cells whose verdict is SYNTHESIS or GEM. These references are to be checked, not cited as claims: Moore, "Gedanken-experiments on sequential machines" (Automata Studies, 1956), on state distinguishability and the need for a state bound; Ho and Kalman (1966) and Heller (1965), on minimal and stochastic realization; Petrie (1969) and Ito, Amari and Kobayashi (IEEE Trans. Inf. Theory 38, 1992), on identifiability of hidden Markov sources; Koopmans and Reiersøl (1950) and Rothenberg (1971), on identification; Kalman observability; Glymour (1977), Malament (1977) and Manchak (2009), on observationally indistinguishable spacetimes; Laudan and Leplin (1991) and van Fraassen (1980), on empirical equivalence; Wolpert (2008), on physical limits of inference; Breuer (1995); Halpern and Moses. The verdict is an attribution for each cell. Prior art turned up by the literature check demotes a GEM to SYNTHESIS.
- **Deliverable.** One paper report containing the table, the arguments and the attributions, submitted for its own independent exact-head review.

## 8. Stop conditions

- A needed premise outside §3 → stop; owner (§A.50 item 6).
- A needed computation, enumeration or probe → stop; owner (the authorization excludes computation).
- An argument that enters #1037 U1/U3, #1723, #983 or O-REC without a Stage 0 assignment → stop; owner.
- A finding that contradicts a manuscript statement → record it and report it to the owner. No edit is made (manuscript changes are not authorized).
- A failed preserved-result control → the verdicts of that stage are void.

## 9. Non-goals

Physical realization of records; any empirical knowability claim; Theorem 24 completeness; reversible undecidability (#1037 U2); repeating the latch or T-duality cases; adopting a definition of knowledge chosen so that the result becomes tautological; A1; manuscript text; Lean work.

## 10. Review

One independent non-author review of this plan at its exact published commit, before Stage 1. The reviewer checks §1 for completeness against the corpus and the Issues, and §§3–6 for sufficiency. The writer, the reviewer and the publication route are fixed by the owner's execution decision. This record designates none of them.

## 11. Plan review

One independent non-author review of `a5b95a93e175fc7dfe65839732bffb12901f4bf5` returned REVISE, with one blocking finding. This revision applies findings 1–7. The confirmation pass on `27b71f18d1ef6653aee68da7a1fa18ef91bfe477` returned ACCEPT WITH NITS; this revision applies N1–N4.
