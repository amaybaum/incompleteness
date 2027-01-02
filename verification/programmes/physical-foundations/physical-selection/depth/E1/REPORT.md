# E1: is there a flow that drives different laws towards quantum mechanics?

*Depth stage. Research draft, nothing adopted. One AI investigator, no second reader yet.* Tags: [Lean] [proof] [finite] [numerical] [reading]. U universal, T typical under a named law, C construction, O open. "Memory" = literature quoted without looking it up.

**Set before computing.** *Proposition:* some physically justified map has the quantum structure as attracting fixed point, with classical and box structures repelling or not reached. *Smallest example:* two carriers, each seen through a coarse instrument with two numbers; the comparison score S (classical ≤ 2, quantum ≤ 2√2, boxes ≤ 4). *Counterexample looked for:* a second end point for each flow, or an S that depends on the start. *Stop:* a verdict for each of (a) to (e), and one exact theorem or counterexample for the best one. The rule has fired.

## 1. Answer
1. **The proposition is refuted for all five flows tested.** Classical physics is never left by local coarse-graining, and none of the flows has quantum mechanics as its only attracting end.
2. **One half of it survives.** Observers who reach only a few *typical* numbers of a carrier see a nearly round carrier, whatever lies below. Then two-sided comparisons obey S ≤ 2√2. So the quantum *ceiling* can be universal. As I remember it, this is known (Kleinmann, Osborne, Scholz, Werner 2013). It isn't new here.
3. **The ceiling isn't reached, and the actual value depends on the start** [proof, C]. A classical start gives 2. A box world with all tables allowed gives exactly **π/√2 ≈ 2.221**. Large quantum carriers give no value above 2 [numerical].
4. **There are competitors.** If a few fine questions dominate the instrument (heavy tails), the same grouping has a whole line of other end points. They give S ≥ 4^(1/α), up to 4 [proof].
5. **Rounding and composition pull against each other** [proof, U in its class; core in Lean]. A pair of carriers with sharp questions is never round. So "few typical numbers" can't explain one carrier and the pair at the same time.

## 2. Verdict for each flow
| Flow | Classical start | Quantum start | Beyond-quantum start | Verdict |
|---|---|---|---|---|
| (a) many copies, only the sign of the total is read | stays classical | classical after **one** step | tables with every E = ±1 are fixed; those with every |E| < 1 end classical after more steps | attracts **classical** |
| (b) noise; local grouping and wiring | stays classical | stays quantum | one family flows to the full box; any white noise tested sends it back | **neither**; 2√2 is no divide |
| (c) central limit for fluctuations | Gaussian, ħ = 0 | Gaussian, ħ set by the state | covariances don't move | **no selection**; ħ is quantum input |
| (d) few typical numbers of a big carrier | round, S = 2 | round, S not above 2 in the runs | round, S = π/√2; heavy tails up to 4 | **ceiling only** |
| (d′) repeated lossy contacts | one number left | one number left | one number left | attracts **a classical bit** |
| (e) deterministic law with ignorance | classical chances, diffusion, waves of means | – | – | **classical** |

## 3. Exact statements
**General barrier** [proof, known, U]. Let R consist of local choices of preparation and test, forgetting, shared dice, grouping and wiring. If the starting tables have a common classical explanation, so do the resulting ones. The same holds with "quantum" for "classical". So classical worlds can't be a repelling end of any such flow. A flow towards nonclassical behaviour needs something else: influence between the sides within the run, or nonclassical carriers from the start.

**(a) Signs** [proof; finite check]. The sign of the total deviation of many copies turns a table with even chances and agreement E into E′ = (2/π) arcsin E.
- S = 2√2 with equal entries goes to exactly 2. For two questions a side, a table of agreements is quantum exactly if its image has S ≤ 2 (criterion of Tsirelson, Landau, Masanes, memory).
- So here the quantum set is the set that becomes classical *in one step*. That is macroscopic locality (Navascués, Wunderlich, memory). It is a filter one may demand, not an attractor. Repeating the step makes every table with |E| < 1 classical.
- Mean values of many copies are sharp. Read alone, they form a classical body whatever the carrier is.

**(b) Noise and wiring** [exact finite check]. Take a share e of full box and 1−e of shared coin, S = 2+2e. One known two-copy wiring (Brunner, Skrzypczyk, memory) maps e to (3e−e²)/2.
- 0 repels and the full box attracts. Every S just above 2 in this family is already outside the quantum set and climbs to 4. So the value of S doesn't mark the divide.
- With a share δ < 1/3 of shared-coin noise in every step the flow stops at e* = 3 − 2/(1−δ) > 0: a stable beyond-quantum phase. For δ ≥ 1/3 it ends classical.
- With white noise (0.1 % to 5 % per step tested) the flow ends at S = 0; at 0.1 % it first rises to S ≈ 3.6 [numerical]. So this phase depends on the kind of noise. Other wirings weren't searched.

