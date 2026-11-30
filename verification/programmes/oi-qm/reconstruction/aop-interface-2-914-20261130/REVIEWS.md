# Independent reviews of AOP-INTERFACE-2

The full texts of the independent non-author model reviews of this unit, in the order delivered, as each reviewer returned it to the coordinating session. A review is evidence of model review, not independent mathematical verification (§A.46 item 8).

**Redactions (§A.42 item 4).** None.

**Normalizations.** 32 headings inside the reviews are demoted by two levels. No other character of a delivered text is changed.

***

## 1. Plan review: plan rev0 at `0e2cdf38`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 16:50 UTC.

#### Review: AOP-INTERFACE-2 plan rev0 (`0e2cdf38`, PR #1682, D = `dac20314`)

**Verdict: REVISE.** The core design is sound and on-mandate: mechanisms come before their mathematics, a strictly restricted candidate is included, the controls come before the verdicts, and the labels are generated from recorded cells. Five defects need fixing before execution approval. The two that most change what the unit can conclude are R3 and R4: as written, the labels can yield a favourable-sounding verdict that only restates the baseline, or drop to INCONCLUSIVE when the situation is in fact determinate. I made no writes; I read GitHub with `gh api` GET only.

##### 1. Kernel baselines (EVIDENCE §2), checked at `dac20314`

All cited identifiers exist. The corrections needed:

- **B-EFF misattributes the conditionality.** `maxConeOf_sharpFamily` (EffectSpace.lean:549) needs only `0 < d`; it is unconditional. OG-1's four hypotheses make the sharp family *available*, through `sharpFamily_subset_avail` and `cone_of_orbit` (:560). The available-family equality is `maxConeOf_avail_eq` (:572), which also needs `EffectsOn`.
- **Bridges for any Ω.** `nativeGate_of_cone_eq` and `entangling_of_cone_eq` (K1Bridge.lean, §B) take only the cone equality `maxConeOf avail = maxCone Ω`, for any Ω. DIM-1 therefore consumes exactly W-CONE (plus `EffectsOn`); the four hypotheses are one route to it, not the requirement.
- **B-DENSE line number.** `maxConeOf_avail_eq_of_dense` is at DenseOrbit.lean:243; line :307 is `three_of_nativeGateOf_dense`.
- **B-OG location.** `isEmpty_drivability_of_finite_orbits` is in OrbitNormalization.lean:124, not OrbitGeneration.
- **Main line citations.**
  - The coupling-graph causal cone is defined at Main:370, not :220.
  - Main:364 contains no "FP-5". No FP-n label exists anywhere on `main`.
- **Is "a strictly restricted sharp/dense family suffices for DIM-1's cone" already on `main`?** Yes, with these hypotheses: Ω = `eball d`, `0 < d`, `EffectsOn avail`, and either
  - the sharp family ⊆ avail (by composing `maxConeOf_sharpFamily`, `maxConeOf_anti` and `maxConeOf_fullEffects`, a trivial step but not one named theorem), or
  - OG-1's four hypotheses, with `BoundaryTransitive` or `DenseBoundaryOrbit`.

  Strictness on `main`:
  - `not_fullEffects_of_orbit`: the sharp family with the unit is not mixing-closed and not full.
  - `countable_seedOrbit_cone`: a countable family. That it is not full follows from cardinality and is not stated in the kernel.

  The `eball d` body and the `W d` carrier remain premises throughout.
- **O-ACC2 row (EVIDENCE §3) is stale.** `o-acc2-914-20261130/PRESERVATION.md` on `main` records a report review of ACCEPT-WITH-NITS and preservation under §A.46 item 8. The row should say "preserved paper result (model-reviewed), scope: laws invariant under the rule and translations".

##### 2. S2.0 and the ladder

- **"FP-4 ⇔ W-EXT and MIX" is false as written**, because W-EXT asks only for membership in the closure of E_M.
  - Counterexample on the disk: E_M = conv({0, u} ∪ {sharp effects in rational directions}). This set is convex, contains 0 and u, and is closed under complement, since the complement of `sharp_b` is `sharp_{-b}`. Every extreme effect lies in its closure. But an irrational sharp effect is extreme, so it is not in the convex hull of other effects; FP-4 fails.
  - The correct finite-dimensional statements:
    - (a) ext(Eff) ⊆ E_M and E_M convex ⇔ FP-4, by Minkowski/Carathéodory; no Krein–Milman closure is needed.
    - (b) ext(Eff) ⊆ cl(E_M) and E_M convex ⇔ cl(E_M) = Eff.
  - Both are textbook results, so S2.0 is not a gem candidate.
- **A cheap exact fact that makes the ladder well-defined.** For closed cones in finite dimension with `EffectsOn`: W-CONE ⇔ cl cone(E_M) = the effect cone C* ("conic FP-4").
  - Proof sketch: if the cone K is strictly smaller than C*, then K* is strictly larger than C. Take x ∈ K* \ C and y ∈ C with u(y) > 0. Then x⊗y lies in `maxConeOf E_M` but not in `maxCone`.
  - Consequences: W-SHARP ⇒ W-CONE on the ball, W-DENSE ⇒ W-CONE, and W-EXT ⇒ W-CONE. (The maximal point of an effect-set ray is extreme.)
- **Ladder rows not well-posed as rows:**
  - MIX is a closure condition, not a weakening of FP-4. On its own it is strictly weaker only trivially, and should not be eligible for label 3.
  - "Coarse-graining" is undefined for a bare effect set; it should become closure under complement and sub-convex combinations.
  - W-EPS equals the closed form (b) when E_M is the union of the stages.
  - W-SHARP, W-DENSE and W-CONE are defined only for `eball d` and `W d`.
- **Extreme effects** are tractable on the ball: {0, u} ∪ sharp effects, consistent with `fullEffects_eq_unitSpan`. Extremality itself is not kernel-stated. On polytopes the extreme effects are finite but not in general just the facet effects.

##### 3. Mechanisms

