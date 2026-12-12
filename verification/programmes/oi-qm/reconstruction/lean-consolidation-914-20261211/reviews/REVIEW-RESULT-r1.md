I am an independent non-author reviewer of this unit; I wrote none of its statements, proofs or records.

Record note: the review is kept as written. Its line numbers refer to the files at commit `ae7449e6c10d52bb7b5f958468c107f63ca2edbd`. Its required changes are applied in the next commit, as `RESULT.md` §4 records.

# Review of LEAN-CONSOLIDATION (#914): L4 statement re-review and result review

**Part A, L4 statement re-review (STATEMENTS.md revision 1): ACCEPT WITH REQUIRED CHANGES.**

**Part B, result review: ACCEPT WITH REQUIRED CHANGES overall.**
- L1 spatial sampling: ACCEPT WITH REQUIRED CHANGES (record wording only).
- L2 RC-REC: ACCEPT WITH REQUIRED CHANGES (one wording item).
- L3 parity obstruction: ACCEPT.
- L4 Theorem G: ACCEPT WITH REQUIRED CHANGES (`theorem_G_original` states less than the source concludes; several record claims are stronger than the Lean).

No statement was found false, no hypothesis was found unsatisfiable, and no proof relies on anything beyond the three standard axioms. Every required change below is a missing conjunct or a correction to wording. None needs a new proof idea: each missing conjunct follows from a lemma that is already kernel-checked.

Material reviewed: branch `research/lean-consolidation-914-20261211` at `ae7449e6c10d52bb7b5f958468c107f63ca2edbd`. Its only change from `main` at `8374dd4e` is the 17 files under `verification/programmes/oi-qm/reconstruction/lean-consolidation-914-20261211/` (written `D/` below). Sources: #914 comments 7630079255, 7621876442, 7628750296 and 7600653718, read through the REST API. Line numbers are those of the files at that commit.

***

## Build evidence (Part B item 5)

- I rebuilt all six files in the stated order with Lean v4.33.0, against the Mathlib and `OIBridge` libraries and the dependency modules (`Parity`, `GraphParity`, `NLReach`, `NPrep`, `PostQM`, `PostQMS2`, `Copy1`, `ReadinessBudget`) built at the base commit:
  - every compilation exited 0, with empty standard error;
  - each of the six outputs is byte-identical to its committed `.out`;
  - together they are 75 lines, each `[propext, Classical.choice, Quot.sound]`.
- The SHA-256 digests in `D/RESULT.md:58–69` match the committed files.
- A source scan finds no `sorry`, `admit`, `native_decide`, `axiom`, `opaque`, `implemented_by` or `unsafe`. `decide` and `decide +kernel` (`D/lean/RCRec.lean:44`) are kernel-evaluated and add no axiom. A file containing `sorry` anywhere would have printed a warning, and none was printed. So the unprinted auxiliary declarations (for example `trans_apply`, `supp_extD`, `gain_mix`) are also checked.
- Limit of this replay: I did not rebuild the dependency modules from source myself. Their provenance rests on the writer's replay (`D/RESULT.md:97–103`).

The claim "75 lines, each [propext, Classical.choice, Quot.sound], no sorry or warning" is confirmed.

## Probes I ran (scratch file importing the six modules; compiled without error)

1. `Reciprocal β (leaf L b [r]) → β r r = 0`. The compiled `Reciprocal` (`D/lean/TheoremG.lean:74–77`) quantifies over all pairs, the diagonal included.
2. The hypotheses of `theorem_G_original` hold jointly, so the theorem is not vacuous. The test instance is:
   - `K = ZMod 2`, `E = K × K`, `ωE = omegaS 1`, `κ = 1`, `D = ∅`;
   - `P = leaf id 0 [ZS]`.

   The `Symplectic` hypothesis and the instantiation of `theorem_G_original` both elaborate.
3. A genuine adaptive protocol meets `Reciprocal βc` and `BranchClause (span {v1})`, so the node case of `theorem_G` is not vacuous. The protocol is a node that reads `u1`, followed by the leaves `[u1, Z]` and `[u1, X]`. No committed control exercises a node that satisfies the clause.

***

## Part A. L4 statement re-review

### R4.1: alternation. Resolved by a different fix; the fix is correct.

