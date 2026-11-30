# Independent reviews of GRAV-PHYS

The full texts of the independent non-author model reviews of this unit, in the order delivered, as each reviewer returned it to the coordinating session. A review is evidence of model review, not independent mathematical verification (§A.46 item 8).

**Redactions (§A.42 item 4).** None.

**Normalizations.** None. No other character of a delivered text is changed.

***

## 1. Plan review: plan rev0 at `930963d8`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 17:02 UTC.

**Independent plan review: GRAV-PHYS rev0 at 930963d8 (PR #1685), D = dac20314**

The review was read-only. I made no file, git or GitHub writes. The GETs were limited to the authorized Issues: #873, #914, #1245 and #1169.

**Verdict: REVISE**

The plan has the right outline: H-NULL as a baseline, an E3 guard, an import detector with countercontrols, and a G-BD branch that does not invent a consumer. The citations largely resolve. As a decision procedure, though, it fails in four ways:
- Its import detector would fire on the plan's own predictions and on any output that matches observation.
- No observation check sits before SELECTED.
- The label ladder has a gap a hypothesis can fall through, and one label is in the wrong order.
- Three of the seven principles are already decided by results on `main`.

**What I verified (passes)**

Owner records, each read and quoted correctly with author and time:
- #873 c.7285204073 (scope and the two quotes);
- #914 c.7282543616, c.7284538982 ("No further diffusivity investigation is authorized.") and c.7283685716 (eight lanes);
- #873 c.7282169876 (G3 accepted; "does not establish … impossible");
- #1245 c.7276768866 (decision N).

Tiers match the Issues: #1245 is High, owner-ranked (c.7163939634), and #873 is High (provisional).

Citations at D. Each says what the plan claims:
- GR:112–132, with H-BD at :122 and the linear criterion at :128, including the φ_0 example;
- GR:342, :352, :354, :358, :422–432 (ρ_s = ρ_crit, using the first law and the supplied Friedmann scale), :575 and :581;
- SM:122 and :124 (uniform class under H-µ(φ,Θ), assumed); SM:160 (conditional Jacobson; Λ free); SM:294–296 (E, Q_B and P_C are conserved over ℤ/qℤ);
- Main:298 (update), Main:426 (graph cone against wave speed 1/√3; which is c is not derived), Main:16–18 and Main:370;
- the Lean names `shift_modsq` and `phase_families_shift'`.

Records:
- The E10 record (`drafts/g3-w1-20261120/RESULT.md`): 47 of 47 classes are trivial (λN). It is WIP and has no review at its commit, as EVIDENCE says.
- The H-BD derive REPORT: K1 gives fraction ½; K7 makes L-obs fire for the Main:298 update in 1D; Part 2 gives W-FAILS(k′) for 8k′+14 ≤ N_acc through R-tri, R-low and B-up; L10, other cuts and q > 2 are open.
- G3 at 31c181ff: R-B is UNDECIDED, and its two open steps are restated faithfully (REPORT R-B section).
- EVIDENCE's claim that no `papers/` or `book/` line changed between c5f36e50 and D holds: the diff is empty.
- Neither 31c181ff nor 13929ede is an ancestor of D. a063286f is.

Physics of the controls:
- C-ZERO is correct for every λ (N is constant on a fixed site set).
- C-NULL is correct: g_μν k^μ k^ν = 0 for null k.
- C-EP is correct: T = −ρg gives p = −ρ, so ρ + p = 0. A shift T → T + λg leaves ρ + p unchanged, so the equivalence principle (EP) cannot fix λ.
- C-FRW, K1, K7, C-LIN, C-DIRAC and C-TUNE all have correct known answers.
- The literature identifiers are correct: J95, F07 (hep-th/0702091), EvEMU11 (1008.1196), ADGS04 and W89.

**Required items**

**R1. The output point and D-IMP make SELECTED unreachable, and D-IMP fires falsely** (PLAN §3, §4 D-IMP).

The problems:
- (a) Any gravitating coefficient passes through the response law 𝓘1. "8πG in the response" is also on the T list. So by D-IMP's "enters before the output" clause, every G-REF chain is REFORMULATION before it can reach label 7 or 8. G3 handled this with an earliest-import rule for items that enter after the response; this plan has no equivalent.
- (b) ε = 2√σ l_p is a T item, so converting λ/ε³ into physical units fires the detector.
- (c) The clause "output equals a T item up to O(1) by dimensions alone" is not decidable as written. It also fires on:
  - H-COV's own preregistered prediction (w = −1 is on the T list);
  - any empirically adequate output (ρ ≈ 0.7 ρ_crit is H²/G up to O(1)).
  The pipeline therefore rejects exactly the outputs that would succeed.
- (d) If the F07 "clean" countercontrol is read as giving gravitational mass through a response law, it may fire too, which would VOID every verdict.

Fix:
- Define the G-REF output on the source side and in lattice units: λ per site, or the covariant form of the λN term.
- Declare 𝓘1 and the ε calibration as downstream conditions, so the top G-REF label is SELECTED-CONDITIONAL{𝓘1} unless the owner says otherwise.
- Make D-IMP a provenance test: it fires when a T or 𝓘 item appears in the premise ledger upstream of the output.
- Demote the dimensional-coincidence clause to a trigger that reruns the planted-import trace on that chain. It should not assign a label.
- Check the F07 chain against the rewritten rule before freezing.

**R2. No observation check before SELECTED** (PLAN §3 labels, §2 dossiers).

A principle that fixes λ at a value 10^120 away from observation can currently be labelled SELECTED.

Fix:
- Add a §A.24 raw/direct-miss criterion: REJECTED-EMPIRICAL, ordered before labels 7 and 8.
- Add a known-answer pre-check for H-EQ. Setting the zero at the invariant uniform class leaves today's vacuum with a departure of O(1) per site in lattice units, so the residual density is O(ε⁻⁴) unless the departure per site is about 10⁻¹²². Under §A.16 this is the cheapest decisive check.

**R3. The ladder has a fall-through gap and an ordering error** (PLAN §3).

The problems:
- (a) A hypothesis that fixes the target with D-IMP silent and no open input, but whose prediction does not come out, gets no label.
- (b) NO-SELECTION (5) comes before UNDECIDED (6). H-COV, whose freedom hinges on the out-of-scope native E, would therefore be recorded as a negative.
- (c) Headline (ii) does not say what happens when the §A.31 pressure test fails.

Fix:
- Add a label for "fixes the target, no independent prediction" (for example FIXED-UNPREDICTIVE, which fails the Layer-0 test).
- Define NO-SELECTION as "shown to leave λ or the bound free", or move UNDECIDED above it.
- State that a failed pressure test relabels the hypothesis by the first match after the failure.

**R4. Q-R2's known answers are incomplete, and H-COV's prediction is a restatement** (PLAN §1 G-REF, §2 H-COV, §4 C-ZERO).

The problems:
- (a) "Local conservation is a property of reversible local rules (Main:370)" is false as a general statement. Bijectivity and locality give no nontrivial additive invariant; E10 found only λN in 47 classes.
- (b) Any constant λ′g is conserved and has w = −1, so "w = −1 exactly" is what every such term gives. It is not an independent prediction.
- (c) On a fixed site set, the covariant form of a conserved count is a current n u^μ. Its natural stress form in the lattice frame is dust (n u^μ u^ν, w = 0), not λ′g. The fork λ′g, dust or zero is exactly Q-R2, and the plan states no known answer for it.
- (d) C-ZERO leaves out two further freedoms:
  - the scale of E (E → μE + λN);
  - for the exact rule, the other invariants Q_B and P_C of SM:296. The reference problem is choosing an element of span{E, Q_B, P_C, N}, not only λ.

Fix:
- Correct the motivation.
- Add the λ′g / dust / zero fork as the known-answer analysis for Q-R2.
- Extend C-ZERO to cover μ and the Q_B/P_C span.
- Either replace H-COV's prediction or record that it has none and accept the label that follows.

**R5. Three hypotheses are already decided on `main`. Record them instead of scheduling them** (PLAN §2).

- **H-CONE-EM.** R-tri (H-BD derive Part 2, with K7 and K8 as controls) shows that coefficient 1 sits at graph distance m along the axes, outside the emergent cone (Main:426). With GR:128 (fraction ≥ ½ when L ≠ 0), its own rejection criterion therefore already fires for the exact and counting form. Its "coarse-grained real lift" is a surrogate, not the construction (Code Review Rules), and it defers to H-MEAS anyway. Record it as REJECTED (exact/counting) and remove it.
- **H-BX.**
  - K1 is fatal on its face. A frozen d drives b with no energy leaving D. Ordinary physics agrees: a static potential acts without doing work.
  - The dossier also contradicts CK-5, which freezes dossier text, by requiring a statement added "before analysis".
  - Either state now a property that survives K1, or record H-BX as REJECTED (K1). Q-X then collapses.
  - Q-X's "counts as one independent prediction" is a consistency-axis effect (§A.23) and should go in any case.
- **H-EP.** By C-EP, the EP is invariant under λg shifts, so NO-SELECTION is guaranteed by construction (EVIDENCE N3 already says so). Record it as NO-SELECTION, and move its lattice-frame content into R4's dust branch, where it has content: dust has ρ + p ≠ 0.

**R6. H-BI is not distinct from H-NULL as written** (PLAN §2 H-BI).

The problems:
- Exchange fixes only differences of E. "Non-exchangeable uniform density does not gravitate" therefore presupposes a privileged split of E + λN that the principle does not supply. Without a criterion that fixes the zero, H-BI is H-NULL.
- Its prediction restates its own property.
- The representation conflates the energy current through a boundary (zero for every static configuration, a static star included) with the Gauss or quasilocal gravitational flux (nonzero for a uniform ρ).
- C-REL rests on F07, which establishes passive mass (how the Casimir energy falls). G-REF is about active sourcing.

Fix:
- State in the dossier now the criterion that fixes the zero, or merge H-BI into H-NULL.
- Either narrow C-REL to passive mass, or add an active-mass datum such as Bartlett & van Buren, Phys. Rev. Lett. 57, 21 (1986).

**R7. H-MEAS contains a false preserved statement and misses a condition** (PLAN §2 H-MEAS, §4 C-LIN).

The problems:
- (a) "GR:128's linear criterion … holds for every measure with full support on a coset" is false. Under a law ν the fraction is 1 − max_c ν(c + ker L). It is at least 1 − 1/|im L| only for translation-invariant (Haar) ν, and it can be near 0 for a full-support ν concentrated near ker L.
- (b) The proof of GR:126(b) is a counting argument. A measure-form H-BD gives the 2t/τ_BD bound only if it holds for the evolved conditional laws of the D components. In practice that requires ν to be invariant, or the bound to hold uniformly over pushforwards.
- (c) For the invariant uniform law that H-EQ selects, GR:128 already gives fraction ≥ ½ under (vii). That branch is decided, and only non-invariant history laws remain open.
- (d) The prediction "τ_BD through the law's parameters" is the target itself, not an independent consequence. #1245's success criteria also ask for an independent consequence.

Fix: correct (a), add (b) to the representation, record (c), and supply an independent consequence for (d).

**R8. H-EQ's decisive step is the forbidden diffusivity question** (PLAN §2 H-EQ).

By MIX-PHYS AW-3 and AW-1, the route from a low-entropy history to the uniform class is either axis T, which for product starts is equivalent to diffusivity, or noise. With "No further diffusivity investigation is authorized", H-EQ's prediction cannot be delivered, so its best outcome is UNDECIDED (MIX-ROUTE).

Fix:
- State this in the dossier.
- Add R2's empirical pre-check.
- Correct "G3 criterion R3 restated". G3's R3 is "Q_out equals an input up to a normalization identity", not "scales as H² by dimensions".

**R9. §A.42 item 8: some elements used from G3 are not restated** (PLAN §3 label 4, §2 H-EQ, §4 C-UNIV; EVIDENCE §4).

The problems:
- Label 4 and the H-EQ rejection criteria use "G3's criteria R1–R4", and R4 depends on G3's P3. None of these is restated, and they exist only at 31c181ff, off `main`.
- C-UNIV cites "E4", which is an unresolved G3 evidence label.

So the classification "provenance only" does not hold as written.

Fix: restate R1–R5 (and P3) briefly in the plan or drop them, replace "E4" with a source on `main`, then re-run the EVIDENCE §4 trace. MIX-PHYS (13929ede) is correctly provenance once R8 is applied: SM:122, :124 and Sub:407 are on `main`, and MIX-ROUTE is only a named input.

**R10. Scope and coordination gaps** (PLAN §1 Coordination, §6 OQ-3; EVIDENCE §4).

- **(a) SUBSTATE-1 split.** SUBSTATE-1 at 778aff64 (PLAN :36–38, OQ-3) assigns GRAV-PHYS "H-count's first-law energy clause … and the ε calibration". GRAV-PHYS never takes them on. It treats the first law as 𝓘2 and ε = 2√σ l_p as a D-IMP target, so the split is not clean. Either accept them as named questions (the clause ties the shell energy E to Q-R2), or state that they are not owned and report the gap to the owner under §A.47 item 4.
- **(b) Duplicated computation.** OQ-3's candidate computation, a nontrivial real E outside E10's classes, duplicates the W1-0/Q-P3 planning lane (#873 c.7123396974) and touches G3-HCOUNT (final at 95a02691, per #1169 c.7080891212). Name their status, and do not schedule a duplicate.
- **(c) Overlap with G3-HOM and G3-OFFDS.** H-BI's quasilocal and exchange-law form overlaps both:
  - G3-HOM (E9, on `main`): the missing input is the off-de-Sitter functional, temperature and exchange law.
  - G3-OFFDS at 9b84dbe9: Misner–Sharp under Kodama–Hayward fixes no w or Λ.
  Cite both as provenance and state what H-BI adds. Otherwise it repeats G3-OFFDS.

E3 itself is not reopened. G-E3 is adequate.

**Nits**

- **N1** (PLAN §6 OQ-1; EVIDENCE §1 and §7). The record answers what EVIDENCE calls "undetermined":
  - The ban in #1169 c.7044998279 has never been lifted generally. It has been lifted one unit at a time:
    - G3-OFFDS (#1169 c.7076731666, "lifted explicitly for this one bounded, paper-only investigation");
    - the 11-22 gravity successors (c.7078857457, "Gravity and BQP are reactivated", tied to named units; c.7079945577);
    - G3 (#873 c.7280724333, "lifted for executing this unit only").
  - #873 c.7123396974 (11-24) states that planning does not lift it.
  - So the ban stands for GRAV-PHYS execution, and OQ-1 is the right question. Replace "not read directly; current standing undetermined" with these records.
- **N2.** GR:699 does not say "consistency only". The text is at GR:701 ("weak-field, consistency-level results"). Cite :699–:701.
- **N3.** In Sub:407, "the branch is an input" refers to the expanding branch. For H-EQ, cite the "low-entropy or product boundary condition" clause instead (PLAN H-EQ; EVIDENCE S12).
- **N4.** EVIDENCE S16 cites Main:226 and :714 for E3's status. Neither states it; E3 is at Sub:82. Fix the cites.
- **N5.** The Part 1 summary says "every non-E3 consumer is carried exactly by the collar form". The record says UNCONSUMED, CONE-CARRIED or EXCLUDED (PLAN §1 G-BD).
- **N6.** E10: add the independent reproduction (#873 c.7036602074, PR #1452) as provenance.
- **N7.** G-E3: state that a deep law ν in H-MEAS is never used to bound |C_V × C_B|, which would be an E3-C reading.
- **N8. Proportionality (§A.41).** After R5:
  - Hypotheses: keep H-NULL, H-COV (recast as the Q-R2 fork), H-BI (only if R6 is met), H-EQ and H-MEAS.
  - Controls: fold C-FRW into the planted D-IMP countercontrol and C-DIRAC into H-MEAS's rejection criteria.
  - Checkpoints: merge CK-0 with CK-2, and CK-5 to CK-7 into one S5 check, leaving about 6 rows.
  - No decision is lost, and the plan should shrink by roughly a third.

**Feasibility**

After the cuts, this is a feasible paper-only unit. Its decisive paper content is:
- the covariant form of the λN term (R4);
- the measure-form H-BD analysis, with the invariance condition (R7).

Most other branches will honestly end UNDECIDED, on native E, MIX-ROUTE or SUB-CAP. The plan should say so in advance rather than leave that to be found at execution.

***

## 2. Delta check: plan rev1 at `c5ed179a`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 17:08 UTC.

**GRAV-PHYS rev1 at c5ed179a, delta-checked against rev0 at 930963d8 (PR #1685)**

I worked read-only and made no writes. GETs were limited to #873, #914, #1245 and #1169.

**Verdict: REVISE.** Three small items remain. All the rest of rev1 is sound.

**What I verified**
- R1–R10 and N1–N8 are each addressed where the revision note says.
- The output is now defined on the source side, in lattice units. 𝓘1 and the ε calibration are downstream conditions, and the top G-REF label is SELECTED-CONDITIONAL{𝓘1}.
- D-IMP is now a provenance test. A dimensional coincidence only triggers a rerun, and the F07 clean chain is defined on the source side.
- C-ZERO now covers the μ scale and the span {E, Q_B, P_C, N}.
- §2.1 is correct on `main`. H-CONE-EM is decided by R-tri plus GR:128, H-BX by K1, and H-EP by C-EP. H-BI's merge into H-NULL is justified (exchange fixes only differences).
- H-MEAS's coset formula 1 − max ν(d₀ + ker L), the pushforward condition, and the Haar branch being decided by GR:128 are all correct.
- H-EQ's empirical pre-check and its best outcome, UNDECIDED on MIX-ROUTE, are correct.
- Rf1–Rf5 and P3 are restated, and "E4" is gone. Main:562–566 supports C-UNIV.
- The ownership of Q-H and ε now matches SUBSTATE-1 at 778aff64 (:36–38).
- G3-HCOUNT at 95a02691 does record (a1) as "Open", and Q-P3 is a planning-only lane (#873 c.7123396974).
- EVIDENCE §4's trace holds.
- The plan is shorter (284 lines). Three of its four decisive analyses are paper-feasible; H-EQ's is blocked on MIX-ROUTE by design.

**Your points**

1. **The Q-R2 fork and LAT-EXP.**
   - The continuity algebra is right: ρ̇ = −3H(ρ+p), so a constant ρ needs p = −ρ.
   - The dust branch is right: comoving sites give n ∝ a⁻³, w = 0, and ρ + p = λn ≠ 0 in the lattice frame. The conflict with a fixed ε = 2√σ l_p is correct and properly named rather than resolved.
   - "The λ′g branch needs site creation" is stated too strongly. It holds only under one value of LAT-EXP: that a comoving region's physical volume is its site count times ε³, with the λN stress taken as the site fluid's.
   - Two other values are possible. On an infinite lattice with fixed ε, comoving regions can gain sites by drift with no creation. The site fluid is then non-comoving, a preferred-frame fluid, which is neither λ′g nor comoving dust. Alternatively, the identification may not treat the uniform site density as a fluid at all.
   - LAT-EXP is legitimate, not a hidden premise. The lattice–metric relation is genuinely unspecified (GR:342 uses a supplied metric). It is named, carried into the conclusions, and its ownership is put to the owner (OQ-4).
   - That holds only if each branch is stated as conditional on the LAT-EXP value it presupposes, and those values are listed so the fork is exhaustive. Otherwise the λ′g answer smuggles in one value. See R1.
2. **REJECTED-EMPIRICAL.**
   - It is consistent with R1. 𝓘1 and the ε calibration enter after the source-side output, only to convert for the comparison, so they are not upstream imports.
   - It is acceptable under §A.24. Ω_Λρ_crit is an inferred quantity, but a factor-10 band is far coarser than any dependence on the inference pipeline. The plan also defers the finer distance-data comparison.
   - "For every admissible value of its open inputs" is the right quantifier. See N1 for two clarifications.
3. **H-MEAS's consequence is close to a restatement.**
   - GR:48 is itself a posited input: "takes a hidden mixing time of order the Hubble time … as a physical input". It is the same τ ~ 1/H that #1245 and C-TUNE call ad hoc.
   - Requiring ν's τ_BD to be consistent with GR:48 therefore checks against the tuned scale. That is a consistency check (§A.23), and it imports H as a falsifier.
   - What ν genuinely fixes beyond the target is an H-independent relation between τ_BD and τ_B. See R2.
4. **The ladder.** It is now exhaustive: label 11 catches everything else. Labels 8 and 9 are mutually exclusive, and every label is reachable. One ordering defect remains:
   - NO-SELECTION (7), "free in every branch", sits below UNDECIDED (6).
   - Q-R2 has two outputs: (a) the covariant form and (b) the value. The plan's own feasibility note expects "UNDECIDED on LAT-EXP, with the value shown free".
   - As ordered, the proved negative for (b) is masked as UNDECIDED. See R3.
5. **OQ-1 is stated correctly in substance.** The ban (#1169 c.7044998279, `amaybaum`, 2026-11-20T16:37:21Z) has never been lifted generally:
   - c.7076731666 lifts it "explicitly for this one bounded, paper-only investigation" (G3-OFFDS).
   - #873 c.7280724333 lifts it "for executing this unit only" (G3).
   - #873 c.7123396974 says planning "does not lift" it.
   - c.7078857457 ("Gravity and BQP are reactivated") and c.7079945577 authorize named gravity units without mentioning the ban. Calling them "lifts" is an inference. See N3.

**Required items**

- **R1 (PLAN §2.3 "The fork"; §1 G-REF output (a)).**
  - Enumerate LAT-EXP's values first:
    - (i) a comoving lattice, where physical volume is site count × ε³;
    - (ii) a fixed-ε lattice with sites drifting relative to the cosmic frame;
    - (iii) a site density not identified with a fluid stress;
    - (iv) site creation (H-GROW, L0).
  - Then state each branch's known answer conditional on its value: (i) gives dust (w = 0, ρ + p ≠ 0, conflicts with fixed ε); (ii) gives a non-comoving preferred-frame fluid, neither λ′g nor comoving dust; λ′g needs (iii) or (iv).
  - Replace "needs … unless sites are created" with that conditional statement.
- **R2 (PLAN §2.6 "Independent consequence" and its last rejection criterion; EVIDENCE S14).**
  - Replace the consistency-with-GR:48 consequence with the H-independent relation that the selected ν fixes between τ_BD and τ_B (their ratio or an inequality).
  - Reject ν if it sets τ_B from H.
  - Keep GR:48 only as a labelled consistency check (§A.23), not a falsifier.
- **R3 (PLAN §3 labels 6 and 7).**
  - Either apply the ladder separately to each output of Q-R2 ((a) form, (b) value), or move "free for every value of the named open inputs" above UNDECIDED.
  - NO-SELECTION then records a negative that holds whatever the open inputs turn out to be, and UNDECIDED is kept for outcomes that depend on them.
  - Update the §6 feasibility line to match.

**Nits**

- **N1 (label 5).**
  - Say that a gravitating density of the wrong sign counts as a miss.
  - Say that the comparison step lies outside D-IMP's premise ledger.
- **N2 (headlines (iii), (v)).** Give headline (iii) a name, for example FIXED-UNPREDICTIVE. Restate (v) as "every hypothesis not otherwise labelled is E3-BLOCKED".
- **N3 (PLAN §6 OQ-1; EVIDENCE §1 last row).**
  - Change "the 11-22 successors (c.7078857457, c.7079945577)" to "named gravity units authorized on 11-22 (c.7078857457, c.7079945577) without a general lift".
  - Add authors and times to the row: c.7044998279 (2026-11-20T16:37:21Z), c.7076731666 (2026-11-22T08:46:51Z), c.7078857457 (12:04:30Z), c.7079945577 (13:37:40Z) and #873 c.7280724333 (2026-11-30T14:01:45Z), all `amaybaum`.
- **N4 (§2.1).** Say that H-BI's recorded label is NO-SELECTION, through H-NULL, and that the §2.1 records are re-verified at S3 against K1, K7 and R-tri.
- **N5 (§2.4 Q-H).** Note that G3-HCOUNT (a2), the count depending on E alone, is refuted on a stated class (NOTE :37). This is provenance: Q-H asks only (a1) and the identification.

***

## 3. Final check: plan rev2 at `7e581335`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 17:12 UTC.

**GRAV-PHYS rev2 at 7e581335, final targeted check against rev1 at c5ed179a (PR #1685)**

I worked read-only and made no writes. I read #873 c.7285834372 by GET.

**Verdict: ACCEPT-WITH-NITS.** Nothing blocks.

**The three required items are resolved.**
- **R1 (§1 output (a), §2.3; EVIDENCE §6 N2).**
  - LAT-EXP's values (i)–(iv) are listed as candidates, and none is assumed.
  - Each branch is stated conditional on its value:
    - (i) gives dust;
    - (ii) gives a non-comoving preferred-frame fluid;
    - λ′g needs (iii) or (iv);
    - zero is H-NULL's freedom.
  - The fork is exhaustive and the physics is right.
- **R2 (§2.6, EVIDENCE S14).**
  - The consequence is now a relation between τ_BD and τ_B that does not involve H.
  - GR:48 is demoted to a §A.23 consistency check.
  - "ν sets τ_B from H" is now a rejection criterion.
  - The §6 feasibility line is updated to match.
- **R3 (§3, §6).**
  - The ladder is applied separately to output (a), the form, and output (b), the value.
  - UNDECIDED (6) and NO-SELECTION (7) are now mutually exclusive, so their order no longer masks a proved negative.
  - §6 expects (a) to end UNDECIDED on LAT-EXP and (b) to end NO-SELECTION by C-ZERO.

**The five nits are resolved.**
- **N1:** wrong sign now counts as a miss, and the comparison step lies outside D-IMP's premise ledger.
- **N2:** headlines (iii) and (v) are named.
- **N3:** the #1169 rows now carry authors and times that match the records. The 11-22 records are worded as "named gravity units authorized, without a general lift".
- **N4:** H-BI is labelled NO-SELECTION through H-NULL, and the §2.1 records are re-verified at S3.
- **N5:** Q-H is scoped to (a1), citing G3-HCOUNT (a2) at :37.

**The owner decision is quoted and applied correctly.**
- I checked c.7285834372 (`amaybaum`, 2026-11-30T17:10:25Z) against PLAN §0. Every quoted fragment is verbatim: the central objective, the three corrections, the scoped lift and its limits.
- The lift is applied correctly:
  - It is for GRAV-PHYS only.
  - It takes effect only on independent acceptance of rev2.
  - It authorizes no execution, does not reopen E3, adopts no premise and leaves the general restriction in place.
- §0, OQ-1 (resolved), CK-A and EVIDENCE §1 all carry those limits consistently.
- EVIDENCE says the #1169 rows rest on the reviewers' reads. That is accurate, and the rows match what I read.

**No new defect.** Nothing else in the diff changes a control, a label, the scope or an authorization.

**Nit**
- **Label 6 (§3)** covers "some value would fix it and another would not". It does not cover an output that every input value fixes, but to different results. That case falls through to label 11, which maps it to UNDECIDED anyway, so no outcome is lost.
- Optional fix: extend label 6 with "or different values fix it differently".

**Consequence.** With this acceptance, the scoped #1169 lift for GRAV-PHYS takes effect under c.7285834372. Execution still needs the owner's separate approval and a lane within the eight-lane cap.

***

## 4. Result review (S6): VERDICT-S5 at `a7296bc9`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 17:55 UTC.

**GRAV-PHYS result review (S6, CK-G): head a7296bc9, frozen plan 7e581335**

I am a non-author reviewer: I reviewed the plan, not this result. The review was read-only: no writes, and GETs only on #914 c.7286622061 and #873 c.7285834372.

**Verdict: ACCEPT-WITH-NITS.**
- Every [EA-here] derivation I checked by hand is correct.
- Each label follows the frozen §3 ladder. The one exception is H-EQ, under a disclosed reading that changes no headline.
- The checkpoints were committed in order, nothing is adopted and E3 is not used.
- The nits narrow wording only. N1–N3 should be applied in place before landing; no further review cycle is needed.

**1. Derivations**

- **S3 controls: all correct.**
  - C-ZERO: probes Z1 and Z2 and the difference countercontrol.
  - C-NULL: g_μν k^μ k^ν = 0, with the timelike countercontrol picking up −c.
  - C-EP: in (−+++), T → T + λg sends ρ → ρ − λ and p → p + λ, so ρ + p is unchanged; dust is the countercontrol.
  - C-LIN: fibres are cosets of ker L, so the fraction is ≥ 1 − 1/|im L|.
  - C-TUNE: 2tH₀ ≈ 4 × 10⁻³³.
- **K1 and K7: correct.**
  - K1: φ_0² = (v⊕d, b, d); the clamps give I and X; the fraction is ½.
  - K7: P₃ = A³ and P₅ = A⁵ + A mod 2. The binomials give C(5,4) = 5 → 1 and C(5,3) = 10 → 0, so the entries are [d ∈ {1, 3, 5}] and the matrix is lower unit-triangular.
- **§2.1 re-verification: correct.** A single walk reaches axis distance m, giving coefficient 1 there, outside the cone of m/√3.
- **D-IMP: correct.** P1 and P2 fire on their upstream items (H, 8πG, 𝓘2, 𝓘3). F07 is silent: its output is the source-side difference E_c(a), and the coupling h_μν T^μν is downstream. The observation that D-IMP cannot detect a zero fixed by assertion, which is C-ZERO's role, is right.

- **The fork, (i), comoving lattice.**
  - ρ ∝ n·λ_phys ∝ a^−(3+k), and separate conservation, ρ̇ = −3H(1+w)ρ, gives w = k/3. This is correct.
  - k = 0 gives dust, k = 1 gives radiation-like matter, and λ′g needs k = −3.
- **The fork, (ii), fixed-ε lattice.**
  - ∇·(n u) = nθ = 0 forces θ = 0. This is correct.
  - An expansion-free timelike congruence exists only in a horizon-scale patch: exactly as the static Killing flow of de Sitter, approximately in FRW. This is correct.
  - Under condition U (uniform p, constant ρ), the energy equation holds trivially. The momentum equation (ρ+p)a = −∇⊥p = 0, with a ≠ 0 off-centre, forces p = −ρ. This is correct.
  - The plan's §2.3 "known answers" assumed a constant physical energy per site under (i). S4 corrects that, honestly recorded as a departure.
  - Under (ii) without U, hydrostatic non-uniform solutions remain, which is the preferred-frame fluid the plan expected.
- **H-EQ.**
  - On a fixed site set, conservation of E fixes ē₀ = E/N at preparation. A product of uniform marginals gives ē₀ = ⟨e⟩_inv, and other products give other values. So the residual is a free preparation constant (Rf4), and MIX-ROUTE drops out. This is correct, for a residual linear in a conserved additive E, which is the dossier's representation.
  - In the no-E branch, λ = 0 and the residual is 0. This is correct.
- **Product-law threshold.**
  - Each deep site has at most 6 neighbours, so each boundary site conflicts with at most 6 × 5 = 30 others. A greedy choice therefore gives at least K/31 boundary sites with disjoint deep neighbourhoods.
  - The parity of m ≥ 1 independent Bernoulli(p) variables has maximum probability (1 + |1−2p|^m)/2 ≤ 1 − p_min.
  - The chosen components are independent, so any fixed value of Ld has probability at most (1 − p_min)^(K/31), and the fraction is at least 1 − (1 − p_min)^(K/31).
  - Since 1 − e^(−x) ≤ x, this gives p_min ≤ 1 − (1−δ)^(31/K) ≤ (31/K)·ln(1/(1−δ)), and 31 ln 2 ≈ 21.5.
  - K ≈ 4π(3.5 × 10⁶⁰)² ≈ 1.5 × 10¹²², giving about 1.4 × 10⁻¹²¹. This is illustrative only, and no label rests on it.
  - The whole derivation is correct.
- **R2.0 and R3.**
  - The lift of a sum differs from the sum of lifts by kq, so no real local current follows from the mod-q invariants. This is correct.
  - With E = λN, e_i = λN_V for every visible configuration, so P(i) is uniform. This is correct.

**2. Labels**

These follow the frozen ladder:
- Q-R2(a) is UNDECIDED (label 6): different LAT-EXP values fix different forms, and (iii) fixes none.
- Q-R2(b) is NO-SELECTION (label 7) over (i)–(iii). (iv) is excluded under the OQ-6 default, and the scope is stated.
- H-COV's source is UNDECIDED on Q-P3, and is REJECTED by C-REL if no real E exists.
- Q-H is UNDECIDED.
- H-MEAS is UNDECIDED, with its decided sub-branches REJECTED.
- Q-B2 is negative.
- Both headlines are first-match: G-REF is OPEN-STEP; G-BD is OPEN-STEP + NO-CONSUMER.

**3. The four coordinator readings**

1. **H-EQ "negative in every branch": defensible.**
   - Strictly, neither label 5 nor label 4 holds for every value of Q-P3, and label 6 needs some value that fixes the output. So the literal first match is label 11.
   - The reading follows the owner's instruction ("Distinguish a demonstrated absence of selection from an unresolved question"), it is disclosed, it reports both branch labels and it changes neither headline.
2. **D-IMP silent on a kinematic H: defensible.** H enters only as the sign of expansion and the existence of the scale c/H, with no value. The T list targets H₀, and 𝓘3 is the dynamics of a supplied metric, which G3 also treated as distinct from kinematics.
3. **The exact-rule gap as a §A.47 item 4 finding: correct.** The item is needed, no active item serves it (Q-P3 covers the rounded rule only), and the accountable Issue (#873) is named.
4. **Departures recorded as findings: correct.** The plan's expectations were not decision rules, the fork's answers were analyses rather than §4 controls, so no VOID, and the plan stays frozen.

**4. Order of work, adoption and E3**
- The history is linear: 7e581335 → d8a0e52a (S2) → ed388f2f (S3) → 47b877a6 (S4) → a7296bc9 (S5). Each commit adds only its own file, and PLAN and EVIDENCE are unchanged.
- The controls (S3) precede every label (S4) by ancestry, and the CK-C source confirmations precede their first use.
- The authority quotes in CK-A match #914 c.7286622061 and #873 c.7285834372.
- No adoption text appears, no label 8–10 is assigned and E3 is not used. K is a geometric count.

**5. Over-claiming**

Conditionals are carried in every table: LAT-EXP, U, the patch, the ε calibration's time dependence, Q-P3, SUB-CAP and pushforward. The nits below narrow a few statements.

**Nits** (N1–N3 to apply in place before landing)

- **N1.** VERDICT §3 and S4 state the assumption-watch marker "A conserved substratum source cannot carry relaxation-driven time dependence". That is broader than the derivation. Narrow it to: "On a fixed site set, the spatially averaged density of a conserved additive source is fixed by preparation; relaxation redistributes it but cannot change the mean." It does not cover local densities, sources exchanging with another component, or LAT-EXP (iv).
- **N2.** VERDICT §2 NO-CONSUMER and S4 B2 say "every use of H-BD is carried exactly by the collar form". The H-BD derive record says UNCONSUMED, CONE-CARRIED or EXCLUDED, outside U*. Use that wording; PLAN §1 already does.
- **N3.** VERDICT §1 and S4 R4.1 report H-EQ's no-E branch as REJECTED-EMPIRICAL. State what that branch shows: its implied vacuum density is zero, so this principle leaves the observed Ω_Λ unexplained. It is not a claim that the framework predicts Λ = 0 overall. Also note that C-REL fails in that branch too, since the only source is the uniform λN term.
- **N4.** VERDICT §3 and the S4 productivity table: by the frozen productivity test, only the fork finding qualifies as a gem, being a set of decided branches.
  - The threshold is a necessary condition, not "a bound with independently fixed thickness".
  - H-EQ's exposed assumption is in the plan's dossier, not "on `main`".
  - "Test result: met" still holds through the fork. Keep the §A.31 NEW classes, but say which findings meet the frozen test.
- **N5.** Novelty statements:
  - w = k/3 is the standard scaling algebra, and λ′g under U is standard relativistic hydrostatics. Their content here is the application to the site-count term and the dependence on the ε calibration.
  - The threshold assumes a common p across sites. With site-dependent p, use the minimum over the chosen K/31 sites.
