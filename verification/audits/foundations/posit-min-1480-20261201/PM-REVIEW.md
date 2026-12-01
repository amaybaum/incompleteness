# Independent review: POSIT-MIN (#1480) audit and plan, revision 0

**Reviewer.** Independent, non-author agent. I wrote neither `PM-AUDIT.md` nor `PM-PLAN.md`.
Read-only throughout: source reading of `origin/main` at `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`
(D), `gh api` GET reads and hand checks. No computation was run. `AGENTS.md` was read from `main`.

**Authorization.** Checked against #1480 comment 7311093449 (`amaybaum`, 2026-12-01T12:24:44Z). The
quoted text matches. #1480's own block still reads "not authorized … revisions to A2–A6", which is
consistent with an audit-only unit.

## Verdict: REJECT in the present form (revise and resubmit; targeted changes only)

The audit is accurate and unusually thorough. The plan stays an audit, fixes its rules in advance
and handles direction well. The classification criterion has two structural defects:
- Model choice (MC) is unreachable for every clause, and for its own MC calibration control,
  because Theorem 23 quantifies over A2–A6 and the nearest-neighbour premise (P1).
- The N/K split turns on how the corpus phrases a clause, not on what the clause does (P2).

The class non-degeneracy test also relies on a gauge group whose completeness is open (P3). Each of
these is a local fix to §2 and §6. Under §A.41 a re-review can be confined to the diff.

## Spot-checked anchors (at D)

| Anchor | Claim | Check |
|-|-|-|
| `SubstratumInterfaceAudit.lean:87, :106` | `A2 := Function.Bijective φ`; `a2_every_substratum` holds for every substratum because `φ` is `leapEquiv F` | correct (`def φ : Conf ≃ Conf := leapEquiv 𝒮.R.F`) |
| same `:91, :115, :131` | `A3 (D)`; `a3_of_fintype` is vacuous at one lattice; `A3Family` | correct |
| same `:94, :98, :118`, docstring `:35` | A4 exact / up to gauge, `a4_of_exact`; no predicate for the no-self-term sense; "consumes nothing of A3–A6" | correct; I found no self-term predicate in the module |
| `BackgroundIndependence.lean:104, :111, :131, :161, :213` | `A6Inv`, `A6Glob`, `A6Cov`, `a6cov_all`, `d3b_not_a6inv`; link maps typed `V →+ V` | correct (`linkF` is a sum of `M i j : V →+ V`) |
| posit-min-20261120 scope | PREREG `3f93b47e`; REVISE `d8e3f1b7`, ACCEPT WITH NITS `a4a1e5bb`; pin `b9168ef0`, `Main:732`; merged #1451 at `5e007555`; rows (iii) KEEP REP (REV form), (ix) KEEP-RES, (xi) WEAKEN clause 1 / KEEP-RES (CONV) clause 2, (xii) KEEP REP with DV-1 and the additivity marker; O1–O4 and §3.2 observation set | all correct; `5e007555` is on `main` |
| Sub:94, :96, :98, :102, :157, :193, :208, :217; Main:62, :82, :740 (i), (iii), (ix), (xi), (xii), (xv), (xvi) | as quoted | correct |
| SM:208 "the integer d therefore enters through A4 as the rank of the translation lattice"; SM:226 "adopted as the minimal local branch"; SM:274 observer-level center-free | as quoted | correct (the rank sentence is at SM:208, inside the cited 202–210) |
| Str:136, :140 ("pure class-specific"); GR:673; Meth:345 | as quoted | correct |
| #1454 PM-D4 and comment 7047514672 ("paused") | as quoted | correct; PM-D4 reads "Classify nearest-neighbour range (x) and A4's no-self-input clause as model choices, after auditing all dependent results" |

**Negative claims searched corpus-wide.**
- "No question flagged in Substratum §1" for Sub:98's back-reference: confirmed. Sub:18–41 contains
  no such question.
- "No kernel predicate for A4's second sense": confirmed within `SubstratumInterfaceAudit.lean`. I
  did not search every module; S1's kernel rows should confirm it.
- **Sub:104 defect (audit §4 item 7): partly confirmed.**
  - The comma splice is real. It was introduced at `31d24c1d`: `ea8f5cc8` reads "…A4 constrains),
    and A5 imposes linearity beyond the affine-rule criterion. Independence…".
  - The second half is wrong. "Its operational warrant" followed the "Independence of first
    differences…" sentence before the edit too, so its antecedent is unchanged. Only the splice is
    a defect (P8).

## Findings

