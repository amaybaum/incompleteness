# LEAN-CONSOLIDATION (#914): result

**Standing.** This executes the formalization plan `PLAN.md` for its four approved targets, L1–L4,
with the statements of `STATEMENTS.md` (revision 1). It is on a research branch from `main` at
`8374dd4e38a32505fbacd774bb4f85d780f655c2`, not merged.
- Method: kernel proofs in Lean 4 with Mathlib. Model-written.
- Statement review: revision 0 had one independent non-author review, recorded in `reviews/`
  (REVISE AND RE-REVIEW for L4, ACCEPT WITH REQUIRED CHANGES for L1–L3). Revision 1 applies every
  required change.
- Pending: the L4 statement re-review and the independent result review. Until they are recorded,
  the results below are the writer's.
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
(OBS-SAMPLE), 7621876442 (RC-REC), 7628750296 (ASSESS-REC r3) and 7600653718 (Theorem G). For each,
the reference is provenance: the kernel proofs do not use the comment's content, and the comments
are the claims being verified. Every imported Lean module is on `main` (Recipe).

## Files

| Path | Content |
|-|-|
| `PLAN.md` | the inventory and formalization plan, as drafted; the independent review was of its intended statements (`reviews/`) |
| `STATEMENTS.md` | the theorem statements and physical scope, revision 1 |
| `reviews/STATEMENTS-r0.md`, `reviews/REVIEW-STATEMENTS-r0.md` | revision 0 and its independent statement review (one redaction, stated in the file) |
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
- `lean/TheoremGBridge.lean` `d802c1595b91d0466a1f3ed4f2754e2ac41d216811b70a56c1f41cc8443ff3ac`
- `lean/TheoremGBridge.out` `ed18846f4482c6a723e0cb4552777d0dcdca98d32578db28591247cb12eed6bf`
- `lean/TheoremGControls.lean` `876d91376eee634dffc9f8ffa3e924d9b49f24ec218e69f77ac0f8e11cd604c4`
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
| L1 spatial sampling: law, pushforward step and `t ∈ ℤ`, conservation of the sampled law's relative entropy, backward-cone window bound (first- and second-order), shift invariance under uniform weighting | yes | statements: accepted with required changes, applied; result review pending | OBS-SAMPLE §3 items 1–2, on ℤ^d | ℤ^d frequency limit; item 2's entropy density; the bridge from the selected update to `Equivariant` |
| L2 RC-REC: one-step state, masking-bit propagation to the five non-wing neighbours and A, β = 1 ⇔ ω = a, the signal formula, per-cell exposure, record-plus-readout decoding | yes | statements: accepted with required changes, applied; result review pending | RC-REC §2–4, reviewed | the classification **Incompatible**, which stays conditional (STATEMENTS L2) |
| L3 parity obstruction: any colour-respecting update matrix with no on-site term, the selected rule on even (ZMod L)^d for every d (L = 2 included), windows containing a site's pair, two coupled sites, every weighting | yes | statements: accepted with required changes, applied; result review pending | ASSESS-REC r3 §3, hand-checked in review | odd L; ℤ^d; coarser observation maps; the excited sector |
| L4 Theorem G: abstract theorem, posterior line form, optimal gains, mixtures, one-leaf corners, prior uniformity, and `theorem_G_original` in the source's V_S ⊕ V_E terms through the H1- and H3-bridges; seven controls | yes | statements: re-review pending; result review pending | the advisory analysis, one review "revise", corrections not re-reviewed | the remarks beyond the one-leaf corners; Proposition B; A4–A8; Part B |

The theorem names and their content are in `STATEMENTS.md`.

## 2. Findings

1. **No mathematical gap was found** in any of the four sources, under the hypotheses stated in
   `STATEMENTS.md`. No hypothesis was strengthened and no conclusion weakened relative to the
   sources. Each generalization, and the points where the encoding differs, are listed in
   STATEMENTS L4 points 1–10 and in the L1 and L3 settings.
2. **L1: uniformity is needed only for shift invariance.** The pushforward step, its integer
   iterates and the conservation of the sampled law's relative entropy hold for every fixed
   weighting. The window bound needs only that the weighting is a law.
3. **L4: alternation.** The statement review held that `theorem_G` is false for a non-alternating β.
   Its counterexample records `Z` with `β Z Z ≠ 0`. The compiled `Reciprocal` and `hDD` quantify over
   all pairs, the diagonal included, so the counterexample violates `Reciprocal`, and `theorem_G`
   holds for every bilinear β. `diagonal_needed` shows that the diagonal clause is needed.
   Alternation is needed for `prior_uniform`, which carries it. For the transported symplectic form
   the diagonal is automatic, and `theorem_G_original` takes records that commute at distinct
   positions.
4. **L4: the original setting.** `theorem_G_original` holds on `V = (K × K) × E` with
   `ω = ω_S + ω_E`, records commuting at the deadline, leaf maps preserving ω, `D` on `V_E`
   pairwise commuting under ω_E, and the branch clause. It is derived from the abstract theorem
   through `h1_bridge`, `reciprocal_of_symplectic` and `h3_bridge`, so the abstract encoding reaches
   the source's hypotheses without a paper step.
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
- **Independent scientific review.** Revision 0 statements had one non-author review. The L4
  statement re-review and the result review are pending.
- **Physical sourcing.** NOT PASSED, unchanged. The physical hypotheses each statement does not
  certify are listed per target in `STATEMENTS.md`.
