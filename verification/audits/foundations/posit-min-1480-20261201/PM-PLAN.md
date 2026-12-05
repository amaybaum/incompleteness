# POSIT-MIN (#1480): plan for the assumption audit of A2, A3, A4 and A6

**Standing.** Writer's plan (writer: Claude), revision 2: revision 0 reviewed REJECT (targeted
revise-and-resubmit), revision 1 re-checked ACCEPT WITH NITS, nits applied with no further review
cycle; dispositions in §11. Planning only. It awaits the owner's execution approval (#1480 comment
7311093449).
It proposes no change to any premise, manuscript, Lean module, identifier or registry, and no
computation. The evidence audit it rests on is `PM-AUDIT.md` (same directory); base D, line
notation and short names are those of `PM-AUDIT.md` §0 and §3.

**Authorization.** #1480 comment 7311093449 (`amaybaum`, 2026-12-01T12:24:44Z), quoted in
`PM-AUDIT.md` §0: "an assumption audit of A2–A4 and A6 (foundational posit, model-class
restriction or model choice), not a retirement programme."

**Goal link (§A.47).** #1480, serving §A.29's minimal-substratum rule. The unit decides, for each
clause of A2, A3, A4 and A6, its class under the criterion of §2, its consumers, whether
observation forces it, and whether a weaker alternative exists. It does not decide which conditions
the framework keeps, and it is not revised once results are in.

## 1. Question and units of classification

#1480 asks, for each of A2 (determinism/bijection), A3 (bounded coupling), A4 (center
independence) and A6 (background independence), whether it is a **foundational posit** (assumed
about physical reality), a **model-class restriction** (defines which models belong to a class) or
a **model choice** (selected for a particular construction); which results consume it; whether
observation forces it; and whether a weaker alternative exists.

A condition with several clauses is classified clause by clause. The clauses are fixed now, from
the statements at D:

| Clause | Content | Source |
|---|---|---|
| A2.1 | bijectivity of `φ` on a finite representative (the Substratum statement) | `Sub:94` |
| A2.2 | injectivity on states with distinct registered records (record preservation) | `Main:62`, `Main:740` (iii) |
| A2.3 | injectivity for hidden-only differences, empirical prong (doubly stochastic statistics under the uniform prior) | `Main:62`, `Sub:94` |
| A2.4 | restriction to the eventual image, structural prong | `Main:62`, `Sub:94` |
| A2.5 | REV, bimeasurable bijection of a measurable carrier (unspecified cardinality) | `Main:740` (iii), `Sub:94` |
| A3.1 | one degree bound across the family of finite representatives (family form) | `Sub:96`, `Main:740` (ix) |
| A4.1 | translation commutation up to gauge, on `ℤ^d` or a qualified quotient `ℤ^d/P` | `Sub:98`, `Main:740` (xi) |
| A4.2 | the integer lattice rank `d` supplied through A4.1's lattice | `SM:202–210`, `Sub:157` |
| A4.3 | no explicit copy of a site's present value in its update | `Sub:98`, `Main:740` (xi) |
| A6.1 | covariance under site-dependent internal transformations with link data transported (`A6Cov`) | `Sub:102`, `Main:740` (xii) |
| A6.2 | the link-coupled form with additive link data that A6.1 presupposes (`linkF : V →+ V`) | `BackgroundIndependence.lean`; A5-DEP R12 |

`A6Inv`, `A6Glob` and the state-dependent-graph principle (`A6-sd`) are recorded as distinct
conditions that share A6's name (`Sub:102`, `SM:104`); they are not classified as A6. A4.2 and A6.2
are clauses this plan identifies as consumed (`PM-AUDIT.md` §4 items 4, 5); if the trace finds no
consumer that uses either separately from its parent, it is merged back and the merge recorded.

Particular attention (from #1480): A2's two-part status (A2.3, A2.4), A4's two senses (A4.1, A4.3),
and A6's relation to A5 now that A5 is a named conditional assumption (A6.2).

## 2. Classification criterion (fixed before any clause is classified)

### 2.1 Consumers and steps

A consumer is a theorem, lemma, derivation step or stated conclusion in the corpus that uses the
clause in an argument. A result with stages is split into its stages, each a consumer of its own:
Theorem 23 (`Sub:193`) is read as Stage 1 (`Sub:123`), Stage 2(a)–(f) (`Sub:145–163`), Stage 3
(`Sub:175–185`) and the composite statement, and the reconstruction's class (finite substrata with
A2–A6 and the Stage-2 premises) is itself one consumer whose use of each clause is classified like
any other. Within a consumer, the role of a clause is read from the step of the proof that uses it,
not from the hypothesis list: a clause listed but used by no step has no role in that consumer.

