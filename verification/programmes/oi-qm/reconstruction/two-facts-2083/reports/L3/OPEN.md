# L3 notes
No error found in Step I. There is a shorter proof than BRIEF (a)-(f): no quotient world, no Pauli words, no `gen_all`, no transitivity on pure states.
N = scalar product kept by all linear symmetries of the pair body. Half turns of the two cells and ONE record contact give, on products,
  N(x*y, x'*y') = (l0-l) u(x)u(x')u(y)u(y') + l k(x,x') k(y,y'),  k(x,x') = u(x)u(x') + <vec x, vec x'>, and hidden is perpendicular to T.
So N(a*b, y) = (l0-l) u(y) + 4 l P(yes,yes | y) >= l0-l on states. For X = h(a*b): visible parts x1, x2, matrix M; hidden eta.
Singular frames n_i, m_j with M m_j = t_j n_j. Take Y = (half turn n_i on cell 1)(half turn m_j on cell 2) s X with (i,j) = (1,2),(2,3),(3,1); hidden part of Y is -eta.
Adding the three inequalities N(X,Y) >= l0-l: l(3-S) - 3|eta|^2 >= 0, S = |x1|^2+|x2|^2+|M|^2; and N(X,X)=N(a*b,a*b): l(3-S) = |eta|^2. So eta = 0.
Only existence of records (blank start), Unlinked, m = 3, Labels are used.
DONE (07:45 UTC): nothing open in package C. `Pair.contact_hidden`, `Count.doing_hidden`, `sep_of_rules`, `notes_of_rules` compile without `sorry`; axioms: propext, Classical.choice, Quot.sound.
`Pair.contact_hidden` needs no coherence and no recording property of the law: any linear one-to-one map of the pair that keeps the body of states.
`sep_of_rules` uses the records only as `Record X a` (blank start). Half turns of the second cell come from the relabelling `sumComm` in `Labels`; Step II uses `rel_val`.
