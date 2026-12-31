# Learning a joint answer and nothing more: complete proof

*Second reading of `depth/D7` by the coordinator, 31 December 2026, with the omitted steps filled in and a weaker premise. Found by the investigators of D6 and D7. Not checked by a human specialist. Nothing is adopted.*

## Setting

C is the closed, pointed, full cone of weighted states of a carrier, V its finite-dimensional space, u the total chance, V\* the averages, C\* the tests without negative chances. For a question e, F₁ and F₀ are the states with a certain "yes" and a certain "no", V₁ and V₀ their spans.

- **T.** Every element of C\* is a test.
- **E.** Every pure state a is the whole "yes" level F₁ (up to weight) of a question e, with e(a) = 1, 0 ≤ e ≤ u.
- **R.** For these questions there is no corner: a test that vanishes on F₁ and on F₀ is zero.
- **G.** Take two alike carriers and the same question e on both. "Are both answers yes?" and "is the first yes and the second no?" can be read gently: mixtures go to mixtures; separate tests afterwards never find negative chances; a start for which the answer is certainly "no" stays as it is. Only the "no" branch N is used: N(x,y)f is what is left on the first carrier if the second is then tested with f. For certain "yes, yes" the branch is 0.

Not assumed: undoing, a scalar product, the joint state space, links, gradual time.

> **Theorem.** Under T, E, R and G the cone C is self-dual and homogeneous. Hence (Koecher, Vinberg) the carrier is described by a Euclidean Jordan algebra: real, complex or quaternionic quantum theory, a ball, the three-level octonionic cell, or a direct sum of these. Classical digits are the sums of one-level cells. For two ±1 questions on such a carrier and any partner, S ≤ 2√2.

## 1. Tangent step (Lean `tangent`)

Let f(y) = 0 for a start y ∈ C and a test f. Then N(x,y)f has a certain "yes", for all x ∈ C. *Proof.* If the first is certainly "yes", so is what is left: its chance of "no", as a function of y, is a test that vanishes on both levels of the second. Now x ↦ chance of "no" of N(x,y)f is a test. It vanishes for x ∈ F₁ by the first remark, and for x ∈ F₀ because there N(x,y)f = f(y)x = 0. By R it is zero. ∎

## 2. Flow (Lean `flow`)

Let z ∈ V\* vanish on V₁ and V₀. Put f(L_{z,x} y) = z(N(x,y)f). Then L_{z,x} = 0 on V₁, L_{z,x} = z(x)·1 on V₀, and f(L_{z,x}y) = 0 whenever f(y) = 0. By the standard criterion for maps tangent to a cone, exp(tL_{z,x}) maps C onto itself for all real t. So all L_{z,x} lie in 𝔤, the Lie algebra of the automorphisms of C. This holds for all x ∈ V by linearity.

## 3. The factor ½

By R, a mixture of inner points of F₁ and F₀ is an inner point s of C. Elements of 𝔤 that vanish on V₁ and V₀ fix s, so they generate a bounded group and have trace 0, on V and on the quotient Z = V/(V₁+V₀). Call their images on Z the space 𝔯.

N induces an operator B on Z⊗Z. By step 2, and since L_{z,x} vanishes on V₁ and V₀ if z(x) = 0, all slices of B over the first factor lie in 𝔯 up to multiples of one slice. So B = 1⊗M₂ + terms in gl₀(Z)⊗𝔯, with M₂ the normalised trace over the first factor. The same argument with the carriers exchanged gives B = M₁⊗1 + terms in 𝔯⊗gl₀(Z). Taking the normalised trace over the first factor in both forms: M₂ = k·1 with k = tr M₁/dim Z. In the same way M₁ = k·1.

So 𝔤 contains, for each of the two carriers, a flow with factors (0, k, 1) on (V₁, Z, V₀). The question "first yes, second no" gives (0, k′, 1) for the first carrier and (1, k′, 0) for the second. The difference on the first carrier is (0, k−k′, 0); its trace is 0, so k = k′. The sum on the second minus the identity is (0, 2k−1, 0), so k = ½. Hence V = V₁ ⊕ Z ⊕ V₀ and

