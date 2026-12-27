# OI-QM-APPROX-2 under #1216: checkpoint CK-4, reconciliation and verdict (revision r1.1)

**Standing: WIP / UNVERIFIED.** This is a model-written paper execution of stage CK-4, revision r1. It answers the independent result review of `ebd341e9` (REVISE, narrow: R1–R4 and N1–N4) and the owner's directions at #914 c.7287788745 and c.7287869351.

**r1.1.** Applies the four optional nits of the delta check of r1 at `69bc6d60` (CONFIRMED-WITH-NITS): N-a, the native-update exponent in R-CK4-5 (a); N-b, the wording of the R-CK4-3 defect; N-c, read-only control registers in R-CK4-5 (d); N-d, REPORT only. Nothing else changes.

Nothing is adopted. No computation, enumeration or Lean was run.

- **Commits.** CK-1 `c89853f3`; CK-2a `d544b5cc`; CK-2b `90e5b50f`; CK-2c `5894f488`; CK-3 `f85312c3`; CK-4 r0 `ebd341e9`.
- **Where corrections live.** CK-2a to CK-3 stay exactly as committed. Corrections to them are made only in §4 below, as disclosed corrections R-CK4-2 onward, each naming the line it supersedes, following the precedent of AOP-INTERFACE-2 DV-13 to DV-15.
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

## 3. Verdict (PLAN §6, first match, generated from the committed cells as corrected in §4)

| Rule | Test against the cells | Fires? |
|---|---|---|
| 1 VOID | CK-2a: all eight controls green, none vacuous. CK-1 was committed before Stage 1. Dossiers were scored at CK-2b, before the CK-2c nodes. | no |
| 2 CIRCULAR | The only import on a load-bearing route, IQ-KIN, is labelled (CK-2b). (A) is printed as a representation (CIRC-3). CIRC-2's contraction form is rejected and not used. No candidate fails the import test (CK-2b). | no |
| 3 ROBUST-SUPPORTED | Needs I-2 equivalence with (B). (B) is not obtained: under (a) by CK-2a's negative (under unit 2's structure rules) and CK-3's INTERFACE-DRIFT; under (b) or (c) because structure rule (c) for T_R is open (δ-record F3, on `main`) and the extension premises are not supplied. Also, mechanically (CK-2b), no candidate is SUPPORTED. | no |
| 4 ROBUST-PROVISIONAL | Needs I-2 equivalence; (B) is not obtained. | no |
| 5 ROBUST-MODULO-IQ | Needs I-2 equivalence; (B) is not obtained. | no |
| 6 ONE-DIRECTION | (A) holds at I-2 and is stable. Coverage of the full δ-net 𝓕 (Main:608, under the exact-arithmetic hypothesis of Main:576) is ε-accurate for every ε. Stability: TV ≤ K·η under P-dyn and P-ins and ≤ η under P-prior, all with C = 1 (CK-2a); (A) is also stable under P-noise (CK-2c). (B) does not hold. Exactly one direction holds. None of these cells is changed by §4. | **yes** |

**Verdict: ONE-DIRECTION (A).**

