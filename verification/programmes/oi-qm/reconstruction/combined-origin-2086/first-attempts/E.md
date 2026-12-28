# Strand E: one map, and small errors
First attempt, 28 December 2026. Paper proofs by one author, no critic yet; exact computations in `check.py`; nothing in Lean. "Steps" are those of READ/ACCOUNT.md. LT = local tomography. m = numbers per cell, c = common centre.

## Short answer
- **Persistent resolution is no bridge to R1–R6.** On an unbounded range it even contradicts finitely many numbers.
- **One principle replaces R2, R4, R5 and R6:** *procedures alike on a free cell are alike in company.* But it is LT in another form, not a derivation.
- **The small-leak bound holds**, with an explicit constant, for exactly round cells.

## 1. Persistent resolution and the frame
D(x,y) is the best gap in chance between settings x and y.

**1a. Unbounded ranges contradict the frame.** *Settings on a line of length L give states of one system with m numbers, and D ≥ c₀ whenever |x−y| ≥ R. Then 1 + ⌊L/R⌋ ≤ (1+2/c₀)^m.* Proof: balls of radius c₀/2 around states c₀ apart don't overlap and fit into a ball of radius 1+c₀/2; compare volumes. ∎ The earlier result needs L = ∞. *Paper.*

**1b. No finitely many numbers.** *Arc cell:* state θ is a point drawn evenly from the half circle centred at θ; allow mixtures and limits. D = |θ−θ′|/π, all turns are reversible, "in the half circle around a?" is an exact question with one opposite and one centre. Yet infinitely many numbers are needed: 2n even settings give a table of rank n+1. *Paper; ranks for 4 to 20 settings exact; control: a disc gives 3.*

**1c. No round cell.** K: x²+y²+z²+z⁴ ≤ 1, signal = angle about z. Resolution, reversible turns, exact and three balanced questions hold; K isn't round. *Paper.*

**1d. No R2–R6.** Any world may stand beside a separate signal device. Real quantum bits also carry an angle signal themselves.

**1e. What is true.**
- *Finitely many numbers + every sharp state can be moved reversibly to every other ⇒ round cell* (standard). Resolution isn't needed: in the frame, reversible laws always keep an inner product.
- *A non-constant signal of sharp states on an interval with persistent resolution needs infinitely many sharp states*, since small steps can't jump between finitely many. This excludes classical bits, and finite hidden worlds whose mixtures can all be prepared. It is the known axiom of continuity.

**Objection:** 1d is cheap. But 1b and 1c carry the signal in the cell.

## 2. Map
See `MAP.md`. No condition specific to quantum bits is derived from OI.

## 3. One condition for several
**(AC) Alike alone, alike in company.** *If two random mixtures of procedures on one cell give the same result for every state of a free cell, they do so for a cell in any group.* Procedures: do nothing; or read the cell, forget the answer, and put a fresh cell prepared accordingly in its place.

**Theorem E1.** *In the frame, with enough readings to fix a cell, AC ⇔ LT.*
Proof. ⇒: "Do nothing" is a linear combination of read-and-replace procedures. Move negative terms across: two mixtures, alike on a free cell, one containing "do nothing". In company, read-and-replace depends only on what joint readings show (induction on the group). So these fix "do nothing", that is, the state. ⇐: joint readings after a procedure on cell 1 follow from its action on cell 1 given the other results. ∎

*Example, quantum bit:* record one of three perpendicular questions at random and forget it = do nothing with chance 1/3, else replace by noise. *Real quantum bit:* two questions, chance 1/2. Alone the mixtures agree; on the hidden σ_y⊗σ_y they give 0 and 1/2. *Exact.*

