# Decisions, part 2: criticism of F2, one theorem, and quantum bits without R1
By A. Paper proofs, unread by others.

## 1. Criticism of F2
**Section 2: right with one added hypothesis.** I redid every line.
- *Lemma; no trace; k\* sharp:* right. As a and r are sharp, no reading that singles out r is needed. Better than mine.
- *(i)–(v), weights:* right.
- *Gap:* "σ=k⊗μ+a⊗ν with μ, ν≥0". For μ the reading 1−e on cell 1 suffices. For ν≥0 one needs a reading that is 0 at k and positive at a, or enough readings on cell 2. The frame promises neither. **Add: every affine function from K to [0,1] is a reading (AR).** Then ν≥0 and the rest holds.
- *Shorter end:* (ii) gives e(ν)=0, so ν=m·a′. By (iv), w·k\*=e²a+m·a′, so k\* isn't sharp.
- *Infinity, limit point:* right.

**Section 4: right with AR** (same step). The cases of dimension 2 and 3 are right. "Such laws carry every sharp state to every other" must mean: laws *that have undoable decisions*.

## 2. Joint theorem
**Common hypotheses (C).** Question e, certain "yes" only at a, "no" only at a′; both sharp. Record contact g from a sharp r to r′, told apart with certainty. Undoable decision D about g. Both keep the chances of e. A sharp cell is unlinked. c=½(a+a′).

|Conclusion|Needs besides C|
|---|---|
|infinitely many sharp states; a is a limit of them|AR, and a state off [a,a′] in the smallest face containing c (F2)|
|the same without AR|c=½(k+k′), k off [a,a′], a question f with f(k)=1, f(k′)=0. **e(k) needn't be ½** (section 3)|
|exact ellipse through a, k, a′, k′|the same with e(k)=½ (DECIDE.md)|
|ball|the last line for every sharp a and every such k|

LT is needed nowhere here.

## 3. No flat edge
**Lemma.** Assume C and the second line of the table, f certain only at k, k′, and K symmetric about c. Then **[a,k] doesn't lie in the boundary of K**.
**Proof.** q=e(k), 0<q<1; p=f(a), 0<p<1. Put v=k−qa−(1−q)a′. The filters of DECIDE.md, steps 1 and 2, work for any q:
F_k: a→a, a′→qp·a′, v→p·v (the a′-part of F_k(v) vanishes as before).
So F_k^j(k)=q·a+(1−q)(qp)^j a′+p^j v is a multiple of a state. If [a,k] lay in the boundary, some linear φ would be ≤1 on K, 1 at a and k, −1 at a′; so φ(v)=2(1−q). Then φ≤total chance gives 2(1−q)p^j≤2(1−q)(qp)^j, false. ∎

## 4. Quantum bits without R1
**Theorem.** Assume the frame and
1. **LT** (or AC);
2. **one exact question** e, with answers a, a′, and a cell that isn't a segment;
3. **connection:** undoable laws of one cell take a to every extreme state of K;
4. **one bit:** these laws leave c=½(a+a′) unchanged;
5. **one record contact** for e, and **one undoable decision** about it (for every state of cell and recorder), both keeping the chances of e.

Then n cells have exactly the states of n quantum bits. R1, records for all other questions, their undoing, R2, R4, R5 and R6 are *conclusions*. No continuity is assumed.

**Proof.**
- *Questions for extreme states.* For x=Ta take e∘T⁻¹, opposite Ta′. By 4 the midpoint is c. So K is symmetric about c.
- *Contacts and decisions for x.* Turn g and D by T on the cells that carry the question.
- *Undoing.* D(a′⊗z)=a′⊗g(z) and D undoable make g undoable, also when linked. R2 follows from LT.
- *Every boundary state is extreme.* Otherwise a flat piece of the boundary contains two extreme states x, k and the segment between them; k≠x′, as c is inside. Both have exact questions, so section 3 applies: contradiction.
- So R1 holds for *every* boundary state, with an undoable record each. E's theorem E2 (R1, undoable records, LT) gives n quantum bits. ∎

Quantum bits satisfy 1–5.

**Each of these is needed:**

|Dropped|World|
|---|---|
|LT|real quantum bits|
|not a segment|classical bits|
|connection|quantum bit plus an extra state "nothing there", e=½ on it, on which nothing acts|
|one bit|**three-level quantum systems**, e=diag(1,0,½), contacts controlled by level 2|
|decision|six toy states: connected, LT, undoable contacts|
|undoing of the decision|the same, with a decision that reads and disturbs the control|

So without 4 the statement is false: cells may be larger than one bit.

**What this gains.** R1 asked for a question for each of infinitely many states. Now one suffices, if laws connect the states. Connection alone allows finitely many states, as in the toy cell; that there is a continuum comes from the decision.

## 5. Meaning
*If comparing single cells is enough, a cell carries one bit, all its complete states can be reached from one another, and a record can decide without trace whether another record is made, then cells are quantum bits.*

**From OI?** Undoing of the whole, yes; for visible cells, no. LT, connection and one bit are extra premises.

## Strongest objections
- LT is still put in, and excludes real quantum bits by hand.
- Connection is close to an axiom of known reconstructions; I haven't searched for this combination.
- Everything is exact. Without exact undoing, no continuum follows.
- Section 4 rests on E2 (checked by me on paper) and on DECIDE.md, step 2.
