# D7: gentle joint questions for carriers with more than two levels

*Research record by one AI participant, no second reader. Nothing adopted; no premise or status changes.* Tags: [Lean] [proof] [numerical] [memory]; U universal, O open. "[proof]" means on paper, by me, unchecked.

**Fixed before computing.** *Proposition:* gentle readings of all sharp questions, joint ones included, with single-state levels and no corners, give S ≤ 2√2 for carriers with any number of levels. *Counterexample sought:* a three-level carrier with S > 2√2, or a non-quantum one with S ≤ 2√2, that passes. *Stop:* proof, counterexample, or a table of the missing link.

## 1. Answer
1. **The proposition is true, on paper, for carriers of finite dimension** [proof; key steps in Lean]. The premise forces every such carrier to be a *Jordan cell*: real, complex or quaternionic quantum, a ball of any dimension, the three-level octonionic cell, or a sum of these. Digits are included. Then S ≤ 2√2 with *any* partner.
2. **It doesn't single out quantum theory.** All Jordan cells pass, the octonionic one too, as far as separate starts and separate tests can show. So a non-quantum carrier with S ≤ 2√2 that passes exists.
3. **Round two-level faces are not enough.** Two discs glued at one point have only discs and segments as two-level faces, yet S = 3.05 [numerical]. This carrier already fails a single gentle reading.
4. **The pair question does the work.** It gives a two-sided *flow* of the carrier for each sharp question. All else follows from that.

## 2. Setting
C is the cone of (weighted) states of a carrier, V its space, u the total chance. A question e has the levels "surely yes" F₁ and "surely no" F₀. They span V₁ and V₀. The rest of V is called Z.

- **Sharp, no corner (R):** a possible test that is surely "no" on both levels of e is always "no".
- **Enough questions (E):** every pure state is the whole "yes" level of some sharp question.
- **All tests (T):** every test without negative chances exists.
- **Pair premise (G2):** for sharp e on the first and f on the second of two alike carriers, "both yes" has a gentle reading. Only its "not both yes" branch N is used. N respects mixtures and gives no negative chance in separate tests. It leaves alone each start with a sure "no" on one side. It gives 0 for "yes, yes". The names yes and no may be exchanged in e or f.

Not used: undoing, a scalar product, gentle readings of single questions (they come out), what the joint space is.

## 3. The proof
**Step 1, tangent step [Lean `tangent`, `right_yes`, U].** If the test f on B excludes B's start y, then what is left on A is surely "yes". *Reason:* A's chance of "no" is a possible test of A's start, and it vanishes at both levels. By (R) it is 0.

**Step 2, flow [Lean `flow`, U].** Take an average z of A that vanishes at both levels, and a start x with z(x) = 1. Define L y by f(L y) = z(N(x,y)f). Then L = 0 on V₁, L = 1 on V₀, and f(L y) = 0 whenever f(y) = 0. So L is tangent to the cone at every boundary point, in both directions. Hence exp(tL) maps C onto itself for all real t [memory: standard lemma on such maps].
- *Also [Lean `no_overlap`]:* V₁ and V₀ share no direction. This kills box and stadium.

**Step 3, the factor is ½ [proof].** Differences of such L vanish on V₁ and V₀, so they fix an interior state and only turn Z. Their trace is 0. Take partial traces of N over A and over B. "Both yes" gives a flow with one common factor k on Z for A and B. "Yes on A, no on B" gives k for A and 1−k for B. So k = ½. *Result:* **(yes, Z, no) → (eᵗ yes, Z, e⁻ᵗ no) keeps the cone.** If Z = 0 (digits) this follows at once from the starts with a sure "yes" on B. For t → ±∞ this gives the gentle readings of the single question.

**Step 4, every average is a sum of sharp answers [proof].** Let g be largest at the pure state a. By step 3, a + e⁻ᵗ n ± e^(−t/2) w is a possible state for w in Z and suitable n. So g vanishes on Z, and g = g(a)e + (g on the "no" level). Repeat there. This gives g = Σ λᵢeᵢ with eᵢ(aⱼ) = 0 for i ≠ j and Σ eᵢ = u.

**Step 5, self-duality [proof].** Let 𝔤 be all generators of flows of C, 𝔨 those that keep u, and T_e the flow of e acting on averages (T_e u = e).
- All T_e are trace-orthogonal to 𝔨. So g ↦ T_g is well defined and linear, with T_g u = g.
- Put β(g,h) = tr T_(T_g h). It is symmetric, because the 𝔨-part of [T_g,T_h] has trace 0.
- Averages in the Z-part of e have tr T = 0. (Split T_h by its steps under T_e. The double steps would give negative chances, so they vanish. The step-0 part keeps u, so it lies in 𝔨.) Hence β(e,h) = c_e·h(a) with c_e = 1 + ½ dim Z > 0.
- So β(g,g) = Σ cᵢλᵢ² > 0, and β turns the cone of tests exactly into the cone of states. The cone is self-dual.
- The flows of the eᵢ carry u to any Σ λᵢeᵢ with λᵢ > 0. So the cone is homogeneous.
- A homogeneous self-dual cone is the cone of squares of a Euclidean Jordan algebra [memory: Koecher, Vinberg]. The list in section 1 is Jordan, von Neumann, Wigner [memory].

