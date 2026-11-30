# A5-PHYS (#1049): is there an independent physical reason for linearity of the substratum update? Plan, revision r0

**Standing: WIP / UNVERIFIED. Planning record only; no argument has been run.** Execution requires
an independent plan acceptance and a separate owner approval. Nothing here adopts, withdraws,
weakens or strengthens a premise (§A.50 item 6), and nothing here is proposed for the manuscripts.
A5 remains a posit (Main:738 (vii)).

- **Authorization.** Owner `amaybaum`, 2026-11-30T14:04:20Z, recorded at #914 comment 7280802292
  and #1049 comment 7280804235, quoted verbatim in EVIDENCE.md §0. Planning only.
- **Accountable Issue.** #1049.
- **Branch and directory.** `research/a5-phys-1049-20261130`;
  `verification/programmes/substratum/a5-linear-affine-20261104/a5-phys-1049-20261130/`. The
  directory is the #1049 programme directory that holds A5-LA, LINAFF-SEL-1, qbeta and the
  reassessment records. No `verification/programmes/foundations/` directory exists at the base, and
  `verification/audits/foundations/` holds audits (POSIT-MIN), not research units (§A.36).
- **Base.** `main` = `c5f36e50aa1b70c0c7d558407e8154d5a496c03c`. `Main:n`, `SM:n`, `Sub:n` are lines
  of `papers/Main.md`, `papers/SM.md`, `papers/Substratum.md` at the base.
- **Sources.** EVIDENCE.md: the statement of A5 (§1), prior #1049 results (§2), the dependency
  inventory (§3), observation anchors (§4), literature (§5), novelty search (§6), conflicts (§7),
  overlap (§8) and the off-`main` trace (§9).

