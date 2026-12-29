# Sheet BUILD N9 (written before any program)
Question on paper: Toom-corrected timetable (facts) drives a hierarchical automaton. Wrong instructions come in clusters, not "p-bounded".
Test memory: rows of Tsirelson's one-line repetition automaton (2412.19803 sec. 2.1; same rectangle proof as the torus rule), L=9 and 27, 27 rows; registers (x,t) per site, majority of self/north/east with offsets. SMALL SIZES. It is not the torus code (their gadget pictures are missing in the text file).
Expect:
E1 ALL CASES (start clean, one wrong word anywhere): wrong for one tick only at one site.
E2 wrong set never leaves its bounding triangle and is gone after <= size+1 ticks (random blobs). Control: with plain majority of self/W/E (no Toom) a blob survives.
E3 a wrong row of s sites plus one fault per tick at its end keeps s wrong sites for ever: s+T faults, s*T wrong places. So no p' with P(A wrong)<=p'^|A|.
E4 a wrong strip that winds around the plane survives for ever without any noise (start matters).
E5 memory: registers with faults (rate es) fail at a rate at most ~5 times that of INDEPENDENT wrong instructions of the same density, and both fall from L=9 to L=27 at small rates.
E6 control: registers without correction -> memory lost quickly (rate per period near 1/2).
E7 control: rates far above threshold -> L=27 no better than L=9.
E8 a site that misses single ticks at random (rate et) is just another fault: like E5.
If E5 fails (clusters destroy the gain with L), the lemma on paper is suspect and I say so.
Added before the second program (one damaged block of the structure layer): a block of 3^j sites for 6^j ticks at a random place, all its instructions random and its data random or all set to 1; no other noise.
E9 it is wiped out without loss when n >= j+2 (L=3^n). Control: j=n must lose the record often.
