# Unit plan MEAS-EXIST: recorded measurement gates re-judged under the existence criterion

Planning only. Authority: #914 c.7463632907 and c.7463668990 (`amaybaum`, 2026-12-06T19:45:02Z: "applying this distinction throughout the research programme").

## 1. Goal link (§A.47)

The unit serves #914 through #866, #1147 and #1794. It covers each recorded gate, stop, deferral and lane criterion that turned on the formation of observers or apparatus. For each, it decides whether the capability concerned exists under clauses (a)–(c). It maps each item to one of the owner's questions:
- Q1: can ordinary physical systems perform measurements?
- Q2: which limitations follow from being embedded?
- Q3: do those limitations explain the structure of quantum mechanics?

Statuses change only by owner decision on the result.

## 2. Operational criterion

The levels are those of the accepted criteria audit (`verification/programmes/oi-qm/reconstruction/sourcing-criteria-audit-914-20261203/`): functional (R-f) and operational (R-o) realizability, formation (F), typicality (T), necessity (N).

Existence means R-f and R-o for a stated arranged configuration. F and N belong to formation; T belongs to the measure selection, posit (iv). Neither is tested here: a candidate F or T part is dropped from the existence requirement, not shown. The clause tests:

- **(a) One law, no outside access.**
  - Every coordinate, apparatus included, evolves under the item's posit (xiii) update.
  - Nothing is written after time 0.
  - There is no postselection except on a herald the update writes, with its failure mass kept (D-OB7, Q9).
  - The readout reads only the declared holder; any other read is private access.
  - Settings are fixed before time 0.
- **(b) Realizable.**
  - From the stated configuration, or a stated law with a free target, the update prepares, interacts and records at stated times, meeting Q-CON's conditions (i)–(iii): R disjoint from T and unconstrained at time 0, R prepared at t, and a nonconstant function of T determined by R at s > t. A transfer with no prepared holder (SM §4.1.2's half-turn at qL/2) is reported separately as a transfer, not as a pass.
  - This is checked exactly for every target value over one full orbit period.
  - Persistence is checked over the item's named use, which is two opportunities where SC-04 requires it.
- **(c) Not built in.**
  - (c1) Law-blindness: the arrangement and decoder are identical for every law in a declared class Π of at least two target laws that differ on the target statistic. The decoder is drawn from a class fixed in this plan (linear over Z/q for E1; the recorded decoders for E2–E3), and each parameter's source, recorded before the run, does not cite the target statistic.
  - (c2) Response: for each law in Π, the record law equals its exact pushforward.
  - (c3) Ablation: with the target fixed, the record statistic collapses.
  - (c2) and (c3) follow from a pointwise record identity on a noiseless arrangement. They discriminate only where the arrangement carries free environment bits (E2, E3).

**Controls, run first.** Any failure voids every verdict.

| Control | Construction | Required result |
| --- | --- | --- |
| K-valid | Q-CON's Q4 construction at L = 12, P = 4, q = 3 (`holder_two_step`; outside E1's sizes, literally checked in Q-CON control W) | accepted |
| K-hard | the apparatus stores a pre-sampled string with the target law, and the decoder ignores the target | fails (c1) and (c3) |
| K-tuned | a threshold decoder 1[c_T < k] on an exact copy, k taken from a named target probability | fails (c1) on the recorded provenance check; it passes (c2) and (c3) |
| K-inject | a write after time 0 | fails (a) |
| K-one-tick | one-tick retention where two opportunities are needed | fails (b) |
| K-wire | a translation carrying T's value to an unprepared R (the half-turn at qL/2; R = T at s = 0) | fails (b) |

## 3. Inventory

"F" means the stop turned on the origin of a configuration, law or resource, and "T" on its typicality under a selected measure. Only the F and T parts of items are candidates; a step touching the measure selection, posit (iv), stops the unit.

