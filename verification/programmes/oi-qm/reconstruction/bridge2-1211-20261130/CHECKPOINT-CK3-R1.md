# OI-QM-BRIDGE-2: checkpoint CK-3, revision 1 (corrections)

## Standing

- **What this is.** The corrections to CK-3 that the owner ruled on, recorded in a new file. The committed CHECKPOINT-CK3.md (`827076913382d28f90f7d39c2a7ff9ba18a5b40a`) is not changed. Each correction names the CK-3 text it supersedes.
- **Ruling.** #914 comment 7289371615 (`amaybaum`, 2026-11-30T19:25:35Z), quoting the owner. The rulings table:

  | Decision | Ruling |
  |---|---|
  | Q-B3-1 | "Approve C-10′. Preserve the failed original control and document its incorrect expectation." |
  | Q-B3-2, R-3-1 | "Accept. No-signalling remains DERIVABLE, with the causality dependency explicitly recorded." |
  | Q-B3-2, R-3-2 | "Reject. Continuity remains NECESSARY-RELATIVE." |
  | F-R1 | "Narrow the finding and acknowledge the existing literature result." |

  "Record the corrections without modifying historical checkpoints, then proceed to CK-4 under the existing authorization."
- **Review.** The targeted independent check of CK-3 returned REVISE: PK-CONT(a) to NCB is an equivalent replacement given the rest of T_cond, not a weakening. The owner adopted its recommendations.
- **Plan, amendment, pin.** Plan `84b763b9`; A1 `d7fa9618`; `D` = `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. No premise is adopted.

## 1. Q-B3-1: control C-10′ (replaces C-10's expected value; C-10's failure kept)

- **C-10 as frozen, kept on record: FAIL.** Its known answer included the clause "the countermodel fails R5′". That clause was false: the ball with the sharp family and the unit satisfies R5′ (CK-3 §1). The defect was introduced at confirmation of A1 and was not drawn from a source.
- **C-10′ (owner-approved replacement, §A.41).**

  | Id | Known answer | Obtained | Result |
  |---|---|---|---|
  | C-10′ | "Not derivable from {FP-1, GPT-AFF(a)(b)} alone: on a ball state space, which satisfies FP-1 and GPT-AFF as frozen, the sharp family with the unit consists of effects and is not mixing-closed (`not_fullEffects_of_orbit`)." | as CK-3 §1, decisive part: `EffectsOn (eball d) (sharpUnitFamily d)` and `¬ MixingClosed (sharpUnitFamily d)` | PASS |

- **F-R5 [P-here].** "The countermodel satisfies R5′". This is a finding, not a control answer. Every interior state of the ball is completely mixed. Each boundary state b is perfectly distinguished from −b by {sharpEff(b), sharpEff(−b)}. This agrees with Masanes–Müller's proof of Lemma 9. It bears on Q-RED R-3 and is OPEN (owned by AOP-INTERFACE-2).
- **Supersedes.** CK-3 §1, row C-10's Result cell ("FAIL … voids the reduction labels of R-MM/v2 only"), as the operative result. The FAIL stays recorded above. Also CK-3 §3's heading "computed line (not the outcome …)".

## 2. Q-B3-2, R-3-1 accepted: disclosure E-a

- **C-9 note, amended** (supersedes the CK-3 §1 C-9 note's matching sentence). NS is DERIVABLE from FP-3(a) and GPT-AFF(b), together with normalization of the later operation (reading R-3-1).
- **R-3-1, restated** (supersedes CK-3 §6 R-3-1).
  - Normalization over an operation's complete set of outcomes is read as part of "outcome probability".
  - It carries the content of causality: Chiribella et al., Axiom 1, "The probability of preparations is independent of the choice of observations" (1011.6451v3).
  - CK-2c removed that content from R-MM's T_cond as member FP-5, because Masanes–Müller's theorem matches no hypothesis to it.
  - NS's derivability therefore depends on causality, carried by this reading.
- **F-R2, restated** (supersedes CK-3 §5 F-R2's last sentence). "What OI lacks is a source for FP-3(a) (the operational separation of subsystems) and for the normalization of R-3-1 (causality), not NS itself."

## 3. Q-B3-2, R-3-2 rejected: PK-CONT(a) is NECESSARY-RELATIVE

- **Supersedes** the PK-CONT(a) row of CK-3 §2.3, the PK-CONT(a) note, the row "PK-CONT(a) WEAKENABLE to NCB" in CK-3 §4, and CK-3 §6 R-3-2.
- **Label.** PK-CONT(a): **NECESSARY-RELATIVE** in R-MM/v1 and R-MM/v2, by C-12 (classical probability theory satisfies T_cond \ {PK-CONT(a)} and fails PK-CONT(a), T-U and T-F).
- **Why rule 3 does not fire.**
  - Given T_cond \ {a}, NCB is equivalent to continuity, not strictly weaker. The square gbit violates T_cond \ {a}, because Masanes–Müller show that the only theory with finitely many pure states meeting the requirements is CPT. So it is no separating witness within the route.
  - Without T_cond \ {a}, a does not imply a′: the classical bit with the trivial reversible group has a connected group and two pure states.
  - So NCB is a replacement, not a weakening.

## 4. F-R1, narrowed (supersedes CK-3 §5 F-R1)

- **F-R1 (CONFIRMING; Masanes–Müller's own remark).** Given the rest of R-MM, continuity is equivalent to a non-classical bit. Masanes–Müller: "all the analysis in this work is done without imposing continuity, since we find it very interesting that the only theory with state spaces having finitely-many pure states, and satisfying the requirements, is CPT."
- **It is a replacement, not a weakening.** The owner: "Replacing an assumption with a logically equivalent condition is not assumption reduction. Nevertheless, the replacement may be scientifically useful if it is easier to justify physically."
- **For R-MM, the conflict with OI's discrete update** (AW-1; posit (xvi); Main:276) moves from a premise to a consequence. The reconstructed reversible group is connected, and the completion must realize it (L20, U).
- **Microscopic versus effective continuity.** The owner: "The distinction between continuous microscopic dynamics and continuous effective observer-level dynamics must remain explicit. OI need not have continuous fundamental updates, but it must explain how the required continuous operational structure arises."

## 5. R-MM/v2: formal labels (enters CK-3 §3's computed line, with E-b applied)

**Supersedes** CK-3 §3 as a computed line. Under C-10′ and the rulings, these are the formal labels of R-MM/v2.

| Member | Label | Basis |
|---|---|---|
| R5′ and MEAS-MIX, as related to FP-4 | owned: AOP-INTERFACE-2 F-1 | ELIM as an explicit premise; DERIV by MM Lemma 9; I-9 OPEN at Q-RED R-2 and R-3; PROVISIONAL-ON-INPUTS |
| MEAS-MIX (against the rest of T_cond) | OPEN (owned); annotation UNIFICATION-CANDIDATE with FP-1 and GPT-AFF(a) | F-R5 and Q-RED R-3 are AOP-INTERFACE-2's. Frozen statements share the coin toss: MEAS-MIX (CK-2c §2), and FP-1 and GPT-AFF (CK-2b(i) §3.1). |
| R5′ (against the rest of T_cond) | OPEN | no countermodel or derivation located outside the owned relation |
| NS | DERIVABLE | C-9, with R-3-1 (causality) as in §2 |
| PK-LOC | NECESSARY-RELATIVE | as v1: real QT restricted to SO(n) [P-here]. Real QT satisfies R5′ (perfect distinguishability holds for real density matrices, by the support argument: a rank-deficient state is perfectly distinguished from a state supported on its kernel) and MEAS-MIX. |
| PK-CONT(a) | NECESSARY-RELATIVE | C-12 (§3) |
| GPT-AFF(a) | OPEN; annotation UNIFICATION-CANDIDATE (with FP-1 and MEAS-MIX) | as v1 |
| GPT-AFF(b), FP-1, FP-2, FP-3(a), FP-3(b), CP-SUBS, PK-CONT(b) | OPEN (FP-1 also annotated UNIFICATION-CANDIDATE) | as v1 |

**E-b, as applied (reading DV-R1).** The computed line of CK-3 §3 is entered as formal, with its PK-CONT(a) entry changed from "as in v1" (WEAKENABLE) to NECESSARY-RELATIVE. No other entry changes.

**Skepticism passes (A1 §7)** for v2's favourable outcomes:
- **NS DERIVABLE.** As v1, with causality now explicit (§2). Entered.
- **UNIFICATION-CANDIDATE annotations.** These quote frozen dossiers only, assert no derivation and introduce no IQ. Entered.

## 6. R-MM/v1: corrected label row (supersedes CK-3 §2.3 rows as stated)

| Member | Label |
|---|---|
| PK-CONT(a) | NECESSARY-RELATIVE (C-12) |
| NS | DERIVABLE, with R-3-1 (causality) |

All other v1 labels stand as entered in CK-3 §2.3.

## 7. Nits

- **N1.** Supersedes CK-3 §2.2, QA.drives' basis, the clause "Exact QM implies phase-free richness (`oiPlusMin_of_qm`), so it is not QM, and it fails T-M and T-U." It now reads: "so it is not QM (`substratumGen_not_qm`, StructuralClosure), and it fails T-M".
- **N2.** Supersedes CK-3 §2.1, CMK's basis, the clause "no model of T_cond \ {CMK} is definable". It now reads: "every model of T_cond \ {CMK} is a CMK model by typing, and rule 4 cannot be witnessed". The label stays OPEN, and CK-3 §2.2's CMK row follows.

## 8. Deviations

- **DV-R1.** "E-b" is applied as stated in §5. The reviewer's full text was not available to this writer; the reading is disclosed.
- **DV-R2.** Under R-3-1, the C-3 panel exclusions of R-MM are unchanged.

## 9. Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|---|---|---|
| #914 c.7289371615 | rulings | provenance (owner record) |
| CK-3 `82707691`; A1 `d7fa9618` | superseded text; controls | this unit's own record |
| AOP-INTERFACE-2 `2b19aad1` | owned outcomes | support off `main` (accepted): PROVISIONAL-ON-INPUTS |
