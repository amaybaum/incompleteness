# X8: attack on CO section 6 ("Is the sign written in?")
*Research record by one AI participant. Nothing adopted.* Tags as in CO. [memory] = not looked up; [coordinator] = literature hint given to me, read as a summary only.
## 1. Verdict
1. **The theorem stands**, for every n ≥ 3 [proof, section 3] and counted by my own program for n = 2, 3, 4: 2⁵, 2, 2 kinds [finite]. **It is probably not new:** it follows in a few lines from published work (section 2). Ours are the explicit form, the elementary proof and the Lean certificate.
2. **"(c) alone" is wrong as worded.** The Lean structure also demands `self`: a test combined with itself gives no sign. That is demand (a). Associativity alone leaves 2²⁸ kinds for n = 3 and 2²⁰ for n = 2 [finite].
3. **(c) can be weakened.** It follows, for three carriers, from memory of the context plus "compatible tests keep certain answers" [proof; finite n = 3].
4. **There is a demand on one gate that excludes the rule without sign**, the depth question of CO. *Half a kick:* a gate on one carrier that leaves the answer to Y alone and whose double is the kick of Y. It forces the Pauli sign. A silent mirror (exchange X and Z, no answer turned) forces no sign [Lean]. Neither is derived from a law.
5. **"The sign cannot be carried locally" is too strong.** For two carriers in separate cells one travelling pointer can do it, exactly and for ever [finite, all cases]. It fails at three carriers read singly.

**Literal reading of the Lean file.** `Consistent` = symmetric, normalised, equal tests give 0, one value per line, associative on pairwise compatible triples: a normalised symmetric 2-cocycle with values in {0,1} on the partial group of compatible pairs, zero on each cyclic group. `line` follows from the others (put r = q). The demands on incompatible pairs are harmless (set b = 0 there). The conclusion is "at most two"; that they differ is `square_no_assignment`; that `beta` is consistent is checked only in Python. No error found.
## 2. Known result behind it [coordinator, memory]
Okay–Sheinbaum (1905.07723, Theorem 4.8), after Okay (1404.3781): for V = (Z/2)²ⁿ, n ≥ 2, the space X built from the isotropic subspaces has π₁(X) = V × Z/2, and its universal cover is a wedge of n-spheres.
- *Short proof for n ≥ 3.* The cover has no second homology, so H²(X;Z₂) = H²(V×Z/2;Z₂) = homogeneous quadratic polynomials Q(v,t); dimension (2n+1)(n+1) = 28 for n = 3, as my count gives. The generators of π₁ are g_p = (p, q₀(p)), q₀ = Σxᵢzᵢ. `self` says Q(p, q₀(p)) = 0 for all p. Write Q = A(v) + t·l(v) + c·t². Then A + q₀l + c·q₀ = 0 as functions. For n ≥ 2 and l ≠ 0 the product q₀l has degree 3, so l = 0 and A = c·q₀. **Two classes: 0 and t² + q₀(v).**
- *n = 2.* The 2-spheres add classes: kinds 32 = 2 · 16, all classes 2²⁰ = 2¹⁵ · 2⁵ [finite].
- *π₁ by hand:* (X₁Z₂)(Z₁X₂) = Y₁Y₂ = (X₁X₂)(Z₁Z₂) gives Z₂X₂ = X₂Z₂. So the group is commutative, and t = gₓg_z g_y is the same for all carriers: V × Z/2.
- The class itself: Okay, Roberts, Bartlett, Raussendorf 2017. I do not remember the sentence "exactly two for n ≥ 3" in print.
- *Search phrases:* (1) "second cohomology" "commuting" Pauli "partial group" OR "classifying space for commutativity" extraspecial 2-group; (2) "commutation groups" "state-independent contextuality" Abramsky Cercelescu Constantin; (3) symplectic polar space W(2n-1,2) "universal representation group" OR "non-abelian representation" Pauli sign lines. For section 5: Tessier Caves Deutsch Eastin Bacon "communication-assisted local model" GHZ.
## 3. Complete elementary proof for all n ≥ 3
Write u_p u_q = (−1)^b(p,q) u_{p+q} for compatible p, q. By (c) and `self`, on any set of pairwise compatible tests this is an ordinary commutative group with squares 1, so **(\*)** a product there has one value. Renaming = changing signs of the u_p.
1. *Normal form.* Rename so that u_p = u_{p₁}…u_{pₙ}, the pᵢ being the parts of p on the carriers. By (\*) b(p,q) = 0 if on every carrier the parts are equal or one is empty. Free are still the signs gᵢ(a) of the tests of single carriers.
2. *Two carriers.* For a pairing σ (one-to-one, tests of carrier i to tests of j) let B_ij(σ) be the sign of the line {(a,σa)}. For any compatible p, q the carriers with different non-empty parts are even in number. Group them in twos. All blocks of p and q are pairwise compatible, so by (\*) b(p,q) is the sum of the B of the groups. **So the B_ij fix b.**
3. *Three carriers.* Let {a,a′,a″}, {c,c′,c″}, {d,d′,d″} be the tests of carriers 1, 2, 3 in any order. The seven tests (a,c,0), (a,0,d), (0,c,d), (a′,c′,d′), (a″,c″,d′), (a″,c′,d″), (a′,c″,d″) are the non-empty part of a compatible group. Let σ₁₂ send a,a′,a″ to c,c′,c″; σ₁₃, σ₂₃ alike; a bar exchanges the images of the last two. The seven lines have signs B₁₂(σ₁₂), B₁₂(σ̄₁₂), B₁₃(σ₁₃), B₁₃(σ̄₁₃), B₂₃(σ₂₃), B₂₃(σ̄₂₃), 0. The four lines that miss one test contain every other test twice, so their signs add to 0.
 - Miss (a,c,0), (a,0,d) or (0,c,d): B₁₂(σ₁₂)+B₁₂(σ̄₁₂) = B₁₃(σ₁₃)+B₁₃(σ̄₁₃) = B₂₃(σ₂₃)+B₂₃(σ̄₂₃). The first does not depend on d, the second not on c, the third not on a. So all are one number e, for all pairs of carriers.
 - Miss (a′,c′,d′): B₁₂(σ̄₁₂)+B₁₃(σ̄₁₃)+B₂₃(σ̄₂₃) = 0.