### 2.2 Roles, by what the conclusion needs

For a clause C and a consumer R whose conclusion has a physical reading:

- **role N (nature).** R's physical conclusion needs C to be true of the actual substratum: with
  R's other hypotheses held, the conclusion would not follow for a nature none of whose
  representations satisfies C; and no representation theorem at R's scope discharges C (§2.3).
- **role K (class).** R's physical conclusion needs only that nature admit a representation in the
  class defined by C and R's other hypotheses, and the step using C proves a property of every
  member of that class.
- **role M (member).** The step using C selects one member, form or construction from among
  alternatives that satisfy R's other hypotheses and are admissible in the corpus; the conclusion
  that depends on C is a property of the selected construction, not of the class.

**Tie-break between N and K.** A use that needs C is role K only if a cited result discharges C at
R's scope (§2.3), or R's physical reading is confined to the class by a stated scope qualification
whose own warrant is recorded; otherwise an undischarged need is role N. Under this rule the four
calibration expectations of §6 K2 are unchanged: Axiom 2 is undischarged, so N; Stage 1's
finiteness is discharged on finite horizons (`Main:82` item (1), `Main:62`), so K; the Main §3.2
realization and A5 in Stage 2(b) are role M.

Where several steps of R use C, R's role for C is the highest among them (N above K above M). The
composite statement of Theorem 23 and the class consumer of §2.1 have no proof steps of their own:
each takes, for each clause, the highest role among the stage steps that use it, and a clause
listed among their hypotheses but used by no stage step has no role in them.
How the corpus phrases a clause (as a hypothesis, as a "commitment", as "ontological") is not role
evidence. It is recorded as comparison data for S5 (`PM-AUDIT.md` §4 item 6).

### 2.3 Discharge by representation

A role-N use is **discharged** when a cited theorem shows that every observable law within R's
scope has a realization satisfying C (as `Main:82` item (1) does for finite reversible
deterministic realizations on finite horizons). A discharged role-N use is reclassified as role K.

### 2.4 Decision rules

Applied to each clause after its consumer table is complete (S1) and its forcing status (S2) and
weaker alternatives (S3) are recorded, with the outcome stated per consumer and then for the
clause:

- **Foundational posit (FP)** iff at least one maintained consumer gives the clause an
  undischarged role N.
- **Model-class restriction (MCR)** iff the clause is not FP, at least one consumer gives it
  role K, and the class over which the step using the clause quantifies (the clause with the
  hypotheses in force at that step) is non-degenerate: two members are exhibited or cited that
  differ in an observable invariant, that is, whose visible transition laws differ on some finite horizon at a stated interface, or which differ in a stated
  invariant of the emergent description (dimension, dispersion relation, gauge algebra, a conserved
  quantity). Members related only by the listed generators of Theorem 24 are equivalent and do not
  count; inequivalence under the full substratum gauge group is not used, since its completeness is
  open (`Sub:16`). A role-K use over a degenerate class counts as role M.
- **Model choice (MC)** iff no consumer gives the clause role N or (non-degenerate) role K, and a
  member satisfying every consumer's other hypotheses but violating the clause is exhibited, cited
  or stated admissible in the corpus.
- **Mixed.** When consumers differ (for example role K in one stage of Theorem 23 and role M in
  another), the clause's class is the one the rules above give, and the per-consumer roles are
  reported beside it ("MCR; role M in Stage 2(b)"), so that a reader sees which results would
  change if the clause were dropped.
- **Undetermined** iff a consumer's role cannot be read from its proof at D, a non-degeneracy
  witness is not found, or MC's admissible alternative is not found. The missing item is named.
  This is a reportable outcome, not a failure.

A clause that restricts no rule in its stated class (A6.1 by `a6cov_all`) is classified by the
form it fixes, which is then treated as its own clause (A6.2). A classification never rests on a
clause's name or on the corpus's own label for it.

### 2.5 Observation forcing

