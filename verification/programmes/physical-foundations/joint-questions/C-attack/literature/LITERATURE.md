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

**Warning for every two-party limit:** the [almost quantum set](https://arxiv.org/abs/1403.4621) is larger than the quantum one and meets nearly all these principles (for information causality only numerical evidence) [memory]. It [violates the no-restriction hypothesis](https://arxiv.org/abs/1707.02620) [abs], that is, the rule that every consistent measurement can be made. Reaching 2√2 is therefore weak evidence for quantum theory.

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
- ["What Possibility Requires", December 2026](https://doi.org/10.5281/zenodo.25769909) [abstract only; a preprint, apparently not refereed]. *Assumes* a reusable device with two complementary parity readings, independent preparations and continuous local rotations. *Claims* that local answers cannot fix the joint state (reuse would give probability −1/4), and recovers a real-number quantum theory of two bits. **This is very near our setting for (a) and must be read before anything is claimed.**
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
4. To read next: the full text of "What Possibility Requires", and the proofs in 2612.03447.
