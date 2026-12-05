# Measurement interaction, interference recovery and stable records: plan (paper-only)

**Authority.** Owner `amaybaum`, #914 comment 7434567212 (2026-12-05): "Our highest scientific priority should return to understanding the physical measurement interactions that distinguish classical and quantum observations, particularly through the existing purification findings and their relationship to double-slit interference, quantum erasure and Schrödinger's cat." Adopted scope: "a paper-only investigation of how purification and operational reversibility bear on double-slit interference, quantum erasure and the cat setup, building on the existing purification findings (#1758) and records without repeating them."

**Goal link (§A.47).** #914 OI ↔ QM line, measurement sourcing. The unit decides which property of the system–apparatus interaction, stated in OI's substratum and interface terms, separates recoverable interference from a stable record, whether that property is purification, operational reversibility or neither, and whether the open hypothesis H-ARCH (#1758 RESULT) covers the three setups. It does not decide whether any premise should be adopted.

**Constraints.** Paper only: no computation, simulation, probe or Lean build; existing scripts may be read. No new premise is adopted. No web access; literature not read in this unit is labelled as recalled. Physical measurement sourcing remains **NOT PASSED**. Gates, holds, deferrals and posit-ledger entries are unchanged. The #1758 investigation (purification-914-20261205) is cited, not repeated.

**Drafting note.** This plan was written after reading the sources listed below and before any analysis was recorded. The decision rules and the productivity test are fixed here and are not revised once results are in.

## Question

Q0. What property of the physical interaction between system and apparatus, stated in OI's substratum and observer-interface terms, separates the case in which interference is recoverable (erasure possible) from the case in which it is not (a stable record; the cat)? Is that property purification, operational reversibility, or neither?

Sub-questions, one per setup, each answered in three columns: what OI's existing results derive; what they only represent; where the derivation fails or is open.

- SQ1. Double slit with and without which-path coupling: fringes; suppression by marking; single-event exclusivity; the trade-off between path information and visibility.
- SQ2. Quantum eraser (delayed choice): invariance of the earlier marginal under the late choice; conditional fringes; the one-sided form (fixed system read) and the two-sided form (free reads on system and marker).
- SQ3. Cat / amplified record: record formation; persistence; non-erasability; macroscopic superposition.
- SQ4. The separating property (Q0).
- SQ5. Whether one measurement architecture (H-ARCH) covers SQ1–SQ3.

## Definitions carried from #1758

MR, OR, TR, CPR, PUR and HIR as defined in purification-914-20261205/RESULT.md Q2. This unit splits OR into **OR-T** (an available transformation inverting a contact on the carriers it acted on) and **OR-E** (an available effect on every carrier of the which-path information, sufficient for delayed sorting without inversion). Both are relative to the observer's available operations.

## Decision rules (preregistered)

**Classification of an item (SQ1–SQ3).**
- DERIVED: a paper chain from OI's substratum and interface to the statistic, with every supplied input named, no input equal to the target statistic or tuned to it, and no quantum rule inserted. A chain with named supplied preparations is DERIVED-CONDITIONAL on them.
- REPRESENTED: reproduced by a construction whose inputs include the target statistics, or a preparation chosen to reproduce them.
- FAILS: a record or paper argument shows the existing construction cannot reach the target under its stated premises.
- OPEN: none of the above is shown.

**SQ4.** A property X is the separator iff, in each setup, a paper argument or citation shows X holding in the erasure-possible case and failing in the stable-record case, with X stated in OI terms. Separately, X distinguishes quantum from classical iff it holds for the quantum description and fails for a classical HIR description of the same setup. Both verdicts are reported; neither implies the other.

**SQ5.** H-ARCH covers a setup iff every DERIVED or REPRESENTED item of that setup is obtained inside its single architecture. It is excluded for a setup iff a cited theorem bounds its statistics below the target under named premises. Otherwise open.

**Support layers.** [K] kernel-checked (cited round); [C] corpus paper argument on `main` (cited); [A] this unit's paper argument or exact algebra, unreviewed; [P] statement checked against a source in #1758 with recorded digest; [L] literature recalled, not re-read; [Q] conjecture.

## Productivity test (§A.31, fixed before analysis)

A finding is a **gem** iff (i) it yields a fact strictly stronger than a restatement of the cited records, and (ii) it either constrains H-ARCH, a named hypothesis or a manuscript claim, or exposes an unstated assumption in a cited record. Otherwise it is a non-gem (coherence relabelling) and is recorded only. Each finding is classed NEW / POSITIVE / ELABORATING / CONFIRMING / BORDERLINE. A branch whose outcome favours the framework receives a stated pressure test before acceptance.

## Method and stop rule

Depth-first over numbered branch nodes; each node closes with an explicit check (algebra, citation with path, or counterexample) and a recorded verdict. Select the decisive branch at each level. Stop a branch at its first decisive verdict or at a wall (needs computation, a new premise or source access). Stop the unit when every sub-question has a verdict and one further pass over the nodes yields no NEW finding, or after fifteen nodes.

## Sources

On `main` at `35580d26`:
- `papers/Main.md` §3.3 (screening theorem; H-Bell), §3.4, §4.1 (double slit); `papers/Substratum.md` §6.3 and Proposition 24.5; `book/ch01-observation.md` §§1.6, 1.10, 1.11 (cat); `book/glossary.md` (cat state).
- `verification/programmes/oi-qm/reconstruction/`: `two-path-interference-914-20261202/` (results 1–6, SHARED-FIXTURE, SYNTHESIS); `native-preparation-quantum-behaviour-914-20261202/` (2-WHICH-PATH, 3-INDIVIDUAL-DETECTION, 4-ERASURE, 5-CONTEXTUALITY results); `access-detection-erasure-914-20261202/` (results 1–3); `native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md`; `recform-914-20261130/REPORT.md`, `recform2-914-20261130/REPORT.md`; `hobs-operational-purification-914-20261202/1-GEOMETRY.md`.

Off `main` (cited for context; no claim here rests on them beyond what is restated):
- `purification-914-20261205/` (PR #1758): RESULT.md Q2 (deterministic-channel consequence), Q4 (Proposition P), Q5 (Proposition R), H-ARCH and tests (T-a)–(T-c); SYNTHESIS.md and PRESERVATION.md.
- `regime-selection-914-20261205/` (R-SEL, PR #1757): Lemma A as restated in #1758.
