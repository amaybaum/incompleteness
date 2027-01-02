# L7: Lean proof of the joint-question theorem for carriers of any finite size

*Research record by one AI participant, no second human reader. Nothing adopted.* Lean 4.33 with Mathlib.

## Answer
**The main theorem is fully proved in Lean.** No `sorry`, no `native_decide`, only the standard axioms (propext, Classical.choice, Quot.sound). No named input is left over: the two analytic inputs that could have been assumed are proved too. Koecher and Vinberg stays a citation and is not used in Lean.

> `L7.one_joint_question`. Let C be a closed, pointed, full cone in a finite-dimensional real space, u its total chance. Suppose every pure state has a question with premises E, R and G, where G is asked only for "is the first yes and the second no?". Then C is self-dual for a positive definite symmetric form, and homogeneous.

It is slightly stronger than the paper statement: "both yes" is not needed (shortcut of XD7, section 2a, checked here).

## Table
| Step | Lean name | File | Status |
|---|---|---|---|
| Input (i): a curve that follows a tangent operator stays in the cone | `Carrier.stay` | L7Cone | proved |
| Largest value at a pure state; no refusing test means a start | `Carrier.max_pure`, `Carrier.bipolar` | L7Cone | proved |
| Input (ii): bounded group gives trace 0; tr X² = 0 gives X = 0 | `Bdd.trace_zero` | L7Bounded | proved |
| 1 tangent step | `tangent` | L7Half | proved (as in D7) |
| 2 slices are tangent; 0 on V₁, z(x) on V₀ | `slice_flow` | L7Half | proved |
| 3 vanishing on V₁ and V₀ gives trace 0 | `trace_kill` | L7Half | proved |
| 3 partial trace is a flow (0,k,1); same k on both carriers | `avg_flow`, `same_k` | L7Half | proved |
| 3 k = ½ | `half` | L7Half | proved |
| 3 V = V₁⊕Z⊕V₀ and the flow keeps C; case Z = 0 | `filt_half`, `filt_flat` | L7Final | proved |
| Remark used in 4 and 5 | `Filt.rem1`, `Filt.rem0` | L7Spectral | proved |
| 4 every average is a sum of exclusive sharp answers, with sum of eᵢ = u | `spectral` | L7Spectral | proved |
| 5(a) trace orthogonality | `Filt.trace_orth` | L7Dual | proved |
| 5(b) linear map g ↦ T_g | `exists_T` | L7Dual | proved |
| 5(c), (d) symmetric form, β(e,h) = c h(a), c > 0 | `exists_form` | L7Dual | proved |
| 5(e), (f) from the flows alone | `selfdual_homogeneous` | L7Dual | proved |
| The theorem | `one_joint_question` | L7Final | proved |
| Control: the premises can be met with Z ≠ 0 | `premises_hold` | L7Example | proved (real two-level cone) |

## Premises as they stand in Lean
- `Carrier C u`: C closed, contains 0, closed under sums and non-negative multiples, spans the space; u > 0 on non-zero elements (so C is pointed). The space carries some norm; any finite-dimensional space has one.
- **T** is built in: `Test` means every linear functional that is never negative on C.
- **E, R, G** are the fields of `Question C u a e N`: e(a) = 1, 0 ≤ e ≤ u, the certain "yes" level is the line of a; no corner; N gentle. They are asked for every pure state a.
- N(x,y)f is linear in each place and lies in C for starts x, y and tests f. This is the statement that later separate tests never find negative chances. The three "left alone / does not occur" rules are as in the paper. "Alike" means: the same C, u and e on both sides.

## Check of the paper proof
**No wrong step and no missing assumption in sections 1 to 5.** These lines have to be added to the text; none changes a premise.
1. Step 2: L = 0 on V₁ needs step 1 with the roles exchanged (`right_yes`).
2. Step 3, exchanged carriers: from numbers one must return to a state left on the *second* carrier. This uses that a functional on tests, never negative on them, is a start (`Gentle.swap`, `bipolar`). It holds because C is closed and T holds.
3. Step 3, k is a scalar on Z: it follows directly. The partial trace over one carrier vanishes whenever z(x) = 0, so it is a multiple of 1. The tensor decomposition with gl₀ is not needed.
4. Step 3, case Z = 0: that x − e(x)a is a start needs a line. If a non-zero start y with a certain "no" exists, N(x,y)u is a positive multiple of it. If none exists, C is the line of a.
5. Step 4: Σeᵢ = u is easiest if one goes on with the rest of u after the rest of g is gone, adding terms with λ = 0.
Two places are simpler than in the paper:
- 5(d): the corners P₁XP₀ and P₀XP₁ vanish at once from tangency (e(y) = 0 gives e(Xy) = 0). No square-zero flow is needed.
- 5(f): a product of the single flows gives the symmetry. No commuting flows and no exponential are needed. For 5(c) only commutators with the generators S_e are used, so the Lie algebra of the whole group is not needed.

## Not proved in Lean
- Homogeneous and self-dual gives a Euclidean Jordan algebra (Koecher, Vinberg), and the list of types: citation.
- Section 6, S ≤ 2√2 for these carriers. Only the last inequality is in Lean (D7, `last_step`); the steps before it use the Jordan product.
- Section 7 and its repair by XD7. The converse (every Jordan cell meets G): only the real two-level cone is done here.
- Whether premises E, R, T, G are true of nature or natural. Lean says nothing on this.

## Strongest objection and recommendation
Lean checks the inference, not the premises. XD7's objection stands: given T, E, R, premise G is close to saying that every sharp question has a reversible filter. The formal proof makes the theorem safe, not better motivated. 
**Recommendation:** consolidate. Use the single question "first yes, second no" in the text, add the five lines above, and cite `one_joint_question`. Then stop this line.
*Rebuild:* `bash build.sh` (seven files, one process at a time, under two minutes).
