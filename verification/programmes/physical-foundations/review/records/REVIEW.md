# Independent review of W/record

**Overall: publish after R1–R12.** Integrity, reproduction and public safety are in order. The errors are in the new texts (README.md, J1-ORDERS.md), not in the preserved records.

## Verdict per point

**1. Integrity: pass, one gap in the "Left out" table.** 212 preserved files have an original; 211 match its checksum, and cmp.py is the declared exception.

| Record | Originals | In W/record | Differ | Added | Missing |
|---|---|---|---|---|---|
| 01 | 86 | 83 | LEAN/cmp.py | ADDENDUM.md | BRIEF.md, ledger.txt, run.sh, PDF |
| 02 | 62 | 52 | none | none | BRIEF.md, ledger.txt, run.sh, start, **D/t0**, OWNER-MSG-75.md, PACK.sha, R/draft-before-reader.md, R/gen.py, PDF |
| 03 | 65 | 55 | none | none | BRIEF.md, ledger.txt, run.sh, start, **B/__pycache__/loops.cpython-313.pyc**, OWNER-MSG-76.md, OWNER-MSG-77.md, PACK.sha, R/draft-before-reader.md, PDF |
| 04 | 31 | 25 | none | J1-ORDERS.md, J1Orders.lean | BRIEF.md, ledger.txt, run.sh, start, OWNER-MSG-78.md, OWNER-MSG-79.md, PACK.sha, PDF |

- cmp.py: with the original folder path put back on line 2 its checksum equals the original. Nothing else was changed.
- The hashes in the SEAL files, X/OWN.sha and C2/REVIEWED-HASHES.txt match the files that are present.
- D/t0 and the compiled cache aren't covered by the table (R8). I can't see the content of the missing files.
- No review, correction or limitation is missing among the listed originals. Every correction required by the four readers is in the reports (103 verbatim, 3 in extended form). The README itself drops several limits and one negative finding (R2–R5).

**2. Reproduction: pass.** Unmodified copy: `30 Lean files, 63 programs, 17 stored outputs: ALL PASS`, 33 s, exit 0.

| Mutant (in my copy) | Result |
|---|---|
| Broken theorem in J1Orders.lean | FAIL, exit 1 |
| Extra axiom, used and printed with `#print axioms` | FAIL, exit 1 |
| `sorry` | FAIL, exit 1 |
| One digit changed in B/chk2.out; one line removed from B/out.txt | FAIL, exit 1 (both) |
| Program that exits with 3 | FAIL, exit 1 |
| Extra axiom, used but **not** printed | **ALL PASS** (O1) |
| A stored output removed | **ALL PASS**, but the count in the last line falls (O1) |

The records themselves are clean: no Lean file declares an axiom or contains `sorry`, `native_decide` or `unsafe`.

**3. README against the reports: needs changes** (R1–R8). The table "What the conclusions rest on" and the outstanding items are supported. Not checkable from W: that the masked copies equal `papers/` at the named commit, and that nothing from current Codex work was used.

**4. J1-ORDERS.md and J1Orders.lean: algebra right, note needs changes** (R9–R12). I re-derived r, the area, S(m), S(e), the critical value b = −1/E and both examples; they are right and agree with A/PROOFS.md P3. All six Lean statements are correct and do what their comments say. The note has a wrong power of c, uses the calibration in order to state it, calls one condition "enough" that isn't, and credits Lean with a little too much.

**5. Public safety: pass.** No e-mail address, absolute path, token, session or agent identifier. No name of a person except cited authors; the owner's account name occurs only in the README issue links. No empirical value on neutrino masses, mixing or double-beta decay. For the owner's information only: 01-gravity-energy-speed-cell/REPORT.md:219 gives a cost estimate in dollars, and several files mention Codex.

## REQUIRED

**R1. README.md, "Words": J1 is misstated.** A conserved energy doesn't change. The final reader of record 04 had this same error corrected as M1 (04-horizon-calibration/R/READING.md).
- Old: `*J1*: in every exchange, the energy that the lattice law conserves changes by exactly the mass change seen at the horizon, on the same clock.`
- New: `*J1*: in every exchange, the visible share of the energy that the lattice law conserves changes by exactly the mass change seen at the horizon, on the same clock.`

