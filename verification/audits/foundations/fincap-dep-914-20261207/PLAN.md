# Unit plan FINCAP-DEP: dependency analysis of posit (xv) (#914)

Planning only. Owner direction (`amaybaum`, #914 comment 7487438236, item 5, FINCAP-4): "Dependency analysis of posit (xv): Approve planning"; "Prioritize the dependency analysis. FINCAP-4's generalization of the multi-step intervention theorem is a significant result, but it addresses only one consumer of finite observational capacity. Do not change posit (xv) yet." Earlier (#914 comment 7484392683, section 5): "do not adopt that replacement yet. Complete FINCAP-4 and the dependency analysis first. The question is whether a globally finite observer is necessary, or whether finite accessible experimental histories suffice."

## 1. Goal link (§A.47)

Serves #914 under the owner objective "Minimum foundational assumptions" (#914 comment 7483395021) and §A.29's rule that a posit is kept only where observation forces it or a stated result needs it. For every consumer of (xv) in the corpus, the unit decides which finiteness condition its proof actually uses, and from that which recommendation §7's rule returns for (xv). It changes no ledger item, manuscript, kernel module or registry.

## 2. Authority, base and inputs

- **Authority.** Recommendation only. Posit (xv) is unchanged whatever the outcome; any restatement is a separate owner decision (§A.50 item 6), judged under §A.29, with its own propagation unit (§A.25). **Execution needs owner approval.**
- **Text and kernel base.** `origin/main` at `3bc7a92607d793196d4be94d2a38f09d34bff0d4`. Every passage and kernel statement is read there.
- **Object.** Posit (xv), Main §4.5 posit ledger: the finite-capacity clause of the Definition (§1.2, "a proper subsystem with finitely many distinguishable internal states"), from which Lemma 1 gives a finite visible configuration space `C_V`, "consumed throughout §2–§3". Physical property: the observer distinguishes finitely many internal states. Reading, from Main: XV is finiteness of the set of possible states distinguishable at the locus, a uniform capacity bound (§4.3; ledger item (xv): "does not by itself give the uniform bound used"), for one fixed subsystem, so one finite `C_V` for all times and preparations. "Per moment" (§1.2, l.36; Methodology §156) names that configuration space, the same set at every moment; it is not a bound per occurrence. XV is the cardinality of `C_V`; FC3 is finiteness of the union of reached supports, and XV ⇒ FC3 is strict (FINCAP-MIN S3).

## 3. Overlap check

| Prior unit | What it settled | Relation |
|---|---|---|
| CAP-PHYS A3 (branch `research/cap-phys-914-20261130`, `21d74d62`) | 13 Main consumers of (xv) and Lemma 1, each mapped to a *physical* form (K-IND, U-T, U-P; none uses U-O) | Seed list only: physical forms, not the weakest mathematical condition; Main only |
| A1-FCLASS (`main`, `verification/audits/foundations/a1-finiteness-classes-20261117/`) | One class F3 (finite observation), R/S/N per claim, at `411c8388` | Consistency control (§8 P); F3 is not split |
| FINCAP-MIN, -2, -3, -4 (FINCAP-4 head `963217de`) | Kernel verdicts for T1–T8, N1–N5, R1, N2, N4a–c, W, E1, D1–D5 | Row witnesses, reused unchanged; nothing re-proved |
| REV-IV (#1741) | Posit (iii) | Method template; disjoint object; shared rows (finite representative) cited, not reclassified |
| FINCAP-1 (#1070) | Finite test families and carriers (KINF) | Disjoint |
| FINCAP-5 (planned beside this unit) | Intervention dilation with infinitely many starts | May sharpen row I9; not awaited |

New here: one menu applied to every consumer across Main, companion papers, book and kernel, under a rule fixed in advance.

## 4. Condition menu, fixed now

Definitions as in the predecessor records. Observer-side: **XV** ((xv) as stated); **FC3** (fixed finite total capacity over preparations and times); **FC2** (finite per experimental sequence or horizon); **FC1** (finite per observation); **FC3e** (bounded entropy); **WF** (finite support of one law at horizon `K`); **WF-comb** = FS ∧ FHs (every action sequence's comb law finitely supported); **FS**, **FHs**; **FCR** (finite forward closure per root); **FSS** (finite sample space); **G0** (none). Necessary-only conditions, never offered as sufficient: **FD**, **RB**, **BF**. Recorded in a separate field, not observer capacity: **FA** (finite action alphabet); finite `H`, the finite representative, item (xiii).

Relations used in a verdict must cite a witness: XV ⇒ FC3 ⇒ FC2 ⇒ FC1 and FC3e incomparable (FINCAP-MIN O1–O4, S1–S5); WF-comb ⇔ FS ∧ FHs (definitional, `A^K` finite). No other order is assumed; incomparable conditions are not ordered.

## 5. Rows, classes and inventory

**Unit.** A row is one consumer: a result or stated conclusion whose proof uses finiteness of `C_V` (directly, through Lemma 1, or as a kernel `Fintype` visible carrier). A conditional theorem about finite carriers and its application to the observer are separate rows: the theorem as stated is classified (X_l, W or N), and each place where Main, a companion paper or the book applies it to the observer through Lemma 1 to draw a stated conclusion is its own row, classified X_g, W or N by what that conclusion needs. Each displayed or kernel equivalence gives one row per direction (§A.34). Passages whose whole content restates (xv) or Lemma 1 (the Definition, Lemma 1, ledger item (xv) and their mirrors) are the circular set W0: edit targets of any later restatement, not rows.

**Classes.** Each row receives exactly one, read from what its proof uses, not from its wording:

| Class | Meaning | Required witnesses |
|---|---|---|
| X_g | needs (xv) as stated, as a global commitment | sufficiency of XV; for each maximal menu condition `c` with XV ⇒ `c` witnessed and `c` ⇏ XV witnessed on the row's object (after FINCAP-MIN's L0 and L1 collapses), a countermodel satisfying `c` on which the conclusion fails, or a proof that the row's hypotheses entail XV; menu conditions with no witnessed relation to XV are listed as untested, and the class is then X_g with "minimality open"; and the row applies the condition to the actual observer (through Lemma 1), not as a hypothesis of a conditional theorem |
| X_l | needs XV only as a local hypothesis | as X_g, but the finiteness is a stated hypothesis of a conditional theorem about finite carriers |
| W_c | a weaker named condition c suffices | a sufficiency witness for each menu condition recorded; the row records every witnessed sufficient menu condition that no other recorded one witnessably implies, and does not choose among incomparable ones; a model satisfying each and failing XV. "Sharp" only with a countermodel at each next weaker menu condition; otherwise "W, sharpness open" |
| N | needs nothing from (xv) | the conclusion holds with no observer-side finiteness, or the finiteness it uses comes from another named source (finite `H`, finite representative, item (xiii)), which is recorded |
| U | undecided | none of the above established |

Each X row on a rooted object also records whether the statement with its roots restricted to a finite set holds under FC1 or FC2 (field `root-restricted`: holds / fails / open). The field is reported beside the outcome and does not change the class.

A row takes its weakest link and records its layer. A W or N for a Main root is pressure-tested (§A.31): the reviewer names the predecessor countermodel most likely to refute it (S1–S5, the shift, the geometric, `δ_0` and `ℤ`-translation families, E1) and checks that it does not.

**Seed inventory (Main), with the strongest existing result.** The trace (§6) adds rows.

| Id | Consumer | Strongest existing result |
|---|---|---|
| I1 | Stochastic-inverse step, §2.3 | one-sided needs finite carrier (N1c); two-sided none; FCR suffices (W); applied on a finite representative |
| I2 | Readback lemma, §2.3 | FSS suffices (N2); finitely supported law on infinite space unreached (N2f) |
| I3 | Recurrence theorems, §2.3 | finite representative; not examined by FINCAP |
| I4 | Finite `H_V` for the correspondence, §3.1–§3.2 | FC1 per law (T8) |
| I5 | `S ⇔ D ⇔ Q_fb`, process dilation, §3.4 | WF, both directions (R1) |
| I6 | Characterization theorem per horizon | FC2 per horizon (T6a) |
| I7 | Rooted all-time classification | FC3 with finite `H` (T6b); total-substratum (N5) |
| I8 | Capacity floor; C3 necessity | either capacity (N3) |
| I9 | Intervention dilation | WF-comb within FS (D-iff); beyond FS open (D4, D5) |
| I10 | Physical-memory theorem, `ε_min(M_k, n_V)` | not examined |
| I11 | Uniform continuum realization; the abstract's envelope | not examined |
| I12 | Horizon-scale count, §3.1 | not examined; uses a value of `|C_V|` and a cell floor |
| I13 | Infinite-region completion | per-region K-IND (CAP-PHYS) |
| I14 | Observer selection, §4.6 | finite representative (CAP-PHYS 12) |
| I15 | P-indivisibility theorem and near-return corollary, §2.3 (l.113–133); overlap and return (l.145) | finite representative with Lemma 1; (NR) weaker for the conclusion; FINCAP: not examined |
| I16 | Genericity count `P_perm(n_V, n_H)`, §2.3 | not examined; uses `n_V` |
| I17 | Fast-bath bound, §2.3 (l.184) | not examined; uses `n_V` |
| I18 | Stinespring route, §3.2: setup, permutation unitarity, Birkhoff realization, (IP) marginal, measurable-carrier corollary, the "nonempty finite visible system" result (l.374) | not examined |
| I19 | Continuous-spectra remark, §3.1 (l.226), apart from I12's count | not examined |
| I20 | Comb-dimension threshold, §3.4 (l.516–518, l.580) | not examined; uses `n_V` |

## 6. Trace method (§A.19, §A.25, Code Review Rules)

1. **Terms, fixed now, matched case-insensitively:** `(xv)`, `Lemma 1`, `finite-capacity`, `finite capacity`, `finitely many distinguishable`, `finite distinguishab`, `finite visible`, `visible configuration space`, `finite alphabet`, `finite resolution`, `\mathcal{C}_V`, `\mathcal C_V`, `n_V`, `|\mathcal{C}_V|`, `Fintype V`. The pilot count is regenerated by `trace_hits.py` at `3bc7a926` and fixed in `PLAN.md` before freeze. Paragraph identifiers are the file path and the SHA-256 of the paragraph text, not line numbers.
2. **Scope:** every `.md` under `papers/` and `book/` (chapters, appendices, glossary, FULL); `verification/lean/*.lean`; `OIBridge` modules whose docstring names Lemma 1 or the finite-capacity clause (`Finiteness`, `OIRealization`, and `BoundaryRank` as a homonym), and every kernel identifier that a row's paragraph cites, resolved through `verification/lean-manuscript-census.json`. Generated `.tex` is not traced.
3. **Assignment:** each hit paragraph to exactly one of N-use (with a reason: homonym, comparison, mention without consequence), Mi (mirror of a row, same scope; a stronger mirror is a finding), W0, or S (a row). Companion and book rows are traced to their proof sites, Lean included, recording whether the dependence is direct or inherited through a Main row.
4. **Parallel sources (§A.14):** each chapter paragraph is matched to its FULL mirror; a difference in claim is a finding.
5. **Script:** `comp/trace_hits.py` reads files with `git show` at `3bc7a926`, lists hit paragraphs with stable identifiers, and writes counts per file.
6. **W0 and kernel mirrors.** Every W0 passage and every Mi passage, including the docstrings of `OIBridge/Finiteness.lean` and `OIBridge/OIRealization.lean`, is compared with Main's Definition, Lemma 1 and ledger item (xv) at `3bc7a926`. A difference in content (an added premise, a stronger conclusion, a different source of the finiteness) is a finding, listed in `RESULT.md` with its locator. It is not edited here; a correction is a separate unit (§A.25, §A.48). Known at drafting: `Finiteness.lean` l.2–20 and l.146 present a finite boundary-mode premise and a minimal cell volume as Lemma 1's content and source; `OIRealization.lean` l.283 cites Lemma 1 for "a finite total system".

**Completeness:** (T1) assigned paragraphs equal hit paragraphs per file; (T2) every census identifier cited by an S paragraph maps to a row; (T3) every seed row I1–I20, every consumer named in Main's §1.2 Remark (l.62) and in ledger item (xv), and every A1-FCLASS row with F3 = R maps to a row, to W0, or, for an A1-FCLASS claim stated only in a verification record outside the trace scope, to "record-only" with its locator; (T4) a re-run after assignment finds no unassigned paragraph; (T5) the reviewer re-checks every tenth N-use assignment in file order, and one misassignment sends that file's N-use assignments to re-check.

## 7. Decision rule (preregistered)

`comp/dep_decide.py` reads a structured row table (row, direction, class, condition, witnesses, layer, scope) and the trace output, checks each named kernel witness against its `#print axioms` line, and prints the outcome. Over green controls only:

- **KEEP** iff some row is X_g.
- **RESTATE-CANDIDATE c\*** iff no row is X_g or U, at least one row is W, T1–T5 hold, and a witness model satisfies c\* and fails XV. c\* is the conjunction, over W rows, of each row's recorded sufficient conditions, a row with several incomparable conditions contributing their disjunction. It is reduced only by witnessed implications, and no ordering is manufactured. X_l rows are listed with their consumers.
- **JOINTLY-XV** iff no row is X_g or U, at least one row is W, T1–T5 hold, and c\* is witnessed to entail XV. Reported with the rows whose conjunction entails it.
- **NOT-CONSUMED** iff every row is N or X_l, and T1–T5 hold.
- **INCOMPLETE** otherwise, naming each U row and each failed criterion.

A RESTATE-CANDIDATE outcome also records, as inputs to the owner's §A.29 decision only: the rows c\* preserves (its Layer-0 controls), the conclusions and falsifiers lost, and c\*'s mathematical, physical and empirical support. Each condition in c\* carries its own physical property, stated before its formal form, and its mathematical, physical and empirical support (§A.29); where c\* restricts to finite accessible experimental histories, the REV-IV M15 ruling is cited as the owner's reading of the empirical input, not as support; no empirical confirmation is claimed. A failed control voids the outcome. Productivity (§A.31): productive iff some row's class differs from its A1-FCLASS F3 entry or from the predecessor verdict it reuses, or a Lean target (§9) is decided; otherwise CONFIRMING.

## 8. Controls (each can fail)

- **K:** each Lean file exits 0; no `sorry`, `admit`, `native_decide`, `axiom`; axioms within `propext`, `Classical.choice`, `Quot.sound`.
- **T:** T1–T5.
- **HOM:** these paragraphs must be assigned N-use (homonym): Main §3.2 l.312 ("Lemma 1 (boundary bound)"), l.334, l.338; `book/appendix-b-derivations.md` l.64, l.86, l.90; FULL l.5754, l.5776, l.5780; `papers/SM.md` and `papers/Substratum.md` paragraphs containing "Lemma 1c"; `OIBridge/BoundaryRank.lean` l.2 and l.359. The list is fixed in `PLAN.md` by paragraph identifier before freeze. Any other assignment of a listed paragraph, or a listed paragraph missing from the trace output, is red.
- **MUT:** `trace_hits.py` run on a copy of `Main.md` with the standalone paragraph "By Lemma 1 the alphabet is finite." inserted between two adjacent paragraphs that contain no hit must report exactly one more hit paragraph, unassigned, and every other paragraph identifier unchanged. Otherwise red.
- **DEC:** `dep_decide.py` on seven synthetic tables must print: (1) one X_g row → KEEP; (2) one X_g and one U row → KEEP; (3) two W rows with incomparable conditions → RESTATE-CANDIDATE with a two-condition conjunction; (4) two W rows whose conditions are related by a witnessed implication → RESTATE-CANDIDATE with the one stronger condition; (5) one W row recording two incomparable conditions → RESTATE-CANDIDATE with their disjunction; (6) only N and X_l rows → NOT-CONSUMED; (7) one U row → INCOMPLETE. Any other output is red.
- **P:** no row's class contradicts a FINCAP-MIN/2/3/4 verdict, an A1-FCLASS F3 entry or a Main statement. A contradiction is a stop (§10), recorded, not fitted.

## 9. Lean (§A.47 item 5), substantive sharpness only

Admitted only when a row would otherwise be U and the decision moves it between X, W and N; the statement, physical meaning first, is committed before any proof. Candidates:

- **L1 (I2):** N2f, the readback bound for a finitely supported law on an infinite sample space (FINCAP-4 left it unreached). Decides W_FSS versus W_WF. Cap 60 lines.
- **L2 (I10):** the step of the physical-memory bound at which `n_V` enters, with `n_V` replaced by the support size of the visible law at the coupling time. Admitted only if the step is isolable within 120 lines. Otherwise the row is decided on paper, with the reason recorded (§A.47 item 5), and its layer is paper.
- **L3 (I6, I7):** the negative half, the rooted family on `ℕ` with `Γ_0 = I` and `Γ_1(a, ·) = δ_0` (row support 1) has no `RootedRealization` with finite `H` at horizon 1, by FINCAP-4's fan-in argument (`d5`, `d4_ins`) for `RootedRealization`. Cap 40 lines. The positive half (bounded row support, bounded fan-in and finitely many values) is FINCAP-5's question at `|A| = 1` and is not targeted here.

At most 300 new Lean lines; undecided targets leave their rows U.

## 10. Hard stops

A failed control; any forbidden token or axiom; more than 350 Lean lines; a contradiction under P, reported to the owner at once with no manuscript edit; free disk below 500 MB (§A.40; below 250 MB, preserve progress and suspend; 1.9 GB free at drafting); peak resident memory above 6 GB; a Lean invocation over 20 minutes, or more than 20 invocations; a step outside the approval, or a §A.49 mismatch.

## 11. Resources, record and branch

Lean only as `flock <lock-dir>/lean.lock lake env lean <file>`, one process at a time, about 6 GB peak, against the existing build; no Mathlib download or new `lake build`. Python under `nice`, `python3 -I`. Time limit: 2 working days of wall time from approval, then INCOMPLETE with the state recorded. One writer; one independent non-author reviewer (T5 sample, classes, pressure tests). No workflow dispatch, no merge.

Record: `verification/audits/foundations/fincap-dep-914-20261207/` (`PLAN.md`, `RESULT.md`, `TRACE.md`, `rows.json`, `comp/trace_hits.py`, `comp/dep_decide.py`, `lean/FinCapDep.lean` if a target is admitted, with outputs and SHA-256 digests), on branch `research/fincap-dep-914-20261207` from the FINCAP-4 head `963217ded7e8949364b56aa2cde669aa129d69db`. Accountable Issue #914.

## 12. §A.42 item 8 trace

| Reference | Used by | Classification |
|---|---|---|
| `main` `3bc7a92607d793196d4be94d2a38f09d34bff0d4` | the text and kernel traced; census registry | Support on `main` |
| A1-FCLASS on `main` | control P | Support on `main` |
| FINCAP-4 `963217de`, FINCAP-3 `42b3bf53`, FINCAP-2 `cbd4a023`, FINCAP-MIN `c3181af1` | row witnesses (§5); countermodels for pressure tests | Support off `main`: a gap, closed only by landing with or after them; this branch descends from all four |
| CAP-PHYS `21d74d62` | origin of seed rows I1–I14, each restated here with its Main locator | Provenance: no control, rule or verdict uses its content |
| FINCAP-5 (if its result is used for I6, I7 or I9) | that row's witness | Support off `main`: a gap, closed only by landing with or after FINCAP-5; otherwise the row stays U |
| REV-IV plan, ruling M15 (#914 comment 7487438236, item 3) | physical motivation stated in §7 | Provenance |
| #914 comments 7487438236, 7484392683, 7483395021 | direction, goal link | Provenance |