| # | Item (source) | Recorded | Clause | Q | Disposition |
| --- | --- | --- | --- | --- | --- |
| 1 | Q-CON case (B), even L ≥ 6, and (C) at L = 4 (#1794 c.7462971895; branch record) | lane criterion not met: readiness from boundary data | F | Q1 | E1 |
| 2 | SM §4.1.2 scope: fixed environments unsourced; orbit-period check not performed | open | F; (b) gap | Q1 | E1 |
| 3 | L1 criterion "without importing an external observer or controller" | criterion | (a) | Q1 | stays, read as (a) |
| 4 | CP-PREP-1 (`controller-preparation-1-20261108/SELECTION.md` §4) | gate NOT PASSED | (a)/(b): Fredkin–Toffoli follows another law; the producer and timing part is F | Q1 | candidate stays failed; F part to E2 |
| 5 | NATIVE-PREP-SRC-1 (`native-preparation-source-1-20261110/`) | stopped, unsourced | F (no producer of bank or request) | Q1 | E2 |
| 6 | NATIVE-INT-SRC-2 (`native-interaction-source-2-20261110/`) | blocked | producer F; persistent record and access (b)/(a), undecided | Q1 | E3 |
| 7 | Common incoming law for both requests (CP-PREP-1 §2; SC-04) | required | (a)/(c): setting independence | Q1 | stays |
| 8 | O-RDY (#1147): N-1–N-7; N-8 origin rule (SC-10) | open | (b); N-8 F | Q1 | N-8 to E4 |
| 9 | #914 c.6563412734, decision 7 (readiness-dependent work held) | held | "until readiness is sourced" is F; the bar on inferring readiness from a record that requires it is (c) | Q1 | F part to E4; the bar stays |
| 10 | Same comment, decisions 4 and 5 (derived access; one tick is not persistence) | standing | (a); (b) | Q1 | stay |
| 11 | #914 c.6566997020: D-07(a); K-16 | standing | D-07(a) is (b); K-16's tailoring bar is (c); its H-sel ceiling is T | Q1 | D-07(a) and the tailoring bar stay; the ceiling to E4 |
| 12 | #914 c.6777841157, gate 1 (executability) | NOT PASSED | (b), with an F reading of "supplies" | Q1 | E3 |
| 13 | Same comment, gates 2 and 3 | open | not formation | Q3 | stay |
| 14 | #914 c.6875046763: E independently justified | target | §A.29 | Q3 | stays |
| 15 | SC-04 (#1377), SC-05 (#1363), SC-06 (O-ACC), SC-18 (TUNE-1), SC-19 (PSH), SC-20b (NSC-2 regress), SC-24 (controller) | unsourced / NOT PASSED | F excess (audit §II.5); imported equations, baths and reads are (a)/(b) | Q1 | F parts to E5 |
| 16 | December portfolio stops (native-preparation-quantum-behaviour 1, native-producer-capture-marker 1, two-path, organized-preparation, access-detection-erasure, hobs-*) | unsourced precursor | mostly F; capture-marker also (b): rounding excludes the line target | Q1 | E5, per record |
| 17 | SC-08 A1 source gaps (#1324 and others) | source gap | justified at F and T (audit §II.5, traced through i11) | Q1 | stays |
| 18 | SC-09 μ selection; #1059 (c) "physical factory" | open | T, law selection; factory F | Q3 | factory to E5; μ stays |
| 19 | #868, preparer for the pair operation | blocked | (b); preparer F | Q3 | preparer to E5 |
| 20 | PREP-REGRESS-1 i17; readiness budget; `no_copy_unready`; i3 | theorems | none | Q2 | stay; used as controls |
| 21 | "Physical measurement sourcing NOT PASSED" (#866, about 290 restatements) | NOT PASSED | from SC-03–06 | Q1 | owner decides on result |
| 23 | HMT (#1794), narrowed at c.7463729203 to the cone bound NC-C | running | not formation: a limit on embedded observers | Q2 | out of scope; Q-CON case (B) is judged here as item 1 |
| 24 | SC-03 (#866 source gate; PREP-REGRESS-1 NSC-2, NSC-5), components (d), (e) | NOT PASSED | F, T excess (audit §II.5); components (a)–(c) kept | Q1 | (d), (e) to E5; NSC-5 kept as the condition for unconditional statements |
| 25 | #866 row "Native preparation/request source" (#1358 carryover) | blocked: qualifying native source | F, T | Q1 | E2 |

**Formation-targeted units, not reassessed.** These are put to the owner and grouped as the separate question FORM:
- #1735, the self-imaging producer (draft; its L6 seed is unsourced in every outcome);
- #1062 OBS-EMERGE (bare formation; authorization exhausted);
- #1597/#1782, the localized-standard formation (supporting tier, #914 c.7446188258).

## 4. Method and decision rule

**Step 0 (census).**
- Start from the audit's F-excess criteria (§II.5: SC-03–06, 09 selection branch, 10, 18, 19, 20b, 24; SC-13 belongs to #1735, which is listed under FORM).
- Add the threads above.
- Search open Issues and `verification/` on `main` for "unsourced", "producer" and "NOT PASSED".
- Quote and classify each stop's first missing link.
- The reviewer re-classifies the candidates blind; any disagreement goes to the owner.

**E1 (items 1–2).**
- Arrangements: Q-CON's witness cosets (P = 2 at L = 6, P = 4 at L = 8, P = L at L = 4) and SM §4.1.2's fixed rests.
- Update and readout: `leap (waveF 1 L q 1)` for q = 3, 5, with a linear decoder on R at s.
- Target law Π: uniform, plus one non-uniform law on T.
- Check: exact over qL steps. (b) and (c) follow from Q-CON's (i)–(iii); the informative content is the controls and, for the ring statements at these sizes, the orbit-period computation SM's scope names. The torus statements stay unchecked.

**E2 (items 4, 5, 25).**
- Arrangement: β_c, and preparation-loading's precursor under η, on the binary ring with L = 9–11.
- Update: F(u, v) = (f(u) ⊕ v, u).
- Target and Π: the request c, under a uniform and a biased law, with η the same for both.
- Check: exact enumeration over the support, for both values of c, of whether the forward-loading identity delivers c to the holder (a confirmation of preparation-loading's paper identity).

**E3 (items 6, 12).**
- Arrangement: E2's precursor plus a blank holder.
- Check: physical-interface §5's write, retained over two opportunities, with a law-blind record of the setting and Z.

**E4 (items 8, 9, 11).**
- Readiness from a stated configuration is witnessed by E1–E2 and `cone_budget_tight`.
- Measure-carried readiness is tested against (a).
- T parts (row 11's H-sel ceiling, row 25) are not tested; the existence verdict is reported for the arranged configuration and the typicality question stays open.

**E5.** For each item, the components that audit §II.5 keeps are listed with the record's own forward result for each. No control runs here, so E5 issues no pass: each item is "fails (a)/(b)/(c) as recorded" or undecided, and a pass needs a separate construction unit.

**Decision rule (preregistered).**
- Outcomes per item: passes existence / fails (a) / fails (b) / fails (c) / undecided.
- Order of checks: controls, (a), (b), (c1), (c2), (c3). The first failure is the verdict.
- A script prints the verdict lines from the check booleans and the sizes.
- A pass establishes Q1 for that arrangement, rule and size only; not formation, typicality, Born statistics, quantum coverage or soundness, or any status change.

## 5. Records, ledger, Lean, resources and stops

- **Records.** No frozen record is edited: the three #866 screens and their status notes, the audit, Q-CON's RESULT and the legacy records. The new record goes in `verification/programmes/oi-qm/reconstruction/meas-exist-914-20261206/`. E1 uses Q-CON's paper derivations, enumeration and kernel results, on branch `research/qcon-1794-20261206` at `4c75c7c9`, off `main`; #1147 c.6894144708 and the #1735 branch are cited only as provenance. The record lands only after the Q-CON record is on `main` by a separate owner merge decision (§A.50 item 1), or with E1 narrowed to SM §4.1.2's kernel results on `main` (§A.42 item 8).
- **Manuscript.** SM §4.1.2 is not edited here. Any correction is separate, approved by the owner and propagated under §A.25.
- **Posit ledger.** Unchanged. An arrangement is never presented as posit (xiv). A step needing a premise stops the unit (§A.50 items 2, 6).
- **Lean (§A.47 item 5).**
  - Not used. E1's existence statements are already kernel results (`holder_two_step`, `region_prep_coset`, `ring_copy_cur`, `ring_memory_reuse`); reassembling them adds no mathematics. A Lean target is proposed only if E2 or E3 yields a statement not in the kernel.
- **Resources.** One writer, one non-author reviewer re-running each pass; literal enumeration up to 2²² states for E2–E3; E1 by exact linear algebra over Z/q, with literal coset checks as in Q-CON control W; no new CI.
- **Stops.** The unit stops on:
  - a failed control;
  - a classification dispute;
  - a check that needs a new construction, a premise or an edit to a frozen record;
  - drift into formation.

## 6. Most likely wrong assumption

The likeliest error is assuming the old producer requirements carried only formation content. Item 7 and SC-20b's regress clause also guard against an arranger who correlates the configuration with the target or setting. They are kept, and K-hard and K-tuned test that (c1)–(c3) detect such a correlation. Law-blindness is necessary, not sufficient, for a statistical target: a pass answers Q1, never Q3.
