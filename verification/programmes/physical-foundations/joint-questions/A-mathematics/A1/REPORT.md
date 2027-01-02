# A1: two copies, joint comparisons, silence. Which assumptions, how stable, how far?

**Answer.**
1. *Two copies give the number 2√2 and not the quantum set.* Table A = (1, 2/5; 2/5, −1) has S = 2.8, passes every two-copy test from both sides, and isn't quantum.
2. *If all numbers of copies are allowed, only quantum tables remain, though not all of them.* If, for every number of independent equal pairs, one silent run could read all strings of X and Z with an even number of Z, with the product averages beside the far answers, then the averages of these two near questions with finitely many far ones are inner products of unit vectors [Lean], hence quantum [published: Tsirelson]. In quantum theory this premise is a joint measurement of all the carriers that exists only when X and Z are at right angles (or ordinary together), and the conclusion was already known from macroscopic locality; so the result sharpens the question of why relations can be read together, and doesn't answer it. *(Wording by the critic AY, who also proved the theorem by another route; made more exact after the Lean audit LX.)*
3. *The premise isn't a general law, not even in quantum theory.* Comparisons of two questions fit together there only at right angles (or if the questions are ordinary together). Table Q = (4/5, 3/5; 4/5, −3/5) is quantum, S = 2.8, and fails.
4. *Agreement of local averages isn't enough*: S = 4 remains possible. It becomes enough if nothing steered from afar lies outside the linear span of near preparations.

**Words.** c(a,b): mean of near × far answer. Near questions X, Z. *Comparison beside the far answers*: its mean after multiplying by both far answers. *Silent*: the law of the near record doesn't depend on far questions. *Record*: what the joint question leaves. All Lean files: standard axioms, no sorry.

## 1. What the two-copy argument says
A silent joint question with the sum rule exists as soon as one number e fits all products [Lean `two_pass`]. Conversely it forces such an e [Lean `Run.facet`; joining the two forms: proof]. That this means an ordinary explanation by shared instructions is the known theorem for two questions against any number [proof]. In short: the pair is stranger than ordinary, its table of comparisons is ordinary.

| Assumption | Status |
|---|---|
| Positive chances | needed, only for the near record with the product of the far answers |
| Independent pairs | **replaceable by number.** 2g equally treated pairs with any dependence: S² ≤ 8 + 16/g with a fixed half-and-half choice of far questions [Lean `many`], and S² ≤ 8 + 4/g if the far question is drawn at random pair by pair [proof by AY, Lean `many_random`]. The comparison must match the *joint* averages of singly asked pairs, for each of the four far choices. With two dependent pairs S = 3 is possible (last round) |
| Equal pairs | weakly needed. A difference κ enters only as κ² [Lean `errors`]; last round's example with S = S′ = 3, κ = ½ reaches this bound |
| Second pair turned round | allowed without any symmetry: still S² ≤ 8 [Lean `turned`]. This was open |
| Silence | needed. For S² ≤ 8 only two equalities, for the product of the two comparisons |
| Sum rule beside the far answers | needed; see 2 |
| Fair answers, sign, half-step, local tomography, right answers in each run | not used |

**Errors** [Lean `errors`]. ((S + S′)/2)² ≤ 8 + 4κ² + 16ε + 4η. ε: largest miss of a comparison beside the far answers against the product of the pair means; imperfect independence is included. η: visible change. For small errors S ≤ 2.83 + 2.83 ε + 0.71 η + 0.71 κ². *Finite statistics:* with M runs per choice each mean is uncertain by about 1/√M. So ten thousand runs settle ε to about 0.01 and the ceiling to about 0.03, provided that the runs are fair samples. *All this is for two copies.* With n copies and string errors ε the proof gives (S/2√2)ⁿ ≤ √2 + 2^(n/2)·ε [proof], so the allowed error must shrink like 2^(−n/2). An inhabitant can refute "for every n" at some finite n, but can't confirm it.

## 2. Three kinds of agreement
1. **Local averages** for independently prepared carriers.
2. **Beside the far answers.** This is what the theorem needs.
3. **In each run.** If asking both comparisons first and X on both carriers afterwards always gives the noted XX, and the joint question doesn't change the law of (product of X answers, far answers), then 2 follows; likewise Z [proof, one line]. If both would-be answers existed in each run, S ≤ 2 (last round). So agreement in each run can hold for each comparison in its own follow-up, never for both at once when S > 2.

**From 1 to 2.** A carrier whose far partner answered v is a near preparation. Choosing preparations by a coin makes the comparison's mean linear in each carrier. So a sum rule for independently prepared carriers holds for everything in their linear span [Lean `steered`]. If steered carriers lie in this span, and two carriers sorted by two separate far answers count as an independent pair of near preparations, 1 gives 2. Silence isn't needed for this step. A property of the *couple* that neither carrier shows is harmless, as long as the mean is linear in each carrier.

