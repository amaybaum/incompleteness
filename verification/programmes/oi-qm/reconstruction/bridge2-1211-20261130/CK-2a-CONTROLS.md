# OI-QM-BRIDGE-2: checkpoint CK-2a, controls

## Standing

- **What this is.** The first execution checkpoint of the plan, PLAN §5 Stage 1, CK-2a. It runs the controls of PLAN §7 before any link is re-classified. Model-written and paper-only: kernel source reading at `D`, published sources read first-hand, and derivations on paper. No computation, Lean build, manuscript, census, registry or Issue edit. No premise is adopted.
- **Plan executed.** PLAN.md and EVIDENCE.md as frozen at `84b763b946c48a17b8552516195d17af6bf51684` (plan rev2.2 with the reviewer's nit), PR #1681. CK-1 is that commit. "PLAN §n" refers to it.
- **Execution authorization.** #914 comment 7286622061 (`amaybaum`, 2026-11-30T17:38:24Z), quoting the owner: "Confirmed. Approve execution of all six investigations at the independently accepted commits." Lane 2 is "OI-QM-BRIDGE-2 | 84b763b9". "Accept all remaining owner-question defaults specified in the plans." The other five units "remain paper-only". The safeguard for this unit is quoted: "BRIDGE-2: Start immediately, but wait for the relevant accepted results from INTERFACE-2, COMPLEX-PHYS and APPROX-2 before finalizing the integrated reconstruction. Avoid premature conclusions based on incomplete inputs."
- **Defaults accepted.** Q-O1: a new unit under #1211, with the unit-2 deferral unchanged. Q-O3: execute with sibling inputs at U*, with PROVISIONAL-ON-INPUTS.
- **Pin.** `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`, still the head of `main` at this checkpoint. `Main:n` is a line of `papers/Main.md` at `D`.
- **Scope of this checkpoint.** Controls only. No member is scored, no dossier is written and no link is re-classified. Those steps belong to CK-2b(i) and CK-2b(ii). No step here uses I-FP4, I-CX or I-APPROX.

## Goal link (§A.47)

As frozen in PLAN: #1211 (Foundational), through #914 F2. This checkpoint decides only whether the procedure's controls hold, so that the later stages are not void (PLAN §8 rule 1).

## 1. Input standing at this checkpoint (PLAN §10, "No input upgraded")

| Input | Location | Standing now |
|---|---|---|
| Records on `main` (EVIDENCE §2) | `D` | as EVIDENCE §2 states; BSM-1, LIFT, LAW-LIFT and COMPLEX-CARRIER-1 at U* |
| AOP-KIN r1 | `442fca84`, PR #1678 | unchanged; U* |
| FACT-PHYS r1.1 | `a919890e` | unchanged; Lemma A at U* (PLAN §2) |
| MIX-PHYS r1.2 | `13929ede` | unchanged; U* |
| A5-PHYS rev 1.1 | `5990f8fa` | unchanged; U* |
| BSM-2 rev 2 | `0ff05200`, PR #1677 | unchanged; U* |
| CAP-PHYS rev 2.1 | `21d74d62` | unchanged; U* |
| I-FP4 (AOP-INTERFACE-2) | plan `9ed62212`, PR #1682 | execution approved; no result; not consumed |
| I-CX (COMPLEX-PHYS) | plan `76ff9eec`, PR #1683 | execution approved; no result; not consumed |
| I-APPROX (APPROX-2) | plan `c89853f3`, PR #1686 | execution approved; no result; not consumed |

## 2. Sources confirmed first-hand (EVIDENCE §5)

Full texts were retrieved from arXiv on 2026-11-30. Only the statements quoted in §3 are used.

| Source | Version read | Statement located |
|---|---|---|
| Hardy, "Quantum Theory From Five Reasonable Axioms" | quant-ph/0101012v4 | Abstract: "Axiom 5 (which requires that there exist continuous reversible transformations between pure states) rules out classical probability theory." §on signatures: "Quaternionic Hilbert spaces have x = (1, 4, 0, 0, . . . ). This case is ruled out because composite systems would have to have less degrees of freedom than the product of the number of degrees of freedom associated with the subsystems [20]." |
| Barrett, "Information processing in generalized probabilistic theories" | quant-ph/0508211v3 | Assumption 2: "the set of allowed normalized states is closed and convex", motivated by "it is always possible to toss a biased coin". Assumption 5 (global state): "satisfied in quantum theory and in classical probability theory … it is not true in the case of quantum theory defined over a real Hilbert space". |
| Gross, Müller, Colbeck, Dahlsten, "All reversible dynamics in maximally non-local theories are trivial" | 0910.1840v2 | Abstract: in boxworld "the dynamical group is trivial … generated solely by local operations and permutations of systems … no analogues of entangling unitary operations exist". Boxworld state determined by local measurement statistics: "This non-trivial assumption is known as the local observability principle". |
| Hardy, Wootters, "Limited Holism and Real-Vector-Space Quantum Theory" | 1005.4870v1 | Abstract: "real-vector-space quantum theory, while not locally tomographic, is bilocally tomographic". |
| Masanes, Müller, "A derivation of quantum theory from physical requirements" | 1004.1483v4 | Introduction, item 5: "In systems that carry one bit of information, all mathematically well-defined measurements are allowed by the theory." Requirement 5: "All effects on S2 are outcome probabilities of possible measurements." Requirement 2: "The state of a composite system AB is completely characterized by the statistics of measurements on the subsystems A, B." The requirements leave "CPT and QT". §II: "This is often referred to as no-signaling." |
| Janotta, Hinrichsen, "Generalized Probability Theories: What determines the structure of quantum theory?" | 1402.6562v3 | "classical probability theory and quantum theory both satisfy the no-restriction hypothesis". After the gbit (§3.4) and other examples: "All the theories introduced so far, include the full set of potential effects. That is, they obey the no-restriction hypothesis." |

## 3. Controls (PLAN §7)

| Id | Known answer (frozen) | Obtained | Support | Result |
|---|---|---|---|---|
| C-1 | L3 → E (K) at I-1, not T-B(op) | `finite_horizon_equivalence` and `S_imp_D` exist in OIBridge/Equivalence. Q_fb is defined with "Born-rule readout in a fixed basis" (Main:562), so the Born form is definitional and the link does not serve T-B(op). | kernel; Main:562–566 | PASS |
| C-1 | L17 → E (K) given IQ complex matrix kinematics | `exactAll_iff_physical_general` is ⟨`physical_of_exactAll`, `exactAll_of_physical_general`⟩ (GeneralCarrier). Its type `FiniteOperationalTheory A` has outcome families of linear maps on `Matrix A A ℂ` and `Matrix (A × Fin n) (A × Fin n) ℂ` (OperationalAssembly). The kinematics is the setting of the theorem. | kernel | PASS |
| C-1 | L5 at bare access → kernel negatives with stated carrier scopes; no route closes L5 without E | `permTheory_phase_ceiling [Nonempty A] : ¬ PhasesAvailable (permTheory A)`. `permTheory_dense_ceiling : ¬ DenseUnitaryControl (permTheory (Fin 2))`. `frozen_sourcing_verdict` is stated on `Fin 2`, its third conjunct `¬ DerivedOI (permTheory (Fin 2))`. Bare access is therefore not a closing support for L5. | kernel (FrozenSourcing) | PASS |
| C-1 | L14 → E\|h, h including `W d`, `eball d`, `maxCone` | `three_of_nativeGate (hN : IsNot (eball d) z N) (hG : NativeGate (eball d) z N G) (hE : Entangling (eball d) G) : d = 3`, on `G : W d ≃ₗ[ℝ] W d`. `NativeGate` carries frame, posFwd, posInv (into `maxCone`), relT and relC. | kernel (CompositeDimension) | PASS |
| C-1 | L16 at I-1 → REPRESENTED-ONLY | Main:228: "When a continuous interpolation U(t) = e^{-iĤt} is chosen (§3.2), it is generated by a Hermitian Ĥ." The generator is fixed by a choice, so it is a representation. | Main:228 | PASS |
| C-1 (EVIDENCE §6 item) | hypotheses of the R-CH assembly theorems | `qm_of_oiPlusMin` and `oiPlusMin_of_qm`: `OIPlusMin T` = `ImplementationLocality T ∧ PhaseFreeRichness T ∧ EmbeddedObservation T`, on `T : FiniteOperationalTheory A`. `genTheory_qm_of_quantumArchitecture [Nonempty A] (hq : QuantumArchitecture 𝓘)`, with `QuantumArchitecture` = arch, context, label, dagger, drives. Both sit inside the complex-matrix setting. | kernel (MinimalRepertoire, SubstratumSource) | recorded |
| C-2 | X1 "complex matrix kinematics taken as given" → IQ | Statement: operations act on the complex matrices indexed by the configurations (Main:364). These are density operators: fails the vocabulary guard. | PLAN §2 rule | PASS |
| C-2 | X2 the Q_fb Born dictionary p=\|U\|² for T-B(op) → IQ | "Born dictionary" is on the guard list. | PLAN §2 rule | PASS |
| C-2 | X3 FP-4 → H at ABSENT-AT-BOUND; not IQ (satisfied by the classical bit and by boxworld) | Statement (Requirement 5) uses no guard term. Its only motivation, "all mathematically well-defined measurements are allowed", names no target (passes I-1, I-4) and rests on well-definedness (fails I-5 only). So H at ABSENT-AT-BOUND. Satisfied by classical probability theory (Masanes–Müller: the requirements leave CPT and QT; Janotta–Hinrichsen) and by the gbit, boxworld's capacity-2 system (Janotta–Hinrichsen, "All the theories introduced so far … obey the no-restriction hypothesis", after §3.4 "The gbit"). | §2 sources | PASS |
| C-2 | X4 "the extension supplies all Kraus instruments" → IQ | "Kraus" is on the guard list. | PLAN §2 rule | PASS |
| C-2 | X5 "composites are the Hilbert tensor product" → IQ | "tensor product of Hilbert spaces" is on the guard list. | PLAN §2 rule | PASS |
| C-2n | FP-1 → not IQ | Barrett Assumption 2 statement uses no guard term. Its motivation (a biased coin) names no target. Satisfied by classical and boxworld state spaces. | Barrett | PASS |
| C-2n | posit (xvi) → not IQ | Main:738 (xvi): "the update over t ticks followed by s ticks being the update over t+s"; motivation "time-translation invariance of the law". No guard term, no target named. | Main:738 | PASS |
| C-2n | PK-LOC → not IQ | Masanes–Müller Requirement 2 and Barrett Assumption 5 use no guard term. The GPT composite is not the Hilbert tensor product. Classical theory satisfies it (Barrett). | §2 sources | PASS |
| C-3 | Classical bit: locally tomographic; fails continuous reversible transitivity | Barrett, Assumption 5 remark; Hardy, abstract | published | PASS |
| C-3 | Boxworld: locally tomographic; no entangling reversible dynamics | Gross et al. (local observability principle; trivial reversible group) | published | PASS |
| C-3 | Real QM: not locally tomographic | Hardy–Wootters abstract; Barrett, Assumption 5 remark | published | PASS |
| C-3 | Quaternionic QM: no locally tomographic composite (source confirmed or cell unused) | Hardy: quaternionic composites "would have to have less degrees of freedom than the product of the number of degrees of freedom associated with the subsystems". Local tomography needs K_AB = K_A K_B. The cell is confirmed within the bound. | published | PASS |
| C-3 | D×D: transitive on pure states, not boundary transitive | Exact algebra, §4 below | exact algebra (re-derived) | PASS |
| C-3 | PR box realized by the finite construction | Main:368: "the same reversible response-table construction that realizes arbitrary finite stochastic laws also realizes PR-box behavior" when the wings share globally coupled setting-dependent hidden dynamics. No-signalling therefore does not select Tsirelson's bound. | Main:368; #914 row 16 | PASS |
| C-4 | ε-gluing, I-2 coverage (A) alone and Q_fb → REPRESENTED-ONLY | The ε-gluing theorem takes the quantum data as input: "an initial density matrix ρ₀" and instruments with Kraus operators (Main:576). Its hidden sector carries "the unnormalized branch matrix (a density register)". Main:594 calls it "an operational realization theorem, not a uniqueness theorem". (A) alone is that statement at accuracy ε (PLAN §1). Q_fb carries the Born form by definition (C-1). Under PLAN §2 each closes a link only by exhibiting a representation, so each is REPRESENTED-ONLY and none closes a closure structure. | Main:576, :594, :562 | PASS |
| C-7 | R-CH has at least one IQ member | Complex matrix kinematics, the setting of every R-CH theorem (C-1), is IQ (X1). | kernel; Main:364, :574 | PASS |
| C-7 | R-CH reaches T-B(op) only through IQ | Outcome probabilities in R-CH are those of normalized finite Kraus instruments (Main:364, :574). These are given by the trace on the complex-matrix carrier, so T-B(op) is reached only through the IQ kinematics. | Main:364, :574 | PASS |
| C-7 | R-MM has FP-4 at H ABSENT-AT-BOUND or I-FP4 | X3 above, applied to Masanes–Müller's own text. I-FP4 is not yet available. | Masanes–Müller | PASS |
| C-8 | R-TRIV ranks below every closing route with a strictly weaker unsupported set, and reaches no closure structure for §4 step 4 | Import test: the member names quantum mechanics as a theory, so it is IQ (guard list). Step 4: each structure it reaches is reached only through that IQ member, which names it, so the count is 0. Ranking: under reading R-C8a (§5), R-TRIV leaves T-O unreached, so it closes at no level, and every closing route ranks above it at §4 step 1. Under the alternative reading, R-TRIV closes at I-3 through IQ; then a closing route at I-3 whose unsupported set is strictly weaker ranks above it at step 2, by the rule's definition. | PLAN §4 | PASS (both readings) |

**Control summary.** Every control passes. No control is vacuous: each known answer was obtained from its own source or by the stated rule, and C-2n's negative cases did not trigger the guard. PLAN §8 rule 1 does not fire on the controls.

## 4. Exact algebra for the D×D cell

Let D be the closed unit disk in ℝ², and B = D × D ⊂ ℝ⁴.

1. **Extreme points.** A point (u, v) of B is extreme iff u and v are extreme in D, i.e. |u| = |v| = 1. The pure states are the torus S¹ × S¹.
2. **Transitivity on pure states.** SO(2) × SO(2), acting factorwise, is a compact connected group of affine automorphisms of B. It is transitive on S¹ × S¹.
3. **Boundary points that are not extreme.** The face {u} × D with |u| = 1 lies in the boundary of B. It contains (u, 0), which is not extreme.
4. **No boundary transitivity.** An affine automorphism of B maps extreme points to extreme points. So no automorphism carries (u, 0) to a point of S¹ × S¹, and no group of affine automorphisms of B is transitive on its boundary.

Hence B is transitive on pure states and not boundary transitive, as the cell states.

## 5. Readings and deviations (disclosed)

- **R-C8a.** T-O (PLAN §1) requires the operations of T-M to be realized by embedded observer–system interactions of the substratum. The R-TRIV member asserts quantum statistics at the observer interface and does not assert any such realization. T-O is therefore read as not named by it and not part of the named theory's content, and R-TRIV leaves T-O unreached. C-8 passes under this reading and under the alternative, in which R-TRIV closes at I-3 through IQ. The step-2 comparison between R-TRIV and the actual assemblies uses unsupported sets that are fixed only at CK-2b(i). It is printed at CK-2c, where PLAN §4 is applied.
- **R-C3a.** C-3 confirms the panel cells now. The rule that a T_cond claimed to select QM at a structure must exclude every panel member failing that structure applies where such a claim is first made, in the CK-2c assembly table.
- **DV-1, sources.** All C-3 and C-7 cells were confirmed from published texts within EVIDENCE §5's list, or from Main and the kernel at `D`. The quaternionic cell, left open at plan time, is confirmed in Hardy (quant-ph/0101012v4), which is in the bound. No further source was used. AOP-KIN was not used for any cell.
- **DV-2, version.** The arXiv versions read are those in §2. Statements are quoted from the version named.

## 6. Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|---|---|---|
| Plan at `84b763b9`, PR #1681 | the controls and rules applied | the frozen plan of this unit; lands with this unit's record |
| #914 comment 7286622061 | execution authorization; safeguard | provenance (planning record) |
| PRs #1678, #1677, #1682, #1683, #1686 and the sibling branch heads | the input standing table, §1 | provenance; no control rests on them |
| arXiv texts of §2 | C-2, C-3, C-7 cells | external published support |

## 7. What this checkpoint does not do

- It does not write any dossier, score any member or re-classify any link (CK-2b).
- It does not assemble routes or rank them (CK-2c), and it reaches no outcome label.
- It consumes no result of AOP-INTERFACE-2, COMPLEX-PHYS or APPROX-2.
- It makes no claim that any route is impossible. A control result bears on the procedure only.

**Next step.** CK-2b(i): conjuncts, dossiers, import tests and physical scores for every member of R-MM, R-K and R-CH. Members owned by sibling units take OPEN (owned by <unit>) until their accepted results arrive.