- **The answer is correct.** The compiled `Reciprocal` requires `∀ r ∈ rec, ∀ r' ∈ rec, β r r' = 0`, the diagonal included (`D/lean/TheoremG.lean:75–76`), and `hDD` does the same. The r0 counterexample (record `[Z]`, `β Z Z ≠ 0`) therefore violates `Reciprocal`. `theorem_G` compiles for every bilinear `β`.
- **Why the proof needs only this.** Step 3 needs the following:
  - the leaf span `W` is totally isotropic (from `Reciprocal` with its diagonal, through `span_pairing_zero`);
  - `span D` is totally isotropic (from `hDD` with its diagonal);
  - `hDZX` holds in both orders.

  Write `Z = w + j` and `X = w' + j'`. Then `β Z X = β w w' + β j w' = 0 − β j j' = 0`, and no alternation is used. The gain normalization is meaningful without alternation as well: `hZX` and `hDZX` force `Z, X ∉ span D`, so each is uniform on `N`.
- **The second R4.1 point** (`prior_uniform` fails without alternation): `prior_uniform` carries `hβ` (`D/lean/TheoremGBridge.lean:173`). Applied.
- **Faithful reading or added hypothesis.**
  - *In the source's setting it is a faithful reading.* The source's form is ω transported to functionals, which is alternating, so "pairwise commuting" holds on the diagonal automatically. `theorem_G_original` takes `List.Pairwise` and `Set.Pairwise` (distinct positions), and derives the diagonal from `haE` through `trans_alt` (`D/lean/TheoremGBridge.lean:297`, `:435–436`). It adds no hypothesis there.
  - *In the abstract `theorem_G` it is an added hypothesis* with no counterpart in the source, which has no non-alternating form. It is weaker than the requested `hβ`, since `hβ` implies it, so the abstract theorem contains the hβ version. It is harmless.
  - `diagonal_needed` uses `Z = X = u0`. It shows that the clause is needed for the abstract statement over arbitrary `β`. It does not describe a conjugate pair.
- **Status.** Not applied as worded (`hβ` is not on every theorem). It is replaced by a stronger, kernel-checked fix. Point 7 (`D/STATEMENTS.md:261–267`) and point 10 (`:273–275`) describe this accurately. Accepted. For the record's wording, see B4.4.

### R4.2: elided signatures. Applied.
The compiled Lean text is the statement of record (`D/STATEMENTS.md:4–5`, `:180`), and `theorem_G_original` is written out in full. The mixture components share `K, V, β, Z, X`, and each carries its own `D, c, P, hN, hDD, hDZX, hR, hBC` (`D/lean/TheoremG.lean:665–673`). The weights `w` are constant in the phase point, and `λ` is not used.

### R4.3: posterior form. Applied.
`posterior_line` (`D/lean/TheoremGBridge.lean:31–40`) has the form the review asked for, with `W = leafOf P x`. Fibre uniformity remains in `posterior_form` (`D/lean/TheoremG.lean:373–382`).

### R4.4: original hypotheses. Hypotheses applied faithfully; conclusions applied incompletely.

**Hypotheses** (`D/lean/TheoremGBridge.lean:410–414` with section variables `:369`). Checked against A1–A2 of the source:

| Source | Lean | Verdict |
|-|-|-|
| `V = V_S ⊕ V_E`, ω = ω_S + ω_E symplectic | `omegaV κ ωE` on `(K × K) × E`, `hωE` nondegenerate, `haE` alternating, `κ ≠ 0` | faithful |
| Z, X the coordinate functionals of `V_S`, bracket nonzero | `ZS`, `XS`; `bracket_ZX`: bracket `−κ⁻¹` | faithful (wording, A-3) |
| (H2): `D` pairwise commuting on `V_E`; V_E-law uniform on `{d = c_d}` | `hD : Set.Pairwise (trans ωE …)`; `supp_extD` | faithful |
| (H3): (Z, X) uniform and independent of `V_E` | prior uniform on `supp (extD D) (extc c) = V_S × N_E` | faithful |
| (H1): affine bijection with symplectic linear part | `Symplectic`: linear part preserves ω; bijectivity dropped (implied, `h1_bridge`) | weaker hypothesis, harmless |
| (H4): record pairwise commuting at the deadline | `List.Pairwise (trans ω r r' = 0)` on `rec` applied to `L x + b` | faithful |
| branch clause | `BranchClause (span (extD D))` | faithful (structural reading, point 9) |
| `q` prime | any finite field | generalization |