**Step 6, S ≤ 2√2 [proof; last line Lean `last_step`; numerical for octonions].** Let A₀, A₁ be two ±1 questions of a Jordan cell. Bob's answers split Alice's state ρ into parts, so S ≤ ρ(|A₀+A₁| + |A₀−A₁|). The two squares are 2 ± 2A₀∘A₁. Their roots add to at most 2√2. The partner and the joint space may be anything. Unsharp questions are mixtures of sharp ones.

## 4. The four tasks
| Task | Verdict |
|---|---|
| (a) All two-level faces become balls? | Yes, but only as a consequence of the whole result |
| (b) Gentle single readings plus ball faces enough? | Not shown. Missing link: the flow of step 3 ("elliptic" in Iochum and Shultz [memory]). For two levels the fourth-power carrier has the readings and not the flow. A three-level body with all single readings and ball faces that isn't Jordan: O |
| (c) Which cells allow "both yes" on pairs? | All Jordan cells, seen through separate tests [Lean `every_jordan_cell` with g² ≤ 4G₀G₁, which step 3 and the mirror (Z → −Z) give] |
| (d) S ≤ 2√2 for pairs? | Yes, if one side is a Jordan cell |

**Glued discs.** States are real 3×3 matrices without a 2–3 entry. A question with levels {b,c} and {b′,c′} on the two discs has no gentle reading: the "yes" part of the common point would be p·b by one disc and p·c by the other [proof].

**Octonionic and real three-level cells, finer point [proof].** Nothing turns Z while keeping V₀. So N is unique through separate tests, with factor ½ on Z–Z. Reading twice gives ¼, not ½. But the state after the first reading is certain for "not both yes" and should stay. So here the joint state must hold something that separate tests don't show. Real quantum theory has such a joint state. For octonions I know of none [memory: they are said not to compose]: O.

## 5. Gap against the published theorem (van de Wetering, arXiv 1803.11139; reported by the coordinator, not read here)
His premise: a product a&b ("ask a gently, then b") for *all* effects, with symmetry of zero products and associativity. The result is the same class.

| His axiom | In single gentle sharp readings? | From the pair premise? |
|---|---|---|
| Unsharp a have a product | **No.** This is the real gap. The filter (q, √q, 1) on (yes, Z, no) can give negative chances; the fourth-power carrier shows it | **Yes, step 3:** the filter is the flow itself |
| a&b = 0 exactly if b&a = 0 | Not by itself; for two levels it is free | **Yes, step 5:** c_a·e_b(a) = c_b·e_a(b) for the single-state questions; all others after Jordan |
| Associativity, closure for compatible a, b | Not by itself | Yes, but only after the Jordan result |
| Joint product (a₁×a₂)&(b₁×b₂) and local tomography, giving complex quantum | No | **No.** This is what still separates complex quantum from the other cells |

The likely gain named by the coordinator, symmetry, does come out. But the first and decisive gain is unsharp filters.

## 6. Assumptions
| Assumption | Standing |
|---|---|
| Mixtures, separate tests without negative chances | derived if chance is ignorance / basic |
| Finite dimension; all tests (T) | extra |
| **(E) every pure state is the whole "yes" level of a sharp question** | **extra; the named premise.** The brief contains it ("each level given by one state"). Without it: O |
| (R) no corner | extra; here it holds for digits too, unlike D6's "round" |
| **(G2) gentle "both yes" for all pairs of sharp questions** | extra; close to quantum in disguise |

**Strongest objections.** (1) G2 is a condition on all sharp questions of all carriers, and no observer need for it is known. (2) Steps 3 to 5 are only on paper; they need a second reader. (3) Novelty risk is high: steps 4 and 5 are near Alfsen and Shultz, Iochum, and van de Wetering. New, as far as I know, is only the way from "both yes" on a pair to the flow. (4) Classical digits pass.

## 7. For the central question, and recommendation
- *Learning a joint answer without learning the parts* bounds S by 2√2 for carriers of all sizes. It selects "Jordan", not "quantum", and not "non-classical".
- It is a condition on all carriers, so it could select. But OI gives no reason for it.
- **Consolidate:** a second reader for steps 3 to 5, and Lean for step 3 if this is kept. Then **stop** this line. The one open question worth a short look: does "certain linked states stay too" exclude octonions and leave only complex quantum when separate tests fix the joint state?

## 8. Evidence
`Pairs.lean`: Mathlib, no `sorry`, standard axioms. `check.py` (uses `glued.py`): about 8 s, "all as expected"; own octonion code; control: factors 0.3, 0.45, 0.55, 0.7 in place of ½ give negative chances.