$$S_e=(1,\tfrac12,0)\in\mathfrak g .$$

If Z = 0 the flow (1, 0) is the slice over a start with a certain "yes" on one side, and nothing else is needed. For large times the flow gives the projections P₁ and P₀, both without negative chances.

*A remark used below.* If a test f vanishes on V₁ or on V₀, or if f = u or f = e, then f = 0 on Z. *Proof.* f(x) ≥ 0 along the flow gives f(P_Z x) ≥ 0 for all x ∈ C when f vanishes on one level; so f∘P_Z is a test that vanishes on both levels, and R gives 0. For e and u − e this applies directly, hence also for u.

## 4. Every average is a sum of sharp answers

Add a multiple of u so that g > 0 on all states. Let g be largest, on states of weight 1, at the pure state a₁, with question e₁. Along the flow of e₁ the inequality g(x_t) ≤ g(a₁)u(x_t) gives g(P_Z x) ≤ 0 for all x ∈ C. So −g∘P_Z is a test that vanishes on both levels, hence 0. Therefore g = λ₁e₁ + g∘P₀, with g∘P₀ ≥ 0 and zero at a₁. Repeat with g∘P₀ and its largest value λ₂ > 0, reached at a₂. Since λ₂e₂ ≤ g∘P₀, e₂(a₁) = 0, so by the remark e₂ = e₂∘P₀, and the rest is again unchanged under P₀. From g₃(a₃) = g₃(P₀a₃) ≤ λ₃(1 − e₁(a₃)) follows e₁(a₃) = 0, and so on. The aᵢ are independent, so the process ends:

$$g=\sum\lambda_ie_i,\qquad e_i(a_j)=\delta_{ij},\qquad \sum e_i=u .$$

The last equation holds because g ≥ εu, so the rest of u is 0 when the rest of g is 0. A test has all λᵢ = g(aᵢ) ≥ 0.

## 5. Self-dual and homogeneous

Let T_e be S_e acting on averages: T_e u = e. Let 𝔨 ⊂ 𝔤 be the elements with Ku = 0; they generate a bounded group.

*(a) tr(T_e K) = 0 for K ∈ 𝔨.* tr K = 0, so tr(T_eK) = ½(tr K₁₁ − tr K₀₀). The block K₀₀ is tangent to the cone F₀, and u(K₀₀y) = −e(Ky) = 0, because e(y) = 0. So it generates a bounded group and has trace 0. The same holds for K₁₁.

*(b) Linear map g ↦ T_g.* Let 𝔭 be the span of all T_e. If X ∈ 𝔭 and Xu = 0, then X ∈ 𝔨 and tr X² = 0 by (a). For a generator of a bounded group this means X = 0. So T_g is well defined by T_g ∈ 𝔭, T_g u = g; it exists for all g by step 4. Also 𝔤 = 𝔨 ⊕ 𝔭.

*(c) Symmetric form.* β(g,h) = tr T_{T_g h}. Since T_g h − T_h g = [T_g,T_h]u, the difference β(g,h) − β(h,g) is the trace of the 𝔭-part of a commutator, which is 0 because commutators and 𝔨 have trace 0.

*(d) Value.* Let h vanish on V₁ and V₀, and X = T_h. Split X under ad T_e into steps 0, ±½, ±1; each part lies in 𝔤. A part X₁ with step 1 satisfies X₁² = 0, so f + tX₁f is a test for every test f and all real t; the cone is pointed, so X₁ = 0. In the same way X₋₁ = 0. Comparing the V₁- and V₀-parts of Xu = h gives X₀e = 0 and X₀(u−e) = 0, so X₀ ∈ 𝔨 and tr X = tr X₀ = 0. For general h, T_e h = h(a)e + ½h∘P_Z, hence

