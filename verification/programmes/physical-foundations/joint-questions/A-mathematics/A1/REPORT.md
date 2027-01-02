# A1: two copies, joint comparisons, silence. Which assumptions, how stable, how far?

**Answer.**
1. *Two copies give the number 2√2 and not the quantum set.* Table A = (1, 2/5; 2/5, −1) has S = 2.8, passes every two-copy test from both sides, and isn't quantum.
2. *Many copies give the full quantum set* for two near questions and any number of far ones. The near side must be able to ask longer strings (X or Z on each of n copies, an even number of Z) in one silent run. No sign, angle or ball is assumed.
3. *The premise isn't a general law, not even in quantum theory.* Comparisons of two questions fit together there only at right angles (or if the questions are ordinary together). Table Q = (4/5, 3/5; 4/5, −3/5) is quantum, S = 2.8, and fails.
4. *Agreement of local averages isn't enough*: S = 4 remains possible. It becomes enough if nothing steered from afar lies outside the linear span of near preparations.

**Words.** c(a,b): mean of near × far answer. Near questions X, Z. *Comparison beside the far answers*: its mean after multiplying by both far answers. *Silent*: the law of the near record doesn't depend on far questions. *Record*: what the joint question leaves. All Lean files: standard axioms, no sorry.

## 1. What the two-copy argument says
A silent joint question with the sum rule exists for c exactly when the table of products c(a,b)·c(a,b′) has an ordinary explanation by shared instructions [Lean `two_pass`, `two_need`]. In short: the pair is stranger than ordinary, its table of comparisons is ordinary.

| Assumption | Status |
|---|---|
| Positive chances | needed, only for the near record with the product of the far answers |
| Independent pairs | **replaceable by number.** 2g equally treated pairs with any dependence: S² ≤ 8 + 16/g [Lean `many`]. With two dependent pairs S = 3 is possible (last round) |
| Equal pairs | weakly needed. A difference κ enters only as κ² [Lean `errors`]; last round's example with S = S′ = 3, κ = ½ reaches this bound |
| Second pair turned round | allowed without any symmetry: still S² ≤ 8 [Lean `turned`]. This was open |
| Silence | needed. For S² ≤ 8 only two equalities, for the product of the two comparisons |
| Sum rule beside the far answers | needed; see 2 |
| Fair answers, sign, half-step, local tomography, right answers in each run | not used |

**Errors** [Lean `errors`]. ((S + S′)/2)² ≤ 8 + 4κ² + 16ε + 4η. ε: largest miss of a comparison beside the far answers against the product of the pair means; imperfect independence is included. η: visible change. For small errors S ≤ 2.83 + 2.83 ε + 0.71 η + 0.71 κ². *Finite statistics:* with M runs per choice each mean is uncertain by about 1/√M. So ten thousand runs settle ε to about 0.01 and the ceiling to about 0.03, provided that the runs are fair samples.

## 2. Three kinds of agreement
1. **Local averages** for independently prepared carriers.
2. **Beside the far answers.** This is what the theorem needs.
3. **In each run.** If asking both comparisons first and X on both carriers afterwards always gives the noted XX, and the joint question doesn't change the law of (product of X answers, far answers), then 2 follows; likewise Z [proof, one line]. If both would-be answers existed in each run, S ≤ 2 (last round). So agreement in each run can hold for each comparison in its own follow-up, never for both at once when S > 2.

**From 1 to 2.** A carrier whose far partner answered v is a near preparation. Choosing preparations by a coin makes the comparison's mean linear in each carrier. So a sum rule for independently prepared carriers holds for everything in their linear span [Lean `steered`]. If steered carriers lie in this span, 1 gives 2. Silence isn't needed for this step. A property of the *couple* that neither carrier shows is harmless, as long as the mean is linear in each carrier.

