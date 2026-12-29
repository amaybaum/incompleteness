# B2: compact matter and motion — result
Labels: [P] proved here, [X] exact computation, [S] solver answer (cadical; UNSAT proofs were not checked by a second program), [N] simulation, [E] estimate.
Processor time 237 of 320 s. All sheets hashed before the runs (SHEET-1..11, .sha; addenda are marked as such).

## Main results
1. **Exact movers exist. The smallest is checked by hand [P].** "diag": slice 0 = -1 on (1,0,0),(0,1,0),(0,0,1); slice 1 = -2 on (0,0,0).
   Then: t2: -1 on the three -e_i. t3: +1 on 0, -1 on the three -e_i-e_j. t4: -1 on (-1,-1,-1), +1 on the three -e_i. t5: +1 on the three -e_i-e_j. t6: +2 on (-1,-1,-1).
   (t5,t6) is the start moved by (-1,-1,-1) with opposite sign. So it moves one cell per axis in 5 ticks for ever, speed sqrt(3)/5 = 0.346 = 0.60 of sound; full period 10. Energy 5,6,8,6,5 along the way. It lives in 2x2x2 to 3x3x3 cells. The check uses only R(+-1)=0, R(+-2)=R(+-3)=+-1.
   Two axis movers in 3x3x3, speed 1/5 (0.35 of sound), |u|<=2, energy about 20-26: pat/h0_1, h0_2 [X, S].
   They need no wrap-around: valid for every background 2 <= c <= q-3 (q>=5). A larger one (pat/w15, 5x5 across, u from -1 to 2) also works at c=1 and c=q-2 (q>=4) [X].
2. **They arise by themselves [X].** All 6561 one-colour starts of a 2x2x2 block with |u|<=1: 951 stay in the block, 776 (11.8 %) end cold (<=60 non-zero cells) with something that has travelled 8-10 cells in 50 ticks (the speed of diag), 4834 heat up. With |u|<=2 (390625 starts): 983 / 2682 / 386960. (Only distance was recorded; that all of these are diag is inferred.)
3. **They are fragile. M2 (90 % of disturbed starts) is not reached.** See below. Nothing repairs itself.
4. **Compact bodies at rest with real binding exist in great number (M1) [X, S].** Simplest: 2x2x2 cube of ones, period 6 (1,1,0,-1,-1,0), every cell held by S=3. A 6-cell ring round the cube diagonal, period 36, in which a disturbance runs round. Bodies of strength 3 (4x4x4, period 6) and 4 (5x5x5, period 8).
5. **Background at the end of the alphabet (c=0 or q-1): nothing compact found**, not even a flipping cell.

## 1. The old survivor [X]
Start no. 4 of A=1. Slices (x|y|z): s0 = [1 0|0 -1],[1 -1|1 0]; s1 = [0 0|1 1],[-1 0|-1 0]. Period 4. No cell inside or outside ever sees |S|>=2 in 6000 ticks: each cell flips its own sign, nothing acts on anything, nothing holds it together: M0. Running back returns the start.
Changing one cell by +-1 (6^3 cells, 2 slices): in the block 10 stay compact, 22 spread; around it 721 / 111. Two of the compact ones DO have |S|>=2: that is the period-36 ring, the first M1 body.
Expected number of such survivors among 40 starts with A=1: 40*(951/6561)^2 = 0.84; the record had 1.

## 2. Paper [P unless marked]
- **Two colours.** x+y+z+t even and odd never act on each other. Every pattern is a sum of two independent ones. So "passes through" is trivial for half of all shots, and tests must be made inside one colour.
- **Mirror.** x -> q-1-x maps the rule to itself: c=0 and c=q-1 are the same problem.
- **Front.** A cell just outside the box of a pattern sees one cell only, so it stays zero exactly if that cell has |u|<=1. Hence (a) a pattern with |u|<=1 for ever never leaves its box; (b) every exact mover needs |u|>=2 again and again; diag has just one such cell at one tick in five, the least possible value; (c) a mover along an axis has |u|<=1 on all four side faces, so it is at least 3 cells wide both ways: the 3x3 movers are the thinnest; (d) k advances in k successive ticks need a front value >= (3^k+1)/2, so the front is always slower than 1.
- **Period-4 sign flippers never interact:** u(t+2)=-u(t) everywhere means R(S)=0 everywhere. Bodies with binding have other periods.
- **Strength bound.** With e=R-S/3 in {-1/3,0,1/3}: E(t+1)-E(t) = sum (u(t+1)-u(t-1)) e. The linear rule keeps the norm sqrt(E), the rounding adds at most sqrt(n)/3 per tick, n = active cells <= W^3+6W^2. If rho<1 is the largest share of the norm the linear rule can keep (or bring) within a W-cube, at any displaced place, after T ticks, then every pattern that stays in a (moving) W-cube has sqrt(E) <= T sqrt(n)/(3(1-rho)). Computed rho (floating point): W=2 (T=6) 0.592: E<=768, |u|<=39; W=3 (T=12) 0.692: E<=13600, |u|<=216; W=4 (T=10) 0.932: |u|<=1420. So for each width only finitely many compact patterns exist; "strong enough" does not help on this rule, because the force of rounding is bounded. The bound is far from sharp (found: |u|<=4).
- **No healing.** The rule is one-to-one: a disturbed body can never become exactly the undisturbed one with nothing left over; some debris must stay or leave.
- At c=0 the extreme cells may only take 0 or 1 (a 2 or more leaks). I have no proof that compact patterns are impossible there.

