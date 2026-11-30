# VERIF-R2: targeted, proportional mathematical verification — plan

**Standing.** Planning record only, under the owner's planning authorization of 2026-11-30 (quoted in
EVIDENCE.md). It authorizes no proof check, no Lean work, no computation, no manuscript change and
no registry or Issue change. Each step below needs its own recorded owner authorization and a
designated writer or checker (§A.45 rule 3). Pinned source: `main` = `73341899`. Writer: Claude.
Unreviewed.

## 0. Goal link (§A.47)

- **#1216 (Level B).** The plan decides whether SD-1's Theorem S and its Lemma C, the only
  dimension-free soundness result under V ∧ I, reach the standard of §A.46 item 1 for the exact
  statements recorded.
- **#914 (record formation).** It decides which model-reviewed statements the record-formation unit
  may consume as validated premises, and verifies each before the step that consumes it.
- **#1059 (A3-law, coordinated with #914).** It does the same for the A3-law premises.

The link names what the work decides, not its expected outcome, and it is not revised once results
are in. Under §A.46 item 7, a premise used before its verification completes is carried as a named
condition, and the consuming result is not established.

## 1. Principles

1. **Proportionality.** Only statements that a next approved unit would plausibly consume are
   verified, in order of value per cost. This is not a verification campaign.
2. **Inclusion test (owner safeguard).** Each item states how verifying it materially improves
   confidence or enables a named next step. An item that does neither is dropped (§3).
3. **Layers stay distinct.** The layers are a human proof check, a kernel proof, exact arithmetic or
   exhaustive finite computation, and the citation of an external theorem with its hypotheses
   checked. Model review counts as none of them (§A.46 item 8). Each outcome is recorded in its own
   layer.
4. **Faithfulness before kernel credit.** A kernel proof is VERIFIED only if it passes a separate
   statement-faithfulness review and has non-vacuity witnesses (§5.4). A successful build alone
   verifies nothing.

## 2. Premise triage (ranked by value per cost)

Importance: **C** = central to a consuming step; **P** = peripheral, used as a control or for
context. Cost is checker effort. CI-run counts apply only to Lean. Every consumption is conditional
on the consuming plan citing the statement as a premise rather than re-deriving it in place.