**Counterexample otherwise** [Lean `marks`]. Carriers have two marks that no single question shows. Near preparations have none; steered carriers do. All chances are positive, the sum rule holds for all near preparations, the far question changes nothing on average, marks included, and S = 4.
So the physical premise is: **nothing arrives through the link that lies outside the linear span of near preparations.** This is sufficient; I haven't shown it necessary. An inhabitant can test the sum rule on near preparations. They can't see a mark that way; only the sorted comparison beside the far answers shows it.

## 3. Beyond S
**Two copies aren't enough** [Lean `A_passes_two`]. A has A(a,b) = A(b,a), so either side may compare. With straight (XX, ZZ) and crossed (XZ, ZX) comparisons and single questions on both sides, all 36 joint laws exist and both sides are silent [finite, `twosided.py`]. More copies used in separate couples add nothing [proof: products]. The same family (1, y; y, −1) at y = √2 − 1 reaches S = 2√2 without being quantum.

**All copies are enough** [Lean `all_copies`, `vectors`]. Suppose that for every n the near side can ask all strings with an even number of Z in one silent run, with the sum rule beside the far answers. Then there are unit vectors whose inner products are c. By Tsirelson's theorem [memory] this is the quantum set of two-answer averages.
*Why:* in the n-fold game the joint record can only gain what the quantum value allows, up to a fixed factor. For a test of quantum value 1 and value V on c, Vⁿ ≤ 4 for even n [Lean `core`]. Large n removes the factor. For S: S ≤ 2√2 · 4^(1/n).
Table A already fails with three copies [finite, exact integer inequality, `strings.py`].

**Converse, in part** [Lean `right_angle`]. If x² + y² ≤ 1 in every far column, the strings can be asked for all n. The law is explicit: chances (1 ± Re ∏(xᵢ ± i yᵢ))/2ⁿ⁺². The disc is just what keeps them positive. Quantum tables at other near angles can fail: Q needs a comparison error of at least 3/50, and at 45° one of at least 0.10 [Lean `quantum_fails`, finite, proof]. Ordinary tables such as (1,1;1,1) pass, so passing doesn't force the disc.
So: *disc ⊂ passing ⊂ quantum*, both strict. I haven't characterised the passing set.

**Not settled.** Three or more near questions: the same proof loses a factor that grows with n (three letters allow at most about 2ⁿ of 3ⁿ compatible strings), so chained inequalities with many near questions aren't covered. Averages only; single-answer biases and more than two places aren't covered.

## 4. Swapping is forced [Lean `swap`]
If pair 1 agrees perfectly on both questions, then after the near side reads the comparisons the far partners, which never met, carry pair 2's **whole** Bell value, when runs are sorted by the near record: some record of positive chance has sorted value at least S′. Without the record they look independent. So any mechanism for the joint question must also do this at a distance, for settings chosen later. That is a strong test for line B: a mechanism must show not only the near contact, but also how the two links pass this on.

## 5. Outside, inside, supplied
| | |
|---|---|
| Outside | the implications above, for finite tables |
| Inside | near and far observers can measure c, each comparison, each string and the near law, and compare notes later. All tests need only records |
| Proved step | assumptions ⇒ result. Models: `right_angle` (a law written down, no mechanism), A, `marks` |
| Not shown | that an observer in any of our worlds can ask the joint question |
| Supplied | that the joint question exists, its sum rule, independence or equal treatment, the link |
| Better equipment | more copies make the restriction stronger, if long strings can be asked |

**Is quantum structure hidden in it?** Yes, in one place: that even strings fit together. In quantum theory this is the right-angle rule (two strings fit if they differ in an even number of places). The sign isn't put in. The premise should be stated as "there are *some* pairs of questions like this", never "all pairs are".

**Against my first account.** All expectations held. I had doubted point 4 there (all copies). Two searches in `strings.py` marked "undecided" are only numerical.

*Files:* `Strings.lean`, `Strings2.lean`, `Robust.lean`, `strings.py`, `twosided.py`, `check.sh`, `check.log`. CPU 191 s of 200.
