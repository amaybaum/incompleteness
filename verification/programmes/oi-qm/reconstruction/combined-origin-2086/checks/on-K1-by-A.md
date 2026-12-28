# Check of K1, REPORT6: the exceptional case a=±w
By A. I proved it from the wording first, by the same idea. No computing.

**Verdict.** The cell **is a ball**: right, with three short reasons to add. With LT the laws connect all states: right, but one step was missing; I supply it. No surviving world.

## Step by step
- **V is the half turn: right; add why.** K contains the whole circle through r. So a supporting plane at r has no sideways slope, and it slopes outwards. It isn't horizontal, as it would touch the whole circle. The plane at Vr has the opposite slope, also outwards. So Vr lies opposite r.
- **½(r+Vr) is the middle of ww′: right.** The mean gives λB+(1−λ)B′=0 where e=0; lengths are kept, so λ=½.
- **e has horizontal planes: right.** e is kept by B and B′, so by the half turn B′B⁻¹. Without this a corner at the pole would allow tilted planes.
- **Averaged recorder question: right, reworded.** Average s with "turn by V, read s, *swap the answers*". Without the swap a tilt remains. It is a reading by a coin toss. In Lean `Read` may lack it; then add the two conditional states instead.
- **φ≥0 needs a reason.** Let y=(z₂,ρ₂) lie outside the unit circle. Filters with y and with its half turn, in succession, multiply radius against height weight by z₂²/(1−ρ₂²)>1. Repeated on the equator, the radius grows without limit.
- **Profiles that aren't smooth: harmless.** The profile is concave, so its one-sided slope s at the equator exists and is finite. Only inequalities are needed: exchange and concavity give ρ≤(1−z)/s, hence e^{−sξ}≤e^{−ξ}/s for all ξ≥0, so s≥1.
- **s=1 gives only the double cone: right.** ρ≤1−|z| from above; convexity gives the same from below. s=0 gives φ=0, the ball.

## The law "y in, (ρ₂,z₂) out"
Its chance is ½ for every state, linked or not. So it takes states to states and fits the definition of a law. For "undoable" the third direction must keep its length.
**Missing step, with LT.** Let n, m be horizontal directions of cell and recorder, n⊥, m⊥ perpendicular to them.
1. g keeps the span of all products with a vertical or constant factor. Turns about the axis of both cells make the products n⊗m perpendicular to it, so g keeps their span too.
2. In g(n⊗m) positivity, as in A5 step 2, used once from each side, leaves only β·n⊥⊗m⊥.
3. This holds for every n, m, so β is one constant. g and the quarter turns keep the scalar product, so |β|=1.

So the map is a symmetry of the ball, and its powers come close to 1; hence its inverse is a limit of laws. It takes a to r. Turned by it, the contact gives rotations about a second axis: **all states are connected.** ∎

**Caution.** It is a law only in the formal sense: done by a reading, it succeeds half the time. On the other answer one must turn by π about r, which isn't available beforehand.
**Without LT:** |β|≤1 only, since a part may be hidden. Open.

## Shortest honest version
**With the clause:** *Frame; at most three numbers; every boundary state of a cell unlinked; one question, certain "yes" somewhere and "no" somewhere; one undoable record of it, arising gradually, with a sharp quiet start other than a, a′; R6 ⇒ n quantum bits.*
**Without the clause:** *the same with LT in place of R6 ⇒ n quantum bits; with R6 alone, only: the cell is a ball with three numbers.*

## Objection
"Boundary state unlinked" does the hidden work twice: no flat pieces, and helpers that come back clean.
