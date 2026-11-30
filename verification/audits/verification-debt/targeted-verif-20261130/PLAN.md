# VERIF-R2: targeted, proportional mathematical verification — plan (rev1)

**Standing.** Planning record only, under the owner's planning authorization of 2026-11-30 (quoted in
EVIDENCE.md). It authorizes no proof check, no Lean work, no computation, and no change to a
manuscript, registry or Issue. Each step below needs its own recorded owner authorization and a
designated writer or checker (§A.45 rule 3). Pinned source: `main` = `73341899`. Writer: Claude.

**Revision.** rev1 answers the independent plan review of r0 at `92eebc6f` (REVISE, R1–R10, nits
1–8), and folds in the coordinator's guidance on the checker default, the evidence levels, the Lean
time bounds and non-gating. The item map supplied to the reviewer is provenance held off the repository. rev2 applies the nits of the re-review of rev1 (ACCEPT-WITH-NITS).

## 0. Goal link (§A.47)

- **#1216 (Level B).** Decides whether SD-1's Theorem S and its Lemma C, the only dimension-free
  soundness result under V ∧ I, reach the standard of §A.46 item 1 for the exact statements
  recorded.
- **#914 (record formation).** Decides which model-reviewed statements the record-formation unit
  may consume as validated premises, and verifies each before the step that consumes it.
- **#1059 (A3-law, coordinated with #914).** The same, for the A3-law premises.

The link names what the work decides, not its expected outcome, and it is not revised once results
are in. A premise used before its verification completes is carried as a named condition, and the
consuming result is not established (§A.46 item 7).

## 1. Principles

1. **Proportionality.** A statement is verified if a next approved unit would plausibly consume it,
   or if the owner has directed it as a target. Owner-directed targets currently comprise V-SD1,
   under owner direction R2 (EVIDENCE.md). Items are taken in order of value per cost. This is not a
   verification campaign.
2. **Inclusion test (owner safeguard).** Each item states how verifying it materially improves
   confidence or enables a named next step. An item that does neither is dropped (§3).
3. **Evidence levels stay distinct.** The four levels below are separate. None substitutes for
   another, and VERIFIED is never claimed from a level below the one the outcome rule (§7) requires.
   Exact arithmetic, exhaustive finite computation and the citation of an external theorem with its
   hypotheses checked are further layers, recorded as such.

| Level | What it shows | What it does not show |
| --- | --- | --- |
| Independent model review | The argument has been critically examined | That it is correct (§A.46 item 8) |
| Lean kernel verification | The formal statement follows from its formal hypotheses | That the formal statement is the intended claim |
| Statement-faithfulness review | The formal statement captures the intended claim, direction by direction | That any proof of it exists |
| Independent human verification | A qualified non-author, non-model checker has checked the result | A kernel guarantee |

4. **Faithfulness before kernel credit.** A kernel proof is VERIFIED only if it also passes a
   separate statement-faithfulness review and has non-vacuity witnesses (§5.4). A successful build
   alone verifies nothing.
5. **No gating.** No unit is blocked on V-SD1. Every unit is blocked only on the premises it
   consumes, and even then it may proceed with the premise carried as a named condition (§6).

## 2. Premise triage (ranked by value per cost)

Importance: **C** = central to a consuming step; **P** = peripheral, used as a control or context.
Cost is checker effort, with CI runs for Lean. Every consumption is conditional on the consuming
plan citing the statement as a premise rather than re-deriving it in place.

