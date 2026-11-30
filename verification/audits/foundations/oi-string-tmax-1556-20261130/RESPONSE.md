# #1556 OI-STRING T_max unit: response to the plan review of rev0 (rev1)

The independent plan review of rev0 at `2e47c161` returned REVISE. This file maps each item to its edit in rev1. Only the items below change. No argument has been added beyond what rev0 already disclosed, and no computation has been run.

## Required changes

| # | Review item | Edit in rev1 |
|---|---|---|
| 1 | Cite the authorization record; quote it with author and time; record the writer; reclassify O6 and X9 | EVIDENCE §0 now quotes #1556 comment 7275954043 (`amaybaum`, 2026-11-30T10:41:55Z) in full, with its scope sentence and "Writer: Claude". EVIDENCE O6 and X9 are reclassified: the decision is quoted with author and time under §A.42 item 7. PLAN Status quotes the OI-STRING part, cites the same comment and records "Writer: Claude". The PLAN trace table row now reads the same way. No text says the record is not located |
| 2 | K6: twelve mixed sites, not six | PLAN K6 now reads "the twelve mixed sites ±e_i ± e_j (i < j) each have P² coefficient 2 ≡ 0". It also states that the origin's coefficient 6 ≡ 0, so the origin carries −1 ≡ 1 |
| 3 | Scrutiny (v): K5 does not defeat D1; map each countercontrol to its route and step | A new table, "What each countercontrol must defeat", maps them. K3 and K4 defeat the injectivity step of D1, D2 and Step 1. K5 defeats A-b and D2 only, at the d ≥ 2 step, and is a consistency check for D1 (exit at r + 1 ≤ 2r + 2, with the +e_1 front advancing). K0 defeats the nonzeroness step. Scrutiny item (v) and K5's role column are rewritten to match |
| 4a | Fix in advance the effective statement for each N × Π cell | Part C has a new subsection, "The effective statement assessed in each cell". For each Π it defines the E-diff object, its support and "exit". The table states the effective statement of each cell. The Π-V row is restricted to class (F) data, because V is finite, and N2 × Π-V carries an explicit condition on V |
| 4b | Π-L: fix UNDETERMINED in advance or drop the column | Kept, with all three Π-L cells fixed UNDETERMINED in advance, for SM:232's reason: "the map φ→L_obs→Δ_g is not proved anywhere in this framework". A relation between φ and L_obs is added to the stop triggers |
| 4c | Reword: effective statements only as cell labels; N2 × Π-V TRANSFERS is scoped to E-diff objects, never an effective no-go | Part C has a new subsection, "What Part C may state". It says the only effective statements are cell labels with written derivations or witnesses, and that a TRANSFERS on N2 × Π-V is a scoped statement about E-diff objects of Π-V for class (F) data under the V condition, never a no-go for effective or observer-level strings. "Does not establish" repeats the scope |
| 5 | K2 gives T_lo = 2r + 2 before the argument; remove T-RECORD or make it unreachable; exclude known facts from the gem test and T-BRACKET | T-RECORD is removed and T-KNOWN (the known bracket [2r + 2, 4r + 3] re-derived) is added. T-BRACKET's improvement clause now requires T_up(r) < 4r + 3 for some r, and says K2's T_lo does not count. The productivity test excludes the known facts explicitly. The disclosure lists 2r + 2 under "Known before the argument". EVIDENCE O2 and §7 state that 2r + 2 is known before the argument |
| 6 | A-C2 is an every-t claim; L-F2 includes persistence; REFUTES-RECORD covers re-entry; limit QB1's answer | A-C2's statement now reads "supp x(t) ⊄ Tube_r for every integer t ≥ 4r + 4". L-F2's target includes persistence (no re-entry). The Part A REFUTED rule covers a datum inside Tube_r at some t ≥ 4r + 4. REFUTES-RECORD answers QB1 only if τ = ∞ or a new upper bound is proved in the same report. I8 names persistence |
| 7 | D7: primary quantity T_max(r; d, q, alpha); any supremum is a separately named derived quantity; reconcile "uniformly" with f | D7 now defines the primary quantity T_max(r; d, q, alpha), which matches E17, and the separately named derived quantity T_max^sup(r, q). T-EXACT is written as f(r; d, q, alpha); independence of q, alpha and d, and the value of T_max^sup, are stated only if f does not involve them. QB1–QB4 refer to the primary quantity |
| 8 | Theorem recovery: dependencies and verification; INCONCLUSIVE and VOID record-only; INCONCLUSIVE leaves the record's standing unchanged; a §A.31 class per label | The recovery note now also lists the strongest result's dependencies, with D/H/S marks, and the verification performed. The INCONCLUSIVE rule states that the landed record's standing is unchanged. A class table maps CONFIRMED → CONFIRMING; CONFIRMED-NARROWER → ELABORATING, or NEW if the narrowing exposes an unstated hypothesis; REFUTED → NEW; INCONCLUSIVE and VOID → BORDERLINE, record-only. New invariant I14 checks that the class is filled |

