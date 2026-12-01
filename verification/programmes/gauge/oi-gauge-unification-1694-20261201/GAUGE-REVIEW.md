# Independent review: GAUGE-AUDIT.md and GAUGE-PLAN.md (#1694, unit 1)

- **Reviewer.** An independent non-author agent session. It did not write either draft. It worked read-only at
  `main` = `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`. It ran no build, computation or GitHub write.
  It made `gh api` GET reads of #1694, #914, #873, #1049 and owner comment 7307356625.
- **Scope checked.** (1) The accuracy of the cited claims, anchors and evidence layers, with a
  corpus-wide search for each negative claim (§A.19). (2) Whether every outcome remains possible
  and whether the decision rules are fixed in advance. (3) The hypotheses H-OBS and H-ATT, and
  whether every conditional is carried through. (4) The claim/evidence boundary. (5)
  Proportionality and authorized scope. (6) Duplication with #914, #873, #1049 and #1169. (7)
  Register.

## Verdict: REJECT (revise; the blocking findings are local and bounded)

The structure, scope and coordination of both drafts are sound. The drafts stay inside the
owner's authorization (#1694 comment 7307356625, `amaybaum`, 2026-12-01T09:53:28Z; quoted
accurately). They make no manuscript change and propose no machinery or computation. Most anchors
and kernel identifiers are correct. The drafts do not yet meet two requirements of the brief:

- **The corpus search.** It misses the one paper section that already asserts the thesis #1694
  tests. It also contains a negative claim about kernel witnesses that the corpus refutes.
- **The plan's outcome rules.** Q5c's middle class can be met by any outcome, so in practice the
  plan never reaches "no common structure". Objective 3 can reach a positive result only through
  the optional hypothesis H-ATT, which the plan's own §3 forbids.

Each of these can be fixed by editing text. A corrected draft can be checked against this list
alone (§A.41: unchanged inputs are not re-reviewed).

## What was verified

Every anchor below was read at the pin and matches the audit unless a finding says otherwise.

- **Substratum:** `Sub:100`, `102`, `249`, `251`, `253`, `255`, `257`, `264`, `266`, `270`,
  `276`, `280`, `288`, `292`, `294`, `298`, `379`, `393`, `395`, `397`.
- **Main:** `Main:86`, `92`, `264`, `372`, `680-686`, `740` (posit (viii)).
- **GR:** `GR:112`, `132` (including the injection clause), `162`, `168`, `174`, `178`, `194`,
  `200`, `695`, `701`, `743`.
- **SM:** `SM:94`, `96`, `104`, `108`, `112`, `118`, `144`, `340`, `344`, `374`, `579`, `585`,
  `589`, `597`.
- **Structure:** `Str:148-158`, `616` (the quoted mixed-reference sentence), `618`, `629`, `631`,
  `633`, `635`, `662`, `664`, `668`.
- **Book:** `ch02:160-168`, `ch03:92`.
- **Kernel identifiers.** All 18 cited identifiers exist in the modules named:
  `ST3_pairC`, `pairC_wordTraces`, `WT2gen_oneSided`, `trace_wordEval_hiddenConjugate`,
  `WT3_spanning_iff`, `blockSpanning_of_wordTracesEqual`, `twoBranch_of_BGSignedClassification`,
  `twoBranch_of_signed_spectral_classification`, `real_to_integer_surrogate`,
  `sameData_unitary_or_transpose`, `a6cov_all`, `d3b_not_a6inv`, `pk2b_covariance`,
  `cx2_unitary_gaugeLink`, `cx3b_complex_not_A1`, `general_characterization`,
  `carrier_general_oiPlus`, `oi_alone_not_qm`. E2.3's K label is right:
  `BohrFrequency.bohr_frequency_completeness`.
- **Record paths.** All eight cited record paths exist. The Theorem 5 ledger's "no content at the
  ℤ/q level" wording is at `REPORT-r3.md:287` and `:418`.
