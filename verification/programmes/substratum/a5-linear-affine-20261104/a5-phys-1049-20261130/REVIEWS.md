# Independent reviews of A5-PHYS

The full texts of the independent non-author model reviews of this unit, in the order delivered, as each reviewer returned it to the coordinating session. A review is evidence of model review, not independent mathematical verification (§A.46 item 8).

**Redactions (§A.42 item 4).** 3 local path references, each marked inline as "[local path redacted]".

**Normalizations.** 41 headings inside the reviews are demoted by two levels. No other character of a delivered text is changed.

***

## 1. Plan review: plan r0 at `fe6008b2`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 14:20 UTC.

#### Verdict: REVISE

A5-PHYS plan r0 at `fe6008b2`. Files: `verification/programmes/substratum/a5-linear-affine-20261104/a5-phys-1049-20261130/{PLAN.md,EVIDENCE.md}`. I did the review read-only: git show/grep at base `c5f36e50`, plus `gh api` GETs of #1049 c.7280804235, #914 c.7280802292 and #914 c.7278145390. I also ran one small conjugacy check in my [local path redacted] (described under R1). Nothing in the repo was touched.

The plan has real strengths:
- The O-rule, O-law and O-lift objects are kept apart.
- PM8 is correctly limited.
- Off-main rows I-21 to I-23 are correctly treated as gaps.
- Literature is flagged as cited from memory, and the citations I checked are bibliographically correct.
- The skepticism pass and the robustness clause are sound in intent.

Four design defects, though, decide what the unit can conclude: R1 (relabelling is defined at the wrong level), R3 (H-NR is misidentified), R4 (outcome 2 is unreachable by construction) and R5 (I-6 and T1 are misclassified).

#### Required changes and acceptance criteria

**R1. The relabelling ladder and K6 act at the wrong level (defect).**
- The ladder defines `AFF_*` and `LIN_*`, and K6 builds its countercontrol, by conjugating `F` alone. K6 says `σ∘L∘σ⁻¹` is "the same dynamics in other labels".
- That is false for O-rule. The second-order step `x(t+1)=F(x(t))−x(t−1)` subtracts in V's group, so putting `σLσ⁻¹` in place of `F` gives a dynamics that is generally not conjugate to the original.
- My check: ring N=4, `L = x_{i−1}+x_{i+1}`, σ the transposition (0 1).
  - ℤ/3: φ_L has cycle type {1:3, 2:3, 3:2, 4:180, 6:11, 12:480}; φ_{σLσ⁻¹} has {3:3, 6:12, 12:540}.
  - ℤ/5: the cycle types also differ.
- The real relabelling is `(σ×σ)φ(σ×σ)⁻¹`, and it is generally not of second-order form over ℤ/q.
- The corpus already works at the right level: UNIV-1 Proposition 1.4 [W, EC] states that `R_q` is not affine under any relabelling of its pair alphabet into an abelian group. The plan does not cite it, yet K2's known answer at the `AFF_*` rung needs exactly that result.
- K3's `hexGas` witnesses only "not `LIN_V`/`AFF_V` over the stated group" (`hexSubstratum_not_A5`). It does not show the gas is outside `LIN_*`.
- "Site-wise σ" is ambiguous: one σ for every site, or a site-dependent σ_n? Non-uniform fixed points need site-dependent translations (see R3).
- *Acceptance:*
  - `AFF_*`/`LIN_*` and K6 are defined on φ (pair alphabet, with the subtraction transported too), and the choice between one σ and σ_n is fixed.
  - K6's known answer is stated for that definition.
  - K2 and K3 each state the rung their witness covers, citing UNIV-1 Prop 1.4 for `R_q`. Any rung without a witness is marked as having none.

**R2. The upstream group posit (xiii) is not in scope of K7.**
- Main:738 (xiii) already posits "a finite abelian group" at each site, and the second-order form uses its subtraction. Every reading "on the second-order class" therefore inherits a group operation, which K7(i) is meant to strip.
- This bears directly on the owner's question of why the dynamics is linear: part of the answer may be that (xiii) already presupposes the additive structure.
- *Acceptance:*
  - The plan names (xiii)'s group as an ingredient A5 shares.
  - Every O-rule verdict on the second-order class is reported as conditional on (xiii).
  - K7(i) is either extended to that dependence, or each PM is also read on the first-order class, as (2b) already is.

**R3. H-NR is misidentified (answers Q-O1).**
- H-NR is not a corpus hypothesis. Its only source is the coordinating session's audit at #914 c.7278145390, row T7.
- There it is "an affine rule with `P_0 b = 0`". By LINAFF-SEL-1 S0 that means, on cov: a fixed point exists, which holds exactly when φ is conjugate to its linear part by a translation.
- So H-NR sits strictly between `LIN_V` and `AFF_V`, and it depends on the carrier (AW-LINAFF-1: on fin every offset admits an invariant law). It is not W1, which is all of `AFF_V`. S1, for example, is in W1 but not in H-NR.
- The same row records that H-NR has "no independent prediction a native observable can read (E-4 telescoping)" and that no candidate there is Layer-0-viable.
- *Acceptance:*
  - EVIDENCE §7 item 1 and Q-O1 are corrected, citing c.7278145390 as provenance only. That comment is added to the §9 trace.
  - H-NR is either placed in the ladder as its own rung, with its carrier stated (or shown to fall under `LIN_*` once site-dependent translations are allowed), or explicitly scoped out.
  - The audit's negative finding is disclosed in §9 as a known or expected result.

**R4. Outcome 2 is structurally unreachable, and §9 says otherwise.**
- W1, W3 and W4 are strictly weaker classes. Each contains A5's members (b = 0, linear F).
- So no theorem about such a class can be a consequence that A5 lacks. Each class also always contains a member that fits a null result, so §4's hard-to-vary rejection ("a variant within its free choices fits either outcome") rejects every one of them automatically. (P-c) and (P-d) therefore cannot both hold for a weakening.
- The listed "distinguishing consequences" are permissions or features of single members, not class predictions: E9 statistics for some b ≠ 0, shell ergodicity of `R_q`, "availability" of a route. W1's consequence column lists absence of a stationary configuration in S1, which (P-c) itself disqualifies.
- §9's statement "none of D2, D3, D4 is excluded in advance" is therefore not true as written.
- Two further asymmetries:
  - W0 is exempt: costs "none", no free choices. Yet T1 and T5 bear on `LIN_V`, and §A.29 says a posit kept because "the framework needs it" is itself judged by the Layer-0 test.
  - (P-b) is applied to the W candidates but never to A5.
- *Acceptance:* the plan states in advance how §A.29's Layer-0 test applies to a weakening (removing content) as against an alternative (adding content). Then either:
  - (a) for weakenings, replace "independent prediction" with stated criteria: observation does not force A5, the must-preserve results hold, and the costs are recorded as conditional; or
  - (b) keep (P-c), disclose that D3 can only be reached through content-adding alternatives, and add the corpus's content-adding alternative, POSIT-MIN's non-affinity clause (`G` minus `AFF_*`). That clause excludes linear rules, so it can be refuted.
- In either case W0 is put through the same (P-b) anchor test and Layer-0 test, with the result reported. If neither option is chosen, the question goes to the owner before freeze.