- The six mechanisms are physical and stated before their mathematics. The [CMP] tagging is adequate, and two strictly restricted candidates are included (IM-FIN; ORB without RAND).
- **IM-ORB is under-guarded.** Neither G_avail nor R_nat is fixed in advance, so X-TUNE is avoidable only by post-hoc judgement.
- **Under the stated access, the ceilings (B-CEIL) force permutation, i.e. classical, statistics for every mechanism.** Any non-classical S_M therefore needs a named extension. This is expected, not a defect, but it should be stated so the outcome space is honest.
- **C-POLY/K-POLY's polytope claim needs its hypothesis.** It holds when the stage's full configuration space, hidden part included, is finite: S_M is then the linear image of a simplex. A finite E_M alone does not make S_M a polytope.

##### 4. Labels

- **First-match order** (2 → 3 → 4 → 5 → 6) is consistent, and label 4 ranks correctly after REPLACEABLE. There are two problems:
  - **Fall-through.** A route to FP-4 or W that adds a non-control premise lands in INCONCLUSIVE although the situation is determinate. Examples: IM-REC's non-invariant law, or COND's "prepared joint input supplied". If carried native-source conditions count as "added premises", labels 2 and 3 become unreachable for every mechanism, since all of them need preparations.
  - **Baseline re-derivation.** If the K1-BRIDGE and dense forms count as "selections" whose members include OG-1's four hypotheses, then IM-ORB with the K∞-Trans group yields FP-4-REPLACEABLE simply by restating K1-BRIDGE-1.
- **V4′ is not a control premise.** IM-ORB's own form supplies it, so it should be removed from label 4's list.
- **Label 3's "eligible at PARTIAL or better" is undefined.**
- **FP-4-JUSTIFIED by triviality.** "Non-polytope" excludes C-BIT and C-GBIT at Λ-F, but not a classical Λ-C limit. Under the stated access, IM-COUP+RAND taken as a union over stages gives an infinite simplex on which closed FP-4 holds trivially. The guard needs "not a simplex" and "is the state space the located selection consumes".

##### 5. Controls

- C-BIT is correct: its extreme effects are 0, u, s and 1−s.
- C-GBIT is correct. I verified it by vertex enumeration of the slice p+s = q+r of [0,1]^4: the extreme effects are exactly 0, u, x, 1−x, y, 1−y.
- C-AXIS, C-SHARP and C-DENSE are genuine kernel known answers and void the right verdicts.
- C-QM is correctly a comparator only.
- **Missing:** a countercontrol for the classical-limit triviality in §4.
- **C-BOX** is marked "unmarked unless confirmed" and protects only boxworld cells, which no label needs. Cut it.

##### 6. Proportionality (§A.41)

The plan is heavier than the result can need: 6 mechanisms, 5 combinations, 8 rows, clause-level Q1/Q3/Q4, 4 selections and 12 controls. Suggested cuts:
- Drop C-BOX and Q-NS.
- Collapse W-SHARP and W-DENSE into W-CONE using the lemma in §2.
- Decide every stated-access cell by citing the ceilings, one line each.
- Make the COUP+REC+COND+ORB+RAND combination conditional on COND being needed for preparations.
- Drop S2.0 from the gem candidates.

##### 7. Q-NS and the owner questions: recommended defaults

1. Approve execution only for the revised commit.
2. Keep label 4 distinct and ranked after REPLACEABLE, generalized per R4.
3. Remove Q-NS from this unit. It is composition, it enters no label, and BRIDGE-2's L10 (PR #1681, `4146c6b6`) already tracks no-signalling. Record it as a lead on #914 rather than assigning it to BRIDGE-2, which integrates and does not derive.
4. Confirm the operational-quotient convention, with R5's requirement on Q-SURV.
5. Confirm the literature bound.
6. Proceed with AOP-KIN held as provenance only, conditional on R1.

##### 8. §A.42 item 8 trace and non-duplication

- **There is a gap.** The trace classes AOP-KIN as "provenance; no verdict rests on it". But the controls and rules use content defined only there:
  - C-POLY's support is "K-POLY".
  - IM-RAND's preserved result is "J-MIX's known answer".
  - FP-1, FP-3, FP-5, Σ_MM, Σ_CDP, PK-*, CP-SUBS and I-1…I-6 are used.

  None of these is defined on `main`. `git grep FP-4` at D returns nothing.
- **Non-duplication is clean.** BRIDGE-2's L6 defers I-FP4 to this unit, and L13 defers complex structure to COMPLEX-PHYS. Nothing here touches the complex structure.

##### Required changes

- **R1. Close the §A.42 item 8 gap.**
  - Change: restate in PLAN, from primary sources (Masanes–Müller requirement numbers, or a proof), every AOP-KIN-defined item the plan uses (FP-1/3/5, Σ_MM and its member list, Σ_CDP, J-MIX, K-POLY with its finiteness hypothesis, I-1…I-6).
  - Acceptance: a grep of PLAN and EVIDENCE for each label finds its definition in the unit, and §10 has no off-`main` support.
- **R2. Fix S2.0 and the ladder.**
  - Change: replace "FP-4 ⇔ W-EXT and MIX" with forms (a) and (b) from §2, and add FP-4-cl (cl E_M = Eff) as a row. Add the W-CONE ⇔ conic-FP-4 statement as an S1 exact-algebra item. Add a "Relation" column giving the implication graph: FP-4 ⇒ W-EXT ⇒ W-CONE; W-SHARP ⇒ W-DENSE ⇒ W-CONE on the ball; W-EPS = FP-4-cl for union-of-stage E_M. Define MIX's operations and make MIX ineligible as label 3's W.
  - Acceptance: every row's relation to FP-4 is stated, each with its proof source or "to prove in S1".
- **R3. Freeze the member set of each located selection.**
  - Change: list the member premises of Σ_MM and of DIM-1 (with `maxCone` = FP-4). Treat K1-BRIDGE-1 and KTRANS-DENSE-1 as baselines that show W-CONE suffices, not as selections whose members include the OG-1 hypotheses or the dense hypothesis.
  - Acceptance: IM-ORB with a K∞-Trans or dense group provably falls to label 4, not 3. Label 3 cannot fire from EVIDENCE §2 alone; add this as a stated check in the pressure test.
