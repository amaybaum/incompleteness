# REPAIR (S1, third task). No new calculation; new proofs are written out here.
## 1. Findings about my work, with final wording
| finding | answer | final wording |
|---|---|---|
| K2 F1: L(4) | **accept, L(4) withdrawn** | section 2 |
| K1 8: consequence (a) | **accept** | V = start of C, of ALL spare X fields, and of the wind. (a) then says nothing against copies in spare fields; for those use (f). (b)-(e): U uniform and independent of V |
| K1 5 | **accept** | "A random one of all d^(2n)-1 combinations is known early with chance <= 1/(d^n+1). For the 2n original digits a transcript of all x names a random one with chance 1/2+1/(2d), for every n." Plain law: exponential only for whole strings, and for sums only the excess over guessing |
| K1 4, K2 F3: transcript | **accept** | Theorem E: "no digits of U beyond n can be held in two separate places" (proof: S2/REPAIR). Theorem A, mixed law: "everything ever held in C cells of row 0". Insiders holding an untouched X field do hold all of U |
| K2 F2: imperfect wind | **accept, applies to my mixed law** | "Protects if wind is wholly unknown and no waste is caught, over ALL contacts ever made. With chance c of a catch and c' of a known arriving digit per contact: needs (c+c') x contacts << n; for ever c=c'=0." The plain law allows known wind and is not touched by c' |
| K1 1: gentle contact | **accept** (my report already listed it as assumed) | "c -> c+X_s alone is absent only because the menu leaves it out" |
| K1 12: "without an unreachable place it breaks" | **accept** | "A finite region that can be sealed, whose contact repeats, whose answer is copied without reaction, whose dial can be reset, with a known clock and one clean cell per answer copied, does not protect beyond its return time." Closed worlds lacking supply, time, or free copying may protect |
| K1 10: "can always be read by someone" | **accept** | "Never becomes indistinguishable: two given records that leave matter no test can tell apart leave tokens that some network can tell apart, if every meeting can be arranged." Full reading is open |
| K1 11: L(2) | **accept** | "If for EVERY plan inside A the later inflow gives nothing about U given A_T and all earlier inflow, then ..." Proof: each inflow step adds 0 to I(U; A_T, inflow); A_t is a function of these |
| K2 F9: chance c^m | **accept** | "At most c^m if the m holders are regained independently. Holders who cooperate have c=1: then publicity protects nothing" |
| K1 small ones | **accept** | Theorem A: exchanges in step 3 act on disjoint pairs, step 2 never touches X or h. P2: 81 settings, not 243 (the fifth letter serves only the control). "limits early reading for all insiders in row 0 with this menu". One early contact by anybody destroys the other k-1 digits for later users |
None rejected. Unchanged: Theorems A, B (with the wording above), C, D, W, P, L(1), L(3), Lemma.
## 2. How many lasting losses can a world bear?
A = observers' region, E = the outside with at most N cells of b digits; one-to-one; U_1..U_K the records of K runs, each fixed by the whole start.
**Theorem L4' (at any one time).** The JOINT loss obeys H(U_1..U_K|A) <= H(E|A) <= bN. So if every record stays unknown by g digits even when all earlier ones are given back (H(U_k|A,U_1..U_(k-1)) >= g), then K <= bN/g. *Proof.* (A,E) fixes the start, hence all U. The chain rule adds the K terms to the joint loss. QED Single losses may NOT be added: in K2's example one outside cell hides K records, and catching it restores all K. For independent records joint loss <= sum of single losses, never more.
**Theorem L5 (finite closed world: no loss is for ever).** If the whole world (A and E together) has finitely many states, is closed and one-to-one, then a record fixed by A at time t is again fixed by A at time t+T, T the return time of the whole world. *Proof.* After T steps the whole state is the same as at t, for every start; so A_(t+T)=A_t. QED So the exact count of permanent losses there is ZERO; bN/g is only the most that can be lost at the same time. (My sentence "finitely many permanent losses" was too generous.) Also K independent records of g digits need Kg <= digits of the whole world, lost or not, since all are fixed by the start.
**What a run costs for ever (endless world).** By L4', g jointly lost digits per run occupy at least g/b further outside cells per run, for good: they can never again be handed in as they are. By L(1) as many carriers must have come in. A run whose loss is only a mixture with earlier losses costs less, but then one catch gives back several runs.
## 3. Lasting operation: deliveries per run
One run = ask one fresh record, keep the answer long enough to act on it, renew. "Clean" = known digit.
| delivery per run | wind law (plain) | mixed law | O1 first law | O1 JOINT law | in a uniformly random start? |
|---|---|---|---|---|---|
| clean cells | 1 digit for the answer (used one leaves along the row) | 1 digit | 2 cells with x known (4 bits) | 2 digits (B1,B2) | **no** |
| each further kept copy | 1 clean digit | 1 | 1 known half per copy | 1 | **no** |
| fresh record, singly prepared, no copy near | 1 field, k digits | 1 pair | 2 carriers | 1 pair | digits unknown: yes; insiders holding no partner or copy: yes |
| wind per contact, by ANYBODY | k-1 digits, any value, known allowed | 1 digit, unknown to all | none (kick comes from p of the fresh cells) | 1 digit, unknown to all | unknown: **yes** |
| ignorance elsewhere | none | one half of every spare pair | fine p of every non-carrier cell, memory and tokens too | one half of every spare pair | **yes** |
| tokens, clock | none new: a clock can run in C (needs a clean start once) | same | 3(h+2) cells with known x pass | 1 clean token T=1 per run, never back | **no** |
| once: programme, layout, dial, flags | yes | yes | yes | yes | **no** |
| never back | the k-1 digits | the leaving digit, at EVERY contact | nothing for the limit; used x-cells for the function | the leaving digit at EVERY contact; used facts for the function | not guaranteed (matter everywhere: caught) |
| to rewrite k-digit records | k-1 clean wind digits | not possible with unknown wind | - | - | **no** |
If the dial is not a stored earlier answer, it needs log k digits of its own. JOINT and mixed law need the same kind of stream; the difference in "renews" was only the start (K2 F6).
**What is forced (any one-to-one law, finitely many states per cell).**
**Theorem R1 (order must come in).** A holds at most C digits; carriers cross one for one. After K runs each run has left r digits twice, in separate places among what left (e.g. on the door and in the discarded record). Then the inflow
 is short of full disorder by at least Kr-C digits: on average at least r clean digits per run (correlations inside the inflow count as clean). *Proof.* (A_0,I)->(A_K,O) is one-to-one, so H(I) <= H(A_0,I) = H(A_K,O) <= C+H(O).
 The second copies are fixed by the first, so H(O) <= b|O|-Kr. With |O|=|I|: b|I|-H(I) >= Kr-C. QED Escape: copies undone after use need no lasting supply (S2/REPAIR); a trace that stays needs it.
