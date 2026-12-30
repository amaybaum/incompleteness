# ORIGIN: expectations before calculating
E1 Dimension and bracket rank of the known quantities K are preserved. A patch P of fully known cells: rank 2|P| for ever. Fresh record: the rest keeps rank >= 2|P|-4, so for |P|>=3 the surroundings are never half-known as a whole.
E2 Ball radius R in a uniform sea: at time T cells at distance <= R-T both digits, distance R-T+1 only "before", further none. So at T=R all six neighbours of the centre are exactly half-known: window of ONE step; only "before", never only "now" (unless a coefficient vanishes mod q).
E3 Centre record at T=R: x can become a fact, p not. T<=R-2: pair is a fact at step 2. T=R-1: x yes, p yes, pair unknown to me (line: yes).
E4 The two families are exchanged by a shift of one site; asymmetry only from the start.
