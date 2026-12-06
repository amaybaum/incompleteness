# #873 G3 scoping plan: responses to the plan reviews, the rev3 re-pin and its review

This file maps each revision of PLAN.md and EVIDENCE.md to its cause: rev1 to the plan review of rev0,
rev2 to the re-review of rev1, rev3 to the re-pin clause of PLAN.md §3, and rev4 to the re-pin review
of rev3. The rev1 and rev2 sections were reconstructed at rev3 from the diffs `4b7851da..3194788d` and
`3194788d..e4cf094d` and the writer's record of the reviews. The review texts and their verdicts are
not in the repository or on PR #1663; they are held in the coordinating session's records
(EVIDENCE.md §4).

## rev4: the re-pin review of rev3

**Cause.** The independent re-pin review of rev3 (at `d4b4403d`) returned REVISE, finding the re-pin
mechanics and facts correct and the routes, rule, outcomes, controls and 𝓘 untouched, with required
changes R1–R4 and two nits.

| Item | Change in rev4 | Where |
|---|---|---|
| R1. E3-S narrowed by off-`main` content | Removed "constrains the entropy of states of the emergent description" and "entropy of emergent states", which no `main` text states. E3-S is stated from Sub:82's upper bound and appendix-c:106's quoted clause, with :106's framing "read as a dimension cutoff" on the visible sector and the boundary layer; decision N enters as a condition ("whether E3-S restricts any configuration of (S, φ) needs an admissibility criterion or probability law, which decision N records as open"). The R-A, R-B, R-D and R-F cells are stated as hypotheses. E21's scope and the memo's §4 row now say only that the memo is provenance, and both "no plan statement rests on it" claims hold | PLAN §3 (E3-S, table); EVIDENCE E21, N7, §4 |
| R2. §4 note on (xv), (xvi) | Reduced to the routes that may consume each item, for execution to determine, and the premise-ledger requirement (§7 step 2; I6). The R-E and R-F sentences that conflicted with Main:738's clause on (xvi) are deleted | PLAN §4 (end) |
| R3. §A.29 | The list of premises the amendment would flag is deleted. The owner's conditions of 2026-11-30T14:00:15Z are quoted in full. The note states that the amendment leaves the preregistered test, rule, routes and 𝓘 unchanged (its scope clause; "under its accepted plan"; "preregistration integrity"), and that REPORT presents no assumed premise as derived or physically established, with no effect on any flag or class | PLAN header, §4 (end); EVIDENCE §0 |
| R4. Provenance of the rev1 and rev2 sections | Labelled as reconstructed at rev3; the review records are located, with an off-`main` row | This file; EVIDENCE §4 |
| Nit: OI-AOP-1 | Its result was accepted at #914 c.7278823197 item 6 (at `354be70e`, provided independent review accepted that revision); it is not in the five-lane list and holds no lane | PLAN §7; EVIDENCE §4 |
| Nit: CLPW use | The CLPW content at Main:722 is used in PLAN §4 R-C and EVIDENCE §5 (CLPW23), not in E19 | EVIDENCE §0 |

Nothing else is changed. Labels: PLAN and EVIDENCE titles and revision lines read rev4.

**Points for the reviewer (not edits; they replace those written at rev3).**
- *Outcome.* The rule is unchanged. E3-C is stated on `main` only as a condition, in unresolved
  conflict with ln\|C_V\| under (viii) and (xiii). Whether E3-S restricts any configuration of
  (S, φ) needs an admissibility criterion or probability law, which decision N records as open. A
  step that needs an E3 bound on a quantity of (S, φ) may therefore meet the stop condition (E3-VOL
  content or a new posit) under either reading; execution decides each case.
- *E3 and the import list.* §2's list 𝓘 does not classify E3. E3 is a posit motivated by bounds
  "formulated with ħ already in hand" (ch07:61). Whether a T_r that uses E3 as a premise
  imports gravitational content is not decided by the preregistered rule; rev4 leaves the rule as
  accepted, and E3 enters a T_r only as a named condition.