**Theorem R2 (not from a uniformly random start).** There the state at every time is uniform again. So the chance that at a given late time given separate places show Kr agreeing digits is q^(-Kr): it falls exponentially with K, and endless operation at a given place has chance 0. QED Finite numbers of runs do occur somewhere in an endless random world, but rarely.
**Theorem R3 (something must stay away, for lasting limits on reading with free copying).** By L4' and L5: g jointly lost digits per run for ever need an outside with endless room, of which the content never comes back in usable form.
**Forced or only used?** Order coming in: FORCED for endless lasting records (R1). Waste staying away: FORCED for lasting loss (R3), but NOT for limits by non-copyability (O1's first law: its limit holds with all waste returning).
 The half-line, the ruled one-way wind, the empty rows: only USED. Enough is that returning carriers tell nothing about U given what insiders hold, for every plan.
**Neither gives the other (examples).** (a) Order without protection: the plain wind law with endless clean C cells and a mirror above: records go on, but the wind returns the k-1 digits. (b) Protection without observers: matter in row 0 only, all cell contents uniformly random: Theorem A holds, yet by R2 no records form.
 What both share: a start in which inflow is not correlated with what went out before. A clean (known) inflow has this by itself, an unknown one if it comes from where nothing has returned to. So "ordered in, uncorrelated in" is one condition on the incoming side; "nobody outside turns it back" is a second one, on the outside.
## Open
Why the menu lacks the gentle contact; one built rule with machine, universal insiders and gates together; whether spreading waste gives finite total catches; whether R3's outside can arise without being arranged.