**R5. I-6 and T1 are misclassified.**
- POSIT-MIN (vii)(d)(1) says Main's state-independence argument (now Main:370) "holds verbatim for affine φ". It also says affine rules "escape neither T1 nor T4".
- EVIDENCE nevertheless records I-6 as `LIN_V`, and lists T1 in §4 as bearing on `LIN_V` only.
- *Acceptance:* I-6 is changed to `AFF_V`, T1 is changed to bear on `AFF_V`, both cite POSIT-MIN (vii)(d)(1), and the W1 row under (P-b) is updated to match. I-12 (D7, "not examined") is changed to `TBD`.

**R6. The observation anchors leave out field-level physics.**
- §4 lists only the framework-internal tensions T1, T4, T5, plus QNL.
- For a question that is physical first, the plan needs the direct observations both ways:
  - for: superposition of electromagnetic waves in vacuum to high precision;
  - against: field-level nonlinearity, namely QED light-by-light / Delbrück scattering, non-abelian gauge self-interaction, and GR.
- Each needs an object (O-rule, O-law or O-lift) and a bridge. No bridge is stated: SM:232. These sources are cited from memory and must be flagged so.
- *Acceptance:* the anchors are added to Q-OBS with object, bridge status and the §A.24 raw/inferred classification. PM6 is noted as an alternative explanation of observed linear propagation (bearing on W3/W4), not only as `STATE-ONLY`.

**R7. Some readings and criteria are not operationally fixed.**
- PM1(1b) leaves ★ "not specified in advance". Unconstrained, it is vacuous: with the projection magma x★y = x, every F satisfies the reading. Any later choice of axioms would be fitting after the fact.
- The §A.29 physical level "independently motivated", which decides D2, has no criterion.
- The robustness clause resolves UNDETERMINED nodes "both ways", but a node can take any of eight verdict values.
- *Acceptance:*
  - (1b)'s axioms on ★ are fixed now (for example site-wise, cancellative, the same at input and output, time-independent).
  - Each support level gets a written test (for example: stated in its source without reference to linearity, per K7(ii), and resting on a cited principle or observation independent of OI).
  - The robustness clause resolves each node to the strongest and the weakest verdict it admits.

**R8. Proportionality: the plan is over-built for "lightweight" (§A.41).** It runs to 577 lines, 8 PMs with about 20 readings, 5 Ws, 8 controls and a 26-row inventory. Recommended cuts:
- Q-INV does not feed the decision rule: §5 says costs are no reason to prefer A5. Reduce it to the rows needed for the must-preserve sets, or move it out of the unit.
- Drop productivity route (2), which would let inventory work rate the unit a gem.
- The readings whose answers §9 already lists as known (PM2(2a), (2c), PM3(3a), (3b), (3c), PM8) become a single cited table, with K8 reproduction as their control. They are not re-run.
- Fold W2 into a note on the ladder, since §9 already expects it to be rejected.
- Consider deferring PM7 and PM4(4b)/(4c).
- Keep the depth-first effort on the open nodes: PM1(1b)/(1c), PM5(5b), and the redesigned W tests.
- *Acceptance:* the plan is roughly half its current length, and every retained element feeds the decision rule or a control.

#### Smaller points (nits)
- EVIDENCE §0 says the owner comments were not re-read. I read both: they are amaybaum, posted 14:04:49Z and 14:04:54Z, relaying the 14:04:20Z decision. The quotation matches word for word; only the line breaks and bullet formatting were collapsed. One sentence is missing from the plan: "Do not increase administrative or verification complexity…". It is not in these two comments; if the owner gave it elsewhere, it should be quoted with its source, since R8 depends on it.
- §9 should list PM5(5a) as expected `NOTHING`, since every reversible CA quantizes to a permutation unitary.
- "PERM incomparable with the above": PERM implies `G`. Say it is incomparable with `LIN_V`/`AFF_V`.
- Outcome 1 with scope `LIN_*` should state explicitly that A5 over the stated ℤ/q is then justified only up to relabelling.

#### Checks that passed
- Every cited kernel identifier exists at the base: `def A5` (SubstratumInterfaceAudit:102), `a2_every_substratum`, `waveSubstratum_A5`, `obsTheory_rule_independent`, `driveQ_isContinuousPath`, the `hexGas` theorems and `hexSubstratum_not_A5`.
- The cited Main, SM and Sub lines say what the plan quotes.
- I-1 to I-5, I-7 to I-11 and I-16 to I-18 agree with A5-LA D1–D16 and POSIT-MIN (vii).
- The off-main SHAs equal the current branch heads (p8 `91165c7b`, recform `9ee5726e`, recform2 `6796a9c3`), and none is on `main`. Their gap treatment meets §A.42 item 8.
- The PM8 limitation is correct: quantum state evolution, and its reduced channels, are linear for every bijection (Main:272). So PM8 is `STATE-ONLY` or `NOTHING` at O-rule.
- The decision rule is first-match, exhaustive and mutually exclusive. D2 is strict but reachable; D3's reachability is the R4 problem.
- Placement (§A.36), the Goal link (§A.47) and the "does not establish" scope are adequate.

The cycle-structure check from R1 is at `[local path redacted]`. It is scratch only, not on `main`, and is not support for any claim.

***

## 2. Delta re-review: plan r1 at `5c1bca4f`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 14:30 UTC.

#### Delta re-review of A5-PHYS plan r1 at `5c1bca4f` (parent `fe6008b2`)

**Verdict: REVISE, but narrowly.** R1, R2, R3, R5, R6 and R7 meet their acceptance criteria. R4 and R8 are met in substance. Three short changes remain before execution: N1 and N2, which affect what the decision rule can output, and N3, one disclosure. Once they are made, a delta check of those passages is enough; nothing else needs re-review.

The review was read-only: `git show` at `5c1bca4f` and `c5f36e50`, and a `gh api` GET of #914 c.7280723092. That comment exists, is by `amaybaum`, and contains the quoted proportionality sentence.

##### R1–R8 against my acceptance criteria
- **R1, met.**
  - `AFF_*` and `LIN_*` are now defined on φ through the pair alphabet, with one τ at every site; `LIN_*^site` covers site-dependent τ_n. K6 now acts on φ, and conjugating `F` alone is explicitly rejected.
  - I checked the inclusions: `AFF_V ⊂ AFF_*` (H = V², τ = id), `LIN_V ⊂ AFF_V^fix ⊂ LIN_*^site` (translation by the fixed point (v, v), site-wise), and `LIN_* ⊂ AFF_*`.
  - The S1 witness argument is valid. A relabelling carries fixed points to fixed points, and an additive map fixes 0. S1 has no fixed point because the row sums of A − 2I vanish while Σ(−1) = −4 ≢ 0 mod 5.
- **Relabelling witness table: correct and honestly scoped.**
  - UNIV-1 Proposition 1.4's proof needs the same bijection at every site, which matches the plan's `AFF_*`. It covers Q = R_{2^16} on ℤ³ only, at [W, EC A4].
  - K2 and K3 are scoped correctly, and the rungs with no witness are listed.
  - Nit: §3.1 still states PM2(2a) `NOTHING` without qualification, but the witness covers only q = 2^16. Either scope the entry to that q, or add a short counting argument for other q, marked [P-here]: the affine-under-relabelling rules are vastly fewer than the local `F`.