4. Exchanges generate all pairings, so B_ij(σ) = k_ij + e·par σ, where par σ = 0 if σ keeps the cyclic sense X,Y,Z. Since σ̄₂₃σ̄₁₂ = σ₁₃ is odd against σ̄₁₃, the last line gives **k₁₂ + k₁₃ + k₂₃ = e**.
5. Changing signs gᵢ adds Gᵢ + G_j to k_ij, with Gᵢ = Σₐ gᵢ(a) free. The numbers k_ij + e add to 0 on every triangle, so they are of the form Gᵢ + G_j and can be removed. Then B_ij(σ) = e(1 + par σ): at most two rules.
6. e = 0 is no sign. e = 1 is the Pauli rule: (XX)(YY) = −ZZ keeps the sense, (XY)(YX) = +ZZ does not. The sum over a magic square is e and no renaming changes it, so they differ. ∎ 

*n = 2:* steps 1 and 2 leave six signs, renaming turns all six together: 2⁵. CO's idea omits the relation k₁₂+k₁₃+k₂₃ = e; without it a third carrier would leave more kinds.
## 4. What it says physically
- **Supplied by the family:** the table of which tests exclude each other (the symplectic form, already the nonclassical-looking part); answers linear in digits; sign tables that do not see hidden digits or older history.
- **Supplied by (c):** very little more. Let the sign be any function of the remembered context, and let certain answers survive compatible tests. If p, q, p+q lie in two contexts, a chain of compatible tests leads from one to the other and keeps all three answers, so the sign is the same. Associativity holds because each context has definite answers. [proof; finite: 2¹⁵ for n = 2, 2⁵⁷ for n = 3, the same as (c).] Reversibility is not needed.
- **Sign without context memory is no sign:** f_L = f is a renaming.
- **Demands that do not decide:** repeated tests, kicks, a three-cycle turn X→Y→Z, transitivity, all linear exchanges of tests: both rules have them up to signs. *Full* symmetry (all linear exchanges act without any turned answer) chooses **no sign**.
- **What decides is handedness** [Lean `gate_reads_sign`; two carriers: finite]. Take a gate on one carrier that exchanges X and Z, keeps Y and respects the product rule. *The number of answers it turns is odd exactly for the Pauli rule.* So half a kick (X→Z→−X, Y kept) selects Pauli, a silent mirror selects no sign. With two carriers, half kicks about two axes already leave 1 of the 32 kinds. In the toy theory such a gate done twice is nothing, not a kick.
- *Is half a kick well motivated?* It says: an action that conserves Y can be done in two equal steps that conserve Y. That is a first step of Hardy's continuity axiom [memory], not a consequence of a lattice law. A quarter kick already leaves the family. In the family it is equivalent to contextuality, as any demand that excludes the toy rule must be. But it is a statement about one carrier's gate.
## 5. Can one visiting pointer pick up the sign by itself?
Carriers in separate cells; the pointer visits 1, then 2; same contact form; kicks h·p. Quantum contacts give each carrier a factor ±i (X, then Z, then Y); two such quarters make the sign.

