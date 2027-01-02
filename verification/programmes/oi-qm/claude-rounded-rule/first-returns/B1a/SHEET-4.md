# SHEET-4: more seeds, finite alphabet, defects, blocks
M: warm main more seeds: B=1 L=64 (12), L=128 (4); B=2 L=32 (24), 64 (5), 128 (3 seeds, 6 periods only). Reading as in SHEET-2.
Q: finite alphabet warm w=1, B=2, q=32,64,128,256, L=16 (12 seeds),32 (6),64 (3),128 (1, q<=128): time when a cell is within 2 of an end (checked every 4 ticks), N,
 continuing after the ends are reached (mode life). Prediction: ends time ~ q^2 ticks (weakly shorter for large L), independent of L otherwise;
 N follows min(100, c q^2/L): s near -1 for small q. Control: q=10000 runs of M.
D: cold wave with one cell changed by +1 (3D), q=10000: B=16 L=16,32; B=64 L=32; 4 phases each, with and without. Check: without defect N equals planar program cold.c law 10 B^2/L^2.
 Prediction: with the defect the state stops being planar, later noise becomes three-dimensional; N longer or equal, but not where N<1 period.
K: block energies L=64, B=4, warm; L=32: relative fluctuation falls like b^-1.5, drift does not fall with b (heating is a mean effect).
