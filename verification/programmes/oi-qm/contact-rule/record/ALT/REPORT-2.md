# ALT, card 2: independent check of LAW's classification proof
**Verdict: the theorem holds; I couldn't break it.** Labels: PROVED = paper, by me again. Two small gaps are closed below, one sentence of LAW is wrong (no harm), and **four premises can go: cells with definite *y*, coins, "reversible", and what the turn does to *y*.**

## 1. Line by line
| Step | Verdict |
|---|---|
| Tool, step 1 | right (even *A*(*B*+*F*) ≤ 1/8). Needs only starts *x*, *p* and one direction |
| 2 no tilt | right: *x*-type tilts kill the *y* parts *y*₁, *y*₁*x*₂, *y*₂, *x*₁*y*₂, *y*₁*y*₂ of *h*, *p*-type ones the rest. "Given answers": the sorted-out runs of two copies of the group are again independent, chances are products; up to 4 cells asked together |
| 3 no erasing | right. Extra parts vanish on starts *x*, *p*; \|*g*\| > 1 would grow without bound. *h* may still have *y* parts, but they meet entries 0 |
| 4 flips | **small gap:** new *y*₁ could also have a part in *x*₂. Both signs of *b* kill it together with *c* |
| 5 average | right. π multiplies like the flips, so *g*′ exists. Partners are thrown away, the sum of allowed tables is allowed |
| 6 nothing else | right **only if the reverse contact is itself allowed** (else no invariant scalar product). **Better, without that:** *K* = C\*C has diagonal 1, and its average over the 16 flips is 1. Write *K* = 1+*N*; the average of the other 15 is 1 − *N*/15. All powers of both stay bounded, so every eigenvalue *l* of *N* has \|1+*l*\| ≤ 1 and \|1−*l*/15\| ≤ 1, so *l* = 0. Then *N* = 0, else *K*ⁿ grows. As C\* is its own reverse, C = C\*. Short enough for Lean |
| 7 signs | confirmed with my own program (ALL CASES: 16 patterns × 2 turn signs): two alike cells 4 + 4, three alike cells 1 + 1 |

## 2. Laws on the steps
- **Halves** (exact): *y*₁ beside *p*₂ = ±1 is multiplied by −1 and 0. Dies in step 3, but **not because of "either side"**: every *y* entry of its *w* contains *y*₁. A fresh partner on *one* side is enough: contacts 12, 13 give −1/8, contacts 12, 13, 12 give −1/4.
- **Quantum copy with phases:** fails before step 1. *p*₂ doesn't stay (or *p*₁ isn't *p*₁*p*₂), so the tool has no second definite parity. Steps 2 to 7 never start.

## 3. Which premises are needed?
| Premise | Verdict |
|---|---|
| cells usable on either side | used in 2 and 3. Without it at least the mirrored contact appears (OPP: *y* renamed in one sort). Whether more: **unknown** |
| cells with definite *y* | **not needed** (PROVED, one step QUOTED). Without *y* parts in *w*, step 1 gives a contradiction, so L itself forces cells with *y* ≠ 0; *y* or *PQ* used half the time makes them (0,0,*v*). Steps 3 to 6 work with *v*. Result: the same rules, with *y* perhaps "duller" by one factor (OPP's law), i.e. up to the naming of *y* |
| … and the turn's sign then | with dull *y* two more laws pass three cells: sign and turn mismatched. They equal the right laws with *y* → i*y*, so questions *x*, *p* never notice (PROVED). But *y* asked on all of *n* cells gives a chance ∝ Re(1+i·dullness)ⁿ, negative for large *n*. Program: 3, 4, 5 cells exactly as predicted (−0.08 at 0.6; −0.4375 at 0.5; −0.472 at 0.4). For all *n* it uses that turns and copies reach the state (QUOTED, from memory) |
| exact turn | *x* ↔ *p* exact: used. **The effect on *y* follows** (PROVED for a reversible turn): any part in *x*, *p* or a constant makes tilts of both types, a factor below 1 erases *y*; so *y* → ±*y*. Turns skewed in *x*, *p* themselves: **unknown** |
| coins | **not needed**: a mixture is only a sum of inequalities, each of which holds |
| reversible contact | **not needed**, see step 6; it comes out |
| any two cells may meet, several copies | used; without it **unknown** |
| three cells | **needed**: two alike cells asked only as a pair leave 8 laws. Several copies include it |
| joint questions given answers | used in 4 (and for *y* ≠ 0); whether avoidable **unknown** |

## 4. Where L enters
At one place, before step 1: "each new entry is a combination of the 16 old ones", above all ***h* = new *p*₁*x*₂**. In law B *h* = (*x*₁*p*₁)(*x*₂*p*₂) and in C minus the product of two *hidden* quantum *y*; both obey the tool, but aren't combinations of the 16. So step 2 fails for them: they have tilts. D breaks Z1 as well. L is used a second time silently: the 16 rows stay the same when bystanders are linked.

## 5. Final form
**Theorem.** (1) A cell has three yes-or-no questions; the tables of separate questions fix the state of any number of cells (L). (2) There are any number of alike, independent cells; any two can meet, on either side; all separate questions can be asked together; no chance is ever negative. (3) There are cells with *x* definite and *p*, *y* even, for both answers. (4) The turn is reversible and exchanges *x* and *p*. (5) The contact is linear, acts in the same way whatever its cells are linked to, and does *x*₂ → *x*₁+*x*₂, *p*₁ → *p*₁+*p*₂, with *x*₁, *p*₂ unchanged. **Then, up to the naming of *y*, there are exactly two laws: ordinary digits (the turn keeps *y*) and the quantum rule (the turn reverses *y*).** No list of contacts, no continuity, no finiteness is assumed. (3)–(5) and "combined parities are undisturbed" put in half of the quantum rule; L puts in the rest.

**Limits.** My shorter premises are checked by nobody else. LAW's own version (with definite *y*) doesn't depend on them. Programs f, g, h, k; forecasts: 1–4 right, 5 wrong (one side is enough), 6 right except for dull *y*.
