# BORN-NAT amendment 3 (#1059)

This amendment changes the frozen plan `PLAN.md` of `verification/programmes/oi-qm/born/born-nat-1059-20261207/`, as amended by `amendments/AMEND-1.md` and `amendments/AMEND-2.md`. The record is on branch `research/born-nat-1059-20261207` at head `14f1186f4db6094ce23bea764884eba6dab68ba1`; the `main` baseline is `3bc7a92607d793196d4be94d2a38f09d34bff0d4`.

Each change below is stated against a section of the plan, AMEND-1 or AMEND-2, and the rest of all three stands as written. Every owner ruling or plan clause that this amendment changes is listed in §C10 with its question in §C12. The owner's rulings at #914 comment 7497206022 (`amaybaum`, 2026-12-07T21:49:21Z) approve the changes tied to Q1–Q5 and Q7. The owner's decision at #914 comment 7497446915 (`amaybaum`, 2026-12-07T21:59:20Z) answers Q6 yes and approves the changes tied to it. The amendment changes no posit, manuscript, registry, `main` Lean module or the existing kernel file `lean/BornNat.lean`. It does not alter the records of the stopped run (`RESULT.md`, `RESULT-AMEND2.md`, `amend2/`).

## C1. Standing, authority and Goal link

**Standing.** Draft, revised after two cycles of independent non-author review: REVISE (findings 1–15), then ACCEPT WITH FIXES (findings 1–8). All findings of both cycles are addressed here. The owner's rulings on §C12 Q1–Q5 and Q7 at #914 comment 7497206022 (`amaybaum`, 2026-12-07T21:49:21Z) are incorporated, and so is the Q6 ruling at #914 comment 7497446915 (`amaybaum`, 2026-12-07T21:59:20Z). Approved for freeze and execution by that decision; not yet frozen.
- Drafting is authorized by the owner direction at #914 comment 7496243885 (`amaybaum`, 2026-12-07T21:11:00Z), refined by #914 comment 7496316519 (`amaybaum`, 2026-12-07T21:13:51Z): "AMEND-3 remains approved for planning only, pending its independent review and execution decision." The breadth-first structure is approved for planning only.
- The rulings state: "These rulings are for incorporation into the independently reviewed amendment. AMEND-3 execution still awaits approval of the final posted plan."
- The approval, quoted from #914 comment 7497446915 (the link in the original is omitted): "Approve freezing and executing the final amendment on #1059, incorporating the Q6 ruling below." Its conditions, quoted:
  - "Retain the 11 CPU-hour hard limit."
  - "Prove and kernel-check each structural shortcut before use."
  - "Freeze the implementation before running the search."
  - "Require all prescribed controls to pass."
  - "Preserve AMEND-2's historical incomplete outcome."
- The same decision states: "No further research expansion is authorized." and "Merges and release publication retain their separate approval requirements."
- Freeze and execution need, in this order:
  1. the owner's approval of the final posted plan (given, #914 comment 7497446915);
  2. the Lean lemma behind each structural shortcut proved and kernel-checked before that shortcut is used (§C5);
  3. the code frozen;
  4. every control of §C8 green at the frozen code.
- Q6 is answered yes (§C12): its "yes" branch applies.
- No instance runs before then (§A.50 item 5). No merge and no premise adoption follow from this amendment.

