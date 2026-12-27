# LEAN-CONSOLIDATION (#914): theorem statements and physical scope, revision 2

Revision 0 had one independent non-author statement review: REVISE AND RE-REVIEW for L4, ACCEPT
WITH REQUIRED CHANGES for L1–L3. Revision 1 applied every required change. Its L4 statement
re-review and the result review, by a second independent non-author reviewer, returned ACCEPT WITH
REQUIRED CHANGES (`reviews/REVIEW-RESULT-r1.md`). This revision applies the required changes A-1 to
A-4, B-6 and the optional O-2. The statements are the compiled Lean statements in `lean/`, and each
theorem's full signature is its Lean text. This document gives each theorem's name, its content and
its label, and maps every review item to its resolution.

No premise is adopted and none is changed. Physical measurement sourcing remains NOT PASSED. A
kernel theorem certifies the stated mathematical implication only, not the physical validity of
its hypotheses (§A.47 item 5). No weighting over positions, times or events is derived, and
per-event weighting is not derived (owner ruling). Certification changes no source's review
status or scientific classification. The result reports each item in four separate columns:
kernel-checked, independently reviewed, paper-proved, unresolved.

Base: `main` at `8374dd4e38a32505fbacd774bb4f85d780f655c2`. Lean v4.33.0, Mathlib tag `v4.33.0`
(commit `db584cd6d46c92f209a44c0f1c829460d327499d`), as pinned by `verification/lean-mathlib/`.

Labels: **[core]** an approved target; **[bridge]** connects the encoding to the source's own
hypotheses; **[control]** a fail-capable control or countercontrol; **[aux]** a lemma used by the
others.

***

## L1. Spatial sampling of one configuration (`lean/SpatialSampling.lean`, imports `ReadinessBudget`)

**Source.** OBS-SAMPLE §3 items 1–2 (#914 comment 7630079255). Item 1 says that windows of F(x) are
functions of windows of x one step larger; item 2 states conservation for the sampled law on ℤ^d.
The backward-cone inequality for windows is RB-2a/RB-2b (`cone_budget`, `cone_budget_leap`) applied
to the sampled law. OBS-SAMPLE item 1 supplies its one-step locality premise. (R1.1)

**Setting.** Sites form a finite additive commutative group `ι`, standing in for ℤ^d (a periodic
torus). `Q` is a finite alphabet. `tr g x = fun i => x (i + g)`, and
`emp w x = marg w (fun g => tr g x)` is the law of the translate under the supplied weighting `w`.
`Equivariant Φ` means `∀ g x, Φ (tr g x) = tr g (Φ x)`.

| Name | Content | Label |
|-|-|-|
| `isLaw_emp` | `IsLaw w → IsLaw (emp w x)` | core |
| `emp_step` | for `Φ : Equiv.Perm (ι → Q)` equivariant, `emp w (Φ x) = push Φ (emp w x)`; any `w` | core |
| `equivSubgroup` | the equivariant permutations form a subgroup | aux |
| `emp_evolve` | `emp w ((Φ ^ t) x) = evolve Φ t (emp w x)`, `t : ℤ`; any `w` | core |
| `emp_relEnt_const` | `relEnt (emp w ((Φ ^ t) x)) (unif _) = relEnt (emp w x) (unif _)`; any `w` | core |
| `equivariant_iterate`, `emp_window_eq` | the window law at `t` is the image under `coneMap` of the sampled law's window on the backward cone | aux |
| `emp_window_cone` | for `G : CouplingGraph ⇑Φ` and `IsLaw w`: `relEnt (marg (emp w (Φ^[t] x)) (glob R)) (unif (Conf R Q)) ≤ relEnt (marg (emp w x) (glob (ball G R t))) (unif (Conf (ball G R t) Q))` | core |
| `emp_unif_shift` | `emp (unif ι) x (tr h y) = emp (unif ι) x y` | core |
| `leap_equivariant` | a slice rule commuting with translations gives `Equivariant (leap F)` | core |
| `emp_window_cone_leap` | for `ρ : Rule ι V` with `ρ.F` commuting with translations and `IsLaw w`: the inequality of `emp_window_cone` for `leap ρ.F` and the coupling graph `(leapFiniteRange ρ).toCouplingGraph` (statement as in review R1.3) | core |
| `emp_step_fails` | `ι = Q = ZMod 2`, `flip0` flips site 0: not equivariant, and at `y = (0, 1)` the left side of `emp_step` is `1/2` and the right side `0` | control |
| `emp_not_shift_invariant` | `ι = Q = ZMod 2`, `x = (1, 0)`, `w` the point mass at 0 (`IsLaw w` proved): `emp w x (tr 1 x) = 0` and `emp w x x = 1` (R1.5) | control |

**What the kernel certifies.** For one configuration sampled over positions with any fixed
weighting, a translation-equivariant bijection moves the sampled law by pushforward. The relative
entropy of the sampled whole-configuration law from uniform is constant in t. This is the
finite-volume analogue, not item 2's entropy-density deficit (R1.2). With `w` a law, every window's
departure at t is at most the departure of the sampled law on the window's backward cone at 0.
Only `emp_unif_shift` uses uniformity of `w`.

**Physical hypotheses not certified (R1.4).**
- translation equivariance of the rule (`hΦ`, `hF`). Ledger (xi) clause 1 states it "up to gauge";
  OBS-SAMPLE §0 records it as exact for the selected update;
- bijectivity of the update, the second-order form and the coupling graph: ledger (viii) and (xiii)
  and Main §3.3, as ReadinessBudget's header states for `cone_budget`;
- the reference class. A `w` supported on a subset of positions encodes a restricted reference class,
  and neither the class nor the weighting is derived (OBS-SAMPLE §1, §4);
- the weighting `w`, which is supplied. Reading ledger (iv)'s invariance clause as a sampling rule
  would give uniform `w`; that reading is itself a hypothesis. Per-event weighting is not derived
  (owner ruling);
- the periodic torus, which stands in for ℤ^d.

**Not formalized.** The ℤ^d frequency-limit form. Item 2's statement (entropy density of invariant
laws conserved by an invertible cellular automaton, C-ENV). The optional `emp_relEnt_ge` lower
bound. Item 3 (finitely supported seeds sample as vacuum). The bridge stating that the selected
update on (ZMod L)^d is `Equivariant`.