| Rank | ID | Statement (record) | Intended use (consumer) | Imp. | Size, difficulty | Routes available | Chosen route | Est. cost | Inclusion test |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | V-E3A | log\|C_V\| ≥ #sites · ln q for the visible sector, with #sites ∼ (L_H/ε)³ ∼ 10^183 (Main:224 at r5's pin `e2e2a623`, Main:226 at `73341899`), q ≥ 2 values per site variable, two values per site under ledger (xiii), and C_V a full product under ledger (viii); against A/4 ≈ 2.3e122 (r5 §3) | The load-bearing premise of the E3-VOL correction (#1245): E3 read as a cardinality cutoff is contradicted by C_V alone | C | A few lines. The margin is about 61 orders, so the inputs carry the risk, not the arithmetic | Input trace to sources; exact rational-bound arithmetic | Trace each input to its source (the site-count formula and L_H; q; the two values of (xiii); the product structure of (viii); whether C_V counts both values or the current value only), then exact rational bounds by hand. Checking the arithmetic alone does not validate the inputs | 2–3 h | The correction's direction rests on the inputs. An input error, for example C_V not a full product, would change which reading the corpus adopts |
| 2 | V-SD1 | SD-1 Lemma C and Theorem S, with inherited N1 (unit 2) | Owner-directed (R2). #1216 Level B; enables #1216's next step (Theorem 4 with constant (12·max(m,2)+3)δ, node SD-1-C), which is not yet authorized. A #914 use is speculative | C (#1216) | About 1.5 pages and finite-dimensional. Moderate: a minimax exchange with a compactness limit, norm identities and constants | Human check; Lean (Lemma C core only, §5.3); external citation (SDP duality: Watrous 2009; Regula–Takagi–Gu 2021) covers the kind of duality, not the exact statement | Human non-model proof check, if the owner designates a checker (§4.4) | 1–1.5 checker-days | Raises confidence in the corpus's only dimension-free soundness result, whose error risk is non-trivial |
| 3 | V-NQ | BSM-1 Q-N1: Haar is the unique stationary law under non-degenerate additive noise, for prime q and every slice choice. Its q = 2 case covers O-ACC2 T4 for every d ≥ 1 and every ε ∈ (0,1), and LAW-LIFT Q4 | A3-law (#1059): the noise-selected comparison law; record formation if noise drives it | C (A3-law) | About 10 lines; a character recursion with Fourier uniqueness | External theorem (Taati 2021; Marcovici–Sablik–Taati 2019) with hypotheses checked; human check; Lean impractical (Fourier on infinite product groups) | Hypotheses checked against Taati 2021, plus a human check of the recursion step | 0.5 day | One check covers three records' versions of the same claim, and it enables A3-law's comparison step |
| 4 | V-S01 | (a) O-ACC2 S1⇐, S1⇒ and S0 as recorded, each under `Inv`. (b) Optionally, a new statement "S0 with the `Inv` quantifier removed", checked as new | (a) Record formation: the equilibrium baseline and control; A3-law: T3 (the A3 limits are invariant). (b) Record formation, only if its plan needs a recovery-implies-correlation premise outside `Inv` | C (a for A3-law; b if cited), P (a for record formation) | Half a page; elementary (Dynkin π-λ) | Human check; Lean feasible (Mathlib π-λ and independence) but of little marginal value | Human check. For (b), the check also confirms that S0's proof uses no invariance, and that VR-exact and VR-stat are defined for non-invariant, per-tick laws. Without (b), S0 as recorded cannot be used outside `Inv` | 1–2 h, (b) +1 h | Enables A3-law's T3 step and record formation's baseline; cheap |
| 5 | V-QN2 | BSM-1 Q-N2 (⇐) and H-IND (freshness fails no later than recurrence on finite carriers) | Record formation, if a fresh environment is the nonequilibrium driver; A3-law coordination | C (conditional) | Short; elementary | Human check | Human check | 2–3 h | Bounds how long a nonequilibrium driver can last on a finite carrier, which record formation would rely on |
| 6 | V-P2G | O-P2G D1, D2 (the H-ac obstruction to exact two-tick recovery; H-eq propagation) | Record formation, if it tests exact recovery under non-H-eq laws | C (conditional) | About 2 pages; measure theory (completed σ-algebras) | Human check | Human check | 1 day | Lets record formation treat H-ac as the boundary of the obstruction |
| 7 | V-KBER | BSM-1 K-BER: at (2,1,3), invariance of Bernoulli(p) needs (1−2p)⁷ = 1−2p, so p ∈ {0, 1/2, 1} | A3-law: the reason Bernoulli laws need Cesàro limits | P | Exact algebra, one line | Exact algebra | Re-derived in place by the A3-law unit as a control; no separate verification | 15 min | Folded into A3-law; a separate record adds nothing |
| 8 | V-QW | BSM-1 Q-W∞ (⇐, ⇒) | Record formation, only if it treats records as window events | P | Half a page | Human check | Human check, only if cited | 2 h | Included only if the #914 plan cites it |

**Ranking rationale.** V-E3A has the highest value per cost, but it belongs inside the E3-VOL unit
as that unit's first step (§6). It is not a standalone deliverable. Among standalone checks, V-SD1
is first because the owner directed it (R2). It is the corpus's only dimension-free soundness
result, it has a non-trivial error risk, and it is short enough to be checked completely. No
planned unit is recorded as consuming it (EVIDENCE §3), so its value is the confidence gain, not
enabling a scheduled step. V-S01 is cheaper but elementary, so verifying it gains less confidence.
It is scheduled before the step that consumes it.

## 3. Excluded statements (fail the inclusion test now)

| Statement(s) | Reason excluded | Re-entry condition |
| --- | --- | --- |
| h-bd-derive R-tri, L-obs, R-low, B-up, W0, R-b, firing condition | No next unit consumes them. E3-VOL concerns the cardinality-versus-entropy reading; Part 2 bears on finding 3 (ch07:46 / GR:144), a separate correction | An authorized correction of finding 3, or a unit citing the law-level obstruction. R-tri is then a good finite kernel candidate (an F₂ triangular rank argument) |
| h-bd-derive Part 1 labels, U*, N3 sufficiency | A corpus trace, not a theorem. The E3-VOL unit must redo its own §A.25 grep at current `main`, which supersedes a separate check (EVIDENCE §4 item 1) | None as a separate item |
| SUBSTATE-1 T2⇒SB, T3b, T6b (#1007) | No next unit consumes them | The #914 plan cites rooted-family realizability or P-divisibility |
| LINAFF-SEL S0, Q-R, RC, E-4 (#1049) | No next unit consumes them | #1049 resumes |
| O-KT D1–D6 (#914 row 6) | No next unit consumes them | Row 6 resumes |
| LAW-LIFT Q1–Q3, Q5; O-ACC2 T1, T2, G0–G5 | Context or controls only; T1 and Q4 are covered by V-NQ and V-S01 | A consuming plan cites one as a premise |
| BSM-1 Q-E, Q-T, Q-AG; K-ID, K-RS, K-AC | No next unit consumes them | The parts of #1059 beyond A3-law resume |
| SD-1 K5, the Remark on Theorem 4, SD-1 §5.1 | K5 is a confirmation and the Remark is explicitly not a verdict | The next #1216 unit uses the Remark (it is then re-checked there) |

## 4. First target: SD-1 Lemma C and Theorem S (V-SD1)

### 4.1 Exact statements to verify

The source is REPORT.md at `6bbdce88da384ea07d47f91694eb2c0206429a10`, sha256
`52510127f946e81e81acfed10a1f6d6e156c508059035396c6bd3c75566da93c`, identical on `main`.

**Setup paragraph (REPORT:44–49), verbatim.**

> Let Φ be a Hermiticity-preserving linear map on the N×N complex matrices, with Choi matrix
> J = (Φ ⊗ id)(|Ω⟩⟨Ω|), Ω = Σ_i |ii⟩, on output ⊗ reference. Define
>
> ν(Φ) := sup { tr((Φ ⊗ id)(ρ))_− : ρ a density on C^N ⊗ C^N },
>
> where tr(H)_− is the trace of the negative part of the Hermitian H.

**Lemma C (REPORT:51–53), verbatim.**

> **Lemma C [P-here].** For every ε > 0 there is a completely positive map Ψ on the N×N matrices
> such that Φ + Ψ is completely positive and ‖Ψ‖ = ‖Ψ†(I)‖_∞ ≤ ν(Φ) + ε. No constant depends on N.
> Conversely, every CP map Ψ with Φ + Ψ CP has ‖Ψ‖ ≥ ν(Φ).

**Theorem S (REPORT:103–110), verbatim.**

> **Theorem S [P-here].** Let m ≥ 1, n ≥ 1, N = d·n and 0 < δ ≤ 1/(6m+2). Let T be a theory on the
> inherited kinematics, `FiniteOperationalTheory` or in any class(η), that satisfies V_δ and I_δ for
> families with at most m outcomes on the levels {n, N·n}. Then every available family F at level n
> with at most m outcomes has a quantum instrument F̃ at level n with the same outcome set and
>
> ‖F − F̃‖ ≤ (12m + 3)·δ,
>
> in the family induced trace norm.

**In scope as dependencies, pinned.**

| Item | Source | Commit | sha256 |
| --- | --- | --- | --- |
| N1; Theorem 2 steps 5–6; Theorem 5 (T_dec) | unit 2 `REPORT-r3.md` §2, §3.1, §4.1 (lines 165–179) | `b10379335d8c36207f10cff476991a8daaa3210e` | `009e24b103b5ed19af12385435659ba73cfbc53ffda42971dff40a88f4a7e405` |
| Setting (carrier, levels, kinematics, `withSpectator`, relabellings); δ-forms V_δ, I_δ; the family norm | unit 2 `PLAN.md` §1, §3 | `d2fd361ebd2aff7f5d9ade027c55f3cf1f5c133d` | `3aaae51b1cc662a25df1f8281f375e6db8f179f321a753d1ca75030729d16539` |
| The η-model and class(η) | unit 3 `PLAN.md` §1–§2 | `92969d74ba364af5fecff1524ca9e4809e700dbf` | `9571ee23d7a04078da7c27c774ec29b9bb5216bd6e51f4ea4b95fe1153c4e94d` |
| Unit 3 results Theorem S leaves unchanged (C0b) | unit 3 `REPORT-r3.md` | `03eb0926bbf4554a5782ed59105b59e7d762fc42` | `9e493c57089b99a6b3cb67f54a81f30effff276f09e150794ba329313e6a7525` |
| T_s (D1) | unit 3 `PRESERVATION.md` §7, N4 (lines 177–197) | `main` `73341899` | `326fdffc6b728ca22509c29dd509bbd68cfc85de0519949d23187d545c27ac70` |
| The kinematics as SD-1 cites it | `papers/Main.md`:574 | `bfb66ac35435cb89bcb898167a103d3132d641a9` | — |
| [O] inputs | Choi correspondence, Jordan and polar decomposition, and Sion's theorem (Sion 1958, or Mathlib `Sion.exists_isSaddlePointOn`, with both sets compact) | — | — |

**Out of scope.** K5, the Remark on Theorem 4, SD-1-◇, SD-1-C and §5.1.

### 4.2 Route and why

The route is a **human, non-model, non-author proof check**, subject to §4.4. The Lean route is a
separate option, deferred and owner-gated (§5.3).

- The PRESERVATION table names "a retained independent non-model proof check" as closing evidence.
- The argument is about 1.5 pages, finite-dimensional and standard in technique.
- Lean for Theorem S would need infrastructure that Mathlib and OIBridge do not have: a trace norm,
  the family induced norm, the δ-forms and N1. That is weeks of work, disproportionate to the gain,
  so the plan offers no kernel route for Theorem S.

### 4.3 What counts as VERIFIED (human route)

Under §A.46 item 1 and the levels of §1, a verdict is VERIFIED only if every condition below holds.
Verdicts are given **separately for Lemma C, Theorem S and N1**. A slip confined to Theorem S's
constants does not void Lemma C.

1. **Checker.** A qualified checker designated under §4.4, who is not the author and not a model.
2. **Objects.** The exact objects of §4.1 are the ones checked.
3. **Step table.** Every step of Lemma C (1–6), of Theorem S (1–6) and of N1 is marked checked or
   failed, with a reason. The checker attends in particular to:
   - **Lemma C step 2:** the norm identity on all complex matrices.
   - **Lemma C step 3:** the substitution, valid for full-rank σ only.
   - **Lemma C step 4:** the extension to singular σ.
   - **Lemma C step 5:** Sion's hypotheses, the joint continuity of f, the closedness of the
     superlevel sets of g_T, and the decreasing limit g_T ↓ g.
   - **Lemma C step 6:** continuity of σ ↦ tr(J_σ)_− and the density argument.
   - **Theorem S step 1:** the anti-Hermitian bound, and the factor 2 for complex inputs.
   - **Theorem S step 2:**
     - the relabelling of carrier ⊗ R into level N·n;
     - that a spectator of size N covers every input (Schmidt rank);
     - that taking the Hermitian part does not increase the distance to the PSD cone;
     - whether V_δ is applied per branch or summed. The review notes the bound holds either way;
       the checker confirms.
   - **Theorem S step 3:** ε = δ.
   - **Theorem S steps 4–6:** the constants, and that δ ≤ 1/(6m+2) gives η₀ ≤ 1/2.
4. **External inputs.** Each [O] input is matched to a cited source statement, with its hypotheses
   listed.
5. **Controls.** The controls of §5.1–§5.2 are reproduced from their independent derivations before
   any verdict. A failed control voids the verdict.
6. **Record.** A new mutable record on `main` carries the status. It cites the preserved record,
   which is not edited (§A.46 item 4; §A.48 item 2; §A.42 items 1 and 8). It names the checker,
   the exact objects, the per-step table, the controls and the per-statement verdicts.

The verified level is "independent human verification" of a paper derivation. It is not a kernel
proof. VERIFIED does not cover what the statements leave conditional: whether OI supplies V_δ and
I_δ (O5) is untouched.

### 4.4 Owner question: who checks (open; default (c))

The plan does not name a checker. The owner chooses one option:
- **(a)** The owner, `amaybaum`, who is not the author, acts as checker.
- **(b)** A named external expert in quantum information or SDP duality, who consents to be named
  publicly (§A.42 item 4).
- **(c)** No qualified non-author, non-model checker is designated. **This is the default.** V-SD1
  cannot then reach VERIFIED. SD-1 keeps its model-reviewed standing, and every unit that consumes
  Lemma C or Theorem S names it as a condition. The plan offers no kernel route for Theorem S (§4.2),
  so pursuing the Lean option of §5.3 does not change this default for Theorem S. It could at most
  verify the Lemma C core it formalizes, subject to §5.4.

**Stop rule.** If no checker is designated within 14 days of the owner's acceptance of this plan, V-SD1's outcome
is recorded as NOT STARTED, and default (c) applies.

## 5. Controls, and the Lean option

### 5.1 Known-answer controls (derived independently of Lemma C; run first)

| ID | Control | Known answer and its independent derivation |
| --- | --- | --- |
| KA-1a | ν(θ) for the transpose θ on N×N, N ≥ 2 (J = SWAP) | ν(θ) = (N−1)/2. For a pure ψ with Schmidt coefficients p_i, the partial transpose of \|ψ⟩⟨ψ\| has negative-part trace Σ_{i<j} √(p_i p_j) (Vidal–Werner, Phys. Rev. A 65, 032314 (2002)). This is invariant under local unitaries, and it is maximized at p_i = 1/N, where it equals (N−1)/2. Mixed inputs give no more, by convexity of tr(·)_− |
| KA-1b | The correction cost for θ | Exactly (N−1)/2, with no duality used. **Upper:** the map with Choi matrix P_A (the antisymmetric projector) is CP, SWAP + P_A = P_S ≥ 0, and tr_out P_A = ((N−1)/2)·I. **Lower:** for any Z ≥ 0 with Z + SWAP ≥ 0, ‖tr_out Z‖_∞ ≥ tr Z / N ≥ tr(P_A Z)/N ≥ −tr(P_A SWAP)/N = tr P_A / N = (N−1)/2. At N = 2 the cost is 1/2. Agreement of KA-1a and KA-1b with both directions of Lemma C is then a known-answer check |
| KA-2 | Φ CP (for example the identity map) | ν = 0, and Ψ = 0 is admissible. In Theorem S, T = Q gives F̃ = F (K1) |
| KA-3 | T_s (unit 3 PRESERVATION §7, N4, lines 177–197; review-originated, partially verified) | The checker re-derives every fact used, from the pinned source: (i) dist_Q(T_s) = s, by the trace argument ‖(1+s)Φ − D‖_{1→1} ≥ \|tr((1+s)Φ(ρ) − D(ρ))\| = s, attained at D = Φ; (ii) T_s satisfies V_s and I exactly at levels {n, N·n}; (iii) T_s lies in class(η) for every η with η_r ≥ s(1+s) |
| KA-4 | T_dec (unit 2 REPORT-r3, Theorem 5, lines 165–179; partially verified) | The checker re-derives every fact used: (i) V holds exactly at levels n and N·n; (ii) θ_n is available at level n; (iii) dist_Q(θ_n) > 0; (iv) I_δ fails for δ < 1/2, at the spectator and relabelling Theorem S's step 2 uses (Theorem 5(iii) uses a two-dimensional spectator into level 2n; the checker confirms that the failure transfers) |

### 5.2 Deliberately false variants and the counterexample control

| ID | Kind | Statement | Must fail because |
| --- | --- | --- | --- |
| FV-1 | False variant, failing at a named step | Lemma C with ν taken over unextended inputs only (positivity instead of extended negativity) | The transpose is positive, so its unextended negativity is 0, but by KA-1b every CP correction costs at least (N−1)/2. The checker names step 1 as the step that needs extended inputs |
| FV-2 | False variant, failing at a named step | Theorem S with the hypothesis I_δ removed (V_δ alone) | T_dec (KA-4) meets V exactly and has θ_n at positive distance from the instruments. The checker names step 2 as the step that needs I_δ |
| CC-1 | Counterexample control (refuted by an instance, not at a proof step) | Theorem S with the constant (12m+3) replaced by any c < 1 | T_s (KA-3) satisfies the hypotheses and has dist_Q = s > c·s |

If the checker accepts FV-1 or FV-2, cannot name the failing step, or does not confirm CC-1 from
KA-3, the check is INCONCLUSIVE, whatever the verdict on the true statements. Optionally, and only
on the owner's decision, a copy with one seeded error (for example a Sion application to a
non-compact set) can be given blind and disclosed afterwards.

### 5.3 Lean option (deferred; separately owner-gated; Lemma C core only)

- **Target L-C-core.** Lemma C's convex duality, stated in reduced form without a trace norm:
  - For Hermitian J on (S×S), let ν := sup over densities σ and 0 ≤ P ≤ 1 of
    −Re tr(P (1 ⊗ √σ) J (1 ⊗ √σ)).
  - For every ε > 0 there is Z ≥ 0 with Z + J ≥ 0 and Re tr(Z (1 ⊗ σ)) ≤ ν + ε for every density σ.
  - Conversely, every Z ≥ 0 with Z + J ≥ 0 has sup_σ Re tr(Z (1 ⊗ σ)) ≥ ν.
- **Remaining paper links.** These stay on paper and must be named by the faithfulness review:
  - **Lemma C step 1:** the reduction ν(Φ) = sup_σ tr(J_σ)_−, which is where extended inputs enter
    and where FV-1 fails;
  - **Lemma C step 2:** ‖Ψ_Z‖ = ‖tr_out Z‖_∞ in the family induced trace norm;
  - all of Theorem S.
- **FV-1 formalized.** The unextended negativity is expressed through J as
  ν₀(J) := sup over densities ρ on C^N and 0 ≤ P ≤ 1 of −Re tr(P · tr_ref(J (1 ⊗ ρ^T))). The false
  variant states that for every Hermitian J and ε > 0 there is Z ≥ 0 with Z + J ≥ 0 and
  sup_σ Re tr(Z (1 ⊗ σ)) ≤ ν₀(J) + ε. Its negation is proved in the kernel at J = SWAP, N = 2,
  ε = 1/4, using ν₀ = 0 and the direct trace lower bound 1/2 of KA-1b.
- **Module.** `verification/lean-mathlib/OIBridge/ExtendedNegativityCorrection.lean` (proposed name),
  imported from `OIBridge.lean`.
- **Mathlib (v4.33.0) dependencies.**
  - `Mathlib/Topology/Sion.lean` (`Sion.exists_isSaddlePointOn`). It needs `f` real-valued on
    real modules, with both sets compact. The statement therefore uses Re tr, with complex matrices
    as an ℝ-module, and the faithfulness review notes this.
  - `Mathlib/Analysis/Matrix/Order.lean` (Loewner order).
  - `HermitianFunctionalCalculus` (√σ) and `Kronecker`.
- **OIBridge dependencies.** `choiMatrix` and `IsCompletelyPositive` (`CoherentExtension`), and
  `kraus_of_choi_factor`.
- **Costs.**
  - Finite-dimensional compactness of 𝒵_T and of the density set.
  - Semicontinuity and quasiconvexity of the bilinear f.
  - The decreasing-limit argument of step 5.
  - The missing matrix trace norm, which this formulation avoids.
  - Estimate: 2–4 weeks of writer effort and 10–30 CI runs.
- **Time bound.** 4 weeks or 30 CI runs, whichever comes first. A formalization that is incomplete or
  fails is recorded as INCONCLUSIVE, with the blocking lemma named. It is not evidence that the
  result is false.
- **CI placement.** `verify.yml` job `bridge` ("Mathlib bridge") builds the module, and the Release
  gate covers it. `#print axioms` reports go in the module, and the expected axioms are only
  `[propext, Classical.choice, Quot.sound]`. Nothing heavy runs locally (§A.40).
- **Registry (§A.35).** In the same commit, a new family for the module with status `kernel-only`,
  no manuscript anchor, and a note stating the target, the remaining paper links and the
  faithfulness verdict. No supersession entry is needed. If a manuscript later cites it, the family
  becomes `current` with an anchor, in that commit.
- **Tracking.** A guiding draft PR (§A.43). No dispatch, designation or merge without owner
  authorization.

### 5.4 Acceptance for any Lean route (owner safeguard; separate from the build)

A kernel proof is VERIFIED only if all three of the following pass. Otherwise it is not VERIFIED,
however the build succeeds. The faithfulness reviewer is designated under the same options as §4.4,
with the same default.

1. **Statement-faithfulness review.** A reviewer who is not the Lean author and not a model compares
   the formal statement with the report's, direction by direction:
   - existence and converse, separately (§A.34);
   - each hypothesis: Hermiticity, J, densities, the PSD order;
   - each quantifier and its order (∀ε ∃Z ∀σ);
   - each functional and its identification with the report's ν, cost and ‖·‖, including the
     Re-tr and ℝ-module encoding;
   - the carrier types, including empty or one-point carriers;
   - the remaining paper links of §5.3.

   Every difference is listed. The verdict is one of: faithful; faithful to a named weaker or
   different statement (then only that statement is VERIFIED); not faithful.
2. **Non-vacuity witnesses, kernel-checked in the module.**
   - Satisfiable hypotheses: the transpose J = SWAP at N = 2.
   - A non-trivial conclusion: there, both the cost and ν equal 1/2. The upper bound ν ≤ 1/2 at N = 2 is proved in the kernel independently of the converse theorem, from the pure-state negativity bound of KA-1a (Σ_{i<j}√(p_i p_j) ≤ 1/2 with convexity for mixed inputs), so FV-L2's negation is a mutation check and not an instance of the theorem.
3. **Kernel-proved negations of named false variants.** Each variant below is shown false by a
   kernel proof of its negation, so the theorem is not a tautology of the encoding. A variant that
   merely fails to compile is not evidence, and a variant that is true is not a mutation (the ε-free
   form of L-C-core is true, because the minimum is attained in finite dimension, so it is not
   used).
   - FV-1 formalized (§5.3).
   - FV-L2: there is Z ≥ 0 with Z + J ≥ 0 and sup_σ Re tr(Z (1 ⊗ σ)) ≤ ν − 1/4. It is refuted at
     J = SWAP, N = 2, by the direct trace lower bound.

## 6. Order relative to the other two units

Each premise is verified before the consuming unit reaches the step that consumes it. Until then
the unit may proceed with that premise carried as a named, unverified condition. Its result is not
established (§A.46 item 7). **No unit is blocked on V-SD1.**

1. **Now.** Planning only. The parallel plans name the premises they cite, and the triage is revised
   against those names: items they do not cite drop out.
2. **V-SD1.** Starts only on owner authorization and checker designation (§4.4). It runs
   independently of both units and gates neither. Until it is VERIFIED, any unit citing Lemma C or
   Theorem S, including #1216's next unit, carries it as a named condition.
3. **E3-VOL (#1245).** V-E3A (the input trace, then the arithmetic) is that unit's step 0, before any
   correction text is drafted. Its §A.25 grep at current `main` settles the site list (EVIDENCE §4
   item 1).
4. **Record formation (#914).** V-S01(a) runs before the baseline step. V-S01(b) runs only if a step
   cites S0 outside `Inv`. V-QN2 and V-P2G run before the steps citing them, and V-QW only if cited.
5. **A3-law (#1059, coordinated).** V-NQ runs before the step comparing A3 limits with the
   noise-selected law. V-S01(a) runs before T3's use. V-KBER is re-derived in place as a control.

The rank order (§2) breaks ties for checker time. A higher-tier item is not displaced without a
recorded owner reason (§A.47 item 2).

## 7. Outcomes (per statement)

- **VERIFIED.** Requires the level the route demands: independent human verification for the human
  route (§4.3), or a kernel proof together with a passed faithfulness review and kernel-checked
  witnesses for the Lean route (§5.4). A new mutable record on `main` cites the preserved record and
  carries the status of exactly the verified statements, their hypotheses and their level
  (§A.46 item 4). PRESERVATION.md is not edited (§A.48 item 2). The statements become eligible as
  premises on their proved scope (§A.46 item 7). Any manuscript use is a separate change under
  §A.25, with its own authorization.
- **ERROR-FOUND.** The error is corrected forward. A new mutable record lists the statement under
  §A.46 item 4's "known-invalid" category, with the failing step and its evidence. A refuted
  statement is never used as true in a premise (§A.46 item 7). Consumers on `main` that cite it (for
  example the Remark on Theorem 4) are identified for correction. If the defect is a gap rather than
  a counterexample, a scoped recovery attempt follows the theorem-recovery rule in the paper where
  the result belongs. Weaker established results are kept, for example Theorem 2's bound, linear in
  N. No preserved record is rewritten.
- **INCONCLUSIVE.** The record names the step that could not be confirmed, and why. The statement
  keeps its model-reviewed standing, and consumers carry it as a named condition. A control failure,
  an accepted false variant, or an incomplete or failed Lean formalization also gives INCONCLUSIVE.
  None of these is evidence that the result is false.
- **NOT STARTED.** No checker is designated (§4.4). Default (c) applies.

## 8. Stop condition

- **V-SD1, human route.** Stop when its per-statement outcomes are recorded, or when its budget of
  2 checker-days is exhausted, in which case the outcome is INCONCLUSIVE with the step named. If no
  checker is designated within 14 days of acceptance, the outcome is NOT STARTED (§4.4).
- **Later items.** They run only when their consuming step is reached and the owner authorizes them.
  No item outside §2's table is added without a recorded owner decision.
- **Whole plan.** Stop if both parallel plans are withdrawn, or if they cite none of the items and
  the owner directs no target.
- **Lean option.** Its own time bound: 4 weeks or 30 CI runs, after which the outcome is INCONCLUSIVE
  with the blocking lemma named.

## 9. Does not establish

- Any statement of any record. This plan checks and verifies nothing.
- That OI supplies V_δ or I_δ (O5), the diamond-norm form (SD-1-◇) or the coverage factor (SD-1-C).
- That any law is physical or selected. It says nothing about A3 (open), about records written or
  held, or about how E3-VOL resolves.
- That a human check raises a statement to a kernel level, or that a kernel proof verifies more than
  its faithfulness review accepts.
- That an inconclusive or failed check or formalization shows a result false.

**Nothing here strengthens any claim's status before its verification completes.** Every statement
in §2 keeps its current standing, "preserved paper proof with independent model review", until a
recorded outcome under §7 says otherwise, and then only for the exact statement and level recorded.

## 10. References to content not on `main`

The §A.42 item 8 trace for this plan and its evidence review is EVIDENCE.md §8. That includes owner
direction R2, quoted with author and time, with a GitHub record to be cited at landing.
