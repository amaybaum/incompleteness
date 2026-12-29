# SHEET-1 (written before any program)
Cell = pair (x,p), each in Z_4: x = xc + 2 xf, p = pc + 2 pf ("coarse" and "fine" bit). Law = fixed polynomial
canonical shears at every site (kick x_y += f(x..) always paid by p_j -= f_j p_y), then streams shift by one site.
Fresh cell: x known, p uniform and unknown to everybody.
T1 every shear and the whole site map is one-to-one; for fixed coarse bits it acts on the fine bits as an affine map
   that preserves the pairing J mod 2. Refuted by one collision or one D with D^T J D != J.
T2 machine: record coarse bit of carrier 1, hold h, read x or p of carrier 2 according to the record, kick carrier 2, renew M.
   Expect no error for all states of one run and for thousands of runs with changing h. Refuted by one wrong answer.
T3 limit: for separate regions A,B: I_A + I_B <= 2 bits per carrier (fine pair), kept-and-copied transcript <= 1 bit.
   Expect equality reached often (tight), never exceeded. Refuted by one excess. Direct counting without linear algebra on a small case.
C1 fully known supply -> limit must break. C2 decision removed -> (c) must fail. C3 one-digit cells (Z_2) with a product
   gate -> I expect complete break by 3 gates (x*x = x, but kick 2x = 0). C4 partner / equal preparation -> break.
C5 ring where waste comes back -> machine errs, limit stays.
