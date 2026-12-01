# OI-QM-APPROX-2 under #1216: checkpoint CK-3, Q-CEIL, Q-ENT and Q-JOINT

**Standing: WIP / UNVERIFIED.** This is a model-written paper execution of stage CK-3 only, awaiting the independent non-author result review (PLAN §9). It prints no label (CK-4). Nothing is adopted. No computation, enumeration or Lean was run.

**Literature.** No source was read first-hand. Two standard results of information theory are used at [O]:
- the strong data-processing inequality for KL divergence;
- its tensorization over product channels.

The review is asked to confirm both. If either is not accepted as [O], every result in §2 that rests on it is conditional on that result.

- **Commits.** CK-1 `c89853f3`; CK-2a `d544b5cc`; CK-2b `90e5b50f`; CK-2c `5894f488`.
- **Base.** `D` = `dac20314b45e5470e736f2ffa21fc9207cc31bb3`.
- **Authorization.** #914 c.7286622061.
- **Fixed from CK-2c.** The readings R-BOUND, R-TICK and R-FRESH, and the markers AW-APX2-1 to AW-APX2-5, stand. Extension (a) stays provisional and is named by kernel object (T_perm, T_sub); reconciliation with AOP-INTERFACE-2 is due before CK-4.

***

## 1. Q-CEIL

**Question (PLAN §4).** With the test set 𝒯_K sourced only from I-OPS, does N-ceil's witness lie in 𝒯_K?

**(a): T_perm (`genTheory permClass`) and T_sub (`genTheory substratumClass`) [EA].**
- Every available operation is realized by monomial operators (δ-record N-ceil, N-ceil-dyn).
- Preparations are configuration states carried through monomials, so they are diagonal. Effects are configuration readouts conjugated by monomials, so they are diagonal too.
- Hence every test in 𝒯_K pairs a diagonal preparation with a diagonal effect through diagonal-preserving maps, and its statistics are those of a classical fixed-basis process.
- N-ceil's witness needs a coherent input or an interference test: a Hadamard-type operation, or an off-diagonal effect. Neither is in 𝒯_K.
- So within the observer's own tests the ceiling is invisible, and the observer's statistics are fixed-basis (I-1).
- **Result: INTERFACE-DRIFT under (a), for both T_perm and T_sub.** This reproduces the plan-time reading.

**Precision: when the ceiling becomes visible in laws [EA].**
- Suppose 𝒯_K contained an interference test, the theory had memoryless composition (structure rule (c)), and Φ = c′(H) is any diagonal-preserving single-outcome family.
- Take a basis state b₀ in a level of dimension ≥ 2, and two protocols: P1 is (Φ, readout) and P2 is (Φ, Φ, readout). Quantum mechanics gives P(b₀) = 1/2 for P1 and 1 for P2.
- For Φ, write a = P(b₀ \| b₀). Then P(b₀) for P2 is at most a² + (1 − a).
- Minimizing the larger of the two errors gives a lower bound of (√2 − 1)/2 ≈ 0.207 on it.
- Without rule (c), hidden memory lets a classical realization reproduce any fixed finite family of such laws exactly: the comb realization of Main:568, which is the ε-gluing mechanism. So the ceiling is visible at the law level only together with memoryless composition. This is consistent with δ-record F3 and with the conditionality of CK-2a's plan-time negative.

**(b) and (c).** Consumed from I-OPS and **OPEN**, pending AOP-INTERFACE-2's accepted findings. One provisional input bears on (b). It is passed under the owner's direction at #914 c.7287133974 and adds no question.
- **Source.** AOP-INTERFACE-2 S2 (K2), `8135ad01`, `S2.md` cells I-7 and I-14. It is unreviewed, and conditional on extension inputs that are not established and not adopted: the ball `eball d`, a sharp native-readout seed, and a body-preserving group with `DenseBoundaryOrbit`.
- **What it states.**
  - W-CONE and W-DENSE hold without randomization.
  - With randomization, FP-4-cl holds.
  - FP-4 fails for a countable group, with a witness inside cl E_M.
  - An unsharp seed makes W-CONE fail.
  - Seed sharpness is undetermined.
- **Provisional reading [PD].** If those inputs hold:
  - The observer's effects are dense in the effect set, though not exhausted by it. So for every ε > 0, an interference test, and with it N-ceil's witness, lies within ε of an element of 𝒯_K.
  - In the finite-precision terms of PLAN §1, (b) would therefore escape INTERFACE-DRIFT. Under (b) the ceiling would be detectable at every finite precision, and so would its absence once the extension supplies control.
  - This bears on the owner's hypothesis that "a sufficiently rich but incomplete measurement class might reproduce quantum mechanics to arbitrary finite observational precision". It concerns the effect side only. It does not touch the (B) floor under R-TICK (II), IQ-KIN or structure rule (c) (§3).
