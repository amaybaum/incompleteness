# Independent reviews of OI-QM-BRIDGE-2

The full texts of the independent non-author model reviews of this unit, in the order delivered, as each reviewer returned it to the coordinating session. A review is evidence of model review, not independent mathematical verification (§A.46 item 8).

**Redactions (§A.42 item 4).** 1 local path reference, marked inline as "[local path redacted]".

**Normalizations.** 31 headings inside the reviews are demoted by two levels. No other character of a delivered text is changed.

***

## 1. Plan review: plan rev0 at `4146c6b6`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 16:51 UTC.

**Verdict: REVISE.** Review of OI-QM-BRIDGE-2 plan rev0 at `4146c6b6` (PLAN.md and EVIDENCE.md under `verification/programmes/oi-qm/reconstruction/bridge2-1211-20261130/`). The base is `D` = `dac20314`.

The plan's overall structure is sound: four categories, U* never upgraded, controls run first, labels applied by first match. The quotations are accurate: I checked #914 c.7284869131, AGENTS §A.29 at `D` (it does contain the three support levels), and every cited Main line. Every kernel identifier exists under `verification/lean-mathlib/OIBridge/`. The revision is needed because the "strongest" ordering and the IQ test can still be tuned, one link is over-classified, and some outcomes have no rule that fires. I wrote no files and made no GitHub writes.

#### 1. Link spot-checks

**Correct as classified:**
- **L3:** E (K) at I-1. The Born dictionary is part of the definition of Q_fb (Main:18, Main:566). The C-6 witnesses `S_imp_D`, `D_imp_Qfb` and `Qfb_imp_S` exist.
- **L5:** U with a kernel negative. Scope nit: `permTheory_phase_ceiling` holds for any carrier A, but `permTheory_dense_ceiling` and `frozen_sourcing_verdict` are on `Fin 2` only. State that in L5 and in C-1/C-5.
- **L13:** correctly IQ in R-CH. COMPLEX-CARRIER-1's J is a complex structure on the real lift's phase space, conditional on LIN and LIFT, and is not the field of the operational theory (T-F). The plan does name the bridge H-PF.
- **L14:** E|h is right, but the premise list is incomplete. `three_of_nativeGate` also takes `Entangling`. `NativeGate` carries the frame relation, `relT`/`relC` and posFwd/posInv into `maxCone`. `eball d` is the single-system state space, i.e. the ball shape of T-SS is assumed. List all of these.
- **L15:** E|h is right, but list h: `pairCone_eq_Q3_of_drive_maxCone` assumes exact CNOT invariance (`hH2`), rotation-flow and cyclic invariance (`hA`) and `maxCone`. At Stage 1, run the IQ test on `hH2`.
- **L17:** E (K) given IQ complex matrix kinematics is correct (Main:574). The directional witnesses are right.
- **L18:** U, consistent with #914 row 17c.

**Over-classified:**
- **L16:** "E at I-1 (a permutation unitary, Main:562)". Main:562 supplies a permutation unitary, and Main:228 says the continuous interpolation is *chosen*. PT-2 and C-4 themselves call that permutation unitary a representation, so at I-1 L16 is REPRESENTED-ONLY, not E.

**Under-classified:**
- **L13 within Σ_MM.** Masanes–Müller is a published theorem, but under §2 only proofs on `main` count as E. So the MM implication, and Main:570's imported unboundedness, can only be U. That makes R-MM and R-BMU unable to close by construction, and biases the ranking toward kernel routes. AOP-KIN already separates a published level (M-PUB).

**Standing of inputs:**
- **Off-main inputs** are not upgraded in the tables. But C-3, C-7 and the IQ clause "scored NOT-INDEPENDENT at its source" take their answers from AOP-KIN r1, which is off `main`, awaiting review, and failed its own PK-REL real-QM control.
- **Preserved records on `main`** (BSM-1, LIFT, LAW-LIFT, COMPLEX-CARRIER) each state "independent verification … outstanding for established-claim use". §2 only demotes records whose header says WIP/UNVERIFIED, so it would let BSM-1 and LIFT count as E. That conflicts with §A.46 items 1 and 8.
- **L20 omits a record on `main`:** LAW-LIFT (`law-lift-914-20261130`) shows that LIFT's obstruction, which is proved for full product Haar only, depends on the probability law. This is a §A.19 gap.

#### Required changes, each with its acceptance criterion

**R1. Published-theorem support.**
- Change: add a support form E-PUB to §2. It is a published theorem, confirmed first-hand, whose hypotheses are matched one-to-one to named members and E links, each carried as a condition. It counts as E in the outcome rules and is printed separately from E.
- Accept when: the L13/Σ_MM, C-3 and Main:570 citations use E-PUB, and §4 step 2's "published theorem" is the same notion.

**R2. Preserved records.**
- Change: in §2, any record whose own status or preservation record says verification is outstanding for established-claim use supports U* only.
- Accept when: the EVIDENCE §2 rows for BSM-1, LIFT and COMPLEX-CARRIER say so, and LAW-LIFT is added to L20 with the LIFT scope stated (full product Haar).

**R3. A decidable, content-based IQ test.**
- Change, in three parts:
  - Restate the independence criteria I-1 to I-6 and the vocabulary guard in the plan itself, not by reference to AOP-KIN.
  - An assumption is IQ only if its statement uses quantum vocabulary, or its only motivation names a quantum target (I-1/I-4). An assumption resting only on naturalness or well-definedness (I-5) is H with physical support ABSENT. AGENTS §A.29: "ability to produce a desired result is not physical justification".
  - Fix "tensor-product rule": the Hilbert-space tensor product is IQ; the GPT tensor product (local tomography) is not.
- Accept when:
  - C-2 X3 reads "FP-4 → H, physical ABSENT; not IQ: satisfied by the classical bit and by boxworld".
  - C-2n adds "PK-LOC → not IQ".
  - C-7's R-MM answer becomes "FP-4 at H-ABSENT or I-FP4".

**R4. Make "strongest" untunable.**
- Changes in §4 step 2:
  - Count H-at-ABSENT members together with IQ members as unsupported members, so relabelling an IQ as a thinly motivated H cannot improve a route's rank.
  - Compare member sets by joint logical strength first and by count second. Split every member into its stated conjuncts before counting.
  - Define "weaker": A is weaker than B iff B ⇒ A is proved (E or E-PUB) and a witness shows A ⇏ B. Name the class over which this holds, and state the set-comparison rule; incomparable sets tie.
- Change in §4 step 3: define the physical-support scale (SUPPORTED / PARTIAL / ABSENT-AT-BOUND / UNDETERMINED, with their definitions written into the plan). Remove PROVISIONAL, which is undefined.
- Change in §2's gap-filling rule: an H that is equivalent, given the route's E links, to the conclusion the link is missing stays U.
- Accept when: a new countercontrol C-8, R-TRIV (single IQ "finite-dimensional complex QM holds"), has the known answer that it ranks below every closing route whose unsupported set is strictly weaker, and that it reaches no T-* for step 4.

**R5. Closure relative to the target.**
- Change: add a "T-* served" column to the §3 table. A route closes at I-k only if every one of the eight T-* is reached at I-k; an unreached T-* counts as a U link. Step 4 does not count a T-* reached only through an IQ member that names it.
- Accept when: §4 step 1 and §8 rules 3–5 cite this definition.

**R6. REPRESENTED-ONLY has no rule.**
- Change: give it a defined place in §2 and §8 (it counts as U and is printed separately), and reclassify L16 at I-1 as REPRESENTED-ONLY.
- Accept when: §8 has no case outside E, H, IQ, U and REPRESENTED-ONLY.

**R7. Born rule (PT-5).** Reporting alone does not close the gap. In a GPT, tr(ρE) follows once probabilities are affine, the state space is the PSD cone and FP-4 holds; the affinity premise is load-bearing.
- Change:
  - Name GPT affinity (GPT-AFF) as a T_cond member of every route set in the generalized-probabilistic framework, and classify it under §2.
  - Split T-B into T-B(op) (the operational tr(ρE) rule) and T-B(sub) (the substratum's selection of the probability law: Main §3.1's exponent question, BSM-1 and BSM-2).
  - The outcome label prints both.
