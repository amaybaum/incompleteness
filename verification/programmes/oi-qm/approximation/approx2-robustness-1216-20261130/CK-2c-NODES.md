# OI-QM-APPROX-2 under #1216: checkpoint CK-2c, supply, stability and necessity nodes

**Standing: WIP / UNVERIFIED.** This is a model-written paper execution of stage CK-2c only, awaiting the independent non-author result review (PLAN §9). It contains no CK-3 content (Q-CEIL, Q-ENT, Q-JOINT) and prints no label. Nothing is adopted. No computation, enumeration or Lean was run, and no external literature was used.

- **Commits.** Plan (CK-1) `c89853f3`. CK-2a `d544b5cc`. CK-2b `90e5b50f`.
- **Base.** `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`.
- **Authorization.** #914 c.7286622061 (owner `amaybaum`, 2026-11-30T17:38:24Z).
- **Labels.** As in EVIDENCE. Every [EA] and [PD] item here is the writer's.

**Extension (a), named provisionally.** AOP-INTERFACE-2's run is paused before its S2: its control C-PERM failed on the kernel's reading of the stated access. So wherever a node uses extension (a), it names the kernel object:
- **T_perm** = `genTheory permClass`: read-write access without the phase intervention. Lies in `NonnegBounded`.
- **T_sub** = `genTheory substratumClass`: with the phase intervention. Lies in 𝒞_diag.

Both readings are provisional, and their reconciliation with AOP-INTERFACE-2's accepted findings stays due before CK-4. Extensions (b) and (c) are taken from IM-ORB rev2.1 as hypotheses. Under (b) and (c), native readouts R_nat are configuration readouts and stay exact. Only the control g is a hypothesis.

***

## 0. Readings fixed before the nodes (disclosed; no expected value amended)

Each reading below was needed to run a node and is fixed in advance of the node that uses it. AW-APX2-1 to AW-APX2-3 are new assumption-watch markers (§A.31).

- **R-BOUND (AW-APX2-1).** HR-DIST, HR-REC and HR-ACCUM state upper bounds. A realization with zero disturbance, zero record alteration and zero deviation satisfies each of them, so "robust at η₀" is vacuous for any of them taken alone. Only HR-NOISE fixes an actual rate (its law ν at rate η₀). Robustness is therefore evaluated against HR-NOISE as the adversity, with the bound-type candidates read as what a realization must meet under it.
- **R-TICK (AW-APX2-2).** PLAN §1 does not fix whether an elementary step of a protocol (a stated intervention, readout or feed-forward) takes substratum time. Three readings are run:
  - **(I), the δ-record's convention:** steps are instantaneous between ticks.
  - **(II), embedded:** every step is followed by one tick of φ, during which NC-A noise is applied.
  - **(II′):** every step is preceded by one noised tick, so the protocol's last event is an action.

  (I) is the favourable reading, so it is pressure-tested in each node that uses it.
- **R-FRESH (AW-APX2-3).** Under mechanism (a), a reservoir value used as noise is never read again by any step map. Otherwise the realization subtracts it and undoes the noise exactly, so HR-NOISE would be idle [EA]. With R-FRESH, the noise value is independent of everything the realization or the observer can later read.
- **Rate notation.** η₁ = 1 − ν(0) is the per-site, per-tick probability of a non-zero noise value. ν_max = max_a ν(a). Since ν is not a point mass, ν_max < 1.
- **R-CARRIER.** T_R's carrier is the bare C_V × Fin n of PLAN §1. Encoded logical carriers are not admitted.

***

## 1. HR-DIST (order 1)

**QS-B1.**
- Under (a), for T_perm or T_sub, HR-DIST is idle: configuration readouts are exactly local Lüders (`readout_is_localLuders` [K]), so η_D = 0.
- Under (b) or (c), native readouts stay exact (IM-ORB rev2.1: E_M = r ∘ g with r ∈ R_nat), so unit 3's η_e(n) = 0. HR-DIST's content reduces to the control: η_c ≤ η_D for families r ∘ g.
- V_0 is unaffected: an imperfect control implemented through the substratum is still a Kraus family, as in δ-record N3 [EA].
- HR-DIST does not supply V, I, U or C. They come from:
  - V: (iv), P-prod, (iii) and (xvi);
  - I: H-obs or H-perm;
  - U: the extension;
  - C: open (structure rule (c), δ-record F3).
  - IQ-KIN is carried throughout (CK-2b).