- **Standing.** Provisional. Nothing here is credited until it is reconciled with AOP-INTERFACE-2's accepted findings before CK-4.

***

## 2. Q-ENT, with the items CK-2c deferred to it

**Question (PLAN §4).** At η₀ > 0 under mechanism (a), must a low-entropy supply grow with K and 1/ε? How does the native rule's conservation of entropy density bear on this?

### 2.1 Setting

- W is the set of non-reservoir sites that are noised each tick. R-FRESH holds: reservoir values are never read again.
- One tick acts on W as N^{⊗W} ∘ B, where:
  - B is a bijection of W's configurations;
  - N is the NC-A per-site channel, x ↦ x + ξ with ξ ~ ν, fresh each tick.
- So for any variable Z determined by W at tick t₁, the chain Z → W_t → W_{t+1} is Markov.
- **Contraction condition (C-N).** N's Dobrushin coefficient satisfies η_TV(N) < 1. Equivalently, every non-zero difference x′ − x lies in supp ν − supp ν. Under C-N, η_KL(N) ≤ η_TV(N) < 1 [O].

### 2.2 Case (i): no noise-immune storage and C-N holds [EA, given O]

- **Decay.**
  - B is a bijection, so I(Z; B(W_t)) = I(Z; W_t).
  - Strong data processing gives I(Z; N^{⊗W}(Y)) ≤ η_KL(N^{⊗W})·I(Z; Y).
  - Tensorization gives η_KL(N^{⊗W}) = η_KL(N) [O].
  - Hence I(Z; W_K) ≤ η_KL(N)^{K − t₁}·I(Z; W_{t₁}). This holds for every realization, every capacity \|W\|, and every low-entropy supply placed in W.
- **Semantics used.** For an adaptive protocol, the realized outcome-sequence law is the law of each outcome as the agent reads it when it is produced (Main:578, clause (1)). It is not the law of records re-read at the end.
- **Consequence for (A).**
  - Take the non-adaptive protocol "measure \|+⟩ in Z, giving o₁; K′ idle steps; measure Z again, giving o₂". Quantum mechanics gives P(o₁ = o₂) = 1, with o₁ fair.
  - The protocol is non-adaptive, so the agent writes nothing that depends on o₁.
  - o₁ is a function of W_{t₁}, and the realization produces o₂ from W_{t₂} together with fresh randomness.
  - Under the product of the marginals, P(o₂ = o₁) = 1/2. Pinsker's inequality (in nats, with I(o₁; W_{t₁}) ≤ ln 2) gives P(o₂ = o₁) ≤ 1/2 + √(η_KL(N)^{K′}·ln 2 / 2).
  - So the TV error of (A) is at least 1/2 − √(η_KL(N)^{K′}·ln 2 / 2).
- **Result.** For every ε < 1/2, (A) fails at accuracy ε for every protocol gap K′ > K*(ε) = log(2·ln 2 / (1 − 2ε)²) / log(1/η_KL(N)). K* does not depend on capacity, or on the size of any supply held in W. So (A) is horizon-bounded at η₀. The bound is a necessary condition, and Pinsker makes it loose.
- **Answer to the supply question.** No low-entropy supply that sits in noised sites restores robustness, however large it grows. The question "must the supply grow with K and 1/ε?" therefore has no rescuing answer in this case.

### 2.3 Case (ii): noise-immune storage exists [EA]

Two sources of immune storage:
- the hidden registers, under HR-NOISE's frozen form (AW-APX2-4); or
- a quotient that the noise does not touch. When ⟨supp ν⟩ = H ≠ ℤ_q, the coset x + H is invariant under x ↦ x + ξ, because ξ ∈ supp ν ⊂ H (with 0 ∈ supp ν, since ν tends to δ₀).

Given immune storage:
- CK-2c's construction works with backups written by **swap** into the immune storage.
- A swap is a bijection that moves the storage's previous contents out to noised sites. It needs no low-entropy register, so AW-APX2-5's prepared start is not required for the backups.
- The capacity needed is O(K·log m) immune symbols, plus O(K·log(K/ε)) visible display sites.
- **Answer to the supply question.** No low-entropy supply has to grow with K or 1/ε. What is needed is immune capacity that grows linearly in K.

### 2.4 Case (iii): neither (i) nor (ii)

- This is the case η_TV(N) = 1 per tick while ⟨supp ν⟩ = ℤ_q, for example q ≥ 5 with supp ν = {0, 1}.
- **OPEN.** The named step is a multi-tick contraction bound when the realization's bijections are interleaved with the noise. Per-tick SDPI gives no decay here, and grouping ticks is blocked by the interleaved B. A bounded literature read (ABIN-type limits on noisy reversible computation) would serve this step; it was not done.

### 2.5 Entropy-density conservation