**Counterexample otherwise** [Lean `marks`]. Carriers have two marks that no single question shows. Near preparations have none; steered carriers do. All chances are positive, the sum rule holds for all near preparations, the far question changes nothing on average, marks included, and S = 4.
So the physical premise is: **nothing arrives through the link that lies outside the linear span of near preparations.** This is sufficient; I haven't shown it necessary. An inhabitant can test the sum rule on near preparations. They can't see a mark that way; only the sorted comparison beside the far answers shows it.

## 3. Beyond S
**Two copies aren't enough** [Lean `A_passes_two`]. A has A(a,b) = A(b,a), so either side may compare. With straight (XX, ZZ) and crossed (XZ, ZX) comparisons and single questions on both sides, all 36 joint laws exist and both sides are silent [finite, `twosided.py`]. More copies used in separate couples add nothing [proof: products]. The same family (1, y; y, −1) at y = √2 − 1 reaches S = 2√2 without being quantum.

**All copies are enough** [Lean `all_copies`, `vectors`; finitely many far questions]. Suppose that for every n the near side can ask all strings with an even number of Z in one silent run, with the sum rule beside the far answers. Then there are unit vectors whose inner products are c. By Tsirelson's theorem [memory] this is the quantum set of two-answer averages.
*Why:* one silent record makes the table of strings ordinary, and the quantum value of a test on averages multiplies under copies. That product theorem is known (Cleve, Slofstra, Unger, Upadhyay 2008); `core` carries its own version. Let a test have quantum value q and value w on c. For tests on two far columns with orthogonal rows, (w/q)ⁿ ≤ 2 for even n [Lean `core`]; for other tests [proof]. So S ≤ 2√2·2^(1/n), and 2^(1/(2n)) if only the even rows are counted [proof]. For S alone two copies already give 2√2; the gain lies in the other tests.
*What is quantum in the premise.* No sign, angle or ball is written into the hypotheses. But "an even number of Z" *is* the quantum rule for which strings fit together when X and Z are at right angles. In quantum theory the whole question is a complete joint measurement of the n carriers (Bell measurement for n = 2, GHZ for more). That is much more than comparing couples.
Table A already fails with three copies [finite, exact integer inequality, `strings.py`].

**Converse, in part** [Lean `right_angle`]. If x² + y² ≤ 1 in every far column, the strings can be asked for all n. The law is explicit: chances (1 ± Re ∏(xᵢ ± i yᵢ))/2ⁿ⁺². The disc is just what keeps them positive. This shows only that the table is *consistent* for separately linked copies. It isn't a measurement that can be used: on two near halves linked to each other (XX = ZZ = 1) it gives the chance −1/8. The quantum measurement has YY terms that repair this. Quantum tables at other near angles can fail: Q needs a comparison error of at least 3/50, and at 45° one of at least 0.10 [Lean `quantum_fails`, finite, proof]. Ordinary tables such as (1,1;1,1) pass, so passing doesn't force the disc.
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
| Better equipment | the premise for all n together is stronger than for two. One larger n alone needn't be: table Q fails at n = 2 and seems to pass at n = 3 [numerical], because these strings have no blank places |

**Is quantum structure hidden in it?** Yes, in one place: that even strings fit together. In quantum theory this is the right-angle rule (two strings fit if they differ in an even number of places). The sign isn't put in, the choice of strings is. The premise should be stated as "there are *some* pairs of questions like this", never "all pairs are".

## 6. Known in print (from C2's reading, `C2/LITERATURE.md`)
- *Two copies.* The inequality behind it is the lemma of Andersson, Barnett and Aspect (2005), with XX and ZZ as the two near quantities. Cabello (2014) has the same two-copy construction and the same joint reading; he assumes sharp measurements and exclusivity where we use the sum rule and silence. 2√2 from two copies isn't new.
- *All copies.* Macroscopic locality (Navascués, Wunderlich 2009) gives the same conclusion for **any** number of questions on both sides. Its premise holds in quantum theory at every angle, so it is the more natural principle. The engine is the product theorem named above.
- *Not found in print, perhaps new:* the string premise itself, table A (passes two copies, fails three), the failure away from right angles, and S² ≤ 8 + 4/g for dependent pairs. Background for the last: de Finetti theorems.

**Against my first account.** All expectations held. I had doubted point 4 there (all copies). Two searches in `strings.py` marked "undecided" are only numerical.

*Files:* `Strings.lean`, `Strings2.lean`, `Robust.lean`, `Dependent.lean`, `strings.py`, `twosided.py`, `check.sh`, `check.log`. CPU 195 s: 191 of 200 for the main work, 4 s for `Dependent.lean` under a later allowance. Corrections after the critic's report (AY) are entered above.