- **R4. Close the fall-through and fix label 4.**
  - Change: rename label 4 FP-4-REDUCED-TO-PREMISE, with the sub-type control or sourcing. Its premise list is K∞-Trans, `DenseBoundaryOrbit`, (iv), plus the named native-source conditions; remove V4′. State that native-source stops which every mechanism shares (prepared input) are carried as a uniform qualifier on all labels, not as "added premises", unless the selection's member list excludes preparation. Define "eligible" (Q1 INDEPENDENT and Q3 ≥ PARTIAL).
  - Acceptance: a written case table shows that every combination of {premise added: none / control / sourcing} × {W or FP-4 induced: yes / no} maps to exactly one label.
- **R5. Close the triviality route to label 2.**
  - Change: replace "non-polytope" with "not a simplex (finite or infinite), and equal to (or mapped, by a stated map, onto) the state space the located selection consumes". For DIM-1 that is `eball d` with `d ≥ 2`; for Σ_MM it is a state space satisfying Requirement 4. Add a countercontrol C-CLASS: the stated-access union over stages gives a classical limit where FP-4-cl holds and label 2 must not fire.
  - Acceptance: C-CLASS is in §5, voids every FP-4-JUSTIFIED verdict, and the Q-SURV cells name the map.
- **R6. Fix IM-ORB's admissible inputs in advance.**
  - Change: R_nat is the configuration-cell readouts of R. The admissible G_avail are only (a) the stated-access group and (b) each named control premise of #914 rows 6, 8 and 9, taken as a hypothesis.
  - Acceptance: §3 lists these sets, and the TARGET-CHOSEN flag tests membership in them.
- **R7. Proportionality and Q-NS.**
  - Change: remove Q-NS and C-BOX, merge rows as in R2, and settle stated-access cells by citing the ceilings.
  - Acceptance: the §5 table and §4 question list shrink accordingly, and owner question 3 is answered by the plan's own default.

##### Nits

- Correct the B-EFF, B-DENSE, B-OG and Main:220/:364 citations, and the O-ACC2 status row (§1 above).
- C-POLY: state the hypothesis that the full stage configuration space is finite.
- Q-RED: require the seed to be extreme and record whether the extreme effects form one G-orbit. That is what decides W-EXT from Requirement 4.

***

## 2. Delta review: plan rev1 at `e48deb16`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 16:56 UTC.

**Delta review: AOP-INTERFACE-2 plan rev1 (`e48deb16`) against rev0 (`0e2cdf38`), PR #1682. Read-only; GitHub read with `gh api` GET only.**

**Verdict: REVISE.** Rev1 resolves R1, R2, R3, R6 and R7 and every nit. It resolves R4 and R5 only in part: the new case table has a route by which a trivial classical cell yields FP-4-REPLACEABLE, and that alone decides the unit's label. Three targeted fixes (R8–R10) are needed; nothing else needs to reopen.

##### A. Resolution of R1–R7 and the nits

1. **R1 (off-`main` definitions): resolved.** §0 restates FP-1 to FP-5, Σ_MM and its members, DIM-1's members, Σ_CDP, J-MIX, K-POLY, I-1 to I-6, eligibility and the levels from primary sources. The §10 trace has no support off `main`.
   - Nit: Hardy's Axiom 1 is about probabilities as relative frequencies, not mixing. Barrett §II is the better source for FP-1.
   - Nit: K-POLY's last clause ("acts continuously and transitively on at most one pure state") is garbled. Intended: a finite group admits no continuous transitive action on more than one pure state. Also, a finite configuration space alone makes S_M a polytope, as the linear image of a simplex, so "finitely many preparations" is redundant. It is harmless.
2. **R2 (S2.0 and the ladder): resolved.**
   - Items (a)–(c) are correct, and the false rev0 equivalence is withdrawn.
   - C-DISK is a correct known answer. I re-checked it: E_M is convex, contains 0, is closed under complement (since u − sharp_b = sharp_{−b}) and under sub-convex combinations. Its closure is all of Eff. FP-4 fails, because an irrational-direction sharp effect is extreme and so not in the convex hull of other effects.
   - Nit: the step "W-DENSE ⇒ W-CONE" for a bare E_M is a paper continuity argument. The kernel has it only in orbit form (`maxConeOf_avail_eq_of_dense`). The Relation column should mark it "S1, paper".
3. **R3 (frozen member sets): resolved.** Σ_MM and DIM-1 members are frozen. K1-BRIDGE-1 and KTRANS-DENSE-1 are baselines, not selections. The §7 pressure test checks that no baseline hypothesis is counted as a member.
4. **R4 (fall-through and label 4): partly resolved.**
   - Resolved: the uniform qualifier; the control and sourcing added-premise kinds; the removal of V4′; the definition of "eligible".
   - New defects in the case table: see R8 and R9.
5. **R5 (triviality guard): partly resolved.** The guard and C-CLASS are added, but they protect label 2 only; see R8.
6. **R6 (IM-ORB inputs fixed in advance): resolved.** The admissible G_avail sets (a), (b) and (c) are frozen, and TARGET-CHOSEN tests membership in them.
7. **R7 (proportionality): resolved.**
   - Q-NS is out of scope and recorded as a lead for #914.
   - C-BOX is removed.
   - Stated-access cells are settled by the ceilings in one line.
   - The fifth combination is conditional on COND being needed.
   - W-SHARP and W-DENSE are kept as rows anchored to their controls; that is acceptable.
8. **Nits from the first review: all resolved.** B-EFF (:374, :560, :572), B-DENSE (:243 and :307), B-OG (OrbitNormalization.lean:124), Main:370, the O-ACC2 row, the extreme seed in Q-RED, and C-POLY's hypothesis.

##### B. Required changes

**R8. Close the trivial route to label 3.**
- The defect: in the case table, cell (A) with no added premise sends a cell that fails the triviality guard to label 3. The table also never requires the selection's other frozen members to hold on the mapped S_M.
- A concrete case: COUP+ORB+RAND under the stated access induces a classical bit. That gives FP-4 trivially, which is MM-5's use, with no added premise. The guard fails (simplex), so the cell is labelled FP-4-REPLACEABLE for Σ_MM, although MM-4 fails on a segment.
- Under §6's first-match rule, that one cell sets the unit's label to 3. C-CLASS's known answer, "label 2 must not fire", passes while this happens. The pressure test's guard check is not wired into the table.
- Change:
  - A cell enters columns (A) or (B) only if, on S_M or its stated map, every frozen member of the selection other than D-EFF or MM-5 holds. Otherwise the cell is recorded as "selection not applicable" and is not entered in the table.
  - A cell that fails the triviality guard goes to that same "not applicable" record, never to label 3.
  - C-CLASS's known answer becomes "neither label 2 nor label 3 fires".
