# OI-QM-APPROX-2 under #1216: checkpoint CK-2b, the condition map (Q0) and scored dossiers

**Standing: WIP / UNVERIFIED.** This is a model-written paper execution of stage CK-2b only, awaiting the independent non-author result review (PLAN §9). It runs no supply, stability or necessity node, and prints no label. Nothing is adopted. No computation, enumeration or Lean was run, and no external literature was used: the literature bound of PLAN §9 is unspent at this stage.

- **Plan (CK-1).** `c89853f3f5ab0b4c2f3b60a66afffe89998c9c9d`.
- **CK-2a.** `d544b5cc98f1cda76e2f17f4e0a43a259c869559` (`CK-2a-CONTROLS.md`): all controls green.
- **Base.** `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`.
- **Authorization.** #914 c.7286622061 (owner `amaybaum`, 2026-11-30T17:38:24Z).
- **Safeguard.** AOP-INTERFACE-2's admissible operations (rev2.1 `9ed62212`) are used provisionally and reconciled before CK-4.
- **Labels.** As in EVIDENCE.
- **Scale.** Physical support uses BRIDGE-2 rev2.1 §2: SUPPORTED, PARTIAL, ABSENT-AT-BOUND, UNDETERMINED. Mathematical support uses CONSISTENT-AND-PRODUCTIVE, CONSISTENT-ONLY or INCONSISTENT. Empirical support uses SUPPORTED or OPEN.

***

## 1. Q0: the §2 map re-derived at `D`

**Search (§A.19).** `git grep -i -E` at `D` over `papers/*.md` and the `book/` chapters (the FULL mirror excluded), with the families below. The verification records cited in EVIDENCE §2 were also read. A hit counts as a physical derivation only if it derives the condition from a physical property and not from a posit, a hypothesis or the target.
- "not perfectly isolated | imperfect isolation | external noise | environmental noise | \bnoise\b | noisy": no hit in Main, Substratum, SM or GR beyond reference [60] (Ozawa) in the bibliography, which no text uses for this purpose.
- "disturb": only `book/appendix-c-objections.md` (uncertainty-principle discussion), Main:564 and bibliography entries. None states a disturbance bound for substratum reads.
- "record(s) persist | stable record | erode": the hits are Main:76 (C2), Main:165–169 (fast-bath lemma), and the book's biology chapters, which concern biological memory and are not relevant here.
- "fault toleran | error correct | error accumulat": `book/ch14-quantum-computing.md`:58–60, which treats quantum error correction under computational-control hypotheses, and its prediction-status row F2.
- "measure selection | uniform prior | product prior | maximal-entropy": Main:60, :738 (iv), GR:885 (the uniform prior as hypothesis D5), and book appendix B uses. Every hit takes the prior as given.

| Row | Condition at `D` | Physical derivation found | Q0 status |
|---|---|---|---|
| C1 | V_δ rests on (iv) (product content P-prod), (iii), (xvi) | none: (iv) is "a standard but substantive epistemic postulate" (Main:738); Main:60 treats the measure as a realization datum | confirmed |
| C2 | I_δ rests on H-obs (both directions) or H-perm with parking capacity | none beyond the δ-record N1 trace | confirmed |
| C3 | U_δ fails for δ < 1/2 for every sourced theory | a negative result, not a derivation gap (CK-2a K-ceil) | confirmed |
| C4 | unrestricted test set | not derived; effect availability is owned by AOP-INTERFACE-2 | confirmed |
| C5 | C_δ uniform, and the η values of unit 3 | none | confirmed |
| C6 | Theorem 8: m, K ≥ 2 and a full level set | mathematical, not physical (unit 2 Proposition 11 shows necessity) | confirmed; not a physical gap |
| C7 | Theorem S, model-reviewed | not applicable (a verification gap) | confirmed |
| **C8 (new)** | The δ-forms, T_R's families and M_C quantify over all complex matrices on the carrier, that is, over the complex matrix kinematics. Unit 2 states "the complex matrix kinematics is taken as given" (`APX/unit2/PLAN.md`:36). Main:574 calls it "a kinematics whose derivation from operational premises is open". Main:270's embedding is a representation for diagonal inputs only: off-diagonal inputs have no substratum meaning without the kinematics. | none | **difference from §2.** Every (B1) route consumes it as a load-bearing premise. Under BRIDGE-2 rev2.1 C-2 (X1, "complex matrix kinematics taken as given" → IQ) it is IQ. It is recorded as **IQ-KIN** and carried into every (B) route, so rule 2 cannot fire on it unlabelled (PLAN §6). |
| G1 | supplied quantum data | representation | confirmed |
| G2 | exact arithmetic | #945 and #1307 | confirmed; not targeted |
| G3 | finite-b law bound open (Main:578) | #945 | confirmed; consumed |
| G4 | uniform independent seeds | (iv), a posit | confirmed |
| G5 | noiseless steps and intact registers | **refined**: the substratum is noiseless by (iii) and (xvi), which are posits, not unjustified conditions of the realization. The unjustified part is the robustness of the realization against the effective noise that trace-out produces at the accessible level, which the corpus pictures as the coarse-grained bath channel (Main:76 C2-slow; Main:165–169). | **difference from §2**: G5 reads as robustness against effective (internal) noise |
| G6 | capacity grows with K and precision, conditional on G3 | consistent with Main:570 | confirmed |
| G7 | fixed ρ₀ | a scope condition (Main:608–612), not physical | confirmed |

