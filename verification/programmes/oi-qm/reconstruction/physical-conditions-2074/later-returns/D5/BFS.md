# Routes, expectations (before computing)
R1 Contrast never increases, so contrast at T alone matters; half a turn later the linear part is minus itself times a damping factor. Expect damping per half turn <= ln(1/(1-e))/m, body within about 2e/m of a disc.
R2 Failure world for short T: rates r and 2r, a reading that peaks at T. Expect it passes with e=0 when T=s.
R3 Contact: sum of four exclusive product readings is 1, so each pulled-back reading is almost a pure state. Expect loss <= const*e.
R4 Chain with C4. Expect CHSH about 2.4-2.5 for percent errors.
Correction 21:02: first failure world (check.py part 1) is NO counterexample: its fixed point has x=-1 for ever, so "x and x_s both certain" is possible there. Replaced by the symmetric world in check2.py.