- Acceptance: §6's table states the survival condition. C-CLASS's row reads "labels 2 and 3 do not fire". The §9 K4 row lists, for each (A) or (B) cell, the members checked on the mapped S_M.

**R9. The unit's label must not hide undetermined cells.**
- The defect: "the first of labels 2–4 that some cell reaches" can report label 4 while another cell is still undetermined and could reach label 2 or 3.
- Change:
  - Report the label for each selection as well as the unit's label.
  - Label k is reported for the unit, or for a selection, only if no undetermined cell could reach a label lower than k. Otherwise the result is INCONCLUSIVE, naming that cell as the deciding unknown.
  - Also fix the tautology in label 5: "every located FP-4 use is located" should read "every selection's FP-4 use is located".
- Acceptance: §6 states the no-lower-undetermined condition, and §9 K4 lists the label for each selection.

**R10. Correct the AOP-KIN status (a required fix, though a trivial one).**
- EVIDENCE §1 ("Self-described as 'awaiting independent non-author review'") and PLAN §11 OQ-5 are stale.
- The owner accepted AOP-KIN r1 at `442fca84`: #914 comment 7284442008 (posted 2026-11-30T16:18:04Z by `amaybaum`) quotes the owner: "AOP-KIN: Accept the result at `442fca84` with the QM-SELECTED-MODULO verdict and all documented qualifications. Do not adopt FP-4." That predates rev0.
- I classify this as required rather than a nit. OQ-5 asks the owner to decide something they have already decided, and a status line misstates a recorded decision (§A.27, §A.42 item 7). It changes no definition or verdict.
- Change:
  - EVIDENCE §1: state "accepted by the owner at `442fca84` (#914 c.7284442008, 2026-11-30T16:18:04Z), FP-4 not adopted; off `main`, so provenance only".
  - PLAN §11: delete OQ-5's question and keep its default for spatial no-signalling as a statement.
  - §10: add c.7284442008 as provenance.
- Acceptance: a grep for "awaiting" or "review is pending" about AOP-KIN returns nothing.

##### C. The writer's three judgement calls

1. **(A) with a PARTIAL clause maps to label 3: acceptable only with R8 and one wording fix.**
   - With strict weakness no longer a condition, label 3 now covers two different findings: FP-4 induced with weaker support, and FP-4 replaced by a strictly weaker row.
   - The output already names the induced row and whether E_M is strictly restricted, so the information survives.
   - But the verdict text must not say "replaceable" when the induced row is FP-4 itself. Require the verdict text to read "FP-4-REPLACEABLE (row: FP-4, support PARTIAL)" in that case.
   - This is a nit if R8 is applied; without R8 it is part of the defect.
2. **Existential unit label, universal label 5: sound in principle.**
   - The question "can some fixed mechanism justify or replace FP-4" is existential, so labels 2–4 are existential and label 5 is universal.
   - It needs R9's guard against undetermined lower-label cells and the per-selection labels.
3. **Dropping the unrecorded owner quote about FP-4: correct.**
   - An owner statement that automation relies on must be quoted with author and time from a record (§A.42 item 7; §A.51).
   - The scope text it does keep is verified: #914 c.7285179493 (`amaybaum`, 2026-11-30T16:45:27Z) quotes it exactly.

##### D. Other remaining nits

1. **W-BIT's Relation cell.** It should read "FP-4 ⇒ W-BIT; MM-5".
2. **Q-W witness definition.** Defining the witness as "not in E_M" (no closure) is consistent with FP-4. Record separately whether the witness is also outside cl E_M, which bears on FP-4-cl.

***

## 3. Targeted re-review: plan rev2 at `6d733e56`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 17:04 UTC.

**Targeted re-review: AOP-INTERFACE-2 plan rev2 (`6d733e56`) against rev1 (`e48deb16`), PR #1682. Read-only; GitHub read with `gh api` GET only.**

**Verdict: ACCEPT-WITH-NITS.** Nothing blocks acceptance. R8, R9, R10 and every earlier nit are resolved. The owner's three-tier requirement is implemented, and labels 2–4 require tier (γ). All three judgement calls are sound, and the coordinator's edit is correct. The three nits below can be applied at execution without another review.

##### 1. R8, R9, R10 and the earlier nits

1. **R8: resolved.**
   - Applicability (i)–(iii) now gates the case table. Condition (iii) checks every frozen member other than the effect member on the mapped state space, and names MM-4 on a segment as the not-applicable example.
   - A cell that fails the guard is recorded as not applicable and reaches no label.
   - C-CLASS's known answer is now "neither label 2 nor label 3 fires", and it voids every label-2 and label-3 verdict.
   - The trivial classical route to FP-4-REPLACEABLE is closed.
2. **R9: resolved.**
   - Undetermined cells are defined, each lists the labels it could still reach, and they are reported per selection and for the unit.
   - A selection or the unit gets label k only if no undetermined cell could reach a lower label; otherwise it is INCONCLUSIVE, naming that cell.
   - The label-5 tautology is fixed.
3. **R10: resolved.**
   - EVIDENCE §1 quotes #914 c.7284442008 (`amaybaum`, 2026-11-30T16:18:04Z) correctly; I checked it via GET.
   - OQ-5 is deleted, and §10 carries the comment as provenance.
   - No "awaiting" or "pending" wording about AOP-KIN remains.
4. **Earlier nits: all resolved.**
   - FP-1 is now sourced to Barrett §II.
   - K-POLY is reworded, and the redundant hypothesis is removed.
   - W-BIT's Relation cell reads "FP-4 ⇒ W-BIT; MM-5".
   - W-DENSE ⇒ W-CONE is now S1 item (d), marked as paper, with the kernel's orbit form noted.
   - Q-W records whether the witness is also outside cl E_M.
   - The "row: FP-4, support PARTIAL" verdict wording is in the table.

##### 2. The owner requirement (#914 c.7285526565, read via GET)