- Accept when: C-7 adds "R-CH reaches T-B(op) only through IQ: Kraus probabilities are defined by the trace", and no label prints "T-B reached" without the (op)/(sub) split.

**R8. Non-duplication.**
- Change: §6 reduction and the gap-filling rule do not act on members owned by sibling units. Those members take the sibling's outcome, or the label OPEN (owned by <unit>).
  - AOP-INTERFACE-2's plan (`0e2cdf38`) covers FP-4 and its weakenings, the OG-1 trade (W-CONE/W-SHARP), operation sets beyond the stated access (L5), and Q-NS (L10).
  - COMPLEX-PHYS covers the complex structure and H-PF (L13).
- Accept when: §5 and §6 name these members, and no H is introduced at L5, L6 or L13.

**R9. Rules for failed controls.**
- Change:
  - A C-2n failure voids the outcome, since the IQ column decides rules 3–4.
  - A C-3 failure removes the affected assembly from the ranking, and voids the outcome if that assembly would have ranked strongest.
  - The known answers of C-3 and C-7 are re-derived from published sources or records on `main`; AOP-KIN becomes provenance only.
- Accept when: the §7 "voids" column and EVIDENCE §4 are updated to match.

#### Nits

- §10: "dossier written before the link is evaluated" has no checkpoint that measures it. Split CK-2b into dossiers plus IQ tests, then link evaluations.
- Define "deciding link" for PROVISIONAL-ON-INPUTS.
- If several minimal T_cond sets exist, rank each as a variant.
- Define I-2 by its accuracy level, not by the content of the gluing theorem.
- Add EVIDENCE §4 rows for the future I-FP4/I-CX sources (PR #1682, and the `research/complex-phys-1217-20261130` branch for #1217) as support off `main`.
- Cite #1380 and #1392 (accepted UNSOURCED assessments under #1211) as U* or provenance for L5/T-O (§A.19).
- L1: Main calls Axiom 1 "indubitable"; record that the plan classifies it H only as a conservative choice.

#### 5. Proportionality (§A.41): trim

- **Assemblies, 5 → 3:**
  - Merge R-OI+ into R-CH. `oiPlusMin_iff_qm` repackages the five conditions on the same `FiniteOperationalTheory` kinematics.
  - Drop R-BMU: its no-higher-order-interference postulate is already scored NOT-INDEPENDENT (I-1), and its field link belongs to COMPLEX-PHYS.
- **Links:** move L4 (C4 hidden memory) out of the chain into the step-4 consequence list; it serves no T-*.
- **Controls:** fold C-5 into C-1's L5 row. Make C-6 a reporting rule rather than a control. Net, with C-8, 6 controls.
- **Pressure tests, 10 → 6:** fold PT-4 into PT-2, PT-6 into §1, PT-7 into C-3, and PT-10 into §4 step 4.

#### 6. Non-duplication

Covered by R8. It also resolves AOP-INTERFACE-2's own Q-O3 on whether Q-NS should move to BRIDGE-2: L10 should consume Q-NS from AOP-INTERFACE-2, not re-derive it.

#### 7. Owner questions

- **Q-O1:** needed. Recommended default: a new unit under #1211, with the unit-2 deferral left unchanged; the planning-status update is the owner's.
- **Q-O2:** not strictly needed, since every level is reported anyway. Keep I-3 as the primary claim level.
- **Q-O3:** needed. Keep the proposed default: execute with the sibling inputs at U* and PROVISIONAL-ON-INPUTS, Stage 2 taking their standing at its start.
- **Q-O4:** recommend dropping R-BMU (see §5).
- **Q-O5:** not an owner question. The plan's own rules already settle it (Lemma A at U*; the VOID formal line is unusable). State it in the plan instead.

#### 8. §A.42 item 8 trace

The classifications in the trace are mostly right, and the closure-before-landing clause is sound. The remaining gaps:
- The C-3 and C-7 known answers, and the IQ clause, rest on AOP-KIN, which is support off `main` and not provenance. R3 and R9 fix this.
- The preserved records on `main` need their stated standing (R2).
- I-FP4 and I-CX need rows (see Nits).

***

## 2. Delta check: plan rev1 at `e6c0f651`. Verdict: REVISE (minor)

Delivered to the coordinating session at 2026-11-30 16:57 UTC.

**OI-QM-BRIDGE-2 plan rev1 (`e6c0f651`), delta check against rev0 (`4146c6b6`). Verdict: REVISE (minor). Two required items are text-only; the rest are nits.**

rev1 resolves R1–R9 and all rev0 nits. It introduces one gap in the category set, and its I-2 definition does not match APPROX-2's (PR #1686, `c6549ce7`). I read the diff and the sibling plans read-only, using `git show` and `gh api` GET only.

#### Resolution of rev0 items

1. **R1 (published-theorem support): resolved.**
   - E-PUB is defined, with one-to-one hypothesis matching; an unmatched hypothesis leaves the link U.
   - L13 (Σ_MM), Main:570's unboundedness and the C-3 cells use it.
2. **R2 (preserved records): resolved.**
   - §2 demotes any record whose status says verification is "outstanding for established-claim use".
   - BSM-1, LIFT, LAW-LIFT and COMPLEX-CARRIER are now U*, each with its record quoted.
   - LAW-LIFT is cited at L20, and LIFT is scoped to full product Haar at (2,1,3) with raw readout.
3. **R3 (import test): resolved.**
   - The vocabulary guard is now a closed list; GPT tensor product is distinguished from the Hilbert tensor product.
   - I-1 to I-6 are restated as the plan's own rule. A member failing only I-5 is H at ABSENT-AT-BOUND.
   - Controls updated: C-2 X3 gives FP-4 → H at ABSENT, not IQ; X5 is added; C-2n gains PK-LOC.
4. **R4 (untunable ordering): resolved.**
   - U(R) covers IQ conjuncts and H conjuncts at ABSENT or UNDETERMINED.
   - Comparison is by strength first and count second, with "weaker" made directional and witnessed. Members are split into conjuncts frozen at CK-2b(i).
   - The support scale is defined and PROVISIONAL is removed.
   - An H that restates the missing conclusion leaves the link U.
   - The C-8 countercontrol (R-TRIV) is added.
5. **R5 (closure relative to the target): resolved.** There is a "T-* served" column. A route closes only if every closure structure is reached, and an unreached structure counts as U. Step 4 excludes structures reached only through an IQ member that names them.
6. **R6 (REPRESENTED-ONLY): resolved.**
   - REPRESENTED-ONLY is defined; it counts as U and is printed separately.
   - L16 at I-1 is REPRESENTED-ONLY, checked in C-1. Rule 2 is adjusted.
7. **R7 (Born rule): resolved.**
   - GPT-AFF is a named member of R-MM and R-K.
   - T-B is split into T-B(op), a closure structure, and T-B(sub), which is reported only.
   - C-7 adds "R-CH reaches T-B(op) only through IQ". Every label prints both T-B statuses.
8. **R8 (non-duplication): resolved.**
   - Ownership is stated for FP-4 and its weakenings, the OG-1/W-CONE trade and L5 (AOP-INTERFACE-2), and for L13 and H-PF (COMPLEX-PHYS).
   - Members a sibling owns are neither gap-filled nor reduced.
   - Spatial no-signalling is a lead on #914. AOP-INTERFACE-2 rev1 (`e48deb16`) agrees.
9. **R9 (failed controls): resolved.**
   - A C-2n failure voids the outcome.
   - A C-3 failure removes the affected assembly, and voids the outcome if that assembly would rank strongest.
   - Known answers come from published sources or `main`, with AOP-KIN as provenance only.
10. **Nits and proportionality: resolved.**
    - CK-2b is split into (i) dossiers and (ii) link evaluation; "deciding link" is defined.
    - Variants R/v1, R/v2 are defined for non-unique T_cond. L5 is scoped to the carriers proven, and the L14/L15 hypotheses are listed.
    - #1380 and #1392 are cited, I-FP4 and I-CX have trace rows, and Axiom 1 is noted.
    - Cuts made: 5 assemblies to 3 plus R-TRIV; L4 moved to step 4; C-5 and C-6 folded; PT-4, PT-6, PT-7 and PT-10 folded.
    - Q-O2, Q-O4 and Q-O5 are removed (Q-O5 is now a rule). Q-O1 and Q-O3 keep the defaults I recommended.

#### Required changes

R-a. **"OPEN" is outside the category set.**
- §2 says every link and member gets exactly one of E, E-PUB, H, IQ or U (with U* and REPRESENTED-ONLY under U). But L10 reads "OPEN, lead on #914", and owned members take "OPEN (owned by <unit>)". §8 has no rule for OPEN.
- *Acceptance:* §2 states that OPEN, including OPEN (owned by <unit>), counts as U in §4 and §8. L10 reads "U (lead on #914)".

R-b. **I-2 is not compatible with APPROX-2, and APPROX-2's outcome has no input slot.**
- rev1 defines I-2 by coverage only: for every ε there is a realization within ε in TV. Under C-4, coverage of supplied quantum data is REPRESENTED-ONLY, so I-2 so defined certifies no derivation.
- APPROX-2 defines I-2 equivalence as (A) coverage plus (B) soundness: any realization whose accessible theory meets the stated conditions is within ε of QM. Only (B) carries derivational content. APPROX-2's own control K-REP and flag G1 already class (A) and the supplied data as representation.
- APPROX-2 (OQ6) asks BRIDGE-2 to consume its outcome at I-2. BRIDGE-2 rev1 has no named input for it and no ownership row.
- *Acceptance, three parts:*
  - Redefine I-2 as (A) together with (B), matching APPROX-2 §1, and state that (A) alone is REPRESENTED-ONLY.
  - Add a named open input **I-APPROX** (APPROX-2, #1216, PR #1686), owned in §5 and given a row in EVIDENCE §4 as future support off `main`.
  - State how APPROX-2's labels map to I-2 link categories. ROBUST-PHYSICAL supplies (B) with its premises carried as members. ROBUST-ONE-DIRECTION with only (A) is REPRESENTED-ONLY. FRAGILE or anything else is U. The import test is re-run under BRIDGE-2's §2, because APPROX-2 restates rev0's looser test.

#### Compatibility with APPROX-2

- **Claim level:** compatible. BRIDGE-2 claims at I-3 and reports I-2 through rule 5. APPROX-2 claims I-2 only and produces an input; it does not compete for the claim.
- **What remains:** rule 5 can fire at I-2 only once R-b holds, and only if every closure structure is reached at I-2.
- **For APPROX-2's writer, not a BRIDGE-2 defect:** APPROX-2 pins its interface definitions to rev0 (`4146c6b6`). It should re-pin to BRIDGE-2's accepted text after R-b.

#### Nits

1. **R-MM and no-signalling.** AOP-INTERFACE-2 rev1 reads Masanes–Müller's framework (MM-F) as including no-signalling as stated in MM §II. Under E-PUB matching, that hypothesis maps to L10, which is U. So L13's plan-time "E-PUB given every member of Σ_MM" holds only if no-signalling is added to R-MM as a named member. Otherwise, state that L13 stays U through L10.
2. **Vocabulary guard and R-TRIV.** Add "quantum mechanics / quantum theory (as a named theory)" to the guard, so that R-TRIV's IQ status follows from the test instead of being stipulated in C-8.
3. **C-8 partly reproduces the rule it checks** (§4 step 2). It is acceptable as an implementation check. Its step-4 clause is the part that tests something beyond the definition.
4. **Rule 3 label.** Rule 3 (CONDITIONAL-RECONSTRUCTION-CLOSES) can fire with H members at ABSENT-AT-BOUND. Have that label print U(R) first, under its own heading.

***

## 3. Delta check: plan rev2 at `d16ade38`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 17:01 UTC.

**BRIDGE-2 plan rev2 (`d16ade38`), delta check against rev1 (`e6c0f651`). Verdict: ACCEPT-WITH-NITS.**

rev2 resolves R-a, R-b and nits 1–3, and adds no new defect. I read the diff and APPROX-2's outcome labels at `c6549ce7`, read-only.

#### Items resolved

1. **R-a: resolved.**
   - §2 now defines OPEN, including "OPEN (owned by <unit>)" and "OPEN (lead on <Issue>)". It counts as U in §4 and §8.
   - OPEN is placed in the weakest-link order, and rule 3 excludes it.
   - L10 now reads "U (lead on #914)", and the owned-members paragraph says OPEN counts as U.
2. **R-b: resolved.**
   - I-2 is redefined as (A) coverage together with (B) soundness, matching APPROX-2 §1.
   - (A) alone is REPRESENTED-ONLY, in §1, C-4 and PT-2.
   - I-APPROX is a named open input owned by APPROX-2, entered at L20's I-2 entry, with a mapping from APPROX-2's labels.
   - The mapping re-runs BRIDGE-2's own import test and support scale on APPROX-2's premises.
   - Rule 5 requires both (A) and (B) for a claim at I-2. EVIDENCE §2 and §4 carry the APPROX-2 rows, as plan provenance and as future support off `main`.
3. **Nit 1 (R-MM and no-signalling): resolved.** NS is a member of R-MM, classified at L10, and L13 states that R-MM stays U through L10 while L10 is U.
4. **Nit 2 (vocabulary guard): resolved.** "Quantum mechanics or quantum theory as a named theory" is on the guard list, so R-TRIV is IQ by the test itself.
5. **Nit 3 (rule 3 label): resolved.** Rule 3 now prints "Unsupported set U(R)" first, under its own heading.

#### The judgement question: ROBUST-ONE-DIRECTION with only (B)

**U is correct for the outcome rules.** This is not required to change.
- (B) says that every admissible realization meeting the conditions is within ε of QM.
- Without (A), nothing shows that any admissible realization meets those conditions, so soundness can hold vacuously over an empty class.
- Letting (B) alone supply a member, or count toward §4 step 1, would credit a conditional that may have no instance.
- I-2 is defined as (A) and (B) together, so "(B) only" is not reaching I-2.

The writer's mapping loses information, though, so I recommend nit N1 below.

#### Nits

- **N1 ((B)-only reporting).** Keep the link at U. Beside the label, print a "(B)-only" result: the soundness statement with its premises carried. State that whether any admissible realization meets the conditions is open. It does not enter §4 or §8.
- **N2 (what ROBUST-* supplies).** ROBUST-PHYSICAL and ROBUST-CONDITIONAL give both (A) and (B) under APPROX-2's rules 3–4. The mapping says only that they "supply (B)". Write "supply (A) and (B), with (A) counted only together with (B)", so that the closing sentence ("reaches I-2 only with both") is met explicitly.
- **N3 (U\* premises).** ROBUST-CONDITIONAL may rest on a U\* input. Say that such a premise stays U\* when carried, which brings in PROVISIONAL-ON-INPUTS. §2 already implies this.
- **N4 (stability).** APPROX-2's ROBUST labels also require stability, but BRIDGE-2's I-2 definition does not. So FRAGILE with both directions maps to U, which is stricter than BRIDGE-2's own definition. Either add "stable at fixed (d, m, K)" to the I-2 definition, or state that BRIDGE-2 adopts APPROX-2's stability requirement for I-2.

***

## 4. Check: plan rev2.2 against rev2.1 and APPROX-2 rev1.1 at `46cb1591`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 17:21 UTC.

**BRIDGE-2 rev2.2 (`46cb1591`), check against rev2.1 (`65cda9e5`) and APPROX-2 rev1.1 (`c89853f3`) §1 and §6. Verdict: ACCEPT-WITH-NITS.**

The re-pin is faithful, the mapping covers every label, and nothing else changed. I ran the diff and read APPROX-2 §1 and §6, read-only.

1. **The re-pin is faithful.**
   - **(A) coverage:** BRIDGE-2's "within ε in total variation for every adaptive protocol through K" is the same statement as APPROX-2's sup_π TV ≤ ε.
   - **(B1):** H implies the δ-forms for the observer theory T_R on the level set used, with an explicit δ(η), where η are H's physical constants. This matches.
   - **(B2):** M_C(T_R, Q) ≤ ε at (d, m, K), conditional on structure rules for T_R. This matches. The theorem citations APPROX-2 gives there (unit 2 Theorem 4, unit 3 Theorem 4η, Theorem S) are left out, which is acceptable because the definition stands without them.
   - **I-2 equivalence:** one R_ε satisfying both (A) and (B) for every ε > 0, with H's physical constants fixed. This matches.
   - **Stability:** the line adopting APPROX-2's stability requirement (PLAN line 58), and rule 5's "stable as §1 requires", are carried over from rev2.1 and still agree with APPROX-2 §1.

2. **The mapping is complete.** APPROX-2 §6 has nine labels.
   - ROBUST-SUPPORTED, ROBUST-PROVISIONAL and ROBUST-MODULO-IQ (rules 3–5) supply (A) and (B). Premises are re-tested under BRIDGE-2's own rules, and IQ members stay IQ.
   - ONE-DIRECTION (rule 6) is split into the (B)-only case (U, with the result printed beside the label) and the (A)-only case (REPRESENTED-ONLY). APPROX-2's "exactly one direction holds" makes this split exhaustive.
   - VOID, CIRCULAR, FRAGILE, INTERFACE-DRIFT and PARTIAL / OPEN fall under "every other label is U".
   - PROVISIONAL-ON-INPUTS carries over both ways: from a U* premise, and from APPROX-2's own flag.
   - Nothing falls through.

3. **Nothing else changed.** The diff touches only:
   - the revision header lines;
   - the I-2 definition;
   - the I-APPROX mapping;
   - the APPROX-2 rows in EVIDENCE §1, §2 and §4, re-pinned with the full SHA.

**Nit N1 (optional).** APPROX-2's ROBUST-PROVISIONAL admits a "rate-scaling premise", where a constant must shrink as ε does (η(ε) → 0). Such a result does not meet the I-2 definition, which holds H's physical constants fixed. As written, BRIDGE-2 would still let it supply (A) and (B). One sentence fixes this: such a premise is carried as a named member, and that link holds at I-2 only modulo it (the label prints the member). Alternatively, the case maps to U.

***

## 5. Targeted confirmation: amendment A1 at `ee98f21c`. Verdict: REVISE (minor, text only)

Delivered to the coordinating session at 2026-11-30 19:04 UTC.

**BRIDGE-2 amendment A1 (`ee98f21c`, `amendments/A1-CK3-SCOPE.md`, sha256 `c973d51e…`): targeted confirmation. Overall verdict: REVISE (minor, text only).**

Nothing blocks, and the substance is sound. Six text edits are needed (E1–E6 below). The main ones:
- A1 assigns FP-4 a label of its own that contradicts the owning unit's finding.
- The C-10 to C-12 rows state final labels that their sources do not settle.
- The amendment understates its own scope.

I read A1, the plan frozen at `84b763b9`, CK-2b(i) and CK-2c at `ee98f21c`, AOP-INTERFACE-2's REPORT r1 at `2b19aad1`, the kernel sources and #914 comment 7288634897. All reads were read-only. The owner quote is accurate. It splits one paragraph at the owner's own "[...]" without marking the elision, which is harmless.

| # | Point | Verdict |
|---|---|---|
| 1 | Scope | REVISE (E1) |
| 2 | Owned members | REVISE (E2) |
| 3 | Five-way mapping | CONFIRM, with nits N1 and N2 |
| 4 | C-9 | CONFIRM, with nit N3 |
| 4 | C-10 | REVISE (E3) |
| 4 | C-11 | REVISE (E4) |
| 4 | C-12 | REVISE (E5) |
| 4 | Failure handling | CONFIRM |
| 5 | §5 improvement rule | REVISE (E2c) |
| 6 | §A.31 guard | REVISE (E6) |
| 7 | Hygiene | CONFIRM |

#### Findings

1. **Scope.**
   - What is right: the ranking, CK-2c, C-1 to C-8, scores and categories are untouched, and §3 prints F-B1 with R-CH's rank.
   - The problem: A1 also adds the CK-4 two-axis reporting (A1 §4), the §5 improvement rule, controls C-9 to C-12 and the §7 guard. Yet it says "It changes nothing else" and "amends PLAN §5 Stage 3 only". The owner directed all of these additions, so they are authorized; the scope statement just has to list them.

2. **Owned members.**
   - Leaving FP-4, R5′/MEAS-MIX↔FP-4 and I-9 (Q-RED R-2/R-3) with AOP-INTERFACE-2 is correct.
   - The FP-4 outcome is misstated. The owning finding F-1 is "ELIM as an explicit premise; DERIV from Requirement 5′ with MM-1 to MM-4 and measurement mixing". A1 drops the MM-1 to MM-4 co-premises.
   - A1 also omits two facts: the owning unit's label is INCONCLUSIVE, and its record is off `main`, so PROVISIONAL-ON-INPUTS applies.
   - A1 §5's "(DERIVABLE, not ELIMINABLE)" puts a BRIDGE-2 label on an owned member, and that label contradicts the owner's ELIM.

3. **Five-way mapping.**
   - The annotation cannot enter a ranking or outcome rule, introduce a member or assert a derivation. The three-part trigger (shared frozen motivation, no proved derivation, existing words) is adequate.
   - Residual risk: "name the same physical property" is a judgement call. N1 removes it.

4. **Controls C-9 to C-12.** Both kernel identifiers exist at `D` and at `ee98f21c`: `not_fullEffects_of_orbit` at EffectSpace.lean:762 and `five_way_minimality` at RankGapTheory.lean:702.
   - **C-9:** a valid, independent known answer. FP-3(a) is Barrett's Assumption 4, and Corollary 1 is published.
   - **C-10, the negative half is valid.** The ball satisfies FP-1 (closed convex) and GPT-AFF(a)(b) as frozen, because sharp affine effects mix affinely. The kernel theorem shows the sharp family with the unit is a set of effects but not `MixingClosed`.
   - **C-10, two defects:**
     - The UNIFICATION-CANDIDATE part of its known answer restates CK-2c's own note, so it is not an independent known answer.
     - The answer covers only {FP-1, GPT-AFF}, not T_cond \ {MEAS-MIX}; the model fails R5′. The row must say it does not decide the §6 label.
   - **C-11, the countermodel is relative to the right T_cond.** Each cell is a `FiniteOperationalTheory (Fin 2)`, so CMK holds. The five kernel cells cover C(i) validity, C(ii) system-to-level-one, C(iii) inert spectators, C(iv) unitary control and C(v) iterated ancilla closure. Each fails T-M through `exactAll_iff_physical_general`.
   - **C-11 and C-12, the same defect:** PLAN §6 is first-match, and WEAKENABLE (rule 3) comes before NECESSARY-RELATIVE (rule 4). A countermodel settles rules 1, 2 and 4 but not rule 3, so the stated final label is not determined by the cited source.
   - **C-12, a further gap:** the row voids v2's labels but states its answer for v1 only. Classical probability theory also satisfies R5′ and MEAS-MIX, so the answer extends to v2.
   - **Failure handling:** voiding only the labels named in each row is correct.

5. **§5 improvement rule.** The rule is generated from the scores alone (FP-4 ABSENT-AT-BOUND against PARTIAL for both replacements), and "from ABSENT-AT-BOUND to PARTIAL, logical content retained" is the strongest wording the scores permit. Only the parenthetical label conflicts (E2c).

6. **§A.31 guard.** It omits two favourable outcomes: DERIVABLE-CANDIDATE, and §5's improvement statement.

7. **Hygiene.** No `---` lines and no local paths. All-caps tokens are only labels and identifiers. No history voice or reader-instruction phrases.

#### Required edits (old → new)

**E1 (scope)**
- Old: `It extends the reduction stage (PLAN §5 Stage 3, CK-3; PLAN §6) to the two Masanes–Müller variants, alongside R-CH. It changes nothing else.`
- New: `It extends the reduction stage (PLAN §5 Stage 3, CK-3; PLAN §6) to the two Masanes–Müller variants, alongside R-CH. As the owner directed, it also adds controls C-9 to C-12 for that extension (§6), the CK-4 reporting rules of §3 to §5, and the guard of §7. It changes nothing else.`
- Old: `## 1. Extension (amends PLAN §5 Stage 3 only)`
- New: `## 1. Extension (amends PLAN §5 Stage 3)`

**E2a (owned FP-4)**
- Old: ``  - FP-4: DERIVABLE from R5′ with MEAS-MIX (Masanes–Müller Lemma 9), logical content retained; AOP-INTERFACE-2 at `2b19aad1`.``
- New: ``  - FP-4: the owning unit's finding F-1 (AOP-INTERFACE-2 REPORT r1 at `2b19aad1`): ELIM as an explicit premise of Σ_MM, and DERIV from R5′ with MEAS-MIX and Masanes–Müller Requirements 1–4 (Masanes–Müller Lemma 9), logical content retained. That unit's label is INCONCLUSIVE and its record is off `main`, so every use carries PROVISIONAL-ON-INPUTS.``

**E2c (§5 wording)**
- Old: `"from ABSENT-AT-BOUND to PARTIAL, logical content retained (DERIVABLE, not ELIMINABLE)".`
- New: `"from ABSENT-AT-BOUND to PARTIAL, logical content retained (derived by Masanes–Müller Lemma 9; owning unit's outcome: ELIM as an explicit premise, DERIV)".`

**E3 (C-10)**
- Known answer, old: `Not DERIVABLE from {FP-1, GPT-AFF}. On a ball state space, which satisfies FP-1 and GPT-AFF, the sharp family with the unit is not mixing-closed. Annotation UNIFICATION-CANDIDATE with FP-1 and GPT-AFF(a): the coin-toss mixing named in all three frozen dossiers.`
- Known answer, new: `Not derivable from {FP-1, GPT-AFF(a)(b)} alone. On a ball state space, which satisfies FP-1 and GPT-AFF as frozen, the sharp family with the unit consists of effects and is not mixing-closed. This does not decide MEAS-MIX's §6 label, which is taken against all of T_cond \ {MEAS-MIX}; the countermodel fails R5′.`
- Source, old: `; frozen dossiers in CK-2b(i) §3.1 and CK-2c §2`
- Source, new: `; FP-1 and GPT-AFF as frozen in CK-2b(i) §3.1`
- "Why these are not restatements", old: `- C-10's negative half rests on a kernel countermodel, and its annotation on dossiers frozen before CK-3.`
- "Why these are not restatements", new: `- C-10 rests on a kernel countermodel. The UNIFICATION-CANDIDATE annotation is not a control answer: §2 generates it and §7 tests it.`

**E4 (C-11)**
- Old: ``NECESSARY-RELATIVE for each: for each condition, a theory on `Fin 2` satisfies the other four and the sealed OI core and fails that condition``
- New: ``For each condition, PLAN §6 rules 1 and 2 do not fire and rule 4's countermodel exists: a `FiniteOperationalTheory (Fin 2)` (so CMK holds) satisfies the other four and the sealed OI core, fails that condition, and so fails T-M (`exactAll_iff_physical_general`). The label is NECESSARY-RELATIVE unless rule 3 fires first with a named a′, which this control does not decide.``

**E5 (C-12)**
- Control column, old: `PK-CONT(a) within R-MM/v1`
- Control column, new: `PK-CONT(a) within R-MM/v1 and v2`
- Known answer, old: `NECESSARY-RELATIVE: without continuity the requirements leave classical probability theory, which satisfies the rest of Σ_MM and fails T-U and T-F`
- Known answer, new: `PLAN §6 rules 1 and 2 do not fire and rule 4's countermodel exists, in v1 and v2: classical probability theory satisfies the rest of Σ_MM, and R5′ and MEAS-MIX, and fails PK-CONT(a), T-U and T-F. The label is NECESSARY-RELATIVE unless rule 3 fires first with a named a′, which this control does not decide.`

**E6 (guard)**
- Old: `That means every DERIVABLE, ELIMINABLE or WEAKENABLE label, and every UNIFICATION-CANDIDATE annotation.`
- New: `That means every DERIVABLE, DERIVABLE-CANDIDATE, ELIMINABLE or WEAKENABLE label, every UNIFICATION-CANDIDATE annotation, and §5's improvement statement.`

#### Nits (optional)

- **N1.** Old: `- the common property is stated in words already in those frozen dossiers;` New: `- the common property is stated in words already in those frozen dossiers, quoted from each;`
- **N2.** Old: `The annotation never enters §4 or §8.` New: `The annotation never enters PLAN §4, PLAN §8 or Axis X.`
- **N3 (C-9).** Add "with every hypothesis of Barrett's Corollary 1 matched to a member of T_cond \ {NS} or an E link (E-PUB rule)".
  - If NS comes out DERIVABLE, CK-4 should report that this bears on L10's CK-2c category, without revising CK-2c.
- **N4 (overlap with AOP-INTERFACE-2).** A MEAS-MIX reduction against R5′ could decide the owning unit's Q-RED R-3 (closure of the measurement set). State that such a result is passed to AOP-INTERFACE-2 as an input, and recorded here as OPEN (owned).

***

## 6. Diff check: amendment A1 r1 at `363d5dca`. Verdict: ACCEPT

Delivered to the coordinating session at 2026-11-30 19:06 UTC.

**Verdict: ACCEPT.** The edits to A1 at `363d5dca` are applied correctly: E1–E6, N1 and N2 are verbatim, and N3 and N4 read correctly. The diff from `ee98f21c` touches `A1-CK3-SCOPE.md` only, and nothing changed beyond these items.

| Item | Result |
|---|---|
| E1 (scope statement and §1 heading) | Confirmed, verbatim |
| E2a (owned FP-4 outcome, F-1, INCONCLUSIVE, PROVISIONAL-ON-INPUTS) | Confirmed, verbatim |
| E2c (§5 wording) | Confirmed, verbatim |
| E3 (C-10 known answer, its source cell, and the "not restatements" line) | Confirmed, verbatim |
| E4 (C-11) | Confirmed, verbatim |
| E5 (C-12, control column extended to v2) | Confirmed, verbatim |
| E6 (guard list) | Confirmed, verbatim |
| N1 (trigger quotes the shared words from each dossier) | Confirmed, verbatim |
| N2 (annotation never enters PLAN §4, PLAN §8 or Axis X) | Confirmed, verbatim |
| N3 (C-9 hypothesis matching; L10 bearing reported without revising CK-2c) | Confirmed, correct |
| N4 (MEAS-MIX against R5′ that would decide Q-RED R-3 is passed to AOP-INTERFACE-2 and recorded as OPEN (owned)) | Confirmed, correct and correctly placed |

One optional nit, not required: C-10's control column still says "MEAS-MIX against FP-1 and GPT-AFF(a)", while its known answer now says GPT-AFF(a)(b). To align them, change the control column to `MEAS-MIX against FP-1 and GPT-AFF(a)(b) within R-MM/v2`.

***

## 7. Targeted check: CK-3 at `82707691`. Verdict: REVISE, with one substantive change

Delivered to the coordinating session at 2026-11-30 19:17 UTC.

**CK-3 targeted check (`82707691`, CHECKPOINT-CK3.md, sha256 `c01e5315…`). Overall verdict: REVISE, with one substantive change.**

**The substantive change is PK-CONT(a).** It does not meet PLAN §6 rule 3 as frozen. Its label must be NECESSARY-RELATIVE, and F-R1 must be narrowed.

**The rest holds**, subject to one text disclosure on R-3-1 and two nits:
- The C-10 failure is real, and the defect is mine: E3 added the false clause "the countermodel fails R5′".
- NS stays DERIVABLE.
- The PK-LOC and QA.drives countermodels are valid.
- CMK OPEN is the right label.

**What I read (read-only):** the checkpoint; the A1 diffs `363d5dca`→`d7fa9618`→`82707691`, where CK-3 adds only its own file; the kernel sources at `D`; and Masanes–Müller arXiv:1004.1483v4 and Barrett quant-ph/0508211v3, downloaded to my [local path redacted].

| # | Item | Verdict |
|---|---|---|
| 1 | C-10 failure; v2 void scope | CONFIRM (the failure is real and voids v2 only) |
| 2 | C-9, R-3-1, NS DERIVABLE | CONFIRM the label; REVISE the disclosure (E-a) |
| 3 | PK-CONT(a) WEAKENABLE to NCB; R-3-2; F-R1 | REVISE (E-b) |
| 4 | PK-LOC NECESSARY-RELATIVE (real QT on SO(n)) | CONFIRM |
| 5 | QA.drives via `substratumClass` | CONFIRM (nit N1) |
| 6 | CMK OPEN | CONFIRM (nit N2) |
| 7 | F-B1 printed with R-CH's rank; no frozen object changed | CONFIRM |

#### 1. C-10

- **The writer is right.** Masanes–Müller define the term explicitly: Requirement 5′'s source "calls a state 'completely mixed' if it is in the relative interior of state space".
- **On the ball, R5′ holds:**
  - Every interior state is completely mixed.
  - Every boundary state b is pure and is perfectly distinguished from −b by {sharpEff(b), u − sharpEff(b) = sharpEff(−b)}, which lies in `sharpUnitFamily`.
  - So the countermodel satisfies R5′. This matches the Lemma 9 proof, where only the tight effects follow and "they generate the set of all effects" carries the mixing step.
- **Consequence.** The clause I inserted in E3 was false: a defect in the frozen expected value. Under A1 §6, C-10's row voids the reduction labels of R-MM/v2 only. CK-2c and v1 are unaffected.
- **Recommendation on Q-B3-1: approve C-10′.** C-10′ is the decisive clause alone: "Not derivable from {FP-1, GPT-AFF(a)(b)} alone: on a ball state space, which satisfies FP-1 and GPT-AFF as frozen, the sharp family with the unit consists of effects and is not mixing-closed (`not_fullEffects_of_orbit`)."
  - Keep the failed result and its disclosure, as §A.41 requires.
  - Record "the countermodel satisfies R5′" as finding F-R5 ([P-here]), not as a control answer.
  - Then enter v2's labels from §3, with E-b applied there too.
  - Why this is sound: the failure exposed no defect in the candidate, and the decisive clause was frozen and obtained.

#### 2. C-9, R-3-1 and NS DERIVABLE

- **Barrett's proof**, read first-hand: perform the operation on B first; then, whatever operation is done on A, "the marginal probability of outcome oB is equal to the probability of oB in the case that the operation on system B came first."
- **What that step needs:**
  - Assumption 4 (commutation), which is FP-3(a);
  - the rule that an earlier outcome's probability is a function of the state (GPT-AFF(b));
  - normalization of the later operation: its outcome probabilities sum to 1, so marginalizing over it restores the earlier probability.
- **The third point is not mere bookkeeping.** It is the content of causality in Chiribella et al.: Axiom 1, a unique deterministic effect. That is FP-5's content, which CK-2c removed as "no Masanes–Müller hypothesis".
- **The label is still legitimate.** In both Barrett's framework and Masanes–Müller's, states are normalized and every operation's outcomes sum to 1, so R-3-1 is a correct reading of the framework in which every R-MM member is stated. NS is therefore DERIVABLE (E-PUB), not DERIVABLE-CANDIDATE.
- **The disclosure must name what R-3-1 carries (E-a).** Without it, F-R2 ("what OI lacks is a source for FP-3(a)") understates what OI must supply.
- **Q-B3-2, part R-3-1: confirm, with E-a.**

#### 3. PK-CONT(a) to NCB (maximum skepticism)

**Checks that pass:**
- **The characterization holds without continuity.** Masanes–Müller say "all the analysis in this work is done without imposing continuity" and "the only theories compatible with them are CPT and QT". Every hypothesis lies in T_cond \ {PK-CONT(a)}: Requirements 1–5 are FP-2, PK-LOC, CP-SUBS, PK-CONT(b) and FP-4, plus the framework (GPT-AFF, FP-1, FP-3, NS).
- **Theorem 4 holds as cited.** "The only GPT with d₂ = 1 satisfying Requirements 1–5 is classical probability theory."
- **a ⇒ a′ is valid relative to PK-CONT(b).** The transformations are linear, so the group acts continuously. The orbit is a continuous image of a connected group, hence connected. Capacity 2 gives at least two pure states, and a connected Hausdorff set with two points is infinite.
- **The route closes with a′.** NCB excludes CPT, which leaves QT.

**The decisive failure: the separating witness.** Masanes–Müller state that "the only theory with state spaces having finitely-many pure states, and satisfying the requirements, is CPT".
- The square gbit has finitely many pure states and is not CPT, so it violates T_cond \ {a}.
- Within T_cond \ {a}, a′ ⇒ QT ⇒ a, since QT's reversible groups are connected. So a and a′ are equivalent there, and no separating witness exists in that class.
- The absolute reading fails too: a ⇏ a′, because a classical bit with the trivial (connected) group satisfies a and fails a′.

**The reading:** R-3-2 takes the implication relative to the class but the separation absolutely, mixing two classes. That loosens rule 3 as frozen, and under neither consistent reading is NCB strictly weaker. Rule 3 does not fire, and rule 4 does, by C-12's classical countermodel.

**Q-B3-2, part R-3-2: reject.** PK-CONT(a) is NECESSARY-RELATIVE. The real content is an equivalent replacement given the rest, and it is already stated by Masanes–Müller.

**F-R1 overstates scope in two ways:**
- It is not NEW: it is Masanes–Müller's own remark.
- It does not "remove" AW-1. The reconstructed theory's reversible group is still connected, so the continuity requirement moves from a premise to a consequence that the completion (L20, U) must realize.

#### 4. PK-LOC

Real QT with its reversible transformations restricted to SO(n) satisfies every other member:
- FP-1, GPT-AFF, FP-2, NS, and FP-4 (all effects);
- FP-3(a): local SO(n)⊗SO(m) maps commute;
- FP-3(b): real composites are real-QT systems, also restricted to SO;
- CP-SUBS: subspaces of real QT are real QT;
- PK-CONT(a): SO(n) is connected;
- PK-CONT(b): SO(n) is transitive on the unit sphere, hence on pure states, for n ≥ 2 (the rebit's rotation by 2θ included).

It fails PK-LOC (Hardy–Wootters) and T-F. One subtlety: the swap on ℝ²⊗ℝ² has determinant −1, so it is unavailable. No frozen member requires the swap, so this does not invalidate the model.

#### 5. QA.drives

All the kernel identifiers exist and state what CK-3 says:
- `substratumClass_arch`, `_contextStable`, `_labelInvariant` and `_daggerStable` are in StructuralClosure.
- `substratumClass_not_drivesElementary`, also in StructuralClosure, proved through `substratumGen_not_qm`.
- `substratumTheory_not_phaseFree` is in RouteB.

The countermodel satisfies T_cond \ {drives} (CMK plus the four fields) and fails T-M.

#### 6. CMK

OPEN is correct under PLAN §6 first-match:
- Rules 1 and 2 cannot fire, because every other member presupposes CMK.
- Rule 3: no weaker kinematics exists in which the other members can even be stated.
- Rule 4: any model of the others is a CMK model by typing, so no countermodel can exist.
- The named missing step is right.

#### 7. Frozen objects

The checkpoint is a single-file addition, and F-B1 is printed with R-CH's rank.

#### Required edits (old → new)

**E-a (R-3-1 disclosure)**
- In §1, C-9 note.
  - Old: `  - The temporal step ↔ GPT-AFF(b) ("every outcome probability is an affine function of the state").`
  - New: `  - The temporal step ↔ GPT-AFF(b) ("every outcome probability is an affine function of the state"), together with normalization of the later operation (reading R-3-1).`
- In §6, R-3-1.
  - Old: `It is not a separate premise. C-9 and NS's label depend on this reading.`
  - New: `It is not a separate premise within the Barrett and Masanes–Müller framework. It carries the content of causality (Chiribella et al., Axiom 1), which CK-2c removed as FP-5. C-9 and NS's label depend on this reading.`
- In §5, F-R2.
  - Old: `What OI lacks is a source for FP-3(a) (the operational separation of subsystems), not NS itself.`
  - New: `What OI lacks is a source for FP-3(a) (the operational separation of subsystems) and for the normalization of R-3-1 (causality), not NS itself.`

**E-b (PK-CONT(a))**
- In §2.3, the PK-CONT(a) row.
  - Old: `| **WEAKENABLE** | weakenable | a′ = **NCB**; see the PK-CONT(a) note below the table |`
  - New: `| NECESSARY-RELATIVE | necessary | C-12 (classical probability theory). Rule 3 does not fire: given T_cond \ {PK-CONT(a)}, NCB is equivalent to PK-CONT(a); see the PK-CONT(a) note below the table |`
- In the PK-CONT(a) note, the heading.
  - Old: `**PK-CONT(a) note: the weakening.**`
  - New: `**PK-CONT(a) note: an equivalent replacement, not a weakening.**`
- In the PK-CONT(a) note, the witness.
  - Old: `- **Separating witness.** a′ ⇏ a: the square gbit, with four pure states and the finite dihedral group transitive on them.`
  - New: `- **No separating witness in the class.** The square gbit satisfies a′ and not a, but it violates T_cond \ {a}: by Masanes–Müller, the only theory with finitely many pure states satisfying the requirements is CPT. Within T_cond \ {a}, a′ implies QT and hence a, so the two are equivalent there. Without T_cond \ {a}, a ⇏ a′ (the classical bit with the trivial group). Rule 3 does not fire under either reading.`
- In §4, the skepticism row.
  - Old: `| none; a′ passes the import test | WEAKENABLE, with R-3-2 disclosed |`
  - New: `| none; a′ passes the import test | NECESSARY-RELATIVE (rule 3 fails: no separating witness satisfies T_cond \ {a}); the replacement by NCB is recorded as F-R1 |`
- In §5, F-R1.
  - Old: `- **F-R1. R-MM needs no continuity, only a non-classical bit (NEW).**`
  - New: `- **F-R1. Given the rest of R-MM, continuity is equivalent to a non-classical bit (CONFIRMING; Masanes–Müller's own remark).**`
  - Old: `  - Masanes–Müller's characterization (CPT or QT, without continuity) lets PK-CONT(a) weaken to NCB.`
  - New: `  - Masanes–Müller's characterization (CPT or QT, without continuity) lets NCB replace PK-CONT(a) with the route still closing. Given T_cond \ {PK-CONT(a)} the two are equivalent, so this is a replacement, not a weakening under PLAN §6 rule 3.`
  - Old: `NCB is a statement about the number of pure states, not about continuity in time, so that conflict is removed for R-MM.`
  - New: `NCB is a statement about the number of pure states, not about continuity in time, so for R-MM the conflict moves from a premise to a consequence: the reconstructed theory's reversible group is connected, and the completion must realize it (L20, U).`
- In §6: delete the R-3-2 bullet, or mark it "rejected (owner, Q-B3-2)" once the owner rules.
- In §7, Q-B3-2: the PK-CONT(a) entry is moot, because the label is NECESSARY-RELATIVE under either reading.

#### Nits

- **N1 (§2.2).** Old: `so it is not QM, and it fails T-M and T-U.` New: ``so it is not QM (`substratumGen_not_qm`), and it fails T-M.``
- **N2 (§2.1, CMK basis).** Old: `so no model of T_cond \ {CMK} is definable and rule 4 cannot be witnessed.` New: `so every model of T_cond \ {CMK} is a CMK model by typing, and rule 4 cannot be witnessed.`

#### Owner recommendations

- **Q-B3-1:** approve C-10′ (the decisive clause only), keep the failed result on record, and enter v2's labels with E-b applied.
- **Q-B3-2:** confirm R-3-1 with the E-a disclosure, so NS stays DERIVABLE. Reject R-3-2, so PK-CONT(a) is NECESSARY-RELATIVE and F-R1 is narrowed as above.

***

## 8. Result review: CHECKPOINT-CK3-R1 and CK-4 at `2a86c79a`. Verdict: REVISE (text only; nothing blocks)

Delivered to the coordinating session at 2026-11-30 19:33 UTC.

**BRIDGE-2 result review: CHECKPOINT-CK3-R1.md (sha256 `94d8dc15…`) and CK-4.md (sha256 `9b7c6137…`) at `2a86c79a`. Verdict: REVISE (text only; nothing blocks).**

- **CK3-R1** is correct, apart from two nits.
- **CK-4's verdict, counts and structure** are right, but five statements are false or out of scope (E1–E7 below):
  - A SUPPORTED member that does select is described as not selecting, in two places.
  - The list of members that exclude the non-quantum theories is wrong.
  - The conjunct count is wrong.
  - F-R3 is classed NEW although its kernel half is already on `main`.
  - The section reference for the Main propagation flag is wrong.
- **What I checked, read-only:**
  - CK-2c and CK-2b(i) at `2a86c79a`, and the kernel sources at `D`.
  - Owner comment #914 c.7289371615.
  - Masanes–Müller 1004.1483v4, Chiribella et al. 1011.6451v3, Barrett quant-ph/0508211v3 and Renou et al. 2101.10873, read first-hand.
  - The commit adds only the two files.

| Item | Verdict |
|---|---|
| CK3-R1 1: E-a, E-b, N1 and N2 applied; DV-R1 | CONFIRM (nit n1) |
| CK3-R1 2: C-10′ recorded, failed C-10 kept, wrong expectation documented | CONFIRM |
| CK3-R1 3: R-MM/v2 formal labels; real QT satisfies R5′ and MEAS-MIX | CONFIRM (nit n2) |
| CK-4 1: verdict GAP, PROVISIONAL-ON-INPUTS, unchanged and generated by the frozen rule | CONFIRM |
| CK-4 2: axes kept separate; counts R-CH 6/0, R-MM 4/4, R-K 2/2 | CONFIRM counts; REVISE E1 and E7 |
| CK-4 3: four-way classification | REVISE E2 |
| CK-4 4: §6 "smallest physically defensible set" | REVISE E3 and E4 |
| CK-4 5: §5 observable versus representational | REVISE E5 |
| CK-4 6: §8 propagation flags | REVISE E6 (report-only is confirmed; Main is unchanged) |
| CK-4 7: finding classes | REVISE (F-R3) |
| CK-4 8: owner quotes and off-`main` trace | CONFIRM |
| CK-4 9: hygiene | CONFIRM |

#### What checks out

- **CK3-R1 1 (edits applied).**
  - E-a is applied at all three sites. The Chiribella et al. quotation matches Axiom 1 verbatim.
  - E-b is applied in substance: the NECESSARY-RELATIVE label, the reason rule 3 fails under both readings, F-R1 narrowed with Masanes–Müller quoted verbatim, and the conflict moved to L20.
  - DV-R1's reading is the one I intended.
  - N2 is applied.
- **CK3-R1 2 (C-10′).** The failed C-10 is kept, its false clause is documented, and its provenance ("introduced at confirmation of A1") is accurate.
- **CK3-R1 3 (v2 labels).** Real QT satisfies R5′ and MEAS-MIX.
  - R5′: a rank-deficient real density matrix is perfectly distinguished from a state supported on its kernel, by the real projector onto the support.
  - MEAS-MIX: all effects are available.
  - Restricting the group to SO(n) affects neither.
  - The classical countermodel for C-12 in v2 also holds: it satisfies R5′ (Chiribella et al.) and MEAS-MIX.
- **CK-4 1 (verdict).** The verdict matches CK-2c §6, and the per-route U and unreached lists match CK-2c §3 and §6.
- **CK-4 2 (counts).**
  - Axis M: R-CH reaches six structures (all through IQ), R-MM four, R-K two.
  - Axis X: R-CH 0, R-MM 4. R-K's 2 includes T-SS reached by assuming BALL. That is permitted by A1 §4 and disclosed as "assumed", so it is acceptable.
- **CK-4 8 (quotes and trace).** The owner quotes match c.7289371615, and the off-`main` trace classifies each reference separately.
- **CK-4 9 (hygiene).** No `---` lines, no local paths, no history voice.

#### What is wrong

- **The "selects" claims (E1, E2).** Two passages state that no SUPPORTED member selects quantum theory, because classical and boxworld theories satisfy them all. For PK-CONT(a) this is false. Classical probability theory fails PK-CONT(a) (C-12), and so does boxworld (its reversible group is finite). PK-CONT(a) is the SUPPORTED member that excludes both. It is SUPPORTED only in its source's terms, and that support conflicts with AW-1.
- **The excluder list in §6 (E3).** It names PK-LOC, PK-CONT(b) and CP-SUBS as the members that exclude classical theory or boxworld. Classical theory satisfies all three. Boxworld satisfies PK-LOC, and its single systems satisfy PK-CONT(b). The actual excluders (CK-2c §4) are:
  - PK-CONT(a), for the classical bit and boxworld;
  - PK-LOC, for real and quaternionic QT;
  - the Masanes–Müller theorem as a whole, for D×D and the PR box.
- **The conjunct count in §6 (E4).**
  - v1, as listed in §3(1): GPT-AFF(a), GPT-AFF(b), FP-1, FP-2, FP-3(a), FP-3(b), PK-LOC, CP-SUBS, PK-CONT(a), PK-CONT(b) and FP-4. That is eleven conjuncts.
  - v2 replaces FP-4 with R5′ and MEAS-MIX, giving twelve.
  - "Smallest" is relative to the bound, and v1's eleven include FP-4 at ABSENT-AT-BOUND.
  - The "not defensible as a whole" paragraph is otherwise clear and within scope.
- **Renou et al. and CMK (E5).**
  - Renou et al. falsify real QT under the standard tensor-product composition of independent sources, so the observable difference is in the field, conditional on that composition rule.
  - Hardy–Wootters is a structural result (local tomography fails), not an experiment.
  - Calling CMK "representational only" contradicts the observable real-versus-complex difference. What is representational is that R-CH supplies the setting rather than deriving it.
- **The propagation flags in §8 (E6).**
  - Main:364 is in §3.2, not §3.4.
  - The no-signalling flag must keep its scope: in the GPT framework, operational no-signalling follows from FP-3(a) and causality. In OI, Main:420's requirement relocates to FP-3(a), which OI does not supply.
- **F-R3's class.** Its R-CH/c half is already proved on `main`:
  - `substratumClass_structurallyClosed` and `quantumArchitecture_iff_drives_of_closed` (StructuralClosure, "FOR A STRUCTURALLY CLOSED CLASS, QUANTUM IS EXACTLY DRIVING") state it.
  - CMK is "taken as given" at Main:574.
  - So F-R3 is CONFIRMING, not NEW.
- **F-B1 and F-1** stay NEW: both concern this unit's frozen criterion and register.
- **F-R1, F-R2 and F-B2** are correctly CONFIRMING.

#### Required edits to CK-4 (old → new)

**E1 (§2)**
- Old: `But no member it rests on is supplied by OI at I-3, and none that selects quantum theory is better than PARTIAL.`
- New: `But no member it rests on is supplied by OI at I-3. Of the members that exclude non-quantum panel theories, PK-LOC is PARTIAL, and PK-CONT(a) is SUPPORTED only in its source's terms, a support that conflicts with OI's discrete update (AW-1).`

**E2 (§3(2))**
- Old: `- None of the SUPPORTED members selects quantum theory: the classical and boxworld theories satisfy them.`
- New: `- Of the SUPPORTED members, only PK-CONT(a) excludes any non-quantum panel theory: the classical bit and boxworld fail it (C-12). The others are satisfied by classical and boxworld theories.`

**E3 (§6)**
- Old: `  - Every member that excludes classical theory or boxworld is PARTIAL: PK-LOC, PK-CONT(b), CP-SUBS.`
- New: `  - The members that exclude the panel's non-quantum theories are PK-CONT(a) (the classical bit and boxworld) and PK-LOC (real and quaternionic QT, PARTIAL). D×D and the PR box are excluded only through the Masanes–Müller theorem as a whole.`

**E4 (§6)**
- Old: `That is the twelve conjuncts listed in §3(1), with causality carried by reading R-3-1.`
- New: `That is the eleven conjuncts listed in §3(1) for v1, or twelve for v2 (FP-4 replaced by R5′ and MEAS-MIX), with causality carried by reading R-3-1. "Smallest" is relative to this unit's bound and to single-member reduction (CK-3 DV-2).`

**E5 (§5)**
- Old: `  - Observable within the comparison class: real versus complex QT differ in network experiments (Renou et al.; Hardy–Wootters), which is what PK-LOC and T-F carry.`
- New: `  - Observable within the comparison class: real and complex QT differ in network experiments under the standard tensor-product composition of independent sources (Renou et al.), which bears on T-F. The failure of local tomography in real QT (Hardy–Wootters) is a structural difference, carried by PK-LOC.`
- Old: `  - Representational only: the choice of the complex-matrix setting (CMK), and the permutation unitary or density register of a realization (L3, L20's (A)).`
- New: `  - Representational: the permutation unitary or density register of a realization (L3, L20's (A)). In R-CH the complex-matrix setting (CMK) is supplied, not derived, so its observable content (the field) is assumed there rather than tested.`

**E6 (§8)**
- Old: `- **Main §3.4, the operational-reconstruction paragraph (Main:364).**`
- New: `- **Main §3.2, the operational-reconstruction paragraph (Main:364).**`
- Old: `  - Operational no-signalling (Main:420) follows from operational separation together with causality.`
- New: `  - In the GPT framework, operational no-signalling follows from operational separation (FP-3(a)) together with causality (Barrett, Corollary 1). For Main:420, the requirement would then relocate to FP-3(a), which OI does not supply.`

**E7 (§2)**
- Old: `At I-2 and I-1, every structure is reached only by REPRESENTED-ONLY links: L3, L16 at I-1, and L20's (A).`
- New: `At I-2 and I-1, no structure is reached: the links serving them there are REPRESENTED-ONLY (L3, L16 at I-1, L20's (A)) or U.`

**F-R3 (§7)**
- Old: `| F-R3 | R-CH's import is its setting; in R-CH/c, OI's monomial class lacks only the elementary drives | NEW | CK-3 |`
- New: ``| F-R3 | R-CH's import is its setting (CMK, taken as given at Main:574), so §6 cannot test it; in R-CH/c, OI's monomial class lacks only the elementary drives | CONFIRMING (kernel on `main`: `quantumArchitecture_iff_drives_of_closed`, `substratumClass_structurallyClosed`) | CK-3 |``
- Old: `- Gem on F-B1, F-1 and F-R3, each stronger than a restatement and each exposing a hidden assumption: of the ranking, of the K chain's register, and of R-CH.`
- New: `- Gem on F-B1 and F-1, each stronger than a restatement and each exposing a hidden assumption: of the ranking and of the K chain's register. F-R3 confirms a kernel result already on main.`

#### Nits (optional)

- **n1 (CK3-R1 §7, N1).** The superseded clause is not quoted verbatim. CK-3 reads "Exact QM implies phase-free richness (`oiPlusMin_of_qm`), so it is not QM, and it fails T-M and T-U."
- **n2 (CK3-R1 §5, PK-LOC).** Old: `by the same kernel argument as in Chiribella et al.` New: `by the support argument: a rank-deficient state is perfectly distinguished from a state supported on its kernel`. This avoids reading "kernel" as the Lean kernel.
- **n3 (CK-4 §5).** Old: `  - R-MM states what would have to be explained:` New: `  - R-MM states what would have to be explained (its T_cond, §3(1)), notably:`

***

## 9. Diff check: result-review corrections at `2a50676d`. Verdict: ACCEPT

Delivered to the coordinating session at 2026-11-30 19:34 UTC.

**Verdict: ACCEPT.** Every edit at `2a50676d` is applied correctly and changes nothing beyond what was asked. The diff from `2a86c79a` touches only CK-4.md and CHECKPOINT-CK3-R1.md. No verdict or label changed.

| Item | Result |
|---|---|
| E1 (§2, the excluders and PK-CONT(a)'s SUPPORTED-in-source status) | Confirmed, verbatim |
| E2 (§3(2)) | Confirmed, verbatim |
| E3 (§6, the excluders) | Confirmed, verbatim |
| E4 (§6, eleven conjuncts for v1 and twelve for v2; scope of "smallest") | Confirmed, verbatim |
| E5 (§5, Renou et al. and Hardy–Wootters; CMK) | Confirmed, verbatim, both bullets |
| E6 (§8, Main §3.2; the scoped no-signalling flag) | Confirmed, verbatim |
| E7 (§2, nothing reached at I-2 or I-1) | Confirmed, verbatim |
| F-R3 row and the productivity line | Confirmed, verbatim |
| n1 (CK3-R1, the superseded clause) | Confirmed: now matches CK-3's text exactly |
| n2 (CK3-R1, the support argument) | Confirmed, verbatim |
| n3 (CK-4 §5) | Confirmed, verbatim |
| New CK-4 §12 | Confirmed: it summarizes each correction accurately and claims nothing beyond what the edits did |

The new §12 is a list of corrections inside the record itself. That is acceptable here because CK-4 is a verification record, not manuscript text, so the no-self-narration rules of §A.27 and §A.30 do not apply to it.
