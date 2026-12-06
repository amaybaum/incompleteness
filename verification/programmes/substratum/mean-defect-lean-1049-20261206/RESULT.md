# MEAN-DEFECT-LEAN (#1049): result record

**Standing.** Execution of the unit in `PLAN.md` (posted on #1049, comment 7463405902; the file is
the posted text without its preamble and footer, sha256
`2a6cff4f4f0282e36a48167e36aa54f16199e51d7d19ddb44fc3da5690b8c915`). Lean module, kernel-checked,
with exact rational computations in `comp/`. The plan's one independent non-author review has not
yet been made. Nothing is adopted; no manuscript, posit ledger, registry or CI change.

- **Authority.** Owner `amaybaum`, recorded on #1049 (comment 7463428102, 2026-12-06T19:28:34Z) and
  on #914 (comment 7463427755, 2026-12-06T19:28:32Z), quoted: "Run MEAN-DEFECT-LEAN as posted on
  #1049: targets 1-5 with the stated decision rule and stop conditions, on a research branch, one
  independent review; no merge, no premise change."
- **Goal link (§A.47).** #1049 and #1236, observer-level amplitude mixing without microscopic
  linearity. The unit decides whether the first-moment obstruction to block linearity holds for
  every integer rule and which preparation laws evade it.
- **Base.** Branch from the BLOCK-TYP record head `bacc1015f593ab48d8b6bcaecf43c6efdea41c39`
  (`verification/programmes/substratum/block-typ-1049-20261206/`), which this record leaves
  unchanged.
- **Layers.** [kernel] Lean 4 v4.33.0 with Mathlib `v4.33.0`, no `sorry`, `admit`,
  `native_decide` or added axiom; each headline theorem's `#print axioms` lists exactly
  `propext`, `Classical.choice`, `Quot.sound`. Finite checks inside the module use kernel
  `decide`. [exact] Python with rational arithmetic, deterministic.
- **Premises.** None of the framework's premises is used. The rule studied in targets 3–5 is R_q
  in integer form, y(t+1) = G(S(t)) − y(t−1), S_i = Σ_{j∼i} y_j, G(s) = ⌊(s+1)/3⌋.

## 1. Verdict

Decision rule of `PLAN.md`, applied to what is proved:

- **generalizes**: targets 1 and 2 are proved [kernel], for one update under independent two-point
  offsets, every finite coordinate set and every d ≥ 2; target 1's equivalence over every field,
  its 1/d obstruction and target 2 over ℚ.
- **counterexample**: none. No rule or law refutes target 1 or 2. The layer-balanced rule `asym` is
  not one: it is not constant on the one-hot patterns, and target 2 asserts non-balance only for
  such rules. No law outside the classes of targets 3–4 with mean residual zero at every step was
  searched for.
- **undecided** (target 5): whether the step-2 sign change and decay persist at step 3 on the cubic
  lattice is open. The resisting term is the correlation, at step 3, between the two factors of
  ω^{S_i(3)} = ω^{Σ_{j∼i} G(S_j(2))} · ω^{−S_i(1)}. At step 2 the corresponding factors are
  independent, and the identity below follows. The exact step-3 cone is 2^63 configurations, so
  the stop condition (above about 2^24) parks it.

Verdict: **generalizes**, with target 5 **undecided** at step 3. For one update under independent two-point
offsets, the first-moment obstruction holds for every integer rule (target 1) and, on the diagonal,
for every rule constant on the one-hot patterns (target 2), R_q included, whose rule then depends
only on the number of raised neighbours. For R_q at step 1 under product laws, the
preparation laws that evade it are exactly those meeting target 3's criterion. Laws invariant under
a reflection keep the mean residual and the mean block error zero at every step.

## 2. Targets

