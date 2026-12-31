# Review of STATEMENTS.md (LEAN-CONSOLIDATION, revision 0): intended Lean statements L1–L4

Redaction: one phrase naming the reviewer's local working directory is replaced by "local copies". Line numbers refer to `STATEMENTS-r0.md` in this directory. Record edit: each third-level heading is prefixed with its target (for example "L1: required changes"), so that no heading repeats within the file; the text is otherwise as written.

**Verdict: REVISE AND RE-REVIEW.** The re-review is needed for L4 only. L1, L2 and L3 are ACCEPT
WITH REQUIRED CHANGES: once the changes below are applied as worded, they may go to proving without
another statement review. L4 has a statement that is false as written (R4.1), conclusions and
hypotheses elided as `(...)` that cannot be reviewed (R4.2), a posterior form weaker than the
source (R4.3), no statement under the source's own hypotheses (R4.4), and controls that leave out
the source's informative necessity witnesses (R4.5).

Reviewer: an independent non-author reviewer. I read the sources in local copies and the
Lean on `origin/main` = `8374dd4e`. No Lean was built.

***

## Global

**G-1 (required; header, after line 11).** The document says nowhere that no premise is adopted,
that physical measurement sourcing has not passed, or what kernel certification establishes.
Insert:

> No premise is adopted and none is changed. Physical measurement sourcing remains NOT PASSED. A
> kernel theorem certifies the stated mathematical implication only, not the physical validity of
> its hypotheses (§A.47 item 5). No weighting over positions, times or events is derived, and
> per-event weighting is not derived (owner ruling). Certification changes no source's review
> status or scientific classification. The result reports each item in four separate columns:
> kernel-checked, independently reviewed, paper-proved, unresolved.

**G-2 (optional).** `SUPPLIED` in the L1 docstring (line 34) should be lowercase.

***

## L1. Spatial sampling (`SpatialSampling.lean`)

### L1: required changes

- **R1.1 (Source paragraph, lines 20–22: source attribution).** The text says the source states that
  "windows obey the backward-cone bound". OBS-SAMPLE §3 does not say this. Item 1 says only that
  windows of F(x) are functions of windows of x one step larger. Item 2 says that window marginals
  are *not* bound by the conservation. Replace "windows obey the backward-cone bound" with:
  "the backward-cone inequality for windows is RB-2a/RB-2b (`cone_budget`, `cone_budget_leap`)
  applied to the sampled law; OBS-SAMPLE item 1 supplies its one-step locality premise".

- **R1.2 (`emp_relEnt_const`, lines 43–44, and "What the kernel would certify", lines 73–74: scope
  of "conserved").** The statement is true; it is `relEnt_evolve_unif` after `emp_evolve`. It is
  not, however, the source's item 2, which concerns the *entropy-density* deficit of μ_x on ℤ^d.
  - Here the quantity is the finite-volume relative entropy of a law on whole configurations.
    `emp w x` is supported on at most |ι| configurations, so for every x and every law w it is at
    least |ι|·log|Q| − log|ι|. It is near-maximal for every single configuration and carries none
    of item 2's density content.
  - In "What the kernel would certify", change "its departure from uniform is constant in t" to "the
    relative entropy of the sampled whole-configuration law from uniform is constant in t (the
    finite-volume analogue, not item 2's entropy-density deficit)".
  - In the not-formalized sentence of lines 80–82, add: "Item 2's statement (entropy density of
    invariant laws conserved by an invertible cellular automaton, C-ENV) is not formalized."
  - (Optional, cheap) Add `emp_relEnt_ge (hw : IsLaw w) : (Fintype.card ι : ℝ)·log |Q| − log |ι| ≤
    relEnt (emp w x) (unif (ι → Q))`. It makes the scope self-evident.

