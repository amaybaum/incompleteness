# Independent reviews of BELL-PHYS

The full texts of the independent non-author model reviews of this unit, in the order delivered, as each reviewer returned it to the coordinating session. A review is evidence of model review, not independent mathematical verification (§A.46 item 8).

**Redactions (§A.42 item 4).** 3 local path references, each marked inline as "[local path redacted]".

**Normalizations.** None. No other character of a delivered text is changed.

***

## 1. Plan review: plan rev0 at `96d32947`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 18:34 UTC.

**BELL-PHYS plan rev0 review.** Object: branch `research/bell-phys-1060-20261130` at `96d32947` (draft PR #1689), D = `c862eb5a`. Reviewer: independent non-author, read-only.

**Verdict: REVISE.** The plan is sound in structure, scope and governance. The over-Tsirelson scope is read correctly, O-K2 is preserved, H-Bell is untouched, and no premise is adopted. Several definitions and decision rules that are "fixed now" still have defects. These would change how verdicts are generated, so they must be fixed before freeze. Each fix is small. A delta check on the revision is enough; a full re-review is not needed.

**What I checked and ran**
- **Pins.** Every blob pin in EVIDENCE matches D: Main `de0013f4`, AGENTS `900af3c4`, ROADMAP `d7d6536e`, probes `1abd3496`, card_bell_check `42920e90`, reconciliation README `03be571b`, source map `c4eeb467`, H-Bell preregistration `b27851ea`.
- **Diff.** `git diff --stat c862eb5a 96d32947` adds only PLAN.md and EVIDENCE.md under `verification/programmes/oi-qm/bell/`. Nothing under `h-bell/`, `papers/` or `book/` changes.
- **Main lines.** Main:368, :372, :402–407, :420, :422, :428, :439, :492 and the (viii), (xiii)–(xvi) ledger entries at :738 say what EVIDENCE says. card_bell_check X1 is at lines 107–113. In the probes file, the Bell-ceiling check is at :355 and `Edep` at :386.
- **X1 marginals**, in a fresh temp dir with `python3 -I` and the standard library, using exact Fractions and X1's `global_play` over the four equiprobable deals. For every (a,b), P(q=1) = P(r=1) = 1/2. E00 = E01 = E10 = 1 and E11 = −1. So X1 is a no-signalling PR box, as the plan says.
- **K-PR.** I enumerated the van Dam protocol over all 16 cases (a0, a1, K, Alice's PR output), also with `python3 -I`. Bob's guess equals a_K in every case, so the IC sum is 2 > m = 1, confirming the stated known answer.
- **GitHub records**, by REST GET:
  - #1060 body and c.6891369786, c.7287465039, c.6818611319;
  - #914 c.6563412926 (the O-BELL and O-K2 rows) and c.6742050590;
  - #873 c.7285834372, #1169 c.7044998279, #1245 c.7276768866;
  - PRs #1681, #1682, #1683; COMPLEX-PHYS commits `dde8b336` and `b5cd7e72`; BRIDGE-2 `84b763b9...d46c3bf0`.
- **Literature.** I read the arXiv abstracts of 0905.2292, 1403.4621, 0907.0372, 1210.3018, 1107.3738, 0910.1840, quant-ph/0508211, quant-ph/0508042, 1004.2507, 2512.18105 and quant-ph/0309137. I also read the text of 1403.4621 (Introduction, §5 on NTCC, §9 on IC).

**Findings on the review questions**
1. **Over-Tsirelson scope.** Correct.
   - PR behaviour is realized only for OI_bare with setting-dependent global coupling (Main:368, :439).
   - OI_screen ⊆ L holds conditional on (iv) = (xiv) (Main:372, :422).
   - No SM/GR graph is shown to exceed 2; that question is H-Bell (Main:420).
   - The consequence holds: any principle that excludes the PR box is not supplied by OI_bare, read as a class of behaviours.
   - Caveat: X1 is a card-table function, not a written OI bijection; see R1.
2. **O-K2 and H-Bell.** Both are preserved explicitly.
   - The quotes of the O-BELL and O-K2 rows are accurate.
   - H-K2 is carried by every cell that places a principle in OI (§6).
   - The frozen H-Bell round is read only and untouched.
3. **Definitions.** T0/T1/T2 and S_Γ/X_Γ are split into separate directions as §A.34 requires, and equality is kept apart from inclusion. Two defects remain (R2, R3).
4. **Literature statements.** Every listed item checks out where I could read it:
   - IC with NS gives CHSH ≤ 2√2.
   - Whether Q̃ satisfies IC is open; the source has numerical evidence only ("we were not able to prove").
   - ML = Q^1.
   - Q̃ satisfies NTCC, NANLC, ML and LO (proved in the source).
   - Gallego et al. say what the plan says.
   - Boxworld contains PR (Barrett's abstract). Its local tomography is deferred to CK-3, which is appropriate.
   - The Gross–Müller–Colbeck–Dahlsten result says what the plan says.
   - The Brassard et al. threshold is correctly described as above Tsirelson.

   The scoring scheme is fixed in advance and does not depend on outcomes. D-IMP correctly treats OBS-BHK and ACC-UNC as risks to be decided at CK-3. One defect in how D-IMP is applied is R4.
5. **Controls.**
   - K-PR, K-ISO, K-TLM, K-AQ and K-L are genuine known-answer controls.
   - K-AQ is a real countercontrol: an X cell must exclude a located point in Q̃ \ Q.
   - K-OIPR needs R1.
6. **Ladders and procedure.**
   - The M3 ladder is first-match and covers every case.
   - The headline ladder has a vacuous-truth defect (R5) and a Γ1 overreach (R6).
   - Negatives are scoped, and §A.31 is concrete: PT-1 to PT-6 and a productivity test fixed in advance.
   - On OQ-2, the plan rejects only on a raw-direct miss, but the rejection threshold is not preregistered (R7).
7. **Exclusions.**
   - The #1169 restriction (original record c.7044998279, "No new gravitational-mechanism unit is authorized.") does not bear on BELL-PHYS, which is not a gravitational-mechanism unit.
   - #873 c.7285834372 itself names that comment as the restriction, so the plan's statement is right in substance and only the citation should change (N1).
   - No premise is adopted. Some interface standings are stale (R8).
8. **EVIDENCE accuracy and §A.42 item 8 trace.** The trace classifications are correct. The X1 marginal computation is correctly classified as an off-`main` gap that CK-2 closes. Standings need updating (R8); one row is mislabelled (N12).
9. **OQ-1 to OQ-8.** The defaults are reasonable. OQ-7 is stale (N13).

**Required changes**
- **R1. K-OIPR membership in OI_bare.** X1 is a card-table response function. As written, it is not shown to be an OI realization (a finite set S, a bijection φ, bijective setting interventions; Main:492). Do one of the following:
  - (a) Add to K-OIPR an exact finite bijective instance: S = {c1} × B's card × the two setting registers; interventions that XOR-write the settings; φ flips B's card iff both registers are 1. Check bijectivity and marginals exhaustively.
  - (b) State that OI_bare's membership rests on Main:492 by instantiation at the paper-derivation layer, and print NOT-SUPPLIED{OI_bare} at that layer.

  Either way, state that K-OIPR is about the finite response-construction class, not a native experiment (§7, "No native experiment").
- **R2. The PR-box definition is wrong (§1.2).** "P(a ⊕ b = xy | x, y) = 1/2 with uniform marginals" describes the maximally mixed box, whose CHSH is 0. Correct it to P(a,b|x,y) = 1/2 if a ⊕ b = xy and 0 otherwise; equivalently P(a ⊕ b = xy | x, y) = 1.
- **R3. Define "satisfies P" for protocol-level principles (§1.3).** IC, IC-ENT, NTCC, NANLC and ML are defined over many copies, wirings, local relabelling and shared randomness. T1 for IC itself uses depolarization. Fix now: a behaviour p satisfies P iff the closure of {p} under the source's resource model (copies, wirings, local pre- and post-processing, shared randomness) satisfies P. Record each candidate's closure model at CK-3.
- **R4. D-IMP misfires on soundness proofs (PT-1, §3.2(b)).** T2 and S_Γ cells must, by their nature, show that quantum behaviours satisfy P. For IC that proof uses quantum mutual information, that is, von Neumann entropy, which is on the K list. Rerunning D-IMP over "the exact chain … including hypotheses of every E-PUB theorem" would therefore flag every candidate that reaches T2 or S. State that K items may appear on the Q side of T2 and S proofs, where they define the quantum behaviour being tested. Clause (b) fires only when a K item enters P's statement, formalization or motivation, or a premise used to bound P_Γ in T0, T1 or X cells.
- **R5. Headline rule 2, IMPORT-ONLY, is vacuous and inconsistent with the ladder.**
  - A flagged candidate takes FLAGGED-IMPORT by first match, so it never "reaches" label 2.
  - If no candidate reaches label 2 at all, "every candidate that reaches … is flagged" is vacuously true, so IMPORT-ONLY pre-empts NO-SELECTION-IN-BOUND.

  Restate it as: at least one candidate's cells meet the conditions of M3 rule 2 or M4 rule 2 or 3, and every such candidate is FLAGGED-IMPORT.
- **R6. A Γ1-only equality must not produce the Q-SELECTED headline.** ML's CHSH correlators are exactly quantum. Q̃ and Q have the same CHSH correlators, so K-AQ cannot separate them in Γ1. So EQ-Γ1 for ML is foreseeable, and it would currently produce Q-SELECTED-CONDITIONAL{ML; Γ1}, above TB-SELECTED. Do one of the following:
  - require EQ in at least one full-probability scenario (Γ2 to Γ4) for headline rule 3, and send Γ1-only equality to PARTIAL;
  - or give it a distinct correlator-level name.
- **R7. Preregister the empirical rejection rule** (§4.1 rule 3, also used by M4 EXCL-ONLY). Fix now:
  - which reported statistic is compared;
  - the criterion, for example P's maximum lying below the reported value by more than k reported standard errors, with k stated, or the source's own reported p-value against P's bound;
  - what happens when the reported uncertainty does not decide.

  Without this, REJECTED-EMPIRICAL is a judgement made after the outcome is known (§A.29: "preregister the decision rule").
- **R8. Update stale sibling standings** (PLAN §8; EVIDENCE §5 and §6).
  - AOP-INTERFACE-2 r1 was accepted at `2b19aad1`. The plan's "report unaccepted" and "under review" are stale.
  - COMPLEX-PHYS has executed. `dde8b336` is its full-report commit, not a plan, and the report was accepted with nits at `b5cd7e72`, verdict SELECTED-MODULO. PK-LOC is scored PARTIAL there, and CX-COMP's Q4 is OPEN relative to (viii). COMP-LT's reused dossier should cite that accepted standing.
  - BRIDGE-2 is executing: CK-2b(ii) is at `d46c3bf0`, with L10 at U and L19 at U, IQ in its routes. It is no longer "not executed".
  - Rerun the item 8 trace on these rows.
- **R9. Scope §4.6 bullet 1 and say where reconstructions go.** "No principle in the literature bound is known to give equality with Q" is true only of the device-independent principles listed. Theory-level reconstructions do yield QT, and hence the quantum set, under their axioms. One example is Masanes–Müller, which BRIDGE-2 already uses as E-PUB in R-MM. State that such reconstructions do this, that their evaluation belongs to BRIDGE-2 under §7 "No duplication", and that BELL-PHYS takes BRIDGE-2's L19 result through §8. The owner's "full quantum correlation set" aim should not read as unaddressed.

**Nits**
- **N1.** In §7 and EVIDENCE §3 and §6, cite #1169 c.7044998279 as the restriction, and say it does not bear on this unit. Alternatively, drop the bullet.
- **N2.** In the §3.3 Q4 column, every row should name its class, as §3.1 requires. Give NOT-SUPPLIED{OI_bare} (by K-OIPR) to every candidate that excludes PR: ML, NTCC, NANLC and IC-ENT, not only IC. Note that bipartite LO equals NS, so PR satisfies LO in Γ2.
- **N3.** OBS-BHK's "motivation" cell quotes the source's result, the bound itself, which guarantees an I-1 failure. Put the physical motivation (causal locality) there, and treat the quote under I-6.
- **N4.** Add known-answer PR controls for each candidate, not only IC: van Dam for NTCC, LPSW perfect nonlocal computation for NANLC, PR ∉ Q^1 for ML.
- **N5.** K-ISO states "iff". Name a witness for each direction: the Pawłowski protocol for violation; quantum realization plus "quantum satisfies IC" for the converse.
- **N6.** M4 ladder: add a label for "S fails and P_Γ ⊄ Q, both by witness" (incomparable). As written, that decided case falls to OPEN.
- **N7.** K-MULTI and §4.2 should forbid only EQ in Γ∞ for bipartite candidates, and still allow FLAGGED-IMPORT and EXCL-ONLY.
- **N8.** SOUND-SURPLUS: the surplus is a candidate prediction of P. It is an OI prediction only where Q4 places P in a named OI_C (Code Review Rules, ambient versus native).
- **N9.** In §6, quote the #914 circularity flags: O-BELL "must not assume: K2 as H-Bell"; O-K2 "PSD/max cone by definition". Consider adding "PSD/maximal cone taken by definition" to D-IMP's K list.
- **N10.** Name the measurement-dependent OI class (Main:428, option (b), "recorded, not adopted") as out of scope or as a class.
- **N11.** Reporting cl Q and Q^c separately in every scenario may be more than §A.41 needs. Check at CK-3 whether they provably coincide in the two-setting, two-outcome scenarios (Γ1, Γ2, Γ4; a Jordan's-lemma route). If they do, report the split only in Γ3 and Γ∞.
- **N12.** EVIDENCE §1 classifies the `Edep` row as "exact finite computation". It is a hard-coded float correlator table, so it is a restatement, not a control.
- **N13.** OQ-7 is stale: the branch and PR #1689 already exist.
- **N14.** Ledger (xvi) is composition in time (φ^t then φ^s gives φ^(t+s)), not composition of subsystems. COMP-DYN's motivation should not read it as subsystem composition.
- **N15 (optional, OQ-8).** Two candidates could be considered, or their exclusion recorded:
  - relativistic independence (Carmi–Cohen, Sci. Adv. 2019);
  - no-hypersignaling (Dall'Arno et al., PRL 119, 020401, 2017).

  I have not checked either citation against its source.

***

## 2. Delta check: plan rev1 at `7cf49f5a`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 18:52 UTC.

**BELL-PHYS plan rev1: delta check (rev0 `96d32947` → rev1 `7cf49f5a`)**

**Verdict: REVISE.** R1–R9 and N1–N15 are all applied as I asked, and nothing outside them changed in substance. The owner's three-question ladder (§1.7) is sound and carries a valid witness. But the new partial-exclusion headline, EXCLUSION-PROGRESS (§1.8 and §4.4 rule 5), can inflate a result. Together with the §4.7 data rule, it would report a classical-strength principle as progress. The fix is three small changes, D1–D3. After that, a delta check on §1.8, §4.4, §4.7, §5 and the productivity test is enough.

**What I checked**
- `git diff 96d32947 7cf49f5a`: only PLAN.md and EVIDENCE.md in the unit directory change, in one commit.
- I re-ran the 16-state K-OIPR instance in a fresh temp directory (`python3 -I`, standard library, exact Fractions). φ and all four interventions are bijections of {0,1}^4. For every (x, y), the outcome law is 1/2 on q ⊕ r = xy, with uniform marginals.
- I fetched #914 c.7287619844 and c.7287788745 (owner, accepting AOP-INTERFACE-2 at `2b19aad1` and COMPLEX-PHYS at `b5cd7e72`). The quotes match.
- I read the arXiv abstracts of 1806.03607 (Carmi–Cohen) and 1609.09237 (no-hypersignaling). The quotes match, including "cannot be found in space-like correlations alone".
- The candidate count is 14 (OQ-7). No stale "OI_bare" remains. OQ references are consistent after the renumbering.

**1. R1–R9 and N1–N15**
- **R1: addressed.**
  - OI_resp is defined as a class of constructed realizations, "not a native experiment".
  - K-OIPR carries the exact bijective instance, with a paper-layer fallback at Main:492.
  - A separate sentence excludes native experiments and the SM/GR graphs.
  - EVIDENCE §2 now says X1 is a card-table function, not itself shown to be an OI realization.
- **R2: addressed.** The PR box is now defined correctly.
- **R3: addressed.** §1.6 defines "satisfies P" by closure under the source's resource model R_P, recorded at CK-3, with PT-7.
- **R4: addressed.** §3.2(b) now fires only for K items that bound P_Γ (in T0, T1 or X cells) or that enter an OI-placing Q4 or M5 cell. A quantum benchmark on the T2 or S side does not fire it. The K-TSI quantum-side proof is a new clean control that must stay silent. PT-1 is aligned.
- **R5: addressed.** IMPORT-ONLY now requires at least one qualifying candidate.
- **R6: addressed.** Γ1-only equality is EQ-CORR, reported under rung II. Headline rule 3 requires EQ in Γ2, Γ3 or Γ4.
- **R7: addressed in form.** k = 5 is fixed before CK-1 and is the owner's to change (OQ-8). The data are recorded at CK-2, before any maximum S_P is computed. A 5σ threshold suits a one-sided rejection, and EMPIRICAL-UNDECIDED never rejects. The data-selection gap is D2.
- **R8: addressed.** Standings are current: AOP-INTERFACE-2 accepted and INCOMPLETE-free labels as recorded; COMPLEX-PHYS accepted, SELECTED-MODULO; BRIDGE-2 executing at `d46c3bf0`. The COMPLEX-PHYS reuse is correctly classified as support off `main`, with PROVISIONAL-ON-INPUTS.
- **R9: addressed.** §4.6 is scoped to device-independent principles. Reconstructions are routed to BRIDGE-2's L19, which is printed beside the headline and used as no cell's premise.
- **N1–N15: all applied.** ACC-RI (Carmi–Cohen) is added with its D-IMP risk flagged. No-hypersignaling is excluded as time-like and passed to BRIDGE-2.

**2. Owner emphases**
- **§1.7, the question ladder: well defined.** Each rung has its own objective and its own report line. The "rung II does not answer rung III" claim has a correct witness: ML = Q^1 (and Q̃) have quantum Γ1 correlators, so T1 and T2 hold, while Q ⊊ Q̃ ⊆ Q^1 in Γ2, so X_Γ2 fails.
- **§1.8, EXCLUSION-PROGRESS: not yet inflation-proof.** See D1–D3.

**3. Other substantive changes.** None beyond the items above, the owner emphases and the renumbering of the open owner questions (OQ-7 is now the candidate list, OQ-8 the threshold).

**Required changes**
- **D1. Gate progress on soundness.** As written, headline rule 5 counts EXCL-ONLY unconditionally, and PR-EXCLUDED-ONLY whether or not T2 holds. §1.8 counts only *sound* exclusions as positive, but the headline does not check soundness.
  - Concrete inflation case: a candidate whose formalization gives P_Γ = L. It gets X (L ⊆ Q) and fails S, so it is labelled EXCL-ONLY and headlined EXCLUSION-PROGRESS: "every superquantum behaviour excluded". That is a classical principle reported as progress.
  - Fix: an exclusion counts toward rule 5 only if one of these holds:
    - (i) it is sound at its rung: T2 at rung II, or S_Γ at rung III;
    - (ii) it is unsound but has TL (CHSH > 2 admitted) and is NOT-REJECTED under §4.7.

    Every other exclusion (unsound EXCL-ONLY, INCOMPARABLE, TB-TOO-STRONG, PR-EXCLUDED-ONLY with T2 failing) is printed as an exclusion result with its §4.7 status, not as progress.
  - Rule 6 also needs fixing. Under §1.8's definition, TB-TOO-STRONG is itself a partial exclusion, because T1 implies T0. So rule 6's "none gives a partial exclusion" can never fire alongside it. Restate rule 6 in terms of qualifying exclusions as defined above.
- **D2. Fix the §4.7 data rule now, and give it a known-answer control.**
  - The selection of "Hensen and at most two others" is left to the executor at CK-2. With Hensen alone (S = 2.42 ± 0.20), the 5σ cut is S_obs − 5σ = 1.42. Even S_P = 2 (locality) is then EMPIRICAL-UNDECIDED, so the rule cannot reject anything.
  - Fix the selection rule now, for example: the loophole-free CHSH tests with the smallest reported σ within the bound.
  - Add a control K-EMP: on the recorded data, S_P = 2 must come out REJECTED-EMPIRICAL. If it does not, the empirical rule is non-discriminating, and every TB-TOO-STRONG, EXCL-ONLY and INCOMPARABLE cell prints EMPIRICAL-UNDECIDED without counting as progress.
- **D3. Productivity-test inflation.** "A sound partial exclusion or EXCL-ONLY … is classified at least POSITIVE" makes literature-known exclusions automatically POSITIVE. Examples: IC excludes PR; ML gives EQ-CORR. This contradicts the next sentence, which classifies a mere restatement of EVIDENCE §4 as CONFIRMING.
  - Fix: an exclusion already in EVIDENCE §4 is CONFIRMING unless the unit adds a Q4 or M5 fact or a new scenario.
  - Print headline rule 5 with a "literature-known" flag where that applies.

**Nits**
- **E1.** In §1.7, say that the Γ2 witness carries over to Γ3 and Γ4 by embedding the bipartite scenario, which justifies "in any full-probability scenario".
- **E2.** Restricting §4.7 to loophole-free tests is defensible, but the plan should say why. A higher-precision test near Tsirelson that is not loophole-free could be named with its loophole status. One example is Poh et al., PRL 115, 180408 (2015); I have not verified that citation.
- **E3.** ACC-RI: Carmi–Cohen's generalized uncertainty relations come from positivity of a moment matrix. At CK-3, check D-IMP (b) against the "PSD cone taken by definition" entry the plan now has on its K list.

***

## 3. Delta check: plan rev1.1 at `d6fcbf84`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 19:05 UTC.

**Overall: ACCEPT-WITH-NITS.** D1–D3 and E1–E3 are fully addressed, and the owner's conditions are quoted and applied faithfully. One owner-facing recommendation remains: narrow §1.8 (ii), the observed-only form of C-PRES (item 3). No other change is needed for freeze, apart from optional nit N1.

**Object:** BELL-PHYS plan rev 1.1 at `d6fcbf84`, compared with rev 1 at `7cf49f5a` using `git diff 7cf49f5a d6fcbf84`. One commit changes PLAN.md (+44/−20) and EVIDENCE.md (+12/−4). Read-only; I made no writes.

**What I checked**
- **The owner record.** I fetched #914 c.7288634897 (`amaybaum`, 2026-11-30T18:57:55Z). The BELL-PHYS sentence quoted in PLAN §1.8 and EVIDENCE §3 is verbatim.
- **The Bell-test sources.** I read the arXiv abstracts: 1611.04604 (Rosenfeld et al., "S=2.221±0.…"; my extract was cut off after "0.") and 1506.01865 (Poh et al., "2.82759+-0.…"). Both values match what the plan quotes as far as I could read them.
- **K-EMP arithmetic.** 2.221 − 5 × 0.033 = 2.056 > 2, so S_P = 2 is REJECTED-EMPIRICAL. K-EMP passes as stated. For Hensen alone, 2.42 − 5 × 0.20 = 1.42, as stated.
- **Hygiene scan.** No `---` or `***` rule lines, and no local paths (`[local path redacted]`, `[local path redacted]`, [local path redacted]). The only all-caps tokens are label identifiers. None of the history or reader-instruction phrases appear.

**1. D1–D3 and E1–E3: CONFIRM**
- **D1: CONFIRM.** §1.8 requires both C-EXCL and C-PRES before anything counts as progress, with C-PRES in form (i), sound at its rung (T2, or S_Γ), or form (ii). §4.1 rule 4 and §4.2 rules 4–6 defer to §1.8. Headline rule 5 now lists only EQ-CORR and qualifying exclusions. Rule 6 is restated so it can fire alongside non-qualifying exclusions. The P_Γ = L example is handled: it fails S_Γ and TL, so it does not qualify.
- **D2: CONFIRM.** The selection rule is fixed now: loophole-free CHSH tests reporting S_obs ± σ, smallest σ first, up to three. K-EMP is a genuine discrimination control with a stated failure effect. The reason for requiring loophole-free tests is stated, and Poh et al. is supplementary only.
- **D3: CONFIRM.** An exclusion already in EVIDENCE §4 is CONFIRMING unless the unit adds a Q4 or M5 fact or a new scenario. Headline rule 5 carries a "literature-known" flag.
- **E1: CONFIRM.** The embedding into Γ3 and Γ4 is stated, and its preservation of membership in Q, Q̃ and Q^1 is checked at CK-3.
- **E2: CONFIRM.**
- **E3: CONFIRM.**

**2. The owner's three conditions: CONFIRM**
- C-PRES, C-EXCL and C-SEL are each recorded separately for every exclusion result, as the owner's sentence asks.
- C-SEL is defined only as EQ-Γ in a full-probability scenario. It is reported on the rung III line, and is never inferred from C-EXCL. EQ-CORR goes under rung II, not under C-SEL.
- The "second question does not answer the third" statement (§1.7) is unchanged. Its witness is ML and Q̃: they have quantum Γ1 correlators but strictly contain Q in Γ2. The new embedding sentence extends that witness to Γ3 and Γ4.
- REJECTED-EMPIRICAL never qualifies, which matches the owner's first sentence.

**3. The observed-only form of C-PRES, §1.8 (ii): recommendation NARROW (the owner decides)**
- Form (ii) is the form I proposed in D1. It is a defensible reading of "the relevant quantum correlations", because the owner's first sentence targets *observed* quantum correlations.
- **It still loosens the gate in two ways:**
  - **The supplementary record is ignored.** NOT-REJECTED is decided against the decisive tests only, which means S_P ≥ 2.42 in practice. A principle with S_P between 2.42 and 2.8276 therefore qualifies as progress. Yet it excludes a CHSH value that Poh et al. observed and that the plan itself records. Supplementary records "never decide a label", so this exclusion of an observed value is invisible to the progress gate. That sits badly with "excluding observed quantum correlations is not a successful explanation".
  - **Only CHSH is checked.** For rung III cells, "observed" is judged by CHSH alone. Here the plan is safe: an excluded quantum behaviour not visible in the reported statistic gives EMPIRICAL-UNDECIDED, which does not qualify.
- **Recommended text (REVISE, owner's call).**
  - old: "(ii) it is unsound, P admits CHSH > 2 (TL holds), and §4.7 prints NOT-REJECTED for it (C-PRES observed-only form). Such a cell is printed with the flag "observed-only", since it excludes quantum behaviours not yet tested."
  - new: "(ii) it is unsound, P admits CHSH > 2 (TL holds), §4.7 prints NOT-REJECTED for it, and S_P is at least every CHSH value in the supplementary records of §4.7 (C-PRES observed-only form). Such a cell is printed with the flag "observed-only", since it excludes quantum behaviours not yet tested, and is reported on its own line under headline rule 5, after the qualifying exclusions in form (i)."
- **Alternatives:**
  - keep (ii) as written, flagged — this is the loosest option;
  - delete (ii), so that only sound exclusions count — this is the strictest option, and it matches the literal reading of "preserving" as soundness.
- I recommend narrowing. The new clause applies only to qualification as progress, not to REJECTED-EMPIRICAL, so the loophole rationale in §4.7 stays intact.

**4. Scope of changes: CONFIRM**
- Every hunk maps to D1–D3, E1–E3 or the owner's conditions. Nothing else changed in substance.
- Labels and ranking are generated from measured cells. The only plan-time numbers are known answers of controls (K-EMP) and quoted data, not expected outcomes.

**5. Hygiene: CONFIRM**
- The §A.32 and §A.33 register rules bind `papers/` and do not strictly apply to this record. Even so, the added text is in neutral register.
- There are no local paths and no bare `---` lines.

**Nits (optional)**
- **N1.** "within the literature bound" in §4.7 leaves open which loophole-free tests the executor searches for. Name the candidates to be checked at CK-2, for example Storz et al., Nature 2023 (superconducting circuits). I have not verified that citation or its σ. If its σ is smaller, it would rank first. That would not change K-EMP's pass, but it fixes the search scope.
- **N2.** E3's dossier text says "since the review reports moment-matrix positivity in the source". At CK-3, state it as a reading of the source, not as something reported by the review.

***

## 4. Diff check: plan rev1.2 at `41ed374a`. Verdict: ACCEPT, conditional on F1 and F2

Delivered to the coordinating session at 2026-11-30 19:12 UTC.

**BELL-PHYS plan rev 1.2 diff check (`d6fcbf84` → `41ed374a`, one commit, PLAN.md and EVIDENCE.md only). Owner record #1060 c.7288953103 fetched and compared.**

| # | Item | Verdict |
|---|---|---|
| 1 | Narrowing text in §1.8 (ii) | CONFIRM: applied verbatim |
| 2 | Three-level table | Quote CONFIRMED verbatim (all three rows, the "second outcome…" sentence and the option (a) sentence). Mapping to plan conditions: REVISE, two cells (fixes F1, F2 below) |
| 3 | Headline rule 5, level 2 printed separately | CONFIRM: level 2 has its own line with the owner's wording and the "not proof of physical correctness" sentence; a "level 2 only" form exists; §1.8 says level 2 is never reported as level 1 or level 3. EQ-CORR's level is not stated (fix F1) |
| 4 | Nits N1 and N2 | CONFIRM: Storz, Giustina and Shalm are listed as CK-2 candidates and no value is asserted; ACC-RI is reworded as a reading of the source |
| 5 | Other changes | CONFIRM: none beyond the writer's map (revision lines, EVIDENCE quotes, trace rows) |

**F1. Level 1 is mapped more loosely than the owner wrote.** The owner's level 1 is "Preserves the full quantum correlation set". The plan maps it to form (i), "sound at its rung", and at rung II form (i) means only T2, which preserves the Tsirelson box, not the full set. A rung II result with T2 but S_Γ2 failing would then print as "sound partial explanation". EQ-CORR under rule 5 also has no stated level. Exact fix:
- In the §1.8 table, level 1 "Plan conditions" cell:
  - old: `level 1: C-EXCL with C-PRES full form, (i)`
  - new: `level 1: C-EXCL with S_Γ holding in the same scenario (form (i) at rung III; at rung II, T2 together with S_Γ2). A rung II result with T2 but without S_Γ2, and EQ-CORR, are printed as rung II progress ("Tsirelson bound preserved" or "quantum correlators preserved"), not as level 1`

**F2. Level 3 is mapped more broadly than the owner wrote.** The owner's level 3 is "Selects exactly the full quantum correlation set". C-SEL is EQ-Γ in *any one* full-probability scenario, and the plan's own §1.4 defines the full-set selection as equality in Γ∞. Exact fix:
- In the §1.8 table, level 3 "Plan conditions" cell:
  - old: `level 3: C-SEL`
  - new: `level 3: C-SEL, printed with its scenario list (§1.4); the owner's wording "full quantum correlation set" without a scenario list only for EQ-Γ∞`

**Overall: ACCEPT, conditional on F1 and F2.** Both are single-cell edits, and nothing else is needed for freeze. Neither fix changes the owner's quoted text, only the plan's mapping column. A re-check needs only those two cells.

***

## 5. Result review: REPORT (CK-7) at `7dfad726`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 19:58 UTC.

**BELL-PHYS result review: executed unit at `7dfad726` against plan rev 1.2 at `55e3593f`. Read-only.**

**Overall: REVISE.** The computations, controls, labels and headline are correct. Four edits to REPORT.md are required (R1–R4 below), all in wording, scope and one citation. No label changes.
- F-M5-1 is correctly computed, but it is overstated. It calls the failing premise "hidden" or "implicit", yet the source states it explicitly in property (2).
- F-M5-1's consequence for OI_C, and AW-BP-4, read as a general negative for any sector under Main's option (a). That is not supported.
- The answer to the owner's main question is phrased as a negative over all OI classes, including the unspecified OI_C, which is OPEN.
- The BRIDGE-2 citation should name the accepted commit.

**What I checked**
- **Script re-runs.** Each script ran with `python3 -I -B` in a fresh temporary directory, exit 0, and its output matched the committed `.out` byte for byte. SHA-256 prefixes, re-run and committed identical:

  | Script | Digest |
  |---|---|
  | `ck2_controls` | `67cf6e90d672135b` |
  | `ck3_checks` | `0d1c673f2b927675` |
  | `ck4_checks` | `26268b13ff15e616` |
  | `ck6_checks` | `5bc433ef6fcc986b` |

- **REPORT.md** sha256 is `7d94ac897a58998ebd2b8512c562cb8cfd7aa7786906069f3c2d3ccfc2bcbb4a`, which matches.
- **Plan freeze.** `41ed374a..55e3593f` applies F1 and F2 verbatim, and changes nothing else.
- **Scope of the execution.** Nothing outside the unit directory changed: no change to `papers/`, `book/`, `h-bell/` or AGENTS.md.
- **Storz et al. 2023** (Nature 617, 265): the journal page reads "average S value of 2.0747 ± 0.0033". This matches CK-2.
- **Pawłowski et al. 2009** (arXiv:0905.2292v3, text): property (2) reads "Acting on one of the parts locally by any state transformation allowed in the theory". The proof takes B as "Bob's quantum system", uses "I(a : B) = 0 … (expressing the no-signaling condition)", and says Bob's guess "is obtained at the end from b, x and B. Hence, the data processing inequality …".
- **NPA 2008** (abstract): "an infinite hierarchy of conditions necessarily satisfied by any set of quantum correlations".
- **Owner records.** #914 c.7289698432 accepts BRIDGE-2 at `2a50676d060208ee7cb90ab9744c3c41f604d297`. The compare `2a50676d...7a7cb314` adds only `PRESERVATION.md` and `REVIEWS.md`. The quoted L19 strings are present in CK-4.md at `2a50676d`.
- **SEL-DISC-1** on `main` (ASSESSMENT.md:13) contains the quoted caveat.

| # | Item | Verdict |
|---|---|---|
| 1 | Controls before labels | **CONFIRM.** All 14 CK-2 checks pass, and none is vacuous: K-EMP discriminates on the recorded data (Storz cut 2.0582 and Rosenfeld cut 2.056 both exceed 2), and K-OIPR's bijections and PR law are re-checked. The empirical table was fixed at CK-2 (`9473409e`), before any S_P was computed at CK-4. The Storz value is confirmed. Nit N1: CK-2 says "15 lines"; the output has 14. |
| 2 | CK-3 dossiers | **CONFIRM.** The three import flags are correct. OBS-BHK-Q's T1 premise uses a Hilbert space and requires (AB)_xy = A_x ⊗ B_y. ACC-UNC-Q's bounding premise is the qubit ζ. ACC-RI postulates Λ ⪰ 0, a K-list item, and its NPA-level remark supports the flag. ACC-NANLC is ineligible at Q3 ABSENT-AT-BOUND; this is defensible and consistent with taking the lower score. The PARTIAL scores are justified, each with its §A.31 note. DV-4 and AW-BP-3 are handled correctly: the five missed records are recorded, used as comparisons only, and the frozen EVIDENCE is not edited. The plan-time trace I reviewed missed them too. DV-5 is acceptable: both formalizations were fixed before evaluation, and the favourable one reaches only OPEN. |
| 3 | CK-4 labels | **CONFIRM.** IC's T1 is correct within R_IC. Depolarization by shared randomness and local relabelling sends every no-signalling box to the isotropic box with the same S. This is exact on samples and extends by the rank-9 span with PR included: a valid linearity argument. K-ISO then excludes E > 1/√2, through a box in the closure, as §1.6 defines. IC-ENT's labels follow through the source's map. REP-ML's T1 is Navascués–Wunderlich's 2√2 and TLM statement, quoted. The NO-BOUND cells are correct: LO equals NS for two parties; boxworld satisfies Barrett's Assumption 5; REP-WIR is a closure property; UNC-G constrains nothing without ζ. REP-NTCC's open interval 1/√2 < E ≤ √6/3 is correct. COMP-DYN, ACC-CAP and BHK-S are correctly OPEN. |
| 4 | CK-5 | **CONFIRM, with nit N2.** Keeping cl Q and Q^c separate is justified: the coincidence was not confirmed within the bound. The SOUND-ONLY, SOUND-SURPLUS and EQ-CORR cells match their sources. IC's closedness argument for Γ3 is valid: each finite protocol is continuous in the box. K-AQ is applied correctly: no full-probability X cell holds, and REP-ML's X_Γ2 fails through K-AQ's witness. The level-1 entries meet frozen §1.8 with F1, since each has C-EXCL and S_Γ in the same scenario. N2: REP-ML's Q^c soundness cell says "read as the standard necessity statement; its text is checked at need". Record it as E-PUB at abstract level, quoting the NPA 2008 abstract above, since level 1 for Q^c rests on it. |
| 5 | CK-6 | **REVISE (the REPORT carries the fixes).** The reduction labels per class are correct: DERIVABLE only vacuously for OI_screen, NECESSARY-RELATIVE for OI_resp, OPEN for OI_C. M5-1 to M5-6 are correct, and the mutation control discriminates. F-M5-2 is correct as CONFIRMING with a constraint. Two problems with F-M5-1, both fixed in R2 and R3: (a) Premise. The premise that fails is not "left implicit". Property (2) states locality explicitly ("Acting on one of the parts locally"), and the proof's I(a : B) = 0 uses B as Bob's system. What OI_resp shows is that Bob's processing is not a local map on his system, which is Main:420's option (a). (b) Scope. "Option (a) gives that locality up by construction", and AW-BP-4's "every information-theoretic route", read as negatives for any OI_C. That does not follow. Ontic parameter dependence leaves open whether IC holds, or IC-ENT holds with locality, at the level of accessible records. A known example is de Broglie–Bohm theory: it has ontic parameter dependence, yet its operational statistics are quantum and so satisfy IC. |
| 6 | REPORT | The headline is **CONFIRMED**: first match is rule 4, stated as a result about principles, flagged literature-known, with OI supply printed beside it. The three separations and the three levels are reported separately, and level 2 and level 3 are none. The answer to the owner's main question is **REVISE (R1)**: as phrased it is an unscoped negative. Productivity: F-M5-1 is **not strictly stronger** than what `main` already holds (SEL-DISC-1's caveat plus Main:420's "the composite realizing the no-signaling PR law explicitly carries the joint history in each wing"), and the locality it names is explicit in the source. The fixed test is not met, so F-M5-1 is **CONFIRMING** and the unit is CONFIRMING throughout (R2). The BRIDGE-2 citation should name the accepted commit (R4). |
| 7 | Trace, premises, hygiene | **CONFIRM**, except the BRIDGE-2 row (R4). The COMPLEX-PHYS gap is handled correctly: no label rests on it. No premise is adopted. There are no bare `---` lines and no local paths, and the checkpoint scripts read no files. |

**Required edits to REPORT.md (old → new)**

**R1 (§2, line 47).**
- old: `**No, not for any OI class in which correlations exceed the classical bound.**`
- new: `**Not for any OI class specified on `main`: OI_resp excludes all three exactly, and OI_screen supplies them only vacuously, since it realizes no CHSH value above 2. For an independently specified sector OI_C the question is OPEN.**`

**R1b (§2, line 57).**
- old: `  - Main:420's adopted Bell branch, option (a), "one wing's response depends on the remote setting", gives that locality up by construction.`
- new: `  - Main:420's adopted Bell branch, option (a), "one wing's response depends on the remote setting", gives that locality up at the substratum level. Whether an OI_C satisfies IC, or IC-ENT with local processing, at the level of its accessible records is not decided here; ontic parameter dependence does not by itself exclude it (de Broglie–Bohm theory has ontic parameter dependence and quantum operational statistics).`

**R2 (§5). Replace the whole F-M5-1 bullet, from `- **F-M5-1:** the fixed test is met by the letter.` through `If it is not, the test is not met and the unit is CONFIRMING throughout.`, with:**

`- **F-M5-1: CONFIRMING** (result review decision). It is not strictly stronger than what `main` records. The locality it names is explicit in the source: property (2), "Acting on one of the parts locally by any state transformation allowed in the theory", and the proof's "I(a : B) = 0 … (expressing the no-signaling condition)" with B Bob's system. Its failure in OI_resp is Main:420's option (a) ("the composite realizing the no-signaling PR law explicitly carries the joint history in each wing"), as SEL-DISC-1's caveat records. The fixed test is not met, and the unit is CONFIRMING throughout.`

**R3 (§6, F-M5-1 line 140 and AW-BP-4 line 145).**
- old: `The missing premise is ENT-0: locality of the information-bearing party's processing, which is ontic parameter independence. A mutation that makes the update local removes the violation. Scope: OI_resp, not every OI sector.`
- new: `The premise that fails is the locality of the information-bearing party's processing, which the source states in its property (2) and its no-signalling step; read at the substratum level it is ontic parameter independence, named ENT-0 here. A mutation that makes the update local removes the violation. Scope: OI_resp at the substratum level; an OI_C in which IC or IC-ENT holds for accessible records is not excluded.`
- old: `- **AW-BP-4.** ENT-0 (F-M5-1) is a hidden premise of every information-theoretic route from OI to the Tsirelson bound under Main's option (a).`
- new: `- **AW-BP-4.** An information-theoretic route from OI to the Tsirelson bound must state at which level, substratum or accessible records, the parties' processing is local; at the substratum level Main's option (a) denies it (F-M5-1).`

**R4 (BRIDGE-2 citation, lines 41 and 178).**
- Line 41:
  - old: `At BRIDGE-2's checkpoint CK-4 (head `7a7cb3141a9b2d143cda7b73d12ba3eb37394f1a`, PR #1681, not on `main`),`
  - new: `In BRIDGE-2 as accepted at `2a50676d060208ee7cb90ab9744c3c41f604d297` (#914 c.7289698432; its CK-4.md; PR #1681, not on `main`; the later head `7a7cb314` adds only landing records),`
- Line 178:
  - old: `| BRIDGE-2 plan `84b763b9`; its CK-4 head `7a7cb314` (not on `main`) |`
  - new: `| BRIDGE-2 plan `84b763b9`; its accepted result at `2a50676d` (#914 c.7289698432; not on `main`) |`

**Nits**
- **N1.** CK-2 §2: "15 lines" should read "14 lines".
- **N2.** CK-5, REP-ML Q^c soundness cell: record the layer as E-PUB at abstract level (NPA 2008: "necessarily satisfied by any set of quantum correlations"), instead of "checked at need".
- **N3.** In the headline's OI supply, "OI_screen: DERIVABLE" is an M5 label, while PLAN §4.4 asks for Q4. Add "(M5 label; Q4 for OI_screen is not evaluated)", or give the Q4.
- **N4.** CK-6 §1 and §4 carry the same "leaves implicit" and "hidden premise" wording as R2 and R3. Either correct it in place, or add a one-line pointer in the REPORT saying its F-M5-1 wording governs.

After R1–R4, a delta check of those lines alone is enough.

***

## 6. Delta check: REPORT corrections at `1055d6e5`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 20:00 UTC.

**Delta check of BELL-PHYS REPORT.md, `7dfad726` → `1055d6e5`**

**Overall verdict: ACCEPT-WITH-NITS.** Every edit I asked for is applied verbatim. Three lines I should have included in R1b and R3 still carry the old scope: the "ENT-0 for any route / by construction" reading. They need the one-line fixes below. No label, headline or level changes, and no further review is needed after these edits.

Read-only. Only REPORT.md changed. c922a8f4 has the same tree as `7dfad726` (`git diff --stat` is empty), and 1055d6e5's commit message discloses it.

| Edit | Verdict |
|---|---|
| R1 (§2, the answer to the owner's question) | CONFIRM, verbatim |
| R1b (§2, the option (a) bullet) | CONFIRM, verbatim |
| R2 (§5, F-M5-1 CONFIRMING) | CONFIRM, verbatim |
| R3 (§6, F-M5-1 scope) | CONFIRM, verbatim |
| R3 (§6, AW-BP-4) | CONFIRM, verbatim |
| R4 (BRIDGE-2 citation in the headline) | CONFIRM, verbatim |
| R4 (BRIDGE-2 row in the §9 trace table) | CONFIRM, verbatim |
| N3 (OI_screen marked as an M5 label) | CONFIRM, verbatim |
| §11 (corrections record; N1, N2 and N4 by pointer) | CONFIRM. It is accurate, it leaves the checkpoints unchanged, and it says the report governs where they differ. |
| Residual 1: line 56 (§2) | FIX. Its old ENT-0 scope contradicts R1b and R3. |
| Residual 2: line 183 (§10) | FIX. Its old ENT-0 scope contradicts R1b and R3. |
| Residual 3: line 37 (headline OI supply) | NIT. Optional fix. |

**Exact fixes**

1. **Line 56.**
   - old: `  - It must also state that the information-bearing party's processing is local (ENT-0, AW-BP-4).`
   - new: `  - It must also state at which level, substratum or accessible records, the information-bearing party's processing is local (AW-BP-4).`
2. **Line 183.**
   - old: `F-M5-1 adds a named premise (ENT-0) to any future OI route.`
   - new: `AW-BP-4 asks any future OI route to state at which level, substratum or accessible records, the parties' processing is local.`
3. **Line 37 (nit).**
   - old: `with AW-BP-1 and ENT-0 for IC and IC-ENT.`
   - new: `with AW-BP-1 and AW-BP-4 for IC and IC-ENT.`
