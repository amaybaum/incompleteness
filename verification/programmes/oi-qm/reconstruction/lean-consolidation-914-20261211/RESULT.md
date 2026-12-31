# LEAN-CONSOLIDATION (#914): result

**Standing.** This executes the formalization plan `PLAN.md` for its four approved targets, L1–L4,
with the statements of `STATEMENTS.md` (revision 1). It is on a research branch from `main` at
`8374dd4e38a32505fbacd774bb4f85d780f655c2`, not merged.
- Method: kernel proofs in Lean 4 with Mathlib. Model-written.
- Statement review: revision 0 had one independent non-author review (REVISE AND RE-REVIEW for L4,
  ACCEPT WITH REQUIRED CHANGES for L1–L3). Revision 1 applied every required change.
- L4 statement re-review and result review: a second independent non-author reviewer, at commit
  `ae7449e6c10d52bb7b5f958468c107f63ca2edbd`, returned ACCEPT WITH REQUIRED CHANGES for both, per
  target ACCEPT for L3 and ACCEPT WITH REQUIRED CHANGES for L1, L2 and L4. No statement was found
  false or vacuous. The reviewer rebuilt all six files and found the outputs byte-identical.
- The required changes are applied in this revision (§4). Their application was checked against
  the diff by the same reviewer (`reviews/REVIEW-RESULT-r1-check.md`).
- Scope of this record: nothing here is established (§A.46 items 1 and 7). No premise is adopted,
  and no manuscript, posit-ledger entry, registry, census, CI workflow, `OIBridge` module or record
  outside this directory is changed.

No premise is adopted and none is changed. Physical measurement sourcing remains NOT PASSED. A
kernel theorem certifies the stated mathematical implication only, not the physical validity of
its hypotheses (§A.47 item 5). No weighting over positions, times or events is derived, and
per-event weighting is not derived (owner ruling). Certification changes no source's review
status or scientific classification.

**Authorization.** Owner instruction (`amaybaum`, coordinating session, 2026-12-11), quoted:
- "I approve obtaining one independent review of the formalization plan and executing the accepted
  scope on a new research branch with a draft PR, without merging."
- "Formalizing Theorem G is verification of an existing consequential result, not reopening the
  concluded additive research mechanism. Do not initiate further additive model searches or extend
  its scientific scope."
- "If formalization exposes a mathematical gap, report it explicitly. Do not silently strengthen
  the hypotheses, weaken the conclusion or change the scientific classification."
- "No new CI infrastructure, shared-module changes, census changes, manuscript edits, merges or
  physical premise adoption are authorized."

**Goal link (§A.47).** #914, quantum reconstruction, the highest scientific priority. The unit
decides whether four results that the reconstruction programme cites hold as kernel theorems under
their stated hypotheses, and states those hypotheses. It verifies existing results; it does not
extend any of them.

**References off `main` (§A.42 item 8).** The source texts are #914 comments 7630079255
(OBS-SAMPLE), 7621876442 (RC-REC), 7628750296 (ASSESS-REC r3) and 7600653718 (Theorem G). Every
imported Lean module is on `main` (Recipe). Classified per claim:
- the kernel theorems and their stated scope: provenance; no proof uses the comments' content;
- Findings 1, 4 and 5, the P column of §1, and the Source paragraphs and source attributions of
  `STATEMENTS.md`: these compare the Lean or its scope with the sources, so each uses the source
  passages it names. Those passages are in `sources/`, copied byte for byte with their SHA-256 and
  the full comments' digests (`sources/SOURCES.md`). On landing, this is support on `main`; no such
  comparison uses a part of these comments that is not excerpted there.
- The not-formalized lists name parts of the sources (Proposition B, A4–A8, Part B, Part C) by
  identifier only, to mark them as outside the record's claims: provenance.
- `PLAN.md`'s inventory cites #914 comments 7596688569, 7600653718 and 7617459502. It is the
  planning inventory as drafted, and no claim of `RESULT.md` or `STATEMENTS.md` rests on it:
  provenance.

**Preservation (§A.46 item 8).** The record holds a substantive, nonredundant result: kernel proofs
of four results the reconstruction programme cites, with their stated hypotheses. Its scope and
evidence limits are stated in `STATEMENTS.md` and below. It has had independent non-author review
(`reviews/`). The reviews are evidence of review, not independent mathematical verification
(§A.46 item 8); the mathematical verification is the kernel check. Its accountable Issue is #914.
- Verification status: kernel-checked by a recorded local build with recipe and pins; CI does not
  compile these files. Remediation: none is open for the stated statements; once the record has
  landed, anyone can re-establish them from `main` by the Recipe.
- The items listed as not formalized are outside the record's claims; they are not verification
  gaps of it.
