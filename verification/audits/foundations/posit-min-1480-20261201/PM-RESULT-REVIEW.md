# Independent result review: POSIT-MIN (#1480), PM-RESULT.md revision 0

**Reviewer.** Independent, non-author agent. I wrote none of `PM-RESULT.md`; I reviewed the plan
(`PM-REVIEW.md`).
- **Object.** `verification/audits/foundations/posit-min-1480-20261201/PM-RESULT.md` at `3a1c71f0`
  on `research/posit-min-1480-20261201`, fetched for this review. The pin is `main` at `2bfc5671`.
- **Method.** Read-only throughout: source reading, `gh api` GET reads and hand checks. No
  computation was run. `AGENTS.md` was read from `main`.
- **Authorization.** #1480 comment 7311651477 (`amaybaum`, 2026-12-01T12:47:29Z): "Execute POSIT-MIN
  as an audit, selecting OQ-1 option (b)". The comment matches the quotation in the result.

## Verdict: ACCEPT WITH NITS

The classifications follow the fixed rules. The calibrations pass. The two structural statements
are correct and labelled [W]. Findings F1–F6 are correctly routed. The unit changed nothing outside
its own directory.

One systematic overreach needs correcting before any use or landing (R1, with R2). The record
labels several clauses "observationally idle" on the strength of AW-PM-2. AW-PM-2 supplies only one
direction of that category's definition, and for A2.4 the corpus's own example points the other
way. This is a wording correction in the forcing column and in summary item 4. It changes no
classification, because forcing does not enter the decision rules. The other findings are minor.

## 1. Calibrations and DV-1

- **Order.** §2 comes before every audited row, and the four calibrations were applied with the
  rules unchanged. Order cannot be verified beyond document order: the result is a single commit.
- **The four calibrations pass for the stated content reasons.** I checked them against Main:36,
  Main:62, Main:82, Main:308–328, Sub:123 and Sub:159.
  - *Axiom 2 → FP* is undischarged. Main:82 presupposes successive moments.
  - *Stage 1 finiteness → MCR* is discharged by Main:82 and Main:62. The class is non-degenerate.
  - *Main §3.2 realization → MC.* Main:328: "All of this concerns the realization displayed above".
  - *A5 in Stage 2(b) → role M.*
- **DV-1 is acceptable, but should rest on the plan's text, not on the calibration (R3).**
  - Main:740's closing line ("the framework's claims are conditional on the full list") declares
    assumptions. It records no warrant for confining any result's physical reading to a class.
  - The plan's tie-break admits only "a stated scope qualification whose own warrant is recorded".
    So the closing line fails that clause on its own terms, and DV-1 is an application of the plan,
    not a deviation from it.
  - The record's supporting argument ("read the other way … K2-FP would fail by construction")
    chooses a reading because of what the calibration returns. Lead with the warrant clause, and
    keep the calibration consequence as a remark.

## 2. Classification rows (spot-checked against their sources)