## Nits

| # | Nit | Edit in rev1 |
|---|---|---|
| N1 | Mark E11, E13 and E14 as paraphrases | EVIDENCE §2: E11 "(paraphrase)"; E13 and E14 "(paraphrase with quoted fragments)" |
| N2 | "Steps 1 and 3–7, Corollaries 2–3" | EVIDENCE §3 and X2 now use this wording, and add that Corollary 3 was checked through Step 7 |
| N3 | Landing-record times or posting times | EVIDENCE §3 gives both. The decision times quoted in the recording comments are 06:48:37Z and 07:55:28Z. The comments were posted at 06:48:50Z (7184808247) and 07:55:49Z (7185991140) |
| N4 | Do not cite SM:294 for N's conservation | EVIDENCE §4 marks SM:294 as context only and says conservation of N is two lines of Laurent-ring algebra. PLAN D2 no longer cites SM:294 and says the algebra is written out in the report |
| N5 | Make D2 specific: where d ≥ 2 or N enters | PLAN D2 now states this. Front monotonicity alone shows only that one of ±u advances, and K5 shows the u-front can retreat in d = 1. D2 must exclude that through N: if h_t(u) → −∞, the valuation bound forces N = 0, so N ≠ 0 is the step at which d ≥ 2 is used (for d = 1 and alpha² ≡ 1 the glider has N = 0, E13) |
| N6 | I1 measures what its checkpoint measures; I12: the guiding draft PR is #1666 | I1 now reads "The unit adds no computational artifact and cites no computational output of its own as evidence". I12 names draft PR #1666 and checks that its timeline shows no dispatch, freeze or merge. #1666 is also cited in Status, EVIDENCE §0 and the trace tables |
| N7 | Cite Main:370's clause for any cardinality and finite reading sets; name linearity as the step to a support bound | EVIDENCE §5 quotes the clause. PLAN A-a cites it and says the step from the dependence cone to a support bound is linearity, since the zero data give the zero solution |
| N8 | Disambiguate L | A new Symbols table: L_z is the period, L_T the torus side, T_lo and T_up the bounds. K(λ) is the record's splitting field, used only in references to Steps 3–5. EVIDENCE §2 carries a matching note. Class (P_L) is renamed (P_{L_z}) |
| N9 | Define the torus T_max only when the no-wrap window contains the exit time | D8 now defines a torus stay time only when the window contains T_up(r) + 1. For class (X) that is L_T ≥ 10r + 9 under T_up = 4r + 3, and L_T ≥ 6r + 7 if T_up = 2r + 2 is proved. Class (F) uses E15's per-coordinate condition |
| N10 | Address the concurrency clause | A new Status item, "Concurrency". The unit writes only its own directory and branch, and OI-AOP-1 has a separate branch and directory, so there is no conflicting writer (§A.45 rule 3). Planning runs no computation, and execution observes §A.40's resource limits and disk thresholds |
| N11 | Make "constrains the S1 row" concrete | The productivity test names two concrete cases. (i) Tube exit proved without d ≥ 2 or without gcd(L_z, q) = 1, which exposes that the S1 row's conditions are needed for every-direction growth rather than for tube exit. (ii) Tube exit proved for class (X), which extends the S1 exclusion to native excitations extended without bound along the tube |

## Unchanged

Everything else in rev0 is unchanged in substance:
- the Goal link;
- the three-way distinction;
- the no-new-premise statement;
- routes D1, B-R2 and B-R3;
- the computation list C-1 to C-4, where C-3 now also names L-F2;
- controls K0, K1, K2, K3, K4 and K7, and the effects of a failed control;
- "Does not establish", apart from the Part C scope sentence;
- the stop condition, apart from the φ–L_obs trigger and the §A.31 class requirement.