- Given those, Theorem 4η gives M_C ≤ ε(δ, η, d, n, m, K) with η_c = η_D and η_e = 0. This is conditional on class(η) membership of T_R, which needs the η-forms of all six structure rules, including (c) [P-rec].
- **Result: CONDITIONAL supply of the η_c term only.** Soundness does not depend on η (unit 3). [P-rec + EA]

**QS-η₀.** Vacuous alone (R-BOUND). The robustness question under HR-NOISE is HR-NOISE's node (§2).

**QT.** P-noise: §2. P-prior: §5.

**QF.**
- *The readout part:* not needed, since η_e = 0 under every admissible extension [K, and IM-ORB as P-off].
- *The control part:* **OPEN.** The named step is whether noisy controls at a fixed η_c, together with the available ancilla supply, admit a construction that amplifies accuracy. That construction would be fault tolerance, which consumes a low-entropy ancilla supply, and that is Q-ENT (CK-3).
- No countermodel is constructed here.

## 2. HR-NOISE (order 2)

**Common facts [EA].**
- (N-V) Under mechanism (a), noise is part of a global bijection whose reservoir is in product with the input (P-prod extended to the reservoir). So every induced family is still CPTP, by the δ-record N3 argument, and V_0 holds exactly under every R-TICK reading.
- (N-dist) The per-site noise channel is a mixture of shifts, N = Σ_a ν(a)·S_a(·)S_a†, so ‖N − id‖_{1→1} ≤ 2η₁. On s sites, by the union bound, it is at most 2·s·η₁.

### (B) direction

| Reading | QS-B1: δ-forms for T_R | QS-η₀: robust at fixed η₀? |
|---|---|---|
| (I) | Tick-free families carry no noise. Under (b) with (iv), U_0 is available tick-free and the δ-forms are those of the noiseless case. | Yes, trivially, and only because interventions take no substratum time (AW-APX2-2). Pressure test: the embedded Definition (Main:42) makes the observer a subsystem evolving under φ, so (I) is an idealization of an external agent. The result is recorded, and is not credited as physical robustness. |
| (II) | V_0 (N-V). U_δ: no upper bound is established, because each step's tick also applies φ, whose coupling to the hidden sector (C1) no stated intervention undoes; only the floor in the next column is established. I_δ: on the parking route (δ-record N4.3), noise adds at most 2·t·\|B(R′, 2t)\|·η₁ [PD], because noise in the buffer or in R′ defeats the exact restoration with at most that probability. | **No: floor [EA].** The protocol's last event is a noised tick, and ξ is fresh (R-FRESH) and independent of everything before it. For a non-identity configuration permutation P_σ and a basis input \|x⟩: P(output current slice = σx) = Σ_y P(Y = y)·ν(σx − y) ≤ ν_max. So ‖Φ(\|x⟩⟨x\|) − \|σx⟩⟨σx\|‖₁ ≥ 2(1 − ν_max) for every available single-outcome Φ. The empty protocol gives the identity, which is at distance 2. Hence U_δ fails for every δ < 2(1 − ν_max), at every level, for every R. With unit 2's structure rules, Theorem 8 (U_{184ε} from M_C < ε ≤ 1/48) then gives M_C(T_R, Q) ≥ (1 − ν_max)/92 at some level of any admissible Λ [EA from P-rec]. |
| (II′) | As (II) | **OPEN.** The last action is noiseless, so r noisy copies made before the final tick, decoded by majority with a conditional correction, could push the floor towards exp(−c·r), with r growing with \|G_reg\|. The named step is a construction within the native update and stated access, with its rate. This route also makes the last action effectively instantaneous, which partly reintroduces AW-APX2-2. |

**Pressure test of the (II) floor.**
- It assumes NC-A on the current slice of every accessible site at every tick, including the carrier's own sites, as HR-NOISE's frozen form states.
- It holds for any theory whose every operation ends with such a noise tick, including exact QM equipped with the same physical noise. The floor therefore measures distance from *ideal* QM. It is not evidence against quantumness: the soundness half is untouched (N-V).
- Finding F-NOISE-B: under (II), at fixed η₀ > 0 the coverage half of (B) on the bare carrier has a floor, while soundness is exact.

### (A) direction