| Target | Kernel names | Statement proved | Layer |
|-|-|-|-|
| 1 | `momPoly`, `aeval_momPoly`, `degreeOf_momPoly_le` | The first moment of an integer rule is the evaluation of an integer polynomial of degree at most 1 in each variable | kernel |
| 1 | `meanLinear_grid_iff_affine`, `meanLinear_all_iff_affine` | Mean-linearity c + Σ w_j f_j on a two-value grid of fractions (any two distinct values per coordinate), or on all fractions, holds iff F(S) = c + Σ_{j∈S} w_j on the cube; any field | kernel |
| 1 | `weights_int_of_meanLinear`, `no_meanLinear_inv` | For an integer rule the weights are w_j = G{j} − G∅ ∈ ℤ; no integer rule is mean-linear with a weight 1/d, d ≥ 2, on any such grid | kernel |
| 2 | `diag_eq_target_iff` | At a common fraction x, the first moment equals c + (n/d)x identically iff every layer sum is C(n,k)(c + k/d) (Bernstein basis independence) | kernel |
| 2 | `layerBalanced_of_infinite`, `card_zeroSet_le` | Agreement on any infinite set forces layer balance; without layer balance the defect vanishes at no more than n fractions | kernel |
| 2 | `not_layerBalanced_oneHot` | A rule taking one value on the n one-hot patterns is not layer balanced for any c when d ≥ 2 (n ≥ 1) | kernel |
| 2 | `mom_split`, `slope_update`, `slope_diag_ne_inv` | First order in the profile gradient, every integer rule: the first moment is affine in f_j with slope independent of f_j; on the diagonal the slope is a polynomial g of degree ≤ n − 1 with g(0) = G{j} − G∅ ∈ ℤ, so g ≠ 1/d and g(x) = 1/d at no more than n − 1 fractions | kernel |
| 2, control | `asym_not_oneHot`, `asym_layer`, `asym_diag` | X₀ + X₁ + (X₂ − X₃)(X₄ − X₅) on six coordinates is not one-hot constant, is layer balanced for d = 3, and has diagonal first moment 2x identically | kernel (`decide`) |
| 3 | `residual_eq` | G(s) − s/3 = −(2/(3√3)) Im ω^s, ω = e^{2πi/3} | kernel |
| 3 | `meanResidual_eq`, `meanResidual_eq_zero_iff` | For independent integer offsets with any finitely supported real laws ν_j, any number of neighbours, E r(Σ Y_j) = −(2/(3√3)) Im Π_j ν̂_j(ω); it vanishes iff Π_j ν̂_j(ω) is real | kernel |
| 3, control | `enumResidual_quarter`, `enumResidual_half`, `residueFormula_quarter`, `residueFormula_half` | Direct enumeration over 2^6 patterns (−15/512 at f = 1/4, 0 at f = 1/2) equals the formula's value | kernel (`decide`) |
| 4 | `mean_antisymm_eq_zero`, `mean_antisymm_iterate` | Abstract form: an observable odd under an involution R that commutes with the dynamics has zero mean at every step under any R-invariant finite weighting, in any vector space over a field of characteristic 0 | kernel |
| 4 | `step_refl`, `meanResidual_persist`, `meanBlockError_persist` | Any finite graph, any G with G(n_i k − S) = 2k − G(S): a joint law of (y(0), y(1)) invariant under y ↦ k − y gives zero mean of G(S_i) − α_i S_i (n_i α_i = 2) and zero mean block error P y(t+1) − (L P y(t) − P y(t−1)) (P, L linear, P(1) = 1, L(1) = 2) at every step | kernel |
| 4 | `roundG_refl`, `meanResidual_persist_Rq` | R_q satisfies the hypothesis for every k ∈ ℤ on every graph of degree six | kernel |
| 5 | `step2_char`, `step2_meanResidual`, `step2_decomp` | Independent slices, any graph and rule: E ω^{S_i(2)} = Φ_i · conj E ω^{S_i(0)}, Φ_i = E ω^{Σ_{j∼i} G(S_j(1))}; for R_q, E r(S_i(2)) = −(2/(3√3)) Im(Φ_i conj H_i) = −Re Φ · ρ₁ − (2/(3√3)) Im Φ · Re H, where ρ₁ is the step-1 mean residual for equal slice laws | kernel |

Target 5, exact [exact] (`comp/mean_defect_comp_output.txt`): on the cubic lattice, R_q, common
fraction f on both slices:

| f | E r(S(1)) | E r(S(2)) | Re Φ |
|-|-|-|-|
| 1/3 | 0 | −29056/3^17 | 0.0391 |
| 1/2 | 0 | 0 | 0.0733 |
| 2/3 | 0 | 29056/3^17 | 0.0391 |
| 1/4 | −15/512 | 23114667567/2^44 ≈ 1.314·10^−3 | 0.0366 |
| 1/8 | −1365/16384 | ≈ 1.844·10^−2 | 0.3373 |

At every listed f the step-2 value, computed from the enumerated law of Σ_{j∼0} G(S_j(1)) mod 3 and
the independent law of S_0(0) mod 3, equals the identity's prediction and its decomposition exactly;
this agreement checks the mod-3 Fourier algebra, and the countercontrol (§3 item 6) tests the
independence hypothesis.
The step-1 value equals direct enumeration, the residue formula and β₁(f) =
f(1−f)(2f−1)(3f−1)(3f−2).

## 3. What formalization exposed

1. **Two fraction values per coordinate suffice** (target 1). The plan's "all such laws" is not
   needed: mean-linearity on any grid {p_j, q_j}, p_j ≠ q_j, already forces affinity. The weight
   obstruction uses only the empty and one-hot patterns, and holds for every integer rule with no
   symmetry hypothesis. The only property of d used is 0 < 1/d < 1. The integrality is the standard fact that the multilinear coefficients of an integer function on
   the cube are integers, and target 2's diagonal form is the standard Bernstein (symmetrization)
   expansion in layer sums; the record's content is their application here and the kernel check.
2. **Only layers 0 and 1 carry the symmetric obstruction** (target 2). `not_layerBalanced_oneHot`
   uses only that the rule is constant on the one-hot patterns, not full O_h symmetry. The
   hypothesis cannot be dropped: `asym_diag` exhibits a non-symmetric, nonlinear rule with zero
   diagonal defect identically. Layer balance is decided by any n + 1 fractions.