**P1 (major; a classification is unreachable, and a control fails by construction). Theorem 23
makes MC impossible.**
- §2.1 assigns role K whenever a result is stated for every member of a class whose conditions
  include C, with a physical reading.
- Theorem 23 (Sub:193) hypothesizes "A2–A6, the Stage-2 nearest-neighbor and continuum premises"
  for every finite substratum, and reads physically (d = 3, gauge algebra).
- So every one of the eleven clauses, and the range (x), has at least one role-K consumer. §2.3's
  MC rule ("every consumer gives the clause role M") can then never fire.
- K2's MC calibration (range (x) → MC) therefore fails under the rules as written, and the K2 clause
  voids every MC classification. The criterion reduces to FP / MCR / Undetermined.
- Required change: decide whether a clause that appears only as a hypothesis of reconstruction
  theorems, and is chosen within a stated wider class (as SM:226 says of (x)), is K or M.
  - One option: role M when the class-defining theorem itself states the clause as a selection
    within a wider admissible class.
  - Another: classify per consumer and report mixed outcomes (for example "MC for X, MCR for
    Theorem 23").
  - Then re-derive K2's expectations from the revised rule before execution.

**P2 (major; the criterion depends on the corpus's own labels). Role N is defined partly by
wording.**
- Role N holds when C enters "without appearing among R's stated hypotheses", or when "the corpus
  asserts C itself of nature". Role K holds when C is a stated class condition.
- Whether a clause is assumed about reality, or only defines a class, then depends on whether the
  corpus wrote it as a hypothesis or called it ontological.
  - Sub:217 ("A2 … the key ontological commitment") makes A2 FP by its second disjunct, subject to
    discharge.
  - Axiom 2 passes K2 only through the label "owned as a posit".
- This contradicts §2.3's own rule ("a classification never rests on a clause's name or on the
  corpus's own label"). It also makes S5's comparison with the corpus's labels partly circular.
  Moreover, any stated axiom of any theory has the role-K shape, so K versus N carries no physical
  content as written.
- Required change: define N by the content of the physical conclusion. C is N for R when R's
  physical conclusion needs C true of the actual substratum and no representation theorem at R's
  scope discharges it (§2.2). K is when the conclusion needs only that nature admits a
  representation in the class.
  - Record corpus assertions as comparison data for S5, not as role evidence.
  - Re-check that Axiom 2 still returns FP for a substantive reason, for example that the
    recurrence of observation is itself the observed datum. If it cannot, K2's FP control is
    vacuous.

**P3 (moderate; MCR's non-degeneracy test cannot be applied as stated).**
- MCR requires "two members inequivalent under the substratum gauge group of Theorem 24".
- Theorem 24 (Sub:251) only lists generators of 𝒢_sub. Its completeness is open (Sub:16). So no
  cited result can establish inequivalence under 𝒢_sub. Equivalence under the listed generators can
  be shown; inequivalence cannot.
- Required change: define inequivalence by an invariant, for example two members whose observable
  laws differ on some finite horizon, or whose stated invariants differ.

**P4 (moderate; §A.19 search completeness). The search terms miss range expressions.**
- §4 searches each identifier literally. On `papers/*.md` and `book/*.md`, `main` has 33 occurrences
  of "A2–A6", 4 of "A3–A6", 43 of "A2–A4" and 1 of "A3–A4".
  - A literal `A3` or `A4` does not match "A2–A6" (Structure carries 28 range hits).
  - A literal `A3` misses "A2–A4".
- Among them: ch02:122, FULL:754, "the class of finite substrata satisfying A2–A6", and the
  joint-statement sites.
- Required change: add range forms (A1–A6, A2–A6, A2–A4, A3–A6, A3–A4, "A2–A4 and A6") to every
  condition's term list. Add them to K3 as well, so that a consumer found only through a range is
  revisited.

**P5 (moderate; coordination with #1454 PM-D4). The MC calibration overlaps a paused owner
proposal.**
- PM-D4 (paused) proposes classifying (x) and A4.3 as model choices "after auditing all dependent
  results". The plan uses (x) = MC as a calibration expectation. If the rule were tuned until that
  expectation passes, the unit would in effect pre-decide PM-D4's outcome, and A4.3 shares the same
  structure as (x).
- §7's statement, that whether this unit discharges PM-D4's precondition is the owner's decision,
  is correct.
- Required change: choose a calibration MC example whose status no pending owner decision concerns.
  One option is a construction-level choice such as the specific coefficient branch (SM:226's
  observer-level normalization), checked against the revised P1 rule. Keep (x) as an ordinary audited
  item.

**P6 (minor; §2.4 forcing categories).** "Observationally idle" (a representation theorem shows no
observation distinguishes C from its negation) also satisfies "anchored", since a violating model is
consistent. State a precedence: idle before anchored before not forced.
- Direction is otherwise handled correctly: observation ⇒ C, a countercontrol per "forced", the
  converse excluded and AW-PM-1 carried (§A.34).
- The observation set is fixed in advance. The "A2 anchor of Sub:94" duplicates O2, which already
  cites it.
- O2's recorded rule-level reading ("constrains the effective quantum dynamics, not ontic
  bijectivity") should be quoted in the plan. It largely pre-settles A2's forcing status.

**P7 (minor; K2 controls can fail, but not all for the right reason).**
- Theorem 23's finite scope → MCR can fail (for example if some maintained text asserts finiteness
  of nature), and that failure is informative. Good.
- Axiom 2 → FP: see P2.
- Range (x) → MC: see P1 and P5.
- K1 is trivially satisfiable but cheap. K4 and K5 are good.

**P8 (minor; audit accuracy).** Audit §4 item 7: drop the "'Its' without its antecedent" clause.
Its antecedent is the same sentence as before the A5 edit. Routing the comma splice to #1049 is
right.

**P9 (nit).** Str:136 still lists "(A5) Linearity of the update" among the finite-class conditions,
and Str:140 omits A5. The audit cites Str:136 without comment. S0's re-pin should state whether this
is consistent with A5 as a named conditional assumption. Route it to #1049 if it is not; do not
correct it here.

## Checks requested

1. **Audit accuracy:** high. Every anchor checked is correct, including the three kernel claims and
   the prior audit's scope. Of the negative claims, one is confirmed and one is partly wrong (P8).
   The search-term lists have a gap (P4).
2. **Criterion and controls:** fixed in advance, but MC is unreachable and the MC control fails by
   construction (P1). The N/K split rests on corpus wording (P2). Non-degeneracy is not decidable as
   stated (P3).
3. **Forcing:** directional, with countercontrols and a fixed observation set. One precedence gap
   (P6).
4. **Stays an audit:** yes. §8 excludes every premise, manuscript, Lean, identifier and ledger change.
   §A.50 item 6 is named. No provisional hypothesis is introduced.
5. **Coordination:** the boundaries with #1694 (support only if #1695 lands; otherwise provenance),
   EMERGENT-LIN (observer-level center-freedom, SM:274), NL-DEPTH (cross-level A2/A3 use), #914,
   #1155 GRF-4 (confirmed open, "Substratum A1–A6 dependency") and #1065 (A6-LABEL, open) are clear
   and non-overlapping. PM-D4 needs P5's change.
6. **Proportionality:** paper reading only, no computation, a single writer, one plan review and one
   result review. That is proportionate (§A.41). The result review is not a second plan cycle and is
   justified by the landing route.

***

# Re-check: revision 1 (plan §11 as the disposition)

**Scope.** Under §A.41 this re-check covers only the changes made against P1–P9. It uses the same
limits as before: read-only, `main` at `29e3f44b`, no computation. Anchors newly cited and checked:
- Main:36 (the countermodel showing Axiom 2's non-derivability);
- Main:308 (Lemma 2), Main:320–326 (Corollaries 1 and 2, on the 𝔽₂ update);
- Main:328 ("property of this realization");
- Sub:123 (Stage 1 inputs: E1–E3, finiteness as the scope of Theorem 23, A2, M1);
- Sub:145, Sub:159 (Stage 2 inputs; step (b) selects the wave form from A4's no-self-term sense,
  E4 and A5).

All are correct. The audit's Sub:104 item now records only the comma splice, which is correct.

On Str:136, I accept the coordinator's context: the AM-3 listing of A5 is intended. The plan's S0
item is a check, not a presumption of a defect, so it can stay as written.

## Verdict: ACCEPT WITH NITS

P1–P9 are resolved in substance. One sentence is needed before execution (T1): a tie-break between
roles N and K. The rest are nits and need no further review cycle.

## The four questions

1. **Is model choice now reachable? Yes.**
   - Roles are read from the step that uses the clause, not from hypothesis lists (§2.1). Theorem 23
     is split into stages. MC requires only that no consumer gives role N or a non-degenerate role K
     (§2.4).
   - A clause used to select a form in one step (as A4.3 and A5 are in Stage 2(b), Sub:159) can
     therefore be role M there.
   - The whole-clause MC calibration (Main §3.2's displayed realization) is reachable. Lemma 2 and
     Corollaries 1 and 2 compute that one realization, and Main:328 states that other bijections
     are admissible and not treated.
   - One residual ambiguity remains (T2): how the composite statement and the "class consumer" take
     their roles.
2. **Does role N stand without leaning on wording? Yes, as far as wording goes; one overlap needs a
   tie-break (T1).**
   - §2.2 excludes phrasing as evidence and defines roles by what the conclusion needs. Axiom 2's
     content reason is sound and independent of its label:
     - its consumers' conclusions are multi-time statements about actual registrations;
     - Main:82's representation equivalence is stated on finite accessible horizons, so it
       presupposes successive moments and cannot discharge recurrence;
     - Main:36's countermodel shows that Axiom 2 is not derivable.
3. **Can the new calibration set fail? Yes, each for an informative reason.**
   - *Axiom 2 → FP* fails if some cited representation result discharged recurrence. I know of none,
     and the plan's reason explains why none can.
   - *Stage 1 finite scope → MCR* fails if a Stage 1 conclusion needs finiteness of nature
     undischarged. E3 (finite boundary entropy) is a Stage 1 input, and the PREREG classes E3 as
     inferred (§A.24), so this is a live test, not a formality. Non-degeneracy has a witness
     (members whose visible laws differ).
   - *Main §3.2 realization → MC* fails if any maintained statement uses the realization's coherence
     as a property of nature. Main:360's "Level two … for the linear lattice realization" and
     Main:328 point to role M, but the check is real.
   - *A5 in Stage 2(b) → role M* fails if the stages downstream of 2(b) (dispersion, d = 3, gauge
     algebra) quantify over every A5 member. Under the "highest role" rule that would give A5 role K
     in Theorem 23. That outcome would be informative, and is correctly scoped to Stage 2(b).
4. **Is the PM-D4 overlap an explicit owner question? Yes.**
   - OQ-1 states options (a) and (b), and a default of (b) that the owner can override at execution
     approval.
   - K2′ removes (x) from calibration. §7 and §8 state that (x) is not classified.
   - See T3 for one structural note.

## Remaining findings

**T1 (moderate; one sentence needed before execution). The N and K definitions overlap except
through discharge.**
- Role N's test ("the conclusion would not follow for a nature none of whose representations
  satisfies C") is met by every role-K use as well. A conclusion that "needs only that nature admit
  a representation in the class defined by C" also fails when no representation satisfies C.
- So the only discriminator is §2.3's discharge. A class-wide use that no representation theorem
  discharges reads as both "N, undischarged" and "K, needs only representability".
- Fix: state the tie-break explicitly. For example: "a use is role K only if a cited result
  discharges C at R's scope, or R's physical reading is confined to the class by a stated scope
  qualification whose own warrant is recorded; otherwise an undischarged need is role N". Then
  re-confirm the four calibration expectations under it. As far as I can see they are unchanged:
  - Axiom 2 is undischarged, so N.
  - Stage 1's finiteness is discharged on finite horizons by Main:82, Main:62, so K.
  - The Main §3.2 realization and A5 in Stage 2(b) are role M.

**T2 (minor). Role inheritance for the composite statement and the class consumer.** §2.1 makes
"the reconstruction's class" a consumer, but a class has no proof steps from which to read a role.
State that the composite statement and the class consumer take, for each clause, the highest role
among the stage steps that use it, and that listing alone confers no role. Without this, P1 could
re-enter through the class consumer for A2–A6.

**T3 (nit; disclosure).** The A5-in-Stage-2(b) calibration and A4.3 sit in the same step (Sub:159).
Both select the wave form from the same candidate set. A role-M result for A5 there makes the same
reading of A4.3's Stage 2(b) use likely. This does not prejudge PM-D4, because A4.3 has other
consumers (SM:274 observer-level center-freedom, Corollary 1b, Theorem 1). Note it beside OQ-1 so
that the owner sees the link.

**T4 (nit).** §9 says "the two reviews", while §9's own text describes one plan review (with this
diff-confined re-check) and one result review. That is consistent; "two reviews" means plan and
result, and could say so.

Resolved without remark:
- P3: inequivalence is by an observable invariant, the listed generators count as equivalence, and
  `Sub:16` is cited.
- P4: range forms are added with both dash styles, and K3 revisits range-only hits.
- P6: the forcing order is forced → partly forced → idle → anchored → not forced, and O2's reading
  is quoted as an input to check.
- P8: the audit's Sub:104 item is corrected.
- P9: Str:136 is handled as an S0 check.
