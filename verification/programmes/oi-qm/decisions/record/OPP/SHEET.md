# Expectations before calculating (OPP, N11)
Contact T: H = A(x_c1..x_cr) x_a x_b; p_a+=A x_b, p_b+=A x_a, p_ci += (dA/dx_ci) x_a x_b. AND: A=1 iff all controls =1. EQ: A=1 iff all equal. q=3: A=1 iff all controls = 0, polynomial derivative.
1. q=2, plan: T, copy a->b, T, uncopy, with R=a, one control c turned (p known, x unknown), other controls x=1. Expect: x_R appears in p_c, p_R untouched; opens with chance 1 with 2 contacts for r=1,2,3 (AND) and r=2,3 (EQ). EQ r=1 is linear: must fail. Without T: must fail. With all controls x known: must fail.
2. q=3, one contact, R as control: opens with chance 1/3, announced. Without T fails.
3. One control out of reach with digit 1, others mine: opens. All controls out of reach: fails (limit holds).
4. Every control first copied on a fresh cell E out of reach: fails, also in random plans (control: random plans with bare T open). Same E used twice: opens. E reachable afterwards: opens.
5. Machine cells never turned, logic x_c += x_a x_b with kicks: opens for q=2 (free copy, then undo).
Addition 1 (before rnd.py): random plans on record + 4 half-known cells, all x read at the end, r=2 controls. Expect: bare T opens some plans; both controls covered: best guess never above 1/2; only one of two covered: opens some; no T: never above 1/2.
Addition 2 (before belt.py): belt of M totally unknown cover cells, one per tick, coming round again. Expect: opens at exactly 2M ticks (q=2), not at other tick counts <2M; so covers need not be clean, only new. AND as a readable fact with a covered contact: works. q=3: two failed-or-not tries on helpers then one record: a helper known in both digits opens a record with plain contacts.