**Owner direction, quoted** (#914 comment 7496243885):

> Prepare a bounded third amendment that separates inexpensive structural classification from expensive LP analysis.
>
> Cover all four rule families before allocating substantial resources to individual difficult instances.
>
> Fix the revised search procedure and resource budget before execution, independently of whether particular instances appear favorable to quantum reconstruction.
>
> Preserve undecided classifications wherever exact certification remains too expensive.
>
> [...] It does not authorize an unlimited budget or an unchanged rerun of the existing search.

**Owner refinement, quoted** (#914 comment 7496316519):

> One important refinement: prioritize general mathematical classification over exhaustive numerical certification.
>
> | Stage | Scientific objective                                        |
> | ----- | ----------------------------------------------------------- |
> | 1     | Discover which native dynamics permit record mixing         |
> | 2     | Identify restrictions on physically realizable preparations |
> | 3     | Establish sufficient conditions for classicality            |
> | 4     | Test unresolved candidates for nonclassicality              |
> | 5     | Investigate physical selection of the Born exponent         |
>
> Retain the previously established results and avoid repeating completed stages.
>
> The revised budget should prioritize reaching all four rule families before spending substantial CPU time on difficult individual cases. Do not require every instance to receive a definitive classification.

**Goal link (§A.47).** #1059 (Foundational) and Q3 of #914 comment 7463668990. The work would decide, for each of the four rule families of the A6 grid:
- whether native dynamics admit record mixing;
- how the signed, pointwise non-negative and preparation-mixture record classes compare;
- which structural conditions settle classicality or nonclassicality without a linear program;
- and, where a theorem or the exact LP decides, whether the mixing is nonclassical.

These outcomes are named, not expected.

**Priority (owner, #914 comment 7497206022 (`amaybaum`, 2026-12-07T21:49:21Z)).** "Breadth first, mathematical discovery second, exhaustive computation last." The rulings add: "The 11-hour budget is justified primarily by the need to investigate all four rule families, not by a requirement to solve every expensive LP."

## C2. Preserved results

1. **Kept, not recomputed.** The 3,485 records of `amend2/grid.jsonl` (R1a 806 of 806, R1b 2,679 of 2,804) are the results of this unit for those instances, at the stages they completed:
   - stage 1 (label) for 3,450 instances: 632 `uninformative`, 2,498 `monomial`, 320 `mixing`;
   - the LP, exponent and K-generic stages for the 18 `simplex-embeddable` instances.

   Their signed `RecMono` column (true on 2,498, false on 952) stands.
2. **Undecided stages kept.** The 35 instances undecided at the label stage and the 302 `mixing` instances undecided at the LP stage keep those readings, each reached at the 60 s CPU limit, unless a stage of this amendment completes for them (§C3). A later completion is reported beside the AMEND-2 reading, not in place of it.
3. **Regeneration as input, under a replay control.** Stage 4 needs the fragment of each candidate, and the controls K-LP3 and K-S1 need the fragments of preserved instances. Fragments are not stored. Each is regenerated by rerunning the label stage, and the CPU of that regeneration is charged to the stage that needs it:
   - for a stage-4 candidate, to its stage-4 budget;
   - for a control, to the reserve.

   A regeneration is an input, not a new result. Every label-stage field (`REC_KEYS` and `ctl5`) must equal the record of the stage that first produced it (control K-replay, §C8). A mismatch is a stop (§A.26 item 3).
4. **Stage-2 columns on the preserved instances.** The `RecMono⁺pt` and `RecMono⁺prep` columns are computed for the preserved instances in stage 2, within the stage-2 cap (§C9), with the signed reading of the preserved record as input.
   - Where the signed reading is false, `RecMono⁺pt` is decided by P1 (`recMonoSet_recMono`) without search, and `RecMono⁺prep` from the orbit atoms.
   - Before the AMEND-2 freeze the columns cost about 1 s per instance on off-grid inputs.
5. **Kernel results.** G1–G5, `recMono_iff`, `g2_bij_counter`, P1–P5 and the B13 item 5 implication stand as stated in `RESULT.md`, AMEND-2 and `RESULT-AMEND2.md` §4.
6. **A miscount in a frozen record.** `RESULT-AMEND2.md` §2 says "No R2, R3 or R4 instance ran (9,651 instances)". By `run.py all_instances()`, R2–R4 have 9,526 instances; 9,651 is the number of grid instances not written, the 125 R1b instances included. The frozen file is not edited (§A.42 item 6). The correction is carried by this amendment and is to be stated in the result record of its execution, a mutable record that cites `RESULT-AMEND2.md`.

## C3. Staged procedure

### C3.1 Instances, order and subsets

- **Instance list.** The A6 grid as `run.py all_instances()` prints it: 13,136 instances (R1a 806, R1b 2,804, R2 104, R3 1,644, R4/X 4,532, R4/E 3,246). The 3,485 preserved instances are the AMEND-2 records. The 9,651 *new* instances are:
  - 9,526 of R2, R3, R4/X and R4/E, which never ran;
  - 125 R1b instances that were not written: one of the 11 instances of rule 241, six of rule 244, all 11 of each of rules 245–254, and all 8 of rule 255.

  No instance is added to the grid and none is removed from it (B13 item 7).
- **Strata of new instances.** Five strata, with their models (the rule-graph-alphabet-carrier tuples of `rules.families()` that have a new instance):

  | Stratum | Instances | Models |
  |-|-|-|
  | R1 | 125 | 13 |
  | R2 | 104 | 12 |
  | R3 | 1,644 | 48 |
  | R4/X | 4,532 | 176 |
  | R4/E | 3,246 | 176 |

- **Preserved stratum.** For stage 2 only, the 3,485 preserved instances form one more stratum, R1-preserved, with the 277 R1 models that have a written instance.
- **Seeded model order (fixed now).** Within each stratum, the models are permuted by `random.Random('BORN-NAT AMEND-3:' + stratum).shuffle`, applied to their `families()` order. Within a model, its instances (new or preserved, as the stratum says) are taken in `prep_sets` order. The model is the unit of stratification because instances of one model share its label system (`natcore.Base`), which for R2 on $C_3$ costs about 2.7 s to build (§C11).
- **Order across strata.** Round-robin, one model at a time, in the order R1, R2, R3, R4/X, R4/E. A stratum with no model left is skipped.
- **Subsets.** If a stratum's cap (§C9) is reached in a stage, the instances of that stratum not reached form the stage's *not-run* list. Tasks running when the cap is reached are terminated and recorded as `stopped`; they are counted with the not-run instances, not as undecided. The instances reached form a subset fixed by the stage's stated order (§C3.2). No instance is chosen or reordered by any outcome.
- **Workers.** Four worker processes, as under AMEND-2. CPU is counted per process as user and system CPU, all threads included, summed over workers.

### C3.2 The five stages

The stages run in the order 1, 2, 1D (deepening), 4, 5. Stage 3 runs no grid computation of its own. Its theorems (§C5) are proved before the freeze and applied inside stages 1, 4 and the summary. The independent checker runs inside each stage's per-instance budget (B13 item 1, as amended in §C10).

| Stage | Objective (owner) | Computation | Instances | Per-instance limit | Order (selection rule) |
|-|-|-|-|-|-|
| 1 | which native dynamics permit record mixing | the label stage of AMEND-2 (`classify`, the checker, the B13 item 5 control), with S1 | the 9,651 new instances | 10 s CPU | C3.1 seeded model order, round-robin |
| 2 | restrictions on physically realizable preparations | the `RecMono⁺pt` and `RecMono⁺prep` columns (`recmono_plus`), pointwise first, with the signed reading of stage 1 or of the preserved record | the R1-preserved stratum and the new strata | 10 s CPU | C3.1 seeded model order, round-robin over R1-preserved and the new strata, one model at a time, each within its sub-cap (§C9) |
| 1D | as stages 1 and 2 | only the stage that did not complete: stage 1 for an instance undecided at stage 1 (followed by its stage 2 if that stage did not complete), stage 2 for an instance whose stage 1 completed but whose columns did not | new instances undecided at 10 s, in stage-1 order; then those of the 35 preserved label-undecided instances that meet the admission rule below, in C3.1 seeded model order | 60 s CPU per stage | as stated, round-robin over strata |
| 3 | sufficient conditions for classicality | Lean (§C5), before the freeze; applied in stage 1 (S1), stage 4 (S3, S4) and the summary (S2) | none | none | none |
| 4 | test unresolved candidates for nonclassicality | regeneration of the fragment, the B3 preconditions, S3, then the exact LP under S4 (§C6) | §C6 | 60 s CPU | §C6 |
| 5 | physical selection of the Born exponent | the exponent stage and K-generic of AMEND-1 and AMEND-2, unchanged | §C7 and Q4 | 60 s CPU | as stage 4 |

- **Stage 1 output.** Stage 1 records every label-stage field (`REC_KEYS`, `ctl5`, `ctl5_dimVX`), the signed `RecMono` (the `monomial` flag) included. The LP, exponent and K-generic fields belong to stages 4 and 5.
- **Undecided readings.** An instance reaching the 10 s limit at stage 1 reads `undecided` at stage 1, as B5 and B13 item 2 provide, until stage 1D completes it. Stage 2's columns read `undecided` in the same way.
- **No repeated stages.** A stage that completed is never rerun, except to regenerate input under K-replay.
- **Admission of the 35 preserved label-undecided instances to stage 1D.** They reached the 60 s limit under AMEND-2. One is rerun only if S1 applies ($A(P)=P$ holds) and reduces the number of points tested for extremality by at least a factor of 4, the count of $A$-cycles against $|P|$ being made within its own budget. Otherwise its AMEND-2 reading `undecided` is kept, and the CPU of the check is charged to stage 1D. A rerun without that gain would be the unchanged rerun excluded at #914 comment 7496243885.

**Stage 2 report.** For each stratum, and within it for each preparation kind (cylinder, sum, equality, record selection; fixed-rest or not), the cross-tabulation of the stage-1 label with the three columns `RecMono`, `RecMono⁺pt` and `RecMono⁺prep`, with undecided and not-run counts. Every instance with `RecMono⁺pt` true and `RecMono⁺prep` false is listed: the kernel has no such instance (`RESULT-AMEND2.md` §4), and one would separate the two non-negative notions. No result is preregistered as expected.

## C4. Structural shortcuts

Under the owner's refinement, general mathematical classification takes priority over exhaustive numerical certification. The shortcuts are of two kinds:
- **implementation shortcuts** (S1, S4), which change only how a certificate is found. The certificate is of the AMEND-2 type and is checked by the unchanged checker.
- **theorem shortcuts** (S2, S3), which read a classification from a kernel-checked theorem and a certificate of a new type. The checker is extended for that type. Their readings are reported in their own fields. By the Q6 ruling, a certified S3 reading also enters the sub-label, the B6 precedence and K-reach; S2's field stays separate (§C10).

Each shortcut has a control in each direction it is used (§C8). By the owner's ruling ("The structural shortcuts must be proved before they are used"), no shortcut is used before its lemma is kernel-checked.

| ID | Kind | Use | Direction(s) | Support | Lean status |
|-|-|-|-|-|-|
| S0 | existing | `monomial` when $\dim Q=D$; `uninformative` when $\dim Q\le1$ or one signature; `stochastic` excluded for bijections | as under AMEND-2 | label reduction (`recMono_iff`); G4 (`g4_pow`, `g4_quot`, `NX_inv`) | kernel, existing (`lean/BornNat.lean`); the assembly of G4 on $Q$ is a paper step (AMEND-1 A8) |
| S1 | implementation | extremality of the orbit points decided on one point per $A$-cycle, with certificates transported to the rest | extreme and not extreme | soundness: the unchanged checker, on every point; completeness: T-orb | T-orb, required before S1 is used (corollary of Mathlib `image_extremePoints`) |
| S2 | theorem | `classical-noisy` instances carry `simplex_by_theorem` | classical only | T-simp; the instance's extreme points form a basis | T-simp, required |
| S3 | theorem | full effect cone: nonclassical iff the state cone is not simplicial | nonclassical (on candidates); classical direction by T-simp | T-full and T-simp; exact enumeration of $C_{\rm eff}^*$, re-enumerated by the checker; an exact ray decomposition per generator | T-full and T-simp, required |
| S4 | implementation | the LP solved on its $\langle A\rangle$-invariant subspace | feasible and infeasible | soundness: the expanded certificates and the unchanged checker; completeness: T-sym | T-sym, required before S4 is used |

**S1 (stage 1).** For an instance whose $A$ is invertible on $Q$, `Base.orbits` follows each orbit until its point repeats. The finite set $P$ of normalized orbit points therefore satisfies $A(P)\subseteq P$, and since $A$ is injective, $A(P)=P$: $A$ permutes $P$. As a linear automorphism mapping $\mathrm{conv}\,P$ onto itself, $A$ maps extreme points to extreme points (T-orb), so extremality is constant on each $A$-cycle. The routine:
1. checks $A(P)=P$ exactly, and otherwise falls back to the AMEND-2 per-point test;
2. decides one representative per cycle, by the AMEND-2 routine;
3. transports its certificate. A separating covector $y$ of $p$ gives $y\circ A^{-k}$ for $A^kp$. A convex decomposition of $p$ gives its image under $A^k$.

The checker verifies every point's certificate exactly, as now. A wrong transport is a checker rejection, which is a stop.

**S2.** `classify` labels an instance `classical-noisy` exactly when its number of extreme points equals $d$. Those points span $Q$, so they form a basis $\rho_1,\dots,\rho_d$, and every effect is non-negative on them. With $(w_i)$ the dual basis, $\mathrm{Id}_Q=\sum_i\rho_i\,w_i^{\mathsf T}$, which gives `SimplexEmb` by T-simp. No LP is run on `classical-noisy` instances (B3), and S2 changes no computation. Its result is recorded in a separate field, `simplex_by_theorem: true`, not as the `mixing` sub-label. It enters no rung of the B6 precedence and no K-reach record of `simplex-embeddable`. It is reported as stage 3's first sufficient condition.

**S3 (stage 4, before the LP).**
- **Hypothesis.** The test applies when the effect cone is the whole dual of the state cone, $C_{\rm eff}=C_{\rm state}^*$. Effects are non-negative on states, so $C_{\rm eff}\subseteq C_{\rm state}^*$ always holds, and the test checks the converse inclusion, which is equivalent to $C_{\rm eff}^*\subseteq C_{\rm state}$.
- **Computation.**
  1. Enumerate the generators of $C_{\rm eff}^*$ by exact double description (`natcore.cone_generators`).
  2. For each generator $x$, solve exactly for a non-negative decomposition $x=\sum_i\lambda_i\rho_i$ over the extreme rays (the exact phase I, `natalg.lp_feasible`, with $d$ rows and one column per ray).
  3. If every generator has one, the hypothesis holds. Since every stage-4 candidate is `mixing`, so has more than $d$ extreme rays, the reading is nonclassical by T-full.
  4. Otherwise S3 does not apply, and the LP decides.
- **Rays.** A stage-4 candidate with at most $d$ rays is a K-exact control failure.
- **Certificate.** The $C_{\rm eff}^*$ generator list and one ray decomposition per generator. The checker is extended to:
  - re-enumerate $C_{\rm eff}^*$ independently (`check2._gens_by_enumeration`) and require the list to match;
  - verify each decomposition exactly;
  - check that the rays are the instance's certified extreme points, more than $d$ of them.

  No $C_{\rm state}^*$ list is used, so the reading does not depend on the completeness of that list.
- **Support chain.** T-full (kernel) for the implication; exact enumeration of $C_{\rm eff}^*$, independently re-enumerated, for its hypothesis; Minkowski–Weyl (cited) for the statement that the enumerated generators generate $C_{\rm eff}^*$.
- **Literature.** This is the known result that a GPT with an unrestricted effect cone is simplex-embeddable iff it is a simplex (Schmid et al. 2021). It generalizes B3's argument for the square.
- **Reporting.** The reading is recorded in its own source column, `nonclassical_by_S3`. By the Q6 ruling, a reading whose hypotheses are certified for the instance (its certificate accepted by the checker) and whose lemma T-full is kernel-checked also sets the sub-label `nonclassical`, and the candidate does not go to the LP. An S3 result without an accepted certificate counts for nothing, and the candidate goes to the LP.

**S4 (stage 4).** $A$ has finite order (G4) and generates a cyclic group $G$. Two normalizations make $G$ act by exact permutations:
- Effect-dual generators $x$ are normalized so that $u(x)=1$. For nonzero $x\in C_{\rm eff}^*$, $u(x)>0$ by B3's complement-closure precondition and the spanning of the effects. $G$ acts by $x\mapsto Ax$, which preserves the normalization because $u\circ A=u$.
- State-dual generators $w$ are normalized so that $w(c)=1$, with $c=\sum_i\rho_i$. $G$ acts by $w\mapsto w\circ A^{-1}$, which preserves the normalization because $Ac=c$.

The effect set $\{e\circ A^t\}$ is $A$-closed, so both generator lists are $G$-invariant. $G$ acts on $U=\mathrm{End}(Q)$ by $M\mapsto AMA^{-1}$, which fixes $b=\mathrm{Id}$, and it permutes the columns $x\otimes w$ accordingly.

The reduced LP has one variable per $G$-orbit $O$ of columns, with column $c_O=\sum_{j\in O}c_j$, posed in the invariant subspace $U^G$. Its certificates are expanded as follows:
- **feasible:** the solution value $s_O$ of $O$ on every column of $O$, so that $s_j=s_O$ for $j\in O$ and $\sum_js_jc_j=\sum_Os_Oc_O=b$. There is no division by $|O|$, because $c_O$ is the orbit *sum*;
- **infeasible:** a reduced Farkas vector $y$ on $U^G$ expands to $Y=y\circ\pi$, with $\pi$ the averaging projection onto $U^G$. Then $Y(c_j)=y(c_O)/|O|\ge0$ for $j\in O$, and $Y(b)=y(b)<0$.

Both expanded certificates go to the unchanged checker (`check2._check_lp`), so soundness needs no lemma. T-sym states that the reduction loses no feasible instance. The routine checks the permutation property exactly and falls back to the unreduced LP if it fails.

**Considered and not used.** Removing effects or preparations to obtain a smaller fragment is not used in either direction. Fewer measurements create more preparation equivalences, so classicality is not monotone under sub-fragments, and no theorem here supports it.

## C5. Lean (stage 3; §A.47 item 5)

`lean/BornNat.lean` is at 898 of its 900 lines and is not changed. The new lemmas go in a second standalone file, `lean/BornNatStruct.lean` (Mathlib only), under the plan's other Lean stops: axioms only `propext`, `Classical.choice` and `Quot.sound`, and no `sorry`, `admit` or `native_decide`. Its line limit is 500 (Q5, approved). The rulings direct: "Prioritize general mathematical results that eliminate entire classes of expensive numerical problems." The order below follows that direction. T-full removes the LP for the whole class of fragments with a full effect cone, and T-simp for every `classical-noisy` fragment. S4 replaces each $G$-orbit of columns by one variable, and S1 tests one point per $A$-cycle; T-sym and T-orb show that these reductions lose nothing.

**Definition.** Over a linearly ordered field $k$, let $Q$ be finite-dimensional, $S\subseteq Q$ a finite set of rays and $E\subseteq Q^*$ a finite set of effects. Then `SimplexEmb S E` holds iff there are a finite type $\iota$, $x:\iota\to Q$ and $w:\iota\to Q^*$ with
- $e(x_i)\ge0$ for all $e\in E$ and all $i$;
- $w_i(\rho)\ge0$ for all $\rho\in S$ and all $i$;
- $v=\sum_iw_i(v)\,x_i$ for all $v$.

A feasible point of the B3 LP is such a family. Conversely, every such family gives a feasible point by expanding each $x_i$ and $w_i$ in the generators of their cones (Minkowski–Weyl, cited, a paper link as in B3). S3's nonclassical direction uses only the first, trivial, direction.

**Required before use, in this order** (each shortcut is used only once its lemma is kernel-checked):
1. **T-full.** Suppose the rays of $S$ are pairwise non-proportional, each is extreme in $\mathrm{cone}(S)$, and together they span $Q$. Suppose every $x$ with $e(x)\ge0$ for all $e\in E$ lies in $\mathrm{cone}(S)$. Then `SimplexEmb S E` implies that $S$ is linearly independent.
   - *Paper proof, re-derived by the review.* Write $\mathrm{Id}=\sum_aw_a\,x_a$, with each $x_a\in\mathrm{cone}(S)$ by hypothesis. For each ray, $\rho_j=\sum_aw_a(\rho_j)x_a$ is a non-negative combination, so by extremality every $x_a$ with $w_a(\rho_j)>0$ is a positive multiple of $\rho_j$.
   - Terms with $x_a=0$ drop out. A term whose $x_a$ is proportional to no ray has $w_a(\rho_j)=0$ for all $j$, so $w_a=0$ since the rays span.
   - Grouping the remaining terms by ray gives $\mathrm{Id}=\sum_i\rho_i\,\varphi_i$, with $\varphi_i\ge0$ on $S$. Extremality and pairwise non-proportionality then give $\varphi_i(\rho_j)=\delta_{ij}$, so the rays are independent.
2. **T-simp.** If $S$ is a basis of $Q$ and every $e\in E$ is non-negative on $S$, then `SimplexEmb S E`.

With T-simp, T-full gives S3's equivalence: T-simp is the "if" direction and T-full the "only if" (§A.34).

3. **T-sym.** Let a finite group $G$ act on a finite index set $J$ and linearly on $U$, with $k$ of characteristic 0. Suppose $c:J\to U$ satisfies $c(g\cdot j)=g\cdot c(j)$ and $b$ is $G$-fixed. Then a non-negative $s$ with $\sum_js_jc_j=b$ exists iff a $G$-invariant one does. The proof averages over $G$.
4. **T-orb.** For a linear equivalence $A$ of $Q$ and $P\subseteq Q$ with $A''P=P$, $A''\,\mathrm{extremePoints}\,k\,(\mathrm{convexHull}\,k\,P)=\mathrm{extremePoints}\,k\,(\mathrm{convexHull}\,k\,P)$. It follows from Mathlib `image_extremePoints` (`Mathlib/Analysis/Convex/Extreme.lean`) and `LinearMap.image_convexHull`.

**Optional, within the line limit:**
- **T-B135.** The implication behind B13 item 5 (AMEND-2), now a paper proof: $N=0$ and an injective restriction of the readout span to $V$ give `SimplexEmb` and `RecMono`. It is stage 3's second sufficient condition, and reduces no computation.

**Role of T-sym and T-orb.** S1 and S4 are sound through the unchanged checker alone; these two lemmas show that the shortcuts lose nothing. By the owner's ruling they are nonetheless proved before S4 and S1 are used.

**If a lemma is not proved.** If T-full, T-simp, T-sym or T-orb is not proved before the freeze, the shortcut that rests on it (S3, S2, S4 or S1) is removed from the frozen code and the gap is named. That step then falls back to the AMEND-2 route. T-B135, if not proved, is named as a gap and changes no computation. None of these is a stop. A failure of the build, the axiom check or a banned tactic is a stop, as in the plan.

## C6. Exact LP (stage 4)

**Candidates.** Every `mixing` instance whose sub-label is undecided:
- the new instances labelled `mixing` in stage 1 or 1D;
- the 302 preserved instances, on the conditions below.

`classical-noisy` instances are not candidates (B3, S2).

**Order.** The key is available from the stage-1 record without double description.
- Round-robin over the strata of C3.1, with the 302 preserved candidates in the R1 stratum after the new R1 candidates.
- Within a stratum, candidates run in increasing order of (`n_rays`, `dimQ`), with ties broken by the C3.1 seeded model order.
- The key uses only the instance's size, never its reading.

**Per candidate, within one 60 s CPU budget.** Each step's CPU, double description included, counts toward that budget.
1. Regenerate the fragment (§C2 item 3), under K-replay.
2. Check the B3 preconditions.
3. Run S3 (double description of $C_{\rm eff}^*$, then the ray decompositions).
4. If S3 does not apply, or its certificate is not accepted, run the LP under S4 with the solver of I1 (Q3).
5. Run the checker.

An instance that reaches the limit reads `undecided` at stage 4.

**Preserved candidates.**
All 302 are admitted, since I1 (Q3, approved) is a new LP route and not an unchanged rerun.

**Implementation change I1 (adopted; Q3).** AMEND-2 B3 excluded floating-point computation. The design probe (§C11) shows that, on three of four R1 instances that hit the LP limit under AMEND-2, the exact dense Bland-rule simplex of `natalg.lp_feasible` is the bottleneck:
- double description took at most 0.04 s;
- the exact LP had not finished when the probe's 40 s limit was reached.

I1 adds a floating-point phase-I LP that only proposes. Its output is never a reading.

**Binding conditions (owner, #914 comment 7497206022 (`amaybaum`, 2026-12-07T21:49:21Z)).** "Floating-point computation is acceptable as a discovery mechanism, provided that:
- Every definitive classification requires an independently checked exact certificate.
- Numerical solver failure or infeasibility alone establishes nothing.
- Cases without exact certification remain undecided."

The rules below implement them:
- Every reading of stages 1, 4 and 5 made under AMEND-3 rests on an exact certificate stored beside the records and accepted by the independent checker (`check2`) within the stage's budget. A reading without such a certificate is not reported; the instance reads `undecided` at that stage.
- A preserved AMEND-2 reading (§C2 item 1) counts as certified by its AMEND-2 check: the controls were green and `check2` accepted it within the frozen run (`RESULT-AMEND2.md` §1), and its certificate is regenerable by the deterministic label stage, under K-replay. Where a preserved instance is the only witness behind a row-1 line of §C10, its certificate is regenerated and stored in the reserve.
- A floating status other than optimal (time limit, numerical failure, or a SciPy status 1–4), an exception, a positive float optimum, or a float claim of infeasibility establishes nothing. It only selects the next exact step, and if no exact step yields a certificate within the budget, the instance reads `undecided`.
- No float value (optimum, solution, dual or status) is recorded as evidence for a reading. It is kept only as a diagnostic in the per-solve record.

The solver: With $C$ the matrix of the (reduced) columns:
- **Solver.** `scipy.optimize.linprog`, minimizing $\sum_i(a^+_i+a^-_i)$ subject to $Cs+a^+-a^-=b$, with $s,a^\pm\ge0$. This LP always has an optimum.
- **Options.** `method='highs-ds'`, so the solution is basic and its support has at most $\dim U$ columns. `options={'time_limit': r, 'presolve': True}`, with $r$ the candidate's remaining CPU budget in seconds. HiGHS's time limit is in wall-clock seconds, and wall-clock time is at least process CPU time for a single-threaded solve. CPU is counted per process in any case (§C3.1), so a solve that runs longer is still charged in full.
- **Version.** SciPy is pinned in the frozen recipe (1.18.1 in the drafting environment, with the HiGHS version it reports).
- **Branch threshold.** A float optimum at most $10^{-9}$ takes the feasible branch first; a larger one takes the infeasible branch first. If the first branch's exact step fails, the other branch is tried before the fallback.
- **Optimum 0 (feasible proposal).** The support $J$ of $s$ is re-solved exactly by the existing exact phase I on the columns $J$ only. A non-negative exact solution is the certificate.
- **Optimum positive (infeasible proposal).** Let $y$ be `eqlin.marginals`. Then $z=-y$ is rationalized entry by entry with denominator bound $10^6$ (`Fraction.limit_denominator`). $z$ is accepted only if exact arithmetic gives $z\cdot c_j\ge0$ for every column and $z\cdot b<0$. For the reduced LP, $z$ is then expanded as in S4.
- **Fallback.** If neither exact step yields a certificate, the B3 exact column generation runs, with $J$ added to its starting set, for the rest of the budget.
- **Thread count.** It cannot be fixed through this interface. In SciPy 1.18.1, `linprog` passes an unrecognized `threads` option through to HiGHS, and the solve then returns status 4 ("HiGHS Status 0: Not Set") on a trivial LP (§C11). The run therefore leaves HiGHS's threads at its default. A pre-freeze measurement on a synthetic LP of the probe's largest size gave a CPU/wall ratio of 0.99 (§C11), so the dual simplex ran serially there; CPU is counted per process across all threads in any case.
- **Replay.** Exact replay of *which* certificate is found is not claimed across environments. Every accepted certificate is therefore stored (below), and the recipe's replay step runs the checker over the stored certificates, which is deterministic (§A.42 item 1, §A.26 item 3).
- **Per-solve record.** Each floating solve's CPU and wall time is written to the instance record. A solve whose CPU exceeds the candidate's remaining budget leaves the instance `undecided` at stage 4, with its CPU charged in full.

**Stored certificates.** Every certificate accepted in stages 1, 4 and 5 is written to a certificates file beside the grid records, one JSON line per instance and stage. For each instance it holds:
- the extreme-point certificates;
- the LP decomposition or Farkas vector, expanded to full columns, with the generator lists;
- S3's $C_{\rm eff}^*$ generator list and ray decompositions;
- the exponent certificates.

A reading reported in the result rests on a stored certificate that `check2` accepts on replay.

**S3 and LP disagreement.** Where both S3 and the LP decide one candidate (in the controls of §C8, for example), an S3 `nonclassical_by_S3` reading beside an LP `simplex-embeddable` reading is a K-exact control failure, and so a stop. T-full excludes it unless the implementation is at fault.

*Equivalence.* An LP is either feasible or has a Farkas vector, and not both (Farkas's lemma). I1 returns only a decomposition or a Farkas vector that is exact and checked by the unchanged checker. Wherever I1 and the AMEND-2 routine both finish, they therefore return the same sub-label. The floating step changes which certificate is found and the time taken, never the reading.

**Alternative I2 (exact only).** Not adopted (Q3).

**Frozen control K-LP3** (for I1, with S3 and S4):
- B4's L1–L8 read as B4 states;
- the 18 AMEND-2 `simplex-embeddable` instances read `simplex-embeddable`, with the checker accepting each certificate;
- the off-grid nonclassical fragments read `nonclassical` with accepted certificates: L1 under each of its four cyclic relabellings of rays, L2 and L3 under the rotation $R$ of §C8, and the full-dual hexagon of K-S3;
- the mutations of §C8.

A difference from any of these is a failed control, and so a stop.

## C7. Stage 5

The exponent stage and K-generic are those of AMEND-1 A2 and AMEND-2 B8, unchanged. Under AMEND-2 they ran only after a completed LP stage, so no LP-undecided `mixing` instance has an exponent reading. Representability at a given $p$ does not depend on the simplex-embeddability sub-label. By the Q4 ruling, stage 5 runs on every `mixing` instance whose stage 1 completed, whatever its stage-4 reading. This changes the stage order of B13 item 2. The ruling, quoted (#914 comment 7497206022 (`amaybaum`, 2026-12-07T21:49:21Z)): "Whether an operational fragment is simplex-embeddable and whether it admits a quadratic amplitude representation are distinct questions. Allow exponent analysis when classicality remains undecided, but do not interpret quadratic representability as establishing quantum nonclassicality or physical selection of the Born rule."
- The exponent sets and heads form a separate classification, the *representability classification*, reported in its own columns beside the classicality sub-label, never combined with it. No head is combined with any sub-label in the B6 precedence.
- A representability reading at $p=2$ (`yes` over $\mathbb R$ or $\mathbb C$, or the head `Born-type candidate`) is not read as quantum nonclassicality, and not as physical selection of the Born rule. A `Born-type candidate` beside a `simplex-embeddable` or undecided sub-label is reported as such.

The 18 preserved instances are not rerun. Stage 5's fragment is regenerated as in §C2 item 3 and charged to its own budget.

## C8. Controls

All controls of the plan, AMEND-1 and AMEND-2 are kept and rerun at the frozen code before any instance, the B4 table included. The per-instance controls are kept on every instance: K-exact ranks, K-G, K-exhaust, effect closure and B13 item 5. B13 item 6 stands: no control instance enters `mixing-non-native-only`.

**Maps used by K-S4.** B4 fixes no map for L2–L6, so these are fixed now:
- L1 and L6: the square's own $A$ (AMEND-1 A2.1, the 4-cycle shift, order 4).
- L2, L3 and L4: the rotation $R(x_0,x_1,x_2)=(x_0,\,x_1-x_2,\,x_1)$, which maps the ray $(1,v_k)$ to $(1,v_{k+1})$ for the six hexagon points of B4 and has order 6.
- L5: the cyclic permutation $e_1\to e_2\to e_3\to e_1$ (order 3).

| Control | Positive direction | Negative direction (mutation) |
|-|-|-|
| K-replay | every regenerated label stage (§C2 item 3) reproduces the label-stage fields of the record that first produced it; checked on every stage-4 and stage-5 regeneration, and on the K-S1 sample | one field altered in a copy of the record: reported as a mismatch |
| K-S1 | on the 18 preserved `simplex-embeddable` instances and 50 of the 302 preserved LP-undecided instances (drawn by `random.Random('BORN-NAT AMEND-3:K-S1')` from `table.out` order), both the AMEND-2 per-point routine and S1 are run, since `grid.jsonl` stores no extreme points; they must return the same extreme points, and the checker must accept every transported certificate | one transported certificate corrupted: the checker rejects; one orbit point removed from $P$: the routine detects $A(P)\ne P$ and falls back |
| K-S2 | L5 (triangle): `simplex_by_theorem`, with the decomposition $\sum_i\rho_iw_i^{\mathsf T}$ accepted | the four rays of L1 with L1's effects ($d=3$, four extreme rays): S2 does not apply, and the LP reads `nonclassical` |
| K-S3 | L1: `nonclassical_by_S3`, agreeing with its B3 Farkas certificate; the full-dual hexagon (L2's six rays; as effects the six facet functionals of the hexagon cone, scaled so that opposite facets sum to the unit $u=(1,0,0)$, closed under $R$, and the unit): `nonclassical_by_S3`, and the LP route reads `nonclassical` too; L5: S3's inclusion holds, and T-simp gives `simplex-embeddable` | L6 (noisy square): some $C_{\rm eff}^*$ generator has no ray decomposition, and S3 does not apply; L2–L4: S3 does not apply, and the LP decides as B4 states; L1 with one generator dropped from the supplied $C_{\rm eff}^*$ list: the checker's re-enumeration rejects it |
| K-S4 | L1–L6 with the maps above, and the 18 preserved instances: the reduced and unreduced LPs return the same sub-label, and both expanded certificates are accepted | $R$ replaced by the shear $(x_0,x_1,x_2)\mapsto(x_0,x_1+x_2,x_2)$ in L2: the routine rejects it and falls back; a reduced Farkas vector expanded without $\pi$: the checker rejects it; design test on the toy orbit $\{1,2\}$ with $c_1=(1,0)$, $c_2=(0,1)$, $b=(1,1)$: the reduced solution $s_O=1$ expands to $(1,1)$, which is accepted, and the expansion $(\tfrac12,\tfrac12)$ is rejected |
| K-LP3 | §C6 | a decomposition with one coefficient changed, and a Farkas vector with one entry changed: the checker rejects; the floating solver's output replaced by a claim of infeasibility with an arbitrary dual on L4 and L6, both feasible: the reading is `simplex-embeddable` (by the fallback) or `undecided`, never `nonclassical`; a fixed wrong support on L1: the reading is `nonclassical` or `undecided`, never `simplex-embeddable` |
| K-cap | on a synthetic task list, the scheduler stops a stratum at its cap, records running tasks as `stopped`, moves the unspent budget as §C9 states, and lists the not-run instances | a stratum with no instances: skipped, with no error and no budget lost |

- **Before the freeze.** The mutations run on off-grid inputs and the B4 fragments, and their outputs are design evidence recorded with the freeze.
- **At the frozen code, before any new instance.** K-replay and K-S1 on their samples, K-S4 and K-LP3 on the 18 preserved instances.
- **Green before stage 1.** Every control must be green before stage 1 starts. A failed control is a stop, and any verdict rendered over it is void.

## C9. Budget and stops

**Accounting.** All CPU of the run counts toward the total: controls, every stage, the Lean compiles after the freeze, and the summary. Model construction is charged to the instance's stage, within its stratum cap, but outside its per-instance limit, as under AMEND-2. Development tests before the freeze use off-grid inputs only, are limited to 30 CPU minutes, are recorded, and are not counted.

**Total: 11 CPU hours (Q1, approved).** The rulings state: "Treat 11 hours as a hard limit, not a guarantee of completion." The total is justified by breadth across the four rule families, not by solving every LP.

| Item | Cap | Of which |
|-|-|-|
| Reserve: controls (K-S1 included), Lean compiles, summary | 0.5 h | |
| Stage 1, new instances, 10 s limit | 4.0 h | R1 0.25 h, R2 0.5 h, R3 1.0 h, R4/X 1.25 h, R4/E 1.0 h |
| Stage 2 columns, 10 s limit | 2.0 h | R1-preserved 1.0 h; new strata 1.0 h, shared round-robin |
| Stage 1D, 60 s limit | 1.0 h | round-robin over strata |
| Stage 4, 60 s limit | 3.0 h | round-robin over strata |
| Stage 5, 60 s limit | 0.5 h | |
| Total | 11.0 h | |

**Rationale.** The figures use the AMEND-2 costs and the timings of the design probe (§C11).
- **R1 under AMEND-2.** The 3,130 R1 instances labelled `monomial` or `uninformative` used 102 s in all, about 0.03 s each. 98% of the grid's CPU (20,169 of 20,618 s) went to the 337 instances that reached the 60 s limit: 302 at the LP and 35 at the label stage.
- **R3 and R4 in the probe.** The 12 R3 and R4 instances sampled classified in at most 0.04 s each.
- **R2 in the probe.** Three of the four R2 instances sampled ($C_3$, $q=3$, $|X|=729$) did not classify within 4 s, of which about 2.7 s is model construction. The R2 cap of 0.5 h gives its 104 instances about 17 s each.
- **Worst case without caps.** With every new instance at 10 s, stage 1 would cost about 26.8 h, so the stratum caps, not expectations, bound it.
- **Stage 2.** The R1-preserved cap of 1.0 h covers the 3,485 instances at the pre-freeze estimate of about 1 s each; where the signed reading is false, P1 decides the pointwise column without search.
- **Stage 4.** 302 preserved candidates at 60 s would cost about 5 h by themselves. With round-robin, and the preserved candidates last in the R1 stratum, the new strata get LP time first.
- **What the figures rest on.** These timings come from 20 instances, not a representative sample, and no family is assumed cheaper than R1 except as the probe shows. The caps hold whatever the costs turn out to be.

**Unspent budget.**
- Within a stage, a stratum that finishes under its cap releases the remainder to the strata of that stage still running, shared equally.
- When a stage finishes, its remainder passes to the next stage in the order 1, 2, 1D, 4, 5.
- No stage starts before the previous stage has finished or reached its cap, so breadth precedes depth.
- The reserve is not released to the stages.

**Hard stop.** Reaching the total is a stop. At the stop:
- the records written so far are kept;
- running tasks are terminated and recorded as `stopped`, counted with the not-run instances and not as undecided;
- the summary is produced from the reserve.

The summary lists, per stratum and stage, the counts completed, undecided, stopped and not run, and the not-run instances in their queue order. It renders the coverage-qualified verdict of §C10 over green controls.

The plan's other stops stand:
- a failed control;
- a Lean build, axiom or tactic failure;
- free disk below 500 MB;
- a contradiction with the preserved results;
- a hypothesis outside PLAN §3;
- an outcome that would alter the posit ledger;
- a step outside the authorization.

## C10. Decision rule and changed rulings

**Verdict generation.** The frozen code generates the verdict text from the measurements, and only when every control is green.
- Every verdict line begins with the coverage of stage 1: "over $n$ of 13,136 instances (3,485 preserved, $n-3{,}485$ new); $u$ undecided at stage 1; $m$ not run or stopped".
- It then names the coverage of each stage the line uses, with that stage's selection rule: the C3.1 seeded model order for stages 1, 2 and 1D, and the (`n_rays`, `dimQ`) order of §C6 for stages 4 and 5.

**Permitted conclusions (Q7, approved; owner table, #914 comment 7497206022 (`amaybaum`, 2026-12-07T21:49:21Z)).** The verdict text generator follows this table exactly, per family and per label:

| Evidence | Permitted conclusion | Generated text |
|-|-|-|
| One certified instance | Existence within the stated family | "[label] exists in [family] (witness: [instance])" |
| Incomplete search with no witness | Not found within the investigated subset | "[label] not found within the investigated subset of [family] ([coverage])" |
| Complete search with undecided instances | Unresolved | "[label] in [family]: unresolved ($u$ undecided)" |
| Complete, fully decided search | Family-wide conclusion permitted | "no [label] in [family]" |

Definitions used by the generator:
- **Certified.** For a reading made under AMEND-3, it rests on a stored exact certificate accepted by the independent checker; a preserved AMEND-2 reading counts as certified by its AMEND-2 check (§C6).
- **Complete search.** Every A6 instance of the family either completed each stage on which the label depends or reached that stage's per-instance limit (`undecided`), with none not run or stopped:
  - stage 1, for `mixing`, `classical-noisy` and `stochastic`;
  - stage 1 for every instance and stage 4 for every `mixing` instance, for `nonclassical` and `simplex-embeddable`;
  - stage 5 as well, for a representability head.
- **Fully decided.** Complete, with no instance `undecided` at any of those stages.
- **Rows 2–4 apply only without a witness.** A witness always gives row 1.
- **`none in the class`.** Needs row 4 for every family, and the K-reach conditions of PLAN §6.
- **`nonclassical` sources (Q6, yes).** Rows 1 and 4 rest on exact LP certificates and on certified S3 readings under the kernel-checked T-full, each reported in its own source column. An uncertified numerical result counts toward no row.

The table applies prospectively to AMEND-3 only. AMEND-2's historical incomplete outcome is preserved as recorded in `RESULT-AMEND2.md`, which renders no verdict, and is not re-rendered under this table.

- **No extrapolation.** No count, proportion or label is extended from the instances run to the full grid or to rules outside it. Proportions over a subset are reported descriptively and carry no statistical inference.
- **Precedence.** The unit verdict is B6's precedence applied to the completed instances. B6's clause "labels above the stated one are not excluded" is extended to cover not-run and stopped instances as well as undecided ones. A family not reached in stage 1 reads `reach-undetermined` for every label (PLAN §6 K-reach).
- **Stage 3 readings.** `simplex_by_theorem` (S2) and `nonclassical_by_S3` (S3) are reported in their own columns, per family, beside the LP sub-labels. By the Q6 ruling, a certified S3 reading under the kernel-checked T-full enters the sub-label, the B6 precedence and K-reach alongside exact LP certificates. This supersedes the LP-only ruling of #914 comment 7488014461 for AMEND-3 only. S2's field never enters a `mixing` rung.
- **Reach.** PLAN §6 Reach stands. No label bears on H0 or W6 except a native `Born-type candidate` without `kinematic-2` or `represents`. Under the Q4 ruling, such a head is stated as a representability finding, never as quantum nonclassicality or physical selection of the Born rule.

**Template.** Each family line is built from the table's generated texts, then the counts. The form, with Q6 answered yes:
- "Over [coverage], [family] supplies [no non-monomial action found / classical-noisy (simplex by theorem: $s$) / stochastic / mixing: $k$ instances, of which simplex-embeddable $a$, nonclassical $b$ (by LP $b_1$, by S3 $b_2$), undecided $c$]; record classes: signed/pt/prep [counts]; representability classification, reported separately from classicality and not a nonclassicality or Born-selection reading: exponent heads [counts]; G1: proved; G2: refuted (`g2_bij_counter`); reach: [per family]."

**Rulings and plan clauses this amendment changes, with their status.** Rows tied to Q1–Q5 and Q7 are approved (#914 comment 7497206022 (`amaybaum`, 2026-12-07T21:49:21Z)). Rows tied to Q6 are approved (#914 comment 7497446915 (`amaybaum`, 2026-12-07T21:59:20Z)), for AMEND-3 only.

| Clause | Current text | Change | Question and status |
|-|-|-|-|
| Owner ruling, #914 comment 7488014461 ("Option (a): use the exact LP alone"); AMEND-2 B3 ("decided by the exact linear program of §6 alone, for every `mixing` instance") | the sub-label is decided by the LP alone | `nonclassical` may also be read from T-full (S3) | Q6, approved |
| AMEND-2 B3 ("K-reach records for `simplex-embeddable` and `nonclassical` use LP decisions only") | LP only | S3 readings count toward K-reach | Q6, approved |
| AMEND-2 B3 (the sub-label applies to `mixing` only) | no sub-label on `classical-noisy` | unchanged: S2 is a separate field, outside the sub-label and B6 | none |
| B1 ("Per-instance timeout: Retain 60 seconds") | 60 s per instance | 10 s in stages 1 and 2; 60 s in stages 1D, 4 and 5 | Q2, approved |
| B5 (one budget per instance, covering every stage) | one 60 s budget per instance | one budget per stage per instance; at most 10 s each for stages 1 and 2, 60 s for the stage 1D reruns, and 60 s each for stages 4 and 5 | Q2, approved |
| B13 item 1 ("Share the instance's 60-second budget") | the checker shares the instance's 60 s budget | the checker shares the stage's budget | Q2, approved |
| B13 item 3 | total 6 h | 11 h, a hard limit | Q1, approved |
| B13 item 4 (columns under one separate 60 s limit) | 60 s | 10 s in stage 2, 60 s in stage 1D | Q2, approved |
| AMEND-2 B3 ("No floating-point computation enters the run") | exact only | I1: floating point proposes and never decides | Q3, approved |
| B13 item 2 (stage order) | the instance reads undecided from the first uncompleted stage | stage 5 may run after an undecided stage 4 | Q4, approved |
| PLAN §7 (900-line Lean limit) | one file | a second file of at most 500 lines | Q5, approved |
| B6 and the frozen code's rule of no verdict on an incomplete grid (`RESULT-AMEND2.md` §1–2) | no verdict | the owner's four-row table above, for AMEND-3 only | Q7, approved |

Unchanged:
- B13 item 2's preservation of completed, certified stages.
- B13 item 4's separate reporting of `RecMono`, `RecMono⁺pt` and `RecMono⁺prep`.
- B13 item 5's control.
- B13 item 6's exclusion of controls.
- B13 item 7's grid: no search expansion.

## C11. Pre-freeze design measurement

**Purpose and scope.** The probe was made to set the budget, as the drafting brief permits: at most 20 instances, under 5 CPU minutes, under `nice`, at the AMEND-2 code (`14f1186f`), using `classify` without the checker. It is design evidence, not a result.
- **Size.** 20 instances, 172 s CPU, plus one timing of model construction (R2, $(a,c)=(0,2)$, $C_3$, $q=3$: 2.7 s, $|X|=729$, 381 history classes, readout dimension 213).
- **Labels seen before the freeze.** 17 of the 20 instances finished classification within the probe's limits, and their labels were seen. Four of them are preserved R1 instances, all `mixing`. Thirteen are new instances: 12 of R3 and R4 and one of R2, each `monomial` or `uninformative`.
- **No sub-label seen.** No LP finished, and no floating-point LP was run on any instance.
- **Use of the probe.** The caps of §C9 rest on the timings only. The probe instances run in the grid like any other instance, and no probe output is reused as a result.

| Instances | Measurement |
|-|-|
| R1b 139 ($d=7$, 16 rays), R1b 112 ($d=10$, 20 rays), R1b 16 ($d=8$, 24 rays); AMEND-2 LP-undecided | label stage 0.05–0.24 s; double description of both dual cones at most 0.04 s, with 36, 252 and 72 generators per cone (1,296, 63,504 and 5,184 columns); the exact LP had not finished when the 40 s probe limit was reached |
| R1a 2 ($d=14$, 60 rays); AMEND-2 LP-undecided | label stage 1.17 s; the double description of the state-dual cone did not finish in the rest of the 40 s probe limit, and the LP never started |
| 4 each of R2, R3, R4/X, R4/E, drawn by `random.Random(1059).sample` per family from `all_instances()` | R3 and R4: 12 of 12 classified in at most 0.04 s; R2: one $P_2$ instance in 0.01 s; three $C_3$, $q=3$ instances not within 4 s, model construction included |

**Toy checks of the I1 interface (SciPy 1.18.1; toy LPs only, no grid instance or fragment).**
- **Infeasible toy LP.** A three-variable LP with $b=(1,1,-1)$: the phase-I `highs-ds` solve returned an optimum of 1, and $z=-$`eqlin.marginals`, rationalized, passed the exact Farkas check.
- **Feasible toy LP.** With $b=(2,2,2)$: optimum 0, with a basic solution.
- **Fabricated infeasibility claim.** A dual fabricated for the feasible toy LP failed the exact check, as it must.
- **Thread option.** Passing `threads: 1` through `linprog` options made a trivial LP return status 4 ("HiGHS Status 0: Not Set"), while `time_limit` and `presolve` were accepted.
- **CPU against wall time.** One phase-I solve of a synthetic LP at the probe's largest size: 100 rows and 63,504 columns, integer entries uniform in $[-3,3]$ drawn by `numpy.random.default_rng(1059)`, plus the 200 artificial columns. With `highs-ds`, `presolve` on and a 120 s time limit, on a 4-core machine, it returned status 0 with optimum 0, in 8.94 s CPU and 9.01 s wall (ratio 0.99). It used no grid instance or fragment, and is design evidence only. It bounds no grid LP's cost, whose matrices are structured and of other sizes.

## C12. Owner questions and rulings

Rulings at #914 comment 7497206022 (`amaybaum`, 2026-12-07T21:49:21Z), quoted in its table:

| Question | Ruling |
|-|-|
| Q1 Total CPU | "11 hours"; "Treat 11 hours as a hard limit, not a guarantee of completion." |
| Q2 Per-stage limits | "Accept 10 seconds" (first pass); "Retain 60 seconds" (retry, LP and exponent) |
| Q3 LP implementation | "Floating-point proposals with exact certification" (I1), under the three conditions quoted in §C6 |
| Q4 Stage 5 decoupling | "Allow, with separate classifications" (§C7) |
| Q5 Lean file | "Approve up to 500 lines"; shortcuts proved before use (§C5) |
| Q7 Verdict rule | the four-row table (§C10), prospective to AMEND-3 only; AMEND-2's incomplete outcome preserved |

**Q6, structural readings: yes** (#914 comment 7497446915, `amaybaum`, 2026-12-07T21:59:20Z). Quoted:

> A kernel-checked S3 nonclassicality result should count toward the verdict alongside exact LP results.
>
> If the theorem's hypotheses are certified for the instance, there is no scientific reason to repeat the classification using an expensive LP.
>
> Report the evidence separately:
>
> | Classification source | Counts toward verdict |
> |-|-|
> | Exact LP certificate | Yes |
> | Kernel-checked S3 theorem with certified hypotheses | Yes |
> | Uncertified numerical result | No |
> | S2 preparation-side classification | Separate field, as planned |
>
> Approve S3 readings for the mixing sub-label, B6 precedence and K-reach. This explicitly supersedes the earlier LP-only ruling for AMEND-3.

- An S3 reading whose hypotheses are certified for the instance, and whose lemma T-full is kernel-checked, sets the sub-label `nonclassical` and enters the B6 precedence and K-reach. It is reported in its own source column, and the candidate does not go to the LP.
- An uncertified numerical result counts toward nothing.
- S2's `simplex_by_theorem` stays a separate field.
- The ruling supersedes the LP-only ruling of #914 comment 7488014461, and B3's LP-only rule for K-reach, for AMEND-3 only.
- Wherever S3 and the LP both decide one candidate, as in the controls of §C8, a disagreement is a K-exact control failure and a stop (§C6).

No owner question remains open.

## §A.42 item 8

| Reference | Used for | Classification |
|-|-|-|
| BORN-NAT record at `14f1186f` (`PLAN.md`, AMEND-1, AMEND-2, `RESULT.md`, `RESULT-AMEND2.md`, `amend2/`, `comp/`, `lean/BornNat.lean`) | preserved results (C2), code and controls changed or kept, kernel results | support off `main`: in this record's history, lands with it |
| BORN-PHYS `644b914f` and its ancestors | as in the plan and `RESULT-AMEND2.md` §8 | as there |
| Mathlib `image_extremePoints`, `LinearMap.image_convexHull` (in the pinned Mathlib of `verification/lean-mathlib`) | T-orb | support on `main` (the pinned dependency) |
| Schmid et al. 2021; Selby et al. 2024; Mazurek et al. 2016 | the LP criterion; the full-effect-cone result behind S3; B4 expectations | external published sources |
| SciPy (`linprog`, HiGHS dual simplex), I1 | floating-point proposals only | external software; version pinned in the recipe; never support for a reading |
| Independent reviews of this amendment, cycles 1 and 2 (session records) | findings addressed here | provenance |
| #914 comments 7496243885, 7496316519, 7497206022, 7497446915 | drafting authority, stage objectives, rulings on Q1–Q5 and Q7, the Q6 ruling and the approval for freeze and execution | provenance |
| #914 comments 7488014461, 7489559802, 7463668990; #1059 comment 7495731174 | rulings changed or kept, Goal link, stop report | provenance |