- **R1.3 (`emp_window_cone_leap`, lines 60–62: placeholder).** The conclusion is the placeholder
  `<cone_budget_leap's inequality …>` and cannot be reviewed. Write it out, for example:
  ```lean
  theorem emp_window_cone_leap (ρ : Rule ι V) (hF : ∀ g c, ρ.F (tr g c) = tr g (ρ.F c))
      {w : ι → ℝ} (hw : IsLaw w) (x : ι → V × V) (R : Finset ι) (t : ℕ) :
      relEnt (marg (emp w ((leap ρ.F)^[t] x)) (glob R)) (unif (Conf R (V × V)))
        ≤ relEnt (marg (emp w x) (glob (ball (leapFiniteRange ρ).toCouplingGraph R t)))
            (unif (Conf (ball (leapFiniteRange ρ).toCouplingGraph R t) (V × V)))
  ```
  The proof goes through `coneMap_glob`, `marg_marg`, `leap_equivariant` and `cone_budget_leap`. I
  checked this route by hand. It needs `[Fintype ι] [AddCommGroup ι]` for `emp`, and
  `cone_budget_leap` needs neither.

- **R1.4 ("Physical hypotheses not certified", lines 77–82: missing hypotheses).** Add:
  - translation equivariance of the rule (`hΦ`, `hF`). Ledger (xi) clause 1 states it "up to gauge"
    (Main:750); OBS-SAMPLE §0 records it as exact for the selected update;
  - bijectivity of the update, the second-order form and the coupling graph: ledger (viii) and
    (xiii) and Main §3.3, as RB's own header states for `cone_budget`;
  - the reference class. A `w` supported on a subset of positions encodes a restricted reference
    class, and neither the class nor the weighting is derived (OBS-SAMPLE §1, §4);
  - the periodic torus stands in for ℤ^d.

- **R1.5 (control `emp_not_shift_invariant`, lines 69–70: underspecified).** As written, the
  inequality is false for constant x, so the control is not yet a statement. Fix it, for example:
  - ι = Q = ZMod 2;
  - x 0 = 1 and x 1 = 0;
  - w the point mass at 0, with `IsLaw w` included as a conjunct;
  - h = 1.

  Then `emp w x (tr 1 x) = 0 ≠ 1 = emp w x x`.

### L1: optional

- Line 79: "uniform `w` is ledger (iv)'s invariance clause read as a sampling rule" can be read as
  support for uniform w. Reword it as "reading ledger (iv)'s invariance clause as a sampling rule
  would give uniform `w`; that reading is itself a hypothesis (review R2 …)".
- A [bridge] stating that the selected update on (ZMod L)^d is `Equivariant`, in the manner of
  `updT_translate`, would tie `hΦ` to the selected rule.

### L1: checked

- `marg`, `relEnt`, `push`, `evolve`, `unif`, `IsLaw`, `coneMap`, `coneMap_glob`, `cone_budget`,
  `cone_budget_leap`, `CouplingGraph`, `ball`, `glob` and `leap` on main.
- By hand:
  - `isLaw_emp`;
  - `emp_step` (`push τ p s = p (τ⁻¹ s)`), true for any w;
  - `emp_evolve` for negative t (Φ⁻¹ is equivariant);
  - `emp_unif_shift` (the bijection g ↦ g − h);
  - the `emp_window_cone` route;
  - `leap_equivariant` (`curOf (tr g x) = tr g (curOf x)`).
- The `emp_step_fails` values: left side ½ on (1,0) and (0,1); right side the point mass at (1,0).
  Correct.

### L1: not checked

- Compilation and the instance arguments.
- The review "R2 of the observer-counting addendum", which I did not read.

***

## L2. RC-REC (`RCRec.lean`)

### L2: required changes

- **R2.1 ("Physical hypotheses not certified", lines 138–143).** Add two items:
  - the access standard of RC-REC §4. The cell test counts the t = 1 value at (8,1,0), which
    nothing in the arrangement retains: "including it is a standard, not a consequence of the
    update";
  - the classification. The kernel does not certify RC-REC's classification **Incompatible**
    (§6). That classification is conditional on (xiv), owner criterion (a)–(c) with formation open,
    and H-REC-R or the complete-record criterion.

- **R2.2 (`b1_A_local`, lines 131–132: label).** This states RC-REC §2's "A: local". It is a
  supporting fact from the source and tests none of the core statements, so it is not a
  fail-capable control. Relabel it **[core]** (source §2), or drop it.

### L2: optional