$$\beta(e,h)=c_e\,h(a),\qquad c_e=\operatorname{tr}T_e=1+\tfrac12\dim Z>0 .$$

*(e) Self-dual.* β(g,g) = Σ cᵢλᵢ² > 0 for g ≠ 0. The map g ↦ β(g,·) sends g = Σλᵢeᵢ to Σcᵢλᵢaᵢ. So tests go to states, and every pure state a = β(e,·)/c_e is reached. Hence it maps C\* onto C.

*(f) Homogeneous.* By the remark T_{eᵢ}eⱼ = δᵢⱼeᵢ. So exp(ΣtᵢT_{eᵢ})u = Σe^{tᵢ}eᵢ. By step 4 every inner point of C\* has this form. ∎

## 6. The value S

Let A₀, A₁ be ±1 questions (A² = 1) and ρ Alice's state. Each question of Bob splits ρ into two parts, so S ≤ ρ(|A₀+A₁|) + ρ(|A₀−A₁|). With c = A₀∘A₁, −1 ≤ c ≤ 1, the squares are 2 + 2c and 2 − 2c. They are functions of the same element, and √(2+2c) + √(2−2c) ≤ 2√2 (Lean `last_step`). Unsharp questions are mixtures of sharp ones. ∎

## 7. Corollary: pairs as carriers

**Two more premises.** *P1:* a pair of alike carriers is again a carrier that meets T, E, R and G. *P2:* separate questions fix the joint state (local tomography), and products of pure states are pure.

> **Corollary.** Then every carrier is a direct sum of complex quantum systems (one-level cells included, so classical digits remain).

*Proof.* By the theorem the pair is a Jordan cell or a sum of such. Take an irreducible cell of rank r ≥ 2 in the carrier and a like copy. Its pure states form a connected set, so the products lie in one summand of the pair, and by P2 they span the space of dimension d². So that summand has dimension d². The products of the r sharp answers add up to u ⊗ u, and each belongs to one pure state, so its rank is r². A simple cell of rank r and type b has dimension d = r + b·r(r−1)/2, with b ∈ {1, 2, 4} for r ≥ 4, also 8 for r = 3, and any b ≥ 1 for r = 2.
- r = 2: (2+b)² = 4 + 6b′ with b′ ∈ {1, 2, 4} has only the solution b = b′ = 2.
- r ≥ 3, b = 1: r + 3 = 2b′(r+1) has no solution. b = 4: 8r = b′(r+1) has none with b′ ∈ {1, 2, 4}. b = 8, r = 3: 729 = 9 + 36b′ gives 20. b = 2: b′ = 2 fits for every r. ∎

`own/dims_own.py` confirms the count for alike cells up to rank 59. For unlike cells some other numbers fit by accident, so the statement is made for alike ones. Results of this kind are known under other premises ([Barnum and Wilce](https://arxiv.org/abs/1202.4513), [van de Wetering](https://arxiv.org/abs/1801.05798)).

A shorter hint in the same direction comes from the review of D6: a state left after "not both yes" is itself certain for "not both yes", so a second reading must change nothing. With P2 this already excludes real two-level cells (`reviews/XD6`, Lean `not_separate`).

## What it says and what it does not

- *In words:* if of two alike carriers one can learn a joint answer and nothing more, for the question belonging to each pure state, then the carriers are of quantum type or classical, and correlations stay at or below the quantum limit.
- It is a condition on **every** carrier. No need of observers for it is known: they can read each carrier and combine the notes.
- The theorem does not separate quantum from classical, nor complex quantum theory from the other cells of the list. With P1 and P2 only complex quantum theory and classical parts remain.
- E, R, T and finite dimension are extra assumptions.
- *Neighbours in the literature:* homogeneous self-dual cones as the way to Jordan algebras, and filters as the way to such cones, are well known (Alfsen and Shultz; Iochum; Wilce; van de Wetering). The use of the joint question for the flow was not found in the papers looked at. That is no proof of novelty.