1. **The three tiers match the owner's three distinctions.** (α) is Q-IND, particular measurements; (β) is Q-W, a rich class; (γ) is Q-SURV plus applicability, sufficiency for the reconstruction.
   - They are recorded separately for every cell, and §9 has a row that checks this.
   - Labels 2, 3 and 4 each say "Requires (γ)".
   - A cell with only (α) or (β) is either not applicable or undetermined, never a replacement.
2. **The no-equivalent-import check is decidable and non-vacuous.**
   - Clause (a) compares statements.
   - Clause (b) is an implication question. Where it cannot be decided within the bound, the cell is undetermined under R9's rule, so the check never silently passes.
   - X-EQ is a genuine known-flag countercontrol, but it exercises only clause (a). See nit 1.

##### 3. The writer's judgement calls

1. **(a) The import check also applies to label 2: correct.** Without it, FP-4 could be "justified" through an assumption equivalent to FP-4.
2. **(b) Excluding the mechanism's own effect clauses from (b): correct and necessary.** Otherwise every column-(A) cell trips. Clause (a) still screens the mechanism's effect clauses. A control premise that does the real work, such as (iv) full reversible control, the C-QM route, still lands in label 4 through the added-premise row. No loophole opens.
3. **(c) Redundancy is a RESTATES-EQ finding, not a replacement: correct.** If the retained members imply the dropped row, nothing has been replaced. It is a substantive finding about the selection and is correctly kept out of label 3. See nit 2 for how it interacts with label 5.

##### 4. Coordinator edit

1. **Status bullet: correct.** The owner record id c.7285526565, the author `amaybaum` and the time 2026-11-30T16:58:43Z all match the comment. The quote is a faithful excerpt: it starts after "The first is particularly important:" and flattens the bullets.
2. **§10 row: correct.** The row for c.7285526565 is present and correctly classed as provenance.

##### Nits

1. **X-EQ covers clause (a) only.** Add, or fold into X-EQ, a clause-(b) known answer.
   - Example: retained or added premises {MIX, ext Eff ⊆ E_M} with FP-4 dropped. By S1 item (a) they imply FP-4.
   - Expected result: RESTATES-EQ if no premise is added, or label 4 if one is added.
2. **Label 5 does not say how a flagged cell counts.** The label-5 condition requires every cell to be not applicable or in (C).
   - A cell flagged RESTATES-EQ (for example, the redundancy finding of judgement call (c)) is neither, so σ falls to INCONCLUSIVE.
   - State that flagged cells are reported with their flag and finding, and that σ's verdict text names any redundancy finding. Calling such a σ "FP-4-NEEDED" would be wrong, and INCONCLUSIVE hides the finding.
3. **"Granted" in applicability (iii).** Make explicit that a member may be granted only where it is not shown false on the mapped state space. That keeps the reconstruction conditional on it, as a member, and not added. The text implies this, but one clause would remove the ambiguity.

***

## 4. Targeted confirmation: amendment A1 at `6e7941d0`. Verdict: CONFIRMED-WITH-NITS

Delivered to the coordinating session at 2026-11-30 17:50 UTC.

**Targeted confirmation: AOP-INTERFACE-2 amendment A1 (`6e7941d0`, `amendments/A1-C-PERM.md`). Read-only; kernel read at `dac20314`; owner decision #914 c.7286848840 read via GET (`amaybaum`, 2026-11-30T17:47:26Z).**

**Verdict: CONFIRMED-WITH-NITS.** Both replacement controls pass on the kernel as stated, and the hand composition behind "quarter phase available" is valid. The amendment's form is sound. One nit should be fixed before S2: the layer label on the "no `rot`" step states the logical direction backwards. It changes neither control's verdict.

##### 1. C-PERM-a: confirmed
1. **No quarter phase.** `permTheory_phase_ceiling [Nonempty A] : ¬ PhasesAvailable (permTheory A)` is at FrozenSourcing.lean:106. It is proved from `permTheory_nonnegBounded` (:79) and `nonnegBounded_not_phasesAvailable`.
2. **No dense control.** `permTheory_dense_ceiling : ¬ DenseUnitaryControl (permTheory (Fin 2))` is at :187.
3. **Both together.** `frozen_sourcing_verdict` (:318) states both conjuncts, plus `¬ DerivedOI`, for `permTheory (Fin 2)`.
4. **The object.** `permTheory A` is the abbreviation `genTheory permClass permClass_arch A` (SubstratumInterfaceAudit.lean:606). `permClass` is the class of scaled partial permutations (:236). The citations and the scopes (any nonempty `A` for the phase; `Fin 2` for dense control) are exact.

##### 2. C-PERM-b: confirmed

**"Quarter phase available".** The composition is valid:
1. **Definition.** `PhasesAvailable T` is `∀ n (a : A × Fin n), T.availExt n Unit (fun _ => conjChannel (phaseGate a))` (RouteB.lean:134).
2. **Availability unfolds to the right form.** For `genTheory 𝓘 arch A` (ImplementationLocality.lean:852), `availExt` is defined as `InstAvail 𝓘 _ _ F`.
3. **The conjugation lemma fits.** `genTheory_avail_conj` (SubstratumSource.lean:103) has hypotheses `{n} {V : Matrix (A × Fin n) (A × Fin n) ℂ} (hV : 𝓘 (A × Fin n) V) (hiso : Vᴴ * V = 1)`. Its conclusion is exactly that `availExt` statement. Its `arch` argument is `substratumClass_arch`.
4. **`phaseGate` equals a `phaseOperator`.** `phaseGate a = Matrix.diagonal (fun p => if a = p then I else 1)` (LieRankSource.lean:209). `phaseOperator d = Matrix.diagonal d` (SubstratumInterface.lean:58). So `phaseGate a` is definitionally `phaseOperator` of that weight function.
5. **Class membership.** `phaseOperator_supplied d : substratumClass S (phaseOperator d)` (StructuralClosure.lean:315) holds for any `[Fintype S] [DecidableEq S]`. Instantiated at `S = A × Fin n`, it gives `hV`.
6. **Isometry.** `phaseGate_unitary a : (phaseGate a)ᴴ * phaseGate a = 1` (:222) gives `hiso`.
7. **The level.** `n` and `a` are universally quantified, and every step holds for arbitrary `n`; the case `n = 0` holds vacuously. The composition therefore yields `PhasesAvailable (genTheory substratumClass substratumClass_arch A)` for every finite `A`.
8. **Layer.** The amendment correctly calls this a paper composition of three named kernel statements, with no single theorem and no build.