For a clause C about object X (the substratum dynamics, a selected construction, or an
observer-level description; the object is fixed per clause in S2 and an emergent observation bears
on an ontic clause only through a cited implication, POSIT-MIN marker AW-PM-1), the categories are
tested in this order and the first that applies is recorded:

1. **forced:** a cited implication from an observation to C for X, at a stated layer, with every
   further hypothesis named, traced in the direction observation ⇒ C (§A.34), and a stated
   countercontrol: a model violating C contradicts the observation within the stated class. The
   observation is a raw or direct datum in §A.24's sense; inferred quantities are compared at the
   level of what their pipeline measured.
2. **partly forced:** the observation forces a strictly weaker clause C′, named, and a model in
   `class(C′) \ class(C)` is consistent with it.
3. **observationally idle:** a representation theorem (§2.3) shows that no observation within the
   scope can distinguish C from its negation.
4. **anchored:** the observation motivates C or is consistent with it, and a model violating C is
   consistent with the observation at the stated scope.
5. **not forced:** none of the above.

The following do not count as evidence that observation forces C: compatibility; the
productivity of C (that it yields a wanted result); a derivation of the observation from C (the
converse direction); an observation of the emergent description without a cited descent to X;
a finite search or numerical agreement presented as a universal implication. The observation set is
fixed now: POSIT-MIN 2026-11-20 PREREG §3.1–§3.2 (O1–O4, E1, E2, E4, E6, the homogeneity anchor of
A4, observed non-Markovian memory). The A2 anchor of `Sub:94` (matter-wave interference at
macroscopicity 15.5) is part of O2, whose recorded rule-level reading is carried as an input at its
standing: "the observation constrains the effective quantum dynamics, not ontic bijectivity
(A1-REMAINDER M11)". S2 checks that reading at D rather than adopting it. No observation is added
after S2 begins; one found necessary is recorded as a deviation, with its effect on any verdict
stated.

### 2.6 Weaker alternatives and "most basic"

C′ is **weaker** than C iff `class(C) ⊊ class(C′)` within the same surrounding class, witnessed by
a model in `class(C′) \ class(C)`. "More basic" is this inclusion order (POSIT-MIN 2026-11-20 PREREG
§3.3). For each consumer, C′'s sufficiency is one of: proved (cited, with layer), partial (for named
consumers), none traced, open. The search covers the corpus and literature named with its source; a
candidate not found there is recorded as "may exist" with what would decide it, and is not
constructed by new mathematics in this unit.

### 2.7 Support levels (§A.29, text at D)

For each clause the record states the physical property first, then its representation, and the
support at each of three levels: mathematical (consistent and productive), physical (independently
motivated, or with a plausible mechanism), empirical (supported by observation, including observed
confirmation of distinctive predictions), each with its source. The ability to yield a desired
result is not recorded as physical support.

## 3. Per-posit dependency-audit method

Template: A5-DEP's dependency matrix. One table per condition, one row per consumer, columns:

| # | Result and location | Clause(s) used | How used | Role (N/K/M) | Discharged? | Weaker assumption | Effect of removing the clause (P preserved / N new proof needed / I invalidated as stated) | Layer | Source |

Layers as in the Code Review Rules: [K] kernel-checked on `main`; [EA] exact algebra; [EF]
exhaustive finite computation already on `main`; [P] paper derivation; [N] numerical; [C]
conjecture; [W] this unit's reasoning. A row takes the layer of its weakest link.

Trace procedure, per condition:

1. **Seed.** POSIT-MIN 2026-11-20 rows (iii), (ix), (xi), (xii) and A5-DEP rows R5, R9, R12, R23,
   re-pinned to D; every changed line or consumer recorded.
2. **Corpus search** (§A.19; reading, not computation) over `papers/*.md`, `book/*.md` with the
   FULL mirror, `verification/lean/`, `verification/lean-mathlib/`, and the records cited in
   `PM-AUDIT.md` §3, for the identifier, its names and its paraphrases. The term lists are fixed in
   §4 before the search runs.
3. **Read each hit in context** and keep it as a consumer only when the clause enters an argument;
   mentions, lists of assumptions without use, and mirrors are tallied separately (mirrors are
   checked for agreement with their source, not traced twice).
4. **Transitive closure.** For each consumer, the results that consume it and state a physical
   conclusion are followed until a role-N use is found or the chain ends in a role-K or role-M use;
   for A4.2 this includes the three-dimensional branch's downstream users (Complexity,
   Computation, book chapters 10, 11 and 18).