## 3. Exact search [S; every hit replayed 20 periods in an unbounded lattice X]
Support inside a box at all ticks (box shifted by floor(dt/T)). sg = sign after T ticks. One colour is sufficient (T+dx+dy+dz even).
- Movers found: d=(1,0,0) T=5; d=(1,1,1) T=5 sg=-1. In 3x3x3 the first has exactly 3 one-colour solutions per colour choice 0 and 1 for choice 1 (up to side symmetry and sign), |u|<=2; still complete for |u|<=4 (choice 0). These are 2 distinct movers.
- None (complete for the box, period and strength given):
  d=(1,0,0): T=2 3^3 M3; T=3 5^3 M4 with side mirrors, 6x5x5 M3 no symmetry; T=4 (both colours) 4^3 M2, 8x3x3 M2, 6x3x3 M3; T=7 5x3x3 M2, 4x5x5 M2 mirrors; T=9 4x3x3, T=11 3x3x3 M2 mirrors; sg=-1: T=3,5,7 similar.
  d=(2,0,0): T=5 with M3 was asked on both colours with fourfold symmetry only; T=6 5^3 M3 and T=8 5^3 M2 (mirrors); T=8 5x3x3 M2. d=(3,0,0): T=5 6x4x4 M3, T=7 6x3x3 M3.
  d=(1,1,0): T=4,6 4^3 M2; T=8,10 4x3x4 M2 with one mirror. d=(1,1,1): T=3 5^3 M3 sg-, T=5 sg+ 4^3, T=7 3^3 and 4^3, T=9 3^3 M2. d=(2,1,1): T=6,8 4x3x3 M2.
  In boxes with odd sides the two colour choices differ; for d=(3,0,0), (2,1,1), (1,1,1) with T=7,9, T=11, (1,1,0) with T=10 and the c=0 movers with T=3,7 only choice 0 was run.
- No statement (time-out): 4^3 d=(1,1,0) T=8; 4^3 d=(1,0,0) T=6 and T=7; 5x3x3 T=8,10 (two colours); 4x5x5 T=8 fourfold.
- So 0.2 cells per axis per tick is the only speed seen. Not seen: longer periods, larger boxes, glide patterns with turned images.
- Background at the end, c=0: q=5: T=4,6,8 4^3, all shapes; full cube symmetry 5^3 and 7^3, T=2..12; q=6,7,8: 3^3, T=4,6; movers T=3 (5^3), T=5 (q=5: 5x3x3, 4x5x5; q=7,8: 5x3x3; q=11: 4x3x3), T=7 (5x3x3). All UNSAT.

## M2 test [X]: every single-cell change by +-1, own colour, box plus one layer, 60 ticks
| body | changes | exactly intact mover at its place | passes strict rule* | inside the box only* |
|---|---|---|---|---|
| diag (E 5) | 128 | 65 % | 55 % | 5 of 16 |
| h0_1 / h0_2 | 200 / 250 | 16 / 14 % | same | 0 of 36 / 0 of 54 |
| 61 further solver patterns in 3^3 and 4^3 (movers, some with passengers or two at once; one is diag again) | 128-432 each | 11-60 % | 11-55 % | at most 38 % |
*strict = also more than half of all energy there (diag often outruns the growing heat behind it, hence 55 against 65).
Undisturbed 100 %, shuffled lumps fail. Bodies at rest (both colours counted, strict rule): cube 12.5 %, ring 73 % (exactly unchanged only 45 %), strength-3 body 4 %, strength-4 body 28 %.
A "slight" disturbance is always at least 1, comparable with the body: small bodies cannot be disturbed slightly.

