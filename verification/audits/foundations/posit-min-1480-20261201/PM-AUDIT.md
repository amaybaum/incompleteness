# POSIT-MIN (#1480): evidence audit for the classification of A2, A3, A4 and A6

**Standing.** Writer's planning record (writer: Claude), revision 1 (revision 0 reviewed: REJECT, targeted revise-and-resubmit;
the one change here is §4 item 7, per finding P8 of that review). Source reading of
`main` and of the Issues and pull requests named below; no computation, no Lean build, no
manuscript, Lean, premise, identifier or registry change, no GitHub write. Nothing is classified
here: this record states what the corpus contains on A2, A3, A4 and A6, what earlier work covered,
and what the companion plan (`PM-PLAN.md`) must therefore do. The classification criterion is fixed
in `PM-PLAN.md` before any per-posit classification is written.

## 0. Header

- **Authorization.** Owner `amaybaum`, #1480 comment 7311093449 (2026-12-01T12:24:44Z), owner's own
  words "Ok let's add another 4", with the confirmed text: "**POSIT-MIN (#1480):** an assumption
  audit of A2–A4 and A6 (foundational posit, model-class restriction or model choice), not a
  retirement programme. Each plan gets one independent review and then comes to the owner for
  execution approval; any computation is listed for separate approval. Independently justified
  provisional hypotheses are allowed under §A.29." The lane was queued with the instruction "Treat
  POSIT-MIN as an assumption audit, not a retirement programme" (#914 comment 7310538625,
  2026-12-01T12:01:54Z). Planning only; Claude is the writer.