- **A2.1 → MCR. Correct.**
  - Main:272 (permutation unitarity) and Main:424 ("every measurement-independent response-complete
    deterministic completion") quantify over a class. Each is discharged by Main:82 item (1) or is
    class-scoped.
  - `a2_every_substratum` [K] makes Stage 2 uses non-independent.
  - Non-degeneracy uses an observable invariant (different visible laws).
  - "Partly forced" through A2.2, using Main:62's example of a non-injective map that keeps
    records, is the first applicable category. Correct.
- **A2.4 → MC. The class is correct; the forcing entry is wrong (R2).** Role M (selection of the
  restriction to E) is right, and the non-injective description is stated admissible (Main:62).
- **A4.3 → MC. Correct under the calibrated reading, which should be recorded (R4).**
  - The consumers check out:
    - SM:224 and SM:228 ("Center independence requires that f not depend on x_i itself");
    - Sub:159 (Stage 2(b));
    - SM:108 (ii) (a design constraint).
  - Non-consumers are correctly excluded:
    - SM:306: Theorem 3 "requires a separate bridge";
    - SM:236 and :276: observer-level center-freedom is a different object, routed to EMERGENT-LIN.
  - The alternative from Sub:98, x_i(t+1) = x_i(t) + Σx_j − x_i(t−1), meets the selecting steps'
    other hypotheses (linear, isotropic, nearest-neighbour, reversible). Correct.
  - Labelled "Input to #1454 PM-D4 (OQ-1 option (b)); no ledger change". Correct.
- **A6.2 → MC. Correct in substance.**
  - The consumer is the SM §3.1 / Stage 2(d) local gauge reading on the selected carrier: role M.
  - The cited alternatives (`hexSubstratum`, a hexagonal fluid; R_q, a scalar rule) do not satisfy
    that consumer's other hypotheses (the six-link cubic carrier). MC is met here only through
    "stated admissible in the corpus". Cite Sub:100 ("nonlinear updates are admissible") as the
    admissibility statement, and the hex gas only as a witness that non-additive substrata exist
    (R6).
- **Also checked:**
  - A3.1 → MCR: role K in Main §3.3's family cone growth; non-degenerate by growth exponent.
  - A4.1 and A4.2 → MCR: K, through results that state the class "under A4" (SM:210, Sub:157), as
    DV-1's criterion requires.
  - Inequivalence is by observable invariants throughout. No row uses Theorem 24's group.

## 3. The structural claims (hand-checked)

- **A6.2 ⇔ A5 on rules with finite read sets: correct in both directions.**
  - (⇒) A finite sum of additive maps is additive.
  - (⇐) Put M i j(v) = F_i(δ_j v). F_i depends only on N_i, so F_i(c) = F_i(Σ_{j∈N_i} δ_j c_j), and
    additivity gives the link form.
  - This matches the Lean definitions: `linkF N M c i = ∑_{j∈N i} M i j (c j)` with
    `M i j : V →+ V`, and `A5` is additivity of `R.F`. Labelled [W] with both directions traced
    (K5). Correct.
  - F2's sentence "results citing A6 also use A5" should read "results that use A6 in its
    formalized (additive link-coupled) form". The observer-level carrier of SM:312 is a different
    object (R7).
- **A3 implied by A4.1 plus finite read sets: correct, given one stencil across the family.**
  - Sub:98: a gauge acting site-wise "preserves which sites each update reads", so a
    translation-commuting rule reads a translation-invariant pattern.
  - Its degree is then |N_0| at every site of every member, and at most that on quotients.
  - The record states the "family carrying one rule" hypothesis and labels the claim [W]. Correct.
  - The §4.6 claim (only finite read sets are used) agrees with Main:768's step ("the bounded
    per-step range of φ (its causal cone)") on "a finite bijective (S, φ)" (Main:758). Labelled
    [W]. Correct.
- **AW-PM-2: correct as stated; overused in the rows (R1).**
  - Main:62 states that a decoupled enlargement of any cardinality leaves every visible transition
    probability unchanged.
  - Adjoining a factor that violates a clause therefore gives a model violating the clause with the
    same visible laws. So observation cannot *establish* a clause stated of the whole φ. That is
    what AW-PM-2 says, and it is labelled [W on P].

## 4. Findings and routing

- **F1–F6: correctly routed.**
  - #1028 (scientific overclaims) and #1029 (cross-references) are open, and their titles fit.
  - F2 goes to #1049, #1065 and #1694.
  - F3 goes to PM-D3.
- **Quotations checked:**
  - Sub:205: "exclude … from the outset";
  - Sub:217;
  - Meth:339: "as forced outputs rather than fitted parameters, a finite set with a bijection of
    bounded coupling degree";
  - Str:282: "This breaks the framework's identification of substratum bijection with observable QM
    unitarity".
- **No overlap with the corrections to #1694 approved at the same time.** Those touch Meth:359,
  :427, :473–:489 and :571, not Meth:339.
- **F6 has no target.**
  - A corpus-wide search of `papers/` and `book/` for "flagged in §1", "observer architecture" and
    "warranted by the observer" finds no question in Substratum §1.
  - The earliest reachable commit carrying the phrase, `e7ed439d6`, has no reachable parent.
  - Confirmed.
- **DV-2 is acceptable as a disclosed limit.** As a cheap partial completion, I read the
  Structure Part II hits for "deterministic" and "bijection" (Str:709, :725, :991–997, :1037).
  - They are class-membership and comparison statements ("A2 … fails" for LQG, causal sets and
    QFT). None gives a role-N use, so A2's classification is unaffected.
  - One of them, Str:993 ("where OI takes the substratum dynamics to be deterministic …"), is
    comparison data of F1's kind. Add it to F1's sites.
  - Record this check in DV-2. Exhaustive completion is not needed.

## 5. No change and PM-D4

- **K1 holds.** `git diff --stat 29e3f44b 3a1c71f0` touches only `posit-min-1480-20261201/` (four
  files). Between the plan's base and the pin, `papers/` and `book/` are unchanged.
- No posit, manuscript, Lean, identifier or ledger change was made.
- A4.3 is labelled as input to #1454 PM-D4. The owner chose option (b).
- The Sub:104 punctuation is left to its owner-directed correction.

## Findings

**R1 (moderate; §A.34 direction). "Observationally idle" is assigned on a one-directional
argument.**
- The plan's §2.5 item 3 requires that "a representation theorem … shows that no observation
  within the scope can distinguish C from its negation". AW-PM-2 shows only that every law of a
  C-model is also a law of some ¬C-model.
- The converse, that every ¬C law is realized by a C-model, is supplied for A2.1 and A2.5 by
  Main:82 item (1). It is not supplied for A3.1, A4.1 or A4.3. A coupled rule without translation
  commutation, with self-terms, or of unbounded degree could produce visible laws that no model
  satisfying the clause produces; nothing cited excludes this.
- Fix:
  - For A3.1, A4.1 and A4.3, state the forcing as "not forced: no observation at a fixed interface
    can establish it (AW-PM-2)". The coupled-sector reading for A4.1 and A4.3 is in R5.
  - Correct summary item 4 to match.
  - The classifications are unchanged.

**R2 (moderate). A2.4's "observationally idle" conflicts with Main:62's own example.**
- Main:62 shows that the eventual-image representative, with Lemma 3's counting measure on E,
  gives the one-step matrix (1/2, 1/2; 1/3, 2/3).
- The non-injective description it replaces gives (2/3, 1/3; 1/3, 2/3) under the uniform prior.
- Choosing the restriction is therefore distinguishable under the measure the corpus attaches to
  it. Only the trace-free merge itself is unobservable.
- Fix: record A2.4's forcing as "not forced", with this caveat stated. The class MC stands:
  role M, alternative admissible.

**R3 (minor).** Base DV-1 on the plan's warrant clause, not on the calibration consequence (§1
above).