- **`b1_cell_exposure`, third conjunct.** `yB ω · 1` is injective in `a` for *both* ω (table:
  (0,1)/(0,0) and (0,0)/(0,1)). The cell restriction is therefore idle, and the content lies only
  in the cell law being a point mass. The source's claim is "the record together with B's readout
  determines a". State it directly:
  - `∃ d : Q3 → Q3 × Q3 → Fin 2, ∀ ω a, d ((updT hB1 (x0 (hv ω)) (8,1,0)).2) (yB ω a 1) = a`;
  - add the countercontrol `b1_readout_alone_blind : yB 0 0 1 = yB 1 1 1`, so no function of B's
    b = 1 readout alone determines a on the pooled support.

  This control can fail, and it shows that the record is needed.
- `recSites` is defined and never used. Either state `b1_records_omega` for `recSites` and add
  `siteB ∉ nbrsP ∧ recSites.card = 5` (the source's "five non-wing"), or drop it.
- `b1_sig_formula` could also be stated pointwise: `margB ν yB a 1 (0,1) = ν a`. This is the
  source's P(β = 1 | r, a) = P(ω = a | r).
- Write `b1_wing_record_blind` as a Lean statement.

### L2: checked (by hand against `PostQMS2.lean` on main)

- The neighbour set of P = (8,0,0): (7,0,0), (0,0,0), (8,1,0), (8,8,0), (8,0,1), (8,0,8).
- `b1_step_one` at every site class:
  - at P: neighbour sum 0, so the pair is (c_P, 0 − 1 = 2);
  - at the neighbours: (0, hB1 c_P);
  - elsewhere: (0,0).
- `b1_records_omega`: values 0 and 2, decoded to 0 and 1.
- `b1_beta`, from `b1_table`: (ω,a) = (0,0) gives (0,1); (0,1) gives (0,0); (1,0) gives (0,0);
  (1,1) gives (0,1).
- `b1_sig_formula`: the difference is ν0 − ν1 = 2ν0 − 1, which uses only Σν = 1.
- `b1_cell_exposure`:
  - c = 0 gives δ_ω=0 and signal +1;
  - c = 2 gives δ_ω=1 and signal −1;
  - c = 1 is excluded.
- `b1_A_local`, from the table.
- That siteB is not a neighbour of P.

### L2: not checked

- The 16 `b1_table` entries; I relied on the existing kernel table.
- Compilation.

***

## L3. Parity window obstruction (`ParitySeed.lean`)

### L3: required changes

- **R3.1 (lines 170–176 and 196: narrowing).** The source applies the bound to "the complete stored
  pair at site resolution, and every window containing it or two adjacent sites". The statements
  cover only the single-site two-layer window. Line 196 lists this under *physical* hypotheses,
  but it is a narrowing of the formalized conclusion. Do one of the following:
  - **(preferred, cheap)** add three statements:
    - `tv_marg_le` (TV does not increase under marginalization), which gives the bound for every
      window law that contains a site's pair;
    - `parity_adjacent_zero : G.Adj j k → ((step G)^[t] x j).2 = 0 ∨ ((step G)^[t] x k).2 = 0`;
    - its TV corollary for the one-layer window on two adjacent sites;
  - or state in a separate "Not formalized (narrower than the source)" line that windows
    containing the pair and two-adjacent-site windows are not covered.

- **R3.2 (`parity_torus3`, lines 178–183).**
  - Give the Lean statement. It is prose only.
  - Declare that excluding side 2 narrows the source's "torus of even side L". At L = 2 the rule's
    S counts the coinciding neighbour twice but still maps each parity class to the other.
  - If the identification of the graph adjacency with S on the 3-torus is not proved, the result
    must not be described as applying to the selected rule on the 3-torus.
  - Recommended fix, which removes the gap: state `sep_step` for any matrix `A : Matrix V V R` with
    `A j k ≠ 0 → κ j ≠ κ k`, for the update `((x i).2, (A *ᵥ cur) i − (x i).1)`. The graph case is
    then `G.adjMatrix`. The selected rule on (ZMod L)^d, with L even and L = 2 included, is a direct
    instance with κ n = n₁ + … + n_d cast to ZMod 2, which is well defined since 2 ∣ L.

- **R3.3 ("Physical hypotheses not certified", lines 196–198).** Add that the update is the
  selected linear rule with no on-site term: A5, a named conditional assumption, at the α = 1
  instance. The obstruction depends on S having no self-term and fails for a rule with one. Add also
  that the observation map, the complete stored pair at site resolution, is a choice; the source
  leaves coarser maps **Unresolved**.

### L3: checked

- `BornGraph.step` is `((x i).2, (G.adjMatrix R *ᵥ cur) i − (x i).1)`.
- `sep_step`: new previous = old current, on class a + 1; new current = S(old current) − old
  previous, which vanishes off class a, since S maps class a + 1 to class a.
- `sep_iterate`.
- `parity_zero_entry`: a + t ≠ a + t + 1 in ZMod 2.
- `tv_ge_of_zero_entry`:
  - the (q−1)² zero cells contribute (q−1)²/q²;
  - on the rest, |Σ(p − q⁻²)| = (q−1)²/q²;
  - half the total is ≥ (q−1)²/q².
  Nonnegativity of p is not needed.
- `parity_window_tv` follows.
- `tv_bound_attained`: ½(3·(1/12) + 1/4) = 1/4.
- `sep_fails_same_class` can fail.
- The `boxColour`/`cycColour`/`torus3_common_image_trivial` API on main. The graph type is
  `Fin`-based and the colouring only. Only the ring case has `step_cycle` linking it to the rule,
  so the d = 3 identification is indeed absent.

### L3: not checked

- Compilation.
- Whether a d = 3 adjacency identification exists elsewhere on main.

***

## L4. Theorem G (`TheoremG.lean`)

### L4: required changes

- **R4.1 (truth: β must be alternating; Encoding, lines 213–222, and every theorem).** The encoding
  takes β to be an arbitrary bilinear form on functionals. Under the natural reading of "rec
  pairwise β-orthogonal" (`List.Pairwise`, distinct positions), `theorem_G` is **false**.
  - Counterexample:
    - K = ZMod 2, V = K, β f g := f 1 · g 1;
    - Z = X = id, so β Z X = 1 ≠ 0;
    - D = ∅;
    - P = leaf id 0 [Z].

    Every hypothesis holds, `g := head` gives PZ = PX = 1, and the gains sum to 2.
  - `prior_uniform` is false even with isotropy that includes the diagonal. Take β with
    β(Z,Z) = β(Z,X) = β(X,Z) = β(X,X) = a ≠ 0 and D = {Z − X}. Then hDD and hDZX hold, and (Z,X)
    is constant on a line over N.
  - **Fix:** add `hβ : ∀ f, β f f = 0` to the encoding and to every theorem, `prior_uniform`
    included. The transported symplectic form satisfies it. Extend the H1-bridge to prove it. Add it
    as point 7 of "Points the encoding changes".

    Precedent: `OICopy1.line_isotropic_reduction` already carries `halt : ∀ x, β x x = 0`.

    With `hβ`, hZX also forces Z and X to be linearly independent, and `prior_uniform` holds:
    ζZ + ξX ∈ span D gives ζβ(Z,X) = 0 and ξβ(Z,X) = 0.

- **R4.2 (lines 257, 263, 269–274, 277: elided signatures).** The following are written with
  `(...)`:
  - `const_iff_mem`, `posterior_form`, `PZ_le`, `PZ_attained`, `pZ_add_pX_le`, `theorem_G`;
  - `Component ...` in `theorem_G_mixture`;
  - `prior_uniform`, the H1-bridge and the H3-bridge (prose only).

  Write out every hypothesis list. These are statements to be checked before proving, and their
  hypotheses are where silent strengthening would enter. For `Component`, state that V, K, β, Z and
  X are shared across components. Each component carries its own `D`, `c`, `P`, the nonemptiness of
  its `N` and the hypotheses. The weights λ do not depend on the phase point: the randomization is
  independent of the system. Syntactic: `λ` is a Lean keyword and must be renamed.

- **R4.3 (`posterior_form`, lines 261–267: weaker than the source).** The source states that the
  posterior is uniform on {ζZ + ξX = k} or on F_q². The statement gives only `|I| ∈ {q, q²}` with
  uniform fibres; a q-point subset of K² need not be a line. Add:
  `I = univ ∨ ∃ ζ ξ k, (ζ, ξ) ≠ (0, 0) ∧ ζ • Z + ξ • X ∈ W ⊔ span K D ∧ I = univ.filter (fun z => ζ * z.1 + ξ * z.2 = k)`.
  Here W is the leaf space of x's branch from `cell_eq`. Keep the fibre-uniformity conjunct.

- **R4.4 (original hypotheses; lines 226 and 314–317).** The owner authorized Theorem G "under its
  precise original hypotheses". The encoding generalizes in several ways:
  - abstract β;
  - an arbitrary affine set N in place of V_S × N_E;
  - non-bijective leaf maps;
  - arbitrary node maps;
  - any finite field.

  These generalizations are harmless and in line with §A.47 item 5, but no statement is made in
  the source's terms, and the H3-bridge is "optional", with a paper-argument fallback. Make the
  H1-bridge and the H3-bridge non-optional [bridge] statements, with full signatures. Add a [core]
  `theorem_G_original` stated on V = V_S × V_E, V_S = K × K, with:
  - ω = ω_S + ω_E, ω_E nondegenerate and alternating on V_E;
  - Z, X the coordinate functionals of V_S, extended by zero, with ω_S-bracket κ ≠ 0;
  - D functionals on V_E, extended by zero and pairwise ω_E-commuting;
  - the prior uniform on V_S × {e : d e = c_d};
  - every leaf map an affine map whose linear part preserves ω (bijectivity is then automatic);
  - record functionals pairwise commuting at the deadline;
  - the branch clause.

  Its conclusions are those of R4.6, derived from the abstract theorems through the two bridges.
  If either bridge is not completed, report the gap as a gap. Delete the sentence "hDZX is reported
  as the encoding of … by paper argument" (lines 316–317). It would leave the link between the
  kernel theorem and the original hypotheses unverified while presenting it as covered.

- **R4.5 (controls, lines 282–289).**
  - **(a) Each control must prove that all its other hypotheses hold**, as conjuncts. Without them
    a control shows only a value, not the necessity of a hypothesis.
  - **(b) Add the source's informative witnesses (A4).** The source calls the reciprocity, (H2) and
    (H3) witnesses the informative ones, and the (H4) and conjugacy witnesses "valid but trivial".
    The draft has only trivial ones. All three below are expressible in the encoding. Over ZMod 2,
    V = K⁴ with coordinates (u0, v0, u1, v1), Z = v0, X = u0, and β the transported form of
    u0∧v0 + u1∧v1:
    - `h2_needed` (drop hDD): D = {u1, v1}, c = 0, one leaf (id, 0, [Z + v1, X + u1]). The
      record is isotropic, hDZX holds, and PZ = PX = 1.
    - `h3_needed` (drop hDZX): D = {Z + u1, X + v1}, isotropic over F₂, c = 0, one leaf
      (id, 0, [Z, v1]). Then X = c + v1 on N, and PZ = PX = 1.
    - `reciprocity_needed` (drop β-preservation): D = {v1}, c = 0, one leaf with
      L(u0,v0,u1,v1) = (u0, v0, u1, v1 + v0) and rec [v1, u0]. This record commutes at the
      deadline, and its pullbacks are [Z + v1, X], so PZ = PX = 1.
  - **(c) `branch_clause_needed` is mislabelled.** It is not "the encoding-level form of the
    source's `adaptive.py` part 1 witness". In the encoding `run` contains the decision value, so a
    node reading Z reveals Z trivially. The source's witness makes a stronger point: the clause
    cannot be weakened to "the record determines the branch". Implement that witness:
    - D = {v1}, c = 0;
    - the node reads [Z];
    - `next z = leaf id (z • e_{v1}) [v1, X]`.

    State that a decoder of the **record values alone** (the suffix of `run`) gets PZ = PX = 1, and
    that the record determines the branch. Alternatively, keep the current control and delete the
    attribution.
  - **(d) Label `commuting_record_needed` trivial by construction**, as the source does.

- **R4.6 (conclusions, lines 268–274 and 301–302).**
  - Add `optimal_gain_eq`: `(∃ g, gain (PZ P g) = pZ P) ∧ ∀ g, gain (PZ P g) ≤ pZ P`, and the same
    for X. This is g_Z = p_Z in the source's gain form.
  - For the non-adaptive remark ((g_Z, g_X) ∈ {(1,0), (0,1), (0,0)} for a one-leaf protocol), and
    for the source's per-branch reading (Z-fixedness depends only on the branch), either formalize
    them (cheap from `cell_eq` and `const_iff_mem`) or add them to the not-formalized list at line
    301. At present neither list mentions them.

- **R4.7 ("Points the encoding changes", lines 304–320).** Add:
  - **(7)** β alternating (R4.1).
  - **(8)** The abstract encoding generalizes the source's setting: any V, and any nonempty affine
    set N with hDZX, not only V_S × N_E. The source's case is recovered by R4.4.
  - **(9)** `BranchClause` quantifies over every structurally reachable leaf, including value
    combinations that are not realized on N. This matches "every branch β that passes through that
    decision" when branches are read structurally. A reading over realized branches only reduces
    to this one by pruning unrealized subtrees, which leaves `run` unchanged on N.
  - **(10)** "Pairwise β-orthogonal" means distinct list positions; with (7) the diagonal is
    automatic.
  - **(11)** To point 3, add a sentence and repeat it in "What the kernel would certify" (line 293):
    the equalities g = p hold for decoders of (branch, record). For record-only decoders only the
    bound transfers, and the source's own witness shows the difference.

- **R4.8 ("Physical hypotheses not certified", lines 297–302).** Add:
  - that the phase space is a finite F_q vector space with affine dynamics (the wave-rule family);
  - that the observer's complete observation is (branch, record);
  - that the gain is identified with OI-SCALE-1's operational quantity;
  - that certification moves the mathematical layer only. The source stays an advisory analysis,
    one review "revise", corrections not re-reviewed, and the additive investigation stays
    concluded.

### L4: points 1–6 of the draft

- **Point 1** (affine maps, bijectivity unused): acceptable. With a nondegenerate form, ω-preservation
  already implies injectivity.
- **Point 2** (decision maps need no symplectic condition): acceptable. The source imposes (H1) only
  on maps to the deadline, and the proof uses only the pulled-back decision functionals.
- **Point 3:** acceptable, with R4.7 (11).
- **Point 4:** acceptable only with R4.1 and R4.4.
- **Point 5:** acceptable.
- **Point 6:** acceptable. The gain formula needs the uniformity of Z and X, which `prior_uniform`
  gives under R4.1.

### L4: optional

- An adaptive control with fractional gains, as the source's `adaptive.py` part 2 has:
  - D = {v1}, c = 0;
  - the node reads u1, which is uniform on N;
  - u1 = 0 leads to a leaf recording [u1, Z], and u1 = 1 to a leaf recording [u1, X].

  The gains are (½, ½), sum 1. This exercises the tree machinery.
- A countercontrol for R4.1: the non-alternating counterexample, with gains (1,1).
- `hq` in `theorem_G` is redundant, since a finite field has card ≥ 2.

### L4: checked

- The source's A1–A4, against the encoding.
- `OICopy1.pairing_of_mem_sup` and `span_pairing_zero` (signatures fit step 3 with
  S₁ = S₂ = W and J = span D).
- `mem_span_of_iInf_ker_le_ker`, which is already used in Copy1:284.
- By hand:
  - `cell_eq`, in both directions. `run` determines the path, because nodes contribute m values at
    path-determined positions. The branch clause makes decisions constant on N ∩ {W = c}.
  - Steps 2–4 under the encoding.
  - `PZ_le` and `PZ_attained`: gain(p + (1−p)/q) = p.
  - `theorem_G_mixture`: gain is affine and Σλ = 1.
  - The H1-bridge: (f∘L)♯ = L⁻¹ f♯.
  - The two counterexamples of R4.1.
  - The four witnesses of R4.5, by direct evaluation over F₂.
  - `bound_attained`: PX = ½ for every decoder.

### L4: not checked

- Compilation of the nested inductive `Proto`.
- The exact Mathlib names in the bridges.
- The source's Part C scripts and A5–A9.
- The Copy1 kernel build, which was reused and not rebuilt.
