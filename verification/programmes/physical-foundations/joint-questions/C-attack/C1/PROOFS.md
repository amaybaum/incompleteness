# C1: proofs on paper

**World T (network theorem).** *Carriers:* states fill the ball, every question and every turn is allowed. *Sources:* any single preparation, linked pairs, and triples W = (Π − ε)/(4 − 8ε). Here Π is the sum of the four sharp events (z,−z,x), (−z,x,z), (x,z,−z), (−x,−x,−x) at places A, B, C. *Acts:* any single question; the full comparison (XX, YY, ZZ in one run, odd) of any two carriers, each in any turned axes. The two carriers are left linked according to the answer. Chances are computed from the means as in quantum theory. Any order, number of copies, and choice by earlier answers.
*Claim:* for ε = 1/5,882,450 no chance is ever negative.

1. A plan with decisions has, for each course of answers, one network: triples joined by turned comparison links, or ended by single states. Linked pairs only add turns. So it is enough that every network has value Z ≥ 0. Unread ends are sums of two sharp ends. All chances add to 1, and a far act drops out when its answers are summed: silence.
2. Let p be the least value of Π on products of sharp states and on (full comparison of two places) × (sharp state). p ≥ 1/343 [Lean `products`, `compared`]. `compared` treats places 2 and 3; the four events go over into themselves when the places are shifted cyclically, so the other couples follow.
3. For a network, vertex v holding W: write F(·) for its value with something else at v; I = identity. *Induction on the number n of triples:* Z ≥ 0, and F(Π) ≥ β F(I), where x = ε/q, β = q(1+x), q = β − ε.
   - D = F(I) with the neighbours' W. By induction D ≥ 0 (n − 1 triples).
   - Put Π for W at the neighbours (at most three). Each Π is a sum of products. Then v sees only sharp single states, or a comparison of two of its own places. So F(Π; Π,Π,Π) ≥ p F(I; Π,Π,Π) ≥ p D.
   - Going back from Π to W = Π − ε at the neighbours costs at most ε[F(Π; I,W,W) + F(Π; Π,I,W) + F(Π; Π,Π,I)].
   - At v, F(Π; …) ≤ 4 F(I; …), since each product event is at most the identity and products give no negative value (induction).
   - By induction at the neighbour, F(I; I,W,W) ≤ D/q. With Π = W + ε the three terms are at most D/q, (1+x)D/q, (1+x)²D/q.
   - So F(Π) ≥ [p − 4x(3+3x+x²)] D ≥ βD for q = p/2, x = p/25 [Lean `constants`], and Z = F(Π) − εF(I) ≥ qD ≥ 0. ∎
4. *Not quantum.* Any two of the four events ask the same question at some place and need opposite answers. So in quantum theory, for any states and questions, their projectors are orthogonal and the four chances add up to at most 1. Here they add up to (1−ε)/(1−2ε) > 1.
5. *Nothing else gives it away.* Two places: every table of single questions on one linked pair of ball states is quantum [memory: Barnum and others 2010]. At most 2ⁿ preparations of n carriers can be told apart: every sharp outcome φ of these plans belongs to a complete list, so its chance is at most 1 and at most the weight of φ; the weights add up to 2ⁿ.

**Fair pairs.** A pair state with fair single answers and means T. If the comparison of its two halves, in all turned axes, has no negative chance, then 1 − tr(TR) ≥ 0 for all turns R. In diagonal form with signs this says that all four of 1 ± t₁ ± t₂ ± t₃ (one sign class) are ≥ 0, which is the quantum condition. So fair pairs are then exactly quantum. Without fairness this fails: matrix diag(8,1,1,2)/12 with corner 5/12 passes all products (5 ≤ √16 + √1) and all full comparisons (10 ≤ 8 + 2), and has the negative value 8·2 − 25.

**Gentle comparison.** ZZ is read alone; the means of everything compatible with ZZ stay (Z₁, Z₂, XX, YY, XY, YX, with the quantum products such as XX·ZZ = −YY), the others become 0. Then single questions are asked. In matrix terms the event is P(a×b)P with P the projector on 00, 11. Every sharp pair vector is, after turns, α|00> + β|11>, and a, b can be chosen so that P(a×b) is a multiple of it. So if single answers fix the pair state, and gentle comparisons in all turned axes give no negative chance, the pair state is a quantum state; and conversely. In world T the vector |1>(1,0,−1,−2)/√6 has value −ε/(4−8ε): one gentle comparison ends the world, at every ε.

**Seven questions.** Patterns c_w(i) = −(−1)^(w·i), w in 0…7, i in 1…7. Chance of pattern w for states s, s′ in the seven-dimensional ball: (1 + Σ c_w(i) sᵢs′ᵢ)/8 ≥ 0 by Cauchy–Schwarz. Linked pairs have means T = diag(c_w). Turns are the 1,344 affine maps of the 8 points. A chain of links has value 1 + (number of size at most 1); a closed loop has the number of fixed points of an affine map. So all networks are non-negative.

**Even world.** As quantum theory for pairs and full comparisons, but every link and every comparison has T = +R instead of −R (R a turn). Chains as above; loops 1 + tr R ≥ 0. So ball, all turns, 2√2, copies, silence, comparisons with XX·YY·ZZ = +1. Two equal sharp carriers then agree in all three with chance 1/2; in quantum theory they never differ in all three, and the product is −1. Gentle comparisons and triples weren't examined.

**4√3.** Three near questions, four far ones with sign patterns b, b₁b₂b₃ = 1. Quantum: Σ_b |Σᵢ bᵢaᵢ| ≤ √(4 · Σ_b |Σᵢ bᵢaᵢ|²) = √(4·4·3) = 4√3 for unit vectors aᵢ.
