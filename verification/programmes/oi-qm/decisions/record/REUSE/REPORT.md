# REUSE task 1: can OI's fixed lattice law make a fact that lasts?

**Yes, and it is cheap. But the reason is disappointing: on the cubic lattice the two digits of a cell belong to two separate worlds that never meet. If one knows the start of one world and not of the other, half of all digits stays hidden. Nothing in the law protects them.**

Setting. Law and lattice as on the card; q any number, a=1 unless said. By hand: the start, i.e. which digits are known, and that the rest is uniform. Nothing during the run.
"Fixed by a cell" means: some digit of the cell, plus known numbers, gives the record's digit. It says what one could work out, not that anybody does.

## 1. Two half-worlds (even lattices, endless lattice)
Colour the sites black and white like a chessboard. Class A = values of black sites at even ticks and white sites at odd ticks; class B = the rest.
- Value(i,t+1) needs only value(neighbours,t) and value(i,t-1). These are all in the same class. So A and B never influence each other. PROVED, every dimension.
- This also holds for every other rule x_i(t+1) = F(neighbours) - x_i(t-1), linear or not. PROVED; 200 random rules on ring 12: 0 traces of B in A (control ring 11: 47,797).
- Each cell has at every tick one digit in A and one in B. All of A's values, at all ticks, are mutually unpaired. (Exact check over 60 ticks: ring 12 and torus 4^3, q=3, 5: no pair. Control ring 11: pairs from time difference 2 on.)
So the start "class A known everywhere, except the record's digit" is allowed. It is the plainest start there is: one ordinary digit per cell, no clever sums. Then every value in A is known up to a multiple of the record's digit.

## 2. How long facts last
- One moment: always possible, for either digit or any mixture, once two other cells feel the record. The two sums needed are automatically unpaired. PROVED.
- Endless cubic lattice: the 2d front cells (distance t straight along an axis at tick t) always carry a^t times the digit. So a fact for ever, in at least 2d moving cells (a invertible mod q). PROVED.
- Endless line, a=1: every fixed cell keeps the digit for ever once the front has reached it (coefficient always 1). PROVED. In 2D and 3D a fixed cell can lose it for some ticks, when the coefficient is 0 mod q.
- Finite even lattices, full period (ring 12, 24; tori 4^3, 6^3, 8^3; q=2, 3, 5 on most): the digit sits in two or more cells at all ticks but 2 to 4 per period. Torus 8^3, q=5: on average 387 of 512 cells, over 1,560 ticks. CALCULATED exactly for these sizes.
- Every finite lattice, every start: after one full period only the record itself holds its digits again. All facts are undone and then form again. PROVED (the state is back at the start). So "for ever" without a gap exists only on an endless lattice.
- Control, nothing known outside: no fact, because a cell fixes the digit only if it depends on nothing else. Outside, unknown digits always come in with it. (The 1D/2D runs with radius 0 gave no two single cells.)

## 3. How much must be known, and where?
- Fixed cell, endless lattice: at tick t it feels start digits at distance t. So it needs new known numbers all the time: T ticks cost at least T/2 (one value serves two ticks, as "now" and then as "before"). PROVED. The supply is spread over the lattice and comes in at speed 1.
- Known only up to distance rho: a single cell loses the digit by tick rho+1. PROVED. Calculated ring 41, 17^2: tick rho.
- Exception, line or ring with a=1 or -1: the sums value(i+1,t) - value(i,t-1) move by one cell per tick without spreading. TWO known numbers suffice, next to the record. Then a block of 3 cells going left and one going right hold the digit, any mixture as well, also on odd rings, as long as the two blocks are apart. PROVED; 12,288 checks, 0 wrong; without the known number 4,621 of 6,144 wrong. (Fixed blocks must be large enough to contain the moving one.)
- With other a, or from two dimensions on, this exception is gone: with knowledge up to distance rho, facts in blocks of width b end after about rho + const*b ticks, moving blocks too. Reason on paper, short: such a carrier would need z^2 - aAz + 1 (A = sum of shifts) to factor, and it doesn't. Not checked by a second person. Calculated: ring 41, a=2, q=5, widths 2, 3: end at rho+1 to rho+2; 17^2, widths 2, 3, rho 0 to 2: end at tick 1 to 3.
**So in three dimensions: lasting facts need order that reaches as far out as the time they are to last.**