- **Setting.** The abstract realization class of Main:576 has global step maps and no lattice cone. Under HR-NOISE's frozen form, noise acts on O ∪ G_reg only, so the gluing realization's hidden registers (the branch register, the predecessor stack and the seeds; Main:576) are noise-free.
- **QS-η₀, robust at η₀ [EA].**
  - The realization keeps every visible datum (counter, intervention record, outcomes) in noise-free hidden backups.
  - At each tick at which a visible symbol is needed (agent choices, the final read), it re-displays the symbol as r copies on visible sites, each noised at most once before it is read.
  - Majority decoding fails with probability at most exp(−2r(1/2 − η₁)²), by Hoeffding [O], for η₁ < 1/2.
  - A union bound over the at most S = O(K·(log m + log\|𝓕\|)) displayed symbols gives TV ≤ ε for r = O(log(S/ε)/(1/2 − η₁)²).
  - The extra cost is a scaling resource: O(K·r) visible sites and the hidden backups.
- **Result.** For every K and every ε, at fixed η₀ with η₁ < 1/2, (A) holds with capacity O(K·log(K/ε)). Its inputs are:
  - N2 (independence across sites), scored ABSENT-AT-BOUND at CK-2b, which is load-bearing;
  - R-FRESH;
  - the immunity of the hidden registers.
- **Pressure test, and two markers.**
  - The result rests entirely on HR-NOISE's restriction of noise to accessible sites (AW-APX2-4). If NC-A also acts on the realization's hidden registers, the fixed-point branch register needs active correction, and passive redundancy then works only for K·η₁ < 1/2 (each copy wrong with probability at most K·η₁ [EA]). Beyond that, a fresh low-entropy supply is needed: Q-ENT (CK-3).
  - The gluing realization's hidden registers start in fixed configurations (ρ₀ in the branch register and an empty stack; Main:576). Only the seeds are uniform. Its initial hidden law is therefore not the uniform prior of ledger (iv) on those registers; it is a prepared, low-entropy start (AW-APX2-5). This is consistent with G7 and G4, and is recorded as a condition of (A).

**QT, P-noise (A) [EA].**
- For a realization designed at η = 0, the CK-2a bound K·s·η₁ → 0, so (A) is stable.
- **Radius-K ball (assumption-watch from CK-2b).** For lattice-implemented T_R, only noise in B(read sites, K) can reach a read value within K ticks. This holds because the cone of the native second-order update and of its inverse has radius 1 (δ-record N4; Main:370).
- So ω ≤ K·\|B(read sites, K)\|·η₁. That is independent of \|C_H\| and of \|G_reg\| outside the ball, but grows with K (as K^(D+1) on a D-dimensional lattice) and with the number of read sites.
- It is therefore not capacity-uniform in the plan's sense (C independent of K). For the abstract class of Main:576 there is no cone, and the ball bound does not apply.

**QT, P-noise (B).** The established noise terms (I_δ on the parking route; the floor) tend to 0 as η₁ → 0. No upper bound for U_δ under (II) is established, so full stability of (B) is not. Not capacity-uniform: the terms scale with t and \|B(R′, 2t)\|.

**QF.** Without HR-NOISE there is no adversity, and the robustness question is vacuous (R-BOUND). HR-NOISE is not a supplying hypothesis, so its necessity is not applicable.

## 3. HR-ACCUM (order 3)

**QS.**
- *(A):* supplied without the hypothesis, by the hidden-backup construction of §2. The coefficient C does not depend on \|C_H\| or \|O ∪ G_reg\|, since capacity is spent to suppress error.
- *(B):* the (II) floor already decides robustness at η₀, so HR-ACCUM is idle there.
- *Lattice T_R:* A1 (the cone) gives ω ≤ K·\|B(read, K)\|·η₁, so C depends on K through the ball. **A2 is not derived.**

**QF.**
- *(A):* **ELIMINABLE.** The route closes without HR-ACCUM, given HR-NOISE's form and AW-APX2-4 [EA].
- *Lattice T_R:* **OPEN**, with two named alternatives:
  - a lower bound ω ≥ c·K·\|B(read, K)\|·η₁ for the native linear rule under (II), which would refute A2 there; or
  - a correction mechanism with uniform C, which would consume a low-entropy supply (Q-ENT).

**QT.** Covered by §2.

## 4. HR-REC (order 4)

**QS.**
- *(A):* R2 is derived, not hypothesized. Each display is altered with probability at most exp(−2r(1/2 − η₁)²) (§2), so HR-REC is supplied by construction for every horizon, under AW-APX2-4 and AW-APX2-5.
- *(B), under (II) on bare record sites:* every record site of the carrier is noised each tick, so a bare record is altered with probability at least 1 − ν_max per tick. HR-REC with η_R < 1 − ν_max per tick and HR-NOISE (II) are **jointly unsatisfiable on bare carrier records** [EA]. Under (I), records are noise-free between ticks.
- *(B), under (II′):* OPEN, as in §2.
- *Consumed supply.* RECFORM-2's H-PH is not needed for (A) under AW-APX2-4. It returns when hidden registers are noised (Q-ENT).

