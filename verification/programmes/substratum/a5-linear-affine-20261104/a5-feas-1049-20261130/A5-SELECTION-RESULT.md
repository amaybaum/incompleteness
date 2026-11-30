# A5 feasibility (#1049): result of the bounded selection round

**Standing: §4c steps 2 and 3, and the selected candidate's prediction commit, under plan revision 6 as frozen for selection. Model-written. Joint check (sha256 `88233695abc4e2796e752f3446879071647f938c9f9ebdc6e708099460e77efd`): the list, every D1 to D7 result and the selection of S1 confirmed; P-S1 not credited (§4); revision 1 applies its text corrections.** A joint independent check of the plan and this result follows (§7, S0c). Nothing is adopted; the selected rule is a test object, not a premise. Freeze, execution and retirement are not authorized.

- **Inputs.** The candidate list `A5-SELECTION-LIST.md` (sha256 `80fc62d0f8bb111368dc7abcff50a38d8930754a467cf61d5c7b5834c830e8a9`) and the plan, revision 6 (sha256 `fc8eb2752867ed2bc8037a798e4212f8db2241f9cf3ee6307f802c2bbbac81d9`), both at `8b9f93ab`.
- **Method.** Every check is by paper argument from the definition. No computation of any kind was run: no script, no exact check, no Q-B, K5, K6, K7, prediction or Q-C quantity.
- **Notation.**
  - q = 2ⁿ.
  - ⟦v⟧ ∈ {0, …, q − 1} is the canonical representative; ⟨r⟩ ∈ [−q/2, q/2) is the centred representative.
  - One step is x(t + 1)_i = F_i(x(t)) − x(t − 1)_i.
  - In the D3 arguments, f(u, a, b) is the second-slice output at site i as a function of the previous value u at i and the current values a, b of two neighbours j ≠ k. Every other input is 0.

## 1. Checks D1 to D7

| | S1 max | S2 max + min | S3 upper-half count | S4 pair-product sum | S5 SM:112 rule |
|-|-|-|-|-|-|
| D1 | PASS | PASS | PASS | PASS | PASS |
| D2 | PASS | PASS | PASS | PASS | **FAIL** |
| D3 | PASS | PASS | PASS (n ≥ 3) | PASS | not needed |
| D4 | PASS | PASS | PASS (reading stated) | PASS | **FAIL** |
| D5 | PASS | PASS | PASS | **FAIL** | PASS |
| D6 | PASS | PASS | PASS | PASS | PASS |
| D7 | PASS (K = 1) | PASS (K = 2) | PASS (K = 6) | **FAIL** | PASS (K = 2) |
| Admissible | yes | yes | yes | no | no |

**D1.** All five are in the (xiii) form over ℤ/q, hence bijective, with inverse x(t − 1) = F(x(t)) − x(t + 1). S5 is in that form, with F_i = x_{L(i)} + x_{R(i,x)}.

**D2.**
- S1 to S4: each F_i reads the six nearest neighbours only, is symmetric in them (hence translation-invariant and cubic-symmetric), and does not read x_i.
- S5: it is defined on a one-dimensional ring, reads the next-nearest site i + 2, and treats left and right asymmetrically. **FAIL.**

**D3.** The proof route is the joint review §3.2 argument. If the rule were in `AFF_*`, or in its site-dependent version, for some abelian group, then f would be σ(h₀(u) + h₁(a) + h₂(b)) with σ injective. Hence f(x, b) = f(x′, b) would imply f(x, b′) = f(x′, b′) for x = (u, a). A witness that violates this proves non-membership.
- **S1.** f(u, a, b) = max(⟦a⟧, ⟦b⟧, 0) − u. Then f(0, 0, 0) = 0 = f(1, 1, 0), but f(0, 0, 2) = 2 ≠ 1 = f(1, 1, 2). This holds for every n ≥ 2. **PASS.**
- **S2.** With the other four neighbours at 0, min = 0, so f is the same as for S1, and the same witness applies, for every n ≥ 2. **PASS.**
- **S4.** f(u, a, b) = ab − u. Then f(0, 0, 0) = 0 = f(0, 1, 0), but f(0, 0, 1) = 0 ≠ 1 = f(0, 1, 1), for every n ≥ 2. **PASS.**
- **S3.** f(u, a, b) = g(a) + g(b) − u, with g(v) = [⟦v⟧ ≥ q/2], is separable, so the witness route does not apply. A coset argument is used instead.
  - Under an affine map in site-wise coordinates, site i's output, as one neighbour's pair varies with everything else fixed, ranges over a coset of im(A_ij). For S3 it takes exactly 2 values, so |im(A_ij)| = 2.
  - As all six neighbour pairs vary, the output ranges over a coset of K = Σ_j im(A_ij), a sum of six subgroups of order 2. So |K| is a power of 2.
  - S3's output then takes the values S − u_i for S ∈ {0, …, 6}: 7 distinct values when q ≥ 8. Seven is not a power of 2, a contradiction.
  - **PASS for every n ≥ 3, n = 16 included.** At n = 2, 7 values collapse to 4 and the argument is silent; D3 at n = 2 is not shown.

