# Independent reviews of LAT-EXP

The full texts of the independent non-author model reviews of this unit, in the order delivered, as each reviewer returned it to the coordinating session. A review is evidence of model review, not independent mathematical verification (§A.46 item 8).

**Redactions (§A.42 item 4).** None.

**Normalizations.** None. No other character of a delivered text is changed.

***

## 1. Plan review: plan rev0 at `5cbe2118`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 18:19 UTC.

**LAT-EXP plan rev0 at 5cbe2118 (PR #1687, draft; D = c862eb5a): independent non-author review**

**Verdict: REVISE.** The plan is not fit to freeze yet. The fixes are textual and none needs new scope, so one delta review should be enough.

What is sound:
- The structure is right: preregistered criteria, controls that must pass before any label, the D-IMP provenance test with planted chains, scoped negatives, and a concrete §A.31 skepticism test.
- The cited sources are accurate.
- No premise is adopted.

Six defects block freezing. Three can produce a units artifact or a wrong label. Two misclassify or mis-scope predictions and #1169-adjacent steps. One makes a control's known answer inaccurate.

**What I verified**
- **Diff.** Only PLAN.md and EVIDENCE.md are added. PR #1687 is draft with head 5cbe2118.
- **Line stability.** Between dac20314 and D, Main, GR and SM are unchanged. Substratum changed only lines 24, 129, 195 and 367, none of them cited.
- **Off-`main` commits.** 17cef481, 31c181ff, 3c1cc1be and 7e581335 are all off `main`.
- **Owner records.** These match their quotes, authors and times: #873 c.7287260174 and c.7285834372, #1169 c.7044998279, #1245 c.7276768866, #914 c.7286622061.
- **Cited lines.** Each says what EVIDENCE says it does: Main:426 (the quote is exact), Main:682 (conditional on the lemma's hypothesis), Main:738 (items vi, viii–xiii), GR:24, GR:56 ("the comoving frame is freely falling"; the FLRW extension is not established), GR:88, GR:98 (σ ≤ ln q), GR:156, GR:292, GR:318, GR:376, GR:422–432, GR:470 (H-frame quote exact), GR:653, SM:130, SM:134, SM:144, SM:222, SM:1448, Sub:225, Sub:407 ("the branch is an input"), Sub:482–484, A1-DS:124 (quote exact; the status line records independent review), and H-BD REPORT:71–72.
- **GRAV-PHYS.** CHECKPOINT-S4 R2.1 and VERDICT-S5 (lines 47–49 and 107, "marker 2") match the plan's restatement.
- **Controls re-derived by hand:**
  - **K-W:** ρ ∝ a^−(3+k) and ρ̇ = −3H(1+w)ρ give w = k/3, so k = 0, 1, −3 give w = 0, 1/3, −1. Correct.
  - **K-U:** the static Killing flow has θ = 0. Constant n satisfies ∇·(nu) = 0. U gives ∇p = 0, and a^r ≠ 0 off the centre then forces ρ + p = 0. Correct on exact de Sitter.
  - **K-PATCH:** g_TT = −(1 − r²/R²)c² vanishes at R = c/H, and a peculiar velocity of Hr reaches c at c/H. Correct.
  - **K-CAL:** ħ = c³ε²/(4Gσ) is equivalent to ħG = c³ε²/(4σ). At fixed σ, ε ∝ a gives ħG ∝ a². The algebra is correct, but see R1: it depends on the units chosen.

**Required changes**

**R1. Epoch-dependent units (the central C-UNIT gap).**
- **Problem.** C-UNIT and P-OPS cover only a *constant* common rescaling, and that is all Main:426 supports ("a clock and length calibration rescales both speeds by the same factor"). But k ("E_lat ∝ a^−k"), "ε_lat ∝ a" under LE-C, K-CAL's "ħG ∝ a²", D4 (ε/l_p ∝ a) and D7 (ε_lat(t)) are each defined against an unnamed physical standard.
- **Why it matters.** With the rule fixed (A2, xiii), every local standard (atoms, clocks, the local ħ and G) is fixed in lattice units (C-LOC). An epoch-dependent rescaling of all units together is then exactly as unphysical as a constant one. Unless each of these quantities is stated as a dimensionless ratio of two quantities computed from the rule and state, w = k/3 and D4/D7/P-TV may only separate the alternatives by their units. That is the backdoor the review question asks about.
- **Required.**
  - Add a countercontrol C-UNIT-T: an epoch-dependent common rescaling must return INDISTINGUISHABLE.
  - Define k, and the LE-C scaling of ε_lat, against a named observable standard, for example E_lat over a bound-system transition energy, or ε_lat over a bound-system size, both in lattice units.
  - Make D4, D7, P-TV and K-CAL's "ε ∝ a" explicitly conditional on Q-L6's output. Until Q-L6 is decided they are NOT-DETERMINED{Q-L6}.

**R2. The label ladder is not well-defined for exclusions that rest on a posit.**
- **Problem.** Label 3 applies "for every admissible value of its open inputs" but does not say whether the posit-ledger items count as held fixed. The likely Q-L6 outcome shows why this matters. Under LE-C, with a fixed rule, comoving labels fixed and bound systems fixed in lattice units, nothing in lattice units moves, so no redshift arises; one only appears if the rule changes or the state does. First-match would then label LE-C EXCLUDED-BY-OBSERVATION (raw), when the exclusion actually rests on (xiii) and A2.
- **Required.**
  - State that "admissible" holds the ledger fixed. Any exclusion that needs a ledger item names it under label 4 or 5, not label 3.
  - Headline (ii) should accept exclusions under label 3 only. As written, "an observation-forced criterion" lets label-4 exclusions through.
  - Headline (v) should require that every alternative carries label 3 or 4. CONFLICTS-POSIT is "not an exclusion", so it must not trigger EXCLUDED-ALL.
  - Give a per-alternative aggregation rule (an alternative survives iff it is SURVIVES under every applied criterion).
  - Add a fall-through to the per-criterion ladder.

**R3. The §A.24 classification of D2, D3 and D5.**
- **D2 and D3 – the lattice-frame channel is missing.** The CMB and number-count dipoles (P13, S21) measure the matter/CMB frame, not the lattice frame. The lattice frame becomes observable only through lattice operators, the dimension-six Lorentz-violating terms at (Eε_lat)² (SM:130, SM:134). Each D-row must name the operator through which the alternative's frame or centre reaches an observable before it is classed "raw". Without one it is NOT-DETERMINED.
- **D5 is classed raw but is inferred.** CMB isotropy itself is raw. But the claim that it holds on "scales larger than the Hubble radius at last scattering" needs H(z_ls) and the angular-diameter distance, which come from a ΛCDM pipeline using Ω_m and H₀, both on the §4 forbidden list. Reclassify D5 as inferred and compare it at the pipeline's measured level. Otherwise it is a forbidden-list entry point.

**R4. K-NU's known answer needs its domain.**
- **The algebra.** Without U, static hydrostatics with constant ρ gives ρ + p = C/√(1 − r²/R²). For C ≠ 0 this is non-uniform on r < R, but it diverges at the horizon. So regularity of the stress up to the patch boundary forces λ′g without U.
- **Required.**
  - Restate K-NU with this explicit family and its domain (an open patch r < R).
  - Add to Q-L4 the question of whether regularity, rather than U, fixes the form. This is a candidate gem or exposed assumption, and it falls under §A.31 skepticism because it yields λ′g.
- **Related.** K-U is exact de Sitter only. For FRW, state the static-frame acceleration, which is ∝ q and vanishes at the q = 0 epoch, where U alone does not fix p.

**R5. #1169 legs and OQ-1.**
- **PPN route.** The PPN α₁/α₂ route (P-PF, D2) needs a gravitational response (G3, 𝓘1). Under §8 it must be SCOPE-BLOCKED, not "conditional".
- **P-EP.** Deriving composition-dependent free fall needs a matter–gravity coupling. Either restrict P-EP to non-gravitational content (time variation of dimensionless couplings, which P-TV already covers) or mark its mechanism leg SCOPE-BLOCKED.
- **OQ-1.** It should record the precedent: the owner gave GRAV-PHYS a scoped #1169 lift "for GRAV-PHYS only" (#873 c.7285834372; confirmed at #914 c.7286622061) and reaffirmed the general restriction for this unit (c.7287260174). Present "outside the restriction" and "scoped lift" as the two options. The default of outside the restriction, with SCOPE-BLOCKED stops, remains a reasonable proposal.

**R6. C-LOC is over-broad.**
- **Problem.** Under LE-F, matter off the centre moves at about Hr relative to the lattice frame. Its local physics therefore differs from LE-C's through boost-sector lattice effects, which are exactly what P-LLI and D2 test. As written, C-LOC would wrongly flag a legitimate discrimination.
- **Required.** Scope C-LOC to matter at rest in the lattice frame.

**Nits**
1. **P-OPS** is methodological (dimensional analysis), not "forced by observation". Relabel it, and state that it filters alternatives and never selects one.
2. **A2** is the determinism of Substratum A2–A6 (Sub:104, Sub:123; GR:673), not a label in Main:738. Cite it there. "N conserved under A2 on a fixed site set" rests on (viii), on the fixed carrier and on (xvi) as much as on A2.
3. **P-PB.** Fix in advance how premises are counted: each named condition in the §2 table counts one, unchanged ledger items count zero, and breaking an existing named condition (P-HF) is not counted as an addition. This prevents an indirect preference for keeping the H-frame-dependent vacuum chain.
4. **D8** (A/ε² over time) has no observable and touches a boundary-count reading (decision N). Either drop it as unnecessary under §A.41, or state that it is a geometric ratio only and that any entropy or capacity reading is SCOPE-BLOCKED.
5. **Q-L6** should check whether state-dependent effective geometry (G(x), SM:144) could carry the redshift under LE-C before any exclusion. If it can, record the case as an LE-C/LE-N hybrid under OQ-3.
6. **Q-L5** should use A1-DS's own results:
   - the static-slice volume π²R³ (A1-DS:127), which differs from flat (4/3)πR³, so "constant ε_lat" on a curved static slice holds only to O(r²/R²);
   - the comoving diagnostic's changing patch membership W(t) (A1-DS:118–120), which bears on N within the horizon under LE-C.
7. **D4 bounds.** The BBN-based bounds pass through a cosmological pipeline. Mark them as inferred and pipeline-dependent, and compare at the measured level (light-element abundances).
8. **D-IMP.** Give each of 𝓘1–𝓘5 a one-sentence definition, so that D-IMP does not depend on G3 (31c181ff, off `main`) for its meaning. Optionally, add a planted chain that uses the value of H₀ upstream of an exclusion. It must fire, which would separate it from the permitted downstream comparison.
9. **Scope quotes.** The bulleted scope quotes in §0 ("Investigate the three existing alternatives …") are not in any GitHub owner record; c.7287260174 has only the summary. Mark them as an unrecorded relay and rest authority on the recorded summary (§A.42 item 7, §A.51).
10. **Writer.** Name the lane: the owner record says planning "starts in lanes 6 and 8", so name the writer for lane 8 (§A.45 rule 3).

**Answers to the review items**
1. **Alternatives and conditions.** They are stated precisely, with k, U, the horizon domain and the unspecified LE-N volume rule. Completeness is handled honestly through OQ-3 and the stop rule. See R4 and nit 6.
2. **Selection criteria.**
   - They are sourced and the observation-forced marks are mostly right; P-OPS is not (nit 1).
   - No criterion is an overt target.
   - Unit-only separation is a real risk through k, D4, D7 and P-TV (R1). Main:426 supports constant rescaling only.
   - The forbidden list, the comparison rule and the planted chains close the direct Ω_Λ / w = −1 route. D5 reopens it through Ω_m (R3).
3. **Controls and D-IMP.** K-W, K-U, K-PATCH and K-CAL re-derive correctly. The planted chains (a) and (b) would fire, and K-W's chain is clean. Fix K-NU (R4), C-LOC (R6), and add C-UNIT-T (R1).
4. **Q-L6.** It is the right decisive question and is properly ordered first. To separate units from physics it must be answered as lattice-internal dimensionless ratios under C-UNIT-T, and its likely LE-C outcome needs R2's precedence rule.
5. **Predictions.** D1 and D8 are classified correctly. D2, D3 and D5 are overclassified as raw (R3). The bounds are read first-hand at CK-C, which is adequate.
6. **Label ladder.** First-match holds in form but is ill-defined at labels 3/5 and at headlines (ii) and (v) (R2). Negatives are scoped. The §A.31 test is concrete and the productivity test is fixed in advance.
7. **Exclusions.**
   - **E3:** acceptable, with nit 4 on D8.
   - **H-GROW:** excluded, acceptable.
   - **#1169:** OQ-1's default is reasonable once R5 is applied.
   - **Adoption:** no premise is adopted, and labels (ii) and (iii) are routed to the owner.
8. **Supporting claims and §A.42 item 8 trace.** All spot-checked lines are accurate. The trace is correct: every off-`main` item (GRAV-PHYS, G3, SUBSTATE-1, ENERGY-INV, the owner comments) is provenance, the known answers are re-derived as controls, and CK-F correctly carries the landing obligation if a verdict later cites GRAV-PHYS as support.
9. **Owner questions.** OQ-2 to OQ-5 and their defaults are reasonable. OQ-1 needs the precedent and both options (R5).

***

## 2. Delta review: plan rev1 at `1c24568a`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 18:27 UTC.

**LAT-EXP plan rev1 at 1c24568a (PR #1687): delta review against rev0 at 5cbe2118**

**Verdict: ACCEPT-WITH-NITS.** One edit (N1) must be made before the freeze, or the plan stays at REVISE. Applying it needs only a diff check, not another review cycle. N2 and N3 are optional.

**Scope of what I read**
- The full `git diff 5cbe2118 1c24568a`. Only PLAN.md and EVIDENCE.md in the unit directory change.
- All of PLAN rev1.
- PR #1687 is still a draft, and its head is 1c24568a.
- New citations checked at D:
  - **Sub:94:** this is "(A2) Determinism. φ: S → S is a bijection", as cited.
  - **A1-DS:126–128:** these lines give the static-slice volume, π²R³ = (3π/4) × the flat ball volume, and say the curved slice "does not carry the flat cubic" map. That supports Q-L5 and L23.
  - **#914 c.7286622061:** it contains "The scoped #1169 lift is confirmed."

**Required changes from rev0**

**R1 (units). Addressed. The new standards are genuinely free of units.**
- **The standards.** ℓ_b is a size counted in sites. E_b is an energy in lattice units.
- **The spacing law.** ε_lat/ℓ_b ∝ a means that ℓ_b, counted in sites, goes as 1/a. That is a pure number, computed from the rule and the state.
- **The exponent k.** It is defined by (energy per site)/E_b ∝ a^−k, which is also dimensionless.
- **K-W stays consistent.** In bound-system units, n ∝ a^−3, so ρ/(E_b ℓ_b^−3) ∝ a^−(3+k). The relation w = k/3 follows from dρ/ρ = −3(1+w) da/a, whichever clock is used.
- **C-UNIT-T** is a real countercontrol: an epoch-dependent common factor f(t) must come out INDISTINGUISHABLE.
- **Dependent items.** K-CAL's reading, D4, D7, P-TV and Q-L3 are all NOT-DETERMINED{Q-L6}, and Q-L6 runs first.
- **What separates LE-C from LE-F** is now a lattice-internal number: ℓ_b in sites, fixed under LE-F and ∝ 1/a under LE-C. It becomes observable only through lattice operators (D7, P-TV), and the plan says so.

**R2 (the ladder). Mostly addressed; one defect remains (N1).**
- **Admissibility.** The rule holds the posit ledger and the named conditions fixed.
- **Label 3** now forbids any ledger item, named condition or inferred quantity.
- **Label 4** names the ledger items, conditions or pipelines it rests on.
- **Label 5** is a posit conflict with no observational contradiction.
- **Aggregation** is stated.
- **Headline (ii)** requires every other alternative to be at label 3.
- **Headline (v)** requires overall labels 3 or 4.
- **The new headline (vi), POSIT-TENSION,** correctly takes the case where a label 5 is present.
- **Fall-throughs** exist at both levels.
- **The defect is N1:** the order of SCOPE-BLOCKED in the aggregation.

**R3 (operators and D5). Addressed.**
- Each D-row now names the lattice operator that makes it observable.
- D2 is inferred through the dimension-six boost-sector and F14 operators, and the matter-frame dipoles are excluded as tests.
- D3 is NOT-DETERMINED unless S4 names a channel.
- D5 is inferred, through a pipeline that uses Ω_m and H₀, and can reach at most label 4.
- The comparison rule caps pipeline use at label 4.
- P13 and S21 are dropped consistently from both files.

**R4 (K-NU and regularity). Addressed.**
- I re-checked the K-NU family. On the open patch r < R it is ρ + p = C/√(1 − r²/R²). It diverges at the horizon, and gives λ′g only for C = 0.
- K-NU's pass condition now allows "stated regularity" as an alternative to U.
- Q-L4 asks whether regularity at the boundary, rather than U, fixes λ′g. The question is open, a positive answer goes to the §A.31 test, and the §A.31 variant includes C ≠ 0 on a domain that excludes the boundary.
- The FRW limitation is correct: the static-frame acceleration is qH²r, which is proportional to q and vanishes at q = 0. The q = 0 case is stated separately.

**R5 (#1169). Addressed.**
- The PPN route and the free-fall leg are SCOPE-BLOCKED, in §4 and §8.
- P-EP is removed. Its non-gravitational content moves to P-TV.
- OQ-1 gives the precedent (the GRAV-PHYS-only lift, its confirmation, and the reaffirmed general restriction) and options (a) and (b). The default (a) is reasonable.

**R6 (C-LOC). Addressed.** C-LOC is scoped to matter at rest in the lattice frame. Matter moving at about Hr is sent to P-LLI and D2.

**Nits 1–10 from rev0. All addressed.**
1. P-OPS is now a methodological filter that never selects.
2. A2 is cited correctly (Sub:94, Sub:104, Sub:123, GR:673), and (xvi) is added.
3. P-PB counting is fixed.
4. D8 is a geometric ratio only, and any count reading is SCOPE-BLOCKED.
5. The G(x) hybrid check is added to Q-L6.
6. Q-L5 uses A1-DS:118–120 and A1-DS:126–128.
7. The BBN bound is marked pipeline-dependent.
8. Each 𝓘 category is defined in the plan itself, and planted countercontrol (c), H₀ upstream of an exclusion, is added.
9. The relayed scope wording is marked as unrecorded.
10. Lane 8 is named.

**No other substantive change.**
- The EVIDENCE edits follow from the requested changes:
  - L21–L23 are added.
  - L1 and L19 are restated.
  - Will14, MIC22, P13 and S21 are removed, since their only uses are now SCOPE-BLOCKED or are no longer tests.
  - The §4 trace adds rev0 as provenance and classifies G3 as provenance only.
- The §A.42 item 8 trace is still correct.
- The controls K-W, K-PATCH and C-ISO, the D-IMP planted countercontrols (a) and (b), the stop rule, the checkpoints and OQ-2 to OQ-5 are unchanged in substance.

**Consistency with the owner's added guidance (not yet a recorded decision)**
- **A spacing measured against a physical reference standard:** met, through ℓ_b and E_b, with C-UNIT-T.
- **Only dimensionless, operationally observable consequences count:** met, through P-OPS, C-UNIT, C-UNIT-T, and the rule that a D-row is raw only with a named operator.
- **How an observer could detect the lattice frame:** met. D2 names the operators, the matter-frame dipoles are excluded, and D3 stays NOT-DETERMINED without a channel.
- **Direct versus posit-conditional exclusion:** met, through labels 3, 4 and 5, POSIT-TENSION, and the feasibility note that the expected LE-C exclusion is label 4 or 5, not 3. N2 sharpens this.
- **Unauthorized coupling routes kept out:** met, through §8 and OQ-1.
- **Horizon regularity versus the cosmological-constant form investigated, not assumed:** met, through Q-L4, K-NU's pass condition, and §A.31 skepticism on a positive answer.

**Nits**
- **N1 (must be applied before freeze).** In §7, "Aggregation per alternative" orders labels 1, 2, 3, 4, 5, 6, 8. That puts SCOPE-BLOCKED ahead of a decided exclusion. It also leaves open whether a SCOPE-BLOCKED criterion counts as "applied" when deciding survival.
  - **Why it matters.** P-PF keeps its PPN route as a SCOPE-BLOCKED leg. If that leg is labelled for each alternative, every alternative's overall label becomes 2. Then no alternative survives and headlines (ii), (iii), (v), (vi) and (vii) cannot fire, so the result is forced to UNDECIDED whatever the analysis finds.
  - **Fix.** Add: "A SCOPE-BLOCKED leg or criterion is reported but not applied. It neither prevents survival nor displaces a label 3, 4 or 5. The overall order is 1, 3, 4, 5, 6, 2, 8."
- **N2 (optional).** Label 4 groups posit-conditional exclusions together with exclusions that rest on inferred data. The same fact can therefore produce label 4 under P-RED and label 5 under P-POS. Under the first-of rule, 4 wins, and that can flip (vi) POSIT-TENSION into (v) EXCLUDED-ALL.
  - **Fix.** Add: "for (v) and (vi), a label 4 whose braces name only ledger items or named conditions counts as 5."
  - This also matches the owner's distinction between direct exclusion and exclusion conditional on posits.
- **N3 (optional).** In §2, state that a(t) is itself lattice-internal, for example (comoving separation)/ℓ_b, where K-W's a is taken.

***

## 3. Result review (S6): VERDICT-S5 r0 at `336305f2`. Verdict: REVISE (light)

Delivered to the coordinating session at 2026-11-30 18:57 UTC.

**LAT-EXP result review (S6, CK-G), head 336305f2, plan frozen at 66a28115**

**Verdict: REVISE (light).** The headline UNDECIDED{C-DRIFT; Q-L3; metric functional; turnaround} is correct and survives every change below. The four required changes are text-only: one missing condition and three over-claims or misclassifications. A diff-checked delta should be enough; no new derivation cycle is needed.

**Procedural checks (all hold)**
- **Plan unchanged.** `git diff 66a28115 336305f2` touches only the five new record files. PLAN and EVIDENCE are untouched, and history is linear from S2 to S5.
- **Ordering.** CK-D precedes every label by ancestry. The S4 order Q-L6, Q-L3, Q-L4, Q-L5 holds, apart from one in-commit forward cite from §3.2 to §4.1, which is harmless.
- **Drift of main to 1430568f, verified.**
  - Main.md has a two-line insert at Main:372. Main:428, :544 and :684 have the same text as the cited :426, :542 and :682.
  - The only change to ledger line :740 is in item (viii), and it concerns which site identification is selected. It has no bearing here, because P-POS, P-NUM and LE-N take the identification as given.
  - SM changes only lines 68 and 1426. GR, Substratum, A1-DS and H-BD are unchanged.
- **Nothing adopted.** C-DRIFT and SL remain named conditions.
- **Scope.** No E3 or LE-G contact. The SCOPE-BLOCKED legs are reported and not applied, consistent with OQ-1 (a).
- **CK-C.** No label rests on a bound value or on a table that was not read.

**Hand checks of the [EA-here] derivations (all correct unless noted)**
- **S3 controls.**
  - **K-W:** (3+k)ρ = 3(ρ+p), so w = k/3.
  - **K-U:** e^{2Φ} = 1 − r²/R² gives a^r = g^rr Φ′c² = −rc²/R², nonzero for r > 0, so U gives p = −ρ.
  - **FRW limitation:** the static-frame acceleration is qH²r.
  - **K-NU:** dp/dr = −(ρ+p)Φ′ gives ρ + p = C e^{−Φ}.
  - **K-PATCH, K-CAL:** correct.
  - **C-EP:** ρ′ = ρ − λ, p′ = p + λ, so ρ + p is unchanged.
  - **C-UNIT and C-UNIT-T:** the dictionary changes but the lattice history does not. Every measurement is a same-epoch comparison with a lattice-object standard, so the arguments are sound.
  - **D-IMP:** (a), (b) and (c) fire, and K-W's chain stays clean. The kinematic-H reading is defensible: H and q are used only symbolically, with no evolution equation.
- **L6-a.** The redshift formula 1+z = ℓ_b(t_e)/ℓ_b(t_r) is correct, given that transition wavelength and size scale together at fixed α. With a defined as D_s/ℓ_b it is the standard a_r/a_e.
  - **The stated conditions are stronger than needed, and not the right ones for photons.** In OI the photon belongs to the state-dependent coupling sector (SM:681), not the bare linear dispersion. Wavenumber conservation needs only spatial translation invariance of the effective propagation in a spatially homogeneous background, which may vary in epoch. Step 2 compares wavelengths at one epoch. So the lemma survives with weaker conditions.
  - **"LE-C requires C-DRIFT" is sound** within its scope (fixed site set, direct identification).
  - **"No lattice symmetry maps one to the other" is correct.** x → a(t)x is not an automorphism of Z³. More basically, LE-C and LE-F are different lattice histories.
- **k = 1.** E_b = ħω_b with ω_b = c/λ_b, and the cross-check ρ/(E_b ℓ_b^−3) ∝ a^−1·a^−3 = a^−4 gives w = 1/3, consistent with K-W. But this needs c (sites per update) to be epoch-independent; see item 1.
- **Q-L4: U = SL + (xi) + (vi).** Correct, and SL is not supplied by any posit.
  - The regularity downgrade is sound. T(v,v) = ρ + (ρ+p)(γ²−1) shows the C ≠ 0 divergence is physical, not a frame artifact.
  - On r ≤ r_max < R the C ≠ 0 family is finite. LE-F fails at O(1) as r → R. So the §A.31 variant passes and the downgrade is right.
- **L5-a.** dD/dt = HD − c, and the turnaround argument holds. When Ḣ < 0, every critical point satisfies d²D/dt² = ḢD < 0, so D is unimodal. Any history with a → 0 in the finite past therefore has a turnaround.
- **Q-L3.** UNDECIDED is the right reading of GR:56 and GR:376. The conditional consequences hold:
  - Gm²/(ħc) = (mcl_p/ħ)² ∝ a² under LE-C if the calibration holds at each epoch.
  - Compensation would need σ ∝ a², which σ ≤ ln q bounds.
- **Labels and aggregation.** They are applied as frozen. Headline (iv) is the first match. (vi) fails because LE-C and LE-N are at 6, and the N2 rule is never reached.
  - LE-F's label **5 CONFLICTS-POSIT{H-frame; H-Hawking (i)}** is the frozen P-HF outcome and is right (P-HF gives label 5 only).
- **Consumer inventory.** Under LE-C, R_H/ε_lat ∝ 1/(aH), v/f ∝ a, and the corrections are smaller by a² in the past. D8 ∝ 1/(aH)². All correct.

**Required changes**
1. **k = 1 hides a condition: the light speed in sites per update must be epoch-independent.**
   - L6-a forces only ℓ_b ∝ 1/a. With E_b ∝ c(t)/ℓ_b, k depends on how C-DRIFT splits between lengths and times.
     - If lengths go as 1/a and update-times stay fixed, then k = 0 and the term is dust.
     - If c ∝ a^−4, then k = −3 and the term is λ′g.
   - The plan cites Main:426 for "c fixed in lattice units", but Main:426 itself leaves open which speed is the physical c. The photon is in the state-dependent sector (SM:681).
   - **Fix.**
     - Add "c in sites per update epoch-independent (C-DRIFT with a common length and time factor)" to F3, VERDICT §2, §3 and §6.
     - Change "never λ′g" to "not λ′g, given C-DRIFT with fixed c".
     - Qualify VERDICT §3's "the only branch that yields λ′g" in the same way.
     - Restate L6-a's conditions as above (spatial homogeneity and translation invariance of the effective propagation).
   - m·ε_lat ∝ a, D7 and the Q-L3 consequences are length ratios and do not need this condition.
2. **The D6 ground is over-claimed.**
   - "Both mechanisms give 1+z = R(t_r)/R(t_e)" is shown for LE-F only to first order in Hr/c. LE-F on a flat lattice with uniform lattice clocks gives the SR Doppler shift. Second-order agreement for a general a(t) needs the emergent geometry, which is SCOPE-BLOCKED (S4 §1.2).
   - LE-N's redshift is UNDECIDED{metric functional}, yet the row's NOT-DISTINCT covers it.
   - **Fix.**
     - NOT-DISTINCT for LE-C against LE-F at the level of raw z and (1+z) time dilation, to first order in Hr/c, with the higher-order departure SCOPE-BLOCKED.
     - NOT-DETERMINED{metric functional} for LE-N.
3. **Finding 5 (P-HF, and marker M2) has a prior statement on `main`.** A1-DS:124 already states that "H-frame's comoving/free-fall reading and a time-independent Planck lattice cannot silently be identified for all future times", and PLAN N1 takes A1-DS as its starting point.
   - **Fix.** Cite A1-DS:124 in VERDICT §4 and §6, and reclassify the finding as ELABORATING: it turns A1-DS's tension into the lattice-internal requirement C-DRIFT. The productivity test is still met through findings 1–3.
   - In M2, also name "on a fixed site set (no LE-G)".
4. **VERDICT §1 does not say that no difference is shown detectable.** The answer "physically different realities" is sound for lattice-internal content and for observability in principle. But Q-L2 has no DISTINCT-RAW row: D2 and D7 are NOT-DETERMINED, D5 is DISTINCT-INFERRED and not compared, and the gravitational leg is SCOPE-BLOCKED.
   - **Fix.** Add one sentence: no difference is established as detectable with current data at the levels read.
   - Add the form of the per-site term (D1: gravitational, with free amplitude) to the "three places" list, which otherwise omits it.

**Nits**
1. **P-HF for LE-F.** Ground the conflict in LE-F's own domain, consistent with R-c. The lattice frame differs from the comoving frame at O(r/R) (relative velocity Hr) at every r > 0, so the conflict does not need the horizon, which lies outside R-c's domain. Also, "O(r²/R²) near the centre" applies to the foliations, not the frames.
2. **D4 non-gravitational leg.** NOT-DISTINCT holds because C-DRIFT was defined to fix α and μ. Label it NOT-DISTINCT given C-DRIFT as defined, or NOT-DETERMINED{C-DRIFT}, matching LE-C's P-TV label.
3. **"U refuted as derivable from the posits alone".** This should read "not supplied by any posit": the ledger assigns no stress to the per-site term, and that absence is shown, not a countermodel.
4. **R-a.** It does not hide a discrimination: the γ² enhancement and the frame anisotropy sit in D2 and D7. But "bounded factors" should be stated as "of order unity on the domain used" (γ² ≈ 1.3 at β ≈ 0.5).
5. **Turnaround.** Its existence is kinematic for any history with Ḣ < 0 and a → 0 in the finite past (unimodality, above). The open inferred step is only whether the observed sources were emitted before it. This sharpens UNDECIDED{turnaround}.
6. **"Demonstrated within the unit"** (VERDICT §2). Prefix it with "[EA-here], pending S6", or reword to "derived within the unit".
7. **The lane-number discrepancy** (8 against 4) is recorded properly and needs no action.

***

## 4. Delta check: VERDICT-S5 r1 at `fb92fbfb`. Verdict: REVISE (text only)

Delivered to the coordinating session at 2026-11-30 19:04 UTC.

**LAT-EXP VERDICT-S5 r1 (fb92fbfb), delta check against r0 (336305f2)**

**Overall: REVISE (text only).** Three exact replacements are given under item 2. None needs a new derivation or another review cycle; a diff check of the three replacements is enough. Everything else is confirmed, with three optional nits.

The headline stays UNDECIDED{C-DRIFT; Q-L3; metric functional; turnaround}. It is still the first match on the ladder, at (iv).

Only VERDICT-S5.md changes between r0 and r1; the checkpoints S2–S4b are untouched.

**1. My items 1–4 and nits N1–N6 — CONFIRM, apart from one residue covered in item 2.**
- **C1 (the c condition):**
  - L6-a's conditions are restated correctly: spatial homogeneity and translation invariance of the effective propagation, citing SM:681.
  - "Never λ′g" is narrowed to "not λ′g, given C-DRIFT with fixed c".
  - The length-ratio results (m·ε_lat ∝ a, D7, the Q-L3 consequences) are correctly marked as unaffected.
- **C2 (D6):** it is NOT-DISTINCT between LE-C and LE-F to first order in Hr/c, with the higher-order departure SCOPE-BLOCKED, and NOT-DETERMINED{metric functional} for LE-N.
- **C3:** A1-DS:124 is cited, finding 5 is ELABORATING, and M2 now says "on a fixed site set (no LE-G)".
- **C4:** D1 is added as a fourth place where the difference shows, and the detectability sentence is added.
- **N1–N6:** each is applied as specified:
  - N1: the frames differ at O(r/R) and the foliations at O(r²/R²);
  - N2: D4's non-gravitational leg is NOT-DETERMINED{C-DRIFT};
  - N3: U "is not supplied by any posit";
  - N4: R-a reads "factors of order unity on the domain used";
  - N5: the turnaround note;
  - N6: "Derived within the unit ([EA-here], pending acceptance)".
- **No over-correction:** no criterion label, overall label or the headline changes.

**2. C1 algebra — CONFIRM. Finding 2's status after C1 — REVISE.**
- **Algebra:**
  - E_b = ħω_b, with ω_b per update ∝ c/λ_b, λ_b ∝ ℓ_b ∝ 1/a and c ∝ a^s. So E_b ∝ a^(1+s).
  - With λ fixed per site, λ/E_b ∝ a^−(1+s). So k = 1 + s and w = (1 + s)/3.
  - k = 0 (dust) gives s = −1, and k = −3 (λ′g) gives s = −4. Both are correct.
  - s = −1 means local lengths in sites go as 1/a while local update-times stay fixed, which gives c ∝ 1/a. That is also correct.
- **The equivalence reading is correct.** With C-DRIFT keeping the local dimensionless ratios fixed, c/(ℓ_b/τ_b) is constant. So c is epoch-independent exactly when τ_b ∝ ℓ_b, a common factor for lengths and times.
- **The split is recorded as an open sub-question, not a finding**, in §2, §3 row LE-C, §5 and §9 C1.
- **The residue.** With s open, finding 2 no longer decides a form. It reparametrizes the free exponent k as the free split s.
  - PLAN §2 already defines k as lattice-internal (against E_b).
  - So "replaces GRAV-PHYS's free calibration exponent with a lattice-internal one" over-claims, and finding 2 no longer meets the frozen productivity test.
- **Replacement 1 (§6, finding 2's last two cells):**
  - old: `| NEW (conditional on C-DRIFT and its split) | Yes: it replaces GRAV-PHYS's free calibration exponent with a lattice-internal one |`
  - new: `| ELABORATING (conditional on C-DRIFT) | No: k is tied to the open split s; k = 1 holds only at s = 0 |`
- **Replacement 2 (§3, "What this changes for GRAV-PHYS"):**
  - old: `k under (i) is no longer a free calibration exponent. It is fixed by C-DRIFT's split: k = 1 + s, and k = 1 with c fixed.`
  - new: `k under (i) is tied to the open split of C-DRIFT between lengths and times: k = 1 + s, with k = 1 if c in sites per update is fixed.`
- **Replacement 3 (two places, §6 and §9 C3):**
  - old: `**Productivity test (§A.31): met, through findings 1–3.**` → new: `**Productivity test (§A.31): met, through findings 1 and 3.**`
  - old: `The productivity test is still met, through findings 1–3.` → new: `The productivity test is still met, through findings 1 and 3.`

**3. N5 turnaround — CONFIRM, with an optional nit.**
- **The derivation is correct.** dD/dt = HD − c gives d²D/dt² = ḢD + H(HD − c). At a critical point this is ḢD < 0. So every critical point is a strict maximum, D has at most one, and it is unimodal.
- **It is scoped correctly:** it is [EA-here], and the only open step is the inferred question of whether the observed sources were emitted before turnaround, at most label 4.
- **Nit (optional).** "D vanishes … as a → 0" is asserted without proof. Suggested line: "a → 0 in the finite past makes ∫H dt diverge, so D cannot stay above any d > 0 there; otherwise D(t₁) ≥ d·ln(a(t₁)/a(t)) − c(t₁ − t) → ∞." Existence needs only a → 0 in the finite past; Ḣ < 0 is needed only for unimodality.

**4. C2 and N2 relabels — CONFIRM.**
- D6 and D4 are relabelled correctly, and no other Q-L2, criterion or overall label changes.
- §1's detectability list is consistent with the revised Q-L2 summary.
- The ladder still stops at (iv). (vi) needs every overall label in {3, 4, 5}, and LE-C and LE-F are at 6.

**5. C3 — CONFIRM, subject to replacement 3.** Finding 5 is ELABORATING with "No" for productivity, which is right. The test is validly met through findings 1 and 3:
- Finding 1 is a demonstrated distinction, beyond restatement.
- Finding 3 meets the frozen "derived or refuted U" class: U is derived given SL, and SL is not supplied by any posit.
- Finding 2 no longer qualifies (item 2).

**6. §5 — CONFIRM.**
- #914 c.7288634897 is `amaybaum`, 2026-11-30T18:57:55Z. Its text contains "Record all five unowned steps. Do not initiate separate investigations for each yet."
- §5 lists exactly five unowned steps (C-DRIFT with its split, SL, Q-L3, the metric functional, turnaround), with V-1 and V-2 recorded only.
- It states "No investigation is started".

**7. CK-F drift account — CONFIRM, with an optional nit.**
- Re-verified at 1430568f: a two-line insert at Main:372, so Main:428, :544 and :684 match :426, :542 and :682.
- Ledger line :740 changes only in item (viii).
- SM changes only lines 68 and 1426. GR, Substratum, A1-DS and H-BD are unchanged.
- **Nit (optional).** The (viii) change also deletes "the dynamics alone has not been shown to select the identification". Say "item (viii) is reworded to state …" rather than "gains". It still has no bearing here.

**8. Hygiene — CONFIRM, with an optional nit.**
- There are no `---` rules and no local paths.
- The all-caps tokens are labels, acronyms and identifiers only.
- Revision narration is confined to the header's Revision bullet and §9. That is appropriate for a verification record, which §A.32/§A.33 (paper prose) do not govern.
- **Nit (optional).** The header Status says the [EA-here] derivations "have had independent result review (S6, with the corrections of §9)". N5's new derivation was reviewed only in this delta check. Say "(S6 and its delta check)".

***

## 5. Diff check: corrections at `339c6287`. Verdict: ACCEPT

Delivered to the coordinating session at 2026-11-30 19:05 UTC.

All five of the edits you applied at 339c6287 are confirmed, and nothing else in VERDICT-S5.md changed.

| Item | Verdict | Note |
|---|---|---|
| Replacement 1: §6 finding 2 class and productivity cell | CONFIRM | Applied verbatim. Optional fix: the Finding cell of row 2 still says "fixed by C-DRIFT's split". Exact text: `k = 1 + s, fixed by C-DRIFT's split between lengths and times` → `k = 1 + s, tied to C-DRIFT's open split between lengths and times` |
| Replacement 2: §3 "k under (i)" bullet | CONFIRM | Applied verbatim |
| Replacement 3: "findings 1 and 3" in §6 and §9 C3 | CONFIRM | Applied verbatim at both sites |
| N5 limit step | CONFIRM | The step shows that D cannot stay above any d > 0 near the early end. Together with unimodality (D increases before its maximum), that gives D → 0. Existence and unimodality are correctly scoped |
| Item (viii) wording | CONFIRM | "Is reworded to state" is accurate |
| Status line | CONFIRM | "S6 and its delta check" |
| §9 "Delta check of r1" paragraph | CONFIRM | It records the finding-2 reclassification, names the r1 text it supersedes and notes the N5 step. It does not overstate: no label or headline changes |

The headline is unchanged, and there are no hygiene issues.

**Overall: ACCEPT.** The fix in row 1 is optional.
