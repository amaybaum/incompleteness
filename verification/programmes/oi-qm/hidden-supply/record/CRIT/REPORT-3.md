# CRIT 3, round N8: the unchanging local rule (hard.cpp, own layout; 36.0 of 130 s used in all)
## Results first
The growth of life with size survives my harder noise, at a lower threshold. **Three things bring back a life that doesn't grow: supplies that must cross the lattice, a common clock that can fail, spent cells that reopen (this one ends the limit, not the repair).** L=3 to 6 and one kind of error: evidence, no proof of endless growth.

## 1. The spreading
- **Correct in four.cpp:** the faces of each cube, both partner cubes per face and direction (12 cubes per site and sweep), a p-fault after contact j flips the faces met later. **Correlation of x- and p-errors may be left out for survival:** neither kind enters the other's signs, so each kind alone has exactly this law; the total loss rate is at most the sum of both (life at worst about half).
- **"Every contact noisy" is not true for the runs e=.0003 to .003:** there each face gets noise e once per SWEEP, though it takes part in many contacts and waits. Only series A (40 contact times per sweep) covers that; 40 is on the low side.
- **My test:** all faces noisy 96 contact times per sweep, damage also BETWEEN the two readings of a corner, partner kicks placed there too, sign errors 6r, extra faults in the joint decision 2r. r = chance per contact time:
| r | L=3 | 4 | 5 | 6 |
|---|---|---|---|---|
| .00005 | 1,274 | 12,009 | 170,667 (15 losses) | - |
| .00006 | 597 | 3,216 | 14,222 (36) | 36,571 (7) |
| .0001 / .0002 | 56 / 11 | 52 / 10 | 42 / 10 | - |
- Other orders of the six faces and the other choice of cubes (5 variants, r=.00006, L=3 and 4): 405 to 580, then 1,444 to 2,824: all grow; the order costs up to a factor 2. Control: geometry checked by flipping whole cubes, part cubes, one sheet.
- The rule alone can't remove a straight strip of width 1 around the lattice (no corners). It takes about L faults (fewer with repair errors), so that limits life but still allows growth with L.
- **Missing, and dangerous: supply lines.** Need goes with the volume L^4; through the surface comes only L^3. Without an outlet at every site a sweep must take longer as L grows, or cells arrive spoilt. Modelled roughly as extra sign errors 200rL at r=.00004: life 122, 35, 19, 12 for L=3..6. So the fifth dimension (outlet) isn't a detail.
- **Clock:** a wrong tick for the whole lattice at once is one event whose chance doesn't fall with L; if such events can ruin a sweep's work often enough, life stops growing. The order must be carried locally, for instance by the order of arriving cells; then a wrong label is a local fault. Not modelled. Also not: preparation, the late question, common causes in the stream, q=3.

## 2. One-to-one?
Yes: shift by f1*f2 leaves both facts unchanged, so it can be undone; three bodies (face and two closed cells). With two-body contacts: a clean cell takes up f1*f2, then shifts the face; that costs 12 more clean cells per site and sweep. Each cell also needs a clean mark "open", which BUILD's bill leaves out. A fault in this step hits one face; the spent cells no longer matter. So it is a local fault like the others (included with 2r, harmless for growth below threshold).

## 3. The limit
- **Exactly uniform unknown p, cells closed for ever: yes,** against full diaries: edge and cube checks share 0 or 2 faces and pair to zero, so Theorem J applies. The lattice carries 6 pairs: at most 6 of 12 digits. Noise in the marks or reachable waste ends "for ever" (REPORT-2).
- **Biased p plus stirred store: correct only as this sentence:** "for a time exponential in N, if the store holds more than about three times ALL digits outside it, the whole lattice, all cells on their way and all notes included, if every stream p is exchanged with a freshly stirred window digit before use, and if the waste never returns." One window serves one cell per stirring, so a big lattice needs a wide window (b grows with its volume, and N with it) or parallel stores; a local version is open.

## 4. What the report may say
**Strongest true sentence:** "For one reversible rule with a fixed local order of contacts, on a four-dimensional lattice fed at every site by cool cells with exactly uniform unknown partners, the limit of one digit per pair is proved for every size, and in simulations with noise in all modelled contacts the life of the record grows from about 1,300 to about 170,000 sweeps between L=3 and L=5 (r=.00005)."
**Reservations:** (1) Four dimensions of space plus an outlet at every site, that is five; in three dimensions no such rule is known to us. (2) The endless flow of order, exactly uniform p and a place for waste are put in, and spent cells must stay closed or out of reach for ever; none of this is derived. (3) Growth is seen for L=3 to 6 only, below about r=.00007, with a perfect common clock; not proved to go on, and preparation and questions aren't included. "Autonomous observer" and "for ever" may not be said of the repair.
