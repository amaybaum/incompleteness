# XD7: opponent of the "both yes" theorem for carriers of any finite size

*Research record by one AI participant, no second human reader. Nothing adopted.* Tags: [proof] = on paper, by me; [numerical] `check.py`, about 30 s; [memory]; O = open. The Lean files of D7 and L7 were not recompiled.

| Step | Verdict | Repair or remark |
|---|---|---|
| 1 tangent step | holds | each side uses R in both orders; correct |
| 2 flow; criterion on a closed cone | holds | needs C closed, pointed, full (all stated). The criterion is used in both directions of time, so exp(tL)C = C. One line is missing: L = 0 on V₁ because, for y in F₁, what is left on the first is surely "no" (step 1 with the roles exchanged) |
| 3 "s is an inner point" | holds | if not, a non-zero test vanishes at s, hence on F₁ and F₀; against R |
| 3 B, partial traces | holds | V₁⊗V and V⊗V₁ (same with V₀) drop out, so B is well defined. 𝔯 is the same space for both carriers, because carrier and e are the same |
| 3 (0,k−k′,0) in 𝔤 | holds | block triangular on V, not block diagonal; the trace argument needs only that |
| 3 V = V₁⊕Z⊕V₀ | holds | ½ differs from 0 and 1, so Z is the ½-eigenspace |
| 3 case Z = 0 | short, holds | "nothing else is needed" hides one line: P₁ is without negative chances, as V₁ is one line and P₁y = e(y)a. Then f(y) = 0 gives f(P₀y) = 0 |
| "Remark used below" | holds | P_Z is not itself a test; f∘P_Z is one, by T |
| 4 termination, both directions, Σeᵢ = u | holds | missing: e₁∘P₀⁽²⁾ = e₁, by the remark, since e₁(a₂) = 0. Without it "the rest of u" isn't u − e₁ − e₂ |
| 5(a) K₀₀ on F₀ | holds | F₀ = P₀C, and f∘P₀ is a test of C touching the same y |
| 5(b), 5(c) | hold | X is skew for some inner product, so tr X² = 0 gives X = 0 |
| 5(d) | holds | "steps" refer to averages; X₁² = 0 as the steps span only 0 to 1; X₁ is in 𝔤 as a polynomial in ad T_e |
| 5(e) image is exactly C | holds | the image is a convex cone in C holding every pure state |
| 5(f) | holds | the flows of e₁, e₂ need not commute; on the span of the eⱼ they do |
| 6 the value S | holds, also for sums and for any partner | uses only that Bob's answers split ρ into two states |
| **7 corollary** | **two gaps, both closed below** | "that summand has dimension d²" and "each belongs to one pure state" are asserted, not shown |

## 1. Verdict
- **I could not break the theorem.** Every step of sections 1 to 6 is correct as mathematics, up to the short lines above. Koecher and Vinberg is a citation.
- **Section 7 had a real gap.** The conclusion is right. The repair is in section 3.
- **The theorem assumes more than it needs.** One of the two joint questions is enough (section 2).
- **The wording is too strong in one place** (section 4).

## 2. One joint question is enough [proof]
**(a) Only "first yes, second no".** It gives (0,k′,1) on the first carrier and (1,k′,0) on the second. Both are in the same 𝔤. Their sum minus the identity is (0,2k′−1,0), of trace 0. So k′ = ½ at once. The number k is never needed. *This shortens section 3.*

**(b) Only "both yes".** Here step 3 gives L = (0,k,1) with an unknown k that may depend on e.
- *k > 1 or k < 0:* at large times the flow makes P_Z free of negative chances. So f∘P_Z is a test that vanishes on both levels, hence 0 for every f, and Z = 0.
- *k = 0:* L may send w to ν(w)a. For t → −∞, −ν is a test that vanishes on both levels, so ν = 0. Then C splits into C′ ⊕ F₀, and by R the state a is an inner point of C′. So C′ is one line and Z = 0.
- *k = 1:* in the same way C = (line of a) ⊕ C″. There e vanishes on F₀, so by R on C″. So C″ = F₀ and Z = 0.
- *0 < k < 1:* put S_e = (1,1−k,0). The remark, section 4 and section 5 go through word for word: in 5(a) all three blocks have trace 0, and in 5(d) the steps are 0, ±k, ±(1−k), ±1. After that k = ½ follows.