| Rank | ID | Statement (record) | Intended use (consumer) | Imp. | Size, difficulty | Routes available | Chosen route | Est. cost | Inclusion test |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | V-E3A | E3-VOL arithmetic: log\|C_V\| ≈ 1e183 (≈ 3.6e183 at q = 2, ε = l_p) against A/4 ≈ 2.3e122 (r5 §3) | The load-bearing premise of the E3-VOL correction (#1245): the cardinality reading of E3 is contradicted by C_V alone | C | A few lines; inputs are R_H, ε, Main:224's (L_H/ε)³ and the alphabet. The margin is about 61 orders of magnitude | Exact rational-bound arithmetic by hand; an exact integer check | Exact rational bounds by hand, inside the E3-VOL unit as its step 0; a deterministic script only if that unit is authorized to compute | 1–2 h | The correction's direction rests on it; an error in the inputs would change which reading the corpus adopts |
| 2 | V-SD1 | SD-1 Lemma C and Theorem S, with inherited N1 (unit 2) | #1216 Level B; enables #1216's next step (Theorem 4 with constant (12·max(m,2)+3)δ, node SD-1-C); conditionally, #914 if record formation states approximate record operations | C | About 1.5 pages and finite-dimensional. Moderate difficulty: a minimax exchange with a compactness limit, norm identities and constants | Human check; Lean (Lemma C core only, §5.3); external citation (SDP duality, Watrous 2009; Regula–Takagi–Gu 2021) covers the kind of duality, not the exact statement | Human non-model proof check | 1–1.5 checker-days | It is the only dimension-free soundness bound in the corpus; its error risk is non-trivial; it enables a named #1216 step |
| 3 | V-NQ | BSM-1 Q-N1 (= O-ACC2 T4 at q = 2 = LAW-LIFT Q4): Haar is the unique stationary law under non-degenerate additive noise, for prime q and every slice choice | A3-law (#1059): the noise-selected comparison law; record formation if noise drives it | C (A3-law) | About 10 lines; character recursion with Fourier uniqueness | External theorem (Taati 2021; Marcovici–Sablik–Taati 2019) with hypotheses checked; human check; Lean impractical (Fourier on infinite product groups) | Hypotheses checked against Taati 2021, plus a human check of the recursion step | 0.5 day | One check covers three records' versions of the same claim; it enables A3-law's comparison step |
| 4 | V-S01 | O-ACC2 S0, S1⇐, S1⇒ | Record formation (#914): S0 as a premise (it needs no invariance); S1 as the equilibrium baseline and control. A3-law: T3 maps the A3 outcome to a channel verdict | C (S0), P (S1) | Half a page; elementary (Dynkin π-λ) | Human check; Lean feasible (Mathlib π-λ and independence) but of little marginal value | Human check | 1–2 h | It enables record formation's first step, which separates equilibrium from nonequilibrium; cheap |
| 5 | V-QN2 | BSM-1 Q-N2 (⇐) and H-IND (freshness fails no later than recurrence on finite carriers) | Record formation, if a fresh environment is the nonequilibrium driver; A3-law coordination | C (conditional) | Short; elementary | Human check | Human check | 2–3 h | It bounds how long a nonequilibrium driver can last on a finite carrier, which the record-formation unit would rely on |
| 6 | V-P2G | O-P2G D1, D2 (H-ac obstruction to exact two-tick recovery; H-eq propagation) | Record formation, if it tests exact recovery under non-H-eq laws | C (conditional) | About 2 pages; measure theory (completed σ-algebras) | Human check | Human check | 1 day | It enables record formation to treat H-ac as the boundary of the obstruction |
| 7 | V-KBER | BSM-1 K-BER: at (2,1,3), invariance of Bernoulli(p) needs (1−2p)⁷ = 1−2p, so p ∈ {0, 1/2, 1} | A3-law: the reason Bernoulli laws need Cesàro limits | P | Exact algebra, one line | Exact algebra | Re-derived in place by the A3-law unit as a control; no separate verification | 15 min | Folded into A3-law; a separate record adds nothing |
| 8 | V-QW | BSM-1 Q-W∞ (⇐, ⇒) | Record formation, only if it treats records as window events | P | Half a page | Human check | Human check, only if cited | 2 h | Included only if the #914 plan cites it |

**Ranking rationale.** V-E3A has the highest value per cost, but it belongs inside the E3-VOL unit
as that unit's first step (§6). It is not a standalone deliverable. Among standalone checks, V-SD1
ranks first. It is central to #1216, the one item in the Goal link whose result needs a non-trivial
argument. It is the most likely of these to contain an error that matters, and it is short enough
to be checked completely. V-S01 is cheaper but elementary, so verifying it gains less confidence.
It is scheduled before the record-formation step that consumes it.

## 3. Excluded statements (fail the inclusion test now)

| Statement(s) | Reason excluded | Re-entry condition |
| --- | --- | --- |
| h-bd-derive R-tri, L-obs, R-low, B-up, W0, R-b, firing condition | No next unit consumes them. E3-VOL concerns the cardinality-versus-entropy reading; Part 2 bears on finding 3 (ch07:46 / GR:144), a separate correction | An authorized correction of finding 3, or a unit citing the law-level obstruction. R-tri is then a good finite kernel candidate (an F₂ triangular rank argument) |
| h-bd-derive Part 1 labels, U*, N3 sufficiency | A corpus trace, not a theorem. The E3-VOL unit must redo its own §A.25 grep at current `main`, which supersedes a separate check (EVIDENCE §4 item 1) | None as a separate item |
| SUBSTATE-1 T2⇒SB, T3b, T6b (#1007) | No next unit consumes them | The #914 plan cites rooted-family realizability or P-divisibility |
| LINAFF-SEL S0, Q-R, RC, E-4 (#1049) | No next unit consumes them | #1049 resumes |
| O-KT D1–D6 (#914 row 6) | No next unit consumes them | Row 6 resumes |
| LAW-LIFT Q1–Q3, Q5; O-ACC2 T1, T2, G0–G5 | Context or controls only; T1 and Q4 are covered by V-NQ and V-S01 | A consuming plan cites one as a premise |
| BSM-1 Q-E, Q-T, Q-AG; K-ID, K-RS, K-AC | No next unit consumes them | #1059 parts beyond A3-law resume |
| SD-1 K5, the Remark on Theorem 4, SD-1 §5.1 | K5 is a confirmation and the Remark is explicitly not a verdict | The next #1216 unit uses the Remark (it is then re-checked there) |

## 4. First target: SD-1 Lemma C and Theorem S (V-SD1)

### 4.1 Exact statements to verify (the report's words, REPORT.md at `6bbdce88`, sha256 `52510127…a93c`)

**Lemma C [P-here].** "Let Φ be a Hermiticity-preserving linear map on the N×N complex matrices,
with Choi matrix J = (Φ ⊗ id)(|Ω⟩⟨Ω|), Ω = Σ_i |ii⟩, on output ⊗ reference. Define
ν(Φ) := sup { tr((Φ ⊗ id)(ρ))_− : ρ a density on C^N ⊗ C^N } [...] For every ε > 0 there is a
completely positive map Ψ on the N×N matrices such that Φ + Ψ is completely positive and
‖Ψ‖ = ‖Ψ†(I)‖_∞ ≤ ν(Φ) + ε. No constant depends on N. Conversely, every CP map Ψ with Φ + Ψ CP
has ‖Ψ‖ ≥ ν(Φ)."

**Theorem S [P-here].** "Let m ≥ 1, n ≥ 1, N = d·n and 0 < δ ≤ 1/(6m+2). Let T be a theory on the
inherited kinematics, `FiniteOperationalTheory` or in any class(η), that satisfies V_δ and I_δ for
families with at most m outcomes on the levels {n, N·n}. Then every available family F at level n
with at most m outcomes has a quantum instrument F̃ at level n with the same outcome set and
‖F − F̃‖ ≤ (12m + 3)·δ, in the family induced trace norm."

**In scope as dependencies.** The scope covers:
- N1 (unit 2, REPORT-r3 §2), as used in Lemma C step 2 and Theorem S steps 3 and 5;
- the definitions of V_δ, I_δ and the family norm (unit 2 PLAN.md §3);
- the [O] inputs: Choi correspondence, Jordan and polar decomposition, and Sion's theorem, each
  checked against a source, with hypotheses matched.

**Out of scope.** K5, the Remark on Theorem 4, SD-1-◇, SD-1-C and §5.1.

### 4.2 Route and why

The route is a **human, non-model, non-author proof check**. The Lean route is a separate option,
deferred and owner-gated (§5.3).

- The PRESERVATION table names "a retained independent non-model proof check" as closing evidence.
- The argument is about 1.5 pages, finite-dimensional and standard in technique. A competent
  checker can complete it in 1–1.5 days.
- Lean for Theorem S would need infrastructure Mathlib and OIBridge do not have: a trace norm, the
  family induced norm, the δ-forms and N1. That is weeks of work, so the cost is disproportionate
  to the gain.

### 4.3 What counts as VERIFIED (human route)

Under §A.46 item 1 and the layer rules, VERIFIED requires all of the following:

1. **Who checks.** The checker is a named person who is not the author and not a model, and the
   owner designates them before the check starts.
2. **What is checked.** The check is against the exact blobs: REPORT.md at `6bbdce88` and unit 2's
   REPORT-r3 and PLAN at their commits on `main`.
3. **How.** Every step of Lemma C (1–6) and Theorem S (1–6), and N1, is marked checked or
   failed, with a written reason for each. The checker attends in particular to:
   - Lemma C:
     - step 2: the norm identity on all complex matrices;
     - step 3: the substitution, valid for full-rank σ only;
     - step 4: the extension to singular σ;
     - step 5: Sion's hypotheses, the joint continuity of f, the closedness of the superlevel sets
       of g_T, and the decreasing limit g_T ↓ g;
     - step 6: continuity of σ ↦ tr(J_σ)_− and the density argument.
   - Theorem S:
     - step 1: the anti-Hermitian bound and the factor 2 for complex inputs;
     - step 2: that a spectator of size N covers every input (Schmidt rank), and that taking the
       Hermitian part does not increase the distance to the PSD cone;
     - step 3: ε = δ;
     - steps 4–6: the constants, and that δ ≤ 1/(6m+2) gives η₀ ≤ 1/2.
4. **External inputs.** Each [O] input is matched to a cited source statement, with its hypotheses
   listed. For Sion, either Sion (1958) or Mathlib's `Sion.exists_isSaddlePointOn` (both sets
   compact) is acceptable.
5. **Controls.** The controls of §5 are reproduced with their known answers before the verdict.
6. **Record.** The record lands on `main` as a mutable record citing the preserved record
   (§A.46 item 4; §A.42 items 1 and 8). It contains the checker's identity, the exact objects
   checked, a per-step table, the controls and the verdict.

The verified layer is "mathematical derivation on paper, independently checked". It is not a kernel
proof. VERIFIED does not cover what the statements leave conditional: the supply of V_δ and I_δ by
OI (O5) is untouched.

## 5. Controls, and the Lean option

### 5.1 Known-answer controls for the check itself (run first; a failed control voids the verdict)

| ID | Control | Known answer |
| --- | --- | --- |
| KA-1 | The transpose θ on N×N, J = SWAP. The checker computes ν(θ) and the correction with Choi matrix P_A | Cost (N−1)/2. SWAP + P_A is the symmetric projector (PSD). At N = 2 the cost is 1/2. With Lemma C's converse, ν(θ) = (N−1)/2 |
| KA-2 | Φ CP (e.g. the identity map) | ν = 0 and Ψ = 0 is admissible. In Theorem S, T = Q gives F̃ = F (K1) |
| KA-3 | The theory T_s (K2): I exact, V with δ = s | dist_Q = s, so a constant c_m < 1 must fail |

### 5.2 Deliberately false variants (each must fail at a step the checker names)

| ID | False variant | Why it must fail |
| --- | --- | --- |
| FV-1 | Lemma C with ν taken over unextended inputs only (positivity instead of extended negativity) | The transpose is positive (unextended negativity 0), but every CP correction costs at least (N−1)/2. Step 1 is where extension is needed |
| FV-2 | Theorem S with the hypothesis I_δ removed (V_δ alone) | T_dec (K3) is valid and has θ_n available at positive distance from the instruments. Step 2 needs I_δ |
| FV-3 | Theorem S with the constant (12m+3) replaced by any c < 1 | KA-3 |

If the checker accepts a false variant, or cannot locate its failing step, the check is
INCONCLUSIVE, whatever the verdict on the true statement. Optionally, and only on the owner's
decision, a copy with one seeded error (for example a Sion application to a non-compact set) can be
given blind and disclosed afterwards, to test the check itself.

### 5.3 Lean option (deferred; separately owner-gated; Lemma C core only)

- **Target L-C-core.** Lemma C's convex duality, stated without a trace norm:
  - For Hermitian J on (S×S) and ν := sup over densities σ and 0 ≤ P ≤ 1 of
    −tr(P (1 ⊗ √σ) J (1 ⊗ √σ)), and for every ε > 0, there is Z ≥ 0 with Z + J ≥ 0 and
    tr(Z (1 ⊗ σ)) ≤ ν + ε for every density σ.
  - Conversely, every Z ≥ 0 with Z + J ≥ 0 has sup_σ tr(Z (1 ⊗ σ)) ≥ ν.
- **The remaining paper link.** Lemma C step 2 (‖Ψ_Z‖ = ‖tr_out Z‖_∞ in the family induced trace
  norm) and all of Theorem S stay on the paper layer. The faithfulness review must state this
  difference.
- **Module.** `verification/lean-mathlib/OIBridge/ExtendedNegativityCorrection.lean` (proposed name),
  imported from `OIBridge.lean`.
- **Mathlib (v4.33.0) dependencies.**
  - `Mathlib/Topology/Sion.lean` (`Sion.exists_isSaddlePointOn`; both sets must be compact, which
    matches 𝒵_T and the densities). Sion is present, so it is not a cost.
  - `Mathlib/Analysis/Matrix/Order.lean` (Loewner order).
  - `HermitianFunctionalCalculus` (√σ) and `Kronecker`.
- **OIBridge dependencies.** `choiMatrix` and `IsCompletelyPositive` (`CoherentExtension`), and
  `kraus_of_choi_factor`.
- **Costs.**
  - Finite-dimensional compactness of 𝒵_T and of the density set.
  - Semicontinuity and quasiconvexity of a bilinear f on these sets.
  - The decreasing-limit argument of step 5.
  - The absence of a matrix trace norm, which this formulation avoids.
  - Estimate: 2–4 weeks of writer effort and 10–30 CI runs.
- **CI placement.** The `verify.yml` job `bridge` ("Mathlib bridge") builds the module, and the
  Release gate covers it. `#print axioms` reports go in the module, and the check expects only
  `[propext, Classical.choice, Quot.sound]`. Nothing heavy runs locally (§A.40).
- **Registry (§A.35).** In the same commit, add a new family for the module with status
  `kernel-only` and no manuscript anchor. Its note states the target, the remaining paper link and
  the faithfulness verdict. No supersession entry is needed (new module). If a manuscript later
  cites it, the family becomes `current` with an anchor, in that commit.
- **Work tracking.** A guiding draft PR (§A.43). No dispatch, designation or merge without owner
  authorization.

### 5.4 Acceptance for any Lean route (owner safeguard; separate from the build)

A kernel proof is VERIFIED only if both of the following pass. Otherwise it is not VERIFIED, however
the build succeeds.

1. **Statement-faithfulness review.** A reviewer who is neither the Lean author nor a model compares
   the formal statement with the report's statement, direction by direction:
   - the existence direction and the converse direction, separately (§A.34);
   - each hypothesis: Hermiticity, J as defined, density, the PSD order;
   - each quantifier, including its order (∀ε ∃Z ∀σ, against any weaker order);
   - each norm or functional, and its identification with the report's ν, cost and ‖·‖;
   - the carrier types, including the empty or one-point carrier.

   Every difference is listed. The verdict is one of: faithful; faithful to a named weaker or
   different statement (then only that statement is VERIFIED); not faithful.
2. **Non-vacuity witnesses.** These are kernel-checked in the same module:
   - **Satisfiable hypotheses:** an instance meeting every hypothesis (for example the transpose
     J = SWAP at N = 2).
   - **A non-trivial conclusion:** an instance where the bound is attained or strictly positive
     (the transpose has cost and ν equal to 1/2 at N = 2).
   - **Mutation:** the false variant FV-1, formalized, is refuted in the kernel for the transpose
     (negation proved), so the theorem is not a tautology of the encoding.
3. **Mutation of the statement.** Weakening a hypothesis or strengthening the conclusion (for
   example dropping ε, or using ν over unextended inputs) must not compile. This is checked in CI
   on a disposable branch, as design evidence and not as an attestation.

## 6. Order relative to the other two units

Each premise is verified before the consuming unit reaches the step that consumes it. Until then
the unit may proceed only with that premise carried as a named, unverified condition. Its result is
not established (§A.46 item 7).

1. **Now.** Planning only (this record and the two parallel plans). The parallel plans name the
   premises they cite. This triage is then revised against those names: items they do not cite drop
   out.
2. **V-SD1.** Starts on owner authorization and checker designation. It is independent of both
   units and may run in parallel with them. It completes before any unit, including #914 record
   formation, cites Theorem S or Lemma C as established, and before #1216's next unit uses the new
   soundness constant.
3. **E3-VOL (#1245).** V-E3A is that unit's step 0, before any correction text is drafted. Its §A.25
   grep at current `main` settles the site list (EVIDENCE §4 item 1).
4. **Record formation (#914).** V-S01 before the step that separates equilibrium from
   nonequilibrium laws. V-QN2 and V-P2G before any step citing them. V-QW only if cited.
5. **A3-law (#1059, coordinated).** V-NQ before the step comparing A3 limits with the
   noise-selected law. V-KBER is re-derived in place as a control.

The rank order (§2) breaks ties for checker time. A higher-tier item is not displaced without a
recorded owner reason (§A.47 item 2).

## 7. Outcomes

- **VERIFIED.** A mutable record on `main` cites the preserved record and updates its status table
  for exactly the verified statements, their hypotheses and their layer (§A.46 item 4). The
  preserved record is not edited (§A.48 item 2). The statements become eligible as premises on their
  proved scope (§A.46 item 7). Any manuscript use is a separate change under §A.25, needing its own
  authorization.
- **ERROR-FOUND.** The error is corrected forward in a mutable record that names the failing step and
  its evidence. A refuted statement is never used as true in a premise (§A.46 item 7). Consumers on
  `main` that cite it (for example the Remark on Theorem 4) are identified for correction. If the
  defect is a gap rather than a counterexample, a scoped recovery attempt follows the
  theorem-recovery rule in the paper where the result belongs. Weaker established results are kept,
  for example Theorem 2's bound, linear in N. No preserved record is rewritten.
- **INCONCLUSIVE.** The record names the step that could not be confirmed, and why. The statement
  keeps its model-reviewed standing, and consumers carry it as a named condition. A control failure
  or a false variant the checker accepts also gives INCONCLUSIVE.

## 8. Stop condition

- Stop when V-SD1's outcome is recorded, or when its budget (2 checker-days for the human route) is
  exhausted. On exhaustion the outcome is INCONCLUSIVE, with the step named.
- Later items run only when their consuming step is reached and the owner authorizes them. No item
  outside §2's table is added without a recorded owner decision.
- Stop the whole plan if both parallel plans are withdrawn or cite none of the items.
- The Lean option has its own stop: 30 CI runs or 4 weeks, at which point it is INCONCLUSIVE with
  the blocking lemma named.

## 9. Does not establish

- Any statement of any record. This plan checks nothing and verifies nothing.
- That OI supplies V_δ or I_δ (O5), the diamond-norm form (SD-1-◇) or the coverage factor (SD-1-C).
- That any law is physical or selected, or anything about A3 (open), records written or held, or
  E3-VOL's resolution.
- That a human check, if completed, raises a statement to a kernel layer, or that a kernel proof
  verifies more than its faithfulness review accepts.

**Nothing here strengthens any claim's status before its verification completes.** Every statement
in §2 keeps its current standing, "preserved paper proof with independent model review", until a
recorded outcome under §7 says otherwise, and then only for the exact statement and layer recorded.