**Qualifiers of (A)** (as in rules 3–5).
- (A) is a representation result: it uses the supplied quantum data (G1) and derives no quantum structure (REPRESENTED for every T-* structure, BRIDGE-2 C-4).
- It holds under the exact-arithmetic hypothesis of Main:576 (G2). In the fixed-point regime, the law bound at finite b is open (G3, #945).
- It consumes:
  - ledger posit (iv) for the seeds (G4);
  - a prepared start of the realization's hidden registers (AW-APX2-5). This is a fixed hidden prior μ_H carried as part of the realization datum, as Main:60 allows for §3.4 realizations.
  - a fixed ρ₀ (G7).
- **No candidate principle is load-bearing** (CK-3 Q-JOINT: the irredundant supplying set is empty). The label does not rest on HR-NOISE: (A) holds at η₀ = 0, and robustness at η₀ > 0 is printed beside the label below.

**The other direction's first open step.** Fixed before the outcome; stated by extension:
- **(a):** not open, but refuted for coverage. INTERFACE-DRIFT, and CK-2a's negative: under unit 2's structure rules, M_C ≥ 1/368 at some level of any full level set.
- **(b) or (c):** the first open step is supply of the extension inputs. These are the control premise (ABSENT-AT-BOUND), C-a(sharp) (undetermined), or cell I-9 for (c).
- **Then:** structure rule (c) for T_R (δ-record F3).
- **Every (B) route then carries:** IQ-KIN; H-obs or H-perm for I_δ; and the open off-diagonal P-prior cell.

**Printed beside the label.**
- **The two timing models, kept apart** (owner, #914 c.7287869351). No reading is declared physical; that is an owner decision, recorded in REPORT's verification table.
  - **R-TICK (I), instantaneous interventions.** This is an idealization unless it is independently justified. Under (I), noise never touches tick-free families, so (B) robustness at fixed η₀ is trivial and is not credited (CK-2c). F-NOISE-B does not arise. The §4 decay bound gives nothing for tick-free steps.
  - **R-TICK (II)**, a noised tick after every step. F-NOISE-B applies, under the noise model of the next bullet.
  - **R-TICK (II′)**, a noised tick before every step. OPEN (CK-2c).
- **Capacity and uniformity.**
  - (A) is capacity-uniform under P-dyn, P-ins and P-prior (C = 1).
  - Under P-noise, the lattice ball bound K·\|B(read sites, K)\|·η₁ is not capacity-uniform in the plan's sense (CK-2c).
- **Robustness of (A) at fixed η₀ (corrected in R-CK4-2 to R-CK4-5).**
  - **Robust for every K and ε** when η₁ < 1/2, given noise-immune storage [EA]. Immune storage is:
    - the hidden registers under HR-NOISE's frozen form (AW-APX2-4);
    - the previous-slice coordinates under NC-A, which noises the current slice only, when the realization's bijections may hold data there (R-CK4-5);
    - or the quotient by ⟨supp ν⟩ when ⟨supp ν⟩ ≠ ℤ_q.

    The cost is O(K·log m) immune symbols and O(K·log(K/ε)) display sites. This uses N2 (ABSENT-AT-BOUND) and R-FRESH.
  - **Capacity lower bound, linear in K′ [EA]**, when every information-carrying coordinate is noised every tick and ⟨supp ν⟩ = ℤ_q, under hypotheses (a) to (d) of R-CK4-5. (A) fails at every accuracy ε < 1/4 unless the number n of noised q-ary coordinates satisfies n·ln q ≥ 2K′·ln(1/ρ) − ln(2/(1 − 4ε)²), where ρ = max_{a≠0} \|ν̂(a)\| < 1.
    - Whether some realization achieves robustness at fixed η₀ in this case is **OPEN**.
    - The capacity-independent horizon bound of CK-3 §2.2 is withdrawn (R-CK4-3).
- **FRAGILE witness that a higher label left unused.** (B) under R-TICK (II), with NC-A additive noise, fresh and i.i.d., on the current slice of every accessible site every tick, the carrier's own sites included, and with R-FRESH: U_δ fails for every δ < 2(1 − ν_max), at every level and for every R. So, under unit 2's structure rules, M_C ≥ (1 − ν_max)/92 (CK-2c; F-NOISE-B).
  - **Scope of the floor.** It is a property of this noise placement and applies equally to noisy QM. It is not a claim about noisy physical systems in general (owner, #914 c.7287788745).
- **Mechanical consequences of CK-2b.**
  - ROBUST-SUPPORTED is unreachable with any of the four candidates load-bearing.
  - Every (B) route carries IQ-KIN.
- **PROVISIONAL-ON-INPUTS.** Not appended to the label. Its deciding links are on `main` (Main:576 and :608; the δ-record F3; unit 2 Theorem 8) or derived here. The narrowing applies to two annotations:
  - The (b) and (c) statements above rest on AOP-INTERFACE-2 r1, which is accepted but not on `main`. Until it lands, they read "according to the accepted, unlanded AOP-INTERFACE-2 record".
  - The noise class is BSM-2's NC-A (accepted, not on `main`). It is restated in EVIDENCE §4 and lands with this record.
- **Owner's caution.** In the owner's words: "An unreachable favourable verdict within a bounded plan must not be interpreted as a general physical impossibility." (B)'s absence is relative to the four candidates, the three extensions and the readings R-BOUND, R-TICK and R-FRESH. It is not a no-go for other principles.

***

## 4. Disclosed corrections (r1; result review of `ebd341e9` and owner guidance)

Each correction names the committed line it supersedes. The superseded lines are kept unchanged in their checkpoints.

**R-CK4-2 (review R1, part 1: the product-marginal step).**
- *Supersedes* CK-3 §2.2, "Under the product of the marginals, P(o₂ = o₁) = 1/2", and the error bound "1/2 − √(…)" derived from it.
- *Correction.* Under the product of the realized marginals, P(o₂ = o₁) ≤ max_v p₁(v) ≤ 1/2 + e, where e is the TV error of (A). With s = √(I(o₁; o₂)/2) (Pinsker, in nats), 1 − e ≤ 1/2 + e + s. Hence e ≥ (1/2 − s)/2, and the bound has content only for ε < 1/4 [EA].

**R-CK4-3 (review R1, part 2: the tensorization step is invalid as used; disagreement with the review recorded).**
- *Supersedes* CK-3 §2.2, "Tensorization gives η_KL(N^{⊗W}) = η_KL(N)", the bound I(Z; W_K) ≤ η_KL(N)^{K−t₁}·I(Z; W_{t₁}), and "K* does not depend on capacity".
- *Supersedes also* the review's proposed replacement K*(ε) = log(2·ln 2/(1 − 4ε)²)/log(1/η_KL(N)) and its statement that "the qualitative result (capacity-independent) stands".
- *Defect.* The input-dependent coefficient η_KL(P_X, K) tensorizes at product P_X; the input-independent η_KL(K^{⊗n}) can exceed η_KL(K). A realization's registers carry correlated inputs, so the step as used fails.
  - **Counterexample [EA].** Copy one fair bit X to n sites and pass each through BSC(δ). Then I(X; Y₁…Y_n) → 1 bit as n → ∞, whereas the inequality as used would bound it by (1 − 2δ)² < 1.
- *Corrected bound [EA].* Run the argument in χ² divergence to the uniform law U on the n noised q-ary coordinates:
  - χ²(P‖U) = Σ_{k≠0} \|P̂(k)\|² (Parseval), and χ²(P‖U) ≤ qⁿ − 1.
  - Additive product noise multiplies P̂(k) by Π_i ν̂(k_i), whose modulus is at most ρ for every k ≠ 0. So χ² contracts by ρ² per tick.
  - A bijection of the coordinates leaves χ²(·‖U) unchanged.
  - Adjoining fresh uniform inputs V and keeping the W-part of B(W, V) does not increase χ²(·‖U), since χ²(P_W ⊗ U_V ‖ U) = χ²(P_W ‖ U) and marginalization does not increase χ².
  - Conditioning on o₁ (a function of W_{t₁}) and using D ≤ ln(1 + χ²) [O] gives I(o₁; W_{t₂}) ≤ ln(1 + ρ^{2K′}(qⁿ − 1)) ≤ ρ^{2K′}·qⁿ nats.
  - o₂ is a function of W_{t₂} and of independent fresh randomness, so I(o₁; o₂) ≤ I(o₁; W_{t₂}).
  - With R-CK4-2, (A) fails at accuracy ε < 1/4 whenever ρ^{2K′}·qⁿ < (1 − 4ε)²/2, that is, whenever n·ln q < 2K′·ln(1/ρ) − ln(2/(1 − 4ε)²).
- *Consequence.* The horizon is not capacity-independent. The bound gives a necessary capacity, linear in K′.
  - Because capacity is a scaling resource (PLAN §1), the bound does not exclude robustness at fixed η₀. Whether robustness is achievable in this case is OPEN.
  - Known limits on noisy reversible computation suggest that the true capacity requirement is larger, possibly exponential in K′. That is [L], not read, and supports nothing.
- *The four [O] items of CK-3 §4.* The review's check of them "as used" does not cover correlated inputs. The corrected route needs only Pinsker, D ≤ ln(1 + χ²), and the data-processing inequality for χ² under marginalization [O]. The Fourier step is [EA].

**R-CK4-4 (case (iii) closed for NC-A; supersedes CK-3 §2.1 C-N and §2.4).**
- *Claim [EA].* For an additive channel with 0 ∈ supp ν (NC-A, since ν tends to δ₀), \|ν̂(k)\| = 1 for some k ≠ 0 if and only if supp ν lies in the proper subgroup ker χ_k. So ρ < 1 if and only if ⟨supp ν⟩ = ℤ_q.
- *Consequence.* The three cases of CK-3 reduce to two for NC-A:
  - ⟨supp ν⟩ ≠ ℤ_q: an immune quotient exists (case (ii)).
  - ⟨supp ν⟩ = ℤ_q: ρ < 1, and the R-CK4-3 bound applies.
- The Dobrushin condition C-N is not needed. CK-3's case (iii) example (q ≥ 5, supp ν = {0, 1}) has ρ < 1 and falls under R-CK4-3. Case (iii) is closed for NC-A.

**R-CK4-5 (review R2: scope of the bound; owner, c.7287788745).**
- **What the bound covers.** Active correction by the realization's own bijections, including adaptive correction and the use of fresh uniform reservoir values (R-CK4-3). This is an application of known information-decay limits for noisy reversible circuits (Evans–Schulman type; ABIN-type for reversible circuits without fresh bits). Its novelty is relative to the corpus only.
- **Every use states:**
  - **(a)** Every information-carrying coordinate is noised every tick after B. Otherwise immune storage exists (case (ii)). NC-A noises the current slice only, so in the abstract realization class of Main:576, whose bijections may hold data in previous-slice coordinates, those coordinates are immune storage. The bound then needs NC-A′ (both slices). Alternatively, under the native second-order update (p, c) ↦ (c, F(c) − p) with NC-A, a mode with zero current-slice component is not contracted on a given tick, but every mode is contracted on at least one of every two consecutive ticks. The factor is then ρ^{2⌊K′/2⌋}, so the threshold holds with ⌊K′/2⌋ in place of K′, and the linear-in-K′ form is kept.
  - **(b)** Noise is fresh and independent per site and tick, and ⟨supp ν⟩ = ℤ_q (R-CK4-4).
  - **(c)** K′ counts noised ticks between o₁ and o₂, not protocol steps. Under R-TICK (I), tick-free steps contribute nothing, and the bound gives nothing for them.
  - **(d)** Classical NC-A noise in a closed realization, whose only fresh inputs are uniform. Correction that draws on an external, noiselessly prepared supply of fresh low-entropy ancillas, or on unused ν-distributed reservoir values (which are nearly-zero ancillas), is outside the hypotheses. Standard fault-tolerance models are of that kind. Fixed control registers that do not depend on o₁ and are only read (the program register, the counter) are absorbed into a time-dependent bijection B_t. Any other unnoised coordinate that B reads is a fresh input under (d).
- **Narrowings that supersede CK-3 lines.**
  - CK-3 §2.2, "for every realization, every capacity \|W\|, and every low-entropy supply placed in W", becomes: for every closed realization satisfying (a) to (d), whose initial state may hold any supply. The reachable horizon grows at most linearly with the number of noised coordinates.
  - CK-3 §2.2 and §2.5, "No low-entropy supply that sits in noised sites restores robustness" and "a supply held in noised sites does not rescue robustness", become: a supply held in noised coordinates under (a) to (d) extends the horizon at most linearly in its size; no fixed supply gives robustness for every K.
  - CK-3's Q-JOINT line "Without immune storage and under C-N, (A) is horizon-bounded" becomes: without immune storage and under (a) to (d), (A) needs capacity at least linear in K′; achievability is OPEN.

**R-CK4-6 (review N4; supersedes CK-3 §2.2 "B is a bijection, so I(Z; B(W_t)) = I(Z; W_t)").** With fresh inputs V independent of (Z, W_t): I(Z; B(W_t, V)) ≤ I(Z; W_t, V) = I(Z; W_t). The χ² route of R-CK4-3 uses the corresponding fact that χ² does not increase, which needs V uniform.

**R-CK4-7 (review R3; owner).** F-NOISE-B is stated with its full noise model wherever it appears (§3 above; REPORT). The model is:
- NC-A additive noise, fresh and i.i.d.;
- on the current slice of every accessible site every tick, the carrier's own sites included;
- R-TICK (II);
- R-FRESH.

Under (II′) the result is OPEN, and under (I) it does not arise.

**R-CK4-8 (review R4).** AW-APX2-5 is not a hidden assumption.
- Main:60 states that a §3.4 realization carries its own fixed hidden prior μ_H as part of the realization datum, and Main:576 is in §3.4.
- The finding is reclassified ELABORATING. It records a tension of wording with ledger (iv), "the measure selection for constructed realizations" (Main:738).
- F-NOISE-B is reclassified ELABORATING: against ideal QM it follows immediately from the noise placement.
- The productivity verdict is restated in REPORT.

**R-CK4-9 (review N2, N3).**
- **Locations for the [O] items.**
  - Pinsker's inequality.
  - D ≤ ln(1 + χ²) (Jensen).
  - Data processing for f-divergences.
  - The contraction coefficients and their tensorization at product inputs (Ahlswede and Gács 1976; Anantharam et al. 2013; Polyanskiy and Wu 2017). The last is now used only to explain the R-CK4-3 defect.
  - All are pending first-hand confirmation. The reviewer's check is not a first-hand reading.
- **Credit for the case (i) mechanism.** It is an application of the known information-decay limits for noisy circuits (Evans–Schulman type) and for reversible circuits without fresh bits (Aharonov, Ben-Or, Impagliazzo and Nisan, 1996), not read.

**Owner requests recorded (#914 c.7287788745).**
- AW-APX2-2 (instantaneous interventions in the δ-record's T_dyn) and AW-APX2-5 (prepared hidden registers in Main:576's realization, against ledger (iv)'s wording) are explicit dependencies for BRIDGE-2's assumption-reduction analysis.
- The owner's question is recorded only, and no investigation is started: can prepared registers be explained by the mechanism that produces persistent records?