**Goal link (§A.47).** #1049 (tier Foundational), and through it the §A.29 minimality question for
ledger item (vii), which POSIT-MIN D1 (#1169) leaves to the owner. The unit decides, for each
candidate physical premise stated before its representation, whether it forces linearity of the
substratum update, forces only a weaker property, or forces nothing; and whether a weaker or
alternative assumption is preferable under the criterion of §5. No expected outcome is part of the
link.

**Labels.** Support: [K] kernel theorem on `main`; [P] manuscript statement at the base; [P-main]
paper derivation in a research record on `main`, at the review standing it states; [P-off] the
same, off `main` (provenance only, §9); [P-here] argued in this unit, unreviewed; [O] standard
external result, bibliographic. §A.29 support levels, reported separately for every premise:
*mathematical* (none / consistent / productive), *physical* (none / plausible mechanism /
independently motivated), *empirical* (none / compatible / distinctive consequence observed).
Mathematical consistency is not physical justification; a premise's ability to yield linearity is
not physical justification; an independent prediction is not empirical confirmation.

## 1. Question and what is new relative to the #1049 record

**Central question (owner).** Why should fundamental physical dynamics be linear, rather than
whether linearity is mathematically convenient.

**What the record already settles (EVIDENCE §2), and is not redone.**
- A5-LA tested N1–N11 as *selectors of b = 0 among affine rules* on the finite carrier. Among them,
  superposition of states (N1, restates A5), superposition of perturbations (N2, gives affine only),
  emergent quantum linearity (N3, holds for every bijection) and time reversal (N5, holds for every
  second-order rule).
- LINAFF-SEL-1 tested stationarity of the observer-level lift: outcome (d), representation-dependent
  (D4), with the relocation finding (RC) and AW-LINAFF-1.
- POSIT-MIN classified (vii) as `CONV` + `RES`, not forced by observation, and located tensions T1,
  T4, T5 between (vii) and observation under named hypotheses.

**What A5-PHYS adds.**
1. The question is the whole ladder of §2 (linear, affine, linear under a relabelling, lift-level
   linear, unrestricted), not linear versus affine alone. The affine step itself (base-point
   independence, Q-α) is examined as a physical premise (PM1), without taking the owner decision
   POSIT-MIN D2.
2. Each candidate is stated first as a physical property, without a group operation, a zero, a
   coordinate or an amplitude, and only then given formal readings, each fixed here (§A.29).
3. A relabelling countercontrol (K6) separates properties of the dynamics from properties of the
   alphabet's labelling. LINAFF-SEL-1's D4 result is the reason for it: there a verdict on `b`
   depended on the carrier representation.
4. Weaker and alternative assumptions are tested as Layer-0 candidates with controls stated in
   advance (§4), so that the three owner outcomes are decided by one rule (§6).

**Objects kept apart in every verdict.**
- *O-rule*: the substratum update `F` in the second-order form of (xiii), on its stated carrier.
  A5 is a statement about O-rule.
- *O-law*: the induced evolution of probability laws (the Koopman or permutation operator). It is
  linear for every bijection (Main:272; A5-LA N3).
- *O-lift*: the observer-level real lift (SM:224, SM:232), whose bridge from φ is unproved (SM:232).

A verdict at O-law or O-lift is never reported as a verdict on A5 (O-rule).

## 2. A5 and the property ladder (fixed in advance)

**A5 as stated.** Kernel: `def A5 : Prop := ∀ c c', F (c + c') = F c + F c'`
(`OIBridge/SubstratumInterfaceAudit.lean`), additivity of `F` over the stated abelian alphabet
`V` (ℤ/q, or V_K = (ℤ/q)^K). Manuscript: "linearity of the substratum update (A5), a further
restriction beyond the affine condition" (Main:738 (vii)); "Linearity imposes the additional
zero-constant condition" (Sub:100). Q-DEF (§3) records any difference between these statements;
for ℤ/q additivity and ℤ-linearity coincide, and over a field alphabet they need not.

**Ladder at O-rule.** Second-order form `x(t+1) = F(x(t)) − x(t−1)` with `F` local (xiii).
- `G`: `F` any local map. φ is bijective for every such `F` ([K] `a2_every_substratum`).
- `AFF_V`: `F = A + b`, `A` additive over `V` (base-point-independent first differences; A5-LA C1).
- `LIN_V`: `F` additive over `V`. This is A5.
- `AFF_*`, `LIN_*`: there is a site-wise bijection σ of the alphabet and an abelian group structure
  on it under which the σ-conjugate of `F` is affine, respectively additive.
- `PERM`: `F` bijective in an extreme neighbour argument (permutive). Incomparable with the above.
- `LIFT`: no constraint on O-rule beyond `G`; linearity holds at O-lift.

Order (strict implication, at a fixed carrier): `LIN_V ⇒ AFF_V ⇒ G`, `LIN_V ⇒ LIN_* ⇒ AFF_*`,
`AFF_V ⇒ AFF_*`. "Weaker" in §5 means lower in this order.

## 3. Questions (preregistered)

**Q-DEF.** State A5 exactly from the kernel and the three manuscript statements, and record whether
they agree (additive versus linear; which `V`; whether the second-order form is part of A5).

**Q-INV (evidence review).** For every consumer in EVIDENCE §3 marked `TBD`, determine from its own
proof the weakest ladder property it uses: `LIN_V`, `AFF_V` (affine suffices), `LIN_*`, `LIFT`,
`REV` (bijectivity only), `NONE` (rule-blind), or `CONS` (a consequence of A5 rather than a use).
Rows already classified in A5-LA (D1–D16), POSIT-MIN (vii) and qbeta are cited, not redone. The
inventory states, for each consumer, the layer of the classification.

**Q-PM (candidate physical motivations).** For each PM of §3.1, under each fixed reading, one
verdict at O-rule: `FORCES LIN_V`, `FORCES LIN_*`, `FORCES AFF_V`, `FORCES AFF_*`,
`FORCES OTHER(named)`, `STATE-ONLY` (forces linearity at O-law or O-lift only), `NOTHING`, or
`UNDETERMINED(node)`. Two flags may attach: `REPRESENTATIONAL` (fails K6) and `TARGET-CITING`
(fails K7). Each PM also receives its three §A.29 support levels.

**Q-W (weaker and alternative assumptions).** For each W of §4: are its must-preserve controls
preserved; is its distinguishing consequence derivable and independent of the problem it was
introduced to fix; is it hard to vary; and what are its support levels.

**Q-OBS.** For each observation anchor of EVIDENCE §4, does it bear on O-rule linearity, and under
which hypotheses (T1, T4, T5 are cited at their POSIT-MIN layers; empirical bounds on nonlinear
quantum evolution are classified by object).

### 3.1 Candidate physical motivations (each stated physically, then read formally)

Each PM lists: the physical statement; its formal readings (fixed now; no reading is added after
results); the test; the prior record.

**PM1, superposition of disturbances.**
- *Physical statement.* Two disturbances of one background, each of which can be produced alone,
  propagate without affecting one another: the evolved joint disturbance is fixed by the separately
  evolved disturbances, by a rule that does not depend on the background or on the time.
- *Readings.* (1a) combination = the group difference of the stated alphabet, relative to an
  arbitrary background (base-point independence; A5-LA N2, C1). (1b) combination = some fixed
  binary operation on disturbance states, not specified in advance: does the statement force the
  existence of a group structure making `F` affine or additive (`AFF_*`, `LIN_*`)? (1c) relative to
  one distinguished background (a vacuum).
- *Test.* Which ladder property each reading forces. (1c) is checked by K7: a distinguished
  background is a zero.
- *Prior.* (1a) gives `AFF_V` and S1 satisfies it (A5-LA N2). (1b) and (1c) are not in the record.

**PM2, reversibility (conservation of distinctions).**
- *Physical statement.* Distinct states are never mapped to one state; the past is recoverable from
  the present.
- *Readings.* (2a) bijectivity of φ in the second-order form; (2b) bijectivity of a first-order local
  rule (no second-order form presupposed); (2c) time-reversal symmetry.
- *Test.* Which ladder property each reading forces, against K2 and K3.
- *Prior.* (2a) holds for every `F` ([K] `a2_every_substratum`; Toffoli–Margolus). (2c) holds for
  every second-order rule (A5-LA N5). Main:738 (iii) offers REV as an alternative to the injectivity
  recovery; LINAFF M4 found REV constrains no offset.

**PM3, composition.**
- *Physical statement.* (3a) The evolution over successive intervals is the evolution over their
  union (time-translation invariance of the law). (3b) The evolution of a system composed of parts
  that do not interact is fixed by the evolutions of the parts, and the evolution of a part does not
  depend on how much else is described. (3c) A system prepared as a mixture of preparations evolves
  as the mixture of their evolutions (with no-signalling between separated parties).
- *Test.* The object each reading constrains (O-rule, O-law, O-lift) and the ladder property forced
  at O-rule.
- *Prior.* (3a) is ledger item (xvi), which "excludes no finite-horizon law" (Main:738). (3b), (3c)
  are state-level arguments in the literature (EVIDENCE §5); O-law is linear for every bijection.

**PM4, locality with reversibility (cellular-automaton structure results).**
- *Physical statement.* Influence propagates at bounded speed, the law is the same everywhere, and
  the dynamics loses no distinctions.
- *Readings.* (4a) Curtis–Hedlund–Lyndon form plus invertibility; (4b) the same plus a conserved
  quantity that is a sum of site terms; (4c) the same plus isotropy and center independence (A4).
- *Test.* Which ladder property each reading forces, against K3.
- *Prior.* O-A4 cites Hedlund 1969 for first-order bijective CA; OA-3 uses permutive structure.
  No record asks whether these premises force additivity.

**PM5, quantum cellular automata.**
- *Physical statement.* The substratum is the classical skeleton of a reversible local quantum
  dynamics, and its quantization is to be local and unitary.
- *Readings.* (5a) Schumacher–Werner reversible QCA built as quantizations of reversible classical
  CA; (5b) the requirement that the quantized dynamics be a Clifford (Gaussian) QCA, which
  corresponds to a linear symplectic classical CA (Schlingemann–Vogts–Werner).
- *Test.* Which ladder property each reading forces at O-rule, and whether (5b)'s premise is itself
  physically motivated or is a restatement of free (non-interacting) dynamics. Q-OBS records whether
  observed interactions bear on (5b).

**PM6, small-amplitude (effective) linearity.**
- *Physical statement.* Observed propagating disturbances are small against the scale at which the
  dynamics departs from linear response, so linear propagation is a leading-order description.
- *Readings.* (6a) linearization about a background at O-lift; (6b) a notion of small amplitude on
  the finite alphabet, if one is stated (a metric or order compatible with the group operation).
- *Test.* Which object the statement constrains. Whether (6b) is stated anywhere in the corpus, and
  whether ℤ/q admits an order compatible with addition (it does not admit a total order compatible
  with addition for q > 1 [O]); a reading that needs one is recorded `UNDETERMINED` or
  `REPRESENTATIONAL` with the reason.

**PM7, additive conservation laws.**
- *Physical statement.* Some quantity that is a sum of local contributions is exactly conserved.
- *Test.* Whether the existence of such a quantity forces any ladder property, against K3 and K4
  (A5-LA N4 recorded the affine form of the quadratic invariant).

**PM8, empirical linearity of quantum evolution.**
- *Physical statement.* Precision tests bound nonlinear modifications of quantum state evolution.
- *Test.* The object these bounds constrain (O-law), and whether any stated bridge carries them to
  O-rule (K4).

A PM found in the literature during execution and not listed here is recorded in a supplementary
row outside the decision rule (as LINAFF M5 was), unless a recorded owner amendment adds it before
the rule is applied.

## 4. Weaker and alternative assumptions (Layer-0 candidates)

For each W the controls are fixed now. *Must-preserve*: results that hold for the W's class or that
anchor the substratum to observation; a W that contradicts one fails. *Stated costs*: A5-conditional
results the W does not support; they are recorded as remaining conditional on A5 as a named
hypothesis and, for an unrefuted mathematical claim, routed to "theorem recovery before concession"
in the paper where the result belongs (AGENTS.md, Code Review Rules). A cost is not a reason to
prefer A5 under §5.

**Common must-preserve set (every W).** Main §3.4's characterization and finite-horizon
representation ([P]; [K] `obsTheory_rule_independent`); the permutation-unitarity lemma (Main:272);
the continuous path ([K] `driveQ_isContinuousPath`); the readback and hidden-memory results of
Main §2.3 and §3.4; A5-LA C1, C2, C4, C5; LINAFF-SEL-1 S0 as a conditional result on its carrier.

| W | Class at O-rule | Must-preserve beyond the common set | Stated costs (to be confirmed in Q-INV) | Distinguishing consequence to be tested | Free choices that must be fixed before testing |
|---|---|---|---|---|---|
| W0 | `LIN_V` (A5; baseline) | all its consumers | none | recorded consequences: UNIV-1 Theorem L (non-universality); NR-1 Theorem 3.3 (P-divisibility under Haar); Main:370 (state-independent coupling graph); exact quadratic invariants and cycle splitting (SM:294) | none |
| W1 | `AFF_V` (the affine weakening) | A5-LA C3, C6–C8; qbeta classes; complex-carrier Propositions 4, 5; LINAFF AW-LINAFF-1 | Stage 2(b) form plus a constant (A5-LA D1); singlet U(1) of Stage 2(d) and Theorem 23 (D3, D16; open Q4); D5 energy; D7 | one-step statistics at the absolute interface (E9 of LINAFF); absence of a stationary configuration (S1) | the offset's class (uniform or not); the interface reading (owner Q1) |
| W2 | `LIN_*` / `AFF_*` with a named group structure on the alphabet | the W0 consumers, transported by σ | consumers stated in coordinates of ℤ/q (SM:224 form; α = 1/d) | a period or cycle-structure difference between ℤ/q and the named group at equal q | the group structure; W2 is rejected (hard to vary) unless a physical premise fixes it |
| W3 | `LIFT`: `G` at O-rule, linearity at O-lift (POSIT-MIN D1(b)) | SM:224 Lemma at the lift; α = 1/d at the lift (SM:232) | Theorem 23 uniqueness unless lift-level linearity suffices (POSIT-MIN D1 trace); Main §3.2 Lemma 2 group then concerns one member; UNIV-1 Theorem L no longer constrains O-rule | a consequence other than resolving T1, T4, T5, e.g. the availability of SM §4.2's shell-sampling route (way out i) | the lift map φ → L_obs, unproved (SM:232); W3 is rejected as adjustable unless a stated premise fixes it |
| W4 | `G` or `PERM` (no algebraic restriction beyond (xiii)) | rule-blind results only | every `LIN_V` and `AFF_V` consumer | a consequence other than resolving T1, T4, T5 (candidates: shell ergodicity of the rounded rule `R_q`, SM:294; the vacuum behaviour UNIV-1 records for Q) | the rule class, if `PERM` is chosen; the choice is fixed now as `G` unless a PM forces `PERM` |

W1 corresponds to the affine weakening examined by A5-LA and LINAFF-SEL-1 (EVIDENCE §7 item 1 on
the label). A W is rejected if a variant within its stated free choices fits either outcome of its
distinguishing test (§A.29 Layer-0; A5-LA criterion (g)).

## 5. "Preferable" and "most basic" (fixed before any argument)

A W is **preferable** to A5 iff all hold:
- (P-a) *Order.* W is strictly weaker than A5 in §2's order, or W is incomparable with A5 and every
  PM supports W at least as strongly as A5 (same or stronger forced property, same or higher
  physical level).
- (P-b) *Observation.* No anchor of EVIDENCE §4 contradicts W under the hypotheses stated there.
- (P-c) *Layer-0.* All W's must-preserve controls hold; its distinguishing consequence is derived at
  [P-here] or better and is not one of the problems W was introduced to fix (T1, T4, T5 for W3 and
  W4; S1 for W1).
- (P-d) *Hard to vary.* Every free choice in §4's last column is fixed by a stated premise before
  W's test is run.

Results that need more than W are listed as conditional on A5 as a named hypothesis
(introduce-then-challenge). They are not grounds for preferring A5: §A.29 keeps a posit "only where
observation forces it or a stated result needs it", and the second clause makes A5 an introduced
assumption for those results, not a physically justified one. A preferable W changes no ledger
item; that is a §A.50 item 6 owner decision.

"Most basic" means lowest in §2's order among the candidates meeting (P-b)–(P-d). It is not
description length, familiarity or the number of results retained.

## 6. Decision rule (first match; applied once, after every question of §3 has run)

**Robustness clause.** Each `UNDETERMINED` node is resolved both ways, and D2–D4 are evaluated under
every combination. If the first match is the same under all of them, it is reported with the nodes
named; otherwise D1 applies.

| Clause | Condition | Outcome |
|---|---|---|
| D0 | a control of §7 fails, or is vacuous | VOID: no verdict printed |
| D1 | the robustness clause finds different first matches | **INCONCLUSIVE**, naming each node and the outcome it would select |
| D2 | some PM reading is `FORCES LIN_V` or `FORCES LIN_*` at O-rule, carries neither flag, has independent provenance (K7(ii)) and physical level "independently motivated", passes the skepticism pass of §8, and no anchor of EVIDENCE §4 contradicts it under hypotheses the PM leaves in force | **Outcome 1, LINEARITY-JUSTIFIED** at the physical level, with the empirical level reported separately; scope `LIN_V`, or "up to a site-wise relabelling" for `LIN_*`. Not adopted. Each W's result is still reported |
| D3 | D2 does not match, and some W ≠ W0 is preferable (§5) | **Outcome 2, WEAKER-OR-ALTERNATIVE-PREFERABLE**, naming the most basic such W, its support levels, and the results left conditional on A5 |
| D4 | otherwise | **Outcome 3, NO-SUFFICIENT-JUSTIFICATION**: A5 is a posit with the support levels found; the strongest property any PM forces is reported |

A PM reading that matches D2's forcing condition but is contradicted by an anchor does not give
outcome 1. It is reported as "physically motivated premise in tension with observation", and the
rule continues at D3.

In every outcome the unit reports: Q-DEF; the Q-INV table; every PM verdict with flags and support
levels; every W result; Q-OBS; and the strongest property forced at O-rule by any unflagged PM.

## 7. Controls and countercontrols (known answers)

- **K1.** S1 (SM:240; ℤ/5, four sites, `F_i = x_{i−1} + x_{i+1} + 1`) satisfies PM1(1a), PM2(2a),
  PM2(2c) and PM3(3a). Known answer: none of these readings excludes S1 (A5-LA N2, N5; C2).
- **K2.** A nonlinear `F` in the second-order form (the rounded rule `R_q`, SM:294) is reversible.
  Known answer: PM2(2a) does not exclude it ([K] `a2_every_substratum`). A reading of PM2 that
  appears to force `AFF_*` or stronger on the second-order class proves a falsehood, and its step
  is void.
- **K3.** In `OIBridge/HexLatticeGas.lean`, the gas `hexGas` is a local, translation-commuting
  permutation that conserves mass and momentum ([K] `hexSum_mass_hexGas`,
  `hexSum_momentum_hexGas`), and its second-order instance is not A5 ([K]
  `hexSubstratum_not_A5`; mass is conserved there only on the graph sector,
  `hexSubstratum_mass_not_conserved_off_sector`). Known answer: PM4(4a) and PM7 do not force
  additivity on the first-order class; on the second-order class PM7 is checked with that sector
  restriction stated.
- **K4.** O-law linearity. For S1 and for `R_q`, the permutation operator is linear and unitary
  (Main:272). Known answer: a reading satisfied by every permutation operator is `STATE-ONLY` or
  `NOTHING` at O-rule.
- **K5 (positive control).** The linear wave rule ([K] `waveSubstratum_A5`) satisfies every PM
  reading. If a reading excludes it, either the formalization is wrong (stop and record) or the
  reading bears against A5 (record as such; this is not discarded).
- **K6 (relabelling countercontrol).** For a linear rule `L` over ℤ/q and a bijection σ of ℤ/q that
  is not affine, `σ∘L∘σ⁻¹` (site-wise) is the same dynamics in other labels and is not additive over
  ℤ/q. A reading stated in physical terms gives the same verdict for both. A reading whose verdict
  differs is flagged `REPRESENTATIONAL`, unless it states a physical premise that fixes the group
  structure; such a premise is then tested as a PM of its own. The check is by hand at ℤ/5 or ℤ/3.
- **K7 (target-citing countercontrol).** (i) Remove from the reading every clause that refers to a
  group operation on states, a distinguished state (zero, vacuum), additivity or the conclusion. If
  the verdict falls below `FORCES LIN_*`, the reading is flagged `TARGET-CITING`. (ii) Provenance:
  if the principle's source introduces it as linearity (a "superposition principle" stated as
  linearity of the evolution), or the corpus introduces it because A5 is needed, it is not
  independent. A motivation chosen because it yields linearity is not independent support.
