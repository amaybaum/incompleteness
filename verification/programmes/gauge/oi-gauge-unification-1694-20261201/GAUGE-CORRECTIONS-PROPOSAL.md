# OI-GAUGE-UNIFICATION (#1694): consolidated correction proposal for findings F1–F7 (revision 2)

## 0. Standing

- **Status.** Proposal only. WIP / UNVERIFIED, model-written. Revision 2, answering the review
  `GAUGE-S5-REVIEW.md` (proposal: REJECT; findings 10–15); the disposition is §9. No manuscript,
  book, census or kernel file is edited, as required by the instruction "No manuscript corrections are
  authorized yet" (#1694 comment 7309074522). Each item is for the owner's decision. An adopted item
  is applied as its own scoped change under AGENTS.md §A.25, §A.27 and §A.30, with mirrors and
  regenerated `.tex`/`.pdf` artifacts in the same change.
- **Instruction.** The owner's instruction is to "prepare a consolidated correction proposal" (as
  relayed for #1694). Findings F1–F7 are those of `GAUGE-AUDIT.md` §3, with the bearing of S1–S5
  stated where it changes the proposal.
- **Goal link (§A.47).** Housekeeping of #1694's findings: the correction of unsupported or
  inconsistent statements (§A.47 item 2).
- **Grep basis.** Corpus-wide `git grep` over `papers/*.md` and `book/*.md` (and the `.tex` sources
  where stated) at `main` `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`. `main` had not moved when this was
  checked. Book mirrors were confirmed byte-identical, line for line, between `book/ch*.md`,
  `book/glossary.md` and `book/The-Incompleteness-of-Observation-FULL.md` (line hashes) where
  listed. The adopting change regenerates every affected `.tex` and `.pdf` with
  `sh ./build.sh <papers…> --book`.
