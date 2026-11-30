# AOP-QDIST-1 (#1641): response to the plan review of `b1910d5a` (rev1)

**Review.** Independent plan review of EVIDENCE.md and PLAN.md at `b1910d5ad89b2d324479dc48ad61b88a7771f6cb`: REVISE, with 11 required changes and 8 nits.

**Coordinator directions applied.**
- Item 2: option (a).
- Item 3: transformations as Markov kernels, and a fixed composition rule with an owner question where the rule decides a verdict.
- Item 4: test D-NC as a candidate, and add inserted axioms without quantum vocabulary.
- Items 1 and 5–11 as specified.
- All nits except nit 4, since the coordinator opens the guiding draft PR.

Nothing else is changed. Section references are to rev1.

## Required changes

| # | Finding | Change in rev1 | Where |
|---|---|---|---|
| 1 | Authorization record and writer statement stale | Both Status sections link [#1641 c.7275952467](https://github.com/amaybaum/incompleteness/issues/1641#issuecomment-7275952467) (`amaybaum`, 2026-11-30T10:41:51Z) and quote the owner's words in full, including "and respect the applicable concurrency limits". The planning writer (Claude, planning scope) is recorded. Execution needs a separate owner approval that confirms or designates the execution writer. E-1 now states only what remains open: the #1641 planning block still reads "Planning placeholder only" | EVIDENCE Status, §2 R10, §7 E-1; PLAN Status, §9 |
| 2 | Node 0 made the scored outcome nearly automatic and set the substantive answer aside | Option (a). The model-level candidates are added to the closed list with polarity ML: "imposed on classical models, excludes the quantum statistics but keeps the classical controls". They are: M-FIN (Hardy 2004; Montina 2008), M-GNC (Leibniz justification, Spekkens 2019, tested under J1–J3), M-KS ($d\ge3$) and M-PI (PBR). M-LG is added for nit 8. The subclasses K-IA-fin and K-IA-nc and their unscored reports are removed. Node 0 now decides only O candidates on single-system statistics. §7 states which result answers the owner's question, the outcome over the whole closed list, and that no subclass report or diagnostic substitutes for it | PLAN §§1, 3, 4, 7, 8; EVIDENCE §6, E-7 |
| 3 | K-IA undefined for transformations and composition | Transformations are Markov kernels on $\Omega$; reversible ones are measurable bijections. Composition rule R-PROD is fixed, with its reason (Barrett 2007; the product space of PBR and of Bell locality). The candidates it can decide are listed: C-E, C-D2, C-FG, M-PI and node 0's composite part. OQ-1 asks the owner to confirm R-PROD or choose R-FREE before execution, with an amendment and re-review if R-FREE is chosen. Bell stays out of scope, and a Q2 answer resting only on Bell's theorem names that dependence | PLAN §1, §9, I14; EVIDENCE E-10 |
| 4 | D-NC exclusion was a judgement presented as a rule; A-1 and A-2 were vacuous | J1 no longer lists operational nonclassicality. D-NC becomes candidate M-GNC, tested under J2 (new route (c): a named principle without quantum vocabulary, with Q3 YES conditional on it, not adopted) and J3. A-2 is removed. A-1 is kept as a J1 check with its menu corrected. Two inserted axioms without quantum vocabulary are added, which J3 must catch: A-3 (Masanes–Müller "all measurements allowed") and A-4 (Hardy's subspace axiom). The rule requires both to reach Q3 = NO through J3 while passing J1, otherwise the control is vacuous | PLAN §4 J1–J3, §5; EVIDENCE E-5 |
| 5 | C-D1 fails Q1 at $d=2$ | C-D1 is restated as model-level maximal ψ-epistemicity for $d\ge3$ before freeze. The qubit counter-model (the Kochen–Specker model, maximally ψ-epistemic) is recorded. For ML candidates, Q1 is defined as exclusion of the comparator statistics by the condition. The REPORT must state that a $d\ge3$ separation does not reach AoP's qubit benchmark | PLAN §3 (dimension restrictions), §4 Q1; EVIDENCE §6 |
| 6 | C-D2 missed a known counterexample | Disilvestro and Markham 2017 (cited by Barnum et al. 2017) are recorded for purification in the toy theory. The C-D2 reading becomes "leans to does not distinguish, through K3; to confirm". K3's known answers now state its purification status and a non-additive count under the fixed readout $\{1{\vee}2\mid3{\vee}4\}$ ($N_I\approx1.24<1+1$ on the disjoint singletons $\{12\}$, $\{13\}$) | EVIDENCE §5, §6; PLAN §5 K3 |
| 7 | K4 used without a non-additive interface | K4 now has a hand-checkable interface, labelled as a paper derivation. The level-2 carrier has the ancilla as the visible bit and the system as an unread spectator, with the available readout `readout_avail` and stipulated diagonal inputs, giving K1's record laws. A fallback applies if the module's definitions do not support the reading. The wording "kernel-checked classical theory" is replaced by "kernel-checked diagonal-preserving theory; classical on its available preparations (paper reading)" | PLAN §5 K4; EVIDENCE §3 |
| 8 | Menu must be fixed before Q2 | Every candidate (PLAN §3) and control (PLAN §5) has a menu, F or Cont, fixed before Q1 and Q2. E-9 records that finite menus are reproducible with finite carriers. A-1's known answer now names the Cont menu for the classical-dimension obstruction | PLAN §1, §3, §5; EVIDENCE E-9 |
| 9 | C-A wording differed | Identical wording in PLAN §3 and EVIDENCE §6, including the decrease from a nested pair to a triple | PLAN §3; EVIDENCE §6 |
| 10 | C-F's infinite-carrier status was not open | The reading is now "assumed if the classical carrier is finite (M-FIN's restriction); does not distinguish on K-IA if node 0 is YES". C-FG follows it. The §7 expectation note is adjusted to match | EVIDENCE §6; PLAN §7 |
| 11 | Beltrametti–Bugajski claim too broad | Its scope is stated as a single-system prepare-and-measure classical extension: ψ-complete, with fuzzy response functions, preparation contextual, unitaries as bijections, and composites on the joint pure-state space. The model is read through Harrigan and Spekkens (2010), with Bacciagaluppi and Busch as secondary readings | EVIDENCE §5, E-7; PLAN §8 node 0 |

## Nits

| # | Nit | Change |
|---|---|---|
| 1 | No positive calibration for Q3 | Control J-POS (normalized record laws; Q3 must be YES through route (b)) is added. If it fails, the rule is defective and the verdict void. PLAN §4 states which Q3 outcomes have a named route |
| 2 | C-A's Q4 | Read from Substratum Proposition 24.5 on `main`, not from P-COUNT (PLAN §2 rule 2, §8 item 9, I7; EVIDENCE §6) |
| 3 | I1/I2 and the source bound | I1 and I2 use the merge-base with `main` (`D` before any reconciliation). New checkpoint I13 covers the one-further-source bound |
| 4 | Guiding draft PR | Not applied in the files. The coordinator opens the PR |
| 5 | Gate B list | Aligned to the five categories, with the unit's bearing on each (EVIDENCE and PLAN Goal links) |
| 6 | Goal link wording | Q4 is described as read from records on `main`, not decided |
| 7 | "Writer: Claude" ambiguous | Both Status sections say the execution request should identify the writer session |
| 8 | Missing candidates | Leggett–Garg macrorealism is added as M-LG, with native status read from Main:496. Hardy's subspace axiom is used as control A-4 rather than as a candidate: its role is to exercise J3, and the review notes it as a reconstruction axiom |

## Unchanged

- The AOP-COUNT-1 summary, the P-COUNT handling, and the K1 and K2 arithmetic.
- The kernel citations, the E3-VOL handling, the stop conditions apart from the added OQ-1 and concurrency lines, and the "does not establish" lists, apart from the route (c) and R-PROD scope lines.
- The decision rule's order and outcomes.
