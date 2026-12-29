# SHEET-2 (B1b)
Seen so far: warm B=1 and B=2 (q=4096) L=16,32,64; cold lines; controls. Two things found:
(i) the uniform mode and the (-1)^(x+y+z) mode have no restoring force and drift as t^1.5, so small boxes reach the ends of q=4096 in some B=2 runs;
(ii) cold lives are far below one period, so sampling every period/32 is too coarse.
## Runs
W1' B=2 repeated with q=10000 (16-bit limit): L=16,32 (24 seeds from 200), L=64 (8 seeds). The q=4096 runs with a wrap are marked; the q=10000 series is the one used.
W1'' B=1, L=128, q=4096: 5 seeds from 100 (exact return). W2 L=32, q=10000: B=1.5, 3 (16 seeds).
C1' cold lines again, every tick, B=1,2,4,8 L=16..1024, 16 phases; and L=64, B=16..1024 (resolution).
Q  alphabet ends: warm, B=4 (life ~400 periods if q were infinite), L=32: q=32,64,...,1024; L=64: q=64,..,512; 4 seeds. First tick with a cell at 95% of q/2; tick when 4%
   of the cells are there (5% = uniform); |a|/a0 there; N.
A  side check, boxes L x W x W, L=32, B=2, W=16,32,64,128 (12,12,8,4 seeds): delta after 8 periods.
D  block energies: dumps at 0,1,2 periods, L=128, B=2.
S  as in SHEET-1 (L=256: 500 ticks). P packet 192x96x96, lambda 16, sigma 16, B=2 and 8, warm; B=2, 8 cold; 800 ticks, linear packet beside it.
## Predictions
B=2: N ~ 25*4.4 = 110, s=0. L=128 B=1: N~25. Cold: N falls with L about like (B/L)^2 until under a tick-limited floor; at fixed L N ~B^2.
Q: heat alone rms 0.237 sqrt(t) -> 4.5 rms=q/2 at t = 0.22 q^2; drift of the uniform mode alone t ~ L (3.2 q)^(2/3); the smaller wins. Wave is lost within a few periods of 4% there.
A: rms delta(8) ~ 1/W. D: relative scatter of block heat ~ b^-1.5, mean relative drift the same for every b. 
P: delta^2 = (2/27) t/E_packet: B=2 d(800)=0.11; B=8 0.03 on top of starting noise: crosses >15 own lengths. Cold packet: dies much sooner than warm? guess no: it is not planar.
Reading as in SHEET-1.
Addendum before S, W2, W1'(L=64), W1'' (budget): S: L=256 300 ticks, L=64 1024 ticks; W2 10 seeds each; W1' L=64 5 seeds; W1'' as many seeds as fit.
Surprise to follow up: B=4, L=32, seed 300 lost its wave after 37.7 periods for q=256, 512 and 1024 alike, before any cell came near the ends; white noise gives about 1e-5 for that.
