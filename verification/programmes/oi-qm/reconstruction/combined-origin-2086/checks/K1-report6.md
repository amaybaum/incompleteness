# K1, sixth round: connection from a gradual record
**Verdict.** 5(b) is right. I derived it first, by nearly the same route. In the exceptional case a=±w the cell is **still a ball** (new, below). Paper only.

## My derivation
1. Every boundary state is extreme. So e has one certain-yes state a, one certain-no state a', and c=½(a+a') lies inside K.
2. V_t=U_t⁻¹U'_t runs from 1 to V, with Vw=w, Vr≠r. For m≤2 this is impossible. For m=3 the connected group G₀ is all rotations (then K is a ball and connection holds) or the turns about one axis, which must be w's.
3. *One axis.* Every V_t, U_t keeps w. So g_t(x⊗w)=B_t x⊗w: w is quiet for **all** t. The supporting planes at r and Vr are parallel, so V is the half turn and ½(r+Vr) lies on the axis. Starting there, the cell is read by e and forgotten: 0 on the directions with e=0. That is a mixture of B and B', so B'=−B there. B'B⁻¹ is reached by a path from 1, so it lies in G₀ and keeps a. Hence a is on w's axis.

So a≠±w excludes "one axis". ∎

## The points to attack
- **V_t with a helper:** right. e is certain for the helper before and after, so the helper ends in a (or a') and, by (1), separate from the target *and everything linked to it*. *Lean:* `Gradual.path` isn't asked to be `Coherent`. To use V_t as a `Law Z .leaf`, coherence of the path must be added.
- **Compactness, connectedness:** right. Limits of undoable laws are undoable.
- **Before connection K isn't known to be a ball.** The proof doesn't use it; with one axis K could at that stage be any strictly convex body of revolution.
- **Exact question before connection:** yes for a, by strict convexity; for other states no, and it isn't used.
- **Starts Vr, V²r, …; 5(a); section 3:** right.

## The exceptional case a=w
**Claim: K is a ball here too.** Scale so that the poles a, a' are at height z=±1 and r, Vr at radius 1. (e has horizontal planes, since B'=−B exactly on them. Averaging the recorder question with its half turn makes it depend on the r-direction only.) Write a state as (height z, radius ρ).
1. Put cell 1 in x=(z,ρ), the recorder in y=(z₂,ρ₂), use g, keep "yes, r". The cell is then in
 ((z+ρ₂)/(1+zρ₂), ρz₂/(1+zρ₂)).
 For x=(0,1) this is (ρ₂,z₂): **K is symmetric under exchange of height and radius** (one-bit teleportation in quantum theory).
2. Let the profile be ρ=e^{−φ(ξ)}/cosh ξ, z=tanh ξ. Step 1 says φ(ξ+η) ≤ φ(ξ)+φ(η); φ is even, φ(0)=0, φ≥0.
3. Let −s be the slope of the profile at the equator. Repeating small steps, φ(ξ) ≤ sξ. If s=0, φ=0: a ball. If s>0, the exchange makes the pole a cone with ρ ≈ (1−z)/s, so e^{−ξ}/s ≥ e^{−sξ} for large ξ, hence s≥1. Convexity gives s≤1. Then K is the double cone, which has flat pieces: excluded by (1). ∎

*What stays open:* connection itself. "y in, (ρ₂,z₂) out" succeeds with constant chance ½. If LT holds it is a full symmetry of K beside anything, so by the formal definition it is an undoable law and connection follows. Without LT I haven't shown that it keeps the third direction at full length. So I know **no world** for a=w; with LT, in that formal sense, none exists. No critic yet.

## Tables without R6
**Yes, for every number of cells, as a statement about tables.** Exact form:

> *Frame; every boundary state of a cell is unlinked; at most three numbers; a question certain "yes" somewhere and "no" somewhere; one record that arises gradually through undoable contacts, with a quiet start other than a, a′. Then for every n: (i) the tables of joint single-cell readings of n cells are exactly those of the density matrices of n quantum bits; (ii) after any sequence of undoable contacts, changes of single cells, relabelling and fresh cells, the table depends only on the table before.*

*Proof.* The hypotheses give R1, records for all sharp questions and m=3. Step 9 keeps the hidden part of a pair hidden; for a group, read the other cells first. So the contacts act on tables, one-to-one and onto. The tables form a world with LT; my S2 applies. ∎
R6 is needed only to say that equal tables mean equal *states*. A joint device might still show a difference.

## Objections
"At most three numbers" is put in. Step 9 is quoted, not rederived.