- Merging needs a separate recorded owner decision (§A.45 rule 7, §A.50 item 1).

## Files

| Path | Content |
|-|-|
| `PLAN.md` | the inventory and formalization plan, as drafted; the independent review was of its intended statements (`reviews/`). Its intended statements and content lines are superseded by `STATEMENTS.md`; its L1 content line ("obeys every conservation and concentration bound … creates no departure") overstates what is formalized |
| `STATEMENTS.md` | the theorem statements and physical scope, revision 2 |
| `reviews/STATEMENTS-r0.md`, `reviews/REVIEW-STATEMENTS-r0.md` | revision 0 and its independent statement review (one redaction, and its third-level headings prefixed with their target so that none repeats; both stated in the file) |
| `reviews/REVIEW-RESULT-r1.md` | the L4 statement re-review and the result review of revision 1 (a record note added after its first line) |
| `reviews/REVIEW-RESULT-r1-check.md` | the same reviewer's check that the required changes are applied |
| `sources/SOURCES.md`, `sources/*.txt` | the source passages the comparisons with the sources use, with digests and a check recipe |
| `reviews/REVIEW-SOURCES.md` | the same reviewer's check of the source excerpts and their tracing (a record note added after its first paragraph) |
| `lean/SpatialSampling.lean`, `.out` | L1; 11 `#print axioms` lines |
| `lean/RCRec.lean`, `.out` | L2; 15 lines |
| `lean/ParitySeed.lean`, `.out` | L3; 17 lines |
| `lean/TheoremG.lean`, `.out` | L4 core; 14 lines |
| `lean/TheoremGBridge.lean`, `.out` | L4 posterior line form, corners, bridges, original setting; 11 lines |
| `lean/TheoremGControls.lean`, `.out` | L4 controls; 7 lines |

SHA-256:
- `lean/SpatialSampling.lean` `d9722dbafc40fa49a74659cc970105410ff01ecec9142155c159a60d5370f2d8`
- `lean/SpatialSampling.out` `d988b80f2a482be3474bae9e1cb0684c4baa1969e90269ce15a9718b8f022b83`
- `lean/RCRec.lean` `6d7533d03968259f38cf23332b2a091894dfc5b63f9b4ee062be05f0ed400695`
- `lean/RCRec.out` `02067ca529f6325f256381d14222fb8eef40f8c62e91d36eca252dd52330e952`
- `lean/ParitySeed.lean` `a442fc170a203c434b4b4f5155da6afde5290881d68f5c026007be1ba73dabac`
- `lean/ParitySeed.out` `beac5f4144cf84c99fa8036a24695c4f62ddadb6f577881b870410db25c5e2dc`
- `lean/TheoremG.lean` `ac2f2246d5b911629a91a903e224902ff5d7f5ff344904d3577e80301fa4b359`
- `lean/TheoremG.out` `c871c835e48601ecf8155cafd7baaa88955bad903a3898c67ed9b5b435c472d0`
- `lean/TheoremGBridge.lean` `6bce586aa0ed987acea3865329048ee0fff6872a4a090b73a1ce1c861bbaedaa`
- `lean/TheoremGBridge.out` `ed18846f4482c6a723e0cb4552777d0dcdca98d32578db28591247cb12eed6bf`
- `lean/TheoremGControls.lean` `b68db7f0f8e0915f433bdcd2c53534f1db1ea774eb58a206ebfe65e23f8908d7`
- `lean/TheoremGControls.out` `6a4698980ef4f2a9069ddafd517026655c29f004236298db4b997480ca8759fe`

## Recipe

**Pins.** Lean v4.33.0. Mathlib tag `v4.33.0`, as `verification/lean-mathlib/lakefile.toml` pins it;
the resolved commit is `db584cd6d46c92f209a44c0f1c829460d327499d`. `OIBridge` is
`verification/lean-mathlib/` at the base commit; all 245 modules, the root file, `lean-toolchain` and
`lakefile.toml` are byte-identical to it.

**Build.**
1. Build `OIBridge` with `lake build OIBridge` in `verification/lean-mathlib/`.
2. Set `LEAN_PATH` to the Mathlib package library directories, the `OIBridge` build library and an
   output directory `OUT`.
3. Compile each file with `lean -o OUT/<M>.olean <M>.lean > <M>.out`, in this order:
   - `Parity`, then `GraphParity`, from `verification/programmes/oi-qm/born/born-parity-lean-1059-20261206/lean/`
     and `…/born/born-graph-1059-20261206/lean/`;
   - `NLReach`, `NPrep`, `PostQM`, `PostQMS2`, from `…/bell/nlreach-1060-20261206/lean/`,
     `…/bell/nprep-1060-20261206/lean/`, `…/bell/postqm-1060-20261207/lean/` and
     `…/bell/postqm-s2-1060-20261207/lean/`;
   - `Copy1`, from `…/phenomena/copy1-1210-20261206/lean/`;
   - `ReadinessBudget`, from `…/reconstruction/readiness-budget-1794-20261206/lean/`;
   - this directory's `TheoremG`, `TheoremGBridge`, `TheoremGControls`, `ParitySeed`, `RCRec` and
     `SpatialSampling`.