No hypothesis is stronger than the source's.

**Conclusions.** The source's Theorem G (comment 7600653718, A2) concludes three things:

- (i) in every branch, the posterior of (Z, X) given the record is uniform on a line `ζZ + ξX = k` or on `F_q²`;
- (ii) `g_Z = p_Z` and `g_X = p_X`, where `g` is the *optimal* gain;
- (iii) `g_Z + g_X ≤ 1`.

`theorem_G_original` states the following:

- prior uniformity;
- `∃ g, gain = pFix` for Z and for X;
- `p_Z + p_X ≤ 1`;
- the bound for every pair of decoders.

It omits:
- (i) entirely;
- the upper half of (ii), `∀ g, gain (succ … ZS g) ≤ pFix … ZS` (and the same for X). `∃ g, gain = p` alone does not make `p` the optimal gain. R4.4 asked for "the conclusions of R4.6", and R4.6 defines `optimal_gain_eq` as both halves.

The abstract theorems contain all of this, so the gap is one of statement, not of mathematics. As it stands, however, `theorem_G_original` is weaker than the source's conclusion. `D/STATEMENTS.md:256–257` ("`theorem_G_original` states the result in the source's terms") and RESULT Findings 1 and 4 overstate it.

The H1- and H3-bridges are non-optional [bridge] statements with full signatures, and the paper-fallback sentence is deleted. Both applied.

### R4.5: controls. (b), (c) and (d) applied; (a) applied incompletely.

- **(b) Applied.** `h2_needed`, `h3_needed` and `reciprocity_needed` are the review's witnesses exactly (`D/lean/TheoremGControls.lean:73–81`, `:110–117`, `:149–158`).
- **(c) Applied.** `branch_witness` (`:208–217`) is the source's `adaptive.py` part 1 witness:
  - its decoders read the record suffix only;
  - "the record determines the branch" is the conjunct `vals … x = fun _ => gZ (run Pb x)` on `N`;
  - its gains sum to 2.
- **(d) Applied** (`:268`).
- **(a) Partly applied.**
  - `h2_needed`, `h3_needed`, `reciprocity_needed` and `branch_witness` prove every other hypothesis of `theorem_G` as a conjunct.
  - `commuting_record_needed` (`:269–275`), `diagonal_needed` (`:299–305`) and `bound_attained` (`:317–323`) omit `BranchClause` (`True` for a leaf), `hDD` and `hDZX` (vacuous for `D = ∅`). These hold trivially, but they are not stated.
  - `D/STATEMENTS.md:233–235` says that "each control proves, as conjuncts, that β is alternating and that every other hypothesis holds". That is false for `diagonal_needed`, whose form is non-alternating by design, and false for the three omissions above.
  - `D/STATEMENTS.md:234–235` says that the first four rows "prove p_Z = p_X = 1". `branch_witness` proves `succ = 1` for record-only decoders, not `pFix = 1`.
  - The controls prove `pFix = 1`, not gains `(1, 1)` as `D/lean/TheoremGControls.lean:8–9` says. The gains follow by `gain_opt`, which needs only `hN` and `hBC`, both stated, but no conjunct says so.

### R4.6: applied.
- `optimal_gain_eq` (`D/lean/TheoremGBridge.lean:165–170`).
- `nonadaptive_corners` (`:146–152`), in `pFix` form; it gives gains through `optimal_gain_eq`.
- The per-branch reading is listed as not formalized (`D/STATEMENTS.md:293–295`).

### R4.7: points 7–10 applied; (11) not applied.
`D/STATEMENTS.md` has no "What the kernel certifies" paragraph for L4 at all, though L1–L3 each have one. Point 11 (`:276`) says only "As point 3", so the sentence R4.7(11) asked to be repeated there has nowhere to go.

### R4.8: applied (`D/STATEMENTS.md:278–291`).

### G-1, G-2: applied.
- G-1: `D/STATEMENTS.md:9–14`, verbatim.
- G-2: the L1 docstring now reads "supplied" (`D/lean/SpatialSampling.lean:20`).

