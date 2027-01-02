# Standing supply under the released rule: statements only
Rule: x_{t+1} = A x_t - x_{t-1} mod q on Z^d, A = sum over the 2d neighbours. State (x_{t-1}, x_t). A quantity is a finite linear combination of the values in both slices. w is the pairing the rule keeps.
A *start* is a set K of known quantities (a linear space), all other quantities uniform and unknown. It is *half known* if any two members of K have w = 0. "Known in a box at time t": a nonzero quantity supported in the box at time t whose value follows from K.
- T1 (Theorem S of report Q, all q>=2, d>=1). If at the start exactly all current values are known, a box of width W holds no known quantity once W <= 2t - 2.
- T2 (q prime, d>=2). Let K be half known and invariant under all translations of Z^d. Then for every W there is a time after which no box of width W holds a known quantity.
- T3 (every prime q, every d>=2). There is a period N (a power of q; N>=6 is enough in d=2, N>=4 in d>=3) and a half-known K, invariant under the rule and under translations by N Z^d, that contains a nonzero finite quantity u. So u and all its translates by N Z^d are known at every time, for ever.
- T4 (q=2, d=2, N=2). u = x_{t-1}(0,1) + x_{t-1}(1,0) is an example.
- T5 (Lemma M/T of report Q, all q). K half known. Two disjoint memories: any quantity of a third cell known through the one has w = 0 with any quantity of that cell known through the other.
