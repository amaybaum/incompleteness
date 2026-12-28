# SHEET 1 (F1): can a plain many-valued cell fade weakly? plus capacity arithmetic
Question. Laws "collision inside a cell keeping E and P, then streaming" (S3's class). One-tick imperfection
eta = <|Q+Q.T|^2>/(2<|Q|^2>), minimised over ALL one-to-one tables T. Does the minimum fall when the number of values m grows,
if every value counts once (plain alphabet 0..m-1, OI's even count, no labels)?
Method. d=2: in each sector (E,P1,P2) the best table is opposite sorting of Q (rearrangement inequality): exact minimum.
Limit m->infinity: eta = 6<mu^2>, mu = min(|a-b|/2,|e|) (paper), Monte Carlo. d=3: lower bound 2|E[Q|E,P]|^2/|Q|^2, exact sums.
Prediction (paper bound through the fourth cumulant): limit between 0.12 and 0.4 in d=2; no fall towards 0.
Control that must differ: bell-shaped weights exp(-n^2/2s^2) (S3's labels): the d=3 and d=2 lower bound must fall steeply with s.
Second part: arithmetic on bits, cell size, light, gravitational waves. No prediction needed.
Success: exact minima for m up to 12 or so level off above 0.1. Failure: they fall like a power of m -> then my claim is wrong and is dropped.
Stop: 25 s in total, two box sizes don't apply (single-cell sums; instead several m, s).
