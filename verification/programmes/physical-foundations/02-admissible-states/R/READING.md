# R: final reading of REPORT-DRAFT.md
Every Old text was checked by program to occur exactly once in the draft. Placeholders ignored.

## MUST
**M1.** "Only with merging laws" is false for real values; the closed, neutral condition is missing. Evidence: B/REPORT.md:40; B/PROOFS.md T7(e) (real values: the tick stays one-to-one but shrinks volume); E/REVIEW-B.md:3
Old: `**Possible, but only with laws that merge states**, outside the selected update (xiii). So far the restoring term is put in by hand`
New: `**Possible in a closed world with total violation zero**, but only outside the selected update (xiii): the law must merge states (finitely many values) or shrink volume (real values). So far the restoring term is put in by hand`

**M2.** Headline stated without the assumption that carries it. Evidence: E/REVIEW-A.md:3; A/PROOFS.md P6b; A/REPORT.md:29; E/VERDICT.md:6
Old: `One of the restrictions we worried about, light's field constraint, needs **no special start**. Positive energy is the opposite case. If every combination of cell contents is allowed, no surface can show it, whatever local formula is used.`
New: `One of the restrictions we worried about, light's field constraint, needs **no special start, provided that nothing reads the cell numbers except through their curl** (in the version checked, without electric charge). Positive energy is the opposite case. If every combination of cell contents is allowed and energy is a sum of local amounts that vanish in a calm state, no surface can show it.`

**M3.** The Lean tag covers the equations only. Evidence: L/REPORT.md:7,26 (no waves or polarisation in Lean; 3α = 1); E/REVIEW-A.md:4
Old: `*(Lean, for every start and every coefficient ring; computed independently by three programs)*. Take the selected second-order rule with three numbers per cell, all starting values free. Define the fields as net curls of these numbers. Then **all four vacuum field equations hold for every start**, with two transverse waves. The third wave is invisible.`
New: `*(the four equations: Lean, for every start and every commutative number system in which 1/3 exists; computed independently by three programs)*. Take the selected second-order rule with three numbers per cell, all starting values free. Define the fields as net curls of these numbers. Then **all four vacuum field equations hold, in net form, for every start**. For real values there are two transverse waves *(on paper, not in Lean)*. The third wave is invisible to everything that reads only the curls.`

**M4.** "Total is zero" suggests that + and − charges exist; they don't. Evidence: A/PROOFS.md P6b (div G = 0 always, current is pure magnetisation); A/REPORT.md:29
Old: `electric charge (the total is always zero in this version), and calm.`
New: `electric charge (it is zero at every place in this version, not only in total), and calm.`

**M5.** Branch A closes most of the gravity 'way out'; the draft presents it as open. Evidence: A/REPORT.md:61; A/PROOFS.md P1 'Any quantity, also non-additive'; L/REPORT.md:27
Old: `- *Two ways out remain:* energy that isn't a sum of local amounts, as in gravity; or counting only states that recur after unlimited time (2.2).`
New: `- *Two cases aren't covered:* energy that isn't a sum of local amounts, as in gravity; and counting only states that recur after unlimited time (2.2). The first is a narrow opening: if all combinations of cell contents exist, what the surface cells show is independent of the inside, for **any** kind of quantity *(proved, one line)*.`

**M6.** Uneven charge is no obstacle; a non-zero *total* is. Evidence: E/REVIEW-B.md:3-4; L/REPORT.md:15; B/PROOFS.md T7(b)
Old: `| **Only escapes** | in an infinite or unevenly charged world the leak merely thins the violation out. The critic insisted on this distinction, rightly |`
New: `| **Only escapes or spreads evenly** | in an infinite world, or in a region with a net violation, the leak merely thins it out. In a closed world whose total violation isn't zero, an equal remainder stays everywhere for ever. For energy this remainder always exists and must be known. The critic insisted on this distinction, rightly |`

**M7.** No two programs computed the same number; they ran three different versions. Evidence: CO/leak.py (36 of 684); B/REPORT.md:45, B/chk2.out (36 of 12,996, two registers); E/REVIEW-B.md:8, E/t.py (19 classes from 361 starts)
Old: `on a small ring, 36 of 684 states recur. They are exactly the constrained ones *(two independent programs)*. Without the leak all 684 recur.`
New: `on a small ring, 36 of 684 states recur. They are exactly the constrained ones. Without the leak all 684 recur *(my program)*. The investigator's larger version, with a second register for energy, gives 36 of 12,996; the critic's smaller one 19 end classes from 361 starts, one for each charge pattern.`