## 4. Who chooses which digit?
- The start: yes. Know class A and the "now" digit becomes the fact; know class B and it is the "before" digit. A mixture of the two lasts only 1 tick in fixed cells on even lattices without self-term (q=3, 5; ring 12 and torus 6^3; ring 12 with q=2: 3 ticks). Exception: the moving blocks of the line.
- An observer in the lattice, later: no. The law is linear, so WHICH digit a cell fixes depends on the start set-up alone and never on anybody's values. What the observer's own cells contain only adds a constant. PROVED. For a nonlinear neighbour rule on an even lattice the half-worlds remain, so there too nobody inside class A ever gets at B.
- The choice must also be uniform over the lattice: a region with A known next to one with B known allows facts only within each region, for as long as its size (light speed). PROVED for single cells.

## 5. What does it depend on?
| Change | Effect |
|---|---|
| odd ring or odd torus | the chessboard doesn't close; the seam lets the unknown half in. With the plain start facts end after about L/2 ticks (5^3: 1, 7^3: 2, 9^3: 3, 13^2: 5). Cleverest start on odd rings, fixed cells: 10 of 11, 14 of 15. Odd 3D tori with a cleverer start: open |
| self-term | the half-worlds mix; two fixed cells hold a digit at most 3 ticks (rings 12, 24, q=3, 5; torus 6^3, q=5: 2). The front cells on an endless lattice still work: PROVED for one digit |
| longer range | same loss, if the range links sites of equal colour; links between unequal colours are harmless. PROVED |
| linearity | not needed for lasting facts here, only for the equality of who sees what |
| dimension | 1D with a=1 is special (2 known numbers); from 2D on order must reach far |
Runs in fixed cells are exact searches over all digits used at each tick, first 5 cells (torus: 3 cells), window 40 (torus 9). They are the longest runs found without a gap, not lifetimes with gaps.

## 6. What does this say about the limit?
1. "Never both digits of a record" is, for this law on this lattice, **ignorance about a second world that has no contact with the first**. It isn't a price of looking, and no disturbance is involved: the record's other digit isn't disturbed, erased or locked. It simply travels among unknown digits.
2. The law forbids nobody to know both. If both halves are known at the start, both digits become facts. The "at most half" is put in at the start and then conserved.
3. The pairing of the two digits of a cell plays no visible role here: no step of the law ever brings the two together. One could shift one half-world against the other and nothing would change.
4. The facts are not recordings either. Class A is one completely known, closed, linear wave with one unknown number in it. That number is spread out; nothing registers it, decides or stops. Also it can be undone, and is.
5. For the programme: a bare lattice DOES make lasting many-copy facts (gap from N10 closed), but of a kind that doesn't help. A limit with content needs a law where the halves meet: self-term, odd closure, other links or nonlinearity in the cell's own value. Exactly there facts in fixed cells lasted at most 3 ticks (self-term) in my sizes. Moving fronts remain, at the edge of the light cone only.
That tension (contact between the halves against lasting facts) is what I'd examine next. GUESS that it is general; I have only the cases above.

## 7. Does OI already say so?
- SM 530: nearest neighbours make the lattice bipartite, "even sites couple only to odd sites and vice versa"; the chessboard "is not a free choice". SM 526-528 even identifies it with OI's visible/hidden split for its gradings. SM 606: the split is over sites, not over time.
- I found no line saying that the space-time classes A and B never interact, or that each cell's two digits lie in different ones. For SM 526-530 this matters: "visible = black sites" at all ticks mixes both classes.
- SM 291: the pure linear law is "integrable, not chaotic". SM 293: mixing needs the nonlinearity at the alphabet's edge, but the same line calls the law exactly linear mod q. Mod q the wrap-around is itself linear, so it can't supply any mixing between A and B. This fits section 1.
- SM 50, 1334 and Main 76, 80 require lasting records as a condition and don't derive them. Section 2 supplies an example, only for the special start above.

## Expectations against results
E1, E4, E5 (single cells) as expected. E2 half wrong: unpaired yes, but fixed cells in finite or higher-dimensional lattices have gaps. E3: self-term as expected. E5 wrong for blocks on the line with a=1. E6 as expected for fixed cells, wrong for blocks on the line.
One run (life2.py, 58 s) hit its limit; part A is complete, B and C were redone smaller in life3.py. check.py part 3 put the seam next to the record for odd tori and is void there; odd.py replaces it. Used 69 of 140 s.
Programs: life.py, life2.py (A), life3.py (B, C), check.py, odd.py.
