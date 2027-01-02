# Recheck of a412c449 by C1

Verdict: both repairs that blocked landing are correct. The front proof (SM line 330, PROOFS.md section 1, items 2, 5, 6, 7), the Lemma 1c
sentence (line 332) and the torus argument (line 364) now prove what they claim. No false statement in SM or Substratum. One false sentence in the
release notes (R1). The README heading and the chapter 19 conclusion say more than the theorem (R2, R3). The rest is precision.

## Change

**R1. ERROR. Release notes, "New results", second sentence.** "The *rounded rule* first divides that sum by three and rounds down." The rule is
$\lfloor(S+1)/3\rfloor$: with one added before the division, this rounds to the nearest whole number ($S=2$ gives 1, not 0). Replace by:
> The *rounded rule* first divides the whole-number sum of the neighbours' values by three and rounds to the nearest whole number.

**R2. OVERCLAIM. README, bold heading.** "does not by itself supply observers with waves or an energy". The theorem covers two moments and one initial law; it
excludes neither waves for other observers nor a modular, approximate or nonlocal energy. The bullet's own last sentence leaves these open. Replace
the heading and the second and third sentences by:
> - **Two limits of the selected microscopic rule.** Take that rule on the infinite lattice in two or more dimensions. With independent, uniform initial values, the contents of two finite regions at two moments are exactly independent once the time between them exceeds a bound set by the regions' sizes ([SM §4.1.2](papers/SM.md#412-preparation-recording-and-readiness-in-the-wave-rule-model)).

and in the last sentence insert "more than two moments,": "Other initial laws, more than two moments, approximate energies and other rules remain open."
(The initial law belongs to the first statement only; in the present order it seems to qualify the energy statement too.)

**R3. OVERCLAIM. ch19 line 236 and its copy in FULL.md, "so their long-time correlations cannot supply such a map".** "Such a map" is there the map relating running, Lorentz
violation and mode counting in the interacting theory. The theorem says nothing about it. Replace the clause by:
> so correlations between fixed finite regions at two moments carry no long-time propagation from which the observer-level wave operator could be read.

**R4. OVERCLAIM. Release notes, "What the theorems mean", first bullet.** Correlations at short times exist. Replace by:
> - **For the wave equation of SM §4.1:** once the time between two fixed regions exceeds the bound, their contents are uncorrelated. Their long-time correlations therefore can't supply the step from the selected rule to that equation. That step was and remains open.

Second bullet: replace "For these rules, that energy could only be conserved" by "Within the range of the theorem, that energy could only be conserved".

**R5. WORDING. SM lines 356 and 897 (texts I proposed; the size condition was missing).** The surrounding instances include the torus with $L=2$, where a window can cover the whole
torus and a nonconstant conserved sum exists for every $q$ (the indicator of the zero state, which the rounded rule fixes). Line 356, replace "no nonconstant conserved sum of finite-range real densities" by "on $\mathbb Z^d$ and on tori
large compared with their range, no nonconstant conserved sum of finite-range real densities". Line 897, replace "conserves, for $d\ge2$ and $q\ge5$, no
nonconstant sum of finite-range real densities (§4.2)" by "conserves, for $d\ge2$ and $q\ge5$, no nonconstant sum of real densities whose range is small compared with the lattice (§4.2)".
Line 1510, replace "no nonconstant finite-range real energy is exactly conserved" by "no nonconstant real energy with a range small compared with the lattice is exactly conserved".

**R6. ERROR (small). Registry `verification/lean-manuscript-census.json`, two notes.** (a) First note: "or growing regions" repeats the misstatement corrected in SM. Replace by "or regions with W + W' >= 2T".
(b) Second note: "values in a torsion-free group ... on Z^d and on tori". `torus_any_window` and `torus_basic_rule` are for values in a field of characteristic zero. Replace
"values in a torsion-free group is kept exactly by the selected rule (every q) or by the rounded rule with divisor 3 (q >= 5), on Z^d and on tori of side at least 2w + 3" by
"values in a group without q-torsion (on tori: in a field of characteristic zero) is kept exactly by the selected rule (every q) or by the rounded rule with divisor 3 (q >= 5), on Z^d and on tori of side at least 2w + 3, w - 1 the largest coordinate difference in the window along that axis".

## Smaller

**R7. WORDING. SM line 364, kernel citation.** The theorem allows complex densities; `rounded_rule_no_local_energy` is for real ones on $\mathbb Z^d$. Replace "`rounded_rule_no_local_energy` and, on the torus,
`torus_any_window` for the rounded rule" by "`rounded_rule_no_local_energy` (real values), `any_window_no_conserved_quantity` (complex values) and, on the torus, `torus_any_window` for the rounded rule".
Same line, "On such a torus, whether" directly follows the remark on the research record: replace by "On a torus as in the statement, whether".

**R8. WORDING. SM line 334, "independence is already part of the preceding theorem".** The printed theorem gives it for $T\ge2\ell$, the bound $T\ge\ell+1$ only in its Lean version. Replace by "independence is already
given by the preceding theorem (for $T\ge\ell+1$ in its Lean form)".

**R9. WORDING. Release notes.** (a) Table header "Statement, in two or more dimensions" stands over a row on one dimension. Replace the header by "Statement" and begin rows 1 and 3 with "In two or more dimensions:".
(b) "Claims made more precise", first item: append "on the infinite lattice and on tori large compared with the range of its terms". (c) Same section, second item: SM and Substratum call it the "exact linear rule" there;
replace "the invariants of the selected rule" by "the quadratic invariants of the exact linear rule". (d) Last table row: "checked in Lean for the energy" -> "checked in Lean for the energy (on a ring)".

**R10. WORDING. PROOFS.md, table row 2.** "`independence` in `LocalIndependence`, `independence_any_start`" can be read as a name in another module. Replace by "`independence`, `independence_any_start`, `cubes_independent` in `LocalIndependence`".

## Checked and right
- Front proof: extents $a+b\le W-1$, $2T-a-b\le W'$, cases $a=0$, $b=T$ and ties; "falls by at most 1" follows from $v_{a-2}=Sv_{a-1}-v_a$.
- Lemma 1c sentence: law on $\mathbb Z^d$, resolvent for $|\lambda|>1$, and the counterexample $x_{t+4}=x_t$. Torus statement: extent $w$, same condition as in Lean. $d=1$ sentence: direction right.
- Substratum lines 137 and 453. Mutual consistency with the convex-region theorem.
- Every Lean name cited in SM, in the PROOFS.md table, in the registry and in the coverage ledger exists. The five modules in `OIBridge/` differ from the ones I checked only in import lines and two docstrings, and are imported in `OIBridge.lean`.
  `coverage_check.py` and `lean_manuscript_census.py` print OK.
- Ledger numbers in the release notes: 141 entries, 24 / 11 / 27 / 71 / 8, 139 old entries unchanged except line numbers. `git archive` contains the proof folder. FULL.md repeats the chapter 19 text.
- "Thirteen items (Main §4.5)" agrees with Main, which the commit leaves unchanged.
- Style of the added paper text: no history voice, no capitals for emphasis, no reader instructions.

## Not checked
Compilation in the new place (I did not rebuild), PDFs, issue and pull request numbers (#2095, #2099, #2102), the references to the notes of 3.2.2 and 3.2.3, the gate.
