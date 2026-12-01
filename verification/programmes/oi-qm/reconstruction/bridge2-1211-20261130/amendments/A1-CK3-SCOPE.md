# OI-QM-BRIDGE-2: amendment A1, scope of CK-3 (reduction)

## Standing

- **What this is.** An amendment to the frozen plan at `84b763b946c48a17b8552516195d17af6bf51684` (PR #1681). It extends the reduction stage (PLAN §5 Stage 3, CK-3; PLAN §6) to the two Masanes–Müller variants, alongside R-CH. As the owner directed, it also adds controls C-9 to C-12 for that extension (§6), the CK-4 reporting rules of §3 to §5, and the guard of §7. It changes nothing else.
- **Why.** CK-2c (`5d1e0a44ff46bd672a4cbc723b4dcf213801fb29`) decided the ranking at §4 step 1, with R-CH/a and R-CH/c jointly first. Under the frozen PLAN §5, reduction would apply to R-CH only. CK-2c finding F-B1 records why that ordering does not measure explanation. The owner chose option (b) of CK-2c's Q-B2-1.
- **Authorization.** #914 comment 7288634897 (`amaybaum`, 2026-11-30T18:57:55Z), also at PR #1681 comment 7288635521, quoting the owner:
  - "Confirm BRIDGE-2 option (b). Extend CK-3 to both versions of the Masanes–Müller route alongside R-CH. Obtain targeted independent confirmation of the amendment, then proceed. This is explicitly authorized. No further confirmation is required."
  - "R-CH — Establish what follows when quantum mathematical structures are supplied. R-MM with FP-4 — Identify the additional operational and physical assumptions required for quantum reconstruction. R-MM with perfect distinguishability and measurement mixing — Investigate whether replacing FP-4 improves physical justification, even if its logical content remains. For each assumption, determine whether it is necessary, redundant, derivable, weakenable or potentially explained by a common physical principle."
  - "Do not retrospectively change the frozen ranking. Report R-CH's first-place ranking alongside its limitation: filling explanatory gaps with imported quantum structures does not constitute an independent reconstruction. Distinguish mathematical completeness from explanatory power in the final assessment."
  - "Partially supported premises must not be mistaken for fully physically justified ones."
  - "Our objective is now to identify the smallest physically defensible set of assumptions sufficient to derive quantum mechanics, rather than the shortest mathematical route that reproduces it."
- **Governing rules.** AGENTS.md §A.41 (an amendment to a frozen plan, with the original kept), §A.50 item 5 (owner approval, above), §A.31, §A.29.
- **Confirmation.** A targeted independent confirmation of this amendment precedes CK-3.

## 1. Extension (amends PLAN §5 Stage 3)

PLAN §5 Stage 3 reads: "§6 applied to each non-owned member of the chosen T_cond, and to the runner-up where the ordering was decided at step 2 or 3." Under A1, CK-3 applies PLAN §6 to each non-owned member of these T_conds, as CK-2c §2 fixes them:
- R-CH/a and R-CH/c, the chosen T_conds, jointly first;
- R-MM/v1: GPT-AFF(a)(b), FP-1, FP-2, FP-3(a)(b), NS, PK-LOC, CP-SUBS, PK-CONT(a)(b), FP-4;
- R-MM/v2: as v1, with FP-4 replaced by R5′ and MEAS-MIX.

Further terms:
- Each member is reduced within its own route's T_cond. A label is relative to that T_cond: the same member can carry different labels in v1 and v2.
- R-CH/b, R-K and R-TRIV are not reduced.
- **Owned members** (PLAN §5, unchanged) are not reduced. They take the owning unit's outcome:
  - FP-4: the owning unit's finding F-1 (AOP-INTERFACE-2 REPORT r1 at `2b19aad1`): ELIM as an explicit premise of Σ_MM, and DERIV from R5′ with MEAS-MIX and Masanes–Müller Requirements 1–4 (Masanes–Müller Lemma 9), logical content retained. That unit's label is INCONCLUSIVE and its record is off `main`, so every use carries PROVISIONAL-ON-INPUTS.
  - The relation of R5′ and MEAS-MIX to FP-4, including I-9 at Q-RED R-2 and R-3, is also owned by AOP-INTERFACE-2 and is reported as its outcome.
- R5′'s and MEAS-MIX's relations to R-MM's other members are in scope here. A reduction of MEAS-MIX against R5′ that would decide the owning unit's Q-RED R-3 (closure of the measurement set) is passed to AOP-INTERFACE-2 as an input and recorded here as OPEN (owned).

## 2. The owner's five-way question, mapped onto PLAN §6

The frozen labels are used unchanged. One annotation is added because no label carries "common principle". The annotation never enters PLAN §4, PLAN §8 or Axis X.

| Owner's term | PLAN §6 label | Conditions (as frozen in §6) |
|---|---|---|
| derivable | DERIVABLE (or DERIVABLE-CANDIDATE, which counts as OPEN) | a proof of a from T_cond \ {a} with E links |
| redundant | ELIMINABLE | the route closes at the same interface without a, by a proof not using a |
| weakenable | WEAKENABLE | a named a′ strictly weaker, with a separating witness, that closes the route |
| necessary | NECESSARY-RELATIVE | a countermodel satisfying T_cond \ {a} and the E links used, failing a named closure structure; relative to the stated class |
| potentially explained by a common physical principle | annotation **UNIFICATION-CANDIDATE**, printed beside the member's §6 label | see below |

**When UNIFICATION-CANDIDATE is printed.** Only when all of the following hold:
- two or more members of one route have frozen motivations (CK-2b(i), CK-2c §2) that name the same physical property;
- no derivation between them is proved (otherwise DERIVABLE or ELIMINABLE applies);
- the common property is stated in words already in those frozen dossiers, quoted from each.

**What it does not do.**
- It introduces no member and no hypothesis (PLAN §2: members are frozen at CK-2b(i)).
- It asserts no derivation.
- A common principle that would need a new statement is listed under CK-4's open questions, not here.

## 3. Frozen parts (unchanged)

- The §4 ranking, CK-2c's record and its §8 label (GAP, PROVISIONAL-ON-INPUTS) are unchanged.
- Controls C-1 to C-8 are unchanged.
- **R-CH's rank 1 and F-B1.** Wherever CK-3 or CK-4 reports R-CH's first rank, it prints with it CK-2c finding F-B1 and the owner's sentence: "filling explanatory gaps with imported quantum structures does not constitute an independent reconstruction."

## 4. Two axes for CK-4

CK-4 reports every route on two separate axes, and neither is collapsed into the other.

- **Axis M, mathematical completeness.**
  - Which closure structures the route reaches, at which interface, and through which categories: E, E-PUB, H, IQ, REPRESENTED-ONLY.
  - IQ members and representations count on this axis.
- **Axis X, explanatory power.** Only these count:
  - structures reached through no IQ member that names them (§4 step 4);
  - the physical support level of each member on which those structures rest, printed per conjunct;
  - native supply by OI (E links on `main`);
  - consequences beyond the target.

  A structure reached only by IQ, or only by representation, scores zero here.

## 5. Status of R5′ and MEAS-MIX

- **PARTIAL is carried unchanged.** Both are H at physical PARTIAL (CK-2c §2), and every report prints that score. Neither is described as physically justified (§A.29; owner, quoted above).
- **What "improves physical justification" means.** For the owner's question on R-MM/v2:
  - A replacement counts as an improvement only on this comparison: every replacing conjunct's physical score is strictly higher than the replaced member's.
  - FP-4 is ABSENT-AT-BOUND (CK-2a X3). R5′ and MEAS-MIX are PARTIAL.
  - CK-4 states the result in exactly these terms: "from ABSENT-AT-BOUND to PARTIAL, logical content retained (derived by Masanes–Müller Lemma 9; owning unit's outcome: ELIM as an explicit premise, DERIV)".
  - The text is generated from the scores, and no stronger wording is used.
- **MEAS-MIX.** Its unstated status in Masanes–Müller (AW-AIF2-1, BORDERLINE in the owning record) is printed with it.

## 6. Controls for the extended reduction (run before any CK-3 label; known answers)

| Id | Control | Known answer | Source of the answer | A failure voids |
|---|---|---|---|---|
| C-9 | NS within R-MM/v1 | DERIVABLE from FP-3(a), with every hypothesis of Barrett's Corollary 1 matched to a member of T_cond \ {NS} or an E link (E-PUB rule). If NS is DERIVABLE, CK-4 reports that this bears on L10's CK-2c category, without revising CK-2c | Barrett, quant-ph/0508211v3, Corollary 1 (no-signalling from Assumption 4) | the reduction labels of R-MM/v1 and v2 |
| C-10 | MEAS-MIX against FP-1 and GPT-AFF(a)(b) within R-MM/v2 | Not derivable from {FP-1, GPT-AFF(a)(b)} alone. On a ball state space, which satisfies FP-1 and GPT-AFF as frozen, the sharp family with the unit consists of effects and is not mixing-closed. This does not decide MEAS-MIX's §6 label, which is taken against all of T_cond \ {MEAS-MIX}; the countermodel fails R5′. | kernel `not_fullEffects_of_orbit` (EffectSpace), "neither mixing closed nor the full effect set"; FP-1 and GPT-AFF as frozen in CK-2b(i) §3.1 | the reduction labels of R-MM/v2 |
| C-11 | each of C(i) to C(v) within R-CH/a | For each condition, PLAN §6 rules 1 and 2 do not fire and rule 4's countermodel exists: a `FiniteOperationalTheory (Fin 2)` (so CMK holds) satisfies the other four and the sealed OI core, fails that condition, and so fails T-M (`exactAll_iff_physical_general`). The label is NECESSARY-RELATIVE unless rule 3 fires first with a named a′, which this control does not decide. | kernel `five_way_minimality` (RankGapTheory) | the reduction labels of R-CH/a |
| C-12 | PK-CONT(a) within R-MM/v1 and v2 | PLAN §6 rules 1 and 2 do not fire and rule 4's countermodel exists, in v1 and v2: classical probability theory satisfies the rest of Σ_MM, and R5′ and MEAS-MIX, and fails PK-CONT(a), T-U and T-F. The label is NECESSARY-RELATIVE unless rule 3 fires first with a named a′, which this control does not decide. | Masanes–Müller, 1004.1483v4 ("the only possibilities are CPT and QT"; continuity "singles out QT") | the reduction labels of R-MM/v1 and v2 |

**Why these are not restatements.**
- C-9 and C-12 come from published theorems whose statements are independent of this unit's labels.
- C-10 rests on a kernel countermodel. The UNIFICATION-CANDIDATE annotation is not a control answer: §2 generates it and §7 tests it.
- C-11 rests on a kernel independence theorem.

**Failure handling, under PLAN §7's rule.** A failed known answer is first checked against its source. It voids only the reduction labels named in its row, never CK-2c, and it is disclosed.

## 7. Guard (§A.31)

Before entry, every favourable reduction outcome receives a maximum-skepticism pass, recorded beside it. That means every DERIVABLE, DERIVABLE-CANDIDATE, ELIMINABLE or WEAKENABLE label, every UNIFICATION-CANDIDATE annotation, and §5's improvement statement. The pass checks:
1. the hidden premises of the cited proof;
2. that every premise used lies in the frozen T_cond or is an E link;
3. the C-3 panel, i.e. that the reduced T_cond still excludes every panel member failing a structure it claims;
4. that no IQ content enters through the proof.

An outcome that fails any check is entered as OPEN, with the failing check named (PLAN §6 rule 5). No reduction re-scores physical support (PLAN §6, unchanged).

## 8. What A1 does not do

- It does not change the ranking, CK-2c, any frozen control, any member's score or any category.
- It adopts no premise, introduces no member and authorizes no work beyond CK-3 and CK-4 as extended here.
- It reduces no member owned by a sibling unit.