### L1–L3 required changes (verified against revision 1 and the Lean)

| Item | Status | Where |
|-|-|-|
| R1.1 attribution | applied | `D/STATEMENTS.md:29–30` |
| R1.2 scope of "conserved" | applied; optional `emp_relEnt_ge` not added, listed | `:55`, `:71–73` |
| R1.3 `emp_window_cone_leap` written out | applied; matches the suggested signature | `D/lean/SpatialSampling.lean:146–150` |
| R1.4 physical hypotheses | applied (all four, plus the weighting) | `D/STATEMENTS.md:59–69` |
| R1.5 control fixed | applied | `D/lean/SpatialSampling.lean:191–194` |
| R2.1 access standard and classification | applied | `D/STATEMENTS.md:102–106` |
| R2.2 `b1_A_local` relabelled core | applied | `:97` |
| R3.1 windows containing the pair; two coupled sites | applied (preferred route: `tv_push_le`, `window_tv_ge`, `mparity_window_ext_tv`, `mparity_adjacent_zero`, `mparity_adjacent_tv`) | `D/lean/ParitySeed.lean:280–407` |
| R3.2 matrix form, L = 2, Lean statement | applied; `torusS` is defined by the source's formula, and `torusS_mulVec` proves it | `:168–269`, `:411–417` |
| R3.3 A5, no self-term, observation map | applied | `D/STATEMENTS.md:145–149` |

### Required changes, Part A

- **A-1 (R4.4).** Add to the conclusion of `theorem_G_original` (`D/lean/TheoremGBridge.lean:415–422`):
  - `(∀ g, gain (K := K) (succ (extD D) (extc c) P ZS g) ≤ pFix (extD D) (extc c) P ZS)`, and the same for `XS` (from `gain_le`);
  - `∀ x ∈ supp (extD D) (extc c),` followed by the conclusion of `posterior_line β ZS XS …` at `x`, together with the fibre-uniformity conjunct of `posterior_form` (from those two lemmas with the derived `hDD`, `hDZX`, `hR`).

  Alternatively, keep the statement and replace "states the result in the source's terms" (`D/STATEMENTS.md:256–257`) with: "states the source's hypotheses. Of its conclusions, it states prior uniformity, attainment of `p_Z` and `p_X`, `p_Z + p_X ≤ 1` and the bound for every decoder pair. The optimality `g ≤ p` and the posterior line form hold in the abstract theorems `optimal_gain_eq` and `posterior_line`, and are not restated in the source's terms."
- **A-2 (R4.5(a)).** Either add the trivial conjuncts to `commuting_record_needed`, `diagonal_needed` and `bound_attained`: `BranchClause … P`, and `hDD`/`hDZX` for `D = ∅` (for `diagonal_needed` with `βbad`, `Z = X = pr 0`). Or reword `D/STATEMENTS.md:233–235` to: "`h2_needed`, `h3_needed`, `reciprocity_needed` and `branch_witness` prove, as conjuncts, that `β` is alternating and every other hypothesis holds. In `commuting_record_needed`, `diagonal_needed` and `bound_attained`, `D = ∅`, so `hDD` and `hDZX` are vacuous and `BranchClause` holds for a leaf by definition; `diagonal_needed`'s form is non-alternating by design. The first three rows prove `p_Z = p_X = 1`, hence optimal gains (1, 1) by `gain_opt`; `branch_witness` proves success 1 for record-only decoders." Make the matching edit in the docstring at `D/lean/TheoremGControls.lean:8–9` ("exhibits `p_Z = p_X = 1`, hence optimal gains (1, 1) by `gain_opt`").
- **A-3 (wording, κ).** `D/STATEMENTS.md:200` and `:223`, and the docstrings at `D/lean/TheoremGBridge.lean:311` and `:404`, say that ω_S has "bracket κ". In the Lean, `κ` is the coefficient of the vector form, `omegaS κ s t = κ (s₁t₂ − s₂t₁)`, and the bracket of the functionals is `trans ω ZS XS = −κ⁻¹` (`bracket_ZX`). Replace "with bracket κ" by "`ω_S(s, t) = κ (s₁t₂ − s₂t₁)`; the functional bracket of (Z, X) is `−κ⁻¹` (`bracket_ZX`), which takes every nonzero value as κ does, so every source value of `ω_S(Z, X)` is covered".
- **A-4 (R4.7(11)).** Add an L4 "What the kernel certifies" paragraph, parallel to L1–L3. It should state:
  - the abstract implication;
  - that `theorem_G_original` reaches it under the source's hypotheses through the two bridges;
  - the sentence "The equalities g = p hold for decoders of (branch, record); for record-only decoders only the bound transfers, and `branch_witness` shows the difference when the branch clause fails".

