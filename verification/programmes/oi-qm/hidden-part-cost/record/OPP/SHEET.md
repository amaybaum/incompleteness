# Expectations (OPP, N12), before calculating
Link contact (q=2, by hand): x_yB += x_a x_b, kicks p_a += x_b p_yB, p_b += x_a p_yB; pair start x_yA = x_yB = m unknown, p_yA + p_yB known (made by an ordinary copy).
1. All 256 tables of definite answers: local ones have S = 2 or -2, so chance(non-local) >= (S-2)/2. One-way model reaches it.
2. Known digits k bits per run: information sent per direction <= k. One mask bit guessed with chance g: signal 2g-1.
3. Link world, normal use: S=4, no signal; without link S=2.
4. Signals (B learns a) with chance 1 if B asks the same pair twice, or shows his digit first; chance 1/2 if he shows p_yB first and uses a setting cell whose p he knows; the last one dies if settings are covered by a fresh cell, the first two don't.
5. Record's digit used as setting, two uses of a link, wings cooperate: opens record with chance 1. Settings covered: 0. Link absent: 0. If the link only acts with hidden chance w: smaller chance, not 0.
6. If one end can give both answers with errors e0,e1 while no signal: e0+e1 >= (S-2)/4.
Addition: one link act is enough if R is copied to b before parting (seen in run 1). Expect with link acting with hidden chance w=2/5 (independent, unknown): certain opening w/2 = 1/5, best guess (1+w)/2 = 7/10. Random check of "information sent <= information known": no exception.
