# OI-QM-APPROX-2 under #1216: checkpoint CK-4, reconciliation and verdict

**Standing: WIP / UNVERIFIED.** This is a model-written paper execution of stage CK-4, awaiting the independent non-author result review (PLAN §9). Nothing is adopted. No computation, enumeration or Lean was run.

- **Commits.** CK-1 `c89853f3`; CK-2a `d544b5cc`; CK-2b `90e5b50f`; CK-2c `5894f488`; CK-3 `f85312c3`. CK-2a to CK-3 are not edited. Any correction to them is made here.
- **Base.** `D` = `dac20314b45e5470e736f2ffa21fc9207cc31bb3`.
- **Authorization.** #914 c.7286622061.
- **Input reconciled.** AOP-INTERFACE-2, accepted at `2b19aad19f3856c5d806ebcc952636399799a1eb`. The acceptance is recorded at #914 c.7287619844 (2026-11-30T18:17:07Z), quoting owner `amaybaum`: "Accept the result at `2b19aad1` … Preserve the distinction between deriving FP-4 from other premises and genuinely eliminating its logical content, together with the corrected measurement-sharpness result. … pass the accepted findings to APPROX-2 and BRIDGE-2." The accepted record is its `REPORT.md` r1 (S4/K4), with corrections DV-13 to DV-15.

***

## 1. Reconciling extension (a)

**What the accepted record says.**
- Under stated access, in both kernel models, only classical measurements are available (verdict (α)).
- For the frozen mechanisms, the two models give the same S_M and E_M (M-perm = M-sub, its N1).
- FP-4 holds under stated access only trivially, on simplices (β), and no stated-access cell reaches a reconstruction (γ).
- C-PERM failed as frozen. It is replaced by C-PERM-a and C-PERM-b under amendment A1, and the failure is kept on record.
- The phase ambiguity C-b is an open finding: "mathematical inclusion of phases is not physical availability".

**Cross-check against this unit.**
- CK-2a, CK-2c and CK-3 used (a) only as T_perm (`genTheory permClass`) and T_sub (`genTheory substratumClass`), and every result under (a) was stated for both.
  - The diagonal or monomial structure they rely on (δ-record N-ceil and N-ceil-dyn) holds in both models.
  - The accepted M-perm = M-sub agreement for readouts composed with G shows that the choice between them does not affect any (a)-result here.
  - C-b is not used: no result here needs the phase intervention to be physically available.
- **Reconciled; no change:**
  - CK-2a's plan-time negative under (a);
  - CK-3's Q-CEIL INTERFACE-DRIFT under (a), which the accepted (α) and (γ) confirm independently;
  - CK-2c's HR-DIST idleness under (a).

The provisional reading of (a) becomes the accepted one.

## 2. Reconciling (b): the provisional S2 input and the corrected criterion

**Accepted findings on the ball, which is an extension input (its §1 and DV-14).**
- W-CONE (cl cone E_M = C*) needs two things:
  - an added control premise, K∞-Trans or `DenseBoundaryOrbit`, scored Q3 ABSENT-AT-BOUND and supplied by neither model;
  - C-a(cone): a seed, or with IM-RAND its complement, that is certain-zero on some boundary state (attains 0 or 1), or a limit of such seeds.
- FP-4 and W-SHARP need C-a(sharp), full sharpness.
- The I-7 dense-orbit facts stand:
  - with a sharp seed and IM-RAND, FP-4-cl holds;
  - FP-4 fails for a countable group;
  - with an unsharp seed t·`sharpEff` (t < 1), W-CONE holds but FP-4 fails, since every combination has \|β\| ≤ t/2.
- C-a(cone) and C-a(sharp) are both undetermined.

**R-CK4-1: correction of CK-3 §1, provisional reading of (b).** CK-3 read the S2 input as "the observer's effects are dense in the effect set". That conflated two levels:
- **Visibility of the ceiling.** A test that is sensitive to coherence needs only an effect off the configuration basis, and any rotated non-trivial effect has one. It becomes available under (b) as soon as the control group moves the readout off the basis. Neither sharpness nor W-CONE is needed for this.
  - So under (b), conditional on the control premise, the observer's tests can detect the ceiling, and (b) escapes INTERFACE-DRIFT [PD].
  - That premise is ABSENT-AT-BOUND and is not supplied.
- **Reproducing every effect to arbitrary finite precision (FP-4-cl).** This needs the control premise and C-a(sharp), or seeds approaching sharpness (DV-14 (iv)). W-CONE alone, which needs only C-a(cone), gives the cone C* and not the effect set: the t·sharp family is a counterexample.
- **Corrected reading.** Under (b), arbitrary-precision coverage on the effect side holds if and only if FP-4-cl holds. That is conditional on the control premise (ABSENT-AT-BOUND) and on C-a(sharp) (undetermined), and FP-4 itself still fails (a rich but incomplete class).
- **Bearing on the owner's hypothesis.** This is the precise form in which the hypothesis "a sufficiently rich but incomplete measurement class might reproduce quantum mechanics to arbitrary finite observational precision" is borne out, on the effect side only. It touches none of:
  - the (B) floor under R-TICK (II) (CK-2c);
  - IQ-KIN;
  - structure rule (c);
  - the I_δ premises.
- CK-3's Q-JOINT row for (B) already stated these obstacles and is unchanged.

**I-9 (Σ_MM, MM-4 group, extension (c)).** OPEN at Q-RED R-2 and R-3 in the accepted record. Extension (c) contributes nothing here beyond OPEN.

***

## 3. Verdict (PLAN §6, first match, generated from the committed cells)

