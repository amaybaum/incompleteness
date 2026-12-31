# Learning a joint answer and nothing more: complete proof

*Second reading of `depth/D7` by the coordinator, 31 December 2026, with the omitted steps filled in and a weaker premise. Found by the investigators of D6 and D7; attacked line by line in `reviews/XD7`, whose repairs and simplification are built in. Not checked by a human specialist. Nothing is adopted.*

**Lean.** The statement "C is self-dual and homogeneous" is fully proved in Lean from T, E, R and G (`one_joint_question` in `depth/D7/lean`, standard axioms, no assumed input), and one example shows that the premises can be met. Not in Lean: the theorem of Koecher and Vinberg with the list of types, the steps before the last line of section 6, and section 7.

## Setting

C is the closed, pointed, full cone of weighted states of a carrier, V its finite-dimensional space, u the total chance, V\* the averages, C\* the tests without negative chances. For a question e, F₁ and F₀ are the states with a certain "yes" and a certain "no", V₁ and V₀ their spans.

- **T.** Every element of C\* is a test.
- **E.** Every pure state a is the whole "yes" level F₁ (up to weight) of a question e, with e(a) = 1, 0 ≤ e ≤ u.
- **R.** For these questions there is no corner: a test that vanishes on F₁ and on F₀ is zero.
- **G.** Take two alike carriers and the same question e on both. "Is the first yes and the second no?" can be read gently: mixtures go to mixtures; separate tests afterwards never find negative chances; a start for which the answer is certainly "no" stays as it is. Only the "no" branch N is used: N(x,y)f is what is left on the first carrier if the second is then tested with f. For a certain "yes, no" the branch is 0.

Exchanging the names of the answers on the second carrier turns this into "are both answers yes?" for e and its negation. Sections 1 and 2 are written in that form, with F₁ and F₀ of the *second* carrier exchanged. The question "both yes" for e itself also suffices, by a longer route (`reviews/XD7`, section 2).

Not assumed, because it comes out: undoing, a scalar product. Not used: the joint state space, links, gradual time.

> **Theorem.** Under T, E, R and G the cone C is self-dual and homogeneous. Hence (Koecher, Vinberg) the carrier is described by a Euclidean Jordan algebra: real, complex or quaternionic quantum theory, a ball, the three-level octonionic cell, or a direct sum of these. Classical digits are the sums of one-level cells. For two ±1 questions on such a carrier and any partner, S ≤ 2√2.

## 1. Tangent step (Lean `tangent`)

Let f(y) = 0 for a start y ∈ C and a test f. Then N(x,y)f has a certain "yes", for all x ∈ C. *Proof.* If the first is certainly "yes", so is what is left: its chance of "no", as a function of y, is a test that vanishes on both levels of the second. Now x ↦ chance of "no" of N(x,y)f is a test. It vanishes for x ∈ F₁ by the first remark, and for x ∈ F₀ because there N(x,y)f = f(y)x = 0. By R it is zero. ∎

## 2. Flow (Lean `flow`)

Let z ∈ V\* vanish on V₁ and V₀. Put f(L_{z,x} y) = z(N(x,y)f). Then L_{z,x} = 0 on V₁ (step 1 with the carriers exchanged: what is left on the first is there certainly "no"), L_{z,x} = z(x)·1 on V₀, and f(L_{z,x}y) = 0 whenever f(y) = 0. By the standard criterion for maps tangent to a cone, exp(tL_{z,x}) maps C onto itself for all real t. So all L_{z,x} lie in 𝔤, the Lie algebra of the automorphisms of C. This holds for all x ∈ V by linearity.

## 3. The factor ½

*Exchanging the carriers.* N gives numbers for each start and test. A functional on tests that is never negative on them is a start, because C is closed and T holds. So the same numbers define what is left on the second carrier, and sections 1 and 2 apply to both (Lean `Gentle.swap`, `bipolar`).

By R, a mixture of inner points of F₁ and F₀ is an inner point s of C. Elements of 𝔤 that vanish on V₁ and V₀ fix s, so they generate a bounded group and have trace 0, on V and on the quotient Z = V/(V₁+V₀). Call their images on Z the space 𝔯.

N induces an operator B on Z⊗Z. By step 2, and since L_{z,x} vanishes on V₁ and V₀ if z(x) = 0, all slices of B over the first factor lie in 𝔯 up to multiples of one slice. So B = 1⊗M₂ + terms in gl₀(Z)⊗𝔯, with M₂ the normalised trace over the first factor. The same argument with the carriers exchanged gives B = M₁⊗1 + terms in 𝔯⊗gl₀(Z). Taking the normalised trace over the first factor in both forms: M₂ = k·1 with k = tr M₁/dim Z. In the same way M₁ = k·1.

So the first carrier has a flow with factors (0, k, 1) on (V₁, Z, V₀). On the second the roles of V₁ and V₀ are exchanged, so its flow has the factors (1, k, 0). Both lie in the same 𝔤, because the carriers are alike. Their sum minus the identity is (0, 2k−1, 0) (block triangular on V; only the trace matters). Its trace is 0, so k = ½. Hence V = V₁ ⊕ Z ⊕ V₀ and

$$S_e=(1,\tfrac12,0)\in\mathfrak g .$$

If Z = 0, then V₁ is one line and P₁y = e(y)a has no negative chances; nor has y − e(y)a (Lean `filt_flat`); f(y) = 0 gives f(P₀y) = 0, so the flow (1, 0) is tangent and lies in 𝔤. For large times the flow gives the projections P₁ and P₀, both without negative chances.

