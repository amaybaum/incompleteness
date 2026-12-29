# SHEET-1 (S2), written before any program
Claims to be proved by hand; the program is only a control.
T1 (sequential defeat). If asking s can be displayed and the record put back except with probability <= d,
 then one early transcript answers every late s with loss <= (m-1)d, and also <= sqrt(ln2 J/(2k))+(k-1)d for each k (J = bits about U).
T2 (accounting). bijection on insider x record x surroundings: I(U:X')+I(U:R')+I(U:E') <= I(U:R)+clean bits.
Tests (exact fractions unless said):
A. open world: best early transcript has loss 0 at 2 contacts. (protects nothing)
B. n-clock world (record answers only at clock 0, every contact advances the clock): average loss 1/4 for T<=n, 0 for T>=n+1.
C. kick world, kick probability d<=1/2: average best loss d/2 for two questions; 0 at d=0.
D. waste world: loss 1/4 if waste escapes; 0 if the insider catches it.
E. lock world without copying (alphabet q): loss positive; with a copying contact offered: 0.
F. T1's greedy bound on random noisy question families: never violated (float). Control: bound with J replaced by J/20 must be violated somewhere.
G. T2 on random permutations never violated; equality for copy; control: leaving out the clean-bit term must be violated.
Refuted if: any optimum in A-E beats/loses against the stated number, or F, G violated beyond 1e-9.