## 4. Strong and extended starts [N]
Bumps and shells W=3,5,7,10, A=1,2,3,5,10,30,100,300, at rest and pushed, 8 carrier waves, plus random blocks (5 or 3 seeds); 544 combinations. Localization ends when half of the start energy, or half of all energy, is no longer within radius W of the energy centre.
- A >= 100 (A >= 5 at W=3): about the lifetime without rounding, up to a third shorter for the longest-lived waves (1.2-3.8 crossings; 4-7 for the (pi/2)^3 and (pi/3)^3 waves). In between: usually no longer, the rounding adds heat. As the strength bound says.
- >= 10 crossings only at W=3, A=1 or 2; these are exact small things (standing pieces; diag, which came out of the k=(pi/2)^3, A=1 start).
- Not decided: W=7 and 10 with those two waves and A>=100 (also linear) were cut by the box edge at 5.5 / 3.8 crossings. The linear rule behaves the same there, so they are wave packets.
- c=0, q=5,7,16,64,256, blocks W=2,4,7: 0 of 900 stay small, edge speed 0.33-0.61 (at c=q/2: 3 of 900, 0.17-0.53).

## 5. Hits [N]; 300 shots per pair, random direction, sign, phase, offset -3..3 per axis
A hit = final state differs from the sum of the free motions. Other-colour shots: 0 hits of about 880 (control).
| target <- shot | hits | survives, 3 crossings | 10 crossings | exactly intact at 10 |
|---|---|---|---|---|
| diag <- diag | 100 | 76 % | 40 % | 19 % |
| diag <- h0_1 | 114 | 37 % | 10 % | 5 % |
| h0_1 <- diag / h0_1 | 115 / 134 | 15 / 2 % | 2 / 0 % | 2 / 0 % |
| ring <- diag / h0_1 | 184 / 207 | 43 / 17 % | 4 / 0 % | 5 / 0 % |
| cube <- diag / h0_1 | 198 / 227 | 34 / 11 % | 4 / 0 % | 6 / 0 % |
| strength 3 <- diag / h0_1 | 250 / 236 | 15 / 6 % | 0 / 0 % | 0 / 0 % |
| strength 4 <- diag / h0_1 | 240 / 228 | 25 / 9 % | 3 / 2 % | 3 / 2 % |
| flipper <- diag / h0_1 | 64 / 74 | 83 / 47 % | 38 / 22 % | 30 / 27 % |
Three crossings are only 6-21 ticks; for diag the 76 % is formally above one half, but it fades: the collision leaves a growing hot cloud. Only 3 of the 100 diag-diag hits stay cold. M3 needs M2 first, so it is not reached.
Dust (flipping cells with density p per cell and slice): diag intact after 60 ticks (12 cells): p=0.0003 38/40, 0.001 27/40, 0.003 18/40, 0.01 1/40; h0_1: 37, 28, 11, 0. Even the dust alone heats up (energy x5 after 60 ticks at 0.001).
Heat (all cells random in -1..1): extra energy in the ball: diag 4.7 -> 2.1+-1.3 after 8 ticks -> 1.0+-2.5 after 16; h0_1 21 -> 11 -> 6+-3; strength 3: 87 -> 67 -> 2+-5. Gone within 8-16 ticks.

## Level by background
- 1<=c<=q-2, empty surroundings: **M1, plus exact movers that travel for ever if untouched; M2 by its frozen 90 % rule NOT reached** (best 65 %).
- c=0 or q-1: below M0 in the searched range.
- Dust: movers live until contact (half to three quarters are lost in 60 ticks at p=0.003). Warm (cells random in -1..1): no tested body survives 8-16 ticks.

## Wrong predictions, failures
- "No exact mover" (SHEET 2): wrong. "Movers in many slower speeds" (SHEET 3): not found. Cube survives > 50 % of disturbances: wrong (12.5 %). A sign-flip mover along (1,1,0): not found.
- Void runs, repeated: demand clause looked at the wrong colour; list overflow in the first hit series; an exhaustive |u|<=2 run was cut at 30 s (replaced by census.c).
- First M2 numbers mixed both colours (up to 60 % passes for h0-type movers, half of them no test).
## By hand / not checked
Chosen by hand: size of a disturbance, radii, start distances, energy E as measure. Not checked: solver UNSAT proofs; rho with exact arithmetic; movers in larger boxes or with T>5; whether larger bodies could be tougher; compactness at c=0 for larger sizes or without symmetry.
