# DEPTH SHEET 4 - LAW R1: the node rule with ONE exception: a lone +-1 in a cell turns back (a_c -> a_(-c)). All other odd cells pass.
Found by S1 (E=6, period 19, shift one cell). Exactly kept: A total, sum a_c^2. Reversible.
T1 all movers of R1: complete E<=7 in the 3x3 box, both alignments, 60 ticks. Python re-run of each kind.
T2 sound in R1: independent integers, variance V=0.25,1,4,16 and the sector of multiples of 3 (exactly the node rule there); wave length 32 (axis) and 30 (diagonal), box 128;
   PASS = |c-0.707|<5 % both ways, at least two visible oscillations (damping*period<1.5). PREDICTION: pass for V>=4 and in the 3-sector; V=0.25 fails.
T3 bound test: remove / turn / shift one unit of the mover: share that still moves together after 200 ticks. PREDICTION <10 %.
T4 contacts: mover against (i) standing lone unit, (ii) standing square of four, (iii) carrier +-3 (energy 9, free, speed 1), (iv) an equal mover head-on; all lines and phases reachable within the box.
   Record: survives in own kind (any direction), other pieces, energy changes. PREDICTION: survival 30-60 % on (i),(iv), <40 % on (iii).
T5 same surroundings: mover in a dilute gas of +-3 carriers (density rho per cell and direction); lifetime against the sound period of the gas at wavelength of 6 mean free paths.
   PREDICTION: the mover dies in about one contact, long before one oscillation. Decision: "sound and matter together" only if median life > one period.
## Addition after T1 (before T2-T5): T1 also found the E=7 mover (2,1,1,1), period 3, shift 1. By hand it works for every d>=2 as (d,1,...,1), E=d^2+2d-1. All later tests use THIS mover.
T1b: program check d=2..5. T2 also in d=3 (box 48). PREDICTION: exact in every d; sound 1/sqrt3.
