# F2: does a decision that can be undone force a continuum?

**Answer.** It forces **infinitely many** sharp states, with a limit point at a. One decision about the record contact suffices, without LT or quantum formulas. A circle needs more, a ball more still.

## 1. What a decision creates (quantum, exact; `decide.py`)
Two controls in the fair state n, recorder in r, decision about the record contact. Suppose the recorder still says r. Then (control 1, control 2) is never (a',a'), and each control alone is (2n+a)/3.

That point lies on the edge [n,a] of the toy octahedron. Now ask control 2 the question of n. Control 1 goes to **(4/5, 3/5)** in coordinates (n, a) with chance 5/6, else to (0,−1). The first is a new sharp state outside the octahedron, steered by a reading.

## 2. Theorem (proved on paper; no LT)
Let c be the midpoint of a and a', and F the smallest face of K containing c.
*Hypotheses.*
1. e is a question; a is the only state with certain "yes", a' the only one with certain "no"; both are sharp.
2. F contains a state off the segment [a,a'].
3. *Record contact* D₁ on (cell, recorder): a⊗r → a⊗r, a'⊗r → a'⊗r'. A recorder question f is certainly "yes" on r, "no" on r'; r is sharp.
4. *Decision* D₂ on (cell 2; cell 1, recorder): a⊗z → a⊗z, a'⊗z → a'⊗D₁z. It keeps the chances of e on cell 2.
5. D₂ can be undone, and a sharp cell is linked to nothing.

*Claim.* For every sharp k in F other than a, a', the segment [k,a] is **not** a face of K. So F has **infinitely many** sharp states.

*Proof.*
**Lemma.** For k in F, c=εk+(1−ε)k' with ε>0. So a function φ≥0, affine on K, has φ(k) ≤ (φ(a)+φ(a'))/ε. What is impossible for both a and a' is impossible for k.

**No difference, no trace.** D₁ leaves a⊗r alone, so D₂ leaves a⊗(a⊗r) and a'⊗(a⊗r) alone. By the Lemma, and because a and r are sharp, D₂(x⊗a⊗r)=θ(x)⊗a⊗r for x in F. The same holds for the inverse law, so θ is a one-to-one affine map of F. Hence k*=θ(k) is sharp, and k*≠a.

**The state.** Prepare cells 2 and 1 in k, the recorder in r, and apply D₂. Let σ be the unnormalised joint state of cells 1 and 2 when f says "yes". Put e=e(k), 0<e<1. By the Lemma:
- (i) both cells read a': never.
- (ii) Cell 2 reads a (chance e): f surely says "yes" and cell 1 is in k, since k is sharp.
- (iii) Cell 2 reads a', f "yes": cell 1 surely reads a, so it is a.
- (iv) Cell 1 reads a, f "yes": cell 2 is in k*. Let w be this weight.
- (v) Cell 1 reads a', f "yes": cell 2 is a.

By (ii), (iii) cell 1 alone has the unnormalised state e·k+m·a, m≥0. By (iv), (v) cell 2 alone has w·k*+e(1−e)·a. Total weight: e+m=w+e(1−e).

**Contradiction.** Suppose [k,a] is a face. Whatever is read on cell 2, cell 1 then stays in [k,a]. So σ=k⊗μ+a⊗ν with μ, ν≥0, and μ has weight e. By (i), μ never reads a', so μ=e·a. Then ν = w·k*+e(1−e)a−e·a = w·k*−e²·a, with weight m. If m>0, ν/m lies on the line from a through k*, beyond k*; so k* isn't sharp. If m=0, ν=e²(k*−a)≠0 has weight zero, which is impossible.

**Infinity.** If F had finitely many sharp states it would be a polytope of dimension at least 2. Its corner a would have an edge [a,k]. As c is inside F, k≠a'. An edge of F is a face of K: contradiction. ∎

*Stronger:* a is a limit of other sharp states. Otherwise cut F close to a; an extreme point of the cut lies on an edge at a.

Check: for the toy cell ν would be the point (2,−1), outside K.

## 3. What forces it
|Dropped|World with finite K|
|---|---|
|undoing|toy cells; D₂ reads the control, disturbs it, then acts|
|a state off [a,a'] in F|classical bits; also a classical trit with a fuzzy question|
|decision about the record contact|toy cells with contacts|

So each is needed; LT is not, and linking isn't assumed. The engine is "no difference, no trace" plus "never (a',a')".

## 4. Circle or ball?
**With LT, for one-cell laws (proved).** Let an undoable law g of a cell have an undoable decision D, and n be as in hypothesis 2. If x is sharp and g(x)≠x, then [x,g(x)] is not a face.
*Proof.* As above, if it is a face, D(n⊗x) reads as λ a⊗x+(1−λ) a'⊗g(x). By LT it is that mixture. Undo it: n=λa+(1−λ)a', a contradiction. ∎

So if such laws carry every sharp state to every other, and limits of laws are laws, no two sharp states are joined by an edge.
- K of dimension 2: **a disc**.
- K of dimension 3: **a ball**. (An infinite closed group contains a circle of rotations, so the sharp states are a sphere or two circles; two circles give edges.)
- Higher: other shapes occur, such as three-level quantum systems.

**The ball isn't forced by decisions:** real quantum bits have all undoable decisions, and K is a disc.
**Open:** whether the theorem of section 2 alone gives a continuum rather than a countable list.

## 5. Repetition (quantum, proved)
Take m fair cells and record [x<k] on a target; about 2m decisions do it and clear the workspace. If all m cells answer "n" (chance at least 1/2), the target has amplitudes (2^m−k, k). Neighbouring directions differ by at most 4/2^m. So every direction on the half circle is met within **2/2^m**; a flip gives the other half. In general worlds I have no rate.

## 6. Physical meaning
*If a record can decide whether another record is made, and all this can be undone, then a cell with a state beyond mixtures of its two certain answers (hypothesis 2) can't have a finite list of complete states.*

**Strongest objections.** Hypothesis 1 is R1 for one question. Undoing is assumed exact. OI gives neither decisions nor hypothesis 2.
