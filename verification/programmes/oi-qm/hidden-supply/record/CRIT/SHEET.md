# CRIT N8, expectations before any program (q=2, secret p starts in the window, rest of the store uniform)
X1 exact optimum, 1 bit of memory: random mixing well below 1 for T=N+1.. and falling with N; linear mixing 1 at T<=N+1.
X2 full diary: advantage near 1 after about N readings, both mixings.
X3 best plans by step-by-step improvement (assignment) for 1,2,3.. bits: grow with memory, small while memory << N; reach near 1 only when memory is comparable with N/2 or more.
X4 same T, one FIXED random map: like fresh maps for small T.
X5 two checks that see all 40 shifts exist only among weight-5 combinations: 120 pairs.
X6 (written before the run) same with erasing allowed at every tick (endless clean digits), plan tuned to the mixing: larger than without, still small for memory << N and T << 2^(N/2).
## Card 2 (before the programs)
Y1 stream with clean x and p NOT exactly uniform (any fixed bias): m cells joined by KICK gates, differences shown, give a probe known in both digits; share of both record digits right goes from chance 1/3 to 1 as m grows; uniform p: stays 1/3.
Y2 k starts in one store state after T ticks, plans that also erase and write back: mean number of pairs and triples below C(Q,k) k^(k-2) (T q^b/(Q-k))^(k-1).
## Card 3 (before the program)
Z1 harder noise than four.cpp (all six kinds of faces noisy at every contact time, 16 times per direction = 96 per sweep; damage between the two readings; faults in the joint decision; other orders/other cubes): life still grows with L=3,4,5 below some r, threshold about half of MAIN's in series A.
Z2 one lattice-wide clock fault (whole step done with a wrong direction / skipped) is harmless by itself; stream crossing the lattice (sign errors ~ r*c*L) ends the growth.
