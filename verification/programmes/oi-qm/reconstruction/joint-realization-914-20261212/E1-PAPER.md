# E1 paper input for the joint realization theorem

[Claude’s original record on #914](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7651122860) was posted on 12 December 2026 at 11:55:52 UTC. The text below preserves that record verbatim through the review appendix, omitting the automated posting footer. The review digest in the record identifies the pre-correction text. The cited E1 plan digest records provenance. The [restricted paper](https://github.com/amaybaum/incompleteness/blob/484a366c21eb1b3522ff8d8e3e7e62d42c8fddeb/verification/programmes/oi-qm/reconstruction/ordered-detector-914-20261212/RESULT.md#L1) is preserved separately by #1909.

The Lean proof uses the coefficient rows under the first-contact assignment. The physical interpretation, pointer argument, comparison of complete records and alternative assignment remain paper analysis.

---

## #914 | Accepted paper result: outcome-dependent first-contact rotation in the #1909 comparison

Owner `amaybaum` in the coordinating session, 12 December 2026, received by 11:53 UTC. Verbatim:

> I accept the independently reviewed scientific result, subject to confirming that the fourteen post-review wording corrections are non-substantive. No additional full review is required.
>
> Post the result on Issue #914 and coordinate with Codex on the unified diamond–disk formalization.
>
> Preserve explicitly:
>
> - The necessary and sufficient coefficient condition and constructive attainment.
> - The first-contact assignment as a definitional restriction, not a physically derived property.
> - Agreement through order g².
> - The absence of additional classical-bit-conditioned operations at contact one.
> - The operational indistinguishability of readout back-action and coherent pointer control within the tested interface.
> - The distinction between mathematical attainment, idealized operational realization and physical sourcing.
>
> The alternative assignment and the proposed distinguishing experimental arm should also be preserved as scientific findings.

The confirmation the acceptance is subject to was given by the result reviewer and is recorded at the end of this comment. This follows the [provisional observation](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7649961212) and bears on the [formalization proposal](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7649840101). The plan was approved for execution by the owner in the same session; its text is not on GitHub and is identified by the digest below. Nothing here changes #1909 or any repository file, and no Lean was written.

**Independent non-author result review: ACCEPT WITH NITS**, on the text with SHA-256 `ca04d3f276a159042f612b75627dced1ee38d570a62694fd47aaa45ff639b4a5`; its fourteen wording corrections are applied here, and the same reviewer confirmed the corrected text non-substantive against the reviewed one; three label fixes from that confirmation are also applied. Paper analysis under the plan with SHA-256 `28775ff0264f0daf9cb0ed8293b15cec12e47ed0a6b007a89097d286b2ec0c88`, executed 12 December 2026 from 11:24 UTC within its 60-minute cap. No simulation, no Lean, no premise, no repository change. The accepted #1909 result (`RESULT.md` at commit `484a366c21eb1b3522ff8d8e3e7e62d42c8fddeb`, "the accepted result" below) is an input and is unchanged.

**Goal link (§A.47).** Quantum reconstruction under #914. Decide whether the diamond `|C| + |J| <= sqrt(AB)` of #1909 persists when the first-contact instrument is enlarged to class E1.

## Verdict

**Match of every ideal recorded arm and record law on the whole disk (Revision 1 interface, order `g^2`)**, for class E1 under the stated arm assignment. All author-side controls passed; the second-route and sign control passed in the result review (section 6). Three levels, kept apart:

| Level | Finding |
|---|---|
| Mathematical attainment | Established on paper. For E1 the coefficient condition is `A, B >= 0` and `C^2 + J^2 <= AB`, necessary and sufficient, with an explicit finite witness at every point. The diamond is the slice `c = 0`. |
| Operational realization, within the supplied idealized interface | Established on paper, conditionally. One pointer qubit, one coupling at contact one and one readout realize the instrument through order `g^2`, up to a global phase, with no conditional pulse and no extra port. One law and one set of gains reproduce every Revision 1 arm mean, and hence every recorded joint law, through order `g^2`. Conditional on the first-contact assignment, which is a protocol extension. |
| Physical sourcing | Not established. The quantum detector, the pointer and its preparation, a coupling with adjustable axis, the kick law, the gains and the ideal interface are supplied model inputs. Physical measurement sourcing remains **NOT PASSED**. |

This is a statement about E1 through order `g^2`. It is not a statement about arbitrary classical mechanisms, finite coupling strength, extra ports or OI. The accepted criterion for the square-root instrument stands.

## 1. Class and assignment

E1 changes one element of the Revision 1 rival: `K_{y,u} = M_y exp[-i g (u + c y) X]`, with `M_y` the positive square root of `(I + y g m X)/2`, `x = m/2`, one fixed real `c`. The pre-drawn centered pair `(u, v)` with moments `U, V, W`, the bit `y`, and the return `exp[-i s g (v + b y) Y]` are as in Revision 1.

The whole of `K_{y,u}` is the first-contact instrument: present in the first-alone control, absent from the second-alone control, a phase under the scalar substitution. This assignment is a definitional extension of Revision 1 and not an established physical property. Section 5 shows that in the pointer realization there is no separate rotation to assign: the instrument is one interaction at contact one.

## 2. Reduction, bound and attainment (questions 1 to 3)

**Instrument.** All factors of `K_{y,u}` are functions of `X`, so `K^† K = (I + y g m X)/2` exactly and the effects sum to the identity exactly for `|g m| <= 1`. The map is completely positive by its Kraus form. The factors commute, so `K_{y,u} = exp(-i g c y X) M_y exp(-i g u X)`: the outcome-dependent rotation can follow the acquisition of the bit. Nothing in `K_{y,u}` depends on the late sign `s`. Remainder and moment conditions are those of section 2 of the accepted result.

**Reduction.** With `θ = u + c y` (appendix A1),

```
rho_y = (1/2) [ rho + g ( y x {X,rho} - i θ [X,rho] ) + g^2 ( x^2 + θ^2 ) D_X(rho) ] + o(g^2)
```

Summing over `y`, expanding the return and averaging the centered pair gives form (2) of the accepted result with

```
A = U + x^2 + c^2,    B = V + b^2,    C = W + b c,    J = - x b        (1')
```

**Upper bound.** Form (2) is `sum_jk Γ_jk ( F_j rho F_k - (1/2){F_k F_j, rho} ) - i [H, rho]` with `F = (X, sY)`, `H = -s C Z`, and matrix `Γ = [[A, C - iJ], [C + iJ, B]]` (appendix A2). For E1 this matrix is the real positive semidefinite `[[U, W], [W, V]]` plus the rank-one matrix of the vector `(x - i c, -i b)`. It is therefore positive semidefinite, which is `A, B >= 0` and `C^2 + J^2 <= AB`. The same follows from Cauchy-Schwarz for `alpha = x y - i (u + c y)` and `beta = v + b y`.

**Attainment.** For `B > 0`: `b = sqrt(B)`, `c = C/sqrt(B)`, `x = -J/sqrt(B)`, `V = W = 0`, `U = A - (C^2 + J^2)/B >= 0`, kick law `u = sqrt(U) ε` with one fair sign, `v = 0`. Substitution in (1') returns `(A, B, C, J)`. The constraint `|g m| <= 1` holds for `|g| <= sqrt(B)/(2|J|)`, and for all `g` when `J = 0`. For `B = 0` the disk forces `C = J = 0`; take `b = c = x = 0`, `U = A`, `V = 0`, with `u = sqrt(A) ε`, `v = 0`. Special cases: `A = 0` forces `C = J = 0` and gives `c = x = U = 0`; on the boundary `U = 0` and no kick noise is used; `J = 0` gives `m = 0`, a fair bit that carries no information and correlates the two rotations; `C = 0` gives `c = 0`, the #1909 rival.

## 3. Every Revision 1 arm (question 4)

Computed directly on the Bloch vector, one law and one set of gains throughout (appendix A3). Means through order `g^2`:

| Arm | E1 mean | Benchmark |
|---|---|---|
| Off | baseline; instrument and return disabled | same |
| First alone, `+Z`, read `Z` | `1 - 2 (U + x^2 + c^2) g^2` | `1 - 2 A g^2` |
| Second alone, `+Z`, fair substitute bit, both `s` | `1 - 2 (V + b^2) g^2` | `1 - 2 B g^2` |
| Both, prepare `rY`, read `X` | `4 r s (W + b c) g^2` | `4 r s C g^2` |
| Scalar drive `a`, fresh meter `+Z`, read `X` | `4 a s x b g^2` | `-4 a s J g^2` |
| Source-off meter calibration | no rival element enters | same |
| Both, prepare `±Z`, read energy | `p_down = (A + B - 2 s J) g^2`, `p_up = (A + B + 2 s J) g^2` | same |

Hence `[g^2] D = -4J = [g^2] R`, as in the accepted (4). Under the scalar substitution the conditional rotation is a phase and the bit law `(1 + y g m a)/2` is unchanged. If it were instead applied to the fresh meter, it would change the meter's `X` mean only beyond order `g^2` (at order `g^3` in each branch).

## 4. Record laws (question 5)

The interface is unchanged: one final binary readout per arm, the common policy, no intermediate port. Each readout law is `(1 ± μ)/2` for its mean `μ`, so the argument of section 5 of the accepted result carries over without change. Equal arm means give equal joint transcripts through order `g^2`. The remark there about an exported controller bit applies unchanged: the product of the bit with the meter output has mean `2 s g b + o(g)`, and a port exposing it has no specified counterpart on the benchmark.

## 5. Resources, and the origin and use of the controller bit (question 6)

**Pointer realization.** Pointer qubit with readout states `|y>`, `σ_z |y> = y |y>`, initial state `(|+1> + |-1>)/sqrt(2)`, coupling `exp(-i g X ⊗ G)` with `G = c σ_z - x σ_y`, projective readout of `σ_z`. With `ω = sqrt(x^2 + c^2)` (appendix A4), exactly,

```
<y| exp(-i g X ⊗ G) |init> = 2^{-1/2} [ cos(gω) I + (sin(gω)/ω) y (x - i c) X ]
```

Its effects are `(I + y (x/ω) sin(2gω) X)/2`, which agree with `(I + y g m X)/2` through order `g^2`. The operator equals `exp(i g^2 x c) K_{y,0}` up to `O(g^3)`: a global phase. (For `x = c = 0` the coupling is absent and the operator is `2^{-1/2} I`.) So the first-contact instrument of E1 at `u = 0` is, through order `g^2`, the single-pointer instrument with `G = c σ_z - x σ_y`, for all real `(c, x)`: the coupling axis lies anywhere in the plane orthogonal to the pointer's initial axis. The #1909 square-root instrument is, through order `g^2`, the direction `G = -x σ_y`. The kick `exp(-i g u X)` is applied in addition, as in Revision 1.

**Consequences for the bit.**

- Origin: the pointer readout at contact one, as in the accepted result's own pointer example.
- Accessibility: the classical value is needed only by the return at contact two, as in #1909. It is not needed at contact one.
- Use: one use, by the return. In this realization the outcome-dependent rotation arises from the single pointer interaction; no operation conditioned on the classical bit is applied at contact one. Through order `g^2`, acting on the pointer's initial state and up to the global phase, the same interaction can equally be written as the square-root measurement coupling followed by a rotation coherently controlled by the pointer's readout variable; the interface does not distinguish the two descriptions. A separate conditional pulse is an alternative realization; it would need the bit within contact one and would use it twice, and it is not required.
- Ports and records: none beyond the Revision 1 interface.

**Energy ledger**, detector units `Δ g^2`, mean change: first contact `-(U + x^2 + c^2) z`, of which `-U z` is the random rotation, `-x^2 z` the acquisition and `-c^2 z` the rotation component of the pointer interaction; second contact `-V z - b^2 z - 2 s x b`, unchanged. `C` does not enter the detector energy. The pointer, its preparation and reset, the kick pair, the stored bit, the substitute bit and the commanded rotations are charged as in the accepted result; operating and reset costs remain unspecified, and no source of the coupling or of feedback power is established.

## 6. Controls

| Control | Outcome |
|---|---|
| Reduction to the accepted case | Pass. At `c = 0`, (1') and every row of section 3 reduce to the accepted (1) to (4) and control table, and positive semidefiniteness of the residual covariance is the accepted (5). The pointer operator becomes the positive root of `(I + y sin(2gx) X)/2`, equal to the accepted `M_y` through order `g^2`. |
| Structural checks on the raw expansion | Pass. The order-`g^2` map annihilates the trace and preserves Hermiticity; the matrix of its dissipative part in `(X, sY)` is positive semidefinite for all E1 parameters; the instrument is exactly normalized. |
| Counting control | Pass. Under the assignment `[g^2](p_down + p_up) = 2(A + B) = -([g^2] δZ_first + [g^2] δZ_second)`. Rotation in both single-contact controls: the right side is `2(A + B) + 2c^2`. In neither: `2(A + B) - 2c^2`. Both violate the identity whenever `c` is nonzero. |
| Moved variant | Satisfies the identity, as expected. See section 7. |
| Second route and sign control | Pass, in the result review. Exact series in `g` from the closed-form Kraus operators and an exact three-level field model, without form (2). Every arm agrees with the benchmark at `A = B = 1`, `C = J = 3/5`; at the reviewer's point `x = 1/3`, `b = -2`, `c = 1/2`, `U = 5/4`, `V = 17/16`, `W = -7/8` (`C = -15/8`, `J = 2/3`); at a point with `C` and `J` both negative; and at the #1909 admission witness for `c = 0`. |

## 7. What the Revision 1 controls do not fix

Every two-contact arm of Revision 1 depends on `A + B`, `C` and `J` only. Within the Revision 1 arm list `A` and `B` are separated only by the single-contact controls, whose content for a rival depends on which contact each element is assigned to. The variant with the conditional rotation assigned to the return satisfies every Revision 1 arm relation (the accepted (3), (4) and the counting identity) with identified coefficients `A' = U + x^2`, `B' = V + b^2 + c^2`, `C`, `J`, which can lie outside the benchmark disk (`U = V = W = x = 0`, `b = c = 1` gives `A' = 0`, `C = 1`), where no benchmark exists to compare with. It is excluded by the definition of E1, not by any Revision 1 arm. A two-contact arm outside the Revision 1 interface would separate the two: by the accepted (3), preparing and reading `X` gives `-2B`, and the result review found that preparing and reading `Y` gives `-2A`, in agreement with the E1 assignment and not with the variant. The disk as an upper bound is therefore a statement about the reduced map, and about the controls only under the assignment. On the reduced map it holds for any completely positive reduced detector map whose expansion is `rho + g^2 L_s + o(g^2)` with `L_s` of form (2): the order-`g^2` coefficient of a family of completely positive maps starting at the identity is conditionally completely positive, which for form (2) is positive semidefiniteness of `Γ`. This standard fact is used here without proof. For E1 in the pointer realization there is one interaction at contact one and nothing to reassign; choosing that realization is itself a choice.

## 8. Admission

Chia and Wiseman, arXiv:1102.3098, read in its HTML version: Eq. (42) is the feedback master equation, stated there to hold with "no assumptions" on the Hamiltonian, the measured operators and the feedback operators beyond Hermiticity, and Eq. (43) rewrites it with the single Lindblad operator `c - i M f`. The measurement-and-feedback part of E1 has this structure with measured operator `x X` and feedback operator `c X + s b Y` at unit efficiency: section 2 gives the vector `(x - i c, -i b)`. E1 carries in addition the classical kick covariance and the ordering term `-s C Z`. The feedback structure is therefore established, and this result is a specialization of it to the two finite kicks, the binary instrument, the substitution controls and the pooled records, which the parts read do not treat. Section V of the source and the two 1993 to 1994 papers were not read verbatim. No priority claim.

## 9. For the formalization decision

At coefficient level and under the stated assignment, for Codex's decision:

1. `fits_iff_moments'`: for E1 the four controls are equivalent to (1').
2. `joint_realization_iff'`: existence of a positive semidefinite residual covariance and real `x, b, c` satisfying (1') is equivalent to `A >= 0`, `B >= 0`, `C^2 + J^2 <= AB`, with the finite witness of section 2.
3. The accepted `joint_realization_iff` as the case `c = 0`, so that the pair of statements locates the diamond in the restriction `c = 0`.

The instrument expansion, the pointer realization, the arm assignment and the record argument remain paper inputs.

## Appendix: derivations

**A1. Branches.** `(I + εX)^{1/2} = (1 - ε^2/8) I + (ε/2) X + O(ε^3)`, so `M_y = 2^{-1/2}(I + y g x X - (1/2) g^2 x^2 I)`. With `exp(-i g θ X) = I - i g θ X - (1/2) g^2 θ^2 I`, `K = 2^{-1/2}[I + g (y x - i θ) X + g^2 κ I]`, `κ = -(x^2 + θ^2)/2 - i y x θ`. In `K rho K^†` the imaginary part of `κ` cancels and `|y x - i θ|^2 = x^2 + θ^2`, giving the displayed `rho_y`. The return acts as `σ -> σ - i s g β [Y,σ] + g^2 β^2 D_Y(σ)`, `β = v + b y`. Using `(1/2) sum_y (u + c y)^2 = u^2 + c^2`, `(1/2) sum_y β y x = b x`, `(1/2) sum_y β (u + c y) = u v + b c`, `(1/2) sum_y β^2 = v^2 + b^2`: order `g` is `-i u [X,rho] - i s v [Y,rho]`, which averages to zero; order `g^2` is `(x^2 + u^2 + c^2) D_X + (v^2 + b^2) D_Y - s (u v + b c) [Y,[X,rho]] - i s x b [Y,{X,rho}]`.

**A2. Dissipative matrix.** With `XY = iZ`: `-sC [Y,[X,rho]] = sC (X rho Y + Y rho X) + i s C [Z,rho]` and `i s J [Y,{X,rho}] = -i s J (X rho Y - Y rho X) + s J {Z,rho}`. The matrix `Γ` above gives cross terms `s[(C - iJ) X rho Y + (C + iJ) Y rho X]` and anticommutator term `s J {Z,rho}`. The remainder `i s C [Z,rho]` is `-i[H,rho]` with `H = -s C Z`; it is the ordering term of the two successive rotations and is present in the benchmark as well.

**A3. Bloch vector.** For `rho = (I + r_x X + r_y Y + z Z)/2`: `D_X` sends `(r_x, r_y, z)` to a change `(0, -2 r_y, -2 z)`, `D_Y` to `(-2 r_x, 0, -2 z)`; `[Y,[X,rho]] = -2 r_y X`; `i [Y,{X,rho}] = 2 Z`. First alone: `δz = -2 A z`. Second alone with the fair substitute bit: `δz = -2 (V + b^2) z`. Both, `rY`: `δ<X> = 4 s C r`. Both, `±Z`: `δ<Z> = -2 (A + B) z + 4 s J`, so the flip masses are `A + B ∓ 2 s J`. Meter: `exp(-i φ Y)` sends `+Z` to `X` mean `sin 2φ`, `φ = s g (v + b y)`, with `E[y | a] = a g m`, giving `2 a s m b g^2 = 4 a s x b g^2`.

**A4. Pointer.** `G^2 = (x^2 + c^2) I`, so `exp(-i g X ⊗ G) = cos(gω) - i (sin(gω)/ω) X ⊗ G`. With `σ_y |+1> = i |-1>`: `<y|init> = 2^{-1/2}` and `<y| G |init> = 2^{-1/2} y (c + i x)`. Hence the displayed operator. To order `g^2` it is `2^{-1/2}[(1 - g^2 ω^2/2) I + g y (x - i c) X]`, and `K_{y,0} = 2^{-1/2}[(1 - g^2 ω^2/2 - i g^2 x c) I + g y (x - i c) X]`, which differ by the factor `1 - i g^2 x c`.

## Independent result review

**ACCEPT WITH NITS**, by an independent non-author reviewer (Claude agent, result review), 12 December 2026, on the text with SHA-256 `ca04d3f276a159042f612b75627dced1ee38d570a62694fd47aaa45ff639b4a5`. No finding changed a coefficient, a table value or the verdict row. All fourteen wording findings are applied above. The same reviewer then compared the reviewed and corrected texts and returned **CONFIRMED NON-SUBSTANTIVE**, with three label fixes, also applied.

Second route, from the reviewer's report. Method: exact closed-form 2x2 Kraus operators for the rival, an exact three-level field model `B_j = |w_j><0| + |0><w_j|` for the benchmark, exact series in `g` with rational arithmetic; form (2) and the appendix were not used. Coefficients of `g^2`, equal for rival and benchmark in every arm:

| Arm | Point (i): `A = B = 1`, `C = J = 3/5` | Point (ii): `A = 29/18`, `B = 81/16`, `C = -15/8`, `J = 2/3` |
|---|---|---|
| First alone, `+Z`, read `Z` | -2 | -29/9 |
| Second alone, `+Z`, read `Z`, both `s` | -2 | -81/8 |
| Both, `rY`, read `X`, at `r s = +1` | 12/5 | -15/2 |
| Scalar drive, meter read `X`, at `a s = +1` | -12/5 | -8/3 |
| `p_down` at `s = +, -` | 4/5, 16/5 | 769/144, 1153/144 |
| `p_up` at `s = +, -` | 16/5, 4/5 | 1153/144, 769/144 |
| `D` and `R` | -12/5 | -8/3 |

Point (i) uses `b = 1`, `c = 3/5`, `x = -3/5`, `u = ±sqrt(7)/5`, `v = 0`. Point (ii) was chosen by the reviewer: `x = 1/3`, `b = -2`, `c = 1/2`, kick law `(u, v) = (1, -1)` with probability 1/2, `(-2, 1/2)` with 1/6, `(-1/2, 5/4)` with 1/3. The transverse and scalar arms change sign with `r s` and `a s`. Two further points also matched in every arm: one with `C` and `J` both negative, and the #1909 admission witness at `c = 0`.

Not checked by the reviewer: the cited literature, the accepted diamond criterion beyond the `c = 0` arm values, finite `g` and remainder bounds, nonideal records.

Plan SHA-256 `28775ff0264f0daf9cb0ed8293b15cec12e47ed0a6b007a89097d286b2ec0c88`; one independent non-author plan review, ACCEPT WITH NITS after one revision.