**"No `rot`".** Checked against the proof at StructuralClosure.lean:330–340:
1. **Only level-1 availability is used.** The proof uses only `h 1 rot rot_isometry`, which is availability of `conjChannel rot` at level 1 (`HasCompositeUnitaryControl`, OperationalAssembly.lean:665). `rot` is a matrix on `Fin 2 × Fin 1` (DiagonalTheory.lean:368).
2. **Monomial Kraus operators.** `realized_of_instAvail substratumClass_arch` (ImplementationLocality.lean:530) gives monomial Kraus operators summing to that channel.
3. **The contradiction.** `preservesDiag_conj_of_monomial` (SubstratumInterface.lean:101) and `preservesDiag_sum` then contradict `rot_not_preservesDiag` (:381).
4. **Result.** The same steps establish `¬ availExt 1 Unit (fun _ => conjChannel rot)` for this theory. The argument is valid.

##### 3. The amendment's form
1. **Original failed row: kept verbatim.** It is byte-identical to PLAN §5 line 248 at `9ed62212`. The S1 FAIL result is quoted and kept, and the commit adds only the amendment file, leaving PLAN.md, EVIDENCE.md and S1.md untouched.
2. **Voids clauses: sensible.**
   - Each clause targets the verdicts that cite its own kernel object.
   - C-PERM-b's clause correctly covers the "classical statistics" reading of PLAN §3 when phases count as stated access.
   - Its reasoning holds: both classes are monomial and preserve the diagonal, so classical character, and hence C-CLASS, stands.
3. **Nothing beyond the owner decision.**
   - The split into two controls matches the owner's table.
   - The open finding (§4) quotes the owner's "inclusion is not physical availability".
   - The rule that S2 cells name their model (§3) is a necessary consequence of the split, not a new rule.
4. **S3 classification.** ELIM, DERIV and WEAKER record the owner's three-way distinction beside each §6 cell and leave the frozen labels unchanged. The DERIV progress test, that the deriving premise's independent support must exceed FP-4's, is the owner's own condition. The perfect-distinguishability handling matches the decision.

##### Nits
1. **Layer label for "no `rot`" (fix before S2).** §3 says "Layer: named kernel theorem. Its stated conclusion is the stronger ¬`HasCompositeUnitaryControl`". The direction is reversed.
   - "Conjugation by `rot` is unavailable at level 1" implies ¬`HasCompositeUnitaryControl`, so the named theorem is the weaker statement.
   - "No `rot`" is a step internal to the proof and is not itself a named theorem.
   - Relabel it like the quarter-phase step: "a step of `substratumGen_not_control`'s proof, read on paper; no named theorem states it".
2. **"Exactly one" class conflicts with the ELIM row.** §5 requires every finding to record "exactly one" class, but the ELIM row says a finding can "also" be DERIV. Some findings, such as FP-4 needed or a column-(C) cell, belong to none of the classes.
   - Change it to "one or more of ELIM, DERIV and WEAKER, or none, each with its test".
3. **Frozen-diff invariant.** PLAN §9 requires "a diff of §§0–6 against K0 is empty". The REPORT should state that the invariant holds with A1 applied as an owner-approved amendment, citing `6e7941d0`, so the replaced C-PERM row is not read as an unrecorded deviation.

***

## 5. Result review: REPORT at `e89f55c8`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 18:06 UTC.

**Independent non-author result review: AOP-INTERFACE-2, head `e89f55c8` (S1 `967c561e`, A1 `6e7941d0`/`7d608d8c`, S2 `8135ad01`, S3 `fea3de90`, REPORT `e89f55c8`). Read-only. Kernel read at `dac20314`; MM arXiv:1004.1483v4 read in full text; authority comments c.7286622061, c.7286848840 and c.7287133974 read via GET.**

**Verdict: REVISE.** Two targeted text corrections are needed; no re-execution. The labels survive unchanged:
- DIM-1: INCONCLUSIVE;
- Σ_MM: INCONCLUSIVE;
- Σ_CDP: no label;
- the unit: INCONCLUSIVE.

The first correction fixes a mathematical misstatement in the finding that answers the owner's sharpness emphasis (F-6). The second fixes an over-claim in the one NEW finding on which the "gem" verdict rests (F-2).

##### Required changes

**R-1. F-6, the I-6 "unsharp seed" row and C-a misstate what W-CONE needs.**
- **The problem.** `maxConeOf` E depends only on cl cone(E). This is bilinear in the effect vectors and continuous, and is the basis of S1 item (c). So W-CONE needs effects lying on the extreme rays of C* in a dense set of directions. It does not need sharp effects.
- **Counterexample on `eball d`, d ≥ 2.** Take the seed r = t·`sharpEff b` with 0 < t < 1.
  - r is an effect, taking values in [0, t].
  - r is not a `SharpSeed`: it never reaches 1, and its range t is bounded below 1 uniformly.
  - Its vector (t/2, t·b/2) lies on an extreme ray of the Lorentz cone.
  - Under K∞-Trans its orbit is t·(sharp family). That orbit spans every extreme ray, so cl cone(E) = C*. By S1 item (c), W-CONE holds.
- **Correct statement, for a single-seed orbit under a boundary-transitive or dense group:**
  - W-CONE holds iff the seed vanishes at some boundary point.
  - With IM-RAND, complements u − r are present, so W-CONE holds iff the seed attains 0 or 1 on the ball.
  - S2's I-6 "unsharp" family {λ·sharp + (1−λ)/2·u} is correct for that family only: such seeds are strictly positive on the ball. It is not a general "unsharp" verdict.
  - "Sharpness approaching 1 suffices" remains true. "A uniform bound below 1 does not suffice" is false in general.