- *Readings carried.* Decision N privileges no count, entropy or admissibility reading. The plan
  carries the two columns E3-C and E3-S and adds no reading (#1245 c.7277618675, item 3).
- *§A.29.* Whether to apply the amendment to this unit is with the owner; a different decision would be
  a separate amendment.

## rev3: the §3 re-pin

**Cause.** PLAN.md §3: "If the E3-VOL correction planned under #914 c.7275947983 lands on `main` before
execution starts, the unit re-pins to the new `main` and amends this plan (E3 readings, this table, the
pin and EVIDENCE line references) before any argument, and the amendment goes to independent review."
The corrections landed (#1669, merge `1e9d28dc`), with #1667, #1671 and #1672 on the same sites, before
execution started. `main` is at `c5f36e50`, which also carries the AGENTS.md §A.29 amendments of
pull requests #1670 and #1674 and Main's posit-ledger items (xv) and (xvi) of #1676. The owner
approved execution and the scoped lift at 2026-11-30T14:00:15Z (#873 c.7280724333; #914
c.7280723092). No argument has been made.

| # | Edit | Where | Cause |
|---|---|---|---|
| 1 | Revision label, stage and revision line | PLAN header; EVIDENCE title and §0 | Re-pin clause; OQ-1 closed |
| 2 | Execution authorization quoted with author and time | PLAN header; EVIDENCE §0 | #873 c.7280724333, #914 c.7280723092 (§A.42 item 7) |
| 3 | Pin `73341899` → `c5f36e50`; labels E1–E22; GR, Main and SM hashes; statement that no cited line number moved and which cited lines changed content; records and Lean modules unchanged | PLAN header; EVIDENCE §0 | Re-pin clause. Every changed line of `papers/*.md` and `book/*.md` between the pins was replaced in place (numstat insertions equal deletions per file); the hashes of the E8–E10, E17 and E18 records and of appendix A are unchanged |
| 4 | E3-C: sites Sub:268(i) and ch18:178 (now conditional on the dimension-cutoff reading); GR:589 removed; conflict stated as ln\|C_V\| ∼ 10^183 (Main:226) against A/4 under (viii) and (xiii), unresolved | PLAN §3 | #1667 (Main:226, ch18:178); #1669 and #1671 (GR:589 now takes C_B's finiteness from the counting hypothesis); decision N (#1245 c.7276768866) |
| 5 | E3-S: upper bound of order the boundary area (Sub:82); entropy of emergent states; no substratum-level quantity bounded, admissibility criterion open | PLAN §3 | #1669 (Sub:82 upper bound); appendix-c:106 unchanged; decision N |
| 6 | "Status of E3 at the pin" paragraph | PLAN §3 | #1671 (appendix-c:108: E3 a posit, motivated not established, compatibility unresolved); #1669 and #1671 (GR:589, SM:46); decision N |
| 7 | Hypothesis-table cells R-A, R-B, R-D and R-F rewritten for the changed readings; R-C and R-E unchanged, their cells using no changed text | PLAN §3 table | Edits 4 and 5 |
| 8 | Re-pin clause marked as applied | PLAN §3 | Re-pin clause |
| 9 | Note on ledger items (xv), (xvi) and the amended §A.29, per route, deciding nothing | PLAN §4 (end) | #1676; #1674. §A.29's amendment governs units authorized after its adoption and leaves existing preregistrations unchanged, so it is noted and not applied |
| 10 | OQ-1 recorded; concurrency check with the records read and the count (5 of 5) | PLAN §7 | #873 c.7280724333; #914 c.7280723092, the latest record |
| 11 | I9 pinned to `c5f36e50` | PLAN §9 | Re-pin clause |
| 12 | OQ-1 closed, the question kept as put | PLAN §10 | #873 c.7280724333 |
| 13 | Sources read at the rev3 pin | EVIDENCE §1 | Re-pin clause |
| 14 | E17 and E18 scope: decision N; E17's site list marked as the record's, with GR:589, ch18:178 and Main:226 at the new pin | EVIDENCE §3 | Decision N; #1667, #1669, #1671. The records themselves are unchanged |
| 15 | E21 (E3 at the pin) and E22 (ledger items (xv), (xvi)) added; no label renumbered | EVIDENCE §3 | Anchors for edits 4–9 |
| 16 | Off-`main` rows: the execution records, the earlier cap records, decision N and the motivation policy, the Stage 0′ memo, the pull-request descriptions | EVIDENCE §4 | §A.42 item 8 for every reference rev3 adds |
| 17 | N7 updated for E3-S and the conflict status | EVIDENCE §6 | Edits 4 and 5 |
| 18 | F3 closed | EVIDENCE §7 | #873 c.7280724333 |

**Not changed.** The G3 target and vocabulary table (§1), the test, import list and classes (§2), the
routes' support and obstacles (§4 above its closing note), the controls (§5), the decision rule and
the disclosed expectation (§6), the procedure, productivity test, steelman, scope and stop condition
(§7, except the before-execution items), §8, every invariant but I9, and OQ-2 to OQ-5. EVIDENCE E1–E16,
E19, E20, §2, §5, N1–N6, F1 and F2 are unchanged.

## rev2: the re-review of rev1 (reconstructed at rev3)

The re-review of rev1 (at `3194788d`) returned ACCEPT-WITH-NITS with six non-blocking nits, all in
PLAN.md. rev2 applies them and changes nothing else; EVIDENCE.md changes only its revision label.

| Nit | Change in rev2 | Where |
|---|---|---|
| Rule 3's class condition | Rule 3 fires only for a route whose class is PREDICTIVE or UNDECIDED | PLAN §6 rule 3 |
| Scope of REFORMULATION-ONLY | Stated to cover NON-PREDICTIVE routes, printed with each route's class | PLAN §6 rule 4 |
| Steelman replacement | A positive (NATIVE and PREDICTIVE) alternative replaces T_r and goes to the pressure test | PLAN §7 steelman |
| Productivity item (ii) | Imports already listed in E8–E11, N1–N4 or the §1 vocabulary table do not count | PLAN §7 productivity test |
| Concurrency check | Both limits must pass; where records conflict, the latest governs; the latest record read (#914 c.7270338427) is cited | PLAN §7 |
| τ_K row | κ is defined for a Killing horizon, exact de Sitter here; off de Sitter its value is not fixed on `main` | PLAN §1 table |

## rev1: the plan review of rev0 (reconstructed at rev3)

The independent plan review of rev0 (at `4b7851da`) returned REVISE, with required changes R1–R13 and
nits N1–N6. This file maps each item to its change in rev1. Nothing outside these items was changed;
the pin, the EVIDENCE hashes and the E-items are unchanged.

### Required changes

| Item | Change in rev1 | Where |
|---|---|---|
| R1. G3-a satisfied by construction | G3-a now requires the full source, T^ref and Λ_* included, to be independent of C, or the native rule fixing the reference to be. A reference fixed by fiat meets only the difference clause. C-OFF's classifier test now fails if E8's construction is classed as meeting G3-a | PLAN §1 (G3-a), §5 C-OFF |
| R2. Imports hidden in definitions | A vocabulary table lists, for each item, the 𝓘 items inside its definition; an item whose definition contains an 𝓘 item counts as that item. The strip test, 𝓘2 and the I5 ledger trace definitions. One difference from the review: τ_K = 2πc/κ is defined from the supplied horizon geometry and H-spectrum/H-slope (GR:62–:66, :78), not from the first law, and the table says so. β_E, T_cl, ε, the framework's own G and s_H contain 𝓘2 | PLAN §1 table, §2 (𝓘2, strip test), I5 |
| R3. Conjectures and verdict scope | P2: Q_out may not appear among the conjectured properties and must follow from a stated construction rule; TARGET-STATED names the rule; new checkpoint I19. The goal link and rule 5 are scoped to the T_r written for the listed routes at the pin; §2 adds a bound on negative scope | PLAN goal link, §2 (P2, construction rule, bound), §6 rules 2 and 5, I19 |
| R4. Classes not exhaustive or exclusive | R takes precedence over P; a leftover class NON-PREDICTIVE is defined; UNDECIDED is a class only for steps outside scope; the strip flag can be UNDECIDED; rule 3 fires only for a route that could still become NATIVE and PREDICTIVE; rule 4 covers NATIVE or UNDECIDED routes that are REFORMULATION or NON-PREDICTIVE; rules 2–5 are exhaustive | PLAN §2 (strip flag, classes), §6 |
| R5. P3, P5, C-PRED | P3 fails if any member of T_r's own variation family leaves its P4 band, with no reference to the observed value. Each of C-OFF, C-UNIV, C-REL and C-NEWT has a per-route criterion used by P5. C-PRED is declared a form-only test with P3's native-rule clause and P5 not applicable; 𝓘5 adds holographic saturation, the choice of L and c = 1; no route's class may rest on resemblance to C-PRED | PLAN §2 (P3, P5, 𝓘5), §5, "No new physical postulate" |
| R6. External theorems and measured constants | Only physical premises can be imports; a mathematical implication whose hypotheses T_r establishes natively is not one, and otherwise its unestablished hypotheses are recorded as the imports. Measured constants c, G, ħ, H₀ are class E and do not trigger 𝓘 | PLAN §2 (first paragraph, 𝓘1) |
| R7. E3-VOL table | The table is labelled a hypothesis decided in execution and is not E3-VOL content. The R-A and R-D rows now say that a bound is available under both readings (configurations under E3-C, distinguishable states under E3-S) and that CKN99 is an energy bound. If the E3-VOL correction planned under #914 c.7275947983 lands first, the unit re-pins and amends before any argument, under independent review. EVIDENCE N7 corrected to match | PLAN §3; EVIDENCE N7; I4, I9 |
| R8. Adjustment no-go | W89 cited with its record (Rev. Mod. Phys. 61, 1 (1989)) and stated conditionally on its hypotheses; a T_r outside them is not struck; the hypotheses are confirmed from the source text before use (I18) | PLAN §4 R-B; EVIDENCE §5 |
| R9. Missing routes | Added as routes: R-E (unimodular gravity and sequestering, KP14, EvEMU11) and R-F (everpresent Λ, ADGS04), each with support, content and obstacles, and rows in the §3 hypothesis table. The route list closes at R-A to R-F | PLAN §3, §4, §6 expectation, I13 |
| R10. Productivity test and steelman | A productivity test fixed in advance (gem items (i)–(iv); otherwise record-only), and a symmetric steelman: at least two recorded alternatives per route, a negative label stands only if every alternative is negative, a positive label gets the pressure test. Checkpoints I20 and I22 | PLAN §7, I20, I22 |
| R11. Off-`main` trace | Rows added and classified for the #1430 reviews, #873 c.7036602074 and the PR #1452 reproduction, #873 c.6859060590 (support on `main` through GR:581), #873 c.7022640763, #873 c.7275949448, #1169 c.7044998279, c.7076731666 and c.7078857457, #873 c.7123396974, and #914 c.7275947983 | EVIDENCE §4 |
| R12. Authorization and conflicts | #873 c.7275949448 (`amaybaum`, 2026-11-30T10:41:43Z) cited and quoted; F2 and OQ-2 closed. OQ-1 now asks for an explicit lift for execution, citing the G3-OFFDS precedent (#1169 c.7076731666). A concurrency check before execution reads the latest owner records (#873 c.7123396974; #1169 c.7078857457) and is checkpointed (I21). OQ-3 asks only for the execution writer and the plan reviewer. Home and branch taken from the record | EVIDENCE §0, §7 F2, F3; PLAN header, §7, §10, I21 |
| R13. §A.41 gaps | Checkpoints added: I16 (T_r committed before classification), I17 (literature level stated), I18 (source-text confirmations of Li04's general-c form, F07 and W89 precede use) | PLAN §9 |

### Nits

| Item | Change in rev1 | Where |
|---|---|---|
| N1. Missing G3 sites | ch07:260 added to the coupling sense; ch07:319 and SM:1372 to the gauge-level sense | EVIDENCE §2 |
| N2. "Retrodiction of the smallness" | Reworded: G3-a alone leaves Λ free, as in unimodular gravity, and fixes no value | EVIDENCE N5; PLAN §1, P2 |
| N3. C-REL known answer | Rests on F07 and R05, with E8's rows used only to state the comparison (§A.46 item 7); F07 confirmed from the source text before use | PLAN §5 C-REL; EVIDENCE §5 |
| N4. CosMIn | Added as an R-A variant (PP14), used as an alternative T_r in the steelman and checked against 𝓘4 and 𝓘5 | PLAN §4 R-A; EVIDENCE §5 |
| N5. Blob id | I2 records PLAN.md's git blob id beside its SHA-256 | PLAN I2 |
| N6. Source of E13's class | E13 cites AGENTS.md's class-E definition applied to GR's "supplied", notes that appendix A has no row, and lists the G3-SCOPE table as provenance | EVIDENCE E13 |

### Bibliographic records added (confirmed)

W89 (Crossref), KP14, ADGS04 and PP14 (arXiv abstract pages), F07 and R05 (Crossref). Their content
is used at abstract or background level, as EVIDENCE §5 states for each.
