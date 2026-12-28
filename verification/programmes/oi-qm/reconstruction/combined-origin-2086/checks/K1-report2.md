# K1, second round
Checked by hand on paper; nothing was recompiled. The published paper is quoted from memory (no web).

|Item|Verdict|
|---|---|
|B1|right|
|B2|right|
|B3|thresholds right; the noise column for k=3 is too pessimistic|
|F1 Theorem 1|right, if laws respect mixing|
|F1 Theorem 2|**false as worded**; right with "undoable laws"|
|F1 Theorem 3|right, if every chance function counts as a reading|
|Shared reference|right, but the cells aren't prepared separately|
|Toy bits|right; one conclusion drawn from them isn't shown|
|CellsGradual|right; two docstrings leave out assumptions|
|Balance|theorems fine; one docstring is wrong, one says more than is proved|

## 1. A: numbers
**B1.** I couldn't break it. The averages are right, and only positivity of E_j on turned states is used. The examples that reach it are right for pairs.

**Against the published log₂(n+1) bits.** With LT but without H, the measure-and-prepare map x→−x/m gives ΣE_j(z_j) ≤ m+1 (B4). That is exactly the published number. It is reached, e.g. for m=7: states 1+O_j, answers (1+O_j)/8, where the O_j are the 8 rows of a Hadamard table without its first column. All are ≥0 on products, and rows j≠k have product −1. Now make a half turn on cell 1: the chance becomes (1+2−7)/8 = −1/2. So **H excludes protocols that keep LT**: half turns of one cell would give negative chances. The others are excluded by LT. As I remember the abstract, the authors say that they give up LT or continuous reversible dynamics.
*Advice:* state both bounds side by side, m+1 without H and λ(m) with H, and cite the paper.

**B2.** Lemma and theorem right. Recomputed: tan 2θ ≥ 1 gives (2−√2)/4; 3cos2θ−4sin2θ ≤ 1 gives (11−4√6)/25; with p ≤ 2ε, 0.134 and 0.0463. λ falls with odd m, so 0.048 serves for all m≠3. *Repeat beside the number:* LT, H, perfect inputs. If p ≤ 2ε is allowed, the common number is 0.046, not 0.048. The example that reaches 0.1464 records nothing for the input a (it reads n first). "Exact" should always carry "for these four inputs".

**B3.** 8/9 and 2/3 are right. With k=3 the fourth Bell answer needn't be wasted: name one of the three choices. Then the score is V+(1−V)/3 = **(1+2V)/3**, not (1+3V)/4. So V > 5/6 = 0.833 is enough, not 0.852; V=0.95 gives 0.967. The k=4 row is right. I didn't check the m=3 part of B4.

## 2. F1
**Theorem 1.** Right, given S2 (which I proved). Two things to add. (a) The step "onto, so one-to-one" needs mixing and laws that respect it (my S7). (b) Single-cell changes act on tables because R1 makes the readings span everything. T with Id gives LT in one line, so LT isn't explained.

**Theorem 2.** *Counterexample as worded:* K = {x⁴+y⁴ ≤ 1}. The state (1,0) has an exact question; its half turn is y→−y; the extreme states are connected. "Throw the cell away and prepare b" is a law and moves any extreme state to any b. K isn't a ball. *Repair:* the laws that move extreme states must be undoable. Then the proof holds: a' is extreme, so it lies as far from the centre as a, hence a'=−a; the turn argument gives a great sphere in E of full dimension, and E is connected.

**Theorem 3.** Proof right: h_{TΩ}(f) ≥ h_Ω(f) − d(h_Ω(f)+h_Ω(−f)) ≥ (1−(1+κ)d)h_Ω(f), centre c at 0. Qubits: κ=2ⁿ−1. *Hidden:* (a) d must bound **every** affine function with values in [0,1], not only available readings; otherwise y−Tx ∈ d(Ω−Ω) fails. (b) φ is affine, W and Ω are convex and compact, π(W)=Ω. (c) D should be defined (one more than the dimension). The example of order d is right.

**Shared reference.** The formula holds for every n: cross terms vanish as P₊P₋=0, and the rest is ½tr(ρA)+½tr(ρ*A*). *Caution:* ½(P₊⊗P₊+P₋⊗P₋) isn't a mixture of separate real cells. So "all premises hold" is true only if "prepared separately" is redefined to include a common reference. A fresh cell must get its reference from an old one. Known work with a universal real reference bit is close (from memory; cite it).

**Toy bits.** Right, and it shows that "sharp = boundary state" is a real assumption. *Not shown:* "Only the continuum separates this OI world from the theorem". The lattice law keeps the form, but nobody has shown that an observer inside can make the controlled contacts and single-cell changes when wanted.

## 3. Lean
**CellsGradual.** Statements match the main docstring. Each step of the path can be undone. Continuity is asked on free pairs only, and the path needn't be `Coherent`: weaker hypotheses, good.
- `quiet_spreads` and `three_of_gradual` say "one record … gives/leaves", but `Common` also assumes an undoable record for *every* sharp question and unlinked sharp cells. Say so.
- *Not vacuous on paper* (controlled turn by angle πt). No Lean example has a `Gradual` path; `CellsLinksModel` covers only the older hypotheses. Add one.

**Balance.**
- `sharp_limit`: "Q tells nothing about P'" is **not** the hypothesis; it is mean(Q·P')=0. With Q=Q'=P'=b=1 always, Q tells nothing, yet |α|+|β|=2. Say "Q and P' have correlation zero". `P` is an unused variable; the prose lists "P agrees with P'" as if it were needed.
- `rest_gram`, `protected_rest`: right. But "however its later steps depend on its records" is prose. Lean has one fixed law per branch and *defines* knowledge as K.map A ⊔ M. The header should add that records are assumed compatible with each other: this puts the restriction on the observer's memory by hand. Only certain knowledge is covered, not odds.
- `copy_breaks`: right. `lattice_conserves`: right, for finitely many sites. It acts on states, while the header speaks of functions of states; the step between them isn't in Lean.
