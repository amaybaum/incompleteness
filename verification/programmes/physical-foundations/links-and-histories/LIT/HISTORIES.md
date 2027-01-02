# Histories, composition, limit: the exact published statements (LIT, for F2)

*All four texts opened on 2 January 2027; everything marked [read] was read in the arXiv text. Remarks marked [proof] are my own short arguments, unchecked by others. Words: D = decoherence functional ("number for two events"); S = strongly positive systems, W = all systems with a merely weakly positive D, both in the sense of source 4; here S is a set, the sum of four averages is written CHSH.*

**Common definition** [read in 2, 3, 4]. D on pairs of events: (1) D(α,β) = D(β,α)*; (2) additive in each argument over disjoint events; (3) D(Ω,Ω) = 1; (4) D(α,α) ≥ 0 for every event ("weak" positivity). *Strong positivity:* for every finite list of events the matrix D(αᵢ,αⱼ) is positive semidefinite. For a finite Ω it is enough to test the matrix over single histories.

## 1. Craig, Dowker, Henson, Major, Rideout, Sorkin 2007, [quant-ph/0605008](https://arxiv.org/abs/quant-ph/0605008) [read]

**Hypotheses of Theorem 2.**
- Two settings a, a′ on one side, b, b′ on the other, answers ±1; all sample spaces finite. The joint space has 16 histories (i, i′, j, j′): an answer to each of the four questions.
- One D on these 16 histories. Its marginal for each of the **four** pairs (α, β) is *diagonal* and gives the observed chances: summed over the two answers not asked, D(i j ; k l) = p(αᵢ, βⱼ) δᵢₖ δⱼₗ (equations 8). So besides 16 chances, 24 off-diagonal numbers must vanish. Nothing is demanded of (a, a′) or (b, b′) together.
- D is strongly positive.

**Result.** |X(a,b) + X(a′,b) + X(a,b′) − X(a′,b′)| ≤ 2√2.
**Proof, four lines:** strong positivity makes D an inner product; |α⟩ = Σ (answer to α)·|history⟩ has length 1 (uses the vanishing terms and the normalization); ⟨α|β⟩ = X(α,β); then ‖u+v‖ + ‖u−v‖ ≤ 2√2 for unit vectors.

**What isn't used:** distance, free choice as such, commuting operators, composition. Silence isn't an extra premise: it follows from the equations (8).
**Without strong positivity:** section V gives an explicit weakly positive D with value 4. The value is reached with only ½ and ¼ as non-zero entries (up to sign).
**Where does one D come from?** Assumed. They show it exists in quantum theory if operators on the two sides commute (order of projections: section IV). They look for a causal reason ("quantal screening off"): from screening off the joint D follows (Lemma 4.2); "We lack a proof of the converse".

## 2. Dowker, Henson, Wallden 2014, [1311.6287](https://arxiv.org/abs/1311.6287) [read]

**Setting.** Finitely many basic measurements, each with finitely many answers; a history = one answer to each (space Ξ). A list says which sets of them can be done together. *Built in:* an answer to a basic measurement is **the same event whichever partners it is measured with**. They justify this by separate places; where that fails it "has to be justified in some other way". **This is where "one D for all contexts" enters**, and the uncopied test, done in one place, needs its own reason.

**Definition 9 (SPJQM).** One strongly positive D on all subsets of Ξ with D(X,Y) = P(X∩Y) for all X, Y (also coarse ones) belonging to the same possible joint measurement.
**Definition 19 (SPJQM_b).** The same, and also for *branching* measurements, in which the answer to one decides which is done next (compatible with it).
**Q¹:** vectors |X⟩ for answers to *basic* measurements, additive, ⟨X|Y⟩ = P(X∩Y) where jointly measurable. **Q^(1+AB):** vectors for answers to all *joint* measurements, and ⟨X|Y⟩ = 0 whenever X and Y imply different answers to one basic measurement, even if X and Y can't be measured together.

| | Statement | Holds for |
|---|---|---|
| Theorem 15 | SPJQM ⊆ Q¹ | all such scenarios |
| Theorem 16 | Q^(1+AB) ⊆ SPJQM | all such scenarios |
| Theorem 21 | SPJQM_b = Q^(1+AB) | all such scenarios |
| Lemma 11 | without strong positivity *every* silent CHSH table has a joint D (S = 4 too) | CHSH scenario |
| Lemma 13 | SPJQM ⇒ the Tsirelson–Landau–Masanes bound (an arcsine inequality, stronger than 2√2) | CHSH scenario |
| Lemma 14 | quantum tables ⊆ SPJQM | all |

**Left open there:** whether SPJQM = Q¹, whether SPJQM_b ≠ SPJQM; whether the joint D plus closure under composition gives strong positivity (answered by 3 and 4 under their hypotheses). Two independent S = 4 tables have **no** joint D at all (stated there, from their reference 55 = Henson).
**Consequence:** the histories route ends at almost quantum, not at quantum tables. Theorem 21 needs the plans that decide as they go; without them only the two inclusions are available.

## 3. Boës, Navascués 2017, [1609.09723](https://arxiv.org/abs/1609.09723) [read; v3]

