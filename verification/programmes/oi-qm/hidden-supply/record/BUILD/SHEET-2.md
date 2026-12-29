# SHEET-2 (before the programs): five-cell block in an endless stream of cool cells
One stream cell per tick is the probe: it collects one check S_k (x noisy with chance d), flies away; its fact goes into a register of fixed size (exchange, old fact out). m rounds of 4 checks = one cycle, majority per check; repair only if two cycles in a row show the same non-zero result.
Expected: V1 real digits and error bookkeeping agree exactly. V2 lifetime ~ 1/e^2 at small e if m is large enough for d, better than a bare cell (1/e) below some e. V3 with a fixed m the noise d alone kills: life ~ 1/(majority error)^2.
Controls: d=1: no better than without repair. One cycle without agreement: life ~ 1/e only. Order used per tick 1-h(d); m needed ~ 1/(1-d)^2 near full disorder.