**R2. README.md, row 01, outcome.** It doesn't answer the question asked, and drops "in the plain link models" and "for OI open" (report sections 1 and 4).
- Old: `Readable energy needs restricted starts and doesn't force one speed. Equal couplings alone don't give one speed. One cell size: undetermined`
- New: `Readable energy needs restricted starts and doesn't force one speed. Unequal couplings don't exclude one speed. In the plain link models equal couplings alone don't give it either; for OI itself this is open. One cell size: undetermined`

**R3. README.md, row 01, limits.** The stated limit belongs to "no common speed is needed", not to "no circle". The real limit of "no circle" is missing (report section 2, item 1, and section 8).
- Old: `Free fields and an exact de Sitter horizon for the first answer; leading order for the speeds.`
- New: `"No circle" was checked on a dependency table; how the papers' lines were read into it is argued, and the planned blind second entry wasn't done. That the relation needs no common speed holds for free fields on an exact de Sitter horizon. Leading order for the speeds.`

**R4. README.md, row 02, limits.** The conditions of the light result are missing, and record 03 later corrected a statement of this record (03 REPORT.md section 1, second correction).
- Old: `It isn't a general impossibility theorem |`
- New: `It isn't a general impossibility theorem. The result for light is for the selected rule with three numbers per cell and coefficient 1/3, without electric charge. Record 03 adds a condition to the statement that charge is zero at every place |`

**R5. README.md, row 04.** "Yes" is stronger than the report's "It can", and the one error found in *GR* isn't mentioned (report section 1, second row; section 2).
- Old: `Yes, to first order at fixed Λ, under named conditions. *GR* doesn't show it. J1 is the main unproved one. No contradiction was found | J1 to J3 hold together only in a finite model with the first law put in by hand.`
- New: `It can, to first order at fixed Λ, under named conditions. *GR* doesn't show it. J1 is the main unproved one. No contradiction was found. In the version read, the tiny finite-bath correction in *GR* §2.3 is wrong for a probe at fixed Λ; the slope isn't affected | That J1 to J3 can hold together was shown only in a finite model with the first law put in by hand.`

**R6. README.md, "Where the evidence is": untrue for record 01.** C1 had read A1/REPORT.md; C2 had seen findings of A2 and A3 (first lines of C1/OWN-A1.md, C2/OWN-A2.md, C2/OWN-A3.md). The coordinator's view in record 01 was written before any report was seen; its hash comes after the time stamp in SEAL.
- Old: `` `OWN…` was written before they read the investigator's work; `REVIEW…` and `VERDICT` after it.``
- New: `` `OWN…` was written before they opened the investigator's proofs and programs; `REVIEW…` and `VERDICT` after it. In record 01 the critics had already seen some of the findings, as the files say.``
- Old: `the coordinator's own expectation, sealed before the start, and own programs.`
- New: `the coordinator's own expectation, written before any result was seen, and own programs.`

**R7. README.md, exposure: *Main* and the saved lines are left out** (04 REPORT.md section 9; 04 B/REPORT.md:49).
- Old: `opened parts of the unmasked *GR*, or its headings, before they had read the rule. For the lines read, a check found nothing closed. For the headings the record relies on the investigators' statements.`
- New: `opened parts of the unmasked *GR*, or its headings, before they had read the rule; the one in record 04 also opened *Main*. For the lines read, a check found nothing closed. For the headings in record 01 the record relies on the investigator's statement. In record 04 the coordinator checked the log: only headings were seen, and some saved lines of *GR* contain nothing closed and were never opened.`

**R8. README.md, "Left out": two originals aren't covered** (02 D/t0; 03 B/__pycache__/loops.cpython-313.pyc), and run.sh, which the SEAL files hash, isn't named. Check that D/t0 is only a time mark before using this wording.
- Old: `| Working instructions, run logs, the owner's messages, drafts before the final reading and the script behind one reading | process records; the reports state the limits, resources and corrections |`
- New: `| Working instructions (BRIEF.md), the run script and run logs, time marks, the owner's messages, drafts before the final reading and the script behind one reading | process records; the reports state the limits, resources and corrections. Some are still named in the SEAL files and readings |`
  `| One compiled Python cache file | made from B/loops.py in record 03 |`

