SHEET-1 (C13). World LINK6: d = 3, six whole numbers a_i per cell (one per link end). Tick: cell map, then the number on link i becomes the neighbour's number on the same link.
Unrounded cell map R: b_i = v - a_i, v = (sum a)/3.
Whole-number map PAIR (one-to-one, an involution, fixed on paper before the run): sum a = 3m + r, r in {-1,0,1}. r = 0: b = R a. r = 1: two vectors a, b with equal sum and equal length are linked by d = a + b - m(1..1), sum d = 2; |b - Ra| = |d - 1/3|. All d are put in one fixed order (|d|^2, then a fixed shuffled order). Pairs are formed greedily in that order; a may pair with itself. r = -1: PAIR(a) = -PAIR(-a). Keeps sum a and sum a^2 exactly. d-list cut at |d|^2 <= 14; beyond: a stays (counted).
Start: right-moving plane wave of the unrounded law, box 32x8x8, k = 2pi/32 along x, plus Gauss noise 0.5 per number, rounded. Strength |a| (rms per cell) = 5, 10, 20.
Measured: N = |a|^2 per cell; e2 = mean |b - Ra|^2; C(t) = overlap of the wave mode with the free wave, coherent share C^2.
Predictions: sum a^2 exact. C^2 falls as exp(-g t) with g = e2/N, so g N = e2 (within 30 %), e2 of order 1 and nearly independent of N, lifetime ~ N. Speed as unrounded within 2 %. Energy lost by the wave ends up to 2/3 in the four standing modes.
Controls: unrounded map: C = 1. Plain rounding b = m - a: sum a^2 drifts.
Shown wrong: g N growing or falling by more than a factor 2 from |a| = 5 to 20.