| Pointer brings along | Result |
|---|---|
| record bit only; each carrier has **any** memory of its own labels | 3 tests possible; **4 joint tests impossible** [finite] |
| record in quarters, halved at the end | A fresh triple of joint tests gets the right sign in all 15 contexts, all orders, from the one-carrier rule "third answer = sum of the last two ± a quarter" [finite]. Any own memory: 4 tests possible, **5 joint tests impossible** [finite, solver] |
| what it met at carrier 1 | **Exact Pauli table for two carriers, any length** [finite: all 960 reachable cases, `work/oneway.py`] |
| anything, three carriers | **Impossible** when afterwards read singly: 3 of 4 settings at best [finite; GHZ–Mermin] |

- *Scope of rows 1, 2:* signs depend on labels, not on hidden digits or h.
- *The two-carrier law:* carrier 1 has two plain digits and lists its first and last single test. Carrier 2 has two digits, the joint context and one bit c = "the pairing keeps the sense"; its third answer is the sum plus c. The table is the product of two one-carrier senses, but it is entered by hand, and carrier 2 plays another role than carrier 1.
- **Where it fails exactly.** Not in the joint tests, but when a quarter must become an ordinary record on one carrier. It has to be rounded up or down. For two carriers whose quarters must cancel the roundings must be opposite. Two carriers can be opposite, three cannot be pairwise opposite. This is k₁₂+k₁₃+k₂₃ = e again: with e = 1 the sign cannot be shared out among three carriers. Bell assumptions: none avoided; once parted, no carrier hears of the others' tests.
## 6. Corrected wording for CO
> - **Three carriers** [Lean `two_sign_rules`; proof for all n ≥ 3; finite n = 3, 4]. *If a repeated test adds no sign and compatible tests multiply, in any order, with a sign that depends on the tests alone, two rules remain up to renaming: no sign, or the Pauli sign.* For three carriers the second demand follows from memory of the context and the survival of certain answers. The result appears to follow from Okay–Sheinbaum (Theorem 4.8); ours are the elementary form and the certificate.
> - **What decides between them** is one gate on one carrier [Lean]. If half a kick exists (it keeps the answer to Y, and twice it is the kick of Y), the rule is Pauli's. If a silent mirror exists (X and Z exchanged, no answer turned), there is no sign. The half kick is a new demand, not a consequence of the law.
> - **Honest reading.** The table of exclusive tests and the linear form are supplied. Within them, a context-dependent sign that no renaming removes *is* the quantum sign for three or more carriers. Whether there is one is not decided by the contacts.

> Replace in section 4 "So the sign cannot be carried locally" by: "Two carriers in separate cells can carry the sign if the pointer brings along what it met. Three carriers read singly cannot (GHZ), nor can two rooms with two carriers each (square)."

**Strongest objection to my part.** The half kick is chosen because it works; Clifford gates have it and the toy theory is known to lack continuity. It names the smallest missing piece, it does not explain it.
**Evidence.** `check.py` (about 15 s, run with `../venv/bin/python`), `HalfKick.lean` (core Lean, no `sorry`, standard axioms), `work/`.