*A remark used below.* If a test f vanishes on V₁ or on V₀, or if f = u or f = e, then f = 0 on Z. *Proof.* f(x) ≥ 0 along the flow gives f(P_Z x) ≥ 0 for all x ∈ C when f vanishes on one level; so f∘P_Z is a test that vanishes on both levels, and R gives 0. For e and u − e this applies directly, hence also for u.

## 4. Every average is a sum of sharp answers

Add a multiple of u so that g > 0 on all states. Let g be largest, on states of weight 1, at the pure state a₁, with question e₁. Along the flow of e₁ the inequality g(x_t) ≤ g(a₁)u(x_t) gives g(P_Z x) ≤ 0 for all x ∈ C. So −g∘P_Z is a test that vanishes on both levels, hence 0. Therefore g = λ₁e₁ + g∘P₀, with g∘P₀ ≥ 0 and zero at a₁. Repeat with g∘P₀ and its largest value λ₂ > 0, reached at a₂. Since λ₂e₂ ≤ g∘P₀, e₂(a₁) = 0, so by the remark e₂ = e₂∘P₀, and the rest is again unchanged under P₀. From g₃(a₃) = g₃(P₀a₃) ≤ λ₃(1 − e₁(a₃)) follows e₁(a₃) = 0, and so on. The aᵢ are independent, so the process ends:

$$g=\sum\lambda_ie_i,\qquad e_i(a_j)=\delta_{ij},\qquad \sum e_i=u .$$

By the remark e₁∘P₀⁽²⁾ = e₁, since e₁(a₂) = 0. The last equation holds because g ≥ εu, so the rest of u is 0 when the rest of g is 0. A test has all λᵢ = g(aᵢ) ≥ 0.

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

**Two more premises.** *P1:* a pair of alike carriers is again a carrier W that meets T, E, R and G; separate tests are tests of W, and u ⊗ u is its total chance. *P2:* separate questions fix the joint state (local tomography), and products of pure states are pure.

> **Corollary.** Then every carrier is a direct sum of complex quantum systems (one-level cells included, so classical digits remain).

*Proof.* By the theorem W is a Jordan cell or a sum of such. Let a₁ … a_R be sharp states of the carrier with Σe_k = u, and p_kl the question of the pure state a_k ⊗ a_l in W.
- *Product answers are the sharp ones.* e_k ⊗ e_l has its largest value 1 at a_k ⊗ a_l, so p_kl ≤ e_k ⊗ e_l by section 4. For fixed y, x ↦ p_kl(x ⊗ y) lies below a multiple of e_k. The ray of e_k is extreme, so it is a multiple of e_k; the same holds in y. With P2, p_kl = e_k ⊗ e_l.
- *The corner of one cell.* Take a simple cell of rank r ≥ 2 and dimension d with total u_i, and let W_i be the states of W with u_i ⊗ u_i certain. This is the corner of a sum of r² sharp answers. A test of the form h ⊗ g with h zero on the cell vanishes there, so W_i lies in V_i ⊗ V_i. It contains the products of the cell's pure states, which are connected and span. So W_i is one simple cell of rank r² and dimension d².

A simple cell of rank r and type b has dimension d = r + b·r(r−1)/2, with b ∈ {1, 2, 4} for r ≥ 4, also 8 for r = 3, and any b ≥ 1 for r = 2.
- r = 2: (2+b)² = 4 + 6b′ with b′ ∈ {1, 2, 4} has only the solution b = b′ = 2.
- r ≥ 3, b = 1: r + 3 = 2b′(r+1) has no solution. b = 4: 8r = b′(r+1) has none with b′ ∈ {1, 2, 4}. b = 8, r = 3: 729 = 9 + 36b′ gives 20. b = 2: b′ = 2 fits for every r. ∎

`own/dims_own.py` confirms the count for alike cells up to rank 59. For unlike cells some other numbers fit by accident, so the statement is made for alike ones. Results of this kind are known under other premises ([Barnum and Wilce](https://arxiv.org/abs/1202.4513), [van de Wetering](https://arxiv.org/abs/1801.05798)).

A shorter hint in the same direction comes from the review of D6: a state left after "not both yes" is itself certain for "not both yes", so a second reading must change nothing. With P2 this already excludes real two-level cells (`reviews/XD6`, Lean `not_separate`), but not quaternionic ones, so it does not replace P1.

## What it says and what it does not

- *In words:* suppose every pure state has a sharp question without corners, all tests exist, and for each such question one can learn from two alike carriers whether "first yes, second no" holds, and nothing more. Then the carriers are of quantum type or classical, and correlations stay at or below the quantum limit.
- *The converse holds* (paper and numbers, `reviews/XD7`): every cell of the list passes, as far as separate starts and separate tests see. So, given T, E and R, premise G says the same as "every such question has a flow with the factors 1, ½, 0 that keeps the state space". Such filters are the usual way to Jordan algebras. The new part is only that G yields them.
- *Each premise is needed for the full conclusion.* Without G: two discs glued at a point. Without R: a box with a blunted question, S = 4 possible. Without E: a digit value beside a box, S = 4 possible. Without T: a hexagon with the disc's tests, not self-dual, though S ≤ 2√2.
- It is a condition on **every** carrier. No need of observers for it is known: they can read each carrier and combine the notes.
- The theorem does not separate quantum from classical, nor complex quantum theory from the other cells of the list. With P1 and P2 only complex quantum theory and classical parts remain.
- E, R, T and finite dimension are extra assumptions.
- *Neighbours in the literature:* homogeneous self-dual cones as the way to Jordan algebras, and filters as the way to such cones, are well known (Alfsen and Shultz; Iochum; Wilce; van de Wetering). The use of the joint question for the flow was not found in the papers looked at. That is no proof of novelty.
