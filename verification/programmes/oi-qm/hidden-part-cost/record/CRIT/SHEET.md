# Expectations before any program (CRIT, N12)
P1 path.py: n=4, circuits of H, Toffoli, CNOT: chances computed by summing over paths, keeping only (path counter, current string, two sums), equal the state-vector chances exactly for every outcome. Working memory about n + 2(number of H) digits, not 2^n. Control: a wrong gate must give different chances.
P2 budget.py: horizon modes about 2*10^122 (about 2^408); steps per second c/eps about 9*10^42; product about 2^550 per second. OI's own construction (d^2 entries) passes the capacity near n=200, a state vector near n=400. Best known factoring method (number field sieve) passes 2^550 steps only for numbers of tens of thousands of digits.
P3 pair with S=2.83: a = r, b = r + xy + e, e with chance sin^2(pi/8): S=2.828, supply 1.601 bits, one digit travels. Control without travel: S<=2 (all 16 fixed local strategies).

## Card 2 (check of OPP, LEAN), written before the run
By hand: opening with one link holds (kicks cancel, m cancels): expect certain 1. e0+e1 >= (S-2)/4 gives 0.207 at S=2.83, not 0.10.
Expect: (1) OPP's six signal rows come out again with my own code. (2) If the SENDER knows m and the receiver nothing, strength 1.
(3) covered / never meet with ONE use: certain 0, best guess 1/2. (4) hidden link chance w=.4, n fresh pairs on the same record: certain (1-(1-w)^n)/2, best guess 1-(1-w)^n/2.
(5) bound (c) with the question chosen after seeing K, sender knowing Ks: sent <= I(z;Ks,Kr), 0 exceptions; against I(z;Kr) alone: exceptions.
