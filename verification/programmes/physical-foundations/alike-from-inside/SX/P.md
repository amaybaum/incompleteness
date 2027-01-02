# Opponent's report on condition P (SX on C2's P.md)

**Verdict.** *The ball theorem holds, but only if splits into any number of parts, in uneven proportions, are included.* With yes/no splits it is false. The physical reading ("two halves, the first cheap") falls: the record half alone already gives the ball, and the undoing half, as written, is false in quantum theory. *Words:* as in P.md. *R*: a partner holds the record of every split. *U*: couples alike here differ only on the partner's side.

## Must change
**M1. P must say "into any number of parts" (statement of P; §"The ball"; table).** Take the diamond (letters X, Z, exclusive, they fix the state) or the octahedron (X, Y, Z), with every silent couple allowed. Then **any two yes/no splits of one spread, also uneven, come from one couple with a like partner** [proof: the map from the partner's questions can be written down; finite: 3,000 cases each]. So yes/no P holds, and there is no ball. The square (boxes) passes as well, having the same cone as the diamond. *Replace P by:* "whenever two spreads, **each given as a mixture of any finite number of parts in any proportions**, look alike, they are two ways of sorting one couple, by **two questions with that many answers**, put to **one** partner of the same kind". *Table:* "square, octahedron fail" → "fail **for three or more parts**". *Weakest point 2* → "P needs questions with arbitrarily many answers and coins of every bias. **That is where the roundness enters:** for the even spread alone the diamond passes P in full."

**M2. Answer 4, "Would a law have P for a reason?": R isn't cheap, and U isn't the missing half.**
- *R with one like partner, for all finite splits, already gives the ball* [proof]: split an inner spread into n sure states that come closer and closer to the whole edge. The partner's questions map into the parts linearly; the images span the space, so the map is one-to-one; for n → ∞ it covers the cone. Hence R ⇔ P here (allowed couples being a closed set).
- *The square doesn't meet R.* A three-part record of an uneven spread would need three different extreme questions adding up to "always yes"; there are none [finite: 0 of 4; proof]. What is cheap is a yes/no note, or a note in a partner **richer** than the body.
- *U as written is false in quantum theory, and for bits.* K contains a body with an unlinked partner. U would let that partner sort everything a linked one can [Lean `unlinked_kills_U`]. So `from_records` has premises no interesting world meets, unless K is cut down to fully linked couples. Then U is the uniqueness clause of purification.

*Replace Answer 4 by:* "**A physical reading exists and needs one clause: every mixture, of any number of parts, could have been made by asking one partner *of the same kind*. 'Of the same kind' carries the content: a richer notebook can always do it.** Why a law should obey this is open." *Mark `from_records`:* "for fully linked couples only".

**M3. P can't explain likeness in a world of own contents. Add to §"Would a law …".** P for just the first test's even mixtures along 0° and 60°, with the quantum chances, gives S = 5/2: near 0° and 120°, partner asked "0° or 60°": 1 + ½ + ½ + ½ [proof; finite]. Own contents allow 2 [Lean `settled_couple`]. So every own-contents world that passes the first test fails P, *whatever partner is used*. Only 0° and 90° are harmless (S = 2); that is why reciprocal matter passes for even mixtures. To have P it would need influence between bodies, shared contents, or contents that depend on later questions.

**World of locks: fails P** [proof, from NR's report]. *R holds* for the even mixtures: the device that took the reading holds the note. *U fails*, already there, by M3: nothing done to a device that read along 0° makes it sort the body along 60°. For general splits R with one like partner fails too: the one-body state space is a hexagon, no disc. *Add to the table:* fails.

## Should change
**S1. The classification, for LIT to check.** *Needed:* a closed pointed cone with inner points whose linear symmetries carry every inner point to every other is, in dimension 3, a simplex cone or the round cone; in dimension 4 also "ray + three-dimensional round cone", nothing else. *Sources, from memory:* Vinberg 1963 (homogeneous convex cones; the first one that isn't self-dual has dimension 5); Koecher, Vinberg (homogeneous and self-dual = formally real Jordan algebras); for the plane, Benzécri 1960: a bounded convex region with transitive projective symmetries is a triangle or an ellipse. *Check:* exact statements, and dimension 5 as the first exception. P also gives "cone ≅ its cone of questions", so for self-dual cones Koecher–Vinberg is nearly enough.
*Tests* [proof, on the classification or simple counts]: a half disc has a one-parameter symmetry, its inner points are two-dimensional: fails. A disc cut by a square: the corners stay put, fails. |x|⁴+|z|⁴ ≤ 1, smooth and not round: finitely many symmetries [memory], fails. I found no gap.

**S2. The last step is easier.** Exclusive letters make each of the four (six) sure states the only one on its face, so it is a corner. A triangle has three corners, a tetrahedron four. That replaces the area argument. The unit disc is then the only ellipse touching the four sides at their midpoints.

**S3. Is the slanted question smuggled in?** No, not by hand: P in full makes every mathematically possible question askable, and (4X±3Y)/5 is one once the ball is there. That it averages as an arrow beside others follows if the letters fix the body's state in sorted runs too. But say plainly: "**No body is turned, yet all directions are supplied: P with all splits contains the full circle of questions.**" So the gain over "free turning" is one premise for another, not fewer. The letter Y is a premise of its own here. And this route needs the sum rule; the newer one (`SX.lean`, `not_even`) needs a switch with readable recoil, but neither ball nor P.

**S4. Compared with the known axiom.** P is steering by a like partner; "steering ⇒ homogeneous and weakly self-dual" is Barnum, Gaebler, Wilce [memory, LIT]. It is *weaker* than purification: no pure couples, no undoing act, and bits pass, which purification excludes. As a statement about likeness the wording is useful. As an origin nothing is gained: it demands that couples *exist*. It doesn't say that a body's ignorance came from one.

## Confirmed
- P, with M1's wording, and exclusive letters that fix the state ⇒ unit disc or ball; conversely both obey it. No turning is assumed.
- S = 2√2 is reached and, with such near bodies and silence, not exceeded [proof].
- 64·XXX + 36·(XYY+YXY+YYX) ≤ 125; even sign 172, odd −44 [own expansion]. Bits pass; octahedron fails (many parts).
- "Nothing beyond single answers" stays separate. I didn't check the entries for couples and groups.

*Reproduce:* `pP.py`, `PP.lean` (in `check.sh`).