**Expected.** Every compilation exits 0. Each of this directory's six outputs is byte-identical to
its `.out` file: only `#print axioms` lines, each `[propext, Classical.choice, Quot.sound]`. There
is no `sorry`, `admit`, `native_decide`, added axiom, warning or other output.

**Replay.** The writer ran this recipe from empty output directories, with sources taken from the
base commit:
- the six outputs are byte-identical to the `.out` files here;
- the dependency outputs for `GraphParity`, `NLReach`, `NPrep`, `PostQM` and `PostQMS2` are
  byte-identical to their `.out` files on `main`. `Parity`, `Copy1` and `ReadinessBudget` have no
  `.out` on `main`; their outputs contain only `#print axioms` lines, each a subset of the three
  standard axioms.

CI builds `OIBridge` only, so these files are a recorded local build.
- Kernel validity: established by the build above.
- Reproducibility under pinned dependencies: established by the replay.
- Build compatibility with the evolving repository: checked only at the base commit.

## 1. Results

Columns: kernel-checked (K); independently reviewed (R); paper-proved in the source (P);
unresolved (U).

| Target | K | R | P | U |
|-|-|-|-|-|
| L1 spatial sampling, a finite-torus analogue: law, pushforward step and `t ∈ ℤ`, conservation of the sampled law's relative entropy, backward-cone window bound (first- and second-order), shift invariance under uniform weighting | yes | statements and result: accepted with required changes, applied | OBS-SAMPLE §3 items 1–2, on ℤ^d; paper, items 1 and 3 hand-checked in a model review, item 2 cites a model-reviewed record | ℤ^d frequency limit; item 2's entropy density; the bridge from the selected update to `Equivariant` |
| L2 RC-REC: one-step state, masking-bit propagation to the five non-wing neighbours and A, β = 1 ⇔ ω = a, the signal formula, per-cell exposure, record-plus-readout decoding | yes | statements and result: accepted with required changes, applied | RC-REC §2–4, reviewed | the classification **Incompatible**, which stays conditional (STATEMENTS L2) |
| L3 parity obstruction: any colour-respecting update matrix with no on-site term, the selected rule on even (ZMod L)^d for every d (L = 2 included), windows containing a site's pair, two coupled sites, every weighting | yes | statements: accepted with required changes, applied; result: accepted | ASSESS-REC r3 §3, hand-checked in review | odd L; ℤ^d; coarser observation maps; the excited sector |
| L4 Theorem G: abstract theorem, posterior line form, optimal gains, mixtures, one-leaf corners, prior uniformity, and `theorem_G_original` in the source's V_S ⊕ V_E terms through the H1- and H3-bridges, with the source's conclusions (posterior form, optimal gains, the bound); seven controls | yes | statements (re-review) and result: accepted with required changes, applied | the advisory analysis, one review "revise", corrections not re-reviewed | the remarks beyond the one-leaf corners; the fractional adaptive control; Proposition B; A4–A8; Part B |

The theorem names and their content are in `STATEMENTS.md`.

## 2. Findings

1. **No mathematical gap was found** in the statements formalized, under the hypotheses in
   `STATEMENTS.md`. Relative to the sources, every hypothesis is the source's or weaker (STATEMENTS
   L4 points 1–10, the L1 and L3 settings). L1 formalizes a finite-torus analogue: OBS-SAMPLE
   item 1's ℤ^d frequency form and item 2's entropy-density statement are not formalized and were
   not tested. `theorem_G_original` states the source's conclusions: the posterior form in every
   cell, the optimal gains `g_Z = p_Z` and `g_X = p_X`, and `g_Z + g_X ≤ 1`, with prior uniformity.
2. **L1: uniformity is needed only for shift invariance.** The pushforward step, its integer
   iterates and the conservation of the sampled law's relative entropy hold for every fixed
   weighting. The window bound needs only that the weighting is a law.
3. **L4: alternation.** The statement review showed that `theorem_G` is false when "pairwise
   β-orthogonal" is read over distinct positions and β is not alternating. The compiled `Reciprocal`
   and `hDD` quantify over all pairs, the diagonal included. That excludes the counterexample, and
   `theorem_G` holds for every bilinear β. For a non-alternating β the diagonal clause is a
   hypothesis with no counterpart in the source; for the source's alternating form it is automatic.
   `diagonal_needed` shows that the diagonal clause is needed.
   Alternation is needed for `prior_uniform`, which carries it. For the transported symplectic form
   the diagonal is automatic, and `theorem_G_original` takes records that commute at distinct
   positions.