**M8.** Most serious omission: recommendation 3 rests on this route 'reaching energy'. Evidence: B/REPORT.md:45-46,57; E/REVIEW-B.md:4,8,17; RULES.md line 7 ('energy' only a label: say so); B/PROOFS.md 'What it doesn't give' (ii),(iv)
Old: `**Without an independent reason for it, this explains nothing yet.** The recurring states also don't form a product, so (viii) holds only for the full space.`
New: `**Without an independent reason for it, this explains nothing yet.** For energy there is a second weakness: the restored quantity is a register that nothing else in the law reads, and in the exact example energy is only a label. By our sealed rule that is no success for energy. Also: on the recurring states nobody can detect the leak; with finitely many register values, uniform violations can stay for ever, and a rule with one fixed finite alphabet for all sizes is **open**. The recurring states don't form a product, so (viii) holds only for the full space.`

**M9.** The remark quotes H-count correctly but incompletely; P4(b) holds for every energy bound N, not only N = K·A, and so already limits the matter part. Evidence: GR.md:58; C/PROOFS.md P4(a),(b),(c)
Old: `The volume part may be harmless if it doesn't depend on energy. So "readable energy gives no area entropy" holds for the total count. **For the form that *GR* needs it is open.**`
New: `A volume part that doesn't depend on energy would be harmless. So "readable energy gives no area entropy" holds for the total count. **For the form that *GR* needs it is open**, but our bounds already say something. The matter contents of energy E in a region of V cells have entropy at most about E·log(V/E) (from the bound in the table's second row, with a fixed smallest energy unit). In *GR*'s de Sitter case E grows like the radius and the entropy like its square. So matter contents alone would give too little. What remains uncomputed is how the count of flux loops changes with energy. *GR* also needs a pure area without logarithm, a finite total system, and the slope given by the horizon law *(reader's inference, unreviewed)*.`

**M10.** Critic's narrowing not taken over. Evidence: D/PROOFS.md T2 hypotheses; F/REVIEW-D.md:14-15
Old: `**falls** for local real-time laws in two or more dimensions: no such symmetry fixes a second speed *(proved)*`
New: `**falls** for local real-time laws in two or more dimensions with one common light cone: no symmetry of the net fixes a second speed *(proved)*. Not covered: symmetries that also mix the kinds of matter, and laws without a regime of small waves`

**M11.** Conditions missing. Evidence: L/REPORT.md:20; B/PROOFS.md T7(e),(b); E/REVIEW-B.md:3
Old: `| Restoration possible | – | *breaks* xiii | merging law [A] | leak term |`
New: `| Restoration possible | – | *breaks* xiii | law that merges states or shrinks volume [A] | leak term; closed world, total violation zero |`

**M12.** The leak, the main assumption, isn't listed. Evidence: B/PROOFS.md 'What this uses'; L/REPORT.md:20
Old: `| Only recurring states | – | breaks viii for the result | finite world | recurring = physical |`
New: `| Only constrained states recur | – | *breaks* xiii; viii fails for the result | finite world, merging law [A] | leak term; recurring = physical |`

**M13.** The owner asked for the assumptions of *each* conclusion; seven of the report's conclusions have no row. Evidence: owner's point 4 (OWNER-MSG-75.md:6); A/REPORT.md:31; C/REPORT.md:21, E/REVIEW-C.md:9-10; B/PROOFS.md T3; C/PROOFS.md P9; F/REVIEW-D.md:6-7,18-19; D/PROOFS.md T1
Old: `| Candidate 3 falls | – | – | local, d ≥ 2 | one common cone |`
New: `| Signed charge as outflow | – | viii | explicit law, unbounded whole numbers [A] | – |
| Matter contents: area × log L | – | – | d ≥ 2 | energy readable through bounded whole-number flux, one empty content, boundedly many contents per energy, no background |
| Energy as its own source is frozen | – | – | continuous time [A] | reciprocal registers, relation kept on all states, only matter energies move matter energy |
| Price of preparation | – | – | one-to-one law, finite | – |
| Exchange needs non-commuting charges | – | – | [A] | link fields transform like the charges they couple to; the symmetry sends charges to charges |
| Candidate 1: remainder 10⁻⁵ *(argued)* | – | – | links only, ring of up to about 10 [A] | quantum-like noise; estimate from one scalar loop |
| Candidate 2 falls | – | – | [A] | elementary order field with its own strength |
| Candidate 3 falls | – | – | local, d ≥ 2 | one common cone, no mixing of species |`

