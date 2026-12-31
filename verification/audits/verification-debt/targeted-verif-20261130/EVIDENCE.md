# VERIF-R2: targeted mathematical verification — evidence review (rev2)

**Standing.** Planning record only. Writer: Claude. Pinned source: `main` =
`73341899b6b1d65c7ca9b60b763b18e5c9c93102`. Read-only source reading; no proof check, no Lean
work, no computation and no manuscript change was made. Nothing here changes the status of any
claim.

**Revision.** rev1. It answers the independent plan review of r0 at `92eebc6f` (verdict REVISE:
R1–R10 and nits 1–8). The item map supplied to the reviewer is provenance held off the repository. rev2 applies the nits of the re-review of rev1 (ACCEPT-WITH-NITS).

**Authorization.** Owner `amaybaum`, 2026-11-30, quoted verbatim: "Prepare bounded plans for the
E3-VOL correction, nonequilibrium record formation and targeted mathematical verification.
Coordinate A3-law with record formation. This authorizes planning only, not scientific execution or
manuscript changes." **Owner direction R2.** Owner `amaybaum`, 2026-11-30, in the coordinating
conversation, accepting reassessment revision 1. The text of R2 reached this writer through the
coordinating session as a summary, not verbatim. It is quoted here as received, "in substance":

> R2. Targeted, proportional verification. Not a general verification campaign: only the statements
> the next approved units would rely on, in proportion to their importance and intended use. Leading
> candidates: SD-1 Theorem S (short and finite-dimensional), O-ACC2 S1 if record formation proceeds,
> BSM-1 Q-N1/Q-N2 if A3-law proceeds. Cheapest step: name the premises of the next approved unit;
> obtain a non-model proof check of those, starting with SD-1 Theorem S. Kernel work runs in CI; a
> meaning review (KERNEL-VAC-1) accompanies any formalization.

The direction is not in the repository. A GitHub record of the owner's verbatim text will be cited
when this record lands (§A.42 items 7 and 8; §8 below). **Owner safeguard.** Owner `amaybaum`, 2026-11-30, coordinating conversation,
relayed in substance: "Verify only what materially improves scientific confidence or enables
further research. Kernel verification must establish that the formal statement captures the
intended mathematical claim, not merely that a formal proof succeeds." A GitHub record will be
cited at landing.

**Goal link (§A.47).** #1216 (Level B), #914 (record formation) and #1059 (A3-law coordination):
this review decides which model-reviewed statements the next units could consume as premises, and
what evidence each has. It does not anticipate any verification outcome.

***

## 1. Rules applied (AGENTS.md)

| Rule | Consequence for this plan |
| --- | --- |
| §A.46 item 1 | A claim counts as established only when it can be verified from `main` to the standard for its kind. A preserved paper proof with model review does not meet it. |
| §A.46 item 4 | Status changes for a preserved record go in a mutable record on `main` that cites it. The preserved record is not edited. |
| §A.46 item 7 | A new result may rely on an existing record only after that specific premise has been independently validated. Until then the result is conditional on that premise and is not established. |
| §A.46 item 8 | A model's acceptance is evidence of review, not independent mathematical verification. |
| Code Review Rules, "Keep verification layers distinct" | A human proof check, a kernel proof, exact arithmetic and model review are separate layers. None stands in for another. |
| §A.40 | Lean and Mathlib builds run in CI. Only cheap deterministic smoke checks run locally. |
| §A.35 | A new OIBridge module needs a registry family with a disposition in the same commit. A strengthening of an existing module needs a supersession entry and an anchor. |
| §A.42 items 1, 8 | A verification record names a commit on `main`, a recipe and an expected result. Every reference it makes to content off `main` is traced to the claim it supports. |
| §A.47 | Every plan carries a Goal link. Verifying a lower-tier item does not displace a higher-tier one without a recorded owner reason. |

## 2. What the round's records state (exact standing)

