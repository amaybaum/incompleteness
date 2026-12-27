# Final reading (reader K, took no part)
Read: REPORT, RULES, SELECTION, E, D, Y and X files named in the brief; GR lines 20, 58-108, 112-120, 160, 336, headings, App. B opening; record 04 REPORT up to its section 10; records 01-03 by keyword, plus 01/A3 sections 2-5. Not read: GR 6-9 in full, [Main], SM, Substratum, Y/OWN (only through the reviews), CO/EXPECTATION.md (not in this folder), so statements about the sealed expectation are unchecked. I belong to the same AI family: this isn't outside confirmation. Run: chk.py, 0.02 s, no failure. No Lean rerun; I read the stored outputs.

**Verdict.** The mathematics of D1-D6 holds. No main result has to be withdrawn. Eleven corrections are required: mostly missing credit to GR and records, two sentences that contradict the report's own body, and gaps in the owner's list. Of the critic's 12 corrections, 9 are followed; three only in part (REVIEW-1 no. 4; REVIEW-2 nos. 3 and 6).

## What I derived myself
- **D1.** Horizon books k·e, other hidden parts lose entropy (ds_D/de)·e. Total slope k·beta0 + ds_D/de. With tau at its H-slope value, the value of hbar comes out iff this is beta0: k + (ds_D/de)/beta0 = 1. Right. *Heat sharing:* at equal slopes the rest (1-k)e carries beta0(1-k), sum 1. Checked with two curved entropies, k = 0.75: total slope tends to 1.8 = beta0 as e -> 0; with no entropy elsewhere 1.35. Consistent, provided the split is a stable maximum. "= 1" is relative to a right first law and H-slope, as section 3 says.
- **D2.** beta = eta j 8 pi G/(c^2 kappa), tau = f 2 pi c/kappa, so e/omega = tau/beta = c^3 f/(4 G eta j). Right. With j = 1 each pair of the three gives the third (checked all three directions). Area law by integrating s' = const on a connected range.
- **D4.** -beta(e + e^2/E_dS) = -tau omega excludes e = hbar omega at second order. Right. The clause e -> e - e^2/E_dS would save 1 and 2, so all three are needed for the conflict.
- **D5.** e - Omega_i l = a_i(omega - n Omega_i), two horizons. n = 0 with l = 0: a_1 omega = a_2 omega, so a_1 = a_2 = a. Then subtract for n: l = a n, e = a omega. Right, exact check passed. Uses: same clock and same axes and angle at both horizons; the n = 0 transition usable at both.
- **D6.** Equator mean of K4 = 3/4 - 3/5 = 0.15, doubled 0.3; sphere mean 0. Right.

## Required corrections
**R1. Section 1, "What forces one hbar".** Old: "Not the count, but the probe. A piece of matter that keeps the same ratio of energy to frequency wherever it is used gives every horizon the same hbar, if each horizon is thermal." This contradicts D2: count (1) and H-slope (2) also give one hbar, with no portable probe. It also omits the energy clause.
New: "**Two routes, and neither comes from OI.** Either every horizon has the same entropy per area, or matter keeps one ratio of energy to frequency wherever it is used. Given thermal horizons and right energy bookkeeping at each, either one implies the other. Entropy is then proportional to area, up to a constant."

**R2. Section 1 (first bullet), section 3 (row H-frame, row Local boosts), section 10 no. 2: known result shown as new.** Record 01, A3, F5/T4 already says that local boosts, H-frame and H-Hawking are only reasons for H-slope; F4/T3 has the free-field limit. GR 2.3 itself says only H-slope is load-bearing among the state conditions.
New in section 1: "Not needed as separate conditions. *New in this round:* a finite total system, reversal symmetry for a two-state probe, reversal-even states, an interior that takes no energy. *Already in record 01:* on exact de Sitter for free fields, H-frame, the H-Hawking conditions and local boosts." In the table add "*(known, record 01)*" to both rows; the same in section 10 no. 2. (The present bullet also drops the limit "for a two-state probe" on reversal symmetry.)

**R3. D3, third bullet: missing credit (REVIEW-1 correction 4 asked for GR l.92).** Add after "any one-to-one law": "*GR* §2.3 already says this for a law read directly off a closed unitary; the extension is to every one-to-one law with a uniform hidden weight."

**R4. D3, first bullet (REVIEW-2 correction 3 not followed).** Old: "This replaces finiteness, the energy shell, uniform weighting and reversal symmetry in the proof."
New: "In the proof, a kept weight with the right odds can stand in for finiteness, the energy shell, uniform weighting and reversal symmetry. It *names* those odds; it doesn't explain them. The example with a law that isn't one-to-one shows the ratio only: no energy passes to a horizon there."

**R5. D3, "A possible way out".** Add: "This assumes the energy link (J1) in another form." The critic says so; without it the route looks free.