**M14.** Non sequitur: an empty column in our table isn't an impossibility proof. Evidence: A/REPORT.md:54 ('[F] alone gives none of this'); C/REPORT.md:46 ('nowhere shown'); RULES.md line 21
Old: `**The first column is empty.** The fundamental requirements alone decide none of this. That is itself a result: the restrictions can't come from them without additions.`
New: `**The first column is empty.** None of our conclusions follows from the fundamental requirements alone; each uses at least one posit, model property or extra assumption. We have **not** proved that the restrictions can't come from the fundamental requirements. We found no such derivation.`

**M15.** Two did reach two (A7, B6/7); section 1 says it correctly. Evidence: E/VERDICT.md:4; A/REPORT.md:33
Old: `No principle reached two restrictions, so separating examples were completed.`
New: `No principle reached two restrictions without containing them already, so separating examples were completed.`

**M16.** Unconditional sentence over a conditional result. Evidence: E/REVIEW-A.md:3; A/REPORT.md:29; E/REVIEW-A.md:13
Old: `Light's field constraint can leave the list of problems about starting states; it becomes a question about contacts.`
New: `Light's field constraint can leave the list of problems about starting states **if** we accept that contacts read only curls; it then becomes a question about contacts. For light together with electric charge we have only a law with unbounded numbers. Light's calm stays on the list.`

**M17.** Recommendation stronger than results. Evidence: B/REPORT.md:45,57; E/REVIEW-B.md:4,17
Old: `It is the only route we found to a constraint without a special start that also reaches energy. The test is strict: the reason must not mention the violation.`
New: `It is the only route we found that might lead to readable energy without a special start. So far it restores only a register that nothing reads. The test is strict: the reason must not mention the violation, energy must act in the law, and one finite alphabet must serve all sizes.`

**M18.** Overstated reach. Evidence: GR.md:58; C/PROOFS.md P4(b)
Old: `It decides whether readable energy and horizon entropy are connected after all.`
New: `For a fixed smallest energy unit, the matter part appears too small already (2.4, unreviewed); the open part is how the flux loops depend on energy. The answer would hold for this class of models only, not for horizons in general.`

## SHOULD
**S1.** The evidence shows one of other kind, not four kinds. Evidence: C/REPORT.md:30; E/VERDICT.md:6
Old: `The four are different in kind |`
New: `Examples separate them, and limits on knowledge are different in kind |`

**S2.** Reads as if the examples fail. Evidence: E/REVIEW-A.md:13,19
Old: `The two working examples pass this test: they fail for other quantities of the same kind.`
New: `The two working recipes pass this test: the same recipe doesn't work for other quantities of the same kind. The criteria are the investigator's own. Signed charge isn't one of the four restrictions.`

**S3.** Conditions. Evidence: B/PROOFS.md T6(b)
Old: `impossible under (xiii) in a finite world, apart from exceptional states *(proved)*. Possible with a "leak" term that lets violations spread and cancel *(proved; computed)*. Waves in the linear model aren't damped |`
New: `impossible under (xiii) in a finite world *(proved; for real values: for bounded motion, apart from a set of states of volume zero)*. Possible in a closed world with total violation zero, by a "leak" term that lets violations spread and cancel *(proved; computed)*. Transverse waves in the linear model aren't damped |`

**S4.** Hypothesis `mono` missing. Evidence: L/L4.lean:77-80
Old: `*(Lean, if every violation eventually falls and the law is one-to-one on the finite constrained set)*`
New: `*(Lean, if a violation never rises and always falls later, and the law is one-to-one on the finite constrained set)*`

**S5.** Condition; energy's own natural symmetry isn't covered. Evidence: B/PROOFS.md T2; E/REVIEW-B.md:15
Old: `The charge that follows from such a symmetry always takes both signs, so it can't be a positive energy *(proved)*.`
New: `In a law of form (xiii), the charge that follows from a symmetry acting equally on previous and current values always takes both signs, so it can't be a positive energy *(proved)*. A symmetry of shifts in time wasn't treated.`