5. **Kernel rows.** For each Lean declaration, whether the clause is a hypothesis, part of a
   structure's type, or a proved property; `a2_every_substratum`, `a3_of_fintype` and `a6cov_all`
   are read as proved properties of their structures.
6. **Negative claims.** A row stating that a clause has no consumer, or no weaker alternative, cites
   the search terms and scope that support it.

Per-condition questions, fixed now (answered in S1–S4; each may come out either way):

- **A2.** (a) Which clause carries the Substratum's "determinism", given that A2.1 holds for every
  member of the second-order class? (b) Is Sub:208's exclusion of "intrinsically stochastic
  theories" a statement about observed laws, about substrata as models, or about representations,
  given `Main:82` item (1)? (c) Which prong of the two-part status (A2.3, A2.4) do Theorem 23's
  Stage 1 (`Sub:123`) and Structure Part I (`Str:274`) use? (d) Does any consumer use A2 across
  recursive levels (routed to NL-DEPTH if so, §7)?
- **A3.** (a) Which consumers use the family bound and which use only finite read sets? (b) Is any
  consumer's physical conclusion conditional on a family that nature is not shown to form?
- **A4.** (a) The classes of A4.1, A4.2 and A4.3 separately, using the independence witnesses of
  `Sub:98` at their stated layer. (b) Which downstream results consume the integer rank (A4.2), and
  with what role? (c) Is the "question flagged in §1" of `Sub:98` locatable (`PM-AUDIT.md` §4 item 4)?
  (d) Which consumers of A4.3 are substratum-level and which need the observer-level center-free
  condition of `SM:274` instead (the latter routed to EMERGENT-LIN, §7)?
