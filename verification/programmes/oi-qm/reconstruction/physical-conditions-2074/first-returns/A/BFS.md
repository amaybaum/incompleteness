# BFS (written after paper thinking, before any computation)
Notation: A,B fair bits, C=A xor B, mu_ab = distribution of the WHOLE world given (a,b), D = mu_00+mu_11-mu_01-mu_10.
1. Start-only route: "C is absent from the whole world state" (D=0). Expect: survives every law whatever, but then already the ALTERNATIVES obey a+b<=1, so nothing of interest is left. Refuter: a 4-point example with D=0 and a+b>1.
2. Undo route: reversible finite law, one blank memory cell, faithful copying. Expect: limit fails (copy, undo, read the other). Refuter: a finite reversible law with clean copy and no joint record.
3. Erasing/irreversible law: reading A destroys B, all devices perfectly known. Expect: limit SURVIVES, so reset does not kill it. Refuter: an adaptive sequence that recovers C.
4. Invariant route: unobservable subspace; quadratic form q=sum x_i p_i on half-known cells. Expect: survives at unlimited size; one fully known cell kills it. Refuter: orbit search on 16 states.
5. Genericity route: can a law make the needed start from generic starts? Expect: finite reversible no; erasing law yes; but an unreadable direction in the law is always needed.
6. Entropy/counting route (total uncertainty large enough). Expect: useless; permutations can concentrate known bits in one cell. 