4. **L4: the original setting.** `theorem_G_original` holds on `V = (K × K) × E` with
   `ω = ω_S + ω_E`, records commuting at the deadline, leaf maps preserving ω, `D` on `V_E`
   pairwise commuting under ω_E, and the branch clause. It is derived from the abstract theorems
   through `h1_bridge`, `reciprocal_of_symplectic` and `h3_bridge`, so no paper step remains between
   the abstract hypotheses `hDZX`, the prior set and `Reciprocal` and the source's (H1)–(H4). Its
   conclusions are the source's (Finding 1). The encoding of adaptive protocols as `Proto`, the
   observation (branch, record) and the structural branch clause remain modelling choices
   (STATEMENTS L4 points 3 and 9).
5. **L4: the branch clause cannot be weakened to "the record determines the branch".**
   `branch_witness` gives decoders of the record alone gains summing to 2 when the clause fails,
   while the record determines the branch. This is the source's `adaptive.py` part 1 witness in
   kernel form.
6. **L3: generality.** The obstruction holds for every update matrix with no on-site term whose
   nonzero entries join sites of different colour. This includes the selected rule on (ZMod L)^d for
   every even L ≥ 2 and every d. It extends to every window containing a site's pair (`tv_push_le`)
   and to the current values at two coupled sites.
7. **L2: the exposure statement.** The statement review noted that the third conjunct of
   `b1_cell_exposure` holds for both ω, so the cell restriction does no work there. The source's
   claim is stated directly as `b1_record_readout_decodes`, with the countercontrol
   `b1_readout_alone_blind`.

## 3. Verification, review and sourcing, reported separately

- **Mathematical verification.** Kernel-checked, as in §1 and the Recipe.
- **Independent review.** Two independent non-author reviews: of the revision 0 statements, and
  the L4 statement re-review with the result review of revision 1. Both accepted with required
  changes, which are applied. These are reviews of the formalization and the record; neither is an
  independent scientific review of the sources' physics.
- **Physical sourcing.** NOT PASSED, unchanged. The physical hypotheses each statement does not
  certify are listed per target in `STATEMENTS.md`.

## 4. Review items applied in revision 2

From `reviews/REVIEW-RESULT-r1.md`:
- **A-1.** `theorem_G_original` gains the posterior form in every cell (the conclusions of
  `posterior_form` and `posterior_line`) and `∀ g, gain ≤ p` for Z and X (`gain_le`), so its
  conclusion is the source's.
- **A-2.** `commuting_record_needed`, `diagonal_needed` and `bound_attained` gain the conjuncts
  `BranchClause`, `hDD` and `hDZX`. STATEMENTS' controls paragraph and the controls file's
  docstrings now state what each control proves (`p = 1`, or success 1 for `branch_witness`).
- **A-3.** κ is described as the coefficient of the vector form `ω_S`, with functional bracket
  `−κ⁻¹`, in STATEMENTS and in two docstrings.
- **A-4.** STATEMENTS L4 has a "What the kernel certifies" paragraph carrying the R4.7(11) sentence.
- **B-1 to B-3.** Findings 1, 3 and 4 are reworded as the review gives them.
- **B-4.** The `PLAN.md` row states that its content lines are superseded; `PLAN.md` is unchanged.
- **B-5.** The L1 P column states the source's review level.
- **B-6.** The STATEMENTS row of `b1_wing_cell_no_signal` is reworded.
- **B-7.** The references off `main` are classified per claim (above). The source passages the
  comparisons use are preserved in `sources/` with their digests.
- **O-2** (optional) is applied. **O-1**, the fractional adaptive control, is not formalized. The
  reviewer's probe found the node case of `theorem_G` satisfiable, but that probe is not recorded
  as a theorem.

The Lean changes are confined to `TheoremGBridge.lean` and `TheoremGControls.lean`, which still
print 11 and 7 axiom lines, each `[propext, Classical.choice, Quot.sound]`.

From `reviews/REVIEW-SOURCES.md`, the check of the source excerpts:
- **S-1.** Three further OBS-SAMPLE passages that `STATEMENTS.md` L1 uses are excerpted.
- **S-2.** `STATEMENTS.md` L4 states the theorem's scope without citing A4 and A8.
- **S-3.** The references off `main` are classified as the check words them, and `sources/SOURCES.md`
  is edited to match.
- **S-4.** The Preservation paragraph is edited as the check words it.