- **K8 (reproduction).** Reproduce A5-LA's N2 → `AFF_V` and N5 → `NOTHING`, and LINAFF M4 (REV
  constrains no offset). Known answers as cited; failure means the readings are not faithful.

## 8. Maximum-skepticism pass (§A.31)

Applied to every branch that would keep A5: a `FORCES LIN_V` or `FORCES LIN_*` verdict; a match of
D2; and every W rejection that leaves A5 as the only candidate. For each:
- (MS1) Is the physical statement also satisfied by a nonlinear dynamics in other labels (K6, run
  again on the specific reading)?
- (MS2) Does the formal reading import a group operation, a zero or an amplitude that the physical
  statement does not contain (K7(i))?
- (MS3) Was the principle proposed, in its source or in the corpus, in order to obtain linearity
  (K7(ii))?
- (MS4) Does the reading also exclude an observation-anchored behaviour (an overshoot, as V-all did
  in LINAFF-SEL-1)?
- (MS5) Does a second admissible reading of the same physical statement give a weaker verdict? If so,
  the weaker verdict is reported for the PM.

A W that matches D3 receives a pressure test of the same five questions with the roles exchanged, so
that A5 is not set aside by an unfaithful reading.

## 9. Disclosure: outcomes known or expected before the argument

- **Known.** PM1(1a) gives `AFF_V` and does not exclude S1 (A5-LA N2). PM2(2a) and (2c) give
  `NOTHING` on the second-order class ([K]; A5-LA N5). PM3(3a) gives `NOTHING` (Main:738 (xvi)).
  PM3(3b), (3c) and PM8 constrain O-law, which is linear for every bijection (K4); `STATE-ONLY` is
  expected. W0's recorded consequences and T1, T4, T5 are on `main` at their stated layers.