**D4.**
- S1 and S2 contain no neighbour sum.
- S4 is written as Σ_{j<k} x_j x_k, a sum of products. No α Σ x_j enters.
- **S3.** It is written as Σ_j [⟦x_j⟧ ≥ q/2], a count over neighbours of an indicator, not α Σ x_j. Reading adopted: D4 bars the linear neighbour sum of the values, composed, rounded or divided; it does not bar every sum over neighbours. Under this reading S3 PASSES. The joint check may take the stricter reading, under which S3 fails D4. The selection below does not depend on S3.
- **S5.** F_i = x_{L(i)} + x_{R(i,x)} is the α = 1 neighbour sum, with a state-dependent right neighbour. **FAIL.**

**D5.** Two states that agree mod 2^m have outputs that differ mod 2^m exactly when F differs mod 2^m, because the u parts agree. The cases below hold for every 1 ≤ m < n, n = 16 included.
- **S1.** Take neighbour values (2^m, 1, 0, …) and (0, 1, 0, …). These agree mod 2^m, while max = 2^m ≡ 0 against 1. **PASS.**
- **S2.** With the other four neighbours 0, min = 0, and the same pair works. **PASS.**
- **S3.** Take one neighbour at q/2 against q/2 − 2^m, which agree mod 2^m. The counts differ by 1, which is nonzero mod 2^m. **PASS.**
- **S4.** An integer-coefficient polynomial site map preserves every level (audit §4.2, [EA], reviewed): states that agree mod 2^m give values of F that agree mod 2^m. **FAIL.**
- **S5.** Take x_{i+1} = 0 against 2^m, with x_{i+2} = 1. The selected neighbour changes, and the outputs differ by 1 mod 2^m. **PASS.**

**D6.** No candidate has a free constant. S3's threshold q/2 is fixed by the definition. Each candidate's dependence on the canonical representative set (§1 of the list) is part of its definition, not a parameter. **PASS for all.**

**D7.** The background is c = 0. With max|y| ≤ q/8, a negative deviation −w (1 ≤ w ≤ q/8) has ⟦·⟧ = q − w ≥ 7q/8, and a non-negative deviation has ⟦·⟧ ≤ q/8.
- **S1.** If some neighbour deviation is negative, the maximum is attained at the negative one of smallest magnitude, and ⟨F⟩ = −(that magnitude). Otherwise F is the largest deviation. Either way |⟨F(y) − F(0)⟩| ≤ max|y|. **PASS, K = 1.**
- **S2.**
  - All neighbours non-negative: 0 ≤ F ≤ 2max|y|.
  - All negative: F ≡ −(min|y| + max|y|).
  - Mixed: F ≡ (smallest non-negative) − (smallest negative magnitude).

  Each case is bounded by 2max|y| < q/2. **PASS, K = 2.**
- **S3.** F counts the negative neighbour deviations, an integer from 0 to 6. It is 0 when no neighbour deviation is negative; otherwise max|y| ≥ 1 and F ≤ 6max|y|. **PASS, K = 6.**
- **S4.** Take two neighbours at a = 2^{⌊(n−2)/2⌋} and the rest 0, so F = a² ≤ q/4 < q/2 and ⟨F⟩ = a². Then a²/max|y| = a grows without bound in n, so no K independent of q exists. **FAIL.**
- **S5.** |⟨F⟩| ≤ 2max|y|. **PASS, K = 2.**

## 2. Preference order on S1, S2 and S3

1. **Additional named hypotheses (§3 count).** All three are in the ledger's (xiii) form with A5 dropped, and none adds a hypothesis. Each uses the canonical representative order as part of its definition, equally. **Tie.**
2. **Primitive count.** The reading fixed here: primitives are counted with their arities (binary +, −, ×, ⊕, ∧, ∨, comparison, min, max; unary ¬, rotation, floor division by a constant), and an n-ary max or min is written as n − 1 binary occurrences.
   - S1: 5 (max).
   - S2: 5 (max) + 5 (min) + 1 (+) = 11.
   - S3: 6 (comparison) + 5 (+) = 11.

   If instead an n-ary max, min or sum counts once, the counts are 1, 3 and 7. **S1 is first under either reading.**
3. and 4. Not reached.

## 3. Outcome