- **R2, met.** Verdicts on the second-order class are conditional on (xiii), each PM is also read on the first-order class, and K7(i) now includes the subtraction of (xiii).
- **R3, met.** H-NR is cited only as provenance from c.7278145390 and is placed as `AFF_V^fix`, separate from W1. The negative E-4 finding is disclosed.
  - Nit: EVIDENCE §7 says the comment is quoted "as relayed by the plan review". The writer should read it with a GET; it matches.
- **R4, structure met.** Weakenings fall under (a1)–(a3) with no prediction test, and losses are not offset; content-adding alternatives fall under (b1)–(b4); W0 goes through the same tests. N1–N3 below are the remaining problems.
- **R5, met.** I-6 is `AFF_V` and T1 bears on `AFF_V` as well, both citing POSIT-MIN (vii)(d)(1) verbatim; I-12 is `TBD`.
- **R6, met.** Anchors F1–F4 now have an object, a bridge status (none stated) and their §A.24 class, and PM6(6a) is noted as an alternative explanation. Nits, cited from memory:
  - F3: three-jet events show that gluons are emitted, not that they self-interact. For the non-abelian evidence, use the LEP four-jet angular correlations (the colour factor C_A) together with the running of α_s.
  - F4: the binary-pulsar orbital decay tests the leading-order quadrupole formula. Nonlinearity shows more directly in merger waveforms and post-Newtonian periastron terms.
- **R7, met.**
  - The ★ axioms are fixed in advance, and two-sided cancellation on a finite set gives a quasigroup, which excludes the projection magma.
  - The Toyoda–Bruck statement is correct: a medial quasigroup is x★y = αx + βy + c over an abelian group. The citation is flagged as from memory.
  - The support-level tests are written down, and the robustness clause now resolves each node to its strongest and weakest verdicts.
  - Nits:
    - (1b-ii) needs one more step besides Toyoda–Bruck: an endomorphism of a medial quasigroup is affine over its Toyoda group. Mark that step [P-here], or cite a source flagged from memory.
    - For odd order, x★y = 2x − y makes every affine map an endomorphism, so (1b-ii) is close to equivalent to `AFF_*`. It cannot reach D2, which needs `LIN_*`.
    - (1b-iii) gives an associative quasigroup, which is a group but not necessarily an abelian one, so its verdict may be `FORCES OTHER`.
    - K6's clause that φ′ is "in general not of second-order form" needs a named hand instance, or should be dropped.