- **Expected, not assumed.** PM4(4a) `NOTHING` (reversible nonlinear CA exist, K3). PM7 `NOTHING`.
  PM6 `STATE-ONLY` at O-lift. W2 rejected under (P-d) unless a premise fixes the group. W3 at risk
  under (P-d), since the lift map is unproved (SM:232).
- **Open and informative.** PM1(1b), whether a background-independent combination rule forces a
  group structure (`AFF_*` or `LIN_*`); PM1(1c) under K7; PM5(5b), whether a Clifford requirement
  is physically motivated or restates free dynamics; PM4(4b), (4c); W1, W3, W4 against (P-c); the
  first match.
- None of D2, D3, D4 is excluded in advance.

## 10. Productivity test (§A.31) and stop

**Gem** iff at least one holds, each strictly stronger than restating A5-LA R5, LINAFF RC or POSIT-MIN
(vii)(c):
- (1) a PM reading not tested in the record receives a verdict at O-rule with K6 and K7 run;
- (2) the Q-INV table classifies a consumer not classified in the record by the weakest property it
  uses;
- (3) some W is shown to meet or fail (P-c) through its distinguishing consequence.

Otherwise the unit is record-only. The walk is depth-first, PM by PM, each reading closed by an
explicit check with its verdict recorded at the node. A node stops when it needs computation,
a new premise, a manuscript change, an owner reading (Q1, Q2, Q4b, Q4c, POSIT-MIN D1, D2) or
sources beyond EVIDENCE.md and those they cite directly; it is then `UNDETERMINED` and enters the
robustness clause. The work ends after the rule is applied and three consecutive passes give no NEW
finding.

## 11. Authority, review and resources

- Execution is paper-only: source reading and hand algebra. No computation, enumeration, Lean,
  manuscript edit or registry edit. Exact finite checks of K6 or of W2's periods beyond hand size
  would need a separate authorization (EVIDENCE §10 Q-O5).
- One independent non-author plan review before execution; one independent result review before any
  use of the result. The writer and reviewers are those the owner designates.
- The result is reported against #1049's acceptance criteria and the owner's three outcomes. It
  confers no scientific status (§A.45 rule 1) and adopts nothing (§A.29, §A.50 item 6).

## 12. Does not establish

- That A5 holds, fails, or should be kept, restricted or dropped. Any change to ledger item (vii) is
  an owner decision (§A.50 item 6; POSIT-MIN D1).
- That no principle forces linearity. Any negative is scoped to the PMs and readings fixed here.
- Linearity of O-law or O-lift as a result about O-rule.
- The SM:232 bridge, the interface reading (Q1), the gauge status of amplitude shifts (Q2), Q4b,
  Q4c, or which invariant law is selected (#1059).
- Any result of P8, RECFORM-1 or RECFORM-2, which are off `main` (EVIDENCE §9).