***

## Part B. Result review

### L4 Theorem G

1. **Statements vs claims.** I read the definitions, not the docstrings.
   - `run`: decision values, then record values.
   - `leafOf`, `leaves`, `Reciprocal`, `BranchClause`: these match `D/STATEMENTS.md:166–173`.
   - `supp`, `cell`, `Fixed`, `succ`, `pFix`, `gain`: `succ` and `pFix` are uniform over `N` (`D/lean/TheoremG.lean:446–454`), and `gain` is `(q p − 1)/(q − 1)`.
   - The abstract statements say what the table claims. The exception is `theorem_G_original` (A-1).
2. **Vacuity.** None found.
   - `theorem_G_original`'s hypotheses are jointly satisfiable (probe 2).
   - The node case of `theorem_G` is satisfiable (probe 3).
   - `hZX` with `hDZX` excludes `Z ∈ span D`, so `N` is never trivial for Z or X.
   - The mixture theorem models an untold decoder as `g k` constant in `k`. The mixture's success probability is then the weighted sum, which is correct for a mixture of priors.
3. **Controls.** The first four controls each drop exactly one hypothesis and keep the others. `diagonal_needed` shows that the diagonal clause is needed for arbitrary `β`, with the degenerate `Z = X`. `bound_attained` shows `p_Z + p_X = 1` is reached. See A-2 for the stated-conjunct gap. No control exercises an adaptive protocol that satisfies the branch clause (optional O-1).
4. **Claims stronger than the Lean.**
   - **B4.1 (RESULT Finding 1, `D/RESULT.md:126–129`)** says "no conclusion weakened relative to the sources". For L4 this is untrue of the source-terms theorem until A-1 is applied (it lacks the posterior form and optimality). See also B1.1 for L1.
   - **B4.2 (RESULT Finding 4, `D/RESULT.md:140–144`)** says "so the abstract encoding reaches the source's hypotheses without a paper step". The bridges remove the paper step for `hDZX`, the prior set and `Reciprocal`. Three modelling steps remain encoding choices, not derivations, and are only partly listed among the physical hypotheses: the adaptive protocol as the tree `Proto`, the observation as (branch, record), and the structural branch clause (point 9). Point 9's pruning argument is also a paper remark.
   - **B4.3 (Finding 4)** lists the hypotheses of `theorem_G_original` but not that its conclusion is narrower than the source's (A-1).
   - **B4.4 (RESULT Finding 3, `D/RESULT.md:133–139`)** says "The statement review held that `theorem_G` is false … the counterexample violates `Reciprocal`, and `theorem_G` holds". This reads as if the review was mistaken. The r0 text said "rec pairwise β-orthogonal" (`D/reviews/STATEMENTS-r0.md:240–241`), and the review read it explicitly as distinct positions. Under that reading the counterexample is valid. It is the compiled definition that excludes it.
   - Checked and correct: `not_both_fixed` applies `OICopy1.pairing_of_mem_sup` with `OICopy1.span_pairing_zero` (`D/lean/TheoremG.lean:261–271`), as `D/STATEMENTS.md:156` states.
5. **Build.** Confirmed (see Build evidence).
6. **Physical hypotheses and not-formalized lists.**
   - The physical-hypotheses list is complete: (H1)–(H4), the branch clause, the finite F_q phase space with affine dynamics, the observation (branch, record), and the identification of the gain with the OI-SCALE-1 quantity.
   - The not-formalized list is complete except for the posterior form and optimality in the source's terms (A-1).
   - No text claims physical validity or a changed classification, and `D/STATEMENTS.md:288–291` keeps the source's advisory status.

### L1 Spatial sampling

