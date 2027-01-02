# OPP card 2: small memory against non-linear stores
q=2. N store digits, window = digit 0. Five stores, all fixed, one-to-one, the same rule at every tick (small.py):
LIN shift register (control). NLF shift with ONE non-linear cell: new = s0+s1+s2*s(N/2). TOF Toffoli-type ring: half steps x_i += x_(i+1)(x_(i-1)+1), then rotate. CA2 second-order reversible cellular automaton (a,b)->(b, a+f(b)), f rule-30-like. RAND one random map (control, as BUILD).
All "ALL CASES" numbers are exact over all 2^N starts, for the one store of each kind and N named; plans are mine, not optimal.

## Results first
1. **Two of the three simple non-linear stores break with ONE digit of memory, one of them in constant time.**
| store | attack, memory | life | label |
|---|---|---|---|
| TOF | outputs alone: each output is fixed by one or two earlier ones | constant (2 ticks) | ALL CASES N=8..14 |
| TOF | pour clean digits, even a random untuned timetable | constant: window known to 90% after 15 to 52 ticks for N=6..20, while 2 to 13 store digits are still unknown | ALL CASES |
| NLF | sum of two neighbouring outputs, kept for N ticks (1 digit + clock) | linear (N ticks), next digit right with chance 3/4 | ALL CASES N=8..14 (bias exactly 1/2) |
| CA2 | best parity of up to 14 outputs (1 digit + clock) | somewhat better than RAND (corrected in card 3; 1.3 to 2.1 times its bias, one draw of RAND), falling at a similar pace (bias .30,.18,.15,.05 for N=8..14; RAND .20,.11,.07,.03) | ALL CASES over all such parities |
| LIN | as in card 1 | linear | PROVED |
Why: TOF has a quiet state (zeros never change), so cleaned digits stay clean and spread: **fixed points and conserved quiet regions are a store's weak spot**. NLF has a single AND, and an AND is 0 three times in four, so the linear attack still works three times in four.
2. **Being non-linear isn't enough. Exponential life needs a store with no quiet state and no low-degree relation in its outputs.** Of my three kinds, only CA2 passed the tests I could run. GUESS: a rule needs AND-type terms in every digit, applied for about log N ticks between contacts.
3. **BUILD's open case (plans tuned to the mixing AND endless clean digits).** My tuned plan cleans the window only when this destroys something (greedy). Ticks until the window digit is known to 90%:
| N | 6 | 8 | 10 | 12 | 14 |
|---|---|---|---|---|---|
| RAND | 16 | 33 | 138 | 962 | over 4000 |
| NLF | 30 | 100 | 242 | 1205 | over 4000 |
| CA2 | 18 | 19 | 252 | 397 | over 4000 |
| TOF | 16 | 15 | 31 | 34 | 27 (N=16..20: 49, 52, 39) |
A random untuned timetable gives similar numbers (RAND at N=12: 753 ticks; at 14: 1735). So **no attack faster than about exponential was found for RAND, NLF or CA2 with endless clean digits** (CALCULATED, greedy plan only). This supports BUILD's theorem beyond k<N/2, but it is no proof. TOF falls in constant time.
- **Fault of mine, shown by the control:** "always clean" removes ONE digit and then nothing for LIN and NLF: the cleaned set is carried into itself. **Corrected in card 3:** I had first written this for every store, after a look at LIN only. For TOF, CA2 and RAND it does go on emptying the store, slowly (N=10, after 200 ticks 6.0, 3.8, 3.4 digits left; weak.out). The plan has to leave gaps.
4. **Accumulated correlations** (outputs read with nothing put back that the store doesn't already hold).
- PROVED: N+1 outputs are always dependent: they have at most N digits of uncertainty.
- First length at which the outputs are exactly dependent: LIN N+1, NLF N+1, CA2 5, 7, 7, 9 for N=8..14 (about N/2+2), TOF 2. RAND is 2 already, only because 2^N starts don't split evenly. So this measure doesn't separate CA2 from chance; the biases above do.
- The strongest pair or triple: TOF 1.0, NLF 0.5, LIN 0 (its relation has weight 4 and more), CA2 .25,.15,.07,.02, RAND .13,.06,.04,.03. Pairs and triples are a cheap first test, and CA2 passes it.
5. **Observers who work together (paper).** K observers with r digits each, who exchange facts, form one one-to-one system of Kr digits. So the sum is the most cooperation can give, and BUILD's Theorem A already counts it (R is the whole outside). Against TOF, NLF and LIN the attacks need 1 digit, so cooperation isn't needed at all. Sending the waste back to the window gives nothing: returning everything taken keeps the joint system one-to-one, and only discarding lowers the ignorance (PROVED). Using the store as a notebook: in a shift-like store a written digit returns after N ticks, so a delay line is free memory for observers; for NLF it returns right three times in four (paper, not run). Whether fewer than Kr digits suffice against good stores: not examined.
6. **Not done:** card 1's exchange of cells of a repaired block for non-linear stores; the exact optimum for tiny N (BUILD has it for 4 steps).

## Classes and limits
- Every row concerns one fixed store per kind and N, window of one digit, stirring between all contacts. "Outputs alone" assumes observers put back only digits the store already holds (or nothing). In KICK, a contact always exchanges; the turn trick puts back the digit read one contact earlier, so that case is approximate.
- By hand: the five rules, the window, the plans (greedy cleaning, random timetable, parities of up to 14 outputs).
- Expectations hashed before each run (SHEET-4.md in SHEET.sha). P12 (pour breaks local stores quickly) held for TOF only, was refuted for NLF and CA2, and its first plan was wrong. P13 held.
- Programs: small.py, small2.py, small3.py, small4.py, dbg.py; outputs pour*.out, pass.out. Card 2 used 29.7 s (47.4 of 150 in all).
