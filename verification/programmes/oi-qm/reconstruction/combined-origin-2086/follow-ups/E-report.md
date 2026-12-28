# Strand E: one map, and small errors
28 December 2026. Paper proofs by one author, no critic yet; exact computations in `check.py`; nothing in Lean. "Steps" are those of READ/ACCOUNT.md. LT = local tomography. m = numbers per cell, c = common centre.

## Short answer
- **Persistent resolution is no bridge to R1–R6.** On an unbounded range it even contradicts finitely many numbers.
- **One principle replaces R2, R4, R5 and R6:** *procedures alike on a free cell are alike in company.* But it is LT in another form, not a derivation.
- **An explicit small-leak bound holds** for exactly round cells.

## 1. Persistent resolution and the frame
D(x,y) is the best gap in chance between settings x and y.

**1a. Unbounded ranges contradict the frame.** *Settings on a line of length L give states of one system with m numbers, and D ≥ c₀ whenever |x−y| ≥ R. Then 1 + ⌊L/R⌋ ≤ (1+2/c₀)^m.* Proof: balls of radius c₀/2 around states c₀ apart don't overlap and fit into a ball of radius 1+c₀/2; compare volumes. ∎ The earlier result needs L = ∞. *Paper.*

**1b. No finitely many numbers.** *Arc cell:* state θ is a point drawn evenly from the half circle centred at θ; allow mixtures and limits. D = |θ−θ′|/π, all turns are reversible, "in the half circle around a?" is an exact question with one opposite and one centre. Yet infinitely many numbers are needed: 2n even settings give a table of rank n+1. *Paper; ranks for 4 to 20 settings exact; control: a disc gives 3.*

**1c. No round cell.** K: x²+y²+z²+z⁴ ≤ 1, signal = angle about z. Resolution, reversible turns, exact and three balanced questions hold; K isn't round. *Paper.*

**1d. No R2–R6.** Any world may stand beside a separate signal device. Real quantum bits also carry an angle signal themselves.

**1e. What is true.**
- *Finitely many numbers + every sharp state can be moved reversibly to every other ⇒ round cell* (standard). Resolution isn't needed: in the frame, reversible laws always keep an inner product.
- *A non-constant signal of sharp states on an interval with persistent resolution needs infinitely many sharp states*, since small steps can't jump between finitely many. This excludes classical bits, and finite hidden worlds whose mixtures can all be prepared. This is the known continuity axiom.

**Objection:** 1d is cheap; but 1b and 1c carry the signal in the cell.

## 2. Map: `MAP.md`
No condition specific to quantum bits is derived from OI.

## 3. One condition for several
**(AC) Alike alone, alike in company.** *If two random mixtures of procedures on one cell give the same result for every state of a free cell, they do so for a cell in any group.* Procedures: do nothing; or read the cell, forget the answer, and put a fresh cell prepared accordingly in its place.

**Theorem E1.** *In the frame, with enough readings to fix a cell, AC ⇔ LT.*
Proof. ⇒: "Do nothing" is a linear combination of read-and-replace procedures. Move negative terms across: two mixtures, alike on a free cell, one containing "do nothing". In company, read-and-replace depends only on what joint readings show (induction on the group). So these fix "do nothing", that is, the state. ⇐: joint readings after a procedure on cell 1 follow from its action on cell 1 given the other results. ∎

*Example, quantum bit:* record one of three perpendicular questions at random and forget it = do nothing with chance 1/3, else replace by noise. *Real quantum bit:* two questions, chance 1/2. On the hidden σ_y⊗σ_y the mixtures give 0 and 1/2. *Exact.*

**Theorem E2.** *Frame, exact questions (m ≥ 2), an undoable perfect record of every sharp question for a free pair, acting on a linked pair as on a free one, and AC ⇒ n cells are n quantum bits.* R2, R4, R5, R6 and undoing for linked cells aren't assumed.
Proof, with LT from E1:
- *R2.* A sharp part makes all joint readings those of a product.
- *Without R4.* If no blank start exists, step 2 gives a contact u that reverses every recorder on "no". Let e_a(n) = 0. For each sharp start s, e_s on the recorder tells the cell's answer. So u(n⊗s), u(n⊗s′) and their mean u(n⊗c) show nothing in readings with e_s. This holds for all s, so u(n⊗c) = 0 by LT. But u is one-to-one.
- Steps 6 and 7 give a ball with m ≤ 3.
- *Without R5.* Let m = 2, a = z, recorder start z, blank start x. The contact maps eight of the nine product axes onto themselves as a set (1⊗z→z⊗z, x⊗1→±x⊗x, ...). The invariant scalar product then forces x⊗z→±x⊗z. So a cell sharp in x gets the correlation table [[±1,±1],[0,1]], and some joint chance is −434/2809 (exact). So m = 3.
- Step 11. ∎

*Paper, given steps 1, 2, 6, 7, 11.*

**Attempts to break it.** Real quantum bits and world T break AC (LT fails there). Classical bits keep AC and break m ≥ 2. Leaking quantum bits keep AC and break undoing.
**Strongest objection:** AC *is* LT, the central result. The gain is a clear trade: assume LT and drop R4 and R5, or use these two, which experiments support, to avoid it.
**From OI?** No. Two cells may share a hidden tag. A lookalike without the tag passes alone, not beside the partner. A one-to-one law allows this.
**Failed weaker candidates.** "Nothing covert" (reversible laws only) and continuity: real quantum bits pass both.

**AC with errors.** *Round cell, m = 3, exact read-and-replace. The two mixtures of the example differ by at most κ in every group. Then states of n cells with equal single-cell readings are within h_n = 6κ(5^{n−1}−1)/4*; for pairs, 6κ. Proof: solving the example for the difference η gives h_n ≤ 6κ + 5h_{n−1}. ∎ No law enlarges distances. So **any number of later contacts leaks at most h_n/2 in chance**. *Test:* compare the mixtures on one half of a linked pair, for each joint reading.

## 4. Small leak: an explicit bound
**Theorem E3** is stated and proved in outline in `REPORT2.md`, with all hypotheses: for exactly round cells the leak is at most 14 (D+1)^{5/2} √δ(4ε), and twice that for a question to one cell alone.