- **Planning record.** #1480's planning-status block (Readiness "blocked: prerequisites";
  Authorization "not authorized") predates both decisions. Its prerequisite, the A1 retirement, is
  complete (#1169 comment 7270129153, 2026-11-30T05:55:10Z). Updating the block is planning
  maintenance (§A.45 rule 3) and is not done by this record.
- **Base D.** `main` at `29e3f44b1e624b66fa7e289b5e11afb80cd2019d` (2026-12-01, the merge of
  #1693). `Main:n`, `Sub:n`, `SM:n`, `GR:n`, `Str:n`, `Meth:n` are lines of `papers/Main.md`,
  `Substratum.md`, `SM.md`, `GR.md`, `Structure.md`, `Methodology.md` at D; `ch02:n` is
  `book/ch02-substratum.md`; `FULL:n` is `book/The-Incompleteness-of-Observation-FULL.md`.
- **Governing rules at D.** AGENTS.md on `main`: §A.29, including the substratum bullet ("The
  substratum follows the most basic rules consistent with observation, and no more … What counts as
  'most basic' is fixed by a criterion stated in advance") and "Introduce, then challenge", whose
  text at D adds the three support levels ("mathematical (consistent and productive), physical
  (independently motivated, or with a plausible mechanism) and empirical (supported by observation,
  including observed confirmation of its distinctive predictions)"); §A.50 item 6; the Code Review
  Rules; §A.19; §A.34; §A.41; §A.47. The local working copy of AGENTS.md is older than D and lacks
  the three-level text; D governs.
- **Goal link (§A.47).** #1480, serving §A.29's minimal-substratum rule. This unit decides, for A2,
  A3, A4 and A6, whether OI assumes the condition about physical reality, uses it to define a class
  of models, or selects it for a construction; which results consume it; whether observation forces
  it; and whether a weaker alternative exists. It does not decide which conditions the framework
  keeps. Tier: supporting (provisional); OI–QM reconstruction (#914) keeps the highest priority.
- **Settled, not reopened.** A1 is retired (#1169 comment 7270129153). A5 is a named conditional
  assumption, not a framework premise; ledger item (vii) is removed (#1049 comment 7306540086,
  2026-12-01T09:19:40Z). #1480's A5 bullet ("the linearity of A5 for the selected model, Sub:100")
  is settled by that outcome; A5 enters this unit only where a consumer of A2–A4 or A6 also uses it.

## 1. Statement sites and identifiers

The four conditions are stated in `papers/Substratum.md` §3.1 and carried in Main's posit ledger
(`Main:740`), whose items keep their permanent identifiers.

| Condition | Substratum statement | Main ledger item | Book mirror | Other restatements |
|---|---|---|---|---|
| A2 determinism | `Sub:94` (bijection; two-part status; empirical anchor) | (iii) record preservation, eventual image, REV as alternative | `ch02:78`, FULL mirror | `Str:136`, `Str:274` (§6.2), `Meth:339`, `:345`, `:367–369`, `GR:673`, `GR:679` |
| A3 bounded coupling degree | `Sub:96` | (ix) family form | `ch02:80`, FULL mirror | `Str:136`, `SM:30`, `SM:226`, `GR:673` |
| A4 center independence | `Sub:98` (two senses; their logical independence) | (xi) two clauses | `ch02:82`, FULL mirror | `Str:136`, `SM:56`, `SM:202–210`, `SM:236`, `SM:300–312`, `GR:673`, `Complexity:13`, `:37`, `:117`, `:206`, `:210`, `Computation:13`, `ch10:26`, `:28`, `ch11:8`, `ch18:226`, `:242` |
| A6 background independence | `Sub:102` (covariant interface; not fixed-background invariance; not the state-dependent graph) | (xii) | `ch02:86`, FULL mirror | `Str:136`, `SM:104`, `SM:114–118`, `GR:261`, `GR:673` |

Joint statements: `Sub:104` (sufficiency, not minimality, of A2–A6 with E1–E7 on a finite
substratum; "A4 … and A6 … overlap in physical content"); `Sub:145` (Stage 2 inputs); `Sub:193`
(Theorem 23); `Sub:205–212` (classes excluded "from the outset", including "Intrinsically
stochastic theories (violate A2)"); `Sub:216–223` (status discussion); `Str:140` (A2 "a Level D
commitment"; A3, A4 and A6 "pure class-specific"); `GR:673` (A2–A4 "required for OI's specific
universality-class representative but not for the universality-class-level claims").

**Label collisions (search hazard).** `book/appendix-b-derivations.md:236–254` and `FULL:5915–5933`
label the anomaly conditions (A2)–(A6); `SM:104` names the state-dependent-graph principle
"background independence in the geometric sense", which `Sub:102` and `SM:104` distinguish from
A6. A corpus search for consumers must exclude these by context; the exclusion list is fixed in
`PM-PLAN.md` §4.

## 2. Kernel statements on `main` at D

| Module | Declarations | Content relevant here |
|---|---|---|
| `OIBridge/SubstratumInterfaceAudit.lean` | `A2` (`:87`), `a2_every_substratum` (`:106`) | A2 is `Function.Bijective φ`, and it holds for every substratum of the structure, since `φ` is built as the second-order leap map: within the second-order form of ledger item (xiii), A2 is not an independent restriction |
| same | `A3 (D)` (`:91`), `a3_of_fintype` (`:115`), `A3Family` (`:131`) | A3 is vacuous at one finite lattice; it has content only in family form |
| same | `A4Exact` (`:94`), `A4 (G)` (`:98`), `a4_of_exact` (`:118`) | the kernel states A4's first sense (translation commutation, exactly or up to a gauge parameter); no declaration states its second sense (no explicit self-term) |
| same | module docstring (`:35`) | "configuration-level sourcing consumes nothing of A3–A6" (`obsTheory_rule_independent`) |
| `OIBridge/BackgroundIndependence.lean` | `A6Cov` (`:131`), `a6cov_all` (`:161`), `A6Inv` (`:104`), `A6Glob` (`:111`), `d3b_not_a6inv` (`:213`), `d4b_*` | A6 in its covariant form holds for every link-coupled rule; the link coupling is typed `V →+ V`, so additivity enters through the carrier's type; the fixed-background form `A6Inv` is restrictive and fails on stated witnesses |
| `OIBridge/A6Instantiation.lean` | `pk2b_covariance`, `cx2_unitary_gaugeLink`, `cx3b_complex_not_A1` | the `K = 6` rule packages as a substratum; the complex carrier satisfies the covariance statement and is not a finite substratum |
| `OIBridge/ManuscriptAxioms.lean`, `WaveSubstratumUnbounded.lean`, `HexLatticeGas.lean`, `ReadWriteControl.lean`, `OperationalRigidity.lean`, `StructuralClosure.lean`, `SubstratumInterface.lean`; `verification/lean/OI_Gauge_Certificates.lean`, `OI_Structural_Core.lean` | occurrences of A2, A3, A4 or A6 | not yet read for their role; listed for the consumer trace (`PM-PLAN.md` S1) |

## 3. Prior work and its scope

### 3.1 POSIT-MIN of 2026-11-20 (`verification/audits/foundations/posit-min-20261120/`)

- **What it is.** A preregistered audit (PREREG at `3f93b47e`, AUDIT revised after independent
  review; REVISE at `d8e3f1b7`, ACCEPT WITH NITS at `a4a1e5bb`; merged as #1451 at `5e007555`) of
  the fourteen items of Main's ledger at pin `b9168ef0`. Rows are [W] over [P], [K] and [R]
  inputs; no row is established (its §9).
- **What it covered for the four conditions.** Rows (iii) (A2 in Main's form: KEEP as REP, in the
  REV form; injectivity on registered content forced by O3 and implied by REV), (ix) (A3: KEEP-RES,
  cone growth and §4.6; finite read sets a weaker alternative for the cone, not for bounded growth),
  (xi) (A4: clause 1 WEAKEN to translation commutation on `ℤ^d` per O-A4; clause 2 KEEP-RES as a
  stated choice, wave form only) and (xii) (A6: KEEP as REP under deviation DV-1, with the
  assumption-watch marker that the formal interface types additivity in). Its criterion (PREREG
  §3.3: inclusion order of rule classes; clause types PRE, OBS, REP, RES, CONV) and its observed
  requirements O1–O4 are reusable.
- **What it did not do.**
  1. It did not apply #1480's question. Its typing asks why a clause is in the selected class; it
     does not ask whether OI asserts the clause of physical reality, uses it to define a class over
     which results quantify, or selects it for one construction. CONV and RES each cut across the
     three classes of #1480.
  2. It audited Main's ledger forms, not Substratum's A2–A6 as stated (`Sub:94–102`). A2 at
     `Sub:94` is "determinism", with a two-part status and a matter-wave anchor; Main's item (iii)
     is the injectivity recovery with REV as alternative. The two are not the same clause.
  3. Its consumer trace for these items cited Main, SM, Substratum and the kernel. It did not trace
     Structure (Part I uses A2 as a classification criterion for matrix models, `Str:13–33`,
     `Str:256–274`), Methodology (`Meth:339–369`), GR's universality section (`GR:673–679`), or the
     reach of A4 through the integer lattice rank into Complexity, Computation and book chapters 10,
     11 and 18.
- **What is stale or superseded at D.**
  1. Line pins: the ledger is `Main:740` at D (`Main:732` at its pin); items (ii) and (vii) are
     removed and items (xv) and (xvi) added.
  2. Row (xi)(b) lists A1 "through the finite periodic lattice" (`a1_of_finite`) among A4's
     consumers; after the A1 retirement this is a finite-scope statement, and the A1-exit Q1 record
     (`verification/audits/foundations/a1exit-q1-20261120/RESULT.md`) finds the named consumers
     holding on `ℤ^3`, with conditions on `P` for quotients.
  3. Row (xii)'s marker (additivity typed into A6's interface) was conditional on dropping (vii).
     With A5 a named conditional assumption, the marker is live: the A5 dependency audit records it
     as row R12, effect "N: A6 needs a statement not typed additively"
     (`verification/programmes/substratum/a5-linear-affine-20261104/a5-feas-1049-20261130/A5-DEPENDENCY-AUDIT.md`).
  4. Owner decisions taken on it since (#1454, rows PM-D3, PM-D4, PM-D5) are recorded there and are
     paused (#1454 comment 7047514672: "PM-D3, PM-D4 and PM-D5: paused until the A1-exit effort is
     reassessed").
- **Use here.** Its rows (iii), (ix), (xi) and (xii) are inputs at their stated standing, re-pinned
  to D, with every difference stated. This unit does not repeat its PRE/OBS/REP/RES/CONV typing or
  its KEEP/WEAKEN/FLAG verdicts, and does not revisit its other ten rows.

### 3.2 Other inputs on `main`

| Short name | Path | Bears on |
|---|---|---|
| A5-DEP | `verification/programmes/substratum/a5-linear-affine-20261104/a5-feas-1049-20261130/A5-DEPENDENCY-AUDIT.md` | method template (dependency matrix with effect codes P/N/I, weaker assumption, layer, source); rows R5, R9, R12, R23 touch A3, A4, A6 and A2 |
| O-A4 | `verification/audits/foundations/o-a4-20261120/RESULT.md` | A4's first sense without the finite periodic lattice |
| A1EXIT-Q1 | `verification/audits/foundations/a1exit-q1-20261120/RESULT.md` | consumers of A4's finite clause on `ℤ^3` and on quotients |
| A6 rounds | `verification/programmes/substratum/a6-background-independence/`, `a6-instantiation`, `a6-status-adjudication`; `verification/audits/foundations/a6-covariance-propagation-audit.md` | A6's covariant reading, fixed-background reading, propagation |
| A5-Q3 | `verification/programmes/substratum/a5-linear-affine-20261104/q3-a6-offsets-20261108/` | A6 with affine offsets |

### 3.3 Records off `main`

| Record | Where | Bears on | Classification for this unit (§A.42 item 8, provisional) |
|---|---|---|---|
| OI-GAUGE-UNIFICATION (#1694) | PR #1695, branch `research/gauge-unif-1694-20261201`, head `cf919bedf` | A6 readings `A6-cov`, `A6-inv`, `A6-glob`, `A6-sd` (GAUGE-AUDIT E3.3, E4.4, E4.5); S4 Q4a: a hidden-supported `A6-cov` transformation with transported link data is a Theorem 24(i) instance (K with A steps); Q4b: visible-supported ones are relabellings at the coordinate datum; G4.3 open (redundancy or covariance) | provenance unless #1695 lands before this unit's record; `PM-PLAN.md` §7 fixes the rule |
| EMERGENT-LIN (#1049), NL-DEPTH (#1010) | planning authorized #914 comment 7310538625; no branch or plan found at D | observer-level linearity; cross-level effects | coordination only (`PM-PLAN.md` §7) |

## 4. Facts the plan must account for

These are observations from reading at D. None is a classification.

1. **A2 is automatic in the second-order class.** `a2_every_substratum` makes bijectivity a
   consequence of the second-order form (ledger item (xiii)); A2's independent content lies outside
   that class, at the level of Main's item (iii) (injectivity recovery; REV) and `Sub:94`.
2. **A2 and the representation equivalence.** `Main:82` item (1): on every finite accessible
   horizon, stochastic laws, finite reversible deterministic realizations and fixed-basis
   unitary/Born representations are the same class; `Main:62`: the characterization "does not
   identify nature with a finite reversible substratum". Against this, `Sub:208` lists
   "Intrinsically stochastic theories (violate A2)" among classes excluded "from the outset", and
   `Sub:217` calls A2 "the key ontological commitment". Whether A2 restricts nature, a class of
   models, or a representation is the central A2 question.
3. **A3 has content only in family form** (`a3_of_fintype`; `Main:740` (ix)); its stated warrant is
   a result-need ("Required for locality and the emergence of a coupling graph with well-defined
   dimension", `Sub:96`).
4. **A4 has two senses, stated logically independent** (`Sub:98`, with a witness for each
   direction), and a third role: it supplies the integer lattice rank `d` (`SM:202–210`: "the
   integer `d` therefore enters through A4 as the rank of the translation lattice"), through which
   it reaches the `d = 3` selection and every downstream use of the three-dimensional branch. Only
   the first sense has a kernel predicate. `Sub:98` ends "whether it is independently warranted by
   the observer architecture remains the question flagged in §1"; no such question was found in
   Substratum §1 (`Sub:18–41`) at D. The referent is to be checked before it is routed.
5. **A6 restricts no rule in its stated class** (`a6cov_all`; `Main:740` (xii): "imposes no
   restriction on such a rule"); what it fixes is the link-coupled form with additive link data.
   Its consumers are the local gauge reading (`SM:114–118`, `Sub:163`); `GR:673` states it is not
   required for the partition-geometry results.
6. **Existing classifications to be tested, not presupposed.** `Str:140` (A2 a "Level D
   commitment"; A3, A4, A6 "pure class-specific"); `Sub:216–221` (A2 ontological; A3
   "conventional"; A6 "the standard gauge-theoretic requirement"); `GR:673`; `Meth:345` (A2–A6
   "are restrictions on the class of constructions the reconstruction considers"). These are the corpus's own descriptions; the unit's productivity test compares
   against them.
7. **A defective sentence at `Sub:104`.** At D it reads "… overlap in physical content (A6 promotes
   the symmetry that A4 constrains), Independence of first differences from their base points yields
   the affine result [SM §4.1]. Its operational warrant …". Before the A5 retirement the clause
   after the comma was "and A5 imposes linearity beyond the affine-rule criterion." (preserved in
   `verification/audits/foundations/a1exit-regression-20261121/snapshot.json`). The A5 edit left a
   comma splice. The following sentence ("Its operational warrant …") followed the same sentence
   before the edit, so its reference is unchanged. The comma splice is a wording defect in the A5 retirement's
   scope, routed to #1049, not corrected here.
8. **Main independence.** Main's ledger lists A3, A4 and A6 (items (ix), (xi), (xii)); inside Main
   (ix) is consumed by the cone and §4.6, while (xi) and (xii) are consumed only by the companion
   reconstruction. Whether listing companion premises in Main is an admissible foundational input is
   #1155 row GRF-4 (held, not authorized); this unit records the consumer facts and does not decide
   it.

## 5. Off-`main` references in this record (§A.42 item 8)

- #1480, #914, #1049, #1169, #1454, #1155 comments: owner records and planning records, quoted as
  provenance for authorization and scope; no claim rests on them.
- PR #1695 at `cf919bedf`: provenance; no statement in this record uses its content as support.
