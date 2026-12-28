# F1, second task: F2 checked; what a local whole can't supply
Paper proofs; `check2.py` is exact. ⟨x,y⟩ is the mean product of two ±1 answers.

## 1. F2, sections 1 to 4
|Claim|Verdict|
|---|---|
|T1, T2, T3, T4|**Hold.** T1 needs its proviso: memory q's never overwritten, their p never used|
|"R2 is the protection"|Too strong. A fully known cell already breaks K. Say "K and R2, after every contact"|
|Section 4|**Holds.** Missing word found: ACCOUNT.md says sharp = *boundary* state. The octahedron fails only that.|
|Section 1, "any size: Q- and P-contacts agree with quantum bits"|**False as worded**|

*Counterexample.* Cells 1, 2 are linked. Recorder A takes Q of 1, then P of 2; recorder B takes P of 1, then Q of 2. In bits A and B always agree; in quantum theory never (exact). The claim holds if cells can be marked "upright" or "swapped" so that every contact is an ordinary controlled flip. The ring model's table stands.

## 2. The impossibility
**Local whole (LW):** each run has one hidden state λ; chance is ignorance of λ; settings are independent of λ; no signal arrives in time. So each answer depends only on λ, its own setting and local noise. One-to-one isn't used.

**Theorem A.** *No LW supplies readings of two separated cells that satisfy the frame and R1 to R4, with R1 for every boundary state.* R5 and R6 aren't needed.

*Proof.* Lean steps 1 to 6 make K a ball. Take the contact of R4, its strongly linked state, and r₁, the recorder's state after a. By B1, ⟨a,r₁⟩=1. Given either answer the other cell is sharp, so ⟨a,w⟩=⟨n,r₁⟩=0 for n⊥a, w⊥r₁. By B1(iii) some γ=⟨n,w⟩ isn't 0. Ask the recorder also b=cosθ·r₁+sinθ·w. Settings {a,n} and {r₁,b} give the Bell value
> 1 + cosθ + |γ| sinθ > 2 for small θ>0; best 1+√(1+γ²).

An LW allows at most 2. ∎

**Which fails first?** None alone. Three can't stand together:
- perfect records;
- a visible link between complementary questions (R4), however weak;
- a sharp question at a small tilt from the record.

Toy bits drop the third, world T the second. With γ=1, *every* tilt strictly between 0° and 90° is fatal.

**Largest supply on a fully linked pair** (⟨Q,Q⟩=⟨P,P⟩=1, other products 0, fair answers):
- *Plane:* b=αQ+βP exactly for |α|+|β|≤1 (T4). Both cells may use this whole diamond, by local coins.
- *Three questions, the extra one on one cell only:* b exactly when |bᵢ|+|bⱼ|≤1 for each pair. This is **larger than the octahedron**: corners ±Q, ±P, ±R and (±½,±½,±½). *Proof.* T4 gives "only if"; with three hidden fair bits, the majority answer has correlation ½ with each. ∎ For both cells at once: open.
- *Smallest addition that breaks it:* one question on one cell with |α|+|β|>1, by any amount, sharp or not.
- *A full circle* is possible if blurred: the product v of both visibilities must be ≤1/√2 (Bell value 2√2·v). That is also enough (Krivine, unchecked).

So a continuum isn't forbidden; **a sharp continuum on linked cells is.**

|Exit|What OI's premises say|
|---|---|
|Choices tied to λ|**Open.** The chooser is part of the whole and shares its past. An extra premise closes it: additive law, fair start, settings that are independent functions of the start bits|
|Signals in time|Open in general: OI doesn't mention locality. **Closed** on the lattice for cells far enough apart|
|Selected runs|Open to a careless observer; closed if all count|
|No local states|**Open.** OI doesn't say that the whole's states consist of local parts. The lattice does|
|Chance isn't ignorance, or a run has no single answer|Closed, as OI is read here|

**Consequence.** One-to-one law, local parts, free choices and fast readings can't give quantum bits, whatever the observer doesn't know. Experiments show Bell values above 2. So the lattice programme must name its exit. Hidden parts and memory aren't exits.

## 3. Does a sharp continuum arise inside?
**Theorem B.** *Take any sequence of LWs: any size, additive or not, blocks as cells, any coarse view. If the tables for finitely many settings converge, the limit is a table of an LW.*
*Proof.* Such tables form a polytope whose corners are fixed answers for each setting; it is closed. ∎

So Theorem A holds for limits too. The gap doesn't shrink with size: to imitate Bell value 2√2, at least one of the four correlations is wrong by (2√2−2)/4 ≈ **0.207**.

**Theorem C.** *One toy cell, linked or not; an additive law; a balanced helper of any size, independent of the cell. Read additive functions, choosing later ones by earlier answers, balance kept; process the answers in any way. The question so asked is a random mixture of ±Q, ±P, ±R and constants.*
*Proof.* In a branch the functions read, u=s+h (s on the cell, h on the helper), commute. Sums of them depend on the cell's state only if their h was known at the start. Known h's commute, so their s's commute too, and on one cell lie in {0,s₀}. So a branch shows at most one bit s₀; other answers are fair coins. Mix the branches. ∎
Limits add nothing. *Check:* one helper cell gives |c₀|+|c_Q|+|c_P|+|c_R| ≤ 1; a fully known helper gives 2 (control).

**Not true for blocks as cells.** "Both bits 0" has coefficient sum 2. A single block can imitate a disc of sharp states as nearly as wanted: state θ is fair over its own large set of strings, question φ accepts the fraction cos²((θ−φ)/2) of each. But its questions are restricted by hand, and A and B forbid R4.

**Gradual contacts.** Additive laws on finitely many bits form a finite set: no gradual path.

**Answer.** For a cell alone a continuum is possible, but put in by hand. With perfect records and strong links: never, in any limit of LWs.

## Open
- Theorem A uses undoing (steps 1 to 6).
- *Next:* does a common past tie choices to λ, and can this reach 2√2 without being arranged?
