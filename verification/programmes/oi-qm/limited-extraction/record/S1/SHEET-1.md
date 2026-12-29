# SHEET-1 (S1), written before any program
Law under test ("wind law"): record cell X in Z_d^k; contact with dial s: c += X_s, then X_{-s} is exchanged with a token
of k-1 digits; tokens move one row up per step; all matter sits in row 0.
Program wind.py computes by complete recursion over ALL adaptive insider strategies up to L contacts the best chance to
name U (uniform) from the transcript, d=2.
Expected:
 T1 open wind, clean tokens, (n,k)=(1,2),(1,3),(2,2): best chance exactly d^n/d^(nk) = 1/2, 1/4, 1/4 for every L>=n.
 T2 open wind, unknown random tokens: the same numbers.
 T3 late use: after no early reading, any one dial string is answered with chance 1; after an early reading of s, another
    dial s' is answered with chance 1/2 only.
Controls that must FAIL to protect (if they protect, the program is wrong):
 K1 ring of length 1 (token stays at the contact = closed contact): chance 1 with enough contacts.
 K2 ring of length 3: chance 1 with enough contacts, not before step 4 (n=1,k=2).
 K3 second insider row downwind: chance 1.
 K4 two equal copies, k=2: chance 1.
Also: the contact map is checked to be a bijection for d=2,3, k=2,3 (all states); broken copy "X_{-s} overwritten by 0" must fail.
What refutes me: any T1/T2 value above d^n/d^(nk), or T3 not 1.
