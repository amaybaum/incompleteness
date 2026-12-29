# LEAN, N11: expectations (written before any run)
World: KICK's cells (x,p), gate/turn/shift and token shows of KickBase, unchanged, plus ONE extra kind of contact.
Sign: three-cell contact S = x_a x_b x_c, x stay, p_i -= product of the other two (cells distinct).
E1. For every prime q one fixed plan (no choice needed) gives the facts x^q = x and p, for every start. Idea: compute x^q in a helper with chain products and undo the chain; the kick on p is q*x^(q-1)*(unknown) = 0. Helpers q+1, shows 2. For q = 2 it is the known attack.
E2. q=2, S = f(controls) x_a x_b: opened for EVERY number r of controls and EVERY f that isn't constant (not only "all equal"): other controls are known helpers set to a place where one flip changes f. Helpers r+1, shows 3: cost of opening grows only by known helpers.
E3. Control: without the extra contact no plan does it (from kick_after_history, already in the kernel, adaptive plans included).
Would count against: a start where the shown digits don't fix the record; the need for a wholly known helper.