**Differences recorded.**
- C8 is added. It bears on every (B) route, which carries IQ-KIN.
- G5 is refined to robustness against effective noise.
- No row is removed, and no target of PLAN §2 changes.

***

## 2. Dossiers (PLAN §3), scored

**Freezing.** Each candidate's motivation is frozen here, before any node it serves, and is not changed afterwards (BRIDGE-2 I-3).

**Common rules.**
- Conjuncts are the separately statable clauses of each frozen statement. Each conjunct is scored on its own, and a candidate takes its weakest load-bearing conjunct.
- **Layer-0:** every candidate below constrains φ, the prior or the substratum state, and is marked **Layer-0: yes**.
- **Cap:** none has a confronted independent prediction, so every label a candidate supports is capped at ROBUST-PROVISIONAL (PLAN §3).

**Import test, applied to each candidate (BRIDGE-2 rev2.1 §2).**
- *Vocabulary guard.* Applied to the statement conjuncts, all of which are stated on configurations, records or laws. Each form clause that uses the family norm is a target-side metric on IQ-KIN (§1), so it is not counted as the candidate's own import.
- *I-1.* No frozen motivation names a target.
- *I-2.* Each motivation's source is located on `main` or in an accepted record.
- *I-3.* Each motivation is frozen here.
- *I-4.* No feature value is fixed by reference to QM.
- *I-5.* No motivation rests on naturalness.
- *I-6.* No source states a motivation as equivalent to the member.
- *Result:* no candidate is IQ.

### HR-DIST (bounded disturbance)

- **Frozen motivation.**
  - (C1) non-zero coupling (Main:74).
  - The coupling-graph causal cone (Main:370): influence of a read is confined to its cone.
  - At stated access, the kernel identification `readout_is_localLuders` (η_D = 0), used on the target side only.
- **Conjuncts.**
  - D1, *locality:* a read changes nothing outside its record sites and their cone.
  - D2, *magnitude:* under (b) or (c), the disturbance beyond the record is at most η_D, a fixed constant.

| Level | Score | Reason |
|---|---|---|
| Physical | D1 PARTIAL (Main:370, a theorem; no consequence independent of the target confirmed). D2 **ABSENT-AT-BOUND**: no located source bounds the magnitude of control imperfection under (b) or (c). Overall **ABSENT-AT-BOUND** | weakest conjunct |
| Mathematical | CONSISTENT-AND-PRODUCTIVE | class(0) contains every `FiniteOperationalTheory` (unit 3 (M1)), and Theorem 4η consumes η_e and η_c |
| Empirical | OPEN | — |

Plan-time reading was physical UNDETERMINED; the score is ABSENT-AT-BOUND. Layer-0: yes. Prediction: none, so the cap applies. At stated access the candidate is idle (η_D = 0).

### HR-NOISE (stated noise; internal reading only)