1. **Statements match the claims.**
   - `emp`, `tr`, `Equivariant`: `D/lean/SpatialSampling.lean:38–49`.
   - `emp_step` and `emp_evolve` hold for any `w`.
   - `emp_window_cone` needs `IsLaw w`.
   - `emp_unif_shift` alone uses uniformity.
   - So Finding 2 is accurate.
2. **Vacuity.**
   - `emp_relEnt_const` is true but carries little content. As R1.2 noted, for one configuration the whole-configuration law has relative entropy at least `|ι| log|Q| − log|ι|`. The record labels it accurately as "finite-volume analogue, not item 2's entropy-density deficit".
   - `emp_window_cone` takes an arbitrary `CouplingGraph`, which always exists.
3. **Controls.**
   - `emp_step_fails` is a genuine countercontrol. The values check: left side 1/2, right side 0 at `y = (0, 1)`.
   - `emp_not_shift_invariant` shows that uniformity is needed for shift invariance.
4. **Claims stronger than the Lean.**
   - **B1.1.** RESULT Finding 1, "No mathematical gap was found in any of the four sources … no conclusion weakened relative to the sources", does not hold for L1 as worded. L1 formalizes a finite-torus analogue. OBS-SAMPLE §3 item 1's ℤ^d frequency-limit statement and item 2's entropy-density statement are not formalized (`D/RESULT.md:117`, U column), so the kernel has not tested them for gaps.
   - **B1.2.** `D/PLAN.md:82–83` reads "one configuration, sampled uniformly over positions, obeys every conservation and concentration bound proved for ensembles; spatial sampling creates no departure". That is stronger than the Lean. Only the pushforward, the whole-configuration relative-entropy constancy and the window cone bound were proved, and "creates no departure" is not a kernel statement. RESULT's file table (`D/RESULT.md:47`) presents PLAN as "the inventory and formalization plan, as drafted" without saying that its statement content is superseded.
   - **B1.3.** The P column of the L1 row (`D/RESULT.md:117`) gives no review status, while L2 and L3 do. The source records §3 items 1 and 3 as paper "checked by hand in a model review", and item 2 as citing a model-reviewed record (comment 7630079255, "Evidence layers").
5. **Build.** Confirmed.
6. **Physical hypotheses.** Complete (R1.4 plus the weighting). No weighting is presented as derived.

### L2 RC-REC

1. **Statements match the claims.**
   - `b1_step_one` holds by `decide +kernel` at every site.
   - `b1_records_omega` covers all six neighbours, and `recSites` the five non-wing ones.
   - `b1_beta`, `b1_sig_formula` (for any law ν) and `b1_sig_pointwise` (any ν) match.
   - `cellLaw_eq` and `b1_cell_exposure` match.
   - `b1_record_readout_decodes` states the source's §4 claim directly.
2. **Vacuity.** None. The third conjunct of `b1_cell_exposure` is idle, as the record acknowledges (Finding 7).
3. **Controls.** `b1_readout_alone_blind` is fail-capable and shows that the record is needed. `b1_wing_record_blind` holds. However, `b1_wing_cell_no_signal` (`D/lean/RCRec.lean:151–153`) is only `b1_ns.2` for `μB1`. The claim in `D/STATEMENTS.md:96` that "its cell is the whole law" is not a Lean statement. It follows in one line from `b1_wing_record_blind`, but it is not proved as stated.
4. **Claims.** No overstatement in RESULT. The classification **Incompatible** is kept conditional.
5. **Build.** Confirmed.
6. **Physical hypotheses.** Complete: H-REC-R or the complete-record criterion, (xiv), the arrangement, the access standard, and the classification.

### L3 Parity obstruction

1. **Statements match the claims.**
   - `mstep` matches `x(t+1) = S x(t) − x(t−1)` with no self-term.
   - `torusS_mulVec` proves that `torusS` is the source's neighbour sum, `L = 2` included.
   - `torusColour` is well defined for `2 ∣ L`.
   - The coefficient ring is any finite commutative ring, which generalizes the source's ℤ/q.
   - `tv_ge_of_zero_entry`, `window_tv_ge`, `mparity_window_ext_tv`, `mparity_adjacent_tv` and `parity_torus` say what `D/STATEMENTS.md:122–135` claims. The windows may be non-injective, which is a harmless generalization.