**(c) Central limit** [proof; quantum version from memory]. Scaled fluctuations keep their covariance under grouping. So *every* covariance table is a fixed point, the box table too. Grouping selects nothing here.
- Round carriers of any dimension m, in any pair, have fluctuations with a classical Gaussian model: each variance belongs to an actual chance table, so the covariance matrix is ≥ 0.
- The non-commuting part appears only when one reading disturbs the next. In quantum theory its size is the mean commutator (Goderis, Verbeure, Vets, memory). For spins this is the polarisation and takes any value from 0 up. So the central limit doesn't fix ħ; the commutator is put in.

**(d) Theorem 1, ceiling** [Lean `ceiling`; known, memory]. If the questions of both carriers are round up to a factor 1+ε, and tables are linear in them, then S ≤ 2√2(1+ε)². Any m, any joint state. By Dvoretzky's theorem few typical directions of a big body are round. How few depends on the body (about log N in the worst case).

**Theorem 2, box worlds** [proof; numerical check]. Each side has N yes/no fine questions, and every table without signals is allowed. A coarse instrument asks question i with chance ∝ |g_i| and flips the answer by the sign of g_i, with independent Gaussian vectors g_i. For N → ∞ the largest S over all settings and all tables tends to **π/√2**.
*Proof.* The settings p, p′, q, q′ use vectors g_i on one side, h_j on the other. The best table is the sign of g_i·Mh_j, where M has singular values s₁² + s₂² = 4. Hence S = (π/2)·√(2/π)·E√(s₁²a² + s₂²b²) with a, b normal. The square root is concave in (s₁², s₂²), so the maximum is at s₁ = s₂ = √2. There S = √(π/2)·√2·√(π/2) = π/√2. ∎
- Three sides: the Mermin score tends to (π/2)² ≈ 2.47. The classical limit is 2, the quantum value 4.
- *Flow seen step by step* [finite, C]. Start with two sharp questions, S = 4. Weights that are sums of k independent parts give 4.00, 2.22, 2.64, 2.26, 2.26 (k = 1, 2, 3, 4, 8) and then slowly 2.22. A finer instrument makes the violation larger again.

**Theorem 3, competitors** [proof; Lean `tail`, `max_mean`; numerical]. Let the weights have independent parts with stable laws of index 1 < α < 2. This law is kept by grouping. The questions then have the α-norm instead of the round one, and S ≥ 4^(1/α).
*Proof.* S = E(|q+q′|^α + |q−q′|^α)^(1/α)/E|q| ≥ 2^(1/α)·E max(|q|,|q′|)/E|q|. The mean of the maximum equals E|q+q′| = 2^(1/α)·E|q|. ∎
- For α ≤ 4/3 this is above 2√2. At α = 4/3 the carrier is the fourth-power carrier known from the first stage; here S ≈ 2.876.
- Finite variance leads to the round end point, heavy tails to this line. Which one occurs is a property of the instrument, not of a law.

**Theorem 4, storage** [Lean `storage`, `capacity`, U]. Let λ be the ratio outer/inner radius of the best pair of similar ellipsoids around and inside a state body. For every test and every choice of states, the sum of the hit chances is at most 1+λ. So N perfectly distinguishable states force λ ≥ N−1.
*Consequences.* A nearly round world is a two-letter world, whatever lies below. Two carriers with one sharp question each have four letters, so λ ≥ 3: **such a pair is never round.** n carriers: λ ≥ 2ⁿ−1. (A close relative, by Matsumoto and Kimura, links storage to the asymmetry of the body; memory.)

**Theorem 5, composition** [proof; last step Lean `budget`; two bodies checked]. Let the symmetries of each carrier act irreducibly on differences of states. Let Ω be any pair body that contains the products and allows the product tests (hidden pair numbers may exist). Then **1+λ(Ω) ≥ (1+λ_A)(1+λ_B)**.
*Proof.* The conditions on an ellipsoid are kept when it is averaged over local symmetries (they are linear outside and convex inside). So take it invariant. Products give aλ_A² + a′λ_B² + b λ_A²λ_B² ≤ λ². Product tests give 1/a + 1/a′ + 1/b ≤ 1. Cauchy and Schwarz finish it. ∎
- Equality holds for classical bits, real and complex quantum bits: λ = 2ⁿ−1. Quantum carriers are as round as their storage allows.
- Boxes: 1.41 for one, 2+2√2 ≈ 4.83 for a pair. So "as round as storage allows" excludes boxes. It doesn't separate classical from quantum.