## 3. Repair of section 7 [proof]
P1 must say that separate tests are tests of the pair and that u⊗u is its total chance. Let W be the pair, a₁…a_R the sharp states of the whole carrier (all cells), p_kl the sharp question of a_k⊗a_l in W.
1. *Product answers are the sharp ones.* e_k⊗e_l is 1 at a_k⊗a_l, so p_kl ≤ e_k⊗e_l. For fixed y, x ↦ p_kl(x⊗y) lies below a multiple of e_k. The ray of e_k is extreme, so it is a multiple of e_k. The same holds in y. By P2, p_kl = e_k⊗e_l. So u⊗u is a sum of R² sharp answers of single states.
2. *Use the corner, not the summand.* For a cell with total u_i let W_i be the states of W with u_i⊗u_i certain. If a test h vanishes on the cell, then h⊗g vanishes on W_i. So W_i lies in V_i⊗V_i. It also holds all products of the cell's pure states. These are connected and span. So W_i is one simple cell of rank r² and dimension exactly d².
3. The count in the text then applies as it stands. I repeated it up to rank 79.

The words "that summand has dimension d²" are true, but only after this: the corners for all pairs (i,j) already fill D² dimensions.

## 4. Premises and meaning
- **Jointly satisfiable: yes.** Complex quantum theory with Π = 1 − P⊗P has all four premises, genuine joint states and repeated readings. So have real quantum theory and classical theory.
- **The converse holds too [proof].** Set N₀ = 1 on V₀⊗V, V⊗V₀, ½ on Z⊗Z, 0 on the rest. In every Jordan cell |f(P_Zx)| ≤ 2√(f(P₁x)f(P₀x)): the flow gives one sign, the reflection (1,−1,1) the other. At the ends of this range N₀ is the perfect square (±√AB′ ± √BA′ + √BB′)², with one sign per carrier; so it is never negative. With T this makes the theorem an *equivalence*, as far as separate starts and tests see. That covers all cells, the octonionic one too. [numerical]
- **Does G hide the conclusion? Largely.** Given T, E, R, premise G says exactly: every pure-state question has a flow (1,½,0) that keeps the cone. Such reversible filters are the usual way to Jordan algebras [memory]. G doesn't name them, and that G yields them is the real content. But "undoing is not assumed" should read "undoing comes out". The strong part of G: if the first is surely "no", *every* start of the second stays untouched.
- **E is mild.** With T it says only that every pure state can be singled out by some test. R and G, asked of the same e, do the work.

| Dropped | World | Kept |
|---|---|---|
| G | glued discs, fourth-power body, pentagon | E, R, T; no flow of any factor [numerical] |
| R | box with the blunted question (1+c)/2; its "no" level is empty, so "not both yes" may throw the pair to its centre | E, T, G; S = 4 possible |
| E | one free digit value beside a whole box; only that value has a question | R, T, G for that question; S = 4 possible |
| T | hexagon of states with only the disc's tests | E, R, G; not self-dual, but S ≤ 2√2 |

- In the glued discs the flow does exist at the glued point. So "for *every* pure state" can't be weakened to "for some".
- **Repeated reading, with P2.** Let N also act on linked states and leave those with a certain "no". Then N² = N, so B² = B. Where nothing turns Z, B = ½, and that is impossible. This excludes real cells of two or more levels and the octonionic cell. [𝔯 = 0 found numerically at three levels; proof for real cells: only ±1 fixes V₀.] It doesn't exclude quaternionic cells: there B = ½(1 ± I⊗I) passes on separate starts. So the "shorter hint" in section 7 can't replace P1.
- A genuine joint state space for two octonionic cells: O. The theorem's list says only what passes with separate starts.

**Wording to change.** "If of two alike carriers one can learn a joint answer and nothing more … then the carriers are of quantum type or classical" leaves out E, R and T. The box shows that R is not decoration. Say "… and if every pure state has a sharp question without corners, and all tests exist".

## 5. Strongest objection
G is equivalent to a known kind of premise, once E, R, T are granted. It speaks about all carriers, and classical digits pass. The theorem is sound, but it moves the question "why quantum?" to "why G and R?". It gives no reason for either.

## 6. Recommendation
Keep the theorem. Replace the two joint questions by the single one "first yes, second no". Put in the repair of section 7 and the missing lines of the table. Say that the converse holds, and correct the summary sentence. L7 can use 2(a) to shorten its step A. Then stop this line.

*Evidence:* `check.py`. It finds the flow algebras of ten bodies by linear algebra (dimensions 17, 4, 7, 16, 3, 9, 79 for the Jordan cells). It tests B for true quantum readings, N₀, and sections 4 and 5 for complex 3-level, ball 5 and simplex. Ends "all as expected". It proves nothing by itself.
