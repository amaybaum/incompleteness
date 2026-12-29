# Expectations, card ORIGIN, before any program (16:58 UTC)
Model: cell = q^2 states (x,p); G = group of two-cell laws, contains local moves L on each cell; SHOW: x becomes a fact, p is replaced by an unknown digit (by hand). One unknown cell, one helper with x known, p not.
O1 q=2, L = all 6 local maps (S3): groups between L x L and GL4(2): L^2, L^2.swap, Sp4(2)=720, two one-way groups 576, GL4(2)=20160 (perhaps one-way with swap not possible). Limit (never both digits) holds exactly for groups without contact and Sp4(2).
O2 L = C3 only: more groups, but every limit-keeping group WITH contact preserves the pairing.
O3 L = turn only (x<->p): there may be limit-keeping groups with contact that don't preserve the pairing. Open; 50:50.
O4 L = shear or nothing: pairing not needed (idle p).
O5 q=3, 5 samples: random g with SL2^2 gives one-way maps, except g in GSp(w1 + c w2) or monomial. Controls built in all three types must be recognised.
O6 cells of 3 states, all 6 local maps, all g in S9: no limit once there is contact. Cells of 4 states, all 24 local maps, samples of g in S16: A16 or S16 unless g is affine-symplectic, monomial or one-way.
O7 c = -1 between all pairs of three cells breaks (q=3); c = 1 keeps.
O8 second-order motion preserves sum of pairings iff the influence matrix is symmetric.
17:00 After first runs: O1 right (one-way groups break when either cell is the unknown one). O2 right. O3: turn alone already forces the pairing (all 116 one-gate groups). O4: with shear only, 7 groups with contact, all 3 questions, limit, other than the standard pairing. New expectation O9: these 7 keep the shifted pairing with B(x1,x2)=1 (B(p,.)=x fixed by the show), i.e. again a pairing.
O10 groups for one question only: many keep neither form (idle p).
Before perm2.py (16:59; the time "17:00" above is a slip, it was 16:57):
O11 q=2, pairing group on 3 cells plus the kicked product gate (x3+=x1x2, p1+=x2p3, p2+=x1p3): A64. q=3, SL2 shifts on 2 cells plus kicked square gate (x2+=x1^2, p1-=2x1p2): A81. Local p+=x^2 (q=3) with pairing gate: A81. Controls (without the extra gate): 64*1451520 and 81*51840.
O12 4 states, local maps only shifts and turn (8 maps), nonlinear g: groups between exist; whether one keeps a limit with contact and isn't a pairing: open.
perm2.py hit its limit (group orders on 81 points too slow). Split: jord.py (primitive group + a word with a prime cycle, n/2 < p < n-2, gives A_n by Jordan; control: pairing group must show none) and small.py (part O12).
