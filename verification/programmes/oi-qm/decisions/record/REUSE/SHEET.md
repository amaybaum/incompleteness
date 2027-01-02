# SHEET task 1 (before life.py)
Notation: U_0=1, U_1=M, U_(k+1)=M U_k - U_(k-1); value x_i(t) = U_t x(0) - U_(t-1) x(-1). Pairing of x_i(t) with x_j(s) = U_(t-s-1)(i,j). A digit u of the record is a fact at t if two cells have digits c*u + known. Known set can be chosen for many digits together exactly if they are mutually unpaired.
E1 one moment: always possible, for either digit or a mixture (two suitable known sums). Nothing known outside: never for t>=1.
E2 even ring / cubic lattice, no self-term: all values with i+t even are mutually unpaired; so one digit of the record is a fact for ever, in fixed cells, in (d=1: all) cells of its light cone. The world falls into two halves that never touch.
E3 fixed cell, 2d a^2 not 0 mod q: a run of 4 or more ticks forces pure values. With self-term: runs of at most 3 ticks. Odd ring: runs about L.
E4 light fronts (cells r+t, r-t at tick t) carry the value digit for ever on an endless lattice, for any self-term.
E5 known only within distance rho: ends after about rho ticks.
E6 mixture digit: not lasting in fixed cells, except q dividing 2d a^2.
Refuted if one exact case goes against.
