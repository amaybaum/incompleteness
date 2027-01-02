# ALT: what else is possible?

**Class.** Cells with questions *x*, *p*, *y* (for *d* values: all combinations). Written in by hand:
(1) answers of separate cells add up to the answer of the combined question; (2) combined questions that don't spoil each other can be asked together, and their answers add up *to a sign*; (3) for some results also: a turn of one cell exchanges its questions and may flip answers. (2) is the contact rule "up to a sign". Which questions spoil each other is also written in.

## Results

**1. For two values there are only two laws: ordinary and quantum.** Nothing lies between them.
- Two cells: 32 sign patterns up to renaming of answers. Only 2 survive turns of single cells; the same 2 survive all contacts (ALL CASES).
- **Three or four cells: 2 patterns in all, without assuming any symmetry** (ALL CASES: 315 and 5355 lines). So the 30 others fit a pair and die with the third cell. Any larger number follows from three cells (PROVED on paper, using the three-cell calculation).
- Proof by hand with premise 3: a turn that exchanges *x* and *p* flips either an even number of the three answers *x*, *p*, *y*, or an odd number. Comparing xx, pp, yy with px, xp, yy gives: **odd = reversal, even = no reversal.** This is a property of one cell. So all cells that can be linked have the same kind. Three cells then fix the remaining sign: a(AB) + a(AC) + a(BC) = q, where a is the sum of xx, pp, yy and q is the reversal (PROVED).

**2. Odd number of values: no reversal.** Turning every cell twice changes each question into its negative. Hence twice the sign is removable by renaming; for odd *d* so is the sign itself (PROVED, one line). For every *d* the reversal can only be a half turn, never a third or a quarter, if renaming by fractions is allowed. How many such laws exist for *d* = 4 is unresolved.

**3. What picks the quantum sign?** One yes/no choice is left. Conditions tried (two values):

| Condition | Picks the sign? | Restatement? |
|---|---|---|
| *x*, *p*, *y* have equal rights | no, ordinary digits pass too | – |
| Two alike cells answer opposite to every question | yes | yes, this is the sign of xx, pp, yy |
| "Same answer to every question" instead | picks ordinary | shows that the choice is free |
| No cell of the pair is special | no | – |
| More than 8/9 in the nine-question game, or *S* > 2 | yes | an observation, no reason |
| **Turns of one cell are rotations of three perpendicular directions, never mirror images** | yes, both ways | one bit again, but about *one* cell, with no link mentioned |

The last is the best candidate: a quarter turn about *y* sends *x* to *p*, *p* to the opposite of *x*, and leaves *y*. An ordinary digit can't do this on one linked cell alone. But "cells carry directions in space" is quantum spin's geometry, and nothing here supplies it.

**4. Correction to the last round: simple contacts can give *S* = 2.5.** "Simple contacts give at most 2" holds for one simple question per setting (PROVED, any number of cells). It fails when two pairs are shared and a result may decide the next question:
- A0 and B0: ask *x* of cell 2; if +, answer with *x* of cell 1, else with *p* of cell 1. A1: the same, but ask *p* of cell 2 first.
- B1: ask yy of the own two cells; if +, answer the opposite of xp, else xx.
- Agreements 1, 1/2, 1/2, −1/2. Checked with two separate calculations.
- **2.5 is the maximum for two cells per side** (ALL CASES, 512 questions, both sides sharing two full pairs). Without decisions by results: 2 (ALL CASES). One pair alone: 2 (PROVED). Three cells per side: 22,214 searches found nothing above 2.5. More cells: unresolved.
- Ordinary digits stay at 2 under such plans. So here **the reversal alone, with no √2 and no angle, brings more than 2.** The quantum sign is still written in, and in a self-running law the "decides" must itself be a mechanism.

**5. Ceiling, attainment and exclusion**
- *Attainment.* 2.83 is never reached exactly in a finite world with evenly counted starts: *S* is then a fraction and √8 isn't (PROVED). It can be approached with questions between *x* and *p*: 14/5 = 2.8, 82/29 = 2.8276. Such questions suffice; whether plans over many pairs also approach 2.83 is unresolved.
- *Exclusion fails for one link.* **One link with *S* = 4 fits the quantum-sign law** (xx, xp, px same, pp opposite, yy same). No chance is negative on all 60 two-cell simple states (ALL CASES), nor with any number of simply prepared cells beside it, under any plan of simple contacts; and it gives no signals (PROVED: contacts and questions only turn simple states into simple states). Moving it by joining is allowed. Such objects are known in the literature (from memory).
- It does *not* fit the ordinary law: there yy would have to be both same and opposite (PROVED). It needs the reversal.
- *Where it breaks* (all PROVED on paper; first also CALCULATED):
  1. **Two such links, joined.** Ask xx and pp of the two halves A, A' together. If the far side asks *x*,*x*' or *p*,*p*', both answers must agree; if it asks *x*,*p*' or *p*,*x*', they must differ. The far choice would be seen. Least chance −1/8. This holds even for correlated links if both have exactly 4.
  2. **Overlap.** A linked with *S* = 4 to B and to C: *p* of B plus *x* of C would have to be 0 and 1.
  3. **A question between *x* and *p*.** After *x* on the far side, the near cell has definite *x* and *p*; the question halfway would get the chance (1+√2)/2 > 1.
- So the ceiling needs two equal links or in-between questions. The sign law alone doesn't exclude stronger links.

**6. Rules that pass every pair test and fail with three cells: yes.** Give each of three pairs its own consistent pair law (4 choices each). Of 64 combinations 8 fit together: 4 are ordinary and 4 quantum up to renaming (ALL CASES, as predicted by the formula in 1). Two failures:
- AB with quantum sign, AC ordinary.
- All three pairs with reversal, but "same" instead of "opposite" for xx, pp, yy.

**A link's sign therefore can't be a free property of each link.** It is one bit for the whole connected world.

## Limits and objections
- The class assumes the quantum list of which questions spoil each other, and joint answers. This is most of quantum arithmetic; only the sign was left open. The two-laws result is no derivation.
- Laws where the rule fails for some links, or holds only roughly, aren't covered.
- Nothing here runs by itself or has places.
- Expectations: the sign count for 3 and 4 cells and "ordinary fails with 4" were right. **Wrong: I expected *S* = 2 for plans; it is 2.5.** Paper arguments were found before the sheet and aren't blind.

## Controls
Quantum signs from matrices obey the conditions and can't be renamed away; two true quantum pairs give no negative chance (least 0); questions halfway give 2.8284; plans without decisions give 2. Programs: signs, link, plans3, three. Processor time 31 of 130 seconds. A first version of plans3 stopped with an error in the three-cell part and was repaired.

**Next:** a second participant should check the 2.5 and result 1; Lean could take the parity argument in 1 and the clash in 5.1.