Every record below lands under §A.46 item 8. Each one's PRESERVATION.md "Verification status"
table gives the same standing for its new items: "Preserved paper proofs with independent model
review. Independent mathematical verification beyond model review is outstanding for
established-claim use." Each table also gives the same closing evidence: "A retained independent
non-model proof check, or a reviewed kernel formalization of the exact statements." No unit built
any Lean or relied on any computation.

| Record (directory under `verification/programmes/`) | Items named in this task | Issue | Report verdict (own words, abridged) |
| --- | --- | --- | --- |
| `oi-qm/approximation/soundness-dimension-20261130/` (SD-1) | Lemma C, Theorem S | #1216 | D1: "dist_Q(F) ≤ (12m+3)·δ for δ ≤ 1/(6m+2)", dimension-free, family induced trace norm. Conditional on N1 (unit 2) and Sion's theorem. |
| `oi-qm/reconstruction/o-acc2-914-20261130/` | S0, S1⇐, S1⇒ (also T4, G0–G5) | #914 | NO-SOURCED-RECORD, with A3 undecided. S1: for laws in `Inv`, the value channel is open (VR-stat) exactly when consecutive slices are dependent. |
| `oi-qm/reconstruction/born-sel-measure-1059-20261130/` (BSM-1) | Q-N1, Q-N2, Q-W∞ (also K-BER, H-IND) | #1059 | Label (ii) in every non-transitive setting: "no independently justified unique selection within the list". |
| `substratum/continuous-substates/substate1-20261130/` | T2⇒SB, T3b, T6b | #1007 | PERIODICITY-EXACT. |
| `substratum/a5-linear-affine-20261104/linaff-sel-20261130/` | S0, Q-R, RC, E-4 | #1049 | D4, outcome (d): representation-dependent. |
| `gravity/h-bd-derive-1245-20261130/` | R-tri, L-obs (also W0, R-b, R-low, B-up, Part 1) | #1245 | GAP for counting-measure H-BD, conditional on the E3 cardinality reading. W-FAILS(k′) in φ_sel at the GR cut. |
| `oi-qm/reconstruction/o-kt-914-20261130/` | D1–D6 | #914 row 6 | SEAM-ROUTE. D3/D3′ at d = 4 are kernel-checked (`TransSeparation`). |
| `oi-qm/reconstruction/law-lift-914-20261130/` | Q1–Q5 | #914 row 12 | The obstruction depends on the law (F-A) within scope; product Haar is the unique stationary law under the fixed noise. |
| `oi-qm/reconstruction/o-p2g-914-20261130/` | D1–D5 | #914 | AE-VERIFIED: under H-ac, no nontrivial exact two-tick recovery. |

**Inherited premise of Theorem S.** N1 (Kraus-sum inequality), from
`oi-qm/approximation/unit2/REPORT-r3.md` §2, is labelled [L] (standard) and has a one-line proof
there. Theorem S uses it in steps 3 and 5. Lemma C uses it in step 2, for the upper bound
‖Ψ‖ ≤ ‖Ψ†(I)‖_∞. The definitions of V_δ, I_δ and the family norm are in
`oi-qm/approximation/unit2/PLAN.md` §3. The unit-2 records give their standing as partially
verified: hand derivation, model-reviewed.

**Premise of the E3-VOL correction from an earlier round.** The E3-VOL marker is in
`gravity/h-bd-1245-20261125/REPORT-r5.md` §3 (pin `e2e2a623`, reachable from `main`): log|C_V| is
about 1e183, against A/4 ≈ 2.3e122, a ratio of about 1.6e61. Its support class is "Arithmetic;
corpus trace". It is model-reviewed, and no check is retained on `main`. With a margin of about 61
orders of magnitude, the arithmetic is not where the risk lies. The load-bearing inputs are
modelling premises:
- the site count (L_H/ε)³ ∼ 10^183, at Main:224 at r5's pin. It is Main:226 at `73341899`, which
  writes "the number of distinguishable positions is |C_V| ∼ (L_H/ε)³ ∼ 10^183";
- q ≥ 2 values per site variable, and two values per site (previous and current) under ledger
  (xiii) (Main posit ledger, §4.5, from Main:738 at `73341899`);
