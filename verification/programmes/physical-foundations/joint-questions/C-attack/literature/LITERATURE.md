# What is already published (C2)

*Read on 2 January 2027. [full] = full text, or every part used here, read for this round. [abs] = abstract and search extract only. [memory] = not looked up. [proof] = my own short argument on paper. A search that finds nothing is not proof that nothing exists.*

## 1. Verdicts

| Statement | Verdict | Closest work |
|---|---|---|
| (a) S ≤ 2√2 and (c₁₁+c₁₂)² + (c₂₁−c₂₂)² ≤ 4 from two copies | **Number, curve and the two-copy argument: previously established. This set of assumptions: alternative derivation, in one respect weaker, in another stronger.** I did not find it in print in this form, but it follows in three lines from two published steps (section 2) | Cabello 2014; Andersson, Barnett, Aspect 2005 |
| (b) x²+y²+z² ≤ 1 | **Previously established, by the same argument.** Ours is an independent rediscovery. "No local tomography" is not a gain for this step | Czekaj, Horodecki, Tylec 2018 |
| (c) S ≤ 2 with definite contents | **Previously established** in substance: the bilocality inequality with the sum rule put in | Branciard and others 2010, 2012 |
| (d) quantum for two parties, not for three | **Previously established** if "balls locally" means all quantum measurements locally. With only X, Y, Z available: a small gap, not checked here | Barnum and others 2010; Acín and others 2010 |
| (e) relations fit together, single quantities don't, as the explanation | **The idea is not new; its structure is used in published reconstructions.** A physical mechanism that produces it is published for a *classical* toy world (Fankhauser, Gonda, De les Coves 2025, section 8.5), with the even sign and S ≤ 2. For odd sign or S > 2: none found | Höhn 2017; Höhn and Wever 2017; Selby and others 2023 |
| (f) 2√2 from a principle | At least ten published routes. None gives the full quantum set from two-party limits alone | section 6 |

**Potentially original**, only as far as this search goes: the exact table of which assumption of (a) is needed, with a counterexample for each, and the error bound S² ≤ 8+16ε+4η. The open question (a contact law that has this pattern for its own reasons) is answered in print only for a classical toy world (section 8.5); with S > 2 it is **unresolved** in everything I read.

## 2. Statement (a): the closest match is much closer than recorded so far