- **Correct findings.** F2, F3 and F4 are accurate. F4 is a real claim/evidence finding:
  `Main:264` argues that factorization-preserving symmetries descend, then asserts "precisely the
  gauge symmetries". That is symmetry → redundancy, and a converse that is never argued.

## Findings

### Blocking

**B1. The corpus search missed Methodology §19 and §22, which state the #1694 thesis, and a
related overclaim (§A.19; audit §5, E5.1, G5.2).**

The audit says it searched `papers/*.md` for `gauge`, yet it cites no line of `papers/Methodology.md`.

- **What §19 says.** Methodology §19 ("Gauge freedom and observational incompleteness") argues
  that gauge freedom and observational incompleteness are "on a precisely delimited class, one
  principle". This is the shared conceptual principle that objective 5 asks the plan to separate
  from a proved common origin.
- **What §22 says.** §22 states a gauge-invariance no-go for data at a fixed interface.
- **The overclaim.** The same section says the framework's gauge is "classified by the
  gauge-classification theorem" and that "the theorem classifies transformations that preserve
  every observable". That is a completeness reading. `Sub:276` contradicts it, and so does
  Methodology's own line 355 ("exhaustiveness is open"). This is soundness → classification, a
  claim/evidence-boundary finding of the F-type.
- **A related site.** `book/ch19-open-problems.md:234` defines `𝒢_sub` as "the transformations
  preserving all observables of (S, φ)", the same completeness-as-definition reading.
- **Fix.**
  - Add Methodology §19 and §22 to the evidence tables at E5.1 as layer P, and §22's no-go at D,
    at its fixed-interface scope.
  - Add a finding F6 for the classification overclaim, with `ch19:234` as a related site.
  - Make G5.2 and Q5b/Q5c state that §19's principle is the prior the plan tests, not a result.
  - Correct §5's list of searched files, and add the book's ch05, ch09 and ch14 (see N6).

**B2. A negative claim about kernel witnesses is refuted, and evidence layers are understated
(audit §5, E1.3, E2.8).**

The audit says: "No kernel witness was located for Theorem 24(i) or (iii) by name search; their
support is the paper proof at `Sub:266`."