- **A6.** (a) Given `a6cov_all`, which consumers use A6.1 beyond A6.2? (b) Which consumers need
  additive link data (A6.2), and is a covariance statement for non-additive link data stated or
  cited anywhere (A5-Q3's offset laws included)? (c) Which consumers use the complex carrier rather
  than the finite substratum (`cx3b_complex_not_A1`), and does that change the clause's role?

## 4. Search terms and exclusions (fixed now)

- **A2:** `A2`, `determinism`, `deterministic`, `bijection`, `bijective`, `injectiv`, `eventual
  image`, `REV`, `reversib`, `ledger item (iii)`, `item (iii)`.
- **A3:** `A3`, `bounded coupling`, `bounded degree`, `bounded-degree`, `degree bound`, `finite read
  set`, `item (ix)`.
- **A4:** `A4`, `center independen`, `centre independen`, `center-free`, `self-term`, `self-weight`,
  `translation`, `periodic-lattice`, `lattice rank`, `integer rank`, `\mathbb{Z}^d`, `item (xi)`.
- **A6:** `A6`, `background independen`, `covarian`, `gaugeLink`, `linkF`, `A6Cov`, `A6Inv`,
  `A6Glob`, `item (xii)`.
- **Range forms, for every condition:** `A1–A6`, `A2–A6`, `A2–A5`, `A2–A4`, `A3–A6`, `A3–A5`,
  `A3–A4`, `A4–A6`, `A2–A4 and A6`, `A3–A4 and A6`, each with an en dash and with a hyphen, and the
  forms written with "to" or "through". A hit through a range is a candidate consumer of every
  condition the range covers, and is read in context for each (§3 step 3).
- **Exclusions by context, each excluded hit listed:** the anomaly conditions (A2)–(A6) of
  `book/appendix-b-derivations.md` and the FULL mirror; the state-dependent-geometry principle of
  `SM:104` and its mirrors; `A4`, `A6` and similar strings that are not these identifiers
  (paper sizes, appendix labels, row identifiers of other records).

## 5. Steps

All steps are paper-only source reading at D. No step runs code; the corpus search of step 2
uses repository search, which is reading.

| Step | Work | Output |
|---|---|---|
| S0 | Re-pin `PM-AUDIT.md` §1–§2 to the execution base if `main` has moved; list every changed line among the statement sites; confirm A1 and A5 outcomes unchanged; state whether `Str:136`, which lists "(A5) Linearity of the update" among the conditions of the finite OI class while `Str:140` omits A5, is consistent with A5 as a named conditional assumption, and route it to #1049 if not (no correction here) | pin note |
| S1 | Consumer trace per §3, all four conditions | one dependency table per condition |
| S2 | Object fixing and observation forcing per §2.5, per clause | forcing table with countercontrols |
| S3 | Weaker alternatives per §2.6, per clause and consumer | alternatives table |
| S4 | Consumers split into steps, roles, discharge and decision rules (§2.1–§2.4); support levels (§2.7); controls (§6) | per-clause classification with the rule that admitted it |
| S5 | Comparison with the corpus's own labels (`PM-AUDIT.md` §4 item 6) and with POSIT-MIN 2026-11-20; findings; owner decision points (proposals only) | result record |

The result record states, per clause: statement sites and mirrors; consumers with roles; forcing
status; weaker alternatives with sufficiency; support levels; classification and the rule that
admitted it; findings routed with their accountable Issue.

**Productivity test (§A.31), fixed now.** The unit is productive iff it records at least one of: a
clause whose classification under §2 differs from the corpus's description of it; a consumer that
uses a clause in a stronger form than the clause as stated, or a clause stronger than every
consumer needs, located with evidence; a weaker alternative with cited sufficiency that the corpus
does not name. Otherwise the outcome is recorded as a relabelling, which is a valid outcome.

## 6. Controls

A classification is reported only if every control passes; a failed control voids the
classifications it bears on, and the failure is reported with its cause.

- **K1 (no edit).** The unit's diff touches only its own record directory.
- **K2 (calibration of the rules).** The rules of §2, applied without change, must return the
  expectations below. Each is fixed now with the content reason for it, so that a failure is
  informative; if a rule returns something else, the criterion is defective for that class and the
  classifications in that class are void. No calibration item is the subject of a pending owner
  decision.
  - *FP:* Axiom 2, recurrence (`Main:740` (i)). Reason: its consumers' physical conclusions
    (observed non-Markovian memory, P-indivisibility of observed statistics, every multi-time
    statement) concern successive registrations of the actual observer and need differentiation to
    recur in nature; the representation equivalence of `Main:82` item (1) is stated on finite
    accessible horizons, so it presupposes successive moments and cannot discharge the clause; the
    single-moment countermodel of `Main:36` shows the clause is not derivable. The label "owned as a
    posit" is not used.
  - *MCR:* the finite-substratum scope of Theorem 23 in Stage 1 (`Sub:123`, `Sub:193`). Reason: the
    stage's conclusions need only that nature admit a finite representative of the stated kind; the
    stage quantifies over finite substrata satisfying E1–E3 and A2, which include members with
    different visible laws on a finite horizon.
  - *MC, whole clause:* the displayed realization of `Main:740` (xiii), `q = 2` with `F` the
    nearest-neighbour sum, as used by Main §3.2's channel results (Lemma 2, `Main:308`; Corollaries 1
    and 2, `Main:320–326`). Reason: those steps compute the channel of that one realization; other
    second-order local rules satisfy the remaining hypotheses and are admissible (`Main:328`; item
    (xiii) with general `F`).
  - *Role M inside Theorem 23:* A5 in Stage 2(b) (`Sub:159`). Reason: the step selects the wave form
    from the center-free, isotropic, nearest-neighbour second-order rules; nonlinear members satisfy
    the step's other hypotheses and are admissible (#1049 comment 7306540086). This item checks that
    role M is reachable inside the reconstruction theorem. A5's own status is settled and is not
    reclassified.
- **K2′ (no prejudgement of PM-D4).** The nearest-neighbour range (x) is not a calibration item,
  since #1454 PM-D4 (paused) proposes classifying it, with A4's no-self-input clause, as a model
  choice. A4.3 is audited under the same rules as every other clause; see owner question OQ-1
  (§10).
- **K3 (search completeness and label collisions).** Every hit excluded under §4 is listed with
  its reason; a consumer found only after an exclusion, or only through a range form, is revisited
  and the search terms that missed it are recorded.
- **K4 (agreement with prior work).** Each difference from POSIT-MIN 2026-11-20 rows (iii), (ix),
  (xi), (xii), from O-A4, from A1EXIT-Q1 and from A5-DEP rows R5, R9, R12, R23 is stated with its
  cause: text changed at D, new evidence, or a different question. None is overridden silently.
- **K5 (direction).** Every forcing claim and every equivalence used is traced one direction at a
  time (§A.34); a countercontrol is stated for every "forced".
