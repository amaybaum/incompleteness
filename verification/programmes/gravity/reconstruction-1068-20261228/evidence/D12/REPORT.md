# Direction 12: a deterministic world with all four missing items
Start 16:28 UTC; processor time 21 s, 20 s of it on a program error. Proofs: `PROOFS.md`; sheet sealed first. One author, unreviewed. Sources from memory: Deser–Jackiw–'t Hooft, 't Hooft, Waelbroeck–Zapata.

## Answer
**Yes, in 2+1 dimensions.** A finite, local, deterministic, one-to-one law with exact fractions carries all four items on D4's list: a local generator, states whose empty places are mere labels, distances as variables, and curvature in the energy.
**This is general relativity itself, put in as the gluing rule.** It shows what such a law *can* carry, not where gravity comes from.
**The price:** total energy isn't additive, connections change, and there are no gravitational waves and no attraction between bodies at rest.

## 1. The world and what holds exactly
Flat triangles are glued into a slice. Each side stores a vector (its length and direction) and a boost–rotation to the neighbour's frame. Round an empty corner these maps multiply to 1. Round a body they give a rotation: its missing angle is its mass. Each tick pushes every body along its own time axis, read off locally. Badly shaped pairs of triangles change their diagonal.

**Run:** two bodies pass each other, 60 ticks, all fractions.

| Property | Result | Comes from |
|---|---|---|
| Energy read at the rim while bodies move inside | exactly constant at every tick, through 211 changes of diagonal | rim product = product of everything inside |
| Kinetic energy counts | angle 42.97°, against 38.88° for the same bodies at rest; equals the formula cos(Θ/2) = cos cos − cosh η · sin sin | composition of boosts |
| Finite pushes | commute exactly, in any order (ten tests) | they shift vectors, never the maps |
| Momentum constraint | three conditions at each empty corner: one for time, two for sliding *(proved, with the known bracket)* | flatness |
| Pushes along the slice's normal | bracket is a slide *(proved, for small real steps)* | normals have unit length |
| One limiting speed | every body with a missing angle is slower than light *(proved)* | the one gluing group; **supplied** |
| One-to-one | the whole run undone exactly | |

Both controls failed as required.

*"Its own source":* a distant body is deflected by the total rim angle, kinetic part included *(follows from the product; not simulated)*.

*Flaw:* in four ticks the diagonal rule went round in circles, and my cap of 50 changes per tick stopped it. The cap wasn't on the sheet.

## 2. How it escapes the programme's obstructions
| Result | Hypothesis that fails |
|---|---|
| N: free cells hide a lump | cells aren't free. The maps round each corner are tied, so a lump inside changes the rim |
| N, D7: readable energy freezes the inside | the energy generates motion only of the rim's clock against the inside. The bodies' place *relative to the rim* belongs neither to the interior alone nor to the shell |
| D7, Theorem 7: no momentum constraint on a net | relabellings aren't permutations; empty corners slide continuously |
| D7, 7a: commuting pushes, so nothing propagates | **nothing fails. It is true here:** the maps stand still and there are no waves. Bodies travel because their *neighbours change* |
| B: no additive energy for the rounded rule | not touched: another rule, and here total energy isn't additive |

**Not additive** *(proved)*: no one-to-one function of the rim angle is a sum of one number per body, once bodies move against each other. But the *generator* is a sum of local terms, each zero on allowed states.

## 3. Whole numbers or finitely many states?
- **Fractions:** exact, local, one-to-one. But numbers may grow without bound.
- **Whole-number maps in a fixed 3×3 basis** *(proved)*: masses can only be 60°, 90°, 120°, 180° and larger. Two bodies of 60° have relative speed 0 or at least **0.94 of light speed**. So slow motion disappears.
- **Larger number systems** allow smaller masses, at the price of more digits.
- **Finite: arithmetic modulo a prime** *(proved)*. Pushes, constraints and the rim energy survive exactly, with finitely many states per side. But "larger", "inside" and "slower than light" lose their meaning. The rule can't decide when to change a diagonal; that needs a schedule from outside.

So **exact constraints survive finiteness; order and slow motion don't, in the versions I tried.** Whether another finite version keeps both is open.
*Other obstacles:* head-on collisions are undefined; pairs that are too fast give no missing angle (Gott's pairs, recalled).

## 4. Where 3+1 fails
**The exact step:** outside bodies, 2+1 space-time is flat. In 3+1 it isn't.
- *Theorem (textbook algebra):* in 2+1, no matter means no curvature. In 3+1 part of the curvature is free: waves and tides.
- *Theorem (short proof):* flat pieces with **point** bodies carry no gravity in 3+1. The outside of a point is simply connected, so every loop is trivial and the energy at infinity is zero. Flat pieces allow only strings or edges.
- *Consequence:* the generator can't depend on the maps alone.
- *Only absence of a construction:* nets with curved edges (Regge) are known to lose exact sliding of corners in the versions studied (recalled). I know of **no theorem** that forbids an exact finite law in 3+1.

## 5. Lesson for OI
1. A law that is to carry gravity needs constrained neighbours, variable connections, and a total energy that is composed rather than added; an additive label on a fixed net isn't enough.
2. The programme's results exclude free cells, fixed nets with permuted places, and OI's selected rounded rule; they don't exclude a law of maps on changing connections.
3. In 2+1 such a law exists because nothing waves; for OI's three dimensions the open point is curvature between bodies, and OI at present supplies neither the maps nor the constraint.

## Strongest objections
- Everything gravitational is put in: metric, group, constraint, masses.
- Two bodies and one empty inner corner only. The proofs cover any number, the run doesn't.
- The diagonal rule sweeps by triangle number. The bodies' motion doesn't depend on that.
- The test world lacks what makes 3+1 hard.

## Recommended question
Is there a finite law on changing connections in 3+1 whose corner constraints close **exactly** with curvature between bodies? *Shown wrong* by a proof that exact sliding of corners forces flatness between them.