- **Anchors (§A.25 step 2).** For the Standard Model group the most careful maintained statement is
  `SM:1394` and `SM:1400`, with `SM:344` (Theorem 5's scope paragraph). Conditionally on H-link with
  its single-copy clause and H-cust, "SU(3) × SU(2) × U(1) with multiplicities (3, 2, 1), whose
  reduction from the stabilizer U(3) × U(2) × U(1) of Theorem 5 carries the amplitude-scale-gauge and
  background-independence premises of §4.6, a specified charged matter action and the further physical
  input of Proposition 14a (§4.9)". F1 and F2 propagate from this anchor.
- **Minimality.** Each proposed wording changes only the phrase that carries the defect, plus a
  sentence whose support the change removes. It keeps voice and structure (§A.25, "Minimum necessary
  manuscript changes"). Paper text is in the technical register (§A.32–§A.33).

## F1. Book Level-2 wording omits the Level-2 conditions

- **Defect.** "It follows from the substratum construction (Stage 2)" states the SM gauge group
  without the conditions of the anchor.
- **Sites.**
  - `book/ch02-substratum.md:164`, mirrored byte-identically at `book/The-Incompleteness-of-Observation-FULL.md:796`;
  - `book/The-Incompleteness-of-Observation-FULL.tex:3552` carries the defect and is regenerated.
    `FULL.tex:3572` and `:3885` are the conditional mirrors of `ch02:170` and `ch02:214`; they need
    no change and are regenerated with the file.
  - Related, already conditional (no change): `ch02:170` (= `FULL:802`), `ch02:214` (= `FULL:846`).
- **Proposed wording.** Replace "It follows from the substratum construction (Stage 2) and acts on
  internal components within the blocks of the equivariant condensate $\Sigma$." with: "Conditionally
  on H-link with its single-copy clause and H-cust, it follows from the substratum construction
  (Stage 2): its reduction from the stabilizer $\mathrm U(3)\times\mathrm U(2)\times\mathrm U(1)$ of
  the equivariant condensate $\Sigma$ carries the amplitude-scale-gauge and background-independence
  premises, a specified charged matter action and the further physical input of [SM] Proposition 14a.
  It acts on internal components within the blocks of $\Sigma$."
- **Reason.** The anchor `SM:1394`/`SM:1400` (with `SM:344`) carries these conditions, and the book
  sentence states the result without them.

## F2. The SM group stated as the condensate stabilizer without its conditions

- **Defect.** Theorem 5 gives the stabilizer `U(3)×U(2)×U(1)` under H-link and H-cust. The anchor
  states the further premises of the reduction to the SM group. The sites below give the group "from
  the stabilizer" without them.
- **Sites.** `papers/Substratum.md:393`, `:395`; `book/ch02-substratum.md:200` (= `FULL:832`);
  `book/glossary.md:75` (= `FULL:6568`).
- **Proposed wording.**
  - `Sub:393`: replace "with the Standard Model gauge group from the stabilizer of the equivariant
    condensate ([SM, §4.4], Theorem 5)" with "with, conditionally on H-link and H-cust, the stabilizer
    $\mathrm U(3)\times\mathrm U(2)\times\mathrm U(1)$ of the equivariant condensate ([SM, §4.4],
    Theorem 5), whose reduction to the Standard Model gauge group carries the premises stated at
    [SM, §4.4] and [SM, §8.3]: the amplitude-scale-gauge and background-independence premises, a
    specified charged matter action and the further physical input of [SM] Proposition 14a".
  - `Sub:395`: replace "obtained from the stabilizer of the equivariant condensate" with "obtained,
    under the conditions stated in the preceding paragraph, from the stabilizer of the equivariant
    condensate".
  - `ch02:200` (= `FULL:832`): replace "gives the Standard Model gauge group from the stabilizer of
    the equivariant condensate" with "gives, conditionally on H-link, H-cust and the further premises of
    the reduction (§2.5, Level 2), the Standard Model gauge group from the stabilizer of the
    equivariant condensate".
  - `glossary.md:75` (= `FULL:6568`): replace "Conditionally on H-link, the framework derives this
    gauge group from the stabilizer of a cubic-equivariant condensate" with "Conditionally on H-link
    with its single-copy clause and H-cust, the framework obtains this gauge group from the stabilizer
    of a cubic-equivariant condensate, the reduction carrying the amplitude-scale-gauge and
    background-independence premises, a specified charged matter action and the further physical
    input of [SM] Proposition 14a".
- **Reason.** Propagation from the anchor (`SM:344`, `SM:1394`, `SM:1400`). `Sub:294`'s shorter form
  ("with the physical carrier and the specified charged action") is a summary; the sites above state
  the group as derived and so carry the full list.
- **Cross-references.** "[SM, §8.3]" is the subsection containing `SM:1394`/`SM:1400`.
  The book cross-reference "§2.5, Level 2" points to the F1 sentence at `ch02:164`.

## F3. The emergent analogue of the Level-3 families

- **Defect.** `Sub:395` says hidden-sector relabelling has "no analog in the emergent description",
  while `Str:662` names a hidden-sector unitary as the algebraic counterpart of generator (i), and
  non-minimality as the counterpart of generator (iii). Both counterparts sit at the level of the
  dilated representation. At the emergent visible-sector levels the statement is supported for family
  (i): S1's hidden permutations meet G1ₛ's visible diagonal only in the identity (S2 Proposition
  4.2(e)), and map trivially to Theorem 5's stabilizer for observer-level objects built from the data
  (S4 Proposition 5.1). So the phrase is true once scoped, and the item stays.
- **Sites.** `papers/Substratum.md:395`, and `papers/Substratum.md:292`, which uses the same phrase
  ("includes transformations with no analog in the emergent description (deep-sector enlargement, and
  alphabet change …)"). `ch02:162` (= `FULL:794`) says "no analog at lower levels", already scoped to
  Levels 1–2, so no change.
- **Proposed wording.** At `Sub:395` and `Sub:292`, replace "with no analog in the emergent
  description" with "with no analog among the emergent visible-sector freedoms (for hidden-sector
  relabelling and deep-sector enlargement, the dilation-level counterparts are the hidden-sector
  unitary and non-minimal enlargement, [Structure] §9.3)". The lists of families are unchanged. At
  `Sub:292`, whose list does not include hidden-sector relabelling, the parenthetical applies to
  deep-sector enlargement; the same text is used at both sites for consistency, and alphabet change
  is given no dilation-level counterpart.
- **Reason.** Scoping keeps the true statement and removes the conflict with `Str:662`. The two sites
  use one phrase, and both take the same scope for consistency.

## F4. Symmetry stated as redundancy, with an unargued converse

- **Defect.** `Main:264` argues that factorization-preserving symmetries descend to symmetries of
  `Ĥ_eff`, then asserts that the visible-internal ones "are precisely the gauge symmetries of the
  emergent description". It then dismisses the degeneracies they protect as gauge.
  - A symmetry maps a state to a different state with the same dynamics; it is not a redundancy (S2
    §3.4, kind Y; S5 map M5).
  - "Precisely" asserts a converse that is not argued (§A.34).
  - The next sentence ("Gauge degeneracies correspond to physically equivalent states and do not
    affect the phase-locking argument") rests on the identification. Without it, a degeneracy that a
    non-abelian visible symmetry forces is a failure of the lemma's hypothesis (G1). It is not
    physically equivalent data.
- **Sites.** `papers/Main.md:264`, the parenthetical and the sentence after it; `papers/Main.tex:1961`
  regenerated. The phrase "gauge-inequivalent transition data" occurs nowhere else in `papers/` or
  `book/`, and no book mirror of this passage was found.
- **Proposed wording.**
  - Replace "are precisely the gauge symmetries of the emergent description. Gauge degeneracies
    correspond to physically equivalent states and do not affect the phase-locking argument, which
    operates on gauge-inequivalent transition data.)" with "act as symmetries of $\hat H_{\text{eff}}$.
    The partition does not lift the degeneracies they protect, and for those degeneracies (G1)
    remains a hypothesis of the phase-locking lemma.)"
  - In the following sentence, replace "$\hat{H}_{\text{eff}}$ satisfies G1 (non-degenerate spectrum)
    not by typicality" with "$\hat{H}_{\text{eff}}$ satisfies G1 (non-degenerate spectrum) with
    respect to the degeneracies those symmetries would protect, not by typicality".
- **Reason.**
  - The descent argument supports "act as symmetries" and no more.
  - The phase-locking lemma assumes (G1) (`Main:232`). Degeneracies that a factorization-preserving
    symmetry protects are not removed by calling the symmetry gauge.
  - The review suggested "The degeneracies they protect do not affect the phase-locking argument".
    That sentence would assert what (G1) excludes, so the proposal states the hypothesis instead.

## F5. "Group" and the quotient

- **Defect.** Family (iii) changes the carrier, so the families' composites, as maps of
  configurations, form a category of carrier maps, not a group on one carrier (S1 Q1b, reviewed). The
  corpus uses `𝒢_sub` in two senses:
  - the exhibited families (`Sub:249`, "the representative freedoms denoted by
    $\mathcal{G}_{\text{sub}}$");
  - the observable-preserving transformations, whose quotient is observational equivalence:
    - `Meth:351`: "the transformations relating distinct constructions that produce identical
      observables";
    - `Sub:300`: "defined by the condition that all observables are preserved";
    - `ch02:136` (= `FULL:768`) and `ch03:84` (= `FULL:947`): "defined by the observability
      condition";
    - `ch19:234` (= `FULL:5306`).

  The Layer-0 statements `SM:1394` and `SM:1400` ("properties of the equivalence class") use the
  second sense. By S1 Proposition 4.4 the relation the families generate is strictly finer than
  observational equivalence at the coherent-channel datum, so the two senses give different classes.
- **Proposal: define the quotient by observational equivalence.** At the end of the first paragraph
  of Substratum §4 (`Sub:249`), add:

  > "Here $\mathcal G_{\text{sub}}$ denotes the data-preserving permutations of the representatives
  > at the specified interface, and $[(S,\varphi)]/\mathcal G_{\text{sub}}$ denotes the classes of
  > $\sim$. The families of Theorem 24 are contained in $\mathcal G_{\text{sub}}$ through the
  > permutations their instances induce (for family (iii), the exchange of a representative and its
  > decoupled enlargement); as maps of configurations their composites compare different carriers
  > (family (iii)) rather than act on one carrier, and whether they generate $\sim$ is open."

  Mirror it at the corresponding paragraph of `ch02` §2.5 (`ch02:132`) and in `FULL`.
- **Why "permutations".** Family (iii), as a map `x ↦ x⊗A` on the set of representatives, is
  injective but not surjective; admitting such maps as elements would make `𝒢_sub` a monoid, not a
  group. The exchange of `x` and `x⊗A` is a data-preserving permutation, which makes `Sub:251`
  ("contains the independent families") and `Comp:254` ("includes … decoupled ancillary
  enlargement") correct in a stated sense.
- **Why this reading.**
  - It keeps every existing use correct as written: "group" (the data-preserving permutations of the
    set of representatives form a group, whose orbits are exactly the `∼`-classes), "partitions …
    into equivalence classes" (`Comp:254`, `ch14:234` = `FULL:3836`), the quotient notation (`Sub:36`,
    `SM:1372`, `SM:1394`, `SM:1400`, `Str:56`, `Str:167`, `ch02:126`, `ch02:132`) and the definitional
    sites listed above.
  - It changes no Layer-0 statement.
  - It is consistent with F6, and with "whether they exhaust is open" at `Sub:276`.
  - The alternative, defining the quotient by the generated relation, would change which classes the
    Layer-0 statements describe (§A.48 item 2), and is not proposed.
- **Owner question, if the reading is not accepted.** If the owner prefers `𝒢_sub` to name the
  exhibited families only, the quotient sites (`Sub:36`, `SM:1372`, `SM:1394`, `SM:1400`, `Str:56`,
  `Str:167`, `Str:258`, `Str:314`, `ch02:126`, `ch02:132`, `ch03:34`, `ch09:36`, `ch19:234`) need a
  separate review of which statements remain true for the finer classes.
- **The word "group" elsewhere.** No change is proposed at `Sub:139`, `Sub:191`, `Meth:353` ("contains
  three families"), `Comp:254`, `ch14:234`, `ch02:162` or `ch03:98`; under the definition above each
  is correct.

## F6. Completeness read as classification

- **Defect.** Several Methodology sentences read Theorem 24 as having classified the observable-
  preserving transformations. Completeness is stated open at `Meth:351`, `Meth:355`, `Sub:276` and
  by kernel `ST3_pairC`. S1 Proposition 4.4 shows that, at the coherent-channel datum, the exhibited
  families do not exhaust observational equivalence on finite bijective realizations (kernel inputs
  `ST4_pairC`, `pairC_wordTraces`).
- **Naming.** The name "gauge-classification theorem" is kept everywhere (12 occurrences in
  `papers/Methodology.md`, including the §11 heading at `Meth:349`; 1 in `papers/Complexity.md`).
  Methodology uses it consistently together with "whose completeness is open" (`Meth:13`, `:33`,
  `:283`, `:355`, `:357`, `:433`, `:453`, `:569`). Only completeness readings are corrected.
- **Complete site list (fresh grep).** The grep covered "gauge-classification", "classified by",
  "classified gauge", "constructively classified", "classifies transformations", "observability
  condition", "preserving all observables" and "all observables are preserved", over `papers/*.md`
  and `book/*.md`.

  | Site | Text | Disposition |
  | --- | --- | --- |
  | `Meth:473` (1) | "the substratum gauge group, classified by the gauge-classification theorem," | change to "the substratum gauge group, whose generators the gauge-classification theorem exhibits," |
  | `Meth:473` (2) | "the theorem classifies transformations that preserve every observable" | change to "the transformations the theorem exhibits preserve every observable at the specified interface, and whether they exhaust such transformations is open" |
  | `Meth:485` | "given the substratum gauge group classified by Part II" | change to "given the substratum gauge group exhibited in Part II" |
  | `Meth:489` (1) | "a constructively classified gauge group" | change to "constructively exhibited gauge generators" (under F5 the group is defined, not constructed; its generators are exhibited) |
  | `Meth:489` (2) | "the gauge group classified by the gauge-classification theorem" | change to "the gauge group whose generators the gauge-classification theorem exhibits" |
  | `Meth:359` | "because the gauge group relates all representatives to identical observables" | change to "because representatives in the class have identical observables; the exhibited families relate some of them, and whether they relate all is open" |
  | `Meth:571` | "the equivalence class and the classified gauge freedom" | change to "the equivalence class and the exhibited gauge freedom" |
  | `Meth:43`, `:323`, `:349` | the name only | no change |
  | `Meth:357` | "The gauge-classification theorem concerns a finite substratum … posed as a finite classification, whose completeness is open" | no change: qualified in place |
  | `Meth:427` | "The reconstruction and gauge-classification theorems say there is no such further fact: within the equivalence class the choice of representative is, provably, without empirical content" | **owner option (R-5).** (A, recommended) narrow: "There is no such further fact: within the equivalence class the choice of representative is, by the definition of the class, without empirical content; the reconstruction theorem fixes the class, and the gauge-classification theorem exhibits families relating some of its representatives." (B) keep: under F5 the fact holds by definition of the class; the sentence credits the theorems with it, which is acceptable only as attribution of the class and its exhibited structure, not as a claim that Theorem 24 establishes it for all representatives |
  | `Meth:433`, `:453` | name, with "whose completeness is open" / "up to the open exhaustiveness" | no change: qualified in place |
  | `Meth:477` | "The structural form is the one the framework's gauge-classification theorem identifies" | no change: it names the kind of incompleteness the theorem exhibits; no exhaustiveness is asserted |
  | `Meth:479` (1) | "the gauge-classification theorem establishes that observation, structurally, cannot reach the substrate's gauge equivalence class" | **owner option (R-5).** (A, recommended) narrow: "observation, structurally, cannot distinguish representatives within the substrate's gauge equivalence class, and the gauge-classification theorem exhibits families relating some of them". (B) keep: true for the class of observational equivalence (F5) by definition; Theorem 24 itself establishes it only for representatives related by its exhibited families |
  | `Meth:479` (2) | "in a way the gauge-classification theorem makes precise" | no change: no exhaustiveness asserted |
  | `papers/Complexity.md:214` | "not an all-observations gauge-classification theorem" | no change: already correct |
  | `Sub:300`; `ch02:136` (= `FULL:768`); `ch03:84` (= `FULL:947`) | "defined by the condition that all observables are preserved" / "defined by the observability condition" | no change, conditional on F5 (they define the equivalence class by observational equivalence, the reading F5 adopts); otherwise revision 1's wording: `Sub:300` "whose exhibited families preserve the specified data (completeness open, above)"; `ch02:136`, `ch03:84` "whose exhibited families preserve the specified data; completeness is open" |
  | `ch19:234` (= `FULL:5306`) | "the transformations preserving all observables of $(S,\varphi)$" | no change, conditional on F5 (the definition F5 adopts; it does not claim that Theorem 24 exhausts it); otherwise revision 1's wording: "generated by the families of Substratum Theorem 24, which preserve the specified fixed-interface data; whether they exhaust the observable-preserving transformations is open" |
  | `Str:330` | "OI's gauge group $\mathcal{G}_{\rm sub}$ classifies observationally-equivalent substrata within OI's structural class" | no change, conditional on F5 (the orbits of `𝒢_sub` are the `∼`-classes); otherwise "relates some observationally-equivalent substrata within OI's structural class" |
  | `Meth:435` | "up to gauge — up to a classified equivalence —" | no change, conditional on F5 (the equivalence is `∼` at the specified interface); otherwise "up to a specified equivalence" |
  | `Meth:437` | "the gauge group classifying its representatives" (the same paragraph states that exhaustive classification is open) | no change, conditional on F5 (the group's orbits are the classes); otherwise "the gauge group relating its representatives" |

- **Surviving-use counts after the change.**
  - "gauge-classification": 12 in `papers/Methodology.md` and 1 in `papers/Complexity.md`, unchanged,
    since the name is kept.
  - "classified": 0 in `papers/Methodology.md` in the sense of Theorem 24 having classified the
    transformations. `Meth:435`'s "a classified equivalence" stays, conditional on F5, and refers to
    the equivalence, not to the theorem.
  - "classifies transformations": 0.
  - `papers/Methodology.tex` is regenerated.
- **Reason.** This is a soundness → classification overclaim, contradicted at one datum by S1
  Proposition 4.4. Under §A.30 the assertion is removed, not qualified. With F5's definition, the
  definitional sites are correct as written.
- **Coordination.** Any change to `Sub:276`'s "open", for example recording S1 Proposition 4.4 as a
  datum-specific incompleteness, belongs to the owner of #914 row 19 and is not proposed here.

## F7. Level-numbering collision

- **Defect.** Two schemes use "G1–G4" for different levels.
  - **Structure scheme:** `Str:150–156` and `book/ch03-structural-realism.md:70–124` (= `FULL:933–987`)
    use G1 for the D-gauge, G2 for the SM group, G3 for `𝒢_sub` and G4 for universality equivalence.
    `Sub:290–296` and `ch02:160–166` number the same levels 1–3, consistently.
  - **ch09 scheme:** `book/ch09-universality.md:36–80` and `:139` (= `FULL:2453–2497`, `:2556`) use G1
    for the general axioms, G2 for the lattice content, G3 for the specific bijection and G4 for the
    universality class.
- **Sites.** ch09 lines 36, 44, 46, 48, 53–59, 65, 71–74, 80, 139 and their FULL mirrors. Uses of the
  Structure scheme elsewhere (`papers/GR.md:30`, `papers/Substratum.md:447`, `papers/SM.md:1372`) need
  no change.
- **Records on `main` citing the labels.** Both schemes appear in records:
  - The ch09 scheme is quoted in
    `verification/audits/foundations/a1-scope-phase0-20261120/sites.json` (ch09:36 quoted at lines
    7452 and 11163).
  - "Level O2 × Level G4" from ch09 is quoted in
    `verification/audits/foundations/a1exit-evidence-20261130/item2ii-classification-47ab8c0d/classification.json`
    (lines 12025, 14857).
  - The Structure scheme is quoted in `verification/audits/foundations/a1exit-regression-20261121/snapshot.json`
    (ch03 lines) and in the same `classification.json` (line 18409, Structure §2.2), among the hits of a
    `git grep "Level G[1-4]"` over `verification/`.
  - These are frozen or preserved records and stay unchanged (§A.48 item 2).
- **Proposal.** Relabel ch09's axis (for example "Level U1–U4", with the same meanings) at every ch09
  site and mirror.
  - This needs advance owner approval as an identifier migration under §A.48 item 3, with
    independent review, a complete old → new map, and no reuse. It also needs a mutable index on
    `main` recording the successor of each ch09 label that the records above quote.
  - §A.48 item 3 does not name level labels explicitly. The labels are manuscript-facing and are
    quoted by records, so the migration procedure is the conservative course.
  - The alternative, renaming the Structure scheme, touches the papers and more records, and is not
    proposed.
- **Reason.** One label with two meanings in one book is a consistency defect (§A.25).

## Summary for the owner

| Finding | Files | Kind of change |
| --- | --- | --- |
| F1 | ch02, FULL (+ `FULL.tex:3552`, `.pdf`) | one sentence, anchored to `SM:1394`/`SM:1400` |
| F2 | Substratum (2 sites), ch02, glossary, FULL | condition clauses, same anchor |
| F3 | Substratum (2 sites) | scope one phrase; lists unchanged |
| F4 | Main (1 passage, 2 sentences) | narrow to symmetry; restate (G1) as the hypothesis |
| F5 | Substratum §4, ch02 §2.5, FULL | one definitional sentence (quotient by `∼`); owner question if not accepted |
| F6 | Methodology (7 phrase changes, plus 2 owner options) | remove completeness readings; name kept; seven sites no change, conditional on F5 |
| F7 | ch09, FULL | identifier migration (§A.48 item 3), advance owner approval |

Each adopted item is propagated corpus-wide, re-grepped for zero stale occurrences, and recorded
with its surviving-use count, per §A.25 step 6.

## 9. Review disposition

Review `GAUGE-S5-REVIEW.md`, Part 4 and findings 10–15 (proposal: REJECT), of revision 1 at
`3ac76818`.

| Finding | Change |
| --- | --- |
| 10 (blocking) | F6: fresh grep with the phrase family stated; every site listed with its disposition; the name "gauge-classification theorem" kept everywhere and only completeness readings changed; surviving-use counts given |
| 11 | F1 and F2 anchored to `SM:344`, `SM:1394` and `SM:1400` with the full premise list; `glossary.md:75` (= `FULL:6568`) added |
| 12 | F3: the phrase scoped ("no analog among the emergent visible-sector freedoms", with the dilation-level counterparts), not deleted; `Sub:292` takes the same scope |
| 13 | F5: the quotient defined by observational equivalence `∼`, with the families as exhibited generators; the alternative put as an owner question with the affected sites |
| 14 | F4: the following sentence included in the edit. The review's suggested sentence is not used, because it would assert what (G1) excludes; (G1) is stated as the hypothesis instead, and the next sentence is scoped; "gauge-inequivalent transition data" is grepped (no other site) |
| 15 | F1: `FULL.tex:3552` named as the defective line; `:3572` and `:3885` as conditional mirrors |
| F7 (Part 4) | kept as a §A.48 item 3 migration needing advance owner approval; the records on `main` quoting each scheme listed |

**Re-check of revision 2** (`GAUGE-S5-REVIEW.md`, "Re-check", ACCEPT WITH NITS):

| Nit | Change |
| --- | --- |
| R-1 | F5 sentence: "transformations" replaced by "data-preserving permutations"; a clause states how the families belong to `𝒢_sub` (the permutations their instances induce; for (iii), the exchange of `x` and `x⊗A`); a note explains why maps that are injective but not surjective are excluded |
| R-2 | F6 `Meth:489` (1): "constructively exhibited gauge generators" |
| R-3 | F6: `Sub:300`, `ch02:136`, `ch03:84` and `ch19:234` marked "no change, conditional on F5; otherwise revision 1's wording", with that wording given |
| R-4 | F6: `Str:330`, `Meth:435` and `Meth:437` listed, each "no change, conditional on F5", with the wording otherwise |
| R-5 | F6: `Meth:479` (1) and `Meth:427` each given as an explicit owner option: (A, recommended) a minimal narrowing, or (B) keeping it with the stated justification |
| Finding-12 nit | F3: the dilation-level counterparts are named for hidden-sector relabelling and deep-sector enlargement only; alphabet change has none; the `Sub:292` application is stated |