**[Cabello 2014, arXiv 1406.5656](https://arxiv.org/abs/1406.5656)** [full].
*Assumes:* (I) two CHSH experiments with equal, independent pairs; (II) sharp measurements, so that the product A₀A₀′ can be read together with A₀ and A₀′; (III) **a joint distribution for A₀A₀′ and A₁A₁′**, exactly our "XX and ZZ in one run"; (IV) the exclusivity principle: pairwise exclusive events have total probability at most 1. *Result:* S ≤ 2√2. Only two copies, no quantum theory, no local tomography. He remarks that (III) holds beyond quantum theory.
*Relation:* the same construction. His four tables of nine events, added in pairs, give c₁₁²+c₂₁² ≤ 1+g and c₁₁c₁₂−c₂₁c₂₂ ≤ 1−g, with g the average of XX·ZZ [proof]. These are the two inequalities of our proof. With the same table for the other far question, the quadratic form follows; he states only S ≤ 2√2. *Difference:* he uses exclusivity where we use no-signalling. But if XX, ZZ and the far answers have one joint distribution per far setting, his nine events exclude each other automatically; then only independence of the far setting is still needed [proof]. So our premise replaces sharpness and exclusivity by: the two comparisons are read in one run beside the far answers, the sum rule holds, and no signal passes.

**[Andersson, Barnett, Aspect 2005, quant-ph/0509152](https://arxiv.org/abs/quant-ph/0509152)** [relevant parts], restated for any no-signalling theory in [Choudhary and others 2008, quant-ph/0608100](https://arxiv.org/abs/quant-ph/0608100) [sections 1 and 2].
*Assume:* two near quantities P, Q are read jointly; no-signalling. *Result:* |⟨PB⟩+⟨QB⟩| + |⟨PB′⟩−⟨QB′⟩| ≤ 2. No hidden values are needed.
**(a) is this lemma with P = XX, Q = ZZ** [proof]. Take B as the product of the far answers to equal questions, B′ to unequal ones. Independence and the sum rule give c₁ₖ²+c₂ₖ² + |c₁₁c₁₂−c₂₁c₂₂| ≤ 2 for k = 1, 2. Adding both: (c₁₁+c₁₂)²+(c₂₁−c₂₂)² ≤ 4. Any claim of novelty should be measured against this.

**Same curve, other assumptions**
- [Uffink 2002, quant-ph/0201070](https://arxiv.org/abs/quant-ph/0201070) [relevant parts]: the same quadratic form, *from* quantum operators.
- [Skrzypczyk, Brunner, Popescu 2009, 0811.2937](https://arxiv.org/abs/0811.2937) [main text]: one PR box (the S = 4 box) is taken as the basic resource, and a "coupler" reads two near halves. Two noisy boxes (ξ, γ) swap to one with CH value ξ²+γ²+½ (ordinary limit 1). So swapping gives something non-ordinary only if ξ²+γ² > ½, which is exactly beyond the quantum curve in that slice. *Different:* S > 2√2 is not excluded there, only marked. But two copies plus a joint reading give the same squares.
- [Skrzypczyk, Brunner 2009, 0812.0758](https://arxiv.org/abs/0812.0758) [abstract, introduction, appendix]: couplers for limited nonlocality; 2√2 appears again.
- [Carmi, Cohen 2019, 1806.03607](https://arxiv.org/abs/1806.03607) [sections I and II]: near uncertainty relations contain a number r linking A₀ and A₁, and r may not depend on the far setting. Result: the Tsirelson–Landau–Masanes bound for two-point averages, stronger than (a). *Close in spirit:* r plays the role of our g. Our g is a measurable average, so ordinary no-signalling is enough; their r isn't measured and needs an extra principle.
- [Carmi, Moskovich 2018](https://www.mdpi.com/1099-4300/20/3/151) [read through an extraction tool]: Uffink's form from "statistical no-signalling" over endlessly many wired boxes.

**What joint reading alone doesn't give**
- [Short, Popescu, Gisin 2006, quant-ph/0508120](https://arxiv.org/abs/quant-ph/0508120) [abstract, introduction] and [Barrett 2007, quant-ph/0508211](https://arxiv.org/abs/quant-ph/0508211) [memory]: with *all* no-signalling boxes allowed, no joint measurement beyond wirings exists, so no swapping.
- [Dmello, Ligthart, Gross 2024, 2405.13819](https://arxiv.org/abs/2405.13819) [abstract, sections I and II]: a theory with S = 4 after any number of swaps. So "swapping is possible" gives no bound. By the lemma above that theory can't contain our two comparisons with the sum rule for its CHSH questions [proof, not checked in their model].
- [Weilenmann, Colbeck 2020, 2003.00349](https://arxiv.org/abs/2003.00349) [main text]: the adaptive CHSH game (swap, then test) as a candidate for singling out quantum theory; shown for self-dual polygon theories up to 30 corners. Not a general theorem.
- [Selby and others 2023, 2009.04994](https://arxiv.org/abs/2009.04994) [abstract only]: what follows if a theory has a measurement that reads the parity of local questions; 2√2 is recovered in some situations. The same starting question as ours, so it must be cited first for the programme, whatever becomes of (a).

## 3. Statement (b): the ball

**[Czekaj, Horodecki, Tylec 2018, 1802.09510](https://arxiv.org/abs/1802.09510)** [full].
*Assume:* questions X, Y, Z with arbitrary statistics; one four-result joint measurement whose results fix XX, YY, ZZ with the quantum parities (their relation (4); the product is −1 in all four results); both carriers have the same states; all products of states are allowed. *Result:* the fourth probability on a product of two equal states is (1−x²−y²−z²)/4, so x²+y²+z² ≤ 1; the ball is then filled, and by Barnum's theorem two-party correlations are quantum.
*Relation:* **same argument, same sign, same use of two equal copies.** Local tomography is a consequence of their definitions (relation (4) fixes the joint results by single ones). Their step to the ball never uses it [proof, by reading their (4) to (9)]. Our earlier remark that they "suppose that local answers fix the joint state" should be corrected. They also note that with two questions only, one free parameter is left and local tomography fails; that is the situation of (a), which they don't bound. They also treat noisy versions.

**The sign is discussed in print**
- [Spekkens 2007, quant-ph/0401052](https://arxiv.org/abs/quant-ph/0401052) [relevant parts]: in his toy theory the number of disagreements among the three comparisons is always even, in quantum theory always odd. This is our "even" and "odd", named as the difference between the two.
- [Dakić, Brukner 2011, 0911.0695](https://arxiv.org/abs/0911.0695) [relevant parts]: their axioms leave two solutions for two bits, quantum theory and "mirror quantum mechanics" with the opposite sign. **Three bits exclude the mirror.**
- [Höhn 2017, 1412.8323](https://arxiv.org/abs/1412.8323) [relevant parts]: the same from rules on questions. He derives that the two parities XX·ZZ and XZ·ZX differ by a sign. The overall sign for one pair is a convention of handedness; for three carriers treated alike it must be odd.

*Consequence:* for one pair the overall sign is partly a naming convention (turn one answer over). What is physical is the *relative* sign, and consistency among three carriers. Any claim about the sign has to compare itself with these three.

## 4. Statement (c)

[Branciard, Gisin, Pironio 2010, 0911.1314](https://arxiv.org/abs/0911.1314) [full] and [with Rosset 2012, 1112.4502](https://arxiv.org/abs/1112.4502) [relevant parts]. *Assume:* two independent sources with hidden contents, local answers, one fixed middle measurement with two output bits B⁰, B¹. *Result:* √|I| + √|J| ≤ 1, where I is the mean over settings of ⟨A_x B⁰ C_z⟩ and J that of (−1)^(x+z)⟨A_x B¹ C_z⟩. With the sum rule I = ((c₁₁+c₁₂)/2)² and J = ((c₂₁−c₂₂)/2)², so S ≤ 2 [proof]. Our version is the special case of equal pairs, with an interpretation: a middle reading with S > 2 must touch the far partners. The inequality isn't ours.

## 5. Statements (d) and (e)

- [Barnum and others 2010, 0910.3952](https://arxiv.org/abs/0910.3952) [relevant parts]. *Assume:* **all** quantum measurements possible on each side, with quantum statistics; no-signalling; no tensor product assumed. *Result:* every two-party correlation is quantum. A ball of states with only the questions X, Y, Z is a weaker starting point. The use in (b) needs the further step "all effects of the ball can be asked".
- [Acín and others 2010, 0911.3606](https://arxiv.org/abs/0911.3606) [main theorems]: the same for two parties, and an explicit three-party correlation that no quantum state gives. This is (d).
- [de la Torre and others 2012, 1110.5482](https://arxiv.org/abs/1110.5482) [abstract, theorems]: local qubits, local tomography and one continuous reversible interaction give full quantum theory. [Masanes and others 2014, 1111.4060](https://arxiv.org/abs/1111.4060) [abs]: of all ball dimensions only three allows entanglement, under local tomography and continuous reversible dynamics.
- [Patra and others 2023, 2208.13996](https://arxiv.org/abs/2208.13996) [abs]: information causality excludes the largest and the smallest composition of local quantum systems. [Arai, Hayashi, 2203.07968](https://arxiv.org/abs/2203.07968) [abs]: infinitely many other compositions come arbitrarily close to the quantum one under natural assumptions. So local qubits plus good joint tests don't fix composition.

**Relational ideas**
- [Höhn 2017](https://arxiv.org/abs/1412.8323), [Höhn and Wever 2017, 1511.01130](https://arxiv.org/abs/1511.01130) [relevant parts]: the nearest reconstruction. "Are the answers the same?" questions are compatible although the single ones exclude each other. Rules: limited information, complementarity, preserved information, continuous evolution with every consistent evolution possible; for many qubits also every consistent question, and tomographic locality. They derive qubit theory. That pairwise compatible questions are jointly compatible comes from a stated version of Specker's principle. **The pattern is used there; no physical law produces it.**
- [Mermin 1998, quant-ph/9801057](https://arxiv.org/abs/quant-ph/9801057) [abs]: correlations are real, the correlated values aren't. "Relations without relata", but within quantum theory.
- [Poulin 2005, quant-ph/0505081](https://arxiv.org/abs/quant-ph/0505081) [abs], [Bartlett, Rudolph, Spekkens 2007, quant-ph/0610030](https://arxiv.org/abs/quant-ph/0610030) [memory]: without a shared reference frame only relational quantities can be read. Both *start from* quantum theory. A missing frame by itself gives a restriction that ordinary physics also knows, not incompatibility.
- The bare fact is old: x₁−x₂ and p₁+p₂ commute (Einstein, Podolsky, Rosen 1935); so do XX and ZZ (Mermin–Peres square) [memory].

## 6. Statement (f): other explanations of 2√2

| Route | Assumes beyond no-signalling | Reaches | Read |
|---|---|---|---|
| [Information causality](https://arxiv.org/abs/0905.2292); [boundary](https://arxiv.org/abs/0906.3464); [without concatenation](https://arxiv.org/abs/2101.12710) | no more accessible information than bits sent | 2√2, part of the quantum boundary | abs; Uffink form from memory |
| [Macroscopic locality](https://arxiv.org/abs/0907.0372) | coarse statistics of very many copies are ordinary | the set Q₁, larger than quantum; 2√2 | relevant parts |
| [Many-box locality](https://arxiv.org/abs/1708.03067) | the same for N copies | inside quantum for finite N with fair answers; N → ∞ gives the quantum limit there | abs |
| [Local orthogonality](https://arxiv.org/abs/1210.3018) | exclusivity for spacelike events, several copies | with two copies only ≈ 0.72 instead of 0.707 (S ≈ 2.88) | relevant parts |
| [Sharp measurements stay sharp, Chiribella and Yuan](https://arxiv.org/abs/1404.3348) | sharpness under joining and parallel use | exclusivity principles; also where local tomography fails | abs |
| [Independent ideal experiments, Cabello 2019](https://arxiv.org/abs/1801.06347); [December 2026 preprint](https://arxiv.org/abs/2611.21448) | ideal measurements; every allowed correlation occurs | claims all quantum correlations, and the formalism | abs, extracts; very recent, not assessed |
| [Communication complexity](https://arxiv.org/abs/quant-ph/0508042) | not everything computable with one bit | S ≤ 3.27 only | abs, bound |
| [Uncertainty and steering](https://arxiv.org/abs/1004.2507) | strength of both given | S as a function of both; explains neither | abs |
| [Self-duality](https://arxiv.org/abs/1012.1215) | a class of symmetric, positive joint states | macroscopic locality, so 2√2 | relevant parts |
| [Limited preparation contextuality](https://arxiv.org/abs/1506.05174) | the quantum limit in a parity game | 2√2 | abs |
| [Purification reconstruction](https://arxiv.org/abs/1011.6451) | six axioms, local distinguishability among them | all of finite quantum theory | memory |

**Warning for every two-party limit:** the [almost quantum set](https://arxiv.org/abs/1403.4621) is larger than the quantum one and meets most of these principles [memory]. Information causality now seems to be an exception: an [October 2026 preprint](https://arxiv.org/abs/2610.41444) [abs] claims that the almost quantum set violates it. It [violates the no-restriction hypothesis](https://arxiv.org/abs/1707.02620) [abs], that is, the rule that every consistent measurement can be made. Reaching 2√2 is therefore weak evidence for quantum theory.

## 7. What to write, and what is open

1. For (a): "a variant of Cabello's two-copy argument, in which no-signalling and a jointly read comparison take the place of sharpness and exclusivity; equivalently the lemma of Andersson, Barnett and Aspect applied to XX and ZZ". Not "a new bound", nor "a new explanation of 2√2".
2. For (b): cite Czekaj, Horodecki and Tylec as the source. Drop "without local tomography" as a distinction.
3. The assumption that XX and ZZ are read together with the sum rule carries nearly all the weight, in Cabello as here. The only physical origin found in print is for a world with S ≤ 2 (section 8.5). Our possible contribution is a mechanism that goes beyond it, and in the worlds that separate the assumptions.
4. The points left open in the first pass are taken up in section 8.

## 8. Second pass

*Same tags. Citation lists are those shown by Semantic Scholar, read by title and abstract; they may be incomplete.*

### 8.1 Cabello, December 2026: ["Plenitude of ideal correlations explains quantum theory"](https://arxiv.org/abs/2611.21448)

[main text, version 2; not most of the appendices, nor every line of two proofs] A preprint; he says it can be regarded as a review of refined earlier results.

*Assumes:*
1. Every observable has an ideal measurement: repeatable, and disturbing no compatible observable. From this he derives two facts: pairwise compatible observables can be measured together, and pairwise exclusive events have total probability at most 1.
2. Independent experiments exist, with product probabilities.
3. **Plenitude:** every correlation that is possible in a theory with ideal measurements does occur.
4. For the full formalism, "Requirement T": states and effects are the same objects in all experiments, ideal events separate states, and there is one common representation.

*Claims:* with 1 to 3, the quantum set for every exclusivity graph. With 4, the (commuting-operator) quantum set for every Bell and contextuality experiment, then Hilbert space and the Born rule.

*Two steps I could not follow* (not a refutation): how Requirement T fixes the phases of the vectors (Theorem 8, step 2), and where complex rather than real numbers are singled out.

*Relation to our question:*
- He **takes incompatible observables as given**. Classical physics belongs to the same class of theories; there all observables are compatible. So there is no reason why relations can be read together while singles exclude each other.
- Two copies are used only through product events and step-by-step protocols. A new joint reading such as XX with ZZ is neither assumed nor explained. His 2014 assumption (III) is gone.
- *Deterministic underlying world:* his reading is that no inner property fixes the outcome. That is the opposite of our starting point, but it is an interpretation, not a theorem against a hidden deterministic layer.

### 8.2 Papers citing the 2005, 2014 and 2018 works

Gone through: 2005 (55 after a word filter), Choudhary and others (4), 2014 (24), 2018 (9), Selby and others (9). **Seen in none of them:** a derivation of 2√2 or of the ball from joint comparisons plus no-signalling beyond those in sections 2 and 3, or a physical mechanism. Statement (a) in our exact form was not seen either. Nearest:

- [Yu, December 2026, 2612.03447](https://arxiv.org/abs/2612.03447) [abstract, one section]. *Assumes* an uncertainty relation for each local state; for two complementary questions it reads x²+y² ≤ 1. With no-signalling and steering it *claims* exactly the quantum set for two parties, two questions, two answers. If right, it closes the gap in (d) for CHSH experiments: the disc for every conditional state is enough. The uncertainty relation is postulated.
- ["What Possibility Requires", December 2026](https://doi.org/10.5281/zenodo.25769909) [abstract only; a preprint, apparently not refereed]. *Assumes* a reusable device with two complementary parity readings, independent preparations and continuous local rotations. *Claims* that local answers cannot fix the joint state (reuse would give probability −1/4), and recovers a real-number quantum theory of two bits. Near our setting for (a); read in section 9.1.
- [Sun and others 2019, 1906.11807](https://arxiv.org/abs/1906.11807) [abs]: 2√2 from "no disturbance without uncertainty". [Banik and others 2012, 1206.6054](https://arxiv.org/abs/1206.6054) [abs]: how unsharp two questions must be made to be read together bounds S in any no-signalling theory.

### 8.3 The two reductions of (a), for checking by hand

**Notation.** Two equal, independent pairs. Near questions 1 = X, 2 = Z; far questions k, l = 1, 2. c₁ₖ = ⟨X bₖ⟩, c₂ₖ = ⟨Z bₖ⟩. P and Q are the results (±1) of XX and ZZ in one run. Bₖₗ is the product of the far answers when copy one is asked k and copy two l. g = ⟨PQ⟩.
**Input.** (i) Sum rule and independence: ⟨P Bₖₗ⟩ = c₁ₖc₁ₗ and ⟨Q Bₖₗ⟩ = c₂ₖc₂ₗ. (ii) For each far choice, P, Q and Bₖₗ have a joint distribution. (iii) No-signalling: g is the same for all far choices.

**Reduction A, to Andersson, Barnett, Aspect.**
1. Since |PB+QB| is 2 if P = Q and 0 otherwise, |⟨PB⟩+⟨QB⟩| ≤ 2·Prob(P=Q) = 1+g. Likewise |⟨PB′⟩−⟨QB′⟩| ≤ 2·Prob(P≠Q) = 1−g. By (iii) the sum is at most 2. This is their lemma.
2. Put B = Bₖₖ and B′ = B₁₂: c₁ₖ²+c₂ₖ² + |c₁₁c₁₂−c₂₁c₂₂| ≤ 2, for k = 1 and k = 2.
3. Add the two lines and drop the modulus: (c₁₁+c₁₂)² + (c₂₁−c₂₂)² ≤ 4.
4. S = (c₁₁+c₁₂)+(c₂₁−c₂₂) ≤ √2·√4 = 2√2. ∎

*Which assumption replaces ours:* **none.** Their lemma uses (ii) and (iii) for two quantities of one system. We add two copies, independence and the sum rule, that is, (i).

**Reduction B, to Cabello 2014.** Each of his tables has nine events: four make up the first event below, four the second, and one is the third.

| Table | Far choice | First | Second | Third |
|---|---|---|---|---|
| e | B₁₂ | P=+, B=+ | Q=+, B=− | P=−, Q=− |
| h | B₁₂ | P=−, B=− | Q=−, B=+ | P=+, Q=+ |
| f | B₁₁ | P=+, B=+ | Q=−, B=− | P=−, Q=+ |
| g | B₁₁ | P=−, B=− | Q=+, B=+ | P=+, Q=− |

1. Exclusivity: each row sums to at most 1.
2. e + h: ½(1+c₁₁c₁₂) + ½(1−c₂₁c₂₂) + ½(1+g) ≤ 2, so c₁₁c₁₂−c₂₁c₂₂ ≤ 1−g.
3. f + g: ½(1+c₁₁²) + ½(1+c₂₁²) + ½(1−g) ≤ 2, so c₁₁²+c₂₁² ≤ 1+g. The same rows with B₂₂, which are not in his tables, give c₁₂²+c₂₂² ≤ 1+g.
4. Add twice line 2 to the two results of line 3: again (c₁₁+c₁₂)² + (c₂₁−c₂₂)² ≤ 4.

*Which assumption replaces ours:* **sharpness** stands for the sum rule (the product of two sharp answers is itself a sharp result, readable with them), and **exclusivity** stands for (ii) and (iii). Under (ii) the three events of a row exclude each other in one joint distribution, so line 1 holds by itself. (iii) is needed only because e, h and f, g use different far choices but the same g. His (III), a joint distribution of P and Q, is **the same premise as ours**, not a weaker or stronger one.

### 8.4 The sign

Write s = XX·YY·ZZ for a pair: s = +1 "even", s = −1 "odd".

- **[Spekkens 2007](https://arxiv.org/abs/quant-ph/0401052)** [relevant parts]: a classical toy theory in which s = +1 for every pair, for any number of carriers. **So three carriers alone do not force odd.** This corrects the impression section 3 could give.
- **[Dakić, Brukner 2011](https://arxiv.org/abs/0911.0695)** [section VII]. *Assume:* limited information per carrier, local answers fix the joint state, continuous reversible changes between pure states. *Result:* for two bits exactly two solutions, odd and "mirror" (even). For three bits with every pair even: mirror changes on pairs 12 and 23 produce a state whose pair 13 is odd, and a probability −1/6 follows. So even is excluded **given these axioms and the same theory for all pairs**.
- **[Höhn 2017](https://arxiv.org/abs/1412.8323)** [sections 5.2.7 and 5.4]. *Assumes* among other rules complementarity, and that classical logic need not hold between incompatible questions. *Results:* (1) XX·ZZ and XZ·ZX are opposite. Equality is what definite values would give; he excludes it by that assumption. (2) For one pair the overall sign is a convention. (3) For three carriers, either all pairs are odd, or one is odd and two are even; the second case is a renaming on one carrier. Treating all alike gives odd.

*One line that joins the three* [proof]: renaming an answer on one carrier flips s for the two pairs that contain it. So for three carriers the product s₁₂s₁₃s₂₃ doesn't depend on names. It is +1 for definite contents and −1 in quantum theory. **The product is the physical sign. Nobody I read derives −1 from a mechanism:** it comes from continuity plus local tomography, or from giving up classical identities.

### 8.5 Origin of incompatibility

**One paper does derive it, in a deterministic classical world with the observer inside.**
**[Fankhauser, Gonda, De les Coves, "Epistemic horizons from deterministic laws", Synthese 2025, 2406.17581](https://arxiv.org/abs/2406.17581)** [main text, not the appendices].
*Assume:* (1) object and observer are systems of the same kind, with positions q and momenta p; (2) all interactions are reversible linear maps that keep the classical (symplectic) structure; (3) the observer reads only its own positions, which start in a known state; (4) it does not know its own momenta, nor the object beforehand.
*Result (Theorem 3.1):* the observer can learn a set of quantities together **if and only if** their Poisson brackets vanish. So q and p exclude each other, while q₁−q₂ and p₁+p₂ can be learnt together.
*Why, physically:* reading q pushes p by the observer's own unknown momentum. Reading q₁−q₂ pushes p₁ and p₂ by opposite amounts, so p₁+p₂ is untouched [second sentence: proof].
*Limits:* every quantity has a definite value. It reproduces [Spekkens' restriction](https://arxiv.org/abs/1409.5041) [relevant parts], which is local and non-contextual by construction. Hence even sign and S ≤ 2. The symplectic law and the unreadable momentum are put in. The authors leave full quantum theory open.
*Consequence:* "relations together, singles exclude each other" has a known mechanism: reversible back-action of an observer that cannot read its own conjugate part. We can't claim that as new. What is missing in print is a mechanism that also gives S > 2 or the odd sign. Related: [Hausmann and others 2023, 2207.07445](https://arxiv.org/abs/2207.07445) [abs], physical agents in the same toy theory. Nine citing papers seen; by their abstracts none goes beyond this to S > 2.

**The other proposed origins do not derive it:**

| Idea | What is shown | Derives incompatibility? |
|---|---|---|
| Conserved totals: Wigner, Araki, Yanase; [Loveridge 2020](https://arxiv.org/abs/2006.07047) [abs, introduction] | a conserved quantity limits sharp measurement of what does not commute with it; Loveridge reads this as "only relative quantities are observable" | No. Quantum theory is assumed |
| Missing reference: [Bartlett and others](https://arxiv.org/abs/quant-ph/0610030) [introduction, extracts], [Poulin](https://arxiv.org/abs/quant-ph/0505081) [abs], [Loveridge and others 2017](https://arxiv.org/abs/1703.10434) [introduction] | only symmetric or relational quantities can be read | No. Quantum theory is assumed |
| Rovelli's relational quantum mechanics [memory]; [Höhn, Wever](https://arxiv.org/abs/1511.01130) | limited information and complementarity as rules | No. They are postulates |
| Self-reference: [Szangolies 2018](https://arxiv.org/abs/1805.10668) [abs] | a limit on what can be known, from a fixed-point argument | proposed; not checked |
| Classical waves with zero-point noise: [Casado and others](https://pmc.ncbi.nlm.nih.gov/articles/PMC10047232/) [search extract] | partial Bell-state readings described by noise entering the apparatus | none seen; it uses the quantum Wigner function; not checked in full |

No source was found in which difference-only contacts are the origin. The review [Heinosaari, Miyadera, Ziman 2015, 1511.07548](https://arxiv.org/abs/1511.07548) says that the origins of incompatibility deserve future attention.

### 8.6 What changes

1. (a) and (b): the verdicts stand, now with both reductions written out.
2. (e): weaker for us. A mechanism for the pattern exists in print, for S ≤ 2.
3. Sharpened open question: what must be added to such a back-action world so that the far pair shows S > 2 without a signal? Definite contents, strictly local influence and freely chosen questions give S ≤ 2 (Bell). So a better local reading law alone cannot do it.
4. To read next: the proofs in 2612.03447.

## 9. Third pass: a reusable gate, and the gentle comparison

"Gentle" (line C1): a contact reads one comparison, say ZZ, and leaves every average compatible with ZZ as it was. "Destructive": the comparison gives its answer, and the two carriers are not used further in their old state.

### 9.1 Santiago, ["What Possibility Requires"](https://doi.org/10.5281/zenodo.25771509)

[sections 4 to 7, 9, 16, 18, 19 read; 8, 10, 12, 17 in part; the technical supplement not seen] Version 2, December 2026, one author, no peer review yet by its own statement; prepared with AI help.

**Assumes**
1. Probabilities, mixing, finite dimension, independent preparations, and boxes that act consistently beside untouched carriers. Local answers are *not* assumed to fix the joint state.
2. Each carrier has questions X and Z, four preparations with means (±1, 0) and (0, ±1), and reversible rotations through every angle of that plane.
3. One device G, the same at every use, with two exact tables: a, b → a, ab when both carriers are prepared and read in X; a, b → ab, b in Z. This is the controlled flip (CNOT).
4. An upper limit on size: at most 10 coordinates for a pair, or at most 139 for four carriers. He says that its physical reason is open.

**Results**
- *Theorem 1* (1 to 3 only): a pair needs at least 10 coordinates. With the nine given by separate answers, a second use of G would have an outcome of probability −1/4.
- *Theorems 2 and 4* (with 4): G undoes itself, and the pair states are exactly those of two real-number quantum bits.
- *Theorem 5:* the same for every number of carriers, as a part of the theory. A bit that only five carriers hold together can exist beside it (section 16), so the whole theory need not be quantum.
- *Theorem 8:* up to 12 % mean error in the tables, 10 coordinates are still needed.

**Does it treat our questions?**

| Question | Answer |
|---|---|
| CHSH, 2√2 | Not in the main text. 2√2 would follow from Theorem 4 |
| The ball | Only the disc x²+z² ≤ 1, and it comes **from the rotations**, not from comparing two copies |
| Why single questions exclude each other | Not explained; X and Z are given that way |
| A deterministic world underneath | No |
| Where G comes from | Assumed: "We do not try to derive its existence from elementary logic" |

**Relation to (a) and (b):** neither contains nor replaces them. His input is far stronger (rotations, a reusable gate, a size limit) and his result is stronger too. No change to our verdicts.

**Relation to C1's claim: close.** Use G, read Z on the first carrier, use G again: in his recovered theory this is the gentle ZZ reading [proof: G turns Z₁ into Z₁Z₂ and back]. His proof that no other pair states exist has the **same last step** as C1's: run preparation circuits backwards as tests, so that every pure state is a possible outcome, and require non-negative chances. Differences: he works without "single answers fix the joint state" and gets real numbers; C1 assumes it and gets the complex case. His closing question, what guarantees that a replacement preserves every relation, is near C1's question to the other lines. He leaves it open.

### 9.2 Is C1's claim already known?

**Part 1: gentle comparison ⇒ quantum pair states, if single answers fix the joint state.**

- **[de la Torre, Masanes, Short, Müller 2012, 1110.5482](https://arxiv.org/abs/1110.5482)** [main theorem and its proof from Theorem 1; conclusions]. *Assume:* identical carriers that are locally qubits, joint state fixed by local answers, at least one continuous reversible interaction. *Result:* all states, measurements and changes, for **any number of carriers**, are exactly quantum. The end of the proof is again "a state with a negative eigenvalue would give some available measurement a negative chance".
- *From a flip to a continuous interaction* [proof]: turn the control carrier about X by an angle between two CNOTs. The result is exp(iθXX), which is continuous and reversible. So CNOT plus free turns is already covered by their theorem.
- *From a gentle comparison to CNOT:* known within quantum theory. [Beenakker and others 2004, quant-ph/0401066](https://arxiv.org/abs/quant-ph/0401066) [abs]: a parity detector and single-carrier acts give a deterministic CNOT. By hand [proof], with a helper carrier in the state X = +: read ZZ gently on (control, helper), XX gently on (helper, target), then Z on the helper. For the answers +, +, + the result is exactly CNOT; the other answers differ by half-turns.
- **Consequence: C1's conjecture for many carriers follows** [proof, in outline, to be rebuilt by someone else]. *Needs:* the gentle rule also holds beside untouched carriers; free turns; a helper carrier; single answers fix the joint state. Then every pure state of n carriers, followed by single questions, is an available outcome. So every n-carrier state has non-negative chances for all of them, which means that it is a quantum state.

*Verdict:* **the mathematics is a short consequence of published results.** I did not find it stated with a gentle comparison as the premise. Write "a corollary of de la Torre and others, with a gentle parity reading in place of the reversible interaction". Not "a new characterisation of quantum theory".

**Neighbours**
- [Masanes, Müller, Pérez-García, Augusiak 2014, 1111.4060](https://arxiv.org/abs/1111.4060) [abs]: pairs of d-dimensional balls with continuous reversible dynamics and local tomography: only d = 3 has entangled states.
- [Krumm, Müller 2019, 1804.05736](https://arxiv.org/abs/1804.05736) [abs]: the same for circuits of many balls. If d ≠ 3, every reversible change is a list of single-carrier ones; not even ordinary computing is possible. These two should be cited beside C1's "number three". *Assumption used in place of C1's:* reversible gates instead of a turned linked pair.

**"Gentle" as a principle is known under other names**
- [Chiribella, Yuan 2014, 1404.3348](https://arxiv.org/abs/1404.3348) [abs]: ideal measurements should be repeatable "and, when extracting only coarse-grained data, they should allow the experimenter to retrieve the finer details at a later time". Reading ZZ alone is coarse-grained against XX, YY, ZZ together. **That is the gentle comparison as a postulate.** They draw limits near the quantum ones, not quantum composition.
- [Cabello 2026](https://arxiv.org/abs/2611.21448) (section 8.1): ideal measurements disturb no compatible observable. The same idea, again postulated.
- [Kleinmann 2014, 1402.3583](https://arxiv.org/abs/1402.3583) [abs]: a least-disturbing rule for a broad class of theories. It gives the usual quantum rule (Lüders), but also fits Spekkens' toy theory and a PR box. **So gentleness alone does not select quantum theory;** the local ball and the signed products do the rest.

*Nobody here explains why a contact should be gentle.* In the classical world of section 8.5 such a reading exists: q₁−q₂ is learnt and p₁+p₂ is untouched. There the reason is reversible back-action, with S ≤ 2. This is a partial answer to C1's question to the other lines.

**Part 2: destructive comparisons leave non-quantum three-carrier states possible (world T).**

- *Known:* non-quantum states of three carriers if only **local** quantum measurements are possible ([Acín and others 2010](https://arxiv.org/abs/0911.3606) [main theorems]; [Barnum and others 2010](https://arxiv.org/abs/0910.3952)). [Kleinmann, Osborne, Scholz, Werner 2013, 1205.3358](https://arxiv.org/abs/1205.3358) [abs]: for typical local measurements in general theories, pairs look nearly quantum, triples need not.
- *Known:* theories stable under repeated swapping need not be quantum: S = 4 ([Dmello, Ligthart, Gross 2024](https://arxiv.org/abs/2405.13819)), and seven families with stable CHSH value ([Dmello, Gross 2026, 2603.21347](https://arxiv.org/abs/2603.21347) [abstract, sections I and III in part]). Of these [Lisboa 2026, 2605.04931](https://arxiv.org/abs/2605.04931) [abstract, introduction] finds two realisable in quantum theory. These concern chains of linked pairs, not ball carriers with a non-quantum triple.
- *Known:* other rules for joining quantum systems with the same Bell predictions ([Erba, Perinotti, 2411.15964](https://arxiv.org/abs/2411.15964) [abs]).
- *Not found:* a non-quantum triple of ordinary qubits that stays consistent with full Bell-type comparisons of any two carriers in every network. Neither Acín and others nor de la Torre and others mention joint comparisons, swapping or teleportation in this connection.

*Verdict:* **possibly original**, as far as this search goes. It is the part worth checking by a second person, and worth a question to an expert. It agrees with de la Torre and others: world T must lack every continuous reversible interaction, and it does lack CNOT.

### 9.3 Summary

| Claim | Verdict |
|---|---|
| Gentle comparison ⇒ quantum pairs | Corollary of published work; the premise is worded differently |
| The same for many carriers (C1's conjecture) | Follows from the same work with a helper carrier; outline proof above |
| Gentleness as an axiom | Published (Chiribella and Yuan; Cabello; Kleinmann) |
| Gentleness explained by a mechanism | Not found, except in the classical toy world with S ≤ 2 |
| World T: all destructive comparisons, still not quantum | Not found; possibly original, modest in size (excess about 10⁻⁷ proved) |
| The line between them: destructive is not enough, gentle is | Not found stated in this form |

## 10. Late results

*Same tags. "Not found" refers to about a dozen searches in this pass, so it is weak evidence.*

| | Result | Verdict |
|---|---|---|
| 1 | All strings with an even number of Z, for every n, in one silent run ⇒ quantum averages (A1) | **Conclusion known, engine known, premise possibly new.** With a published theorem the proof is a few lines, and its constant improves |
| 2 | S² ≤ 8 + 16/g for 2g equally treated, dependent pairs (A1) | **Not found; possibly new.** Elementary, of the type "finite de Finetti" |
| 3a | Ω² ≤ 6ε (B1) | **Variant of a known theorem** (Pusey, Barrett, Rudolph). Three-question form and constant not found |
| 3b | Reading the mark gives a message of at least 3δ/2 (B1) | **Idea known**, constant elementary |
| 4a | One copy of one answer: S ≤ 2 + 4ε, copy right in at most (6−S)/4 (B2) | **Rediscovery**, exact formula in print |
| 4b | Influence in (S−2)/2 of the runs (B2) | **Known** |
| 4c | Dropped pairs: (S−2)/4 on average (B2) | **Subject known, this formula not found**; elementary |
| 5 | Squares of all 4ⁿ word averages add up to at most 2ⁿ (A2) | **Known in quantum theory** (purity). Derivation without Hilbert space for n > 1: not found; possibly new, short |

### 10.1 Strings of X and Z

**The same conclusion from many copies is in print.** [Navascués, Wunderlich 2009, 0907.0372](https://arxiv.org/abs/0907.0372) [theorem on averages and its statement for many settings]. *Assume* macroscopic locality: with very many pairs, the coarse total signals for all near questions have one joint ordinary law. *Result:* the two-answer averages are exactly quantum, for **any number** of questions on both sides. A1 has only two near questions. *Difference:* there, rough totals of endlessly many pairs; in A1, exact parities of n pairs, with a bound at each n.
Relatives: [Rohrlich 2014, 1408.3125](https://arxiv.org/abs/1408.3125) [abs]: 2√2 from no-signalling plus a classical limit in which near totals can be read together. [Many-box locality, 1708.03067](https://arxiv.org/abs/1708.03067) [abs]: with fair answers, all N together give the quantum set.

**The engine is a published product theorem.** [Cleve, Slofstra, Unger, Upadhyay 2008, quant-ph/0608146](https://arxiv.org/abs/quant-ph/0608146) [abstract, Theorem 1, related work]: the best quantum value of an XOR game (a test of two-answer averages) multiplies exactly when games are combined.
*A1's theorem from it* [proof, by hand, not in Lean]:
1. Take a test G with quantum value 1 and value V on the table c. Let V′ be the value on c after reversing the sign of the Z row.
2. Play n copies, n even, and keep only the near strings with an even number of Z. This kept test is half the sum of two n-fold tests: G, and G with the Z row reversed. Each has quantum value 1ⁿ = 1 by the product theorem. So the kept test has quantum value at most 1.
3. One silent run for all kept strings means that the table of these strings has an ordinary explanation (the near record is the shared instruction). Ordinary values are at most the quantum value.
4. With the sum rule, the kept test has value (Vⁿ + V′ⁿ)/2 on c. Since n is even, V′ⁿ ≥ 0. Hence **Vⁿ ≤ 2**, where A1 has 4. So S ≤ 2√2 · 2^(1/n), and n → ∞ gives V ≤ 1.

*Is it Lovász's bound?* **The same kind of argument, not the same statement.** Lovász: a quantity that multiplies exactly limits one that is only known for large powers, and the nth root removes the rest. Here the multiplying quantity is the quantum value of XOR games. Cleve and others show that it coincides with a relaxation by Feige and Lovász. In the exclusivity approach the graph version is explicit: [Acín, Fritz, Leverrier, Sainz 2015, 1212.4084](https://arxiv.org/abs/1212.4084) [section 7.3 in part] show that exclusivity for all numbers of copies of one experiment is a condition on the Shannon capacity. There the Lovász number and the capacity can differ, so copies alone don't always give the set Q₁. [Amaral, Terra Cunha, Cabello 2014, 1306.6289](https://arxiv.org/abs/1306.6289) [abs] reach the quantum set for self-complementary graphs.

*To write:* "a variant of macroscopic locality, with parity strings; proof by the product theorem for XOR games". Not found: the premise itself, the table A that passes two copies and fails three, and the remark that quantum tables away from right angles fail the premise.

### 10.2 Dependent pairs

Number in place of independence is the theme of de Finetti theorems for no-signalling boxes: [Arnon-Friedman, Renner 2015, 1308.0312](https://arxiv.org/abs/1308.0312) [abs]; Christandl and Toner 2009 [only as cited elsewhere]. They replace equally treated boxes by mixtures of independent ones, with an error that falls with the number. So the existence of some bound 8 + const/g is expected. A statement that joins it with joint comparisons and 2√2 wasn't found. Cite them as background.

### 10.3 The mark

**[Pusey, Barrett, Rudolph 2012, 1111.3328](https://arxiv.org/abs/1111.3328)** [main argument, equation (7), appendix B in part]. *Assume:* independent preparations have independent contents, and outcomes that quantum theory forbids occur with at most chance ε. *Result for two kinds of preparation and n bodies:* overlap of contents at most 2·ε^(1/n). For n = 2 that is **overlap² ≤ 4ε, the same form as Ω² ≤ 6ε**, with the same kind of step: both bodies have contents that fit every preparation, and then any answer is sometimes wrong.
*Differences:* three questions with random sign instead of two states; the three comparisons as the joint test; the error is an average and can be counted without quantum theory. Overlap of all three is a weaker notion than overlap of two.
- [Mansfield 2016, 1412.0669](https://arxiv.org/abs/1412.0669) [abs]: with a weaker independence, which allows a shared past, the argument fails; an explicit model is given. Compare this with B1's "shared surroundings": the theorem there speaks of contents *together with* the background, so the two don't contradict each other.
- [Barrett, Cavalcanti, Lal, Maroney 2014, 1310.8302](https://arxiv.org/abs/1310.8302) [abs]: bounds on the overlap without independence, for one system of larger dimension. [Bandyopadhyay and others 2014, 1306.4683](https://arxiv.org/abs/1306.4683) [abs]: general theory of excluding preparations. [Leifer's review, 1409.1570](https://arxiv.org/abs/1409.1570) [abs]: the place to look for further variants.

**Mark and message.** The preparations "X, Y or Z with random sign" look alike to every allowed test but differ in their contents. That is preparation contextuality.
- [Marvian 2020, 2003.05984](https://arxiv.org/abs/2003.05984) [abstract, definition]: calls it **inaccessible information**, measures it by the largest distance between contents of preparations that look alike, and bounds it from below by countable quantities. This is the closest relative of 1 − Ω and should be cited.
- [Valentini 2002, quant-ph/0106098](https://arxiv.org/abs/quant-ph/0106098) [abstract, main statements]: every deterministic hidden-variables theory with quantum statistics in "equilibrium" gives instantaneous signals, in general, when the hidden variables are distributed otherwise. **B1's point 3 (the evenly spread place of the lump holds up silence) is this theorem's message.**
- That a far choice among look-alike mixtures would become readable is the standard argument against better-than-quantum reading [memory: Gisin; Hughston, Jozsa, Wootters]. The bound 3δ/2 is a count over three cases; not found as such.
- *Uncertainty from no-signalling:* [Masanes, Acín, Gisin 2006, quant-ph/0508016](https://arxiv.org/abs/quant-ph/0508016) [abs]: randomness, uncertainty, monogamy and no perfect copying follow from no-signalling **plus** S > 2. This must be cited beside B1 and B2.

### 10.4 Copies and dropped pairs

- **(6−S)/4:** [Pironio and others 2010, 0911.3427](https://arxiv.org/abs/0911.3427) [figure captions and appendix in part]: under no-signalling alone, unpredictability is −log₂(3/2 − S/4), and 3/2 − S/4 = (6−S)/4. The quantum bound ½(1+√(2−S²/4)) is there too.
- **With an outside party who holds the copy:** [Augusiak and others 2014, 1307.6390](https://arxiv.org/abs/1307.6390) [introduction, Theorem 1 as stated, equation (7)]: for every no-signalling table of three places, I + 2·Prob(outsider misses the answer) ≥ 1, tight, where I is a chained Bell quantity. For two questions I = (4−S)/2 [proof, conversion by hand]. With error ε this is exactly S ≤ 2+4ε, or (6−S)/4 for the chance of being right. **The same theorem, and more general.** Earlier: [Toner 2006, quant-ph/0601172](https://arxiv.org/abs/quant-ph/0601172) [abs], [Barrett, Kent, Pironio 2006, quant-ph/0605182](https://arxiv.org/abs/quant-ph/0605182) [abs].
- *What may remain B2's own:* which single silences are needed, the reading as "surroundings make a fact ordinary", and `ordinary` for plans with decisions. Not searched separately.
- **Influence:** [Pironio 2003, quant-ph/0304176](https://arxiv.org/abs/quant-ph/0304176) [section on CHSH]: average communication at least S/2 − 1, reached; 0.414 bit at 2√2. The same number as B2's 41.4 %.
- **Dropped pairs:** Garg and Mermin 1987 and Larsson 1998: S ≤ 4/η − 2, where η is the least chance that one side answers when the other does; so 82.8 % at 2√2. Both as reported in [Larsson's review, 1407.0363](https://arxiv.org/abs/1407.0363) [part on detector efficiency]. [Branciard 2011, 1010.1178](https://arxiv.org/abs/1010.1178) [sections II, III in part]: the full set of selected tables that local contents can explain, for fixed efficiencies. They count losses **per detector**; B2 counts lost **pairs, averaged over settings**. The numbers 20.7 % and 29.3 % weren't found in that form. Don't claim them as new without asking someone from that field.

### 10.5 Words of n bodies

In quantum theory the sum of the squares of all 4ⁿ word averages is 2ⁿ times the purity of the state, so at most 2ⁿ. Two copies compared carrier by carrier measure exactly this ("Bell sampling": [Hangleiter, Gullans 2024, 2306.00083](https://arxiv.org/abs/2306.00083) [search extract]). For n = 1 the derivation without Hilbert space is [Czekaj and others 2018](https://arxiv.org/abs/1802.09510), section 3. For larger n no such derivation was found. It follows from the case n = 1 idea carrier by carrier, so call it "a direct extension". It bounds states but doesn't select them: A2's table W passes.

### 10.6 What to change in the reports

1. A1, section 3: cite macroscopic locality and the product theorem; the constant 4 can become 2.
2. B1: cite Pusey and others, Marvian and Valentini beside Ω² ≤ 6ε and point 3.
3. B2: call `one_copy` a known result (Augusiak and others; Pironio and others). Its own text already claims no novelty.
4. A2: call the n-body bound the purity bound, derived here from comparisons.