**R6. D4: missing credit.** GR 2.3 already says that the finite-bath corrections "alter d and higher coefficients" and that the matching holds only up to corrections of higher order. Add: "*GR* already says that finite-size corrections change the second coefficient. What we didn't find there is that its sentence on full H-balance then fails." Also old: "The size is about 10⁻¹²² here." New: "For probe energies near the horizon's temperature the size is about 10⁻¹²²; it grows with the square of the energy."

**R7. D5 (REVIEW-2 correction 6 only half followed).** Add: "Clock, axis and angle must be matched between the two horizons; a mismatch goes straight into ℓ. The horizon must be large first." Status: old "(proved; Lean)", new "(proved; in Lean the split for one common scale and the version with three rotation rates)". The step a_1 = a_2 from n = 0 isn't in Lean; it is one line on paper.

**R8. Section 3: the necessary condition itself has no row.** After D1 the needed energy condition is the total hidden slope, but the table shows only J1 = S, so a reader finds no needed energy link. Add a row: "Total hidden entropy change per unit of energy (D1) | N (not zero) | N (same combination) | N (= β₀) | N | J1 or heat sharing; with no link at all, slope zero".

**R9. Section 3, below the table.** Old: "A counterexample exists for each of the entries N for the value." Not shown for each: the smoothness row rests on an undefined slope, the first-law form row has none of its own.
New: "For most entries N, `D/FIRST.md` gives a failing case with the others held fixed. For smoothness the slope is then undefined. For the form of the first law no separate case was built."

**R10. Section 7: inventory incomplete.** The owner asked for unexpected and failed leads. Missing: heat sharing / total hidden slope (D1, investigator and critic); a running period makes E = ħω consistent at all orders (D/FIRST P9, narrowed by critic: consistency only); spread of total energy over shells as a smoother (investigator, **failed**); one action scale for all symmetries of one de Sitter space (D/DEEP 2, **idea**, short waves only); weight on the horizon's own spectrum (explorer, not pursued). Also "used by the investigator" should add that the v/(3c) number is withdrawn too.

**R11. Section 12.** Old: "This round shows that the bigger issue in *GR* isn't circles." This round didn't search for circles. New: "Record 01 found no circle in *GR*. This round suggests that its bigger issue is long lists that mix requirements with reasons, and results that share one hidden assumption."

Consequence: section 9 "All are followed here" is true only after R3, R4 and R7.

## Table of section 3, cell by cell against D/FIRST section 4
- Agrees or rightly changed after the critic: de Sitter, first law (both rows), finiteness, shell, uniform weight, entropy σA/ε², σ/ε, interior, state dependence, smoothness, J1 (N changed to S: right), J1 second order, reversal-even, H-slope, same events, H-frame/H-Hawking, H-state/H-spectrum.
- Detailed balance: "nothing for a two-state probe" is right for two levels. D's weaker condition for more levels (asymmetry vanishing to first order) is lost; see S1.
- One-to-one law: "–" is right for the ratio only; R4 covers it.
- Local boosts: remark matches D and record 01.
- Missing row: R8. No other wrong cell found.

## GR places opened
2.3 (l.58, 62-72, 80-104), 3.1 (l.120), 3.2 (l.160), 5 (l.336): the report's readings are right, including the quote "is still required", 1-δ for a share without entropy, and "the link count isn't the change in an exchange". Orientation dependence of the count is in l.120 (known); only the l = 4 effect on the whole sphere isn't. App. B already treats deep sectors of any cardinality for the *visible transition data* under a uniform nearby weight; it isn't the energy count, so section 6 stands, but see S2.
Record 03 has "a common ħ needs only the form of the first law, not its constant": the table agrees and should cite it (S3).

## Owner's list
Present: summary, ranked discoveries, matrix (R8), four conclusions, converse and compensation, finiteness, arguments, criticism, GR consequences, ranked next steps, Round 2, preservation. Incomplete: inventory (R10); Lean inventory gives files, not statements (S4); section 13 resources is still the placeholder "RESOURCES" and must be filled, with failed runs and what wasn't measured (X has no COMPUTE.log; its times are in the .out files).

## Suggestions
- S1. Detailed balance row: "not needed for a two-state probe; for several levels, reversal symmetry or an asymmetry that vanishes to first order".
- S2. Section 6: mention GR App. B (deep sector of any size, for visible transition data).
- S3. First-law form row: "*(known, record 03)*" for the universal column.
- S4. Section 8: name the main Lean statements (two_state_balance, three_state_current, portable_forces_count, one_slope_suffices, second_order, no_common_law, rotation_splits, three_rotations, two_not_enough, rev_pair).
- S5. D2, first use: add "the first law and the energy clause are still needed at every horizon".
- S6. "infinite, reversible example": say "one-to-one"; "reversible" may be read as reversal symmetry.
- S7. Section 2: explain thermal ("up and down rates differ by the horizon's temperature factor"), "energy shell" and "weight" once for readers without background. H-slope is used in section 1 before it is explained: add "(H-slope: the horizon responds thermally at low frequency)".
- S8. X/run1-failed.out and run1.out are identical; mark one as the failed run.
- S9. D1, evidence row: this reader rederived it.