**Selected: S1, the neighbour maximum.** x(t + 1)_i = max_{j∼i} ⟦x_j(t)⟧ − x(t − 1)_i mod 2ⁿ, on ℤ³ with the six nearest neighbours; the plan's member is n = 16.
- **Excluded:** S4 (D5, D7) and S5 (D2, D4).
- **Admissible but not selected:** S2 and S3.
- No criterion was relaxed, and no candidate was added.
- S1 is a test object only. Owner, quoted: "A failed candidate must not be interpreted as evidence against nonlinear dynamics in general."

**Recorded for the joint check.**
- S1 depends on the declared order of the representatives. This is the representational dependence A5-PHYS records (MS1; PM6(6b): an order on ℤ/q is a declared choice). X-NL's Q-B interface uses the same kind of choice.
- S1's stated motivation (order covariance of F) is stated, not verified. As for X-NL's (m3), it applies to F, not necessarily to the complete step with the (xiii) subtraction.

## 4. Prediction commit for S1, before any further computation

**P-S1 (a real conserved local quantity).** For S1 at d = 3, there exists a real-valued density ρ on the window W of the two-slice state such that Σ_i ρ(x around i) is exactly conserved by one step on the torus and is not constant on the torus's phase space (ρ is not a constant plus a telescoping difference).
- **Parameters, fixed now.**
  - n ∈ {2, 3}: windows 1 × 1 × 1 and 2 × 1 × 1.
  - n = 4: window 1 × 1 × 1.
  - Torus side L = 5, as in ENERGY-INV.
  - The n = 16 member: by paper argument only, where one is available.
- **Interface.** The conserved sum is read as the shell energy E of GR:58's counting step (the H-count first-law clause). Its observable counterpart is the exact conservation of energy in isolated systems (an established result, §A.24 raw/direct class). S1 was not selected to reproduce this result: it was selected by primitive count (§2).
- **Tolerance.** Exact; there is no numerical tolerance.
  - Presence is decided by an exact local-current certificate of the ENERGY-INV D5 kind.
  - Absence at a window is decided by an exact rank certificate of the ENERGY-INV E1 kind, at the windows above.
- **Countercontrol.** The exact linear rule with α = 3⁻¹ mod 2ⁿ, a unit. ENERGY-INV T2 (owner-accepted, off `main`) gives NONE-IN-CLASS for it at d = 3, every finite range. The prediction therefore concerns a quantity the linear rule gets wrong (§6, second bullet).
- **Distinguishing requirement.**
  - *Against the linear rule:* stated above.
  - *Against R_q and X-NL:* no derivation is available. R_q has no polynomial invariant of degree ≤ 2 in the instances computed (SM:294), which does not exclude other densities. X-NL has none on record. The difference is therefore verified at S3, at the same windows. If R_q or X-NL also has a non-constant conserved density there, P-S1 is not credited toward O3 (§4c).
- **Reject test.** S1 is rejected if P-S1 holds at some of the fixed (n, window) cells and its negation at others.
- **Not a near-tautology of mixing.** P-S1 claims an exact invariant, not randomization. It is not implied by S1's definition or by its selection property.
- **Disclosed weakness.**
  - No reasoned expectation that P-S1 holds is available: it is a risky prediction, and its negation is equally possible.
  - The distinguishing requirement is argued only against the linear rule.
  - The joint check decides whether this satisfies §4c's "states why the predicted quantity should differ". If it does not, P-S1 is not credited, and O3 is unreachable through S1.

**Correction before any computation (revision 1).** The joint check found the original statement ("a non-constant real-valued density ρ ... such that Σ_i ρ ... is exactly conserved") trivially true for every rule, through telescoping densities such as ρ = h(v_i) − h(v_{i+ê₁}). The statement above is corrected to require a sum that is not constant on phase space. No computation had been run, so this corrects the statement and does not adjust it after testing.

**Joint check ruling.** P-S1 is not credited toward O3: the commit states no reason for a difference from R_q or X-NL (§4c), the reject test is not a working test for an existence claim over nested windows, and the GR:58 reading does not single out energy among conserved quantities. P-S1's content is tested in Q-C step C2 as a real conserved quantity, without credit.

S1 relocates the representational dependence rather than removing it: A5 needs a declared group on the alphabet, while S1 keeps the declared group ℤ/q in the (xiii) subtraction and adds a declared order on the representatives (A5-PHYS PM6(6b)); its order covariance holds for F, not for the complete step (joint check §3). O3 is unreachable within the plan, and the verdict space at freeze is {O1, O2, inconclusive}. This result stands: no second search is started, and S1 is not changed (owner, c.7291778542).

No computation of any kind has been run on S1, S2, S3, S4 or S5.
