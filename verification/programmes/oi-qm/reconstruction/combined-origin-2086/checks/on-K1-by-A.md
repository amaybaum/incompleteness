# Check of K1, REPORT6: the exceptional case a=±w
By A. Proved from the wording first, by the same idea. No computing.

**Verdict.** The cell **is a ball**: right, with short reasons to add. With LT the laws connect all states: right, but a step was missing; I supply it. No surviving world.

## Step by step
- **V is the half turn: right; add why.** K contains the whole circle through r. So a supporting plane at r has no sideways slope and slopes outwards; a horizontal one would touch the whole circle. The plane at Vr has the opposite slope, also outwards. So Vr lies opposite r.
- **½(r+Vr) is the middle of ww′: right.** λB+(1−λ)B′=0 where e=0, and lengths are kept, so λ=½.
- **e has horizontal planes: right,** as the half turn B′B⁻¹ keeps e. Otherwise a corner at the pole would allow tilt.
- **Averaged recorder question: right, reworded.** Average s with "turn by V, read s, *swap the answers*"; without the swap a tilt remains. If `Read` lacks this mixture, add the two conditional states.
- **φ≥0 needs a reason.** If y=(z₂,ρ₂) lay outside the unit circle, filters with y and its half turn would multiply radius against height weight by z₂²/(1−ρ₂²)>1. Repeated, the radius grows without limit.
- **Profiles that aren't smooth: harmless.** The profile is concave, so its one-sided slope s at the equator exists. Exchange and concavity give ρ≤(1−z)/s, hence e^{−sξ}≤e^{−ξ}/s for all ξ≥0, so s≥1.
- **s=1 gives only the double cone: right.** ρ≤1−|z|, and convexity gives the reverse. s=0 gives the ball.

## The law "y in, (ρ₂,z₂) out"
Its chance is ½ for every state, linked or not, so it is formally a law. To be undoable, it must keep the third direction's length.
**Missing step, with LT.** n, m: horizontal directions of cell and recorder; n⊥, m⊥ perpendicular to them.
1. g keeps the span of products with a vertical or constant factor. By turns about the axis the products n⊗m are perpendicular to it, so g keeps their span.
2. Positivity (A5, step 2, used from both sides) leaves g(n⊗m)=β·n⊥⊗m⊥.
3. This holds for all n, m, so β is constant. g and quarter turns keep the scalar product, so |β|=1.

So the map is a symmetry of the ball; its powers come close to 1, so its inverse is a limit of laws. It takes a to r. Turned by it, the contact gives rotations about a second axis: **all states are connected.** ∎

**Caution.** Done by a reading, it succeeds half the time. The other answer needs a half turn about r, not available beforehand.
**Without LT:** only |β|≤1, since a part may be hidden. Open.

## Shortest honest version
**With the clause:** *Frame; at most three numbers; every boundary state of a cell unlinked; one question, certain "yes" somewhere and "no" somewhere; one undoable record of it, arising gradually, with a sharp quiet start other than a, a′; R6 ⇒ n quantum bits.*
**Without it:** *the same with LT for R6 ⇒ n quantum bits; with R6, only: the cell is a ball with three numbers.*