**R9. J1-ORDERS.md, "Setting": wrong power of c, and the calibration is used in order to state it.** k_B·T = ħc/(2πR), so the thermal slope is 2πR/(ħc); 2πcR/ħ isn't an inverse energy. And σ/ε² = 1/(4ħG) *is* the calibration, which the table then says follows.
- Old: `β is the empty-horizon value of the horizon's thermal slope, 2πcR/ħ.`
- New: `β = 8πGσR/(c⁴ε²) is the slope of the boundary count at the empty horizon. The calibration sets it equal to the horizon's thermal slope 2πR/(ħc), which is the relation σ/ε² = c³/(4ħG).`
- Old: `With one entropy σ per area ε², and σ/ε² = 1/(4ħG) in those units:`
- New: `With one entropy σ per area ε², so that β = 8πσR/ε² in those units:`

**R10. J1-ORDERS.md, table, first row: "enough" is too strong.** Report section 6 and X/VERDICT.md also need *GR*'s own list and J2 to J4.
- Old: `the slope β. This is enough for the relation between ħ, ε and σ, for one common ħ (given the same conditions at every horizon) and for the coefficient 1/4`
- New: `the slope β. Of the three forms of J1, this one suffices for the relation between ħ, ε and σ, for one common ħ (given the same conditions, ε and entropy slope per mode at every horizon) and for the coefficient 1/4. *GR*'s other conditions and J2 to J4 are still needed`

**R11. J1-ORDERS.md, "Status": wrong about *GR*.** Report section 5 says that *GR* writes the *exact* identification into H-count; the revised *GR* §2.3 in W says so too. Only the calibration is content with first order.
- Old: `The first-order form is what *GR* §2.3 assumes inside H-count. The other two are stronger.`
- New: `*GR* §2.3 assumes the identification inside H-count. Its calibration uses only the first-order form.`

**R12. J1-ORDERS.md, "Lean": says a little more than the file proves.** `second_not_exact` proves only m ≠ e for e ≠ 0. That this example meets the first two forms isn't a Lean statement. `radius_second_order` checks a given trial radius; it doesn't derive it.
- Old: `the expansion of the area in the horizon equation, the composition of the two expansions, and the two examples in point 4, each cleared of denominators. The step from the expansion to a derivative, and the physical setting, are on paper.`
- New: `that the trial radius solves the horizon equation up to third order in m, the area that follows, the composition of the two expansions, that the first example doubles the quadratic term, and that the second differs from e at every nonzero e, each cleared of denominators. That the second example meets the first two forms, the step from the expansion to a derivative, and the physical setting are on paper.`

## OPTIONAL

**O1. replay.py: an unprinted axiom passes.** Add after the line `if f.endswith('.lean'):` inside the check (before the `re.search` line):
- New: `            if re.search(r'^\s*(private\s+)?axiom\s', open(os.path.join(root, f)).read(), re.M): why.append('declares an axiom')`

**O2. README.md, evidence list:** folders `LEAN` (01) and `L` (02) aren't explained. New line: ``- `LEAN`, `L`: later Lean files on the main statements, with a report on what they cover.``

**O3. README.md, "Left out":** Old: `One file differs from its original:` New: `The addendum in record 01 and the two J1 files in record 04 aren't part of the packages. One file differs from its original:`

**O4. README.md, "Reproduction":** add `The programs need numpy, sympy and mpmath.`

**O5. README.md, "What the conclusions rest on":** Old: `None of the conclusions follows from the fundamental requirements of OI alone.` New: `None of the conclusions was derived from the fundamental requirements of OI alone.` (Record 01 has no such table.)

**O6. README.md, "Outstanding":** two open results of record 01 are missing: one common speed under OI's own rule, and which microscopic variable σ counts.