- **Consequences.**
  - C-a for the W-CONE cells (DIM-1: I-6, I-7, I-14 without RAND) should be "the seed (or, with RAND, the seed or its complement) is certain-zero on some boundary state".
  - Full sharpness stays the deciding unknown only for FP-4 and W-SHARP cells, which reach it through `fullEffects_subset_avail` and `seedOrbit_eq_sharpFamily`.
  - The reachable sets ({4, (C)}) and all labels are unchanged.
  - The answer to the owner's sharpness question improves: perfect sharpness is not needed for DIM-1's cone. One-sided certainty, or its limit, suffices.
- **Acceptance.** REPORT F-6, the S3 §0 C-a text, and the S3 F-6 row state the ray criterion. The I-6 unsharp row is scoped to the depolarized family. The criterion carries its proof: S1 item (c) applied to cl cone(orbit). Because K3 is committed, the correction can be recorded in REPORT as DV-14, as DV-13 was.

**R-2. F-2's NEW classification and the "gem, thin" verdict must be qualified.**
- **What is real.** The step in Lemma 9 is real. Verbatim: "all these effects must be allowed, and since they generate the set of all effects, this proves Requirement 5 for use in (14) and the rest of the paper".
  - It needs closure of the measurements under mixing, together with the unit.
  - MM §II B states affinity of outcome probabilities, and says that not every effect need be a measurement outcome. It states convexity explicitly for states only (§II A).
  - The kernel fact `not_fullEffects_of_orbit` correctly shows that the step is load-bearing.
- **What the report omits.** MM state twice that their framework "already assumes that some operational notions (preparation, mixture, measurement, and counting relative frequencies of measurement outcomes) make sense" (Introduction; §II, "basic operations such as: preparations, mixtures, measurements"). "Mixture" is not restricted to states there. So the step is unstated where it is used, but arguably within MM's declared framework.
- **Why the scoping is insufficient.** The report's pressure note cites only Barrett's Assumption 3, so the claimed NEW status is not adequately scoped.
- **Change.**
  - Cite MM's framework sentences.
  - Restate F-2 as: "measurement-mixing closure is used without statement in Lemma 9. MM's framework names 'mixture' among its primary notions without stating that it applies to measurements."
  - Classify it as BORDERLINE, or as NEW narrowed to "unstated at its point of use". Keep marker AW-AIF2-1 either way.
  - Make REPORT §3's "Gem, thin" conditional on that classification, or downgrade it to borderline. F-1 is MM's own published Lemma 9, so it does not by itself carry the gem.
- **Change to F-1's wording.** Revise REPORT §3's sentence "FP-4 is not a necessary premise of Σ_MM" to: "FP-4 is not a necessary *explicit* premise of Σ_MM (ELIM). It is derived (DERIV) from Requirement 5′ with measurement mixing, by MM's published Lemma 9."
  - On the ball, 5′ supplies the extreme effects and mixing supplies convexity, so the pair is equivalent to Requirement 5 given the members (S1 item (a)).
  - This is DERIV, not a weaker replacement, which is how F-1's own classes already read it. Only REPORT §3's sentence over-reaches.
- **Acceptance.** REPORT §2 (F-2), REPORT §3 and S3 F-2 are restated as above. The productivity line reflects the reclassification.

##### Checks that pass

**Exact algebra and kernel citations**
1. **The diagonal fact.** Both models are monomial, and `preservesDiag_conj_of_monomial` (SubstratumInterface.lean:101) applies. Diagonal inputs and configuration readouts give the same S_M and E_M for the frozen mechanisms. (Nit 1 covers its scope.)
2. **I-5 with RAND.** Eff(Δ_C) is [0,1]^C, and its extreme points are {0,1}^C. With coarse-graining and MIX, S1 item (a) gives FP-4. This is correct, subject to the readout condition in nit 2.
3. **I-7 with a countable group.** FP-4-cl holds by S1 item (b). FP-4 fails, because an off-orbit sharp effect is extreme and lies in the closure. This is correct, and matches C-DISK and C-DENSE.
4. **Q-RED R-1 is correct.**
   - The sphere is smooth, so the sharp effect certain on a pure state is unique. (Effects certain on ψ form the family 1 − t + t·ψ·x; only t = ½ is tight.)
   - That correspondence is equivariant, so MM-4 makes the nontrivial extreme effects one orbit.
   - With RAND, `fullEffects_subset_avail` applies.
5. **Q-RED R-2 and R-3 are correctly OPEN.**
   - R-2: the square example is valid. Its four facet effects form one orbit under the 90° rotation, and the square fails MM-3 because a face is a segment.
   - R-3: MM argue closure for states only.
6. **Q-CTRL-1 is correct.** On `Fin 2`, the monomial unitaries are z-rotations and π-rotations about axes in the xy-plane. The orbits are two circles at θ and π−θ, or the pair {N, S} at the poles. The group is neither transitive nor dense.
7. **F-7 is correct in substance** (citation fix in nit 3).
8. **The MM text is confirmed in v4** for Lemma 9, Requirements 5 and 5′, eq. (14), and continuity as a separate assumption (DV-1).

**Labels**
9. **They follow the frozen §6 ladder from the K3 table.**
   - DIM-1 has no determined cell at labels 2–4, and has undetermined cells reachable at 4, so it is INCONCLUSIVE.
   - Σ_MM has I-9 reachable at {3, (C), redundancy} after DV-13, so it is INCONCLUSIVE.
   - The unit is INCONCLUSIVE, with I-9 correctly named as the deciding cell.
   - Label 2 is unreachable because IM-ORB's clause is PARTIAL. That is correct.

**Deviations**
10. **DV-0 to DV-13 are defensible.**
    - DV-7 (COND not carried) applies the frozen condition: preparations enter under the uniform qualifier.
    - DV-12 can only lower cells to label 4 (but see nit 4).
    - DV-13 is an honest correction: the qubit countermodel was never extended to the composites that MM-2, MM-3 and MM-F need.

**Order and scope**
11. **Order holds.** The commit chain runs 967c561e → 6e7941d0 → 7d608d8c → 8135ad01 → fea3de90 → e89f55c8, all linear. PLAN.md and EVIDENCE.md are unchanged since `9ed62212`. A1 is the only amendment.
12. **Scope holds.** Nothing is adopted: the ball, sharp readout and full control are all disclaimed. The three availability levels and the ELIM/DERIV/WEAKER classes are kept apart. The owner's "no general impossibility" line is carried.