- C_V as a full product of local configuration spaces under ledger (viii) (same ledger).

r5's own item 3 records that Main:226 conflates the number of positions with |C_V|. Whether C_V
counts both values of (xiii) or the current value only is a question for the trace.

## 3. What the next units would plausibly consume

- **E3-VOL correction (#1245).** E3-VOL asks whether E3 counts states or measures entropy. The
  `h-bd-derive` report places every residual H-BD use in the E3-coupled clauses U* and records that
  "N3 is necessary but not sufficient". It rests that on r5's arithmetic. The load-bearing
  mathematical premise is therefore the r5 arithmetic, together with the identification of the
  cardinality-reading sites. Part 2's R-tri, L-obs, R-low and B-up bear on finding 3
  (ch07:46 / GR:144, the leading-order boundary-mode description), not on E3-VOL.
- **Nonequilibrium record formation (#914).** O-ACC2 S1 characterizes the value channel for
  invariant (equilibrium) laws. A nonequilibrium unit starts outside `Inv`. As recorded, S0 also
  carries the `Inv` quantifier ("∀ μ ∈ Inv: VR-exact(μ) ⇒ VR-stat(μ)", O-ACC2 REPORT:49, PLAN:65),
  so neither S0 nor S1 as recorded can be used outside `Inv`. S0's proof appears not to use
  invariance, and VR-exact and VR-stat are defined for any Borel law on pairs (O-ACC2 PLAN:24–25).
  But "S0 for every law" is a statement no record states. The unit would use S1 as its
  equilibrium baseline and control.
  It may also use O-P2G D1/D2 (no exact two-tick recovery under H-ac), and BSM-1 Q-N2/H-IND if it
  treats a fresh environment as the nonequilibrium driver. Q-W∞ is peripheral: it concerns
  conditioning on window events.
- **A3-law (#1059, coordinated with record formation).** A3 is the set of Cesàro limits of Bernoulli
  product laws (C-ENV D1, open). Three premises are likely: K-BER (Bernoulli laws are not invariant
  at (2,1,3) unless p ∈ {0, 1/2, 1}); Q-N1, which is the same argument as O-ACC2 T4 and LAW-LIFT Q4
  (Haar is the unique stationary law under non-degenerate additive noise); and O-ACC2 S1 (T3: the
  A3 verdict follows from slice dependence).
- **No next unit consumes** SUBSTATE-1, LINAFF-SEL, O-KT, the LAW-LIFT Q1–Q3/Q5 tables, the O-ACC2
  Gibbs probe, BSM-1 Q-E/Q-T/Q-AG, SD-1 K5 or the SD-1 Remark on Theorem 4. These statements
  cannot be consumed before their own issues resume.

- **SD-1 Lemma C and Theorem S.** No planned unit (E3-VOL, record formation, A3-law) is recorded
  as consuming them. A #914 use, if record formation were to state approximate record operations,
  is speculative. #1216's next step, which would use the new constant, is not authorized. SD-1 is
  in the plan as an owner-directed target (R2), for the confidence gain on the corpus's only
  dimension-free soundness result.

Whether a premise is actually consumed is fixed by the parallel plans, not by this review. The
triage in PLAN.md marks every consumption as conditional on the consuming plan citing the
statement as a premise rather than re-deriving it.

## 4. Observations for the consuming units (not findings, not verified)

1. The `h-bd-derive` report names the book site of U12g as `ch18:178` in its Verdicts section and as
   `ch18:170` in its "Findings" item 2. r5's E3-VOL marker lists Sub:92 among the cardinality-reading
   sites, and U* does not include it, since U* concerns H-BD-citing clauses. The E3-VOL unit's own
   §A.25 grep at current `main` should settle the site list. Line numbers in both records are pinned
   at `bfb66ac3`.
2. O-ACC2 S1⇐ uses invariance to pass from `X ⫫ Y` to `Y ⫫ Z`. For a non-invariant law that step
   is unavailable. As recorded, S0 also carries the `Inv` quantifier (O-ACC2 REPORT:49), so neither
   S0 nor S1 can be used outside `Inv`. S0 for every law would be a new statement to check. The A3
   Cesàro limits are φ- and translation-invariant, so S1 and T3 do apply to them.
3. SD-1's Lemma C, step 5, needs both minimax sets compact (𝒵_T and the densities). The Mathlib form
   of Sion's theorem (§5) also requires both compact. The hypotheses are compatible on their face;
   checking this is part of the verification, not a result here.

## 5. Kernel and Mathlib facts (read-only)

- **Toolchain pin.** `verification/lean-mathlib/lakefile.toml` requires Mathlib at `rev = "v4.33.0"`,
  and `lean-toolchain` is `leanprover/lean4:v4.33.0`. No `lake-manifest.json` is tracked.
- **Sion's theorem is in Mathlib at that tag.** A read-only, blobless, no-checkout clone of the
  public Mathlib repository at tag `v4.33.0` (Mathlib commit `db584cd6d46c92f209a44c0f1c829460d327499d`;
  external object, not in this repository) contains `Mathlib/Topology/Sion.lean` (Mathlib blob
  `c287bc2c4b8219238a2c95a247c92e2ba7750970`; authors Chambert-Loir and Dedecker; it follows
  Komiya 1988). Its `Sion.exists_isSaddlePointOn` assumes:
  - `X`, `Y` nonempty, convex and compact in real topological vector spaces;
  - `f : E → F → ℝ`, with `f(·, y)` lower semicontinuous and quasiconvex on `X`;
  - `f(x, ·)` upper semicontinuous and quasiconcave on `Y`;

  and concludes `∃ a ∈ X, ∃ b ∈ Y, IsSaddlePointOn X Y f a b`. The file's TODO says the
  bilinear von Neumann case is not spelled out separately.
- **Matrix order and functional calculus are present.** `Mathlib/Analysis/Matrix/Order.lean` has
  the Loewner order (`instStarOrderedRing`, scoped `MatrixOrder`) and `tracePositiveLinearMap`.
  `Mathlib/Analysis/Matrix/HermitianFunctionalCalculus.lean`, `Mathlib/Analysis/Matrix/PosDef.lean`
  and `Mathlib/LinearAlgebra/Matrix/Kronecker.lean` are present.
- **No trace norm was located.** A filename search of the tree, and a section-header search of
  `Analysis/Matrix/Normed.lean` and `Analysis/Normed/Lp/Matrix.lean`, found the elementwise sup,
  L∞ operator and Frobenius norms, but no trace (Schatten-1) norm and no induced trace norm. This is
  not an exhaustive content search. The absence is recorded as a cost.
- **OIBridge has the Choi and CP layer.** `choiMatrix`, `IsCompletelyPositive` and `IsCPTP` are in
  `OIBridge/CoherentExtension.lean` (line 255 onward). `kraus_of_choi_factor` is in
  `OIBridge/DimensionalCountermodel.lean` (line 443). The transpose separation is in
  `OIBridge/PartialTranspose.lean` (`ancTranspose_not_cp`). `FiniteOperationalTheory` is in
  `OIBridge/OperationalAssembly.lean` (line 594), and `IsFiniteEndomorphicKrausInstrument` is in
  `OIBridge/KrausSoundness.lean` (line 112). The exact conditions behind V_δ and I_δ are
  `CompositeOperationalValidity` and `InertSpectatorCompositionality`. The δ-forms, the family
  induced trace norm and N1 are not in the kernel.
- **CI.** `.github/workflows/verify.yml` job `bridge` ("Mathlib bridge") builds the default target
  with `lake exe cache get` and `lake --rehash build`, then runs the Release gate, which includes
  the census. A module imported from `OIBridge.lean` is built by this job without a workflow change.
  Axiom reports follow the repository's `#print axioms` pattern.
- **Census.** `tools/lean_manuscript_census.py` checks resolution, supersession, coverage (every
  OIBridge module is in exactly one family) and anchors. The registry has 127 families: 97
  `kernel-only`, 25 `current`, 3 `verification-only` and 2 `scope-consistent`.

## 6. The KERNEL-VAC-1 lesson (#1188)

The record is `oi-qm/reconstruction/round-kernel-vac-1/RESULT.md`. Its control
`readWriteSourced_fin2_impossible` proved that the original source predicate is empty for every
`Fin 2` `FiniteOperationalTheory`. Implications with that antecedent were therefore vacuously true,
although they compiled and passed CI. The repair supplied one witness
(`permTheory_fin2_monomialSource`) that satisfies the hypothesis, and withdrew the old antecedent as
evidence. For this plan, a kernel proof is evidence only together with two things:
- a direction-by-direction statement-faithfulness review against the report's statement;
- non-vacuity witnesses: an instance satisfying every hypothesis, and an instance on which the
  conclusion is not trivially true.

The owner's safeguard makes both an acceptance criterion.

## 7. What this review does not establish

- It establishes no statement of any record. It does not judge any proof correct or incorrect.
- It does not establish whether the parallel plans will cite any premise.
- It does not establish that a Mathlib trace norm is absent. It records only that none was located
  by the stated search.
- It changes no status, no manuscript, no Lean module, no registry entry and no Issue.

## 8. References to content not on `main` (§A.42 item 8)

This trace covers both EVIDENCE.md and PLAN.md. Each reference is classified by the claim it
accompanies.

| Reference | Claim it accompanies | Classification |
| --- | --- | --- |
| Owner planning authorization (`amaybaum`, 2026-11-30, coordinating conversation) | Authority to plan | Provenance of authority. Quoted above. A GitHub record will be cited at landing |
| Owner direction R2 (`amaybaum`, 2026-11-30, coordinating conversation, accepting reassessment revision 1) | The choice of V-SD1 as first target, and the proportionality rule | Support off `main`: a gap. Closed by quoting it with author and time (§A.42 item 7) and by citing a GitHub record of the verbatim text at landing. If no such record exists at landing, V-SD1's selection rests only on the confidence-gain rationale of PLAN §2 |
| Owner safeguard (`amaybaum`, 2026-11-30, coordinating conversation) | The inclusion test and the Lean acceptance criterion | Provenance of authority; the criteria are stated in full in PLAN §1 and §5.4. A GitHub record will be cited at landing |
| Issues #1216, #914, #1059, #1245 and the comments the preserved records cite | Goal link and planning context | Provenance. Scientific status is read from the records on `main` (§A.45 rule 1) |
| The parallel E3-VOL and record-formation/A3-law plans (not on `main`) | Which premises the next units consume | Support off `main`: a gap, closed by narrowing. Every consumption in PLAN §2 is stated as conditional on the consuming plan citing the statement, and the triage is revised against those plans once they land |
| Mathlib tag `v4.33.0`, commit `db584cd6d46c92f209a44c0f1c829460d327499d`, `Mathlib/Topology/Sion.lean` blob `c287bc2c4b8219238a2c95a247c92e2ba7750970` (external, public) | "Sion's theorem is in the pinned Mathlib", and the Lean cost estimate | External source. Fixed by `lakefile.toml` (`rev = "v4.33.0"`) on `main` and reproducible from the public tag. The plan review independently matched the blob id; the commit id was not independently checked |
| Literature: Sion (1958); Vidal–Werner, Phys. Rev. A 65, 032314 (2002); Taati (2021); Marcovici–Sablik–Taati (2019); Watrous (2009); Regula–Takagi–Gu (2021) | Routes, and the known answers of the controls | External sources, for attribution. The control answers PLAN §5.1 uses are derived in the plan itself; the checker re-derives them |
| Branch `research/targeted-verif-20261130`, and commit `92eebc6f` (r0) | Drafting history | Provenance |
| The independent plan review of r0 | The rev1 changes | Provenance of review; the item map is held off the repository |

Every repository commit this record cites as support (`bfb66ac3`, `e2e2a623`, `6bbdce88`,
`d2fd361e`, `b1037933`, `92969d74`, `03eb0926`, `9a5b82ce`, `c9c7b080`) is reachable from `main` at
`73341899`.
