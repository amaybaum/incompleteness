# SHEET-6: last runs
M3: B=1 L=128, 4 seeds more (11-14), to delta>1/2 (cap 60 periods). S2: noise spectrum again, long thin box 24x24x1024, 4000 ticks, warm (rounded, link).
S3: cold noise spectrum, planar, box 8x8x1024, wave mz=8 (length 128), B=4 and B=64, 2000 ticks (total divided by nx*ny=64 is the planar profile's own power).
 Prediction: cold noise not flat at first: concentrated on the wave and its multiples; the planar coherence multiplies it by L^2.
V: check of the 3D program against a separate numpy version (warm 8^3, q=32 with wrap, and q=10000; link rule), and against cold.c at the same phase. Failure voids everything.