| Rule | Test against the cells | Fires? |
|---|---|---|
| 1 VOID | CK-2a: all eight controls green, none vacuous. CK-1 was committed before Stage 1. Dossiers were scored at CK-2b, before the CK-2c nodes. | no |
| 2 CIRCULAR | The only import on a load-bearing route, IQ-KIN, is labelled (CK-2b). (A) is printed as a representation (CIRC-3). CIRC-2's contraction form is rejected and not used. No candidate fails the import test (CK-2b). | no |
| 3 ROBUST-SUPPORTED | Needs I-2 equivalence with (B). (B) is not obtained: under (a) by CK-2a's negative and CK-3's INTERFACE-DRIFT; under (b) or (c) because structure rule (c) for T_R is open (δ-record F3, on `main`) and the extension premises are not supplied. Also, mechanically (CK-2b), no candidate is SUPPORTED. | no |
| 4 ROBUST-PROVISIONAL | Needs I-2 equivalence; (B) is not obtained. | no |
| 5 ROBUST-MODULO-IQ | Needs I-2 equivalence; (B) is not obtained. | no |
| 6 ONE-DIRECTION | (A) holds at I-2 and is stable. Coverage of the full δ-net 𝓕 (Main:608, under the exact-arithmetic hypothesis of Main:576) is ε-accurate for every ε. Stability: TV ≤ K·η under P-dyn and P-ins and ≤ η under P-prior, all with C = 1 (CK-2a); (A) is also stable under P-noise (CK-2c). (B) does not hold. Exactly one direction holds. | **yes** |

**Verdict: ONE-DIRECTION (A).**

**Qualifiers of (A)** (as in rules 3–5).
- (A) is a representation result: it uses the supplied quantum data (G1) and derives no quantum structure (REPRESENTED for every T-* structure, BRIDGE-2 C-4).
- It holds under the exact-arithmetic hypothesis of Main:576 (G2). In the fixed-point regime, the law bound at finite b is open (G3, #945).
- It consumes:
  - ledger posit (iv) for the seeds (G4);
  - a prepared, low-entropy start of the realization's hidden registers (AW-APX2-5);
  - a fixed ρ₀ (G7).
- **No candidate principle is load-bearing** (CK-3 Q-JOINT: the irredundant supplying set is empty). The label does not rest on HR-NOISE: (A) holds at η₀ = 0, and robustness at η₀ > 0 is printed beside the label below.

**The other direction's first open step.** Fixed before the outcome; stated by extension:
- **(a):** not open, but refuted for coverage. INTERFACE-DRIFT, and CK-2a's negative: M_C ≥ 1/368 at some level of any full level set, under unit 2's structure rules.
- **(b) or (c):** the first open step is supply of the extension inputs. These are the control premise (ABSENT-AT-BOUND), C-a(sharp) (undetermined), or cell I-9 for (c).
- **Then:** structure rule (c) for T_R (δ-record F3).
- **Every (B) route then carries:** IQ-KIN; H-obs or H-perm for I_δ; and the open off-diagonal P-prior cell.

**Printed beside the label.**
- **Capacity and uniformity.**
  - (A) is capacity-uniform under P-dyn, P-ins and P-prior (C = 1).
  - Under P-noise, the lattice ball bound K·\|B(read sites, K)\|·η₁ is not capacity-uniform in the plan's sense (CK-2c).
- **Robustness of (A) at fixed η₀.**
  - **Robust for every K and ε** when η₁ < 1/2, given noise-immune storage. That storage is either the hidden registers under HR-NOISE's frozen form (AW-APX2-4) or a coset of ⟨supp ν⟩ that the noise cannot change (CK-3 §2.3). The cost is O(K·log m) immune symbols and O(K·log(K/ε)) display sites (CK-2c, CK-3) [EA]. This uses N2 (ABSENT-AT-BOUND) and R-FRESH.
  - **Horizon-bounded, independently of capacity and supply,** when every non-reservoir site is noised and C-N holds. The bound is K′ ≤ K*(ε) = log(2·ln 2 / (1 − 2ε)²)/log(1/η_KL(N)) (CK-3 §2.2). It is conditional on the [O] items SDPI for KL, its tensorization, η_KL ≤ η_TV and Pinsker, which were not read first-hand and are pending the result review's confirmation.
  - **OPEN** in case (iii) (CK-3 §2.4).
- **FRAGILE witnesses that a higher label left unused.**
  - (B) under R-TICK (II): U_δ fails for δ < 2(1 − ν_max) at every level and for every R, so M_C ≥ (1 − ν_max)/92 under the structure rules (CK-2c; F-NOISE-B). This floor equally constrains exact QM given the same noise.
  - (A) under hidden-register noise with C-N: the horizon bound above.
- **Mechanical consequences of CK-2b.**
  - ROBUST-SUPPORTED is unreachable with any of the four candidates load-bearing.
  - Every (B) route carries IQ-KIN.
- **PROVISIONAL-ON-INPUTS.** Not appended to the label. Its deciding links are on `main` (Main:576 and :608; the δ-record F3; unit 2 Theorem 8) or derived here. The narrowing applies to two annotations:
  - The (b) and (c) statements above rest on AOP-INTERFACE-2 r1, which is accepted but not on `main`. Until it lands, they read "according to the accepted, unlanded AOP-INTERFACE-2 record".
  - The noise class is BSM-2's NC-A (accepted, not on `main`). It is restated in EVIDENCE §4 and lands with this record.
- **Owner's caution.** In the owner's words: "An unreachable favourable verdict within a bounded plan must not be interpreted as a general physical impossibility." (B)'s absence is relative to the four candidates, the three extensions and the readings R-BOUND, R-TICK and R-FRESH. It is not a no-go for other principles.