**What does composition look like after rounding?** *Few readings:* the pair body is the image of the parent's. A classical parent gives only unlinked mixtures, S = 2. *Few preparations:* the pair body can be the largest one compatible with product tests, and formally S = 2√2. But the tests needed don't exist in the parent; with the parent's tests S ≤ 2 [proof].
**Why three numbers?** Rounding gives any m. Nothing in this flow prefers three.

**(d′) Lossy contacts** [reading of a known theorem, memory; numerical]. For independent random lossy contacts without special symmetry one number decays most slowly. What is left of any body is a segment, a noisy classical bit. Loss that is equal in all directions keeps the shape: again a family of competitors. Undoable contacts keep the body and round nothing.

## 4. Assumptions
| Assumption | Class |
|---|---|
| Mixtures and linear chances | derived if chance = ignorance (first stage) |
| Observers reach few numbers of a big carrier | motivated |
| These numbers are *typical* (rotation-invariant or many small independent weights) | **extra**; decides between Theorems 2 and 3 |
| Graded or averaged answers | motivated; m sharp yes/no questions give a body with corners, never a round one |
| Pair tables linear in both sides | extra (separate questions fix the pair) |
| All tables without signals in the parent (Theorem 2) | extra, a chosen starting world |
| Non-commuting part and its size in (c) | **quantum in disguise** |

## 5. Strongest objections
- *To the positive half.* A ceiling that comes from coarse instruments disappears with better ones (S → 4 at k = 1). In nature 2√2 holds for the finest instruments we have. So this mechanism would need a permanent reason for coarseness.
- The states on the round rim are rare. For 300 000 hidden states and two numbers about one in 1000 lies within 10 % of it. A typical state looks almost undecided. Rim states must be prepared; that is existence, not typicality.
- With three sides round carriers can go beyond quantum tables (memory, same paper). So even the ceiling concerns two sides only.
- *To the negative half.* Five classes of flow aren't all flows. Maps that depend on the state, contacts with nonclassical carriers and limits of undoable joint dynamics weren't treated. "No value above 2" for quantum carriers is a numerical statement (independent real observables, up to 80 levels).
- Theorem 5 is new to me and has no second reader. Theorem 2 fixes one kind of parent; a different box parent can give another value.

## 6. What it changes for the central question
- "Different laws, one effective theory" is realistic for two features: roundness of small readings with two letters per carrier, and the ceiling 2√2 for two sides. Both follow from restricted *and typical* access, whatever the ontology is.
- It isn't realistic, by these flows, for what makes the world quantum: a violation above 2, its full size, links between carriers and three numbers. Coarse-graining lowers these or leaves them; it doesn't make them.
- So universality can at most explain why nature isn't *more* than quantum. Why it is *more than classical* needs a second source: far influence, or a condition on how carriers interact.
- Inaccessible sectors don't harm the ceiling: it is a statement about accessible numbers only.

## 7. Recommendation
**Consolidate and redirect.** Stop (a), (b), (c), (d′) and (e) as selectors. Keep Theorems 2 to 5 as limits on every universality claim. Next question, if one is wanted: does an undoable *joint* dynamics on round carriers force the pair body between the smallest and the largest one? That belongs to composition and links to the reciprocity result. Before that, an independent reader should attack Theorem 5 and the proof of Theorem 2.

## 8. For the web
1. Kleinmann, Osborne, Scholz, Werner, "Typical local measurements in generalized probabilistic theories" (2013): exact statements, also for three sides. Do they give attained values such as π/√2?
2. Matsumoto, Kimura: storage and point asymmetry. Is 1+λ_AB ≥ (1+λ_A)(1+λ_B) known?
3. Distillation of box tables under *white* noise: is any stable phase known?
4. Zonoids of stable laws as state bodies in this field?

## 9. Files
`PLAN.md`, `Budget.lean` with `lean.log` (Mathlib, no `sorry`, standard axioms only), `check.py` with `check.log` (20 checks, a few seconds), `drafts/` (exploration). One control was changed after a failure: 60 random contacts were too few for the threshold in d10; it now uses 200. On paper only: the averaging in Theorem 5, the limits in Theorems 2 and 3, all of (a) and (c).