- cenv-screen D1 R3 (on `main`): the native rule conserves the entropy density of translation-invariant laws.
- So on the native lattice, the noiseless dynamics cannot manufacture a low-entropy supply.
- This does not change cases (i) to (iii). There, a supply held in noised sites does not rescue robustness, and with immune storage none is needed.

### 2.6 Deferred items carried here

| Item (from CK-2c) | Result |
|---|---|
| Hidden-register noise | §2.2 to §2.4. If hidden registers are noised and C-N holds with no immune quotient, (A) is horizon-bounded independently of capacity and supply. If an immune quotient exists, (A) is robust. Otherwise OPEN. |
| η_c fault tolerance (HR-DIST, control part) | Under R-TICK (II), moot: CK-2c's floor on the bare carrier decides (B) at η₀. Under (I), **OPEN**. The named step is confirming first-hand a fault-tolerance threshold theorem (it would enter as E-PUB) and matching its hypotheses one to one (fresh noiseless ancilla preparations at use, independent errors) to extension (b) or (c) under (I). Any route of that kind runs on IQ-KIN. Nothing is credited. |
| Lattice HR-ACCUM | In case (i), information decay holds for lattice T_R as well (§2.2 needs no geometry). So no correction mechanism keeps ω → 0 at fixed η₀ as K grows, and the "uniform-C correction" alternative of CK-2c is excluded beyond K_max. Whether A2 holds within the window K < K_max stays **OPEN**, as does the lower-bound alternative. |

***

## 3. Q-JOINT

**Question (PLAN §4).** Find an irredundant candidate set for I-2: one R_ε satisfying (A) and (B) for every ε, with H's physical constants fixed. Each member is checked by removing it on its own.

| Candidate | Removed: does the remaining route still close? | Verdict |
|---|---|---|
| HR-DIST | (A) does not use it. For (B), it is satisfied by an ideal R (R-BOUND), and its control part is OPEN (§2.6). | redundant |
| HR-ACCUM | (A) closes without it (CK-2c, ELIMINABLE). (B): idle. | redundant |
| HR-REC | (A) closes without it (CK-2c, ELIMINABLE, given immune storage). (B): unsatisfiable with HR-NOISE on bare records under (II). | redundant |
| HR-NOISE | It is the adversity, not a supplying member (R-BOUND). Removing it makes robustness vacuous. | not a member |

**Result.**
- The irredundant set of supplying candidates is **empty**: none of the four candidate principles is needed by any route that closes.
- What the closing route uses instead:
  - (A) at η₀ rests on immune storage (AW-APX2-4, or an immune quotient, §2.3), on N2 and on R-FRESH.
  - Without immune storage and under C-N, (A) is horizon-bounded (§2.2).
- (B) has no route robust at η₀. The provisional S2 input (§1) would make extension (b) dense on the effect side, but it does not remove any of the obstacles below:
  - under R-TICK (II), because of CK-2c's floor;
  - under (I), only by the instantaneous-intervention idealization, which is not credited;
  - and it carries in addition the extension (b) or (c), H-obs or H-perm, IQ-KIN, and structure rule (c), which is OPEN.
- So no candidate set examined gives I-2 equivalence at fixed η₀ > 0 under (II).
- This is relative to the four candidates and the stated readings. It is not a no-go for other principles (Code Review Rules, "Bridge and no-go scope").

***

## 4. Inputs at commit time (§A.42 item 8)

| Input | Standing | Use | Class |
|---|---|---|---|
| Main:568, :576 | [P-main] | comb realization; gluing registers | support on `main` |
| δ-record N-ceil, N-ceil-dyn, F3 | [P-rec] | §1 | support on `main`, model-reviewed |
| cenv-screen D1 R3 | [P-rec] on `main` | §2.5 | support on `main` |
| SDPI for KL; tensorization of η_KL; η_KL ≤ η_TV; Pinsker | [O], not read first-hand here | §2.2 | standard mathematics; confirmation requested |
| ABIN-type limits; fault-tolerance threshold theorems | not read | named steps of §2.4 and §2.6 only | provenance; support nothing |
| AOP-INTERFACE-2 rev2.1 `9ed62212` (paused; C-PERM failed) | off `main` | §1 (b) and (c) | provenance; reconciliation due before CK-4 |
| BSM-2 `0ff05200` (NC-A) | accepted, off `main` | noise form | provenance |
| AOP-INTERFACE-2 S2 (K2) `8135ad01`, cells I-7, I-14; passed under #914 c.7287133974 | unreviewed, off `main`, conditional on unadopted extension inputs | §1 (b), provisional | provenance; nothing credited; reconciled before CK-4 |

## 5. What CK-3 does not establish

- It prints no label.
- It makes no claim beyond the four candidates and the readings fixed in CK-2c.
- §2.2 is conditional on the [O] items of §4.
- Cases (iii), η_c fault tolerance under (I), and A2 within the window remain OPEN, each with a named step.