##### Nits
1. **Diagonal fact scope.** State that M-perm = M-sub on S_M and E_M holds for the frozen mechanisms (readouts composed with G, plus RAND), not for every instrument of the two theories. M-sub's monomial Kraus operators with unequal weights differ from `permClass` as instruments, even though the classical effect sets coincide.
2. **I-5 with RAND.** The "holds" verdict assumes R_nat contains a full-configuration readout. Carry the same condition as the without-RAND row, or mark the cell undetermined otherwise. There is no label impact, since the cell is not applicable.
3. **Q-CTRL-2 citation.** It should cite `eq_qBall_of_boundaryTransitive` (TransitiveBody.lean:457) and `exists_affine_image_eq_eball` (:602). The cited `invariant_inner_product` (InvariantInnerProduct.lean:336) gives only the invariant inner product, not the ball.
4. **DV-12 naming.** For Σ_MM, name the added premise "ball geometry (body input, which Σ_MM derives) together with boundary transitivity", rather than "control" alone. On a ball, MM-4 already equals boundary transitivity on pure states; what exceeds the members is the body itself.
5. **DV-8 is a strong reading.** It reads O-ACC2 as "E_REC contains only constant effects". Label it as an upper-bound reading. There is no label impact, since the cell is stated access and not applicable.

***

## 6. Targeted confirmation: REPORT r1 at `1a20935a`. Verdict: CONFIRMED-WITH-NITS

Delivered to the coordinating session at 2026-11-30 18:12 UTC.

**Targeted confirmation: AOP-INTERFACE-2 REPORT revision r1 (`1a20935a`) against `e89f55c8`. Read-only; owner decision #914 c.7287408800 (`amaybaum`, 2026-11-30T18:08:31Z) read via GET.**

**Verdict: CONFIRMED-WITH-NITS.** REPORT.md is the only file changed; S1, S2 and S3 are untouched. DV-14 and DV-15 implement R-1 and R-2 correctly, N1–N5 are applied, and the labels and reachable sets are unchanged. Two wording nits remain.

##### 1. DV-14: confirmed
1. **The setup is correct.**
   - C* is the cone α ≥ |β|, and its extreme rays are spanned by (½, ½b).
   - min over the ball of r is α − |β|, so a nonzero r lies on an extreme ray iff it vanishes at a boundary point.
   - Body-preserving maps of the round ball are orthogonal and fix the centre, so g acts on an effect's vector as (α, β) ↦ (α, gβ).
   - `maxConeOf` depends only on cl cone(E).
2. **Item (i) is correct.** A seed on an extreme ray with a dense orbit of directions gives every extreme ray. A pointed closed cone is the closed hull of its extreme rays, so S1 item (c) applies.
3. **Item (ii) is correct.** Every orbit element has the same α > |gβ|, so the orbit is a compact set in int C*, its conic hull lies in int C* ∪ {0}, and W-CONE fails.
4. **Item (iii) is correct.** I re-checked the closure argument:
   - A complement lies on an extreme ray iff max r = 1.
   - Sub-convex combinations of interior points with 0 and u keep min > 0 unless the combination is 0. They also keep max < 1.
   - So W-CONE holds iff r attains 0 or 1 on the ball.
5. **Item (iv), the limit case, is correct.**
6. **The counterexample is correct, including FP-4 failing for t < 1 even with IM-RAND.**
   - The complements of t·sharp effects have |β| = t/2.
   - Sub-convex combinations and their complements keep |β| ≤ t/2 < ½, so no sharp effect arises.
7. **The C-a split is correct.**
   - C-a(cone): certain-zero, or with IM-RAND certain-one, or the limit of either. This governs the W-CONE cells.
   - C-a(sharp): attains both 0 and 1. This governs the FP-4 and W-SHARP cells.
8. **Labels and reachable sets are unchanged.**
   - DIM-1, Σ_MM and the unit are INCONCLUSIVE.
   - DIM-1's undetermined cells (I-6, I-7, I-14) can still reach {4, (C)}, and Σ_MM's I-9 can still reach {3, (C), redundancy}.
   - The only change is that Σ_MM's ball package now names its body input.

##### 2. DV-15: confirmed
1. **F-2** is restated as "used without statement at its point of use". It quotes MM's framework sentences accurately; I checked them against v4, Introduction and §II. It is classified BORDERLINE.
2. **§3** reads "not a gem; overall BORDERLINE". The fixed-point table still meets the frozen stop rule.
3. **F-1's ELIM/DERIV wording** is accurate and carries the owner's "logical content" sentence verbatim. "Carried by Requirement 5′ with measurement mixing" is a fair paraphrase of that sentence. Nit 1 covers one sentence that goes slightly further.

##### 3. N1–N5: applied as specified
- **N1:** scoped to the frozen mechanisms.
- **N2:** the full-configuration readout condition is carried.
- **N3:** F-7 and the nit cite `eq_qBall_of_boundaryTransitive` (TransitiveBody.lean:457) and `exists_affine_image_eq_eball` (:602). Q-CTRL-2 in S3 is corrected by note, consistent with keeping S3 unchanged.
- **N4:** DV-12 is renamed, and the body input is named.
- **N5:** DV-8 is called an upper-bound reading.

##### 4. Nothing else changed in substance
The other changes are each sourced and are not substantive:
- the owner quote and the §10 provenance rows;
- lead L-5, recorded as authorizing no work;
- OQ-R2 widened to L-5;
- §11 disclaimers added for measurement mixing and FP-4's logical content;
- the premise-ledger rows updated.

##### Nits
1. **§3 "This is a relocation of FP-4's content, not a weakening" over-reaches slightly.**
   - Lemma 9 shows that Requirement 5′ with mixing yields Requirement 5 given MM-1 to MM-4. It does not show that 5′ with mixing is no weaker than FP-4 in isolation.
   - F-1 itself keeps "WEAKER OPEN".
   - Suggested wording: "a relocation of FP-4's content given MM-1 to MM-4; not shown to be a weakening".
2. **The §1 verdict-text bullet on the ball** says "only with a seed that is certain-zero on some boundary state, or approaches one in the limit". It should add "(or, with IM-RAND, its complement)" to match C-a(cone) and DV-14 item (iii).
