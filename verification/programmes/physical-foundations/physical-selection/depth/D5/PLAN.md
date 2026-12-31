# D5b plan (written before the exhaustive runs; one exploratory lane scan, lane1.py, came first)
Law: x(t+1,v) = x(t-1,v) xor [number of ones among the six neighbours at t is 2, 3 or 4], empty Z^3.
Signal over distance D: two finite starts (two slices each) that differ only at sites with x <= 0; the histories differ at some time at r with x(r)=D.
N = number of sites occupied in either slice of a start; the bound is about the larger of the two starts.
Lower bound to prove: D+3 <= 2N, i.e. N >= floor(D/2)+2. Construction: row {0} u {1,3,5,...}, sender 0.
Smallest example: D=2. Smallest counterexample looked for: a signal with 2N < D+3 (would refute), and, for odd D, a signal with 2N = D+3 (would close the gap).
Decision rules: "minimum" only from Lean lower bound + raw-rule construction, or complete enumeration with orbits followed to their return.
Stop: Lean lower bound, one verified construction for all D (Lean if cheap), classification of the 128 counting laws.