3. **The gradient statement needs no symmetry** (target 2). For every integer rule the diagonal
   slope polynomial has an integer constant term. The first-order coefficient therefore differs
   from 1/d as a polynomial, and equals it at no more than n − 1 fractions.
4. **The residue criterion needs neither identical laws nor a two-point form** (target 3). It holds
   for any finitely supported integer law per neighbour and any number of neighbours. The criterion
      is the reality of one complex number. The identical-law form is BLOCK-TYP's
   β_w(f) = −(2/(3√3)) Im h_w(f)⁶, and the mod-3 Fourier calculation is that of EL-RESULT
   Proposition 10.
5. **Reflection persistence needs neither the lattice, translation invariance nor a window**
   (target 4). One hypothesis, G(n_i k − S) = 2k − G(S) with k ∈ ℤ, combines oddness and covariance.
   R_q meets it for all integers. The invariance required is of the joint law of both slices under
   the same reflection. Nonnegative or normalized weights are not needed.
6. **The step-2 identity rests on independence between slices** (target 5). With equal marginals
   but the zero-slice offset at each neighbour e copying the first-slice offset at 2e, the exact
   step-2 value departs from the identity's prediction (`comp/`, countercontrol: at f = 1/4, 61975851/2^37
   against 23114667567/2^44). At f = 1/3 the step-1 zero does not persist because the term
   Im Φ · Re H does not vanish. Where it occurs (f = 1/4, 1/8), the sign change at step 2 comes mainly from the factor −Re Φ,
   with 0 < Re Φ < 1 at every listed f.
7. **The step-2 pattern is not a general multi-step law.** On the complete graph K7 (degree six),
   R_q at f = 1/4 has exact mean residual −15/512, 0.0166, 0.0339, −0.0281, −0.0362 at steps 1–5
   (`comp/`). The sign changes at step 2, but the magnitude grows at step 3. This bears on K7 only.
   The cubic-lattice question stays open.

## 4. Controls

- Lean: `asym_diag` (necessity of the one-hot hypothesis); `enumResidual_*` against
  `residueFormula_*` (target 3 against direct enumeration). Changing −15/512 to −14/512 makes the
  kernel check fail. Every headline theorem's `#print axioms` shows no `sorryAx`.
- Exact (`comp/mean_defect_comp.py`):
  - step 1: three-way agreement;
    - step 2: identity and decomposition, exact (an algebra check under independence, §2);
  - countercontrol with correlated slices: disagreement, as the independence hypothesis requires;
  - step-3 cone count;
  - target 4 on K7: zero mean residual and zero mean block error at steps 1–5 for the invariant law
    f = 1/2, and nonzero values for f = 1/4.

  On K7, with P the average over all sites and L = 2, the block error equals the site-averaged
  residual, so the two series coincide there.

## 5. Stop conditions

- Counterexample to target 1 or 2: not hit.
- Target 5 enumeration beyond about 2^24 configurations: hit at step 3. The cone of S_0(3) has 44
  first-slice and 19 zero-slice sites, 2^63 configurations. Step 2 needed 2^19, reduced by
  convolution of residues mod 3. No transfer scheme within the threshold was found for step 3.
- Need for a new premise: not hit.

## 6. Open items

- Step 3 on the cubic lattice: sign and magnitude of E r(S(3)), and whether an identity controls
  the correlation term named in §1.
- The plan's escape-class statement is proved for step 1 and product laws (target 3). For all
  steps it is proved for reflection-invariant laws (target 4). Laws outside both classes with zero
  mean residual at every step were not searched for.
- The fluctuation half of gap G1 has no Lean formulation (as stated in the plan).


Review: one independent non-author review returned REVISE (minor); its fixes are applied in this record.

## 7. Recipe

Plain `lean` v4.33.0, run from `verification/lean-mathlib`, with `LEAN_PATH` listing the
`.lake/build/lib/lean` directory of every package under `verification/lean-mathlib/.lake/packages`
(Mathlib `v4.33.0` and its dependencies, already built); no `lake build` or `lake update`:

    LEAN_PATH=<package build directories, colon-separated> \
      lean ../programmes/substratum/mean-defect-lean-1049-20261206/lean/MeanDefect.lean

Expected: no errors, and 27 `#print axioms` lines, each `[propext, Classical.choice, Quot.sound]`.
The check takes under a minute.

From `comp/`:

    python3 -I mean_defect_comp.py | cmp - mean_defect_comp_output.txt

Expected: no output (byte-identical), in a few seconds.

Files (sha256):

- `lean/MeanDefect.lean`: `cbcfee0eb6f079f2e73b9bd8f052f067aa6e5f3688b1bad61f75c61c982dfe41`
- `comp/mean_defect_comp.py`: `5cc32f88b867db6bcca6d19d499a6991251673660700e0cb2f9dd705b98f8fb9`
- `comp/mean_defect_comp_output.txt`: `47c8af0213fdaa27242d4eb99617ed1531e94ba5a2d93e8692a04b19fbb8dde8`