2. **Vacuity.** None. `Sep` is satisfiable by nonzero seeds, and the bound is attained (`tv_bound_attained`).
3. **Controls.** `sep_fails_same_class` is fail-capable. `tv_bound_attained` shows the bound is sharp at q = 2.
4. **Claims.** Accurate.
   - "Selected rule" rests on the source's formula. No canonical definition of the selected linear rule exists in `OIBridge` on `main` to link to.
   - ℤ^d, odd L, coarser maps and the excited sector are listed as not covered.
5. **Build.** Confirmed.
6. **Physical hypotheses.** Complete: A5 at α = 1, no self-term, observation map, seed class.

### Record-level (RESULT.md)

- **B0.1 (§A.42 item 8).** `D/RESULT.md:38–41` classifies the four source comments as provenance only. That is right for the proofs. Findings 1, 4 and 5, however, are claims *about* the sources: faithfulness, "no conclusion weakened", "this is the source's `adaptive.py` part 1 witness". Those findings use the comments' content, which is off `main`. Under item 8 each such reference is support off `main`. Before any landing, either land the cited source passages with their digests, or narrow those findings so that they compare only with the statements quoted in `STATEMENTS.md`. Until then, classify the references per claim.

### Required changes, Part B

- **B-1 (Finding 1).** Replace `D/RESULT.md:126–129` with: "No mathematical gap was found in the statements formalized, under the hypotheses in `STATEMENTS.md`. Relative to the sources, every hypothesis is the source's or weaker (STATEMENTS L4 points 1–10, the L1 and L3 settings). L1 formalizes a finite-torus analogue: OBS-SAMPLE item 1's ℤ^d frequency form and item 2's entropy-density statement are not formalized and were not tested. `theorem_G_original` states [the conclusions after A-1]." If A-1 is not applied, add: "it omits the posterior line form and the optimality `g ≤ p` in the source's terms, which are proved only in the abstract setting."
- **B-2 (Finding 3).** Replace the first two sentences of `D/RESULT.md:133–136` with: "The statement review showed that `theorem_G` is false when 'pairwise β-orthogonal' is read over distinct positions and β is not alternating. The compiled `Reciprocal` and `hDD` quantify over all pairs, the diagonal included. That excludes the counterexample, and `theorem_G` holds for every bilinear β. For a non-alternating β the diagonal clause is a hypothesis with no counterpart in the source; for the source's alternating form it is automatic."
- **B-3 (Finding 4).** Replace "so the abstract encoding reaches the source's hypotheses without a paper step" (`D/RESULT.md:143–144`) with: "so no paper step remains between the abstract hypotheses `hDZX`, the prior set and `Reciprocal` and the source's (H1)–(H4). The encoding of adaptive protocols as `Proto`, the observation (branch, record) and the structural branch clause remain modelling choices (STATEMENTS L4 points 3 and 9)."
- **B-4 (PLAN.md).** Either correct `D/PLAN.md:82–83` to "Content: for one configuration sampled over positions, the pushforward, the constancy of the whole-configuration relative entropy and the window backward-cone bound hold for the sampled law", or add to the PLAN row of `D/RESULT.md:47`: "its intended statements and content lines are superseded by `STATEMENTS.md` revision 1; PLAN §2's L1 content line overstates what is formalized".
- **B-5 (L1 source status).** In `D/RESULT.md:117`, P column, add: "paper; items 1 and 3 hand-checked in a model review, item 2 cites a model-reviewed record".
- **B-6 (L2 control wording).** Change `D/STATEMENTS.md:96` to: "`b1_wing_cell_no_signal` | `b1_ns` for `μB1`. By `b1_wing_record_blind` the record at B's site takes one value on the support, so its cell law is `μB1` itself (one-line inference, not a separate theorem)". Alternatively, prove a cell-law equality for siteB.
- **B-7 (§A.42 item 8).** Apply B0.1 before any landing.
- Part A's A-1 to A-4 are also required for the L4 result.

### Optional

- **O-1.** Add the source's fractional adaptive control:
  - D = {v1}, and a node reading u1, followed by leaves `[u1, Z]` and `[u1, X]`;
  - gains (½, ½).

  Probe 3 shows that its hypotheses are provable in a few lines. It would exercise the node case of `theorem_G`, which no committed control reaches.
- **O-2.** Mark STATEMENTS L4 point 9's pruning argument as a paper remark.