**R4 (minor; record an interpretive rule).**
- Selection and uniqueness steps (SM:224, Sub:159) both "prove a property of every member" of the
  class C ∧ others (the wording of role K) and "select one form" (the wording of role M). The
  record reads them as M, consistently with the A5 calibration.
- That reading decides A4.3's MC, which is PM-D4's input. Record it explicitly (for example as
  DV-3: "a step whose conclusion is the form of the selected rule is read as role M, as calibrated
  by K2's A5 item"), so that the owner sees what PM-D4's input rests on.

**R5 (minor). Sub:98's homogeneity anchor.**
- Grammatically, Sub:98 attaches the anchor to the second sense: "The second sense is what the
  wave-equation derivation of Stage 2 uses. Its observational anchor is the homogeneity of physical
  law…".
- The record assigns homogeneity to A4.1 and calls A4.3's warrant open. That reading is physically
  right, since homogeneity bears on translation, not on self-terms, but it silently reassigns the
  corpus's attribution.
- Fix:
  - Record the attribution as a finding, routed with F6 to #1029, or to #1028 as an anchor
    overclaim.
  - Under §2.5's order, "anchored" (motivated, with a violating model consistent) applies to A4.1's
    coupled-sector reading before "not forced". Anchoring needs no cited descent, because AW-PM-1
    governs "forced". Correct that entry.

**R6 (minor).** For A6.2's MC alternative, cite Sub:100's admissibility statement. The cited
witnesses do not meet the consumer's carrier hypotheses (§2 above).

**R7 (nit).** Narrow F2's wording to results that use the formalized A6 interface (§3 above).

**R8 (nit).** Add Str:993 to F1's sites, and record the DV-2 sample check (§4 above).