- **Theorem 24(i) has a kernel witness.** `SemigroupTransfer.lean` proves
  `familyAt_hiddenConjugate` (its header calls it "ST1′: hidden conjugation preserves the family
  at every `t`") and `hiddenConjugate_family`. Here `familyAt` is the uniform-prior channel
  family `Φ_t(ρ) = Tr_H[U^t(ρ ⊗ 𝟙/m)U^{-t}]`, and the conjugation is by any hidden unitary `W`.
  Uniform hidden relabelling (`W = P_σ`) is a special case. So E1.3's channel-preservation
  clause is K, not A, and control K1 is kernel-backed. The fibre-dependent population clause
  remains A.
- **Theorem 24(iii) has no channel-level witness.** I found none. `enlarge`,
  `visibleBlock_enlarge` and `trace_wordEval_enlarge` exist, but they are block-level and
  word-trace level. The audit's statement survives for (iii) only.
- **E2.8 understates 9.7a/b.** It labels Structure 9.7a as A and 9.7b as D. Both are kernel
  theorems for finite dimension: `KrausUniqueness.proposition_9_7a` and
  `StinespringUniqueness.proposition_9_7b`.
- **Fix.** Relabel these entries. Restate §5's negative so that it covers (iii) only. Because
  every label is an understatement, no conclusion of the audit changes.

**B3. Q5c class (ii) can be met by any outcome, so class (iii) cannot be reached (plan §2 S5).**

- **The problem.** Class (ii), "shared conceptual principle", needs only that "the levels are each
  fibres of maps into data of the same kind". Every gauge freedom is the fibre of some map from
  descriptions to data, and "same kind" is not defined. So (ii) holds whatever S1–S4 find, and
  (iii) ("no common structure found") is effectively unreachable. This also makes the decision
  rule a relabelling of coherence rather than a test (§A.22, §A.31's productivity test).
- **Its source.** Q2b's negative branch already describes itself as "the shared structure being
  that both are fibres of maps into `D_I`". That wording turns a negative outcome for "induced"
  into a positive-sounding synthesis.
- **Fix.** Fix in advance a non-trivial criterion for (ii). For example: the fibres at two levels
  are fibres of maps into one S1 datum `D_I`, with a stated factorization through it, or with a
  comparison map between the data proved. Say explicitly that (ii) is not evidence of common
  origin. Remove the evaluative gloss from Q2b's negative branch.

**B4. Objective 3's positive outcome exists only through H-ATT (plan §1.1, S3, §3).**

- **How the typology settles it.** L is defined as "preserves `D` only if `I` … is
  transported", and "a Y or L result is reported as such and is not called gauge". In GR,
  diffeomorphism redundancy is exactly a relabelling under which the relational observables are
  invariant. With the observer's partition and site labels in `I`, it is L by definition. So
  with a coordinate-labelled interface, Q3a/Q3b can only come out negative. The one route to a
  positive is H-ATT, which redefines the interface relationally and so turns L into R by
  construction.
- **The conflict with §3.** §3 says "a hypothesis is not introduced because a step needs a
  positive outcome".
- **The missing criterion.** The typology also lacks the criterion that distinguishes local gauge
  from global or passive relabelling in constrained dynamics: underdetermination of evolution by
  arbitrary functions, the Dirac/Bergmann criterion behind the hole argument. Without it, Q3b's
  "site-local, composable, not reducible to L" cannot separate a diffeomorphism-type redundancy
  from a passive one.
- **Fix.**
  1. Define a relational datum alongside the coordinate-labelled one in S1. Answer Q3a/Q3b for
     both, independently of H-ATT, so that a positive can be reached or refuted without it.
  2. State the local-gauge criterion (underdetermination of evolution, or locality in time as
     well as in space) as part of Q3b's decision rule.
  3. Require every R verdict that rests on H-ATT to carry H-ATT. Add a check that H-ATT does not
     merely relabel L as R: if it does, the result is a non-gem and is reported as such.
  4. Give H-ATT a test it could fail. The control list is good. The "marked region" itself
     breaks relabelling symmetry, and that should be addressed.

### Nits

**N1. Summary item 2 contradicts the audit's own E1.12 and E5.4.** "No result relates the
equivalences these induce" is false as stated:

- Structure Proposition 9.5 (`Str:629-631`) relates Theorem 24(i),(iii) to Definition 9.3/9.4.
- `Str:156-158` records that G3–G4 relation as the one established inclusion ("Apart from the
  G3–G4 relation…").
- Equality of the coherent family trivially implies equality of each single channel.

Narrow the sentence to "no result states the general relation among these data; Proposition 9.5
relates generators (i),(iii) to Structure's equivalence". Summary item 5 should also note that
`Str:158` carves out this exception.

**N2. Wrong anchor in E1.6.** `Sub:263` is a blank line; Theorem 24(iv) is at `Sub:264`.

**N3. The diffeomorphism search record is incomplete.** `diffeomorph` also appears at
`Str:454` (string theory's linearized diffeomorphisms) and `Str:1182` (causal sets), besides
`GR:162`, `Str:991` and `Str:1168`. There are no hits in `book/`. Summary item 4's conclusion is
unchanged; the list is not.

**N4. F1 needs refining.** `ch02:164` is unconditional, but the same section states the
conditions at `ch02:170` and `ch02:214` (H-link, H-cust and selection of the cubic lattice). It
omits the specified charged action, which `Sub:294` and `Str:152` include. So F1 is a local
wording defect that also has F2's omission. Its mirrors are `FULL.md:796`, `:802` and `:846`,
and the `.tex` at `FULL.tex:3552`, `:3572` and `:3885`; F1 should list them.

**N5. A level-name collision is not recorded, and the audit uses one of the names.**

- `book/ch09-universality.md:36` defines a "gauge level" axis G1–G4 (general axioms; lattice
  content; specific bijection; universality class).
- `Str:150-156` define G1–G4 differently (D-gauge; SM; `𝒢_sub`; universality equivalence).
- `Sub:290-296` and `ch02:160-166` number the levels 3/2/1.

The audit uses "G1" for the D-gauge (E2.4, K5). Record this as a consistency finding and fix the
audit's notation to one cited scheme.

**N6. F5's list of sites is incomplete.** Each of these treats `𝒢_sub` as a group or a quotient
and needs §A.25 propagation if S1 changes the wording:

- `Methodology.md:353` ("contains three families");
- `Computation.md:254` and `book/ch14-quantum-computing.md:234` ("partitions the space of
  bijections into equivalence classes");
- `SM:1394` and `SM:1400` (Layer 0 as properties of `[(S,φ)]/𝒢_sub`);
- `ch02:126` and `ch02:132`;
- `ch03:98`;
- `ch19:234`;
- `Sub:139` and `Sub:191` (the Stage-1/Stage-2 gauge statements);
- `book/ch05-gauge-structure.md`, which §5 did not search. Its line 43 restates the alphabet-size
  hypothesis.

**N7. The R and C kinds are not mutually exclusive as defined (plan §1.1).** R ("maps a
description to another description with the same `D`") also covers representation freedoms, which
are C. The plan requires "exactly one" kind, so add the tie-break: R acts on substratum
realizations, and C acts only on representations.

**N8. S1's decision rule is ambiguous.** "The weakest proved type is reported" can be read either
way. A group action is also a groupoid and a category. Say "the most specific type all of whose
properties are proved".

**N9. H-OBS has no controls listed, contrary to plan §3.** List them now: Main's
partition-relativity lemma (`Main:86`) and GR Theorem A.2 (`GR:743`). Otherwise say that H-OBS
needs an amendment before it is used.

**N10. The GR site injections are equivalences on a finite window only.** E1.10 holds on
`[0, nΔt]`. Q1b composes them with all-time families, so `D_I` needs a horizon parameter, and
Q1b should state composition per window.

**N11. Coordination gaps (plan §4; audit §4).**

- #914 row 19 ("Lemma 24.1: gauge exhaustiveness", negatives `ST3_pairC`, `ST4_pairC`) owns the
  completeness of Theorem 24's generators. Cite it as the owner of G1.5 and of the non-goal in
  plan §5. #914 also lists PR #1003 ("gauge-action non-uniqueness").
- #1049's body says that the admissibility of site-dependent and time-dependent coordinate
  changes "as OI gauge transformations must be established separately". That overlaps S4 Q4b
  (classifying visible-site A6-cov transformations) and S3. State the boundary.
- E4.9 (A1-11 forward local gauge algebra) is a #1169-family record. S4 should say that it is not
  redone.

**N12. A citation is missing in plan §0.** "#914 remains the owner's highest scientific priority
(owner decision of 2026-12-01)" should cite comment 7307356625 ("OI–QM reconstruction remains the
highest scientific priority"), as §A.42 item 7 requires.

**N13. Q1d leans towards an answer.** "Is the converse false?" presumes it; ask "does the converse
hold?".

## Items checked with no finding

- **Scope and proportionality (5).** Both drafts are paper-only. They propose no tool, computation,
  CI dispatch or manuscript change. The routed findings are reported, not corrected, and F5 is
  deferred to S1. The controls K1–K7 are existing results. The procedure has two reviews in total
  (S1, S5) and a short invariant→checkpoint table, which is proportionate (§A.41) and consistent
  with the owner's "minimize verification and procedural complexity". The plan correctly says it
  is not a frozen preregistration and that each step needs separate authorization.
- **Conditionals carried (3).** H-BG (S2), completion existence (S2), and H-link, H-cust, the
  charged action and `O`-equivariance (S4) are carried into every conclusion. The plan proposes no
  posit-ledger change (§A.50 items 2 and 6).
- **Claim/evidence (4).** Apart from B1, B2 and N1, the audit's "Establishes / does not establish"
  columns stay within each source's stated scope. In particular, E2.4 is K only from H-BG,
  E2.5 is conditional on existence (`GR:190`), and E4.2 does not let `U(6)` act on the substratum.
  The plan prints "induced" only with a well-defined, composition-compatible map, and §1.3 traces
  equivalences one direction at a time (§A.34).
- **Register (7).** Neither draft is paper prose, and nothing is proposed for `papers/`. I found no
  §A.32–§A.33 phrase that would block if text were later reused. "WIP / UNVERIFIED" is the label
  §A.43 requires.

***

## Re-review (revision 2 of both drafts)

The reviewer is the same as for the first review, under the same limits: read-only, at `main` =
`29e3f44b1e624b66fa7e289b5e11afb80cd2019d`. This pass checks only (1) whether B1–B4 and N1–N13 are
resolved, with new anchors and identifiers spot-checked; (2) whether outcome classes (a), (b) and
(c) are each reachable under criteria fixed in advance; and (3) whether the revision introduced new
defects. Unchanged material was not re-audited (§A.41).

### Verdict: ACCEPT WITH NITS

All blocking findings are resolved in substance, and so are all nits. The three-class scheme meets
the coordinator's requirements. The new defects are minor wording or precision points (R1–R5 below);
none needs another review cycle.

### 1. Resolution of the first review's findings

**New anchors checked at the pin; all match.**

- **Methodology lines.** `Meth:351` and `Meth:355` (exhaustiveness open). `Meth:359` ("provably …
  relates all representatives", in the same paragraph as "whose completeness is open"). `Meth:457`,
  `459` and `463` (§19 and its "proposal for scrutiny" status line). `Meth:473` (the classification
  quote). `Meth:477`, `479`, `485` and `489` (the "classified by the gauge-classification theorem"
  family). `Meth:495-507` (§22 no-go, soundness only: "Invariance is necessary …").
- **Book and mirror lines.** `ch05:43`, `ch19:234`, `FULL:796`, `FULL:802`, `FULL:846`.
- **Other anchors.** `Sub:264`, and posit (xvi) at `Main:740` (composition: the evolution is the
  iterate of one map).
- **Issue and PR references.** PR #1003 is closed ("OI ↔ constructive QCD bridge and gauge-action
  non-uniqueness"). #1336 is the A1-11 issue.
- **Lean identifiers.** `familyAt_hiddenConjugate`, `hiddenConjugate_family`, `proposition_9_7a`,
  `proposition_9_7b`, `enlarge`, `visibleBlock_enlarge` and `trace_wordEval_enlarge` were confirmed
  in the first pass.

**Disposition of each finding.**

| Finding | Status |
| --- | --- |
| B1 | Resolved. The revision adds E5.1 (P), E1.15/E5.2 (D, soundness scope), E5.8 and finding F6. The "What §19 delivers" paragraph separates the soundness direction (immediate) from the completeness direction (open). §19 is the prior under test, not a premise (S1 "Not used as premises"; Q5b). |
| B2 | Resolved. The layers of E1.3 and E2.8 are now K, and the no-witness statement is restricted to Theorem 24(iii) at channel level. This is accurate. |
| B3 | Resolved by §1.2's (a)/(b)/(c). The criterion "fibre of some map" is explicitly excluded from (b), and Q2b's evaluative gloss is removed. See part 2. |
| B4 | Resolved. Q1e adds a relational datum that needs no hypothesis. Q3a and Q3b are answered for both data without H-ATT. The Dirac/Bergmann local-gauge criterion is in §1.1 and S3's decision rule. The "plain statement of reach" says honestly that, without a relational-interface hypothesis, there is no positive for diffeomorphism-type redundancy on the observer's region. H-ATT now has fixed tests it can fail (covariance, marker stabilizer, K8), is carried into every verdict that uses it, and Q3a/Q3b are reported without it first. Q3b also asks whether posit (xvi) (one-map composition) bars time-dependent descriptions. That is the right precondition to expose, and the plan asks it rather than deciding it. As plan-level text, H-ATT's motivation (an embedded observer has no access to site labels) and its tests are acceptable. Accepting them is not adoption. |
| N1 | Resolved: Summary item 4, item 7 and E4.11 cite Prop. 9.5 and `Str:158`. |
| N2 | Resolved: anchor corrected to `Sub:264`. |
| N3 | Resolved: `Str:454` and `Str:1182` added to the search record. |
| N4 | Resolved: F1 rewritten. |
| N5 | Resolved: F7 added, and notation uses G1ₛ–G4ₛ throughout. |
| N6 | Resolved: F5's site list completed, and `ch05` searched. |
| N7 | Resolved: R/C tie-break added. |
| N8 | Resolved: "most specific type". |
| N9 | Resolved: H-OBS controls listed (`Main:86`, `GR:743`). |
| N10 | Resolved: the horizon `n` is in `I`, and composition is stated per window. |
| N11 | Resolved: #914 row 19 and PR #1003 named, the #1049 admissibility boundary stated, and E4.9 not redone. |
| N12 | Resolved: the priority quote now carries its author and time. |
| N13 | Resolved: Q1d asks "does the converse hold?". |

### 2. Classes (a), (b), (c)

- **(a) is reachable.** It needs a principle `P` with §A.29 warrant and descent maps that pass Q5a
  at two or more levels, with every condition carried. It also needs a consequence beyond the
  freedoms `P` explains, stated before it is checked. Shared mathematical language is explicitly
  excluded, so (a) is demanding without being impossible.
- **(b) is reachable and no longer vacuous.** It needs a proved factorization through one S1 datum,
  or a proved comparison map, and at least one property transferred between levels.
- **(c) is reachable.** It is the complement of the other two.
- **The criteria are fixed now, in plan §1.2 and S5's decision rule.** One exception is noted at
  R4: the timing of `P`.

### 3. New findings (all nits)

- **R1. Precedence between classes.** §1.2 says "exactly one" class is assigned, but (a) and (b)
  can both be met at once: a successful `P` usually also yields a proved shared structure. State
  that (a) takes precedence over (b), and (b) over (c).
- **R2. Class (c)'s gloss undervalues negative results.** (c) adds "add no explanatory value beyond
  them (§A.31's productivity test fails)". A proved obstruction would put the synthesis in (c),
  for example "no descent map from S1's datum to G1ₛ on class X", and it can pass the productivity
  test as a NEW negative finding. Define (c) only as "neither (a) nor (b)". Record the value of
  negative results at question level, where §1.2 already treats a negative as a result.
- **R3. K8's scope.** As written, K8 covers only verdicts under H-ATT. The plain statement of reach
  already says the relational datum `D_I^rel` relabels L as R "by construction". K8 should apply to
  every R verdict at `D_I^rel` as well, so that a positive there requires content beyond the
  L-quotient.
- **R4. When `P` is stated, and H-ATT's consequence.**
  - Class (a) requires `P` "stated before it is applied". It may still be formulated after S2–S4
    have shown which freedoms exist, which leaves room to fit it to them. Either require `P` to be
    named in the S1 note before S2–S4 run, or require that its beyond-the-freedoms consequence be
    checked on material not used to formulate it.
  - H-ATT's stated consequence (observers whose regions carry isomorphic record structures have
    equal data) is close to a restatement of H-ATT itself. Give the Q1d/E3.6 check a stated
    failure condition so that it can fail independently of the definition.
- **R5. Posit (xvi) and the owner gate.** If Q3b finds that a local-gauge positive needs time-
  dependent descriptions that posit (xvi) excludes, the plan should say explicitly that weakening
  (xvi) is put to the owner (§A.50 items 2 and 6) and is not assumed. The §6 stop condition covers
  this generically ("any need for a premise change"), so naming it at Q3b is enough.

### Items checked with no new finding

The revision stays paper-only. It adds no tool, computation or manuscript change. Its procedure is
unchanged apart from the extra control K8, and the size is still proportionate. Every conditional
from the first review is still carried. The new text contains no claim/evidence-boundary errors:
E1.15's "soundness only" and E5.8's P are scoped correctly. Register is unchanged and acceptable.