- **Frozen motivation.**
  - (C1) non-zero coupling (Main:74).
  - The coarse-grained bath channel through which hidden dynamics degrades accessible records (Main:76 C2-slow; fast-bath lemma, Main:165–169).
  - BSM-2 G-1, "not perfectly isolated" (accepted, off `main`).
- **Conjuncts.**
  - N1, *existence:* accessible sites receive a weak, local, fresh influence from the hidden sector through φ.
  - N2, *statistics:* that influence is independent across sites and ticks (NC-A / NC-A′).
  - N3, *mechanism:* only (a) a pre-loaded high-entropy reservoir routed by φ, or (b) a finite-K independence proof with no mixing.

| Level | Score | Reason |
|---|---|---|
| Physical | N1 PARTIAL: C1 is located on `main` and the bath picture is the corpus's own; no consequence independent of the target is confirmed. N2 **ABSENT-AT-BOUND**: no source on `main` motivates independence, and BSM-2 (accepted) scores G-2 (spatial independence) and G-3 (freshness) ABSENT (its §1 table). N3 is a mechanism restriction, not a physical claim: not scored. Overall **ABSENT-AT-BOUND** | weakest conjunct |
| Mathematical | CONSISTENT-AND-PRODUCTIVE for NC-A as a model (BSM-1 on `main`: Q-N1). Productivity for this unit's targets is not yet shown | — |
| Empirical | OPEN | — |

Plan-time reading was physical PARTIAL; with the conjuncts separated, N1 is PARTIAL and the candidate is ABSENT-AT-BOUND. Layer-0: yes. The external reading stays excluded, because it contradicts (xvi), Main:738. Prediction: candidate K_max, derived and not confronted, so the cap applies.

At-risk preserved results, checked at statement level:
- the readback lemma (Main:175–176), which noise threatens by restoring divisibility;
- C2-structural (Main:76): under mechanism (a) global bijectivity is kept, so retention holds globally but not necessarily on accessible sites.

Both are examined at CK-2c. Neither is contradicted by the statement.

### HR-ACCUM (capacity-uniform accumulation; P-noise only)

- **Frozen motivation.** Finite causal reach, from the coupling-graph cone (Main:370): records at tick K depend only on sites within graph distance K of the read sites, so noise outside that ball cannot affect them.
- **Not used as motivation.** `book/ch14-quantum-computing.md`:58–60, which treats quantum error correction. It would fail I-1, since it names quantum information, so it is excluded and not scored.
- **Conjuncts.**
  - A1, *reach:* only sites in the radius-K ball of the read sites affect the records.
  - A2, *uniformity:* the coefficient C is independent of K and of the number of sites.

| Level | Score | Reason |
|---|---|---|
| Physical | A1 is a theorem on `main` (Main:370) and is not a hypothesis: recorded as E, not scored. A2 **ABSENT-AT-BOUND**: no located source; the only motivation available is the result it would give (PT-9). Overall **ABSENT-AT-BOUND** | weakest hypothesis conjunct |
| Mathematical | CONSISTENT-ONLY. Satisfiable, for example by noise confined outside every read ball; productivity is not shown | — |
| Empirical | OPEN | — |

Plan-time reading was physical UNDETERMINED; the score is ABSENT-AT-BOUND. Layer-0: yes. Prediction: none, so the cap applies.

Assumption-watch: A1 makes the effective site count the ball size \|B(read sites, K)\|, not \|O ∪ G_reg\|. Whether this shrinks CK-2a's K·s·η is a CK-2c question and is not decided here.

### HR-REC (record stability)

- **Frozen motivation.**
  - (C2-structural) (Main:76): a written record persists to its readback, and "in a bijective realization reversibility supplies this retention".
  - The observed persistence of macroscopic records.
- **Supply.** The low-entropy supply is RECFORM-2's H-PH (accepted INCONCLUSIVE, `6796a9c3`), consumed at its standing and not re-scored. Its scores map to BRIDGE-2's scale as follows: physical F-1 and F-3 PROVISIONAL → PARTIAL; F-2, F-4 and F-5 ABSENT → ABSENT-AT-BOUND.
- **Conjuncts.**
  - R1, *persistence:* records persist over the horizon.
  - R2, *rate:* under P-noise, the alteration probability is at most η_R, a fixed constant.

