# BUILD 4: how life grows with the size of the device
## Results first
1. **Transfer (PROVED on paper, for random-shift noise):** the facts, the repairs and the final loss in our law have exactly the same joint chances as in the quantum memory with the same code, contacts, noise and look-up. So published lifetimes for such noise carry over, *with their conditions*.
2. **With a perfect outside look-up** a flat torus with four-neighbour checks should live exponentially in its length L below a threshold (known, Dennis and others; not proved by me). Small test: growth speeds up with L.
3. **Without a look-up: a local rule, always the same, exists, but in four space dimensions plus an outlet.** In my test it works: at noise 1% the life is 821 sweeps for L=3 and about 12,800 for L=4. This is the best candidate for ONE law with repair, limit and renewal. That its life grows without end is not proved here.
4. For plain facts (no hidden partner) two dimensions plus an outlet are enough (Toom, known).

## 1. Transfer
**Claim.** Code with checks S_k that pair to zero, q prime; contacts: KICK's gates, turns, "x of the stream cell becomes a fact and the cell is closed", shifts chosen by facts; noise: independent of the contents, random shifts of (x,p) anywhere, spoilt x in the stream. Quantum side: the matching Clifford gates, helpers prepared in the zero state, measurement, Pauli noise, the same look-up.
*Proof.* Write each run as "run without noise" plus an *error list* (one shift per pair). (i) A gate or turn acts on the error list by the same matrix mod q in both worlds. (ii) A fact = noiseless sign (known) + the x-part of the stream cell's error: the same function of the noise. (iii) The unknown p of a clean stream cell adds a multiple of S_k, which changes no sign and no protected digit; in the quantum case it does nothing. (iv) Repairs are functions of the facts and add to the list. (v) Loss = the list left at the end changes X or P. So all of this is one function of the noise, the same in both worlds. QED For q=2 the quantum signs +/- drop out, since only differences from the noiseless run count.
- *Checked before:* real digits against error lists, 24,000 readings, 0 differences (card 2).
- *Doesn't carry over:* noise that isn't a random mixture of shifts, and anything beyond such gates and questions.
- **Known:** codes in such toy worlds (1608.09012, Theorem 7), error lists, thresholds. **Ours:** the same law that repairs also keeps the limit against free copying and free choice, with the stream as its only supply.
**The limit** needs: all checks pair to zero (true for every such code); all stream p unknown and independent; spent cells closed; look-up and observers use facts only. Then Theorem J gives n of 2n for any size and for ever. Checks of both kinds (sums of x and sums of p) aren't needed for the limit but for repairing both digits: with one kind only, one digit of each record is unprotected against noise.
**May be cited (from memory, please check the wording):** quant-ph/0110143 for the flat torus with noisy repeated checks; condition: a fast, faultless computer outside. Its facts are nowhere counted as part of the device. That computer needs order too, and grows with L.

## 2. Tests (torus.c, local.py; q=2, own code, sheet hashed first; one kind of error; every sign wrong with the same chance e as a cell)
| flat torus, simple outside look-up (nearest pairs first), life in ticks | L=3 | 5 | 7 |
|---|---|---|---|
| e=.005 | 810 | 2,180 | 10,700 |
| e=.01 | 182 | 363 | 788 |
| e=.02 | 47 | 60 | 65 |
| CONTROL e=.05 (windows of 6 ticks; L=9: 8.7) | 11.4 | 9.4 | 9.0 |
At e=.005 the growth is like L^1.9, then L^4.7: faster than one fixed power, but only three sizes. The windows end with one faultless reading. L=9 below threshold was stopped by the time limit.
| four dimensions, one local rule, life in sweeps | L=3 | 4 | 5 |
|---|---|---|---|
| e=.01 | 821 | 12,800 (9 losses) | none lost in 5,700 |
| e=.013 | 201 | 690 | 1,315 (13 losses) |
| CONTROL e=.02 / .03 | 23 / 7 | 18 / 7 | 16 / 6 |
**Plain fact, corner rule, flat, L=4, 8, 16:** noise .08: 386, 3,125, about 62,500 (3 losses); CONTROL .15: 36, 40, 47.
## 3. The local law, on paper
**Places:** lattice of four dimensions; one pair on every face (6 per site). Checks: on every edge the sum of x over its 6 faces; on every cube the matching sum of p over its 6 faces. Wrong signs form closed loops, so a loop's corner shows where to shrink it.
**One sweep,** for the six directions of faces in turn: (1) fresh stream cells collect the two signs at the lower corner of each face (6 gates each) and are closed; (2) *corner rule:* if both signs are wrong (for q>2: and fit together), the face is shifted by that amount; (3) the stream cells leave. The same for p with cubes. No register, no history, no look-up: a wrong sign causes one small new error.
**One-to-one:** gates as in KICK; the shift is chosen by two facts that stay unchanged and then leave. As contacts of two bodies it needs one more cool cell to join the two facts (not tested).
**Supplies per site and sweep:** 24 stream cells (12 for each kind), each with an unknown p and a cool x; as many out. **Outlet:** cells must reach and leave every inner site, so one more dimension is needed.
**Limit:** as in section 1, for ever. **Clock:** only the order of the six directions, the same everywhere.
**Unproved or missing:** exponential life for exactly this rule (known arguments are for related rules); spread of errors by kicks inside a check (my test has noisy cells and signs, not noisy p; each such fault touches at most a few neighbours, so I expect a lower threshold, not a loss of the effect: GUESS); q=3; preparation; questions.
**In three space dimensions** I know no simple rule of this kind. Local automata with nested structure are discussed for the flat torus (from memory, not checked); they carry a built-in hierarchy, so they aren't "always the same" in the plain sense.
## Said plainly
Life can grow with size, but someone pays: either a faultless computer outside, or a fourth dimension with an outlet at every site. Both live on the cool, unknown stream. Nobody else has checked this. 59 s used for this card.