**S6.** Omits the calibration result. Evidence: C/REPORT.md:33; C/PROOFS.md P9(a)
Old: `no device made of the same matter can prepare readable energy, at any cost.`
New: `no device made of the same matter can bring a violating state into the readable class, at any cost. After one measurement of the fixed background, reading works; but that is only bookkeeping of what flows in and out.`

**S7.** Critic's missing hypothesis. Evidence: E/REVIEW-C.md:9
Old: `The second row needs whole-number energies, one empty state and no background.`
New: `The second row needs whole-number energies, one empty state, a limited number of contents for each energy, and no background. Readable energy itself is assumed here.`

**S8.** "Isn't kept" wasn't shown (C: open for interacting matter). Evidence: B/REPORT.md:9; C/REPORT.md:52
Old: `| none; isn't kept by symmetry |`
New: `| none found; the symmetry doesn't supply it |`

**S9.** Evidence: C/REPORT.md:16; E/VERDICT.md:5
Old: `| partly from readable energy, for matter only |`
New: `| partly from readable energy: matter only, and with an extra logarithm |`

**S10.** Critic's open point. Evidence: E/REVIEW-C.md:13
Old: `So no kept constraint of the other three implies it *(proved by example)*.`
New: `So the other three together don't imply it *(proved by example)*. Whether the *largest* classes that obey them can also satisfy it is open.`

**S11.** The numbers are for ω², not speed (d/dk of k(1−Ak²/2) gives 3A/2); candidate 2 has no entry. Evidence: D/REPORT.md:42 (A stands in ω²); D/REPORT.md:46,48,52
Old: `Average coefficient of the slowing, in units of σ(E/E_Planck)²:`
New: `Average relative reduction of the squared frequency, in units of σ(E/E_Planck)² (the reduction of a pulse's speed is 1.5 times as large). Candidate 2 lies between 0.13 and 0.30:`

**S12.** Completes the owner's question E, S, L, K. Evidence: D/REPORT.md:68; F/REVIEW-D.md:11
Old: `It doesn't use readable energy or area entropy.`
New: `The noise is nearest to the limits on knowledge, but isn't implied by them. Readable energy and area entropy aren't used. Candidates 2 and 3 don't survive, so they get no entry.`

**S13.** Sealed text said 'partial'. Evidence: CO/OWN.md:9-10
Old: `four different restrictions; no candidate for computation.`
New: `energy, calm and knowledge separate; probably no candidate for computation. I had expected "partial" overall; the critic's verdict is "informative negative".`

## Special task
1. *GR 2.3.* The remark is right that H-count (GR.md:58) concerns only the energy-dependent entropy, "up to an energy-independent constant". It is incomplete: H-count also asks for a pure area without logarithm, a finite total system and the first-law slope. The evidence says more than the draft: C P4(b) works for any energy bound, so matter contents of energy E have entropy ≤ E[1 + log g + log(1 + V/E)]. With E ~ R (GR's de Sitter case) and a fixed energy unit that is about R·log R, below R². A volume term is harmless only if the region doesn't grow with the energy. P4(a) counts loops only at energy zero; their change with energy is uncomputed. See M9, M18. This inference is mine and unreviewed.
2. *"The first column is empty."* True of the table. The following inference ("can't come from them") isn't supported. See M14.
3. *Main 1.2.* Correct. Main.md:62 calls the bijective substratum "a representation choice", the restriction to the eventual image, for finite systems only. No change needed.
4. *Not checkable from W's files:* the times in section 5, the dates of older records and what the coordinator had seen of Codex. PACK and the investigators' folders contain no mention of Codex (searched). leak.py's output isn't stored; 36 of 684 fits its state count (19 × 36), I didn't rerun it.

## Verdict
The main answers (informative negative for investigation 1, no candidate worth computing in 2a, no 2b) follow from the evidence. The draft may go out only after the MUST edits, above all those on the energy register that nothing reads (M8, M17), the assumption "only curls are read" (M2, M16) and the unsupported impossibility claim about the fundamental requirements (M14).
Note: only a text-checking script (R/gen.py) was run, outside run.sh; no model was computed.