- **R8, acceptable.**
  - Measured in words, PLAN plus EVIDENCE is about 77% of r0 (5,504 against 7,125); PLAN alone is about 83%.
  - That is short of half, but the real cuts were made: Q-INV, productivity route (2), the re-run of the known readings, W2, PM4(4b)/(4c) and PM7. The material added (witness table, M, W1f, X1, field anchors) is what R1–R6 required, and every element feeds the rule or a control.
  - Nit: the r0 inventory rows that remain in EVIDENCE §3 should each state which use they serve (M, an exclusion reason, or W0's test).

##### Remaining changes, with acceptance criteria
- **N1 (required): W3 contradicts the plan's own definition.**
  - §4 says a result of M "holds under W" when it holds for every member of W's class as stated, or after a change of labels that W's definition supplies. I-9 as stated (Sub:159) is a substratum statement, "f = α(x₁+…+x_{2d}) mod q", about linear rules. W3 is `G` at O-rule, so I-9 fails for its members, and §9's `UNDETERMINED` for W3 contradicts §4.
  - W3 is also not a pure weakening. It is W4 plus a linearity posit at O-lift, and A5 does not imply that posit because no bridge exists (SM:232). So W3 does not qualify for (a)'s exemption from the prediction test.
  - *Acceptance:* either
    - (i) W3 is put under §5(b) as content-adding, with M checked at the level W3 assigns linearity to, stated explicitly; or
    - (ii) the plan shows the corpus already posits lift linearity independently of A5. Then W3 is W4 with I-8 to I-10 read at the lift, and the definition of "holds under W" is extended to say that a statement transported to the lift counts.
  - §9's reachability entry and expected first match are then revised to match. If W3 resolves, the expected D1 rests on W1f alone.
- **N2 (required): a W1f match could be a relabelling result.**
  - `AFF_V^fix ⊂ LIN_*^site`: every member of W1f is A5 up to a site-wise translation of labels.
  - D2 already reports a `LIN_*` result as linearity "up to relabelling", but D3 has no counterpart. And although §8 applies the five questions to a D3 match with the roles exchanged, D3 is not conditioned on passing them, unlike D2.
  - *Acceptance:*
    - D3 requires the role-exchanged §8 pass, or reports the flag it raises.
    - A D3 match through W1f is reported as "A5 holds up to the choice of origin (a site-wise translation)", not as support for a nonlinear rule.
- **N3 (required, one sentence): disclose what M implies.**
  - M is a list, not a stated criterion. The admission rule should be stated, for example: results at [P] or better through which the corpus compares the substratum with an observation. Each exclusion should then get a content reason. "I-12, I-20: `TBD`/off `main`" is a status, not a reason.
  - Including I-9 and I-10 is principled under §A.29's clause that a posit is kept where "a stated result needs it", and M applies equally to W, X and W0. But because both results are stated for linear rules, (a2) means outcome 2 can select only candidates that are A5 up to labels (W1f) or A5 moved to the lift (W3). No genuinely nonlinear class (W4, X1) can make D3 match.
  - This follows from the coordinator's (a2) choice, so the owner should see it before approving execution.
  - *Acceptance:* §9 states this consequence explicitly, and §4 states the M criterion with a content reason for each exclusion.

##### Smaller points (nits)
- EVIDENCE §0 should give the posting time of c.7280723092 (§A.42 item 7).
- (a1)'s phrase "D2 does not match" is redundant under first-match evaluation. It is harmless.
- Nothing else added in r1 introduces a defect. The decision rule is still first-match, exhaustive and mutually exclusive, and the off-`main` trace is unchanged and adequate.

***

## 3. Delta check: plan r2 at `e630b736`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 14:33 UTC.

#### A5-PHYS plan r2 at `e630b736`: delta-check

**Verdict: ACCEPT-WITH-NITS.** N1, N2 and N3 are each met in substance. One nit, item 1 below, must be fixed before Q-O9 goes to the owner: the plan's own reachability statement is wrong as written. The other nits are optional wording fixes.

I read `git diff 5c1bca4f e630b736` and did one `gh api` GET to confirm the posting time of #914 c.7280723092: 2026-11-30T14:01:42Z, `amaybaum`. The time the plan gives is correct.

##### N1, met
- W3 is now classed as content-adding under §5(b), with the reason stated: A5 does not imply lift-level linearity, since no bridge exists (SM:232).
- The prediction test for W3 is named: beyond T1, T4 and T5.
- The level at which M is checked is now explicit for W3: I-8 at O-lift; I-9 (Sub:159, a mod-q substratum statement) and I-11 at O-rule; I-10 at the level Sub:163 and SM Theorem 5 state it.
- §9's entry for W3 (ADMISSIBLE-WITH-COSTS at best) and the expected first match (D1, resting on the W1f node alone) now agree with §4.

##### N2, met
- D3 now requires that the role-exchanged §8 pass raise no flag. A raised flag is reported, and that candidate does not count.
- A match through W1f alone is reported as "A5 holds up to the choice of origin (a site-wise translation)", citing `AFF_V^fix ⊂ LIN_*^site`.

##### N3, met
- M's admission criterion is stated: Main's rule-blind roots, plus every result at [P] or better through which the corpus compares the substratum with an observation.
- Every excluded row has a reason grounded in its content: I-5, I-6, I-7, I-12, I-16 to I-18, I-19, I-20 to I-23, I-24 to I-26. EVIDENCE §3 now has a use column.
- The criterion is principled, and the same M applies to every candidate, W0 included.
- Q-O9 is posed as an owner question and is not adopted. It is well formed, and its consequence is stated: under Q-O9, D3 would become reachable for genuinely nonlinear classes.

##### Earlier nits, all fixed
- §3.1 PM2(2a) is scoped to q = 2^16, and is `UNDETERMINED` at other q.
- (1b-ii) and (1b-iii) are restated correctly, with the endomorphism step flagged as from memory and checked before use.
- K6 no longer depends on the "in general" clause.
- EVIDENCE §0 gives the posting time.
- EVIDENCE §7 item 1 is reworded. My r0 review did read c.7278145390, so "confirmed by the plan reviewer" is accurate.
- F3 now cites the LEP four-jet colour factor C_A; F4 cites merger waveforms and post-Newtonian periastron terms.
- The §8 trace includes r1.

##### Remaining nits
1. **Must fix before Q-O9 goes to the owner: the reachability statement contradicts §4.**
   - The PLAN §9 sentence "outcome 2 can select only candidates that are A5 up to labels (W1f) or A5 moved to the lift (W3)" contradicts §4's level rule.
   - So does Q-O9's "under M as fixed … it is reachable only for W1f and W3".
   - I-9 is checked at O-rule, where W3 is `G`. W3 therefore fails (b2) by definition, as §9's own W3 entry says, so W3 cannot make D3 match.
   - Under M as fixed, outcome 2 is reachable only through W1f, and is then reported as "A5 up to the choice of origin". So the owner's outcome 2 can never select a weaker class that is genuinely different from A5. Q-O9 should say so plainly.
   - *Acceptance:* both sentences say "only W1f", and Q-O9 states the consequence above.
2. **Optional: say whether the W1f translation is itself an MS1 flag.**
   - In the role-exchanged MS1/K6 question, W1f's relation to A5 is itself a relabelling. If the pass flags that relation, W1f "does not count", and D3's up-to-origin report could never fire.
   - *Acceptance:* one sentence in §8 or under D3 saying the translation linking W1f to W0 is reported through D3's scope sentence and is not by itself an MS1 flag (or the reverse, if that is intended).
3. **Optional wording fix in (1b-ii).** "Admits all of it at that ★" holds only for odd order, where x★y = 2x − y is a quasigroup. For even pair-alphabet order (q = 2^k) it is open. Add "for odd order" to that clause.

***

## 4. Re-review: plan r3 amendment at `4ba16c8c`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 15:02 UTC.

#### A5-PHYS r3 amendment at `4ba16c8c` (parent `245bdbdf`): independent re-review

**Verdict: REVISE, narrowly.** The amendment follows the owner's Q-O9 ruling in structure. But three of its new rules favour A5 beyond what the ruling allows: W0 is exempted from the new checks (A1), the M-1 C4 clause is credited by citation (A4), and a single bad member excludes a whole class (A5). One M entry also misstates its source (A3), and the (h3) guard leaves a loophole (A2).

The ruling's wording I checked against is #1049 c.7282173659, posted by `amaybaum` at 2026-11-30T14:56:32Z: decision text of 14:48:35Z, confirmed 14:55:26Z. The review was read-only: `git diff 245bdbdf 4ba16c8c`, SM §6.3 and §6.6 and SM:811 at the base, and that one `gh api` GET.

##### (1) Scope: met
The changes are confined to the areas the ruling covers:
- the M table and the checks (h1)–(h3);
- (a2), (b2), the cost reports and the new EXCLUDED status;
- the D4 cell, the §9 reachability and expected first match;
- the Q-O9 resolution and its §8 trace row.

The W3 free-choice cell and the PM6 cross-reference change only as consequences. D0–D2, §2, §3, §7 and §8 are unchanged. EXCLUDED is a new status the ruling did not ask for; it is admissible once A5 below is fixed.

##### Required changes and acceptance criteria

**A1. W0 is exempted from (h1)–(h3), which favours A5.**
- §5 asserts "W0 reproduces M-8, M-10 and M-11 through the existing derivations, under their hypotheses", without running the checks.
- M-8 is checked at O-lift. A5's route to O-lift is SM:224 read at the lift, and that needs one of two things:
  - the unproved bridge from O-rule (SM:232); or
  - linearity posited at the lift, which is exactly the import (h3) bars for W3.
- M-10 (Sub:163) and M-11 (SM §6) are conditional or candidate-level for W0 as well.
- *Acceptance:*
  - W0 runs (h1)–(h3) like every other candidate, with each hypothesis carried, including the SM:232 bridge for M-8.
  - The plan states one bridge rule for all candidates. Example: "the lift is the leading-order description of the rule about a background", available to every candidate, or to none.
  - (h3) makes clear that a leading-order expansion step (PM6(6a)) is not an imported formula.
  - If W0 cannot reproduce M-8 at O-lift without the bridge, the plan reports that.

**A2. (h3)'s no-imported-formula guard has a loophole.**
- (h1) lets a derivation add named hypotheses. (h3) bars only the linear formula for each entry.
- So a candidate could add a hypothesis that states the observed content itself, for example "the gauge algebra is su(3)⊕su(2)⊕u(1)".
- *Acceptance:*
  - (h3) also bars, for every candidate including W0, any added hypothesis that states the entry's observed content or its explanatory consequence, or is equivalent to it.
  - The fitted-value baseline of "no more than the A5 route" is stated as a number for each entry.

**A3. M-11 misstates SM §6.3.**
- SM §6.3 itself says its comparison uses three fitted parameters against three observables, so the zero residual holds by construction. Its predictive content is one computed value, 1/α₀ = 23.25 (the ambient staggered calculation), plus two structural constraints.
- The U(1) row's reading as a native result carries H-observer-bundle and H-Y-vertex. SM:811's map is a candidate.
- "Precision" is therefore not explanatory content, and an alternative allowed three fits passes it trivially. The measured coupling values are independently established; the comparison is a retrodiction, not an independent observational consequence.
- *Acceptance:* either
  - M-11's must-reproduce consequence is restated as SM §6's structural content (the computed induced coupling under its hypotheses, δ₀ universality, the log-form constraint), with the retrodiction status, the ambient-versus-native caveat and SM:811's candidate status carried for every candidate including W0; or
  - M-11 is excluded, with that content reason.

**A4. M-1's C4 clause is credited "by citation" although the class decides it.**
- M-1 lists accessible history memory (C4) as observed content and declares that M-1 holds for every candidate by citation.
- The rule-blind theorems I-1 to I-4 only give representations for some realization. Whether a class shows C4 depends on the class: T5 / NR-1 give no C4 for the linear rule under Haar.
- *Acceptance:* either
  - C4 is removed from M-1, so that M-1 holds only the rule-blind representation and readback theorems, and C4 is left to anchor T5 under (a1)/(b1); or
  - M-1's C4 part goes through (h1) for each candidate, W0 included.

**A5. EXCLUDED is triggered by a single refuting member, which is the wrong standard for a class.**
- (h1) asks for a derivation for every member that meets the premises, so one refuting member does show that the class alone does not reproduce the entry.
- But the candidates are hypotheses that the substratum is some member of W. G contains Q, which has an explosive vacuum, and it also contains the linear wave rule. One refuting member falsifies "every member of W" but not "the substratum is in W".
- Applied this way, the trigger strikes large classes (W4, X1) and never strikes LIN_V, whose bad members the premises already remove.
- *Acceptance:*
  - A refuting member makes the entry "not reproduced by W alone". The candidate may then name a selection hypothesis, subject to (h3) — in particular, the selection may not be "the linear members". The entry then counts as a cost or `UNDETERMINED`.
  - EXCLUDED is reserved for the case where no member that meets the premises, with any admissible named hypothesis, reproduces the entry.
  - The D3 cell lists EXCLUDED candidates as well, matching D4.

##### (2) The M entries, apart from A3 and A4
- **M-8** is faithful: the observation is isotropic, single-speed, low-amplitude superposed propagation (E4, F1), checked at O-lift. The required consequence, a leading-order observer-level wave equation derived from the rule's local structure, is neither vacuous nor a smuggled substratum formula, because linearity at leading order is what is observed. A1 still applies to how W0 reaches it.
- **M-10** is faithful: the su(3)⊕su(2)⊕u(1) algebra is independently established content, and requiring it "by the candidate's own route" is appropriate once A2 closes the hypothesis loophole. W0's route stays conditional (H-link, H-cust, the charged action, A6).

##### (4) Reachability and expected first match
Under the ruling, nonlinear classes are no longer shut out by definition, and the §9 node list is a coherent prediction: D1 is expected, with W1f nodes likely to close positively and be scoped as "A5 up to origin". Beyond the ruling, A1, A4 and A5 favour A5. The fitted-value baseline in (h3) is acceptable once it is stated per entry (A2).

##### Smaller points (nits)
- The M table's "(O-lift)" labels the level at which content is checked; the observations themselves are made at the observer level. A one-line note would avoid misreading.
- §9's sentence "any candidate can make D3 match if its derivations succeed" should be re-checked after A1–A5.

A delta check of A1–A5 is enough for re-review.

***

## 5. Delta check: plan r3.1 at `7e1e2041`. Verdict: REVISE

Delivered to the coordinating session at 2026-11-30 15:06 UTC.

#### A5-PHYS r3.1 at `7e1e2041` (parent `4ba16c8c`): delta-check

**Verdict: REVISE, narrowly — one required change (B1).** A1–A5 are met, and the owner's rulings of #1049 c.7282352470 are implemented faithfully. But H-bridge, the one rule through which every candidate reaches M-8, is undefined for rules over ℤ/q. Its effect is not symmetric, and it decides whether a nonlinear outcome can be reached at all. The other points are nits. A delta check of B1 and the nits is enough for re-review.

The review was read-only: `git diff 4ba16c8c 7e1e2041` and a `gh api` GET of c.7282352470. That comment was posted by `amaybaum` at 15:03:11Z and relays the 15:02:41Z decision. The plan quotes it verbatim.

##### A1–A5 and the owner's rulings
- **A1 / ruling (2), met.** W0 now runs (h1)–(h3) like every other candidate. One H-bridge rule is stated "for every candidate or none", and the plan says outright that W0 reaches M-8 only through H-bridge, because positing lift linearity is barred by (h3). §9 adds the node `W0/M-10`: whether Sub:163's own hypotheses state or are equivalent to the observed algebra. That is the symmetric guard applied to A5 itself.
- **A2, met.** (h3) now also bars any added hypothesis, or any characterization of rejected members, that states or is equivalent to the target; "the linear members" is named as an example. Expansion steps are explicitly allowed. Fitted-value counts are given per entry: M-1 0, M-8 0 (α stays free, Sub:159), M-10 0.
- **A3 / ruling (1), met.** SM §6 is no longer in M. The measured couplings are targets at M_Z in the MS-bar scheme, with the normalization stated.
  - The gate is "not contradicted by the targets", and a derivation counts only as a reported credit: targets matched minus parameters fitted. A5's route scores 3 − 3 = 0, which matches SM §6.3's own count.
  - This is a faithful reading of "empirical targets … not an established result that alternatives must preserve".
  - The gate is vacuous for a candidate that offers no coupling account. That is a consequence of the ruling, not a defect, but the plan should say so (nit 3).
- **MC values, correct.** I checked them from memory, and the plan flags them as from memory:
  - α_s(M_Z) ≈ 0.118, 1/α̂(M_Z) ≈ 127.95 and sin²θ̂_W ≈ 0.2312 are the standard MS-bar values.
  - Derived from these: 1/α₃ ≈ 8.47, 1/α₂ = 0.2312 × 127.95 ≈ 29.58, 1/α_Y = 0.7688 × 127.95 ≈ 98.37, and 1/α₁ = (3/5) × 98.37 ≈ 59.0.
  - These agree with SM §6.3's "Observed" column (59.00, 29.57, 8.48).
- **A4, met.** C4 is removed from M-1 and stays an anchor for T5.
- **A5 / ruling (3), met.** A refuting member rejects only that member. EXCLUDED needs a proof that applies to the whole class. D3 and D4 now list EXCLUDED candidates.
- **Ruling (4), met in structure.** The three kinds of linearity are defined in §1, each anchor and PM is mapped to a kind, M-8 asks for approximate linearity, and every outcome reports the kind it supports. Nit 1 covers the one gap.

##### B1 (required): H-bridge has no rule for carrying a ℤ/q rule to a real-valued one
- H-bridge says the lift is "the leading-order description of that rule's dynamics about a stated background, in a stated small parameter". On a ℤ/q alphabet there is no small amplitude; the plan itself notes in PM6(6b) that ℤ/q has no order compatible with addition.
- So the expansion step that (h3) allows needs a real-valued extension F̃ of the candidate's rule, and the plan does not say how F̃ is fixed.
- For W0, the integer lift of a linear map is essentially canonical, though still dependent on the choice of representative (LINAFF Q-R(c)), and is exactly linear. For a nonlinear ℤ/q rule, real extensions are not unique: any interpolation will do, and the leading-order lift depends on which one is chosen.
- As written, then:
  - W0 has a canonical route to M-8, while W4 and X1 have an unfixed choice they could adjust to fit, which (a3)/(b3) forbid.
  - §9's "a nonlinear rule can meet it through the expansion step" has no defined content.
- *Acceptance:*
  - H-bridge states, in advance and the same for every candidate, W0 included, how the rule is carried to a real-valued dynamics. Either:
    - a fixed rule (for example, the candidate's own stated real formula on representatives 0…q−1, with the representative convention fixed); or
    - the extension declared a free choice of each candidate, fixed before its test under (a3)/(b3).
  - The background and the small parameter are fixed in the same way.
  - A candidate with no admissible extension leaves its M-8 node `UNDETERMINED`.
  - W0's dependence on the representative choice is carried into its result, as for any candidate.

##### Nits
1. **The kinds-of-linearity map does not cover the affine rungs.** "Fundamental linearity" is defined as `LIN_V` or `LIN_*`. Two cases fall outside it:
   - A W1f match lies in `LIN_*^site`. Report it as fundamental linearity up to a site-wise translation.
   - A W1 match, which §9 calls "a genuinely affine substratum", is fundamentally affine, not linear. Name that case so the outcome's kind can be reported.
2. **(h1)'s "except members rejected under (h2), which are listed".**
   - When rejected members are set aside, the class claim becomes a claim about W minus those members. The report should say so, and the "largest class" ordering of §5 should apply to that reduced class.
   - Nothing else is needed: (h3) already bars a characterization of the rejected set that states the target, and the derivation must still hold for every member not rejected, so the clause is not vacuous.
3. **M-11 needs two sentences.**
   - Say that the credit does not enter D2–D4. If it is meant to, say where.
   - Say that a candidate which gives no coupling account passes the gate trivially.
   - Give the targets' precision explicitly, for example the α_s uncertainty of about 0.0009, since "at their stated precision" is the gate.
4. **§9's "Any candidate can therefore make D3 match if its M-8 and M-10 derivations succeed" overstates.** That holds for weakenings, which also need (a1) and the role-exchanged §8 pass. Content-adding candidates (W3, X1) also need (b2)'s prediction and (b4). Narrow the sentence to match.

##### Checks that passed
- The expected first match is D1, naming `W0/M-10`, `W1f/M-10`, `W1/M-8`, `W1/M-10`, `W4/M-8`, `W4/M-10`, `W3/pred` and `X1/pred`. This is coherent with the rule, and D3 is reachable by a nonlinear class in principle once B1 is fixed.
- No new rule favours or disfavours A5 beyond the rulings, apart from the asymmetry B1 removes.

***

## 6. Delta check: plan r3.2 at `952d5ef1`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 15:08 UTC.

#### A5-PHYS r3.2 at `952d5ef1` (parent `7e1e2041`): delta-check

**Verdict: ACCEPT-WITH-NITS.** B1 removes the asymmetry, and nits 1–4 are fixed. Two short clarifications to the bridge rule, C1 and C2, should go in before execution starts. They do not change the rule's intended content; they only close two ways it could still be adjusted to fit. If the writer applies them as worded below, no further review round is needed. If they are not applied, I would treat the plan as REVISE on point C1.

The review was read-only: `git diff 7e1e2041 952d5ef1`.

##### B1: met
- Each candidate, W0 included, now declares its real-valued extension F̃ (with its representative convention), the background and the small parameter as free choices, fixed before its test under (a3)/(b3).
- W0 declares the integer lift on a fixed representative convention and carries the dependence that LINAFF-SEL-1 Q-R(c) records.
- A candidate with no admissible extension leaves M-8 `UNDETERMINED`.
- (h3) bars choosing F̃ as the wave form, or a linear update at the lift, or anything equivalent.
- This removes the asymmetry I raised: W0 no longer has a canonical route that its rivals lack. Fixing the choices before the test rules out adjusting them after results.

##### C1 (apply before execution): "admissible extension" is used but not defined, and a class needs one extension rule, not one per member
- Without a criterion, the writer can still pick an extension in advance knowing it will succeed.
- For the classes W4, X1 and W1, "the extension of its rule" must be one map from members to extensions, F ↦ F̃, applied uniformly. Otherwise each member's extension can be tailored to it.
- Wording to add, stated now and the same for every candidate:
  - F̃ is given by one stated formula applied to every member of the class;
  - F̃ reduces to F mod q on the declared representatives (W0's integer lift meets this);
  - F̃ is not chosen per member;
  - (h3) applies.

##### C2 (apply before execution): say how the declared extension enters (b3)
- (b3) asks whether some "variant within its free choices fits either result". If the extension counts as a free choice there, almost any content-adding candidate fails (b3) automatically, since extensions are flexible. W0, tested "the same way" under (b), would fail too.
- If the declared extension does not count there, (b3) carries no weight on that freedom.
- Wording to add: the declared F̃, background and small parameter, once fixed under C1, are not variants for (b3). (b3)'s variants are the candidate's other free choices, as listed in the §4 table. The same applies to every candidate.

##### Nits 1–4: met
1. **Affine outcomes are named.** A W1f match is reported as fundamental linearity up to a site-wise translation. A W1 match is reported as *fundamentally affine*, with O-rule allowed in `AFF_V` \ `LIN_*^site`.
2. **Reduced class.** Once members are rejected, the class claim concerns W minus the listed rejected members, and §5's "largest class" ordering applies to that reduced class.
3. **M-11.**
   - The credit is kept outside D2–D4 and reported beside the outcome.
   - The plan says a candidate with no coupling account passes the gate trivially.
   - Target precisions are given and flagged as from memory. They are correct to my recollection: α_s(M_Z) = 0.1180 ± 0.0009 and sin²θ̂_W = 0.23122 ± 0.00004. For 1/α̂(M_Z), the plan's ± 0.02 is wider than my recollection of ± 0.009, which is conservative.
   - Optional: state that the gate combines the target uncertainty with the account's own stated theoretical uncertainty. Otherwise a candidate that offers a one-loop account is held to a precision of 4 × 10⁻⁵ in sin²θ_W, while a candidate that offers none passes. That asymmetry follows from the ruling, but it is fairer to name it.
4. **§9 is narrowed correctly.** Weakenings need (a1) and the role-exchanged §8 pass. Content-adding candidates (W3, X1) also need (b2)'s prediction and (b4). The H-bridge declarations are carried into each candidate's M-8 node.

No other changes were made, and none introduces a defect. The expected first match is still D1, naming the open nodes.

***

## 7. Check of plan r3.3 and result review of REPORT r0: plan r3.3 `45cea5c4`; REPORT r0 at `c36d498a`. Verdict: plan ACCEPT; report REVISE

Delivered to the coordinating session at 2026-11-30 15:27 UTC.

#### A5-PHYS: plan r3.3 at `45cea5c4` and execution REPORT.md at `c36d498a`

**Verdicts.**
- **Plan r3.3: ACCEPT.** The diff from `952d5ef1` contains only C1 (the definition of an admissible extension), C2 (the declared extension, background and small parameter are not (a3)/(b3) variants), the optional M-11 items (a gate that combines target and theory uncertainty, with the remaining asymmetry named) and the correction of 1/α_em(M_Z) to 127.951 ± 0.009. Nothing else changed.
- **Report: REVISE.** Six changes are required, E1–E6 below. None of them changes the first match: it stays D1, INCONCLUSIVE, with D2 failing. But three headline claims go beyond their evidence (E1, E2, E5), and the run went outside the plan's authority (E3).

The review was read-only: git show and diff. I ran two small checks in my [local path redacted]: the §2.3 table, and fixed-point counts of affine maps on ℤ/5.

##### Your five questions
- **(i) §5.1, A5's route to M-8.**
  - The algebra is correct. For an integer coefficient a ≠ 0, λ + λ⁻¹ = 2aΣcos k_j reaches 2d|a| ≥ 4 at k = 0 for d ≥ 2, so the long-wavelength modes grow exponentially. 43691 is indeed 3⁻¹ mod 2^16.
  - The test is fair to A5 under the plan the owner approved. The corpus reaches α = 1/d by positing linearity at the lift (SM:232). The symmetric guard, which the owner ruled must apply to A5, bars that route for every candidate. Under H-bridge, W0 fails.
  - It is not merely an artifact of the integer lift, but the report proves less than it claims (E1).
- **(ii) Backgrounds chosen knowing results.**
  - Formally these are "fixed in advance of the test". In substance, the mid-alphabet background was chosen knowing from UNIV-1 Node 2 that Q at c = 2^15 is exactly RZ, and that the vacuum at 0 is explosive. So R_q's M-8 success was known in advance and depends on the background.
  - It does not affect the decision, because MS3 removes R_q from D3. It does affect the NEW claim and the statement on the kinds of linearity (E5).
  - W1f and W1 reusing W0's formula is the natural choice under C1, the outcome is unfavourable to them, and it is disclosed. No issue.
- **(iii) MS3 symmetry.** Applying the flag to R_q is correct: the 1/3 coefficient is hard-wired by construction (SM:294). The claim that A5 would get the same flag is a hypothetical, and A5's provenance differs: a class posit that yields the wave form by uniqueness, versus a coefficient built in. It has no effect, because W0 fails M-8 anyway, but it should be softened (nit).
- **(iv) Computation.**
  - The plan's §11 says "Paper-only … no computation", and the plan's stop rule says a node that needs computation stops `UNDETERMINED`. The search is a deviation from the plan, not a permitted "disclosed cross-check" (E3).
  - The evidence itself is adequate. The table really can be checked by inspection; I verified it independently: it is a Latin square with identity 0, and α = (2 3 4) is an automorphism for all 25 pairs. The non-`AFF_*` argument is valid: β ∈ AGL(1, 5) would have 0, 1 or 5 fixed points, but β has 2.
- **(v) First match.** D1 is correctly applied to N-a to N-d. D2 does fail under every resolution, but for a reason partly different from the one the report gives (E2).

##### Checked and correct
- §2.2's Toyoda step: x + y = (x/b) ★ (a\y) when a ★ b = 0, so φ − φ(0) is additive.
- §2.4: Clifford ⟺ affine, in both directions.
- §2.5: exactly two fixed points (v₁ = g(g(v₁)) has the solutions 0 and 1), while an affine bijection has 0 fixed points or an odd number, q⁴ being odd.
- The K6 group orders: |AGL(2, 3)| = 432 < 9!, and |AGL(2, 2)| = 24 = 4!.
- §5.4's deviation identity: 6c/3 = 2c is an integer, which gives RZ.

##### Required changes
- **E1. AW-A5PHYS-1 and §5.1 overclaim "no admissible real extension".**
  - The report argues only two extensions: the integer lift and the state lift.
  - The general argument is short. For any admissible F̃, F̃(c + y) − F̃(c) is an integer congruent to αS mod q. At amplitudes much smaller than q, a stable leading-order real coefficient would need integers congruent to αS lying within O(1) of α_r·S for every small S. That forces α_r to be an integer, and an integer coefficient is unstable at d ≥ 2. For α ≡ 3⁻¹ mod 2^16, αS ≡ S/3 only when 3 divides S; otherwise the value sits about q/3 away.
  - *Acceptance:*
    - either this general argument is written out at [P-here], or AW-A5PHYS-1 is narrowed to the declared extensions;
    - the rejection under (h2) states its conditions: H-bridge, and the declared extension (or every admissible one, if the general argument is given).
- **E2. The even-q case at §2.2, §0 and §2.1.**
  - "Every resolution of N-1b lies below FORCES LIN_*" is shown only for odd q, through S1 and x ★ y = 2x − y.
  - At even q, including the maintained q = 2^16, it is open whether (1b-i) or (1b-ii) admits an affine rule with no fixed point. For a medial ★ this needs (L − I)c = (α + β − I)e to be solvable with automorphisms commuting with L.
  - D2 still fails, because the physical level of (1b-i) and (1b-ii) is "none", not "independently motivated".
  - *Acceptance:*
    - §2.2 and the headline are scoped to odd q;
    - the even-q case is named as part of N-1b;
    - D2's failure is attributed to the support level for those readings;
    - "strongest unflagged forced property `AFF_*`" is scoped to odd q, or "on record".
- **E3. The search computation deviated from the plan.**
  - *Acceptance:*
    - §14 and the standing line record the search as outside PLAN §11's authority, not as a permitted cross-check, and the owner is told;
    - the witness stays only as an inspection-verified [P-here] table, with this independent check cited; otherwise, drop it and leave the first-order rung `UNDETERMINED`.
- **E4. The §2.3 witness lies in `LIN_*^site`.**
  - With τ_i = α^i, the dynamics becomes the pure shift: on ℤ always, and on a ring when 3 divides N.
  - *Acceptance:* state that it separates the first-order class from `AFF_*` (uniform τ) only, not from `LIN_*^site`. PM1(1b-i) and PM4(4a) are then `UNDETERMINED` relative to `LIN_*^site`. D2 is unaffected.
- **E5. §5.4's R_q result.**
  - *Acceptance:*
    - state that the mid-alphabet background was chosen knowing the outcome, and that at background 0 the same rule fails (the explosive vacuum);
    - list the background among R_q's conditions;
    - reclassify it from NEW to ELABORATING: SM:294 builds R_q as a rounding of the 1/3 rule, and UNIV-1 Node 2 already gives exact RZ dynamics at c = 2^15;
    - condition §0's and §9's statement that approximate linearity "is delivered only by the nonlinear rounded rule" on that background and on the MS3 flag.
- **E6. PM6(6a)'s empirical level.** "Distinctive consequence observed" (F2, F4) is overstated. The report's own §3 notes that F2 arises through coupling to matter, which an exactly linear free-field lift plus interactions also produces.
  - *Acceptance:* downgrade it to "compatible", or argue for F4 alone with the bridge condition stated.

##### Smaller points
- Soften the MS3 statement "had W0 reproduced M-8 … equally", per (iii).
- A delta check of E1–E6 is enough for re-review.

***

## 8. Delta check: REPORT r1 at `3185d86b`. Verdict: ACCEPT-WITH-NITS

Delivered to the coordinating session at 2026-11-30 15:36 UTC.

#### A5-PHYS report revision 1 at `3185d86b` (parent `c36d498a`): delta-check

**Verdict: ACCEPT-WITH-NITS.** E1–E6 and the MS3 nit are met. The §5.1 general argument is correct, and (L) is a fair reading of the plan's term "leading-order description", not one tuned to the outcome, so AW-A5PHYS-1 does not need to fall back to the declared extensions. The first match is unchanged: D1, INCONCLUSIVE, with nodes N-a to N-d, and D2 fails.

The check was read-only (`git diff c36d498a 3185d86b`, REPORT.md only). No computation was run for it.

##### E1: is (L) fair?
Yes.
- **(L1) is the usual meaning.** A uniform error of at most εA on the sup-norm box ‖y‖∞ ≤ A is what a uniform leading-order approximation at amplitude A ordinarily means.
- **(L2) and (L3) are generous.** (L2) only asks for ε < 1/2, not ε → 0. (L3) only asks that amplitudes stay below q/4, which is the plan's own "small against q".
- **(T) is natural.** The rule and the uniform background are both translation-invariant.
- **It is not tuned against linear rules.** R_q meets the same (L) about c = q/2:
  - its increment is ⌊(Σy + 1)/3⌋, so L = (1/3)·adjacency, with error at most 1/3 ≤ εA;
  - |Ly| ≤ 2A < q/4 whenever A < q/8.
- **The writer handled it properly.** (L) is presented as the report's own formalization of an informal plan term, the weaker readings it does not cover are named (an error o(A) without the window, a non-translation-invariant L), and it is routed to review or an owner reading in §12.

##### E1: is the proof correct?
Yes, step by step.
- **Step 1.** n is an integer, and n(y + e_k) − n(y) ≡ α·1[k∼i] (mod q). This follows from F̃ ≡ F (mod q), with F affine and center-free; the offset b cancels.
- **Step 2, which you asked about.** (L1) and (L3) give |n(y)| ≤ |(Ly)_i| + εA < q/4 at both ends of each unit step inside the box. So the increment m satisfies |m| < q/2 and m ≡ α (mod q). At most one integer meets both conditions, namely a. That is correct.
- **Step 3.** n(0) = 0, and the box is connected by unit steps, so n(y) = aΣ_{j∼i} y_j.
- **Step 4, which you asked about.** The sign vector y_k = A·sign(ℓ_ik − a·1[k∼i]) has integer entries and lies in the box. At that y, n(y) − (Ly)_i = −AΣ_k|ℓ_ik − a·1[k∼i]|, and (L1) then gives the row-sum bound of ε. That is correct.
- **Step 5.** For a ≠ 0, |L̂(0)| ≥ 2d|a| − ε ≥ 3.5 > 2, so λ + λ⁻¹ = L̂(0) has a real root with |λ| > 1. For a = 0, |L̂(0)| < 1/2, so the k = 0 mode is gapped, not massless.
- **Step 6.** Taking y = Ae_k gives |a|A < q/4. That fails for a = −21845 = 43691 − 65536, since q/4 = 16384.

##### Nits (optional; no re-review needed)
1. **Domain.** Steps 1–3 need the box c ± A to lie inside the declared representatives, because F̃ is constrained only there. Either state this as a condition of (L) or require c such that A ≤ c ≤ q − 1 − A; W0's declared background reads "any".
2. **Edge case.** When q is even and α ≡ q/2, no integer a exists in the open interval (−q/2, q/2). Step 2 then rules out every L. Fold this case into the "no L" clause.
3. **Which step does the work for the maintained α (optional).**
   - For α ≡ 3⁻¹ mod 2^16, the instability clause is never reached; the operative step is step 6 (no L at all).
   - Uniform shifts alone behave correctly: 2dα ≡ 2 (mod q), so n(m·1) = 2m.
   - The failure lies in the Laplacian part: α times a lattice Laplacian that is not divisible by 3 jumps by about q/3.
   - That same observation makes the conclusion hold for the maintained α under a smooth, long-wavelength weakening of (L1) as well. One sentence saying so would narrow the "weaker readings not covered" caveat in §7.

##### Other items
- **E2, met.** §2.2, the headline and §2.1 are scoped to odd q. The even-q case, including q = 2^16, sits in N-1b, with the lower bound `LIN_*` and the bound for (1b-ii) between `LIN_*` and `AFF_*`. D2's failure for (1b-i) and (1b-ii) is attributed to their physical level being none. The weakest resolution and MS5 are updated to match.
- **E3, met.** §14 now records the search as a deviation from PLAN §10–§11, not as a permitted cross-check, and says the owner is being told. The table is kept only as an inspection-verified [P-here] statement. The report states that no verdict in §6 depends on it.
- **E4, met.** τ_i = α^i turns the witness into the pure shift: y_{i+1} = α^{i+1}(x_{i+1}), on ℤ, and on a ring when 3 divides N. The report now restricts the separation to `AFF_*` with one τ for every site, and reclassifies the table as a witness for "in `LIN_*^site`, not in `LIN_*`". PM1(1b-i), PM1(1c-i) and PM4(4a) are `UNDETERMINED` relative to `LIN_*^site`.
- **E5, met.** The provenance of the background is stated (UNIV-1 Node 2; about the background 0 the same rule fails). The R_q result is made conditional on c = q/2 in §0, §5.4 and §9, and reclassified as ELABORATING.
- **E6, met.** PM6(6a)'s empirical level is now "compatible", because F2 does not discriminate and F4 is not argued.
- **MS3 nit, met.** The text now says "a related question may apply to A5 … the two provenances are not the same".
- **§12** distinguishes what the independent review checked from what only the author has checked, and adds a row for the §5.1 argument and (L).

##### Not checked
I did not re-verify the parts of the report outside this diff, apart from reading §6 to confirm the first match.

***

## 9. Delta check: REPORT r1.1 at `5990f8fa`. Verdict: ACCEPT

Delivered to the coordinating session at 2026-11-30 15:37 UTC.

ACCEPT. A5-PHYS REPORT.md rev 1.1 at `5990f8fa` (parent `3185d86b`) has no defect: the diff is confined to the three nits, and the new §7 sentence is correct.

**The diff is confined to the three nits.** It changes 17 lines of REPORT.md and nothing else. Apart from the title and the revision note, it adds three things:
- **(L0).** The box condition A ≤ c_i ≤ q − 1 − A, and the condition is threaded through steps 1–4, the claim, the rejection conditions, the closing sentence of §5.1 and the §7 pressure test. W0's "any" background is now any uniform c meeting (L0), for example c = ⌊q/2⌋ with A < q/2, which fits (L0) for even q.
- **α ≡ q/2 with q even.** "When one exists" is added to the definition of a, and the case is put in the no-L clause and in step 2. This is correct: no integer congruent to α lies in (−q/2, q/2), so step 2 admits no increment.
- **The §7 sentence on the maintained α.**

**The §7 sentence is correct.** I checked it by hand.
- **Congruence.** n(y) ≡ αΣ_{j∼i} y_j = α(2d·y_i + (Δy)_i) ≡ 2y_i + α(Δy)_i, because 2dα = 6α ≡ 2 (mod 2^16). The congruence holds at each point, given (L0), so it needs no path argument and survives the smooth weakening.
- **Bound.** An integer N ≡ αm (mod q) satisfies 3N = m + kq for some integer k. Since 3 ∤ q, the condition 3 ∤ m forces k ≢ 0 (mod 3), so |N − m/3| = |k|·q/3 ≥ q/3. This holds for any q not divisible by 3, including q = 2^16 ≡ 1 (mod 3).
- **Target.** The massless wave target (1/3)Σ_{j∼i} y_j equals 2y_i + (Δy)_i/3.
- **Example profile.** The quadratic profile y = x₁(x₁ − 1)/2 is integer-valued with second difference 1, so it gives (Δy)_i = 1.
- **Conclusion.** The miss of at least q/3 exceeds any εA allowed by (L3). So for the maintained α the conclusion also holds under the smooth long-wavelength weakening, as the sentence says.

**Nothing else changed.** The first match is still D1.