**QF.**
- *(A):* **ELIMINABLE** under AW-APX2-4 [EA].
- *Hidden registers noised:* OPEN, deferred to Q-ENT.

**QT.** Covered by §2.

## 5. QT, P-prior on (B1) (shared cell)

- **Diagonal sector [EA].** On diagonal inputs, every family is a classical stochastic kernel for every prior, so V_0 holds whatever the prior is, and Δ ≤ η in TV.
- **Off-diagonal sector: OPEN.** For a prior correlated with the input, "X ⊗ μ′" has no definition without an assignment rule. This is the δ-record's own open correlated-prior regime (its §2.3). The named step is an assignment rule for coherent inputs under priors within η of product, together with a bound on V_δ under it.

***

## 6. Node table (CK-2c)

| Candidate | QS (A) | QS (B1) | QS-η₀ | QT | QF |
|---|---|---|---|---|---|
| HR-DIST | not applicable | η_c term only; CONDITIONAL [P-rec + EA] | vacuous alone (R-BOUND) | via HR-NOISE | η_e not needed; η_c OPEN (→ Q-ENT) |
| HR-NOISE | robust at η₀ for every K under AW-APX2-4 [EA]; horizon-bounded (K·η₁ < 1/2) if hidden registers are noised | V_0 exact; I adds ≤ 2t·\|B(R′,2t)\|·η₁; no U upper bound under (II) | (I): trivial, not credited; (II): floor 2(1 − ν_max), M_C ≥ (1 − ν_max)/92 [EA from P-rec]; (II′): OPEN | (A) stable, ball bound K·\|B\|·η₁, not capacity-uniform; (B) partial (no U_δ upper bound under (II)) | not applicable |
| HR-ACCUM | supplied without it (ELIMINABLE) | idle | — | — | lattice: OPEN (two named alternatives) |
| HR-REC | supplied without it (ELIMINABLE) under AW-APX2-4 and -5 | (II): jointly unsatisfiable with HR-NOISE on bare records | — | — | hidden noise: OPEN (→ Q-ENT) |
| shared | — | P-prior: diagonal V_0; off-diagonal OPEN | — | — | — |

**New markers:** AW-APX2-1 to AW-APX2-5 (§0, §2).

**Findings for CK-3 and CK-4, recorded and not yet classified:**
- F-NOISE-B: the (II) floor on (B) coverage measures distance from ideal QM, with soundness exact.
- (A) robustness rests on hidden-register immunity and a prepared hidden start.

***

## 7. Inputs at commit time (§A.42 item 8)

| Input | Standing | Use here | Class |
|---|---|---|---|
| Main:42, :370, :576, :578 | [P-main] on `main` | R-TICK; ball bound; AW-APX2-5 | support on `main` |
| δ-record N3, N4, N4.3, F3; §2.3 (correlated priors) | [P-rec] on `main` | N-V; parking bound; structure rules; §5 | support on `main`, model-reviewed |
| unit 2 Theorem 8; unit 3 Theorem 4η and class(η) | [P-rec] on `main` | (B) floor transfer to M_C; HR-DIST | support on `main`, model-reviewed |
| `readout_is_localLuders` | [K] on `main` | HR-DIST under (a) | support on `main` |
| AOP-INTERFACE-2 rev2.1 `9ed62212`, IM-ORB (R_nat, G_avail); run paused, C-PERM failed | off `main` | extensions (a), (b), (c), provisionally | provenance; reconciliation due before CK-4 |
| BSM-2 `0ff05200` (NC-A definition) | accepted, off `main` | noise form | provenance, as restated in EVIDENCE §4 |
| Hoeffding's inequality; the trace-distance bound ‖ρ − \|ψ⟩⟨ψ\|‖₁ ≥ 2(1 − ⟨ψ\|ρ\|ψ⟩) | [O] | §2 | standard mathematics |

## 8. What CK-2c does not establish

- It prints no label.
- It runs no Q-CEIL, Q-ENT or Q-JOINT.
- It adopts no candidate and makes no physical claim about which R-TICK reading holds.
- The (II) floor and the (A) construction hold under the stated readings and frozen forms only.
- No conclusion here concerns QM's selection.
