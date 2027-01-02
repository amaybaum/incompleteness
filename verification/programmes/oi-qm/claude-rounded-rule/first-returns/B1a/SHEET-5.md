# SHEET-5: rest of the main runs, packet, uniform velocity, sparse noise
M2: B=1 L=128 (4 seeds more), B=2 L=64 (5), B=2 L=128 (3, 6 periods only), B=3 L=16 (12), L=32 (6). As SHEET-2.
P: packets w=1, B=2, q=10000. (a) slab packet lambda 32, sigma 40 along z, box 64x64x512, 4000 ticks (~24 own lengths);
 (b) localized in all directions lambda 16, sigma 24, box 128^3, 1500 ticks. Same packet carried by the linear rule beside it.
 c = energy inner product with the linearly carried packet, relative to start. Prediction: c stays within sd sqrt(0.037 T/E_ideal) of 1
 (about 0.1 at the end of (a)); heat per cell is hundreds of times the packet's energy density; (b) spreads as much as in the linear rule. Control: linear E constant, exact return.
U: uniform velocity (mean of u(t)-u(t-1), the k=0 momentum) over one crossing time L sqrt3, B=0, w=1: prediction rms change 0.358/L per cell (falls with L);
 link rule: exactly 0. L=16 (24 seeds),32 (12),64 (6),128 (3).
S: nearly cold: cold wave B=2, L=32 and 64, plus +-1 on a fraction 1/200 or 1/20 of cells, 4 seeds. Prediction: between cold (N<0.2) and warm (N~110); guess N>1 only for 1/20.
