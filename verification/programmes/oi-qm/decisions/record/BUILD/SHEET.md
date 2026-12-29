# Sheet BUILD N11 (before any program)
Contact A_f: controls (c_i,k_i), i=1..r; targets (x1,p1),(x2,p2): x2 += f(c) x1; p1 -= f(c) p2; k_i -= (d_i f)(c) x1 p2; c, x1, p2 unchanged. f = agreement, majority, or any other function.
E1 reversible, all states (q=2, r=1..5).
E2 attack: record as one control, the other r-1 controls set to a pivotal setting (ordinary helpers, x known). Scratch s=x1: s+=b, A_f, s-=b. Result x2 += b and record UNCHANGED, for agreement and majority, all states, r=2..5. So cost r+2 cells, 3 contacts per digit, independent of r in steps.
E3 control: plain copy x2+=b changes p of the record in half the states; attack with a NON-pivotal setting shows nothing.
E4 q=3 agreement, r=2,3: same with 2 A-contacts per product, 3 products.
E5 variant with w witnesses (each copies every control and is kicked back): all witnesses given back -> attack works; one kept away -> p of record can't be guessed better than 1/2. Control w=0: works.
E6 majority, attacker holds t<r/2 positions, the others honest and equal: no steering, no kick on his cells.
E7 any non-constant f (all 2^(2^3) functions of 3 controls): a pivotal setting exists on every path between two settings with different outcome; attack works for all 254.