***

## L2. RC-REC (`lean/RCRec.lean`, imports `PostQMS2`)

**Source.** RC-REC sections 2–4 (#914 comment 7621876442). Reused: B1's `updT`, `hB1`, `x0`, `hv`,
`siteA`, `siteB`, `siteP`, `yA`, `yB`, `μB1`, `b1_table`, `b1_ns` (`PostQMS2`); `margB`, `IsLaw`
(`PostQM`).

| Name | Content | Label |
|-|-|-|
| `recSites_eq`, `recSites_card`, `siteA_mem_nbrsP`, `siteB_not_mem_nbrsP` | the six neighbours of P, the five non-wing ones; `siteB ∉ nbrsP` | aux |
| `b1_step_one` | the one-step state of B1's arrangement at every site | core |
| `b1_records_omega`, `b1_records_omega_recSites` | each neighbour of P (the five non-wing ones and A) holds ω at t = 1, decoded exactly by `dec` | core |
| `b1_beta` | `yB ω a 1 = (0, 1) ↔ ω = a` | core |
| `b1_sig_formula` | for every law ν of ω: `margB ν yB 0 1 (0,1) − margB ν yB 1 1 (0,1) = 2 ν(0) − 1` | core |
| `b1_sig_pointwise` | `margB ν yB a 1 (0, 1) = ν a`: P(β = 1 ∣ r, a) = P(ω = a ∣ r) | core |
| `cellLaw_eq`, `b1_cell_exposure` | conditioning μB1 on the (8,1,0) record value c ∈ {0, 2} gives a law, the point mass at ω = dec c, and signal +1 (c = 0) or −1 (c = 2) | core |
| `b1_record_readout_decodes` | `∃ d, ∀ ω a, d (rec810 ω) (yB ω a 1) = a`: the record together with B's readout at b = 1 determines a | core |
| `b1_readout_alone_blind` | `yB 0 0 1 = yB 1 1 1`: B's readout alone does not determine a on the pooled support | control |
| `b1_wing_record_blind` | B's own site holds `(0, 0)` at t = 1 for both ω | control |
| `b1_wing_cell_no_signal` | `b1_ns` for `μB1`. By `b1_wing_record_blind` the record at B's site takes one value on the support, so its cell law is `μB1` itself (a one-line inference, not a separate theorem) | control |
| `b1_A_local` | A's readout does not depend on b; a supporting fact from the source (§2, "A: local"), not a control (R2.2) | core |

**Physical hypotheses not certified.** That a cell of a pre-setting record at a non-wing site is a
legitimate conditioning event for no-signalling (H-REC-R, or the owner's complete-record criterion).
That cell weights do not depend on the settings ((xiv)). The arrangement itself (B1's fixed zeros,
kicks, herald). The access standard of RC-REC §4 (R2.1): the cell test counts the t = 1 value at
(8,1,0), which nothing in the arrangement retains, and including it is a standard, not a consequence
of the update. The classification (R2.1): the kernel does not certify RC-REC's classification
**Incompatible** (§6), which is conditional on (xiv), owner criterion (a)–(c) with formation open,
and H-REC-R or the complete-record criterion. Arrangement-relative, with no physical Bell claim.
The B1 investigation stays concluded.

***

## L3. Parity window obstruction (`lean/ParitySeed.lean`, imports `GraphParity`)

**Source.** ASSESS-REC r3 §3 parity lemma (#914 comment 7628750296).

**Setting (R3.2).** `mstep A x i = ((x i).2, (A *ᵥ cur) i − (x i).1)`: the second-order update with
matrix `A` and no on-site term. `BornGraph.step G = mstep (G.adjMatrix R)` (`step_eq_mstep`, `rfl`).
`torusS d L` is the neighbour sum of the selected rule on (ZMod L)^d: `torusS_mulVec` shows
`(torusS d L *ᵥ y) n = ∑_j (y (n + e_j) + y (n − e_j))`. For L even, `torusColour` is
n₁ + … + n_d mod 2. L = 2 is included; there the two axis neighbours coincide and `torusS` counts
the site twice.

| Name | Content | Label |
|-|-|-|
| `sep_step`, `sep_iterate`, `parity_zero_entry` | the graph form, on a proper 2-colouring | core |
| `msep_step`, `msep_iterate`, `mparity_zero_entry` | the same for any `A` with `A j k ≠ 0 → κ j ≠ κ k` | core |
| `mparity_adjacent_zero` | `A j k ≠ 0` ⇒ the current values at j and k are not both nonzero | core |
| `torusS_mulVec`, `torusColour_add`, `torusS_colour`, `torus_sep_step` | the selected rule on even (ZMod L)^d, every d, respects the parity colouring | core |
| `tv_ge_of_zero_entry` | a law on R × R with no weight on pairs whose entries are both nonzero is at TV ≥ (q−1)²/q² from uniform | core |
| `parity_window_tv` | any empirical two-layer site window, any finite family of (site, time) samples, any weighting: TV ≥ (q−1)²/q² (graph form) | core |
| `parity_torus` | the same for the selected rule on even (ZMod L)^d | core |
| `tv_push_le` | TV does not increase under a map | core |
| `window_tv_ge`, `mparity_window_ext_tv` | every sampled window `Wd → R × R` containing a site's pair: TV ≥ (q−1)²/q² from uniform on the window (R3.1) | core |
| `mparity_adjacent_tv` | the one-layer window on two coupled sites: TV ≥ (q−1)²/q² (R3.1) | core |
| `sep_fails_same_class` | a seed with both layers on one site is not parity-separated | control |
| `tv_bound_attained` | at q = 2 the bound 1/4 is attained | control |

**What the kernel certifies.** For every update matrix with no on-site term that couples only
sites of different colour, including the selected rule on (ZMod L)^d for every even L ≥ 2 and every
d: a seed whose layers lie on opposite colour classes keeps one entry of every site's pair zero at
every time, and two coupled sites never both carry a nonzero current value. Every empirical law of
a window containing a site's pair, or of the current values at two coupled sites, under any
weighting over any sites and times, is at TV ≥ (q − 1)²/q² from uniform. This holds exactly, for
every finite coefficient ring.

**Physical hypotheses not certified (R3.3).** The update is the selected linear rule with no on-site
term: A5, a named conditional assumption, at the α = 1 instance. The obstruction depends on S having
no self-term and fails for a rule with one. The observation map (site-resolution windows) is a
choice; the source leaves coarser maps **Unresolved**. The seed class (parity-separated) is a
hypothesis. Nothing is said about the excited sector, odd-L tori or ℤ^d.

***

## L4. Theorem G (`lean/TheoremG.lean`, `lean/TheoremGBridge.lean`, `lean/TheoremGControls.lean`, imports `Copy1`)

**Source.** #914 comment 7600653718, Part A, A1–A3: an advisory analysis with one review
("revise"); corrections applied, not re-reviewed. Step 3 is `OICopy1.pairing_of_mem_sup`.

### Encoding

- `K` is a finite field and `V` a finite `K`-vector space.
- `β : Dual K V →ₗ[K] Dual K V →ₗ[K] K` is a bilinear form on functionals. `Z`, `X` satisfy
  `hZX : β Z X ≠ 0`.
- `D : Finset (Dual K V)` with `hDD : ∀ d ∈ D, ∀ d' ∈ D, β d d' = 0`, and
  `hDZX : ∀ d ∈ D, β Z d = 0 ∧ β d Z = 0 ∧ β X d = 0 ∧ β d X = 0`. The prior is uniform on
  `supp D c = {v | ∀ d ∈ D, d v = c d}`, with `hN : (supp D c).Nonempty`.
- `Proto K V`:
  - `leaf L b rec`: branch map `x ↦ L x + b` to the deadline, recording `r (L x + b)` for `r ∈ rec`;
  - `node m L b f next`: reads `f i (L x + b)` and continues with `next` of the values.
- `run P x` lists every decision value along the path, then the record values.
- `Reciprocal β P`: at every leaf, `∀ f g, β (f.comp L) (g.comp L) = β f g`, and
  `∀ r ∈ rec, ∀ r' ∈ rec, β r r' = 0`.
- `BranchClause J P`: at every node, `(f i).comp L ∈ W ⊔ J` for every leaf span `W` below it, with
  `J = span D`.
- `succ D c P l g`: the success probability of the decoder `g : List K → K` for `l`.
- `pFix D c P l`: the weight of the cells in which `l` is fixed.
- `gain p = (q p − 1)/(q − 1)`, with `q = Fintype.card K`.

### Statements

The file and Lean text give each hypothesis list in full (R4.2). `λ` is not used.

| Name | Content | Label |
|-|-|-|
| `Proto.run_eq_iff` | step 1: points agreeing on `span D` have the same observation iff they agree on the leaf span of one of them | core |
| `mem_span_of_const`, `cell_eq_solutions`, `fixed_iff_mem` | step 2: `l` is fixed in the cell of `x ∈ N` iff `l ∈ leafOf P x ⊔ span D` | core |
| `not_both_fixed` | step 3: Z and X are not both fixed in any cell | core |
| `posterior_form` | in every cell the law of (Z, X) is uniform on its image, which has q or q² points | core |
| `posterior_line` | the image is `univ`, or `{z | ζ z₁ + ξ z₂ = k}` with `(ζ, ξ) ≠ (0, 0)` and `ζ • Z + ξ • X ∈ leafOf P x ⊔ span D` (R4.3) | core |
| `succ_le`, `succ_opt` | `succ ≤ p + (1 − p)/q`, attained | core |
| `gain_le`, `gain_opt`, `optimal_gain_eq` | `g_l ≤ p_l` for every decoder, with equality for the optimal one (R4.6) | core |
| `pFix_add_le` | `p_Z + p_X ≤ 1` | core |
| `theorem_G` | `gain (succ Z g) + gain (succ X g') ≤ 1` for every pair of decoders | core |
| `Comp`, `gain_mix`, `theorem_G_mixture` | components share K, V, β, Z, X; each carries its own `D`, `c`, `P`, `hN`, `hDD`, `hDZX`, `hR`, `hBC`; weights `w` independent of the phase point; the decoder may use the component index or not | core |
| `pFix_leaf`, `nonadaptive_corners` | a one-leaf protocol has optimal gains (1, 0), (0, 1) or (0, 0) (R4.6) | core |
| `prior_uniform` | with `hβ : ∀ f, β f f = 0`, hZX, hDD, hDZX and `hN`, every value of (Z, X) has `|N|/q²` preimages in `N` | bridge |
| `sharp`, `trans`, `trans_apply`, `sharp_eq` | the form `ω` transported to functionals: `trans ω hω f g = ω f♯ g♯` | bridge |
| `h1_bridge` | a linear map preserving a nondegenerate `ω` preserves `trans ω` on functionals | bridge |
| `trans_alt` | `trans ω` is alternating when `ω` is | bridge |
| `Symplectic`, `reciprocal_of_symplectic` | leaf maps preserving `ω` and records pairwise commuting at distinct list positions (`List.Pairwise`) give `Reciprocal (trans ω)` when `ω` is alternating | bridge |
| `omegaS`, `omegaV`, `omegaS_nondeg`, `omegaV_nondeg`, `omegaV_alt` | `ω_S(s, t) = κ (s₁t₂ − s₂t₁)` on K² with κ ≠ 0; ω = ω_S + ω_E on (K × K) × E | bridge |
| `sharp_extE`, `sharp_ZS`, `sharp_XS`, `h3_bridge`, `bracket_ZX`, `supp_extD` | functionals on V_E commute with Z, X and among themselves as under ω_E; `β Z X = −κ⁻¹`, which takes every nonzero value as κ does, so every source value of ω_S(Z, X) is covered; the prior set is V_S × N_E | bridge |
| `theorem_G_original` | the source's setting (R4.4), below | core |

`theorem_G_original` (in `TheoremGBridge.lean`):

```lean
theorem theorem_G_original (haE : ∀ e, ωE e e = 0) (D : Finset (Dual K E))
    (hD : (D : Set (Dual K E)).Pairwise (fun d d' => trans ωE hωE d d' = 0))
    (c : Dual K E → K) (hN : ∃ e : E, ∀ d ∈ D, d e = c d)
    (P : Proto K ((K × K) × E)) (hP : Symplectic (omegaV κ ωE) (omegaV_nondeg hκ hωE) P)
    (hBC : BranchClause (Submodule.span K ((extD D : Finset _) : Set (Dual K ((K × K) × E)))) P) :
    (∀ z : K × K, ((supp (extD D) (extc c)).filter
        (fun y => LinearMap.prod ZS XS y = z)).card * Fintype.card K ^ 2 =
        (supp (extD D) (extc c)).card) ∧
    (∀ x ∈ supp (extD D) (extc c),
      ((((cell (extD D) (extc c) P x).image (LinearMap.prod ZS XS)).card = Fintype.card K ∨
        ((cell (extD D) (extc c) P x).image (LinearMap.prod ZS XS)).card = Fintype.card K ^ 2) ∧
      ∀ z ∈ (cell (extD D) (extc c) P x).image (LinearMap.prod ZS XS),
        ((cell (extD D) (extc c) P x).filter (fun y => LinearMap.prod ZS XS y = z)).card *
          ((cell (extD D) (extc c) P x).image (LinearMap.prod ZS XS)).card =
          (cell (extD D) (extc c) P x).card) ∧
      ((cell (extD D) (extc c) P x).image (LinearMap.prod ZS XS) = univ ∨
        ∃ ζ ξ k : K, (ζ, ξ) ≠ (0, 0) ∧
          ζ • ZS + ξ • XS ∈ leafOf P x ⊔
            Submodule.span K ((extD D : Finset _) : Set (Dual K ((K × K) × E))) ∧
          (cell (extD D) (extc c) P x).image (LinearMap.prod ZS XS) =
            univ.filter (fun z : K × K => ζ * z.1 + ξ * z.2 = k))) ∧
    (∃ g, gain (K := K) (succ (extD D) (extc c) P ZS g) = pFix (extD D) (extc c) P ZS) ∧
    (∀ g, gain (K := K) (succ (extD D) (extc c) P ZS g) ≤ pFix (extD D) (extc c) P ZS) ∧
    (∃ g, gain (K := K) (succ (extD D) (extc c) P XS g) = pFix (extD D) (extc c) P XS) ∧
    (∀ g, gain (K := K) (succ (extD D) (extc c) P XS g) ≤ pFix (extD D) (extc c) P XS) ∧
    pFix (extD D) (extc c) P ZS + pFix (extD D) (extc c) P XS ≤ 1 ∧
    ∀ g g' : List K → K, gain (K := K) (succ (extD D) (extc c) P ZS g) +
      gain (K := K) (succ (extD D) (extc c) P XS g') ≤ 1
```

The section variables are as follows:
- `κ : K` with `hκ : κ ≠ 0`, the coefficient of the vector form `ω_S`; the functional bracket of
  (Z, X) is `−κ⁻¹` (`bracket_ZX`);
- `ωE : LinearMap.BilinForm K E`, nondegenerate (`hωE`), on a finite `K`-space `E`;
- `ZS`, `XS` are the coordinates of `V_S = K × K`, extended by zero;
- `extD D` and `extc c` extend `D` and `c` by zero through the projection to, and the inclusion of,
  `E`.

### Controls (R4.5)

The common setting is `K = ZMod 2` and `V = K⁴` with coordinates `(u0, v0, u1, v1)`, `Z = v0` and
`X = u0`. `β` is the form `u0 ∧ v0 + u1 ∧ v1` on functionals,
`β f g = f e0 g e1 − f e1 g e0 + f e2 g e3 − f e3 g e2`. Each control proves, as conjuncts, that
every hypothesis other than the one it drops holds: `BranchClause`, `hDD` and `hDZX` (vacuous for
`D = ∅`) and `hN`. Every control except `diagonal_needed` also proves that `β` is alternating;
`diagonal_needed`'s form is non-alternating by design. `h2_needed`, `h3_needed`,
`reciprocity_needed` and `commuting_record_needed` prove `p_Z = p_X = 1`, hence optimal gains (1, 1)
by `gain_opt`. `branch_witness` proves success 1 for record-only decoders, not `p = 1`.

| Name | Dropped hypothesis | Witness | Label |
|-|-|-|-|
| `h2_needed` | hDD | D = {u1, v1}, c = 0, one leaf (id, 0, [Z + v1, X + u1]) | control |
| `h3_needed` | hDZX | D = {Z + u1, X + v1}, c = 0, one leaf (id, 0, [Z, v1]) | control |
| `reciprocity_needed` | β-preservation (H1); the record commutes at the deadline | D = {v1}, c = 0, one leaf with L = (v1 ↦ v1 + v0), rec [v1, u0] | control |
| `branch_witness` | the branch clause | D = {v1}, c = 0, the node reads [Z], `next z = leaf id (z • e_{v1}) [v1, X]`. Decoders `gZ`, `gX` of the record values alone (the suffix of `run`) give `succ = 1` for Z and X, and gains summing to 2; the record determines the branch (R4.5(c)) | control |
| `commuting_record_needed` | (H4) | one leaf recording [Z, X]; trivial by construction | control |
| `diagonal_needed` | the diagonal of `Reciprocal` | the non-alternating form `β' f g = f e0 g e0`, `Z = X = u0`, one leaf recording [u0]: `List.Pairwise` holds and `p = 1` | control |
| `bound_attained` | none | one leaf recording [Z]: p_Z = 1, p_X = 0 | control |

### Points the encoding changes

1. **Affine maps, not bijections.** Bijectivity is not used. With a nondegenerate form, preserving ω
   already implies injectivity (used in `h1_bridge`).
2. **Decision maps carry no symplectic condition**, only the branch clause on pulled-back decision
   functionals.
3. **The observation includes the decisions.** The equalities g = p (`gain_opt`) hold for decoders
   of (branch, record). For record-only decoders only the bound transfers; `branch_witness` shows
   the difference when the clause fails.
4. **(H3)** enters as `hDZX` with the abstract `N`. `h3_bridge` derives `hDZX` and the prior set
   `V_S × N_E` from the direct sum. `theorem_G_original` states, in the source's terms, prior
   uniformity, the posterior form in every cell (uniform on the plane or on a line
   `ζ Z + ξ X = k`), attainment and optimality of `p_Z` and `p_X`, `p_Z + p_X ≤ 1` and the bound for
   every decoder pair (A-1).
5. **Finite field** in place of the prime field: a generalization.
6. **Gains.** The gain formula assumes (Z, X) uniform under the prior, which `prior_uniform` proves
   under alternation.
7. **Alternation of β (R4.1).** `theorem_G`, `posterior_form` and their lemmas hold for every
   bilinear β, because `Reciprocal` and `hDD` quantify over all pairs, the diagonal included. The
   review's counterexample (non-alternating β, record [Z] with β Z Z ≠ 0) violates `Reciprocal`'s
   diagonal clause; `diagonal_needed` is its kernel form and shows that this clause is needed.
   `prior_uniform` carries `hβ`. For the transported symplectic form the diagonal is automatic
   (`trans_alt`), and `reciprocal_of_symplectic` derives `Reciprocal` from records that commute at
   distinct list positions.
8. **Generalized setting.** The abstract statements cover any V and any nonempty affine N with
   hDZX. `theorem_G_original` recovers the source's case.
9. **Structural branch clause.** `BranchClause` quantifies over every structurally reachable leaf,
   including value combinations not realized on N. A reading over realized branches reduces to this
   one by pruning unrealized subtrees, which leaves `run` unchanged on N; this reduction is a paper
   remark, not formalized (O-2).
10. **"Pairwise".** `Reciprocal` and `hDD` use all pairs, the diagonal included (point 7). `Symplectic`
    and `theorem_G_original`'s `hD` use distinct positions (`List.Pairwise`, `Set.Pairwise`), and
    alternation supplies the diagonal.
11. As point 3; see also the paragraph below (R4.7(11)).

**What the kernel certifies.** For any bilinear form β on functionals of a finite vector space over
a finite field, any Z, X with `β Z X ≠ 0`, any D and c with `hDD`, `hDZX` and a nonempty prior set,
and any protocol with `Reciprocal` and the branch clause: in every cell the posterior of (Z, X) is
uniform on the plane or on a line; the optimal gains are `p_Z` and `p_X`; `p_Z + p_X ≤ 1`; and
`g_Z + g_X ≤ 1` for every pair of decoders, also for mixtures. `theorem_G_original` reaches these
conclusions, with prior uniformity, under the source's hypotheses (H1)–(H4) and the branch clause,
through `h1_bridge`, `reciprocal_of_symplectic` and `h3_bridge`. The equalities g = p hold for
decoders of (branch, record); for record-only decoders only the bound transfers, and
`branch_witness` shows the difference when the branch clause fails.

**Physical hypotheses not certified (R4.8).**
- (H2) is COPY-1's H-ISO-glob, not adopted (it is violated by the SM paper's fixed-rest
  preparations).
- (H1) additive reciprocal dynamics.
- (H4) that the complete record is commuting functionals at the deadline.
- The branch clause and (H3).
- That the phase space is a finite F_q vector space with affine dynamics (the wave-rule family).
- That the observer's complete observation is (branch, record).
- That the gain is identified with OI-SCALE-1's operational quantity.

The theorem concerns the additive class only; it says nothing about non-additive rules, non-coset
ready laws or partial violations of its hypotheses. Certification moves the mathematical layer only: the
source stays an advisory analysis with one review ("revise") and corrections not re-reviewed, and
the additive investigation stays concluded.

**Not formalized.** The triangle-of-gain-pairs remark beyond the one-leaf corners. The per-branch
reading as a separate statement: `fixed_iff_mem` gives it at cell level, through `leafOf`, which
depends only on the branch. Proposition B, A4–A8 and Part B. The source's Part C scripts. The
fractional adaptive control.