- **K6 (pressure on favourable readings, §A.31).** Every FP classification and every "forced" or
  "partly forced" status is restated with the strongest objection found before it is recorded.

## 7. Coordination

| Item | Its scope | This unit's boundary |
|---|---|---|
| #1694 OI-GAUGE-UNIFICATION (PR #1695) | A6 readings and their gauge-theoretic status; S4: hidden-supported `A6-cov` transformations are Theorem 24(i) instances; G4.3, whether `A6-cov` transport is a redundancy or a covariance | This unit classifies A6.1 and A6.2 as clauses; it does not re-derive S4 or decide G4.3. #1695's content is support for a row only if #1695 has landed on `main` before this unit's record lands; otherwise it is cited as provenance and the row rests on `BackgroundIndependence.lean` and `A6Instantiation.lean` on `main` (§A.42 item 8) |
| EMERGENT-LIN (#1049) | exact and approximate emergence of linear observer-level dynamics from nonlinear rules | Observer-level center-freedom (`SM:274`) and any observer-level linear lift are routed there; this unit records where an A4.3 or A6.2 consumer needs them and does not assess descent |
| NL-DEPTH (#1010) | interactions between recursive substratum levels | Any consumer that uses A2 or A3 across levels (deep sectors, inverse limits) is routed there with its location; this unit classifies the single-level clauses |
| #914 (OI ↔ QM) | the OI–QM dependency index and its L-edges; highest priority | The index is read as an input for A2's consumers in Main §2–§3.4; no edge is changed. Under §A.47 item 2 this supporting unit does not displace #914 work |
| #1454 PM-D3, PM-D4 (paused) | ledger correction for (vi) and (xi); classify (x) and A4's no-self-input clause as model choices "after auditing all dependent results" | This unit's A4.3 trace is the dependent-results audit PM-D4 names; whether it discharges that precondition is an owner decision. A4.3's classification bears on PM-D4's proposal: OQ-1 (§10). (x) is not classified here. No ledger correction is made here |
| #1155 GRF-4 (held) | whether Main's listing of companion premises is an admissible foundational input | Consumer facts bearing on it are recorded and routed; not decided |
| #1065 A6-LABEL (owner questions) | whether the physical substratum is the packaged carrier | Not decided; A6 rows state the carrier they concern |
| #1049 (A5) | the A5 retirement's wording | The `Sub:104` sentence (`PM-AUDIT.md` §4 item 7) is routed there |

## 8. Non-goals

- No posit is adopted, withdrawn, weakened, strengthened, replaced or reinstated; any such proposal
  goes to the owner and needs separate approval under §A.50 item 6, judged by §A.29's Layer-0 test.
- No manuscript, Lean, registry or ledger change, and no identifier change (§A.30, §A.48 item 3).
- Not a retirement programme: the outcome for a clause is a classification with evidence, not a
  plan to remove it.
- No computation. No candidate check in this plan needs one; if execution finds that a decision
  turns on one (for example, exhibiting a covariance statement for non-additive link data), the
  check is described and put to the owner, and the clause is recorded as undetermined meanwhile.
- A1 and A5 are not reclassified; items (i), (iv)–(vi), (viii), (x), (xiii)–(xvi) and A5 enter
  only as calibration items (§6 K2) or as co-hypotheses of a consumer. The range (x) is not
  classified (§6 K2′).
- No new premise, mechanism or selection principle. An independently justified provisional
  hypothesis (§A.29) is not needed for an audit and is not introduced.

## 9. Procedure and limits (§A.41)

- **Reviews.** Two independent non-author reviews in all: the plan review and the result review.
  The plan review covers this plan and `PM-AUDIT.md` before the owner's execution approval:
  revision 0 was reviewed (REJECT, targeted revise-and-resubmit), the reviewer's check of revision 1
  was confined to the diff (ACCEPT WITH NITS), and its nits are applied in revision 2 with no
  further cycle (§11). The result review covers the result record before any use of it or any
  proposal to land it. No further review cycles unless a review finds a defect in
  the candidate.
- **Writer.** Claude, single writer. Records, when execution is approved, go to
  `verification/audits/foundations/` in a directory of this unit's own (§A.36), on a guiding draft
  pull request linked to #1480 (§A.43); landing needs a separate owner decision (§A.45 rule 7).
- **Stop conditions.** A failed control (§6); a provenance anomaly (§A.26); a question that needs a
  computation, a premise change or a manuscript edit; a conflict with another writer's open work on
  the same files. Each stops the affected step and goes to the owner.
- **Cost.** Paper reading only; no agents beyond the writer and the two reviews (plan and result); no CI runs beyond
  the automatic ones on the draft pull request.

## 10. Owner questions

- **OQ-1 (overlap with #1454 PM-D4).** #1480 asks for A4's two senses, so A4.3 (no explicit
  self-term) is in scope. PM-D4, paused, proposes classifying the same clause as a model choice
  "after auditing all dependent results". Options: (a) the unit reports A4.3's consumer trace only
  and leaves A4.3 unclassified until PM-D4 resumes; (b) the unit also reports A4.3's classification
  under §2, labelled as an input to PM-D4, with no ledger or manuscript change, PM-D4's decision
  staying with the owner. The plan proceeds under (b) unless the owner chooses (a) with the
  execution approval.
- **Note to OQ-1.** The calibration item A5 in Stage 2(b) (§6 K2) and A4.3 are used in the same
  step (`Sub:159`), which selects the wave form from one candidate set. A role-M result for A5 there
  makes the same reading of A4.3's Stage 2(b) use likely. This does not settle A4.3's class, which
  also depends on its other consumers (observer-level center-freedom at `SM:274`, Corollary 1b,
  Theorem 1), and it does not prejudge PM-D4.

## 11. Disposition of the independent review of revision 0

| Finding | Disposition | Where |
|---|---|---|
| P1 (MC unreachable through Theorem 23) | Accepted. Consumers are split into steps and Theorem 23 into its stages, with its class treated as one consumer (§2.1); roles are read from the step that uses the clause; MC requires no N and no non-degenerate K; mixed outcomes are reported per consumer (§2.4). K2 adds a role-M calibration inside Theorem 23 (A5 in Stage 2(b)) | §2.1, §2.4, §6 K2 |
| P2 (role N defined by wording) | Accepted. N and K are defined by what the physical conclusion needs, with discharge by representation (§2.2, §2.3); corpus phrasing is comparison data for S5 only. Axiom 2's FP expectation is restated with a content reason | §2.2, §2.3, §6 K2 |
| P3 (non-degeneracy via Theorem 24) | Accepted. Inequivalence is by an observable invariant (visible laws on a finite horizon, or a stated emergent invariant), on the class over which the consuming step quantifies; relation by the listed generators counts as equivalence; the full group's completeness is open (`Sub:16`) | §2.4 |
| P4 (range forms) | Accepted. Range forms added for every condition; K3 revisits consumers found only through a range | §4, §6 K3 |
| P5 (MC calibration overlaps PM-D4) | Accepted. (x) removed from the calibration; the whole-clause MC calibration is Main §3.2's displayed realization; the A4.3 overlap is put to the owner as OQ-1 | §6 K2, K2′, §7, §10 |
| P6 (forcing precedence; O2 reading) | Accepted. Categories are tested in a fixed order (forced, partly forced, observationally idle, anchored, not forced); the A2 anchor is folded into O2, and O2's recorded rule-level reading is quoted as an input to be checked | §2.5 |
| P7 (control quality) | Addressed through P1, P2 and P5 | §6 |
| P8 (Sub:104 antecedent claim) | Accepted. Only the comma splice is recorded as a defect | `PM-AUDIT.md` §4 item 7 |
| P9 (Str:136 A5 listing) | Accepted. Added to S0, routed to #1049 if inconsistent, not corrected here | §5 S0 |

Re-check of revision 1: ACCEPT WITH NITS. Its nits are applied in revision 2 with no further review
cycle.

| Finding | Disposition | Where |
|---|---|---|
| T1 (N and K overlap except through discharge) | Accepted. Tie-break stated: a needed use is K only if discharged at R's scope or confined to the class by a stated scope qualification with recorded warrant; otherwise N. The four calibration expectations are re-confirmed unchanged under it | §2.2 |
| T2 (role inheritance for the composite and class consumers) | Accepted. Each takes, per clause, the highest role among the stage steps that use it; listing alone confers no role | §2.2 |
| T3 (A5 and A4.3 share Stage 2(b)) | Accepted. Note added beside OQ-1 | §10 |
| T4 ("two reviews") | Accepted. Stated as the plan review and the result review | §9 |