| Level | Score | Reason |
|---|---|---|
| Physical | R1 PARTIAL: Main:76 located, and the corpus supplies it in the noiseless bijective case; no independent consequence is confirmed. R2 **ABSENT-AT-BOUND**: no located source bounds record alteration under noise; redundancy mechanisms for the substratum are not located on `main`. Consumed supply: ABSENT-AT-BOUND on F-2, F-4 and F-5. Overall **ABSENT-AT-BOUND** | weakest conjunct |
| Mathematical | CONSISTENT-ONLY. R1 holds in the noiseless case (Main:76); R2 is not yet shown satisfiable together with HR-NOISE | — |
| Empirical | R1: persistence of macroscopic records is observed, but this is the property itself, not an independent consequence, so OPEN for the accessible registers | — |

Plan-time reading was physical PARTIAL; with the conjuncts separated, R1 is PARTIAL and the candidate is ABSENT-AT-BOUND. Layer-0: yes. Prediction: candidate supply scaling, derived and not confronted, so the cap applies. Preserved result checked at statement level: the fast-bath lemma (Main:165–169) is conditional on a fast uniformly eroding bath and is not contradicted.

### Summary

| Candidate | Physical (weakest) | Best conjunct | Mathematical | Empirical | Layer-0 | Cap | IQ |
|---|---|---|---|---|---|---|---|
| HR-DIST | ABSENT-AT-BOUND (D2) | D1 PARTIAL | CONSISTENT-AND-PRODUCTIVE | OPEN | yes | ROBUST-PROVISIONAL | no |
| HR-NOISE | ABSENT-AT-BOUND (N2) | N1 PARTIAL | CONSISTENT-AND-PRODUCTIVE (model) | OPEN | yes | ROBUST-PROVISIONAL | no |
| HR-ACCUM | ABSENT-AT-BOUND (A2) | A1 is E (Main:370) | CONSISTENT-ONLY | OPEN | yes | ROBUST-PROVISIONAL | no |
| HR-REC | ABSENT-AT-BOUND (R2; consumed supply) | R1 PARTIAL | CONSISTENT-ONLY | OPEN | yes | ROBUST-PROVISIONAL | no |

**Mechanical consequences for CK-4**, stated so that they are not re-decided later:
- No candidate is SUPPORTED, so rule 3 cannot fire with any of them load-bearing.
- Every (B) route also carries IQ-KIN (§1), so a label that rests on (B) is at most rule 5, ROBUST-MODULO-IQ, or rule 6 with that qualifier.

No outcome is implied beyond these.

***

## 3. Inputs at commit time (§A.42 item 8)

| Input | Standing | Use here | Class |
|---|---|---|---|
| Main:60, :74, :76, :165–169, :175–176, :270, :370, :574, :738 | [P-main] on `main` | motivations; C8; G5 refinement | support on `main` |
| `APX/unit2/PLAN.md`:36; unit 3 (M1); BSM-1 Q-N1 | [P-rec] on `main` | C8; mathematical scores | support on `main`, model-reviewed |
| BSM-2 rev2 `0ff05200` (accepted, #1059 c.7283687083) | off `main` | G-1 motivation; G-2 and G-3 ABSENT | provenance for the physical scores. A score rests on it, so that score is U* until BSM-2 lands; if the score is used, the verdict states the narrowing |
| RECFORM-2 `6796a9c3` (accepted, #914 c.7279706105) | off `main` | consumed supply scores | as above |
| BRIDGE-2 rev2.1 `65cda9e5` | plan, off `main` | scale, import test, C-2 X1 | provenance; definitions adopted by reference |
| AOP-INTERFACE-2 rev2.1 `9ed62212` | plan, off `main` | (b) and (c) named, provisionally | provenance; reconciled before CK-4 |

## 4. What CK-2b does not establish

- It establishes no supply, stability or necessity result, prints no label, and adopts no candidate.
- Scores are the writer's readings of located sources, pending the result review.
- The C8 classification (IQ-KIN) follows BRIDGE-2's C-2 X1; whether the kinematics can be derived is COMPLEX-PHYS's and BRIDGE-2's question, not this unit's.