**Theorem E2.** *Frame, exact questions (m ≥ 2), an undoable perfect record of every sharp question for a free pair, acting on a linked pair as on a free one, and AC ⇒ n cells are n quantum bits.* R2, R4, R5, R6 and undoing for linked cells aren't assumed.
Proof, with LT from E1:
- *R2.* A sharp part makes all joint readings those of a product.
- *Without R4.* If no blank start exists, step 2 gives a contact u that reverses every recorder on "no". Let e_a(n) = 0. For each sharp start s, e_s on the recorder tells the cell's answer. So u(n⊗s), u(n⊗s′) and their mean u(n⊗c) show nothing in readings with e_s. This holds for all s, so u(n⊗c) = 0 by LT. But u is one-to-one.
- Steps 6 and 7 give a ball with m ≤ 3.
- *Without R5.* Let m = 2, a = z, recorder start z, blank start x. The contact maps eight of the nine product axes onto themselves as a set (1⊗z→z⊗z, x⊗1→±x⊗x, ...). The invariant scalar product then forces x⊗z→±x⊗z. So a cell sharp in x gets the correlation table [[±1,±1],[0,1]], and some joint chance is −434/2809 (exact). So m = 3.
- Step 11. ∎

*Paper, given steps 1, 2, 6, 7, 11.*

| World | AC | What fails |
|---|---|---|
| Real quantum bits | fails | AC |
| World T | fails, as LT fails | AC |
| Classical bits | holds | m ≥ 2 |
| Leaking quantum bits | holds | undoing |

**Strongest objection:** AC *is* LT, the central result. The gain is a clear trade: assume LT, and R4 and R5 follow; or use R4 and R5, which experiments support, to avoid it.
**From OI?** No. Two cells may share a hidden tag. "Do nothing" and "replace by a lookalike" then agree alone and differ for the partner. A one-to-one law allows this.
**Failed weaker candidates.** "Nothing covert" (reversible laws only) and continuity: real quantum bits pass both.

**AC with errors.** *Round cell, m = 3, exact read-and-replace. The two mixtures of the example differ by at most κ in every group. Then states of n cells with equal single-cell readings are within h_n = 6κ(5^{n−1}−1)/4*; for pairs, 6κ. Proof: solving the example for the difference η gives h_n ≤ 6κ + 5h_{n−1}. ∎ No law enlarges distances. So **any number of later contacts leaks at most h_n/2 in chance**. *Test:* compare the mixtures on one half of a linked pair. It covers only the joint readings made.

## 4. Small leak: an explicit bound
**Theorem E3.** *The cell is an exact ball, m = 3. Contacts act on linked pairs as on free ones. For every sharp question a contact has two opposite blank starts, and two opposite starts that record it in a sharp question of the recorder. Chances, record, blank starts and undoing (free and linked) are right up to ε. "Sharp means unlinked" holds with δ, increasing and concave. D is the dimension of the pair's space. The law h of the pair is undone by another up to ε. If two pair states agree in all joint single-cell readings, then after h these chances differ by at most*

> **10 (D+1)^{5/2} √δ(4ε).**

For a round cell δ(4ε) ≥ 4√ε, so this has the guessed size √(δ+ε).

*Outline.* N is the inverse second moment of the hull of states and their negatives; ρ² = (D+1)(D+2)/2.
1. ‖u‖ ≤ N(u,u)^{1/2} ≤ ρ‖u‖ (extreme case: a double cone).
2. A law undone up to e keeps N up to θ(e) = (1−e)^{−(D+2)} − 1.
3. "Undo with w, then do with w′" is a half turn up to σ = 8δ(4ε)+108ε, and reverses hidden parts up to σ (ROBUSTNESS section 5).
4. Three half turns: visible and hidden parts are N-perpendicular up to (θ(6.03ε)+6.1ρσ)/2.
5. Every rotation is two half turns, so N is nearly invariant on visible parts. One record makes its non-trivial weights nearly equal, to l ≥ 1.
6. h(a⊗b) has hidden part η and visible square sum S. Three pairs of half turns give 3N(η,η) ≤ l(3−S)+errors; length gives l(3−S) ≤ N(η,η)+errors. So N(η,η) ≤ constant·ρ³·δ(4ε).
7. Apply this to the law undoing h, and move h across N. ∎

*Paper; constants added up in floating point for seven values of D, 16 to 1000: 9.73, rounded to 10.*

**Weak points.**
- It says something only for δ(4ε) below about 10^{−8}.
- With errors a cell need only be *nearly* a ball. I expect the same size (guess). So section 7 of ROBUSTNESS is proved only with this extra hypothesis.
- With δ ≈ 2√t the leak is of order ε^{1/4}. Whether the outer root is needed is open.

## Next
A critic for E2 and E3; then a physical reason for AC.