**Hypotheses:** finite Ω; weakly positive D; *strong decoherence* (D(Aₖ|Aⱼ) = P(Aₖ)δₖⱼ, both real and imaginary part, for every partition that some feasible experiment can decide); **product rule** D₁₂(A₁×A₂|B₁×B₂) = D₁(A₁|B₁) D₂(A₂|B₂), *postulated* for independent systems.

- **Lemma 2 (finitely many copies don't suffice).** For every n there is a D such that n independent copies are allowed and n+1 are not. Example: four histories (two yes-or-no properties, each decohering): D = ½εA⊗|0⟩⟨0| + ½(1 − εA)⊗|1⟩⟨1|, A = [[1,λ],[λ,1]], ε = 1/(λ^(n+½) + 1), λ large. It does have negative entries (−ελ/2), so destructive interference doesn't rescue finiteness [proof].
- **Lemma 3 (one quantum partner is enough).** If ⟨v|D|v⟩ < 0 for some v, there is a *quantum* D′ with two measurements (one in the standard basis with m answers, one yes-or-no question "is it the even superposition?") such that **one** copy of D beside **one** copy of D′ already gives a negative weight, ⟨v|D|v⟩/m. Here m = number of histories of D, and D′ depends on v.
  *So:* every set that contains **all quantum D's** and is closed under the product rule contains only strongly positive D's. Quantum theory is a premise here.
- **Non-negative entries (section III).** If every property used to label histories can be measured alone (its partition decoheres), then a D with entries ≥ 0 is diagonal, so classical. Reason: a sum of non-negative terms can only vanish if each does. *So the exceptional class falls already without destructive interference, if each question can be asked alone.*
- They say closure under composition may be too strong a demand if the universe holds finitely many systems, and Lemma 2 is their answer to "a large number will do".
- *Left open there:* whether S is the only maximal set. Answered by 4.

## 4. Dowker, Wilkes 2022, [2011.06120](https://arxiv.org/abs/2011.06120) [read]

**Setting.** A system = (Ω, event algebra, D) with the common definition, finite or infinite. Composition = the product rule, extended by additivity. They restrict it to "two non-interacting, uncorrelated subsystems". *Tensor-closed:* the product of any two members is a member.

**Definition 4.** D is a *positive entry* functional if D(A,B) is real and ≥ 0 **for all events A, B** (not only for histories; for finite Ω the two are the same by additivity [proof]). R⁺ = the systems with such a D. R⁺ is tensor-closed (Lemma 4), S too (Theorem 1).

**Theorem 4.** If 𝒜 ⊆ W is tensor-closed, then 𝒜 ⊆ S or 𝒜 ⊆ R⁺.
**Its core, Lemma 12:** if a system is neither in S nor in R⁺, then *some finite number k of copies of itself* has an event with negative weight. k depends on the system and has no general bound (agrees with Boës and Navascués, Lemma 2).
**Theorem 3.** If 𝒜 is tensor-closed and equals the set of *all* systems that compose with every member ("Galois self-dual"), then 𝒜 = S.

**What excludes R⁺** [proof]. One single member with one pair of events where D isn't real and ≥ 0 is enough; then the *whole* class lies in S. For disjoint A, B: μ(A∪B) − μ(A) − μ(B) = 2 Re D(A,B). So **one observed case of destructive interference (weight of the union below the sum) is enough**, if the three weights belong to one and the same D. Measured with a way blocked, they don't automatically.
**Their own reservations** [read]: "not a proof because of the various assumptions". Why demand composition at all, if the universe is one whole; the product rule might not always be the right one. If theories are given only by weights μ (so D real), Theorem 4 still holds, but Theorem 3 fails: R⁺ is then self-dual as well.

## What the chain needs, in one list [proof, from the above]
1. One D for all four questions, answers independent of the partner question (2, built in; 1, equations 8). **Not derived anywhere in these four papers.**
2. Chances that are weights of decohering events, with the imaginary part vanishing too. [Diósi 2004](https://arxiv.org/abs/quant-ph/0310181) [abs]: statistical independence of subsystems holds only if D is diagonal in both its real and imaginary parts.
3. At most pairwise interference (built into "D has two arguments").
4. The product rule for independent systems, and non-negative weights for **every** event of the joint system, also events nobody can test. Lemma 12 uses such events, for instance (its case a) E = Āᵏ ⊔ B̄ᵏ, "all copies did Ā, or all did B̄". Lemma 3 of source 3 uses "system and partner gave the same answer, *and* the partner's other question gave 0", although the partner's two questions exclude each other in quantum theory.
5. Either unboundedly many copies of the same system (4, Lemma 12) or one suitable quantum partner (3, Lemma 3).
6. One case of destructive interference in the class, or each question askable alone (3).
Then strong positivity, then ≤ 2√2 (1), then almost quantum if branching plans count (2, Theorem 21). Quantum tables don't follow.

**Attack first:** point 4. An unobservable event with negative weight contradicts "weight = measure", but no count. A weaker demand, "weights non-negative for events some plan can decide", isn't treated in these papers as far as I read them.
