# Sheet 2 (S3): finite one-to-one gas with many-valued channels, d=2, EVEN COUNT
Law G_sigma: cell = 4 channels a=+x,-x,+y,-y; channel state = (whole number n, hidden label l < g(n)), g(n)=round(1000 exp(-n^2/2 sigma^2)). Collision: one-to-one on cell states, keeps E=sum n and P exactly, Q=(n1+n2)-(n3+n4) -> -Q (E even) or -Q+-2 (E odd), with labels matched along the chain ordered by |Q| (greedy from outside; left-over labels stay). Then streaming. The uniform measure on the finite cell states is exactly invariant.
Question: how fast does an axis wave of E fade in the even count? Does the coefficient vanish as capacity grows, and is the exponent still 2?
Prediction (Green-Kubo with memory (-1)^t(1-eta)^t, eta=1/(4 sigma^2)): amplitude rate Gamma = nu k^2/2, nu = eta/(4(2-eta)) = about 1/(32 sigma^2). Within 35 % for sigma=1,2,4 (sigma=1: nu=0.0357, 2: 0.0081, 4: 0.00197). Exponent in k 2.0+-0.3 at sigma=1 between L=16,32,64. Speed within 1 % of cos w = (1+cos k)/2.
Method: even count tilted by exp(beta n cos kx), beta sigma=0.7; box L x 128; fit log amplitude until 1/e.
Controls that must fail: same alphabet, collision = fixed cyclic permutation of each class (E,P): prediction nu about 1/4, i.e. fades about 30 times faster at sigma=2.
Checks: collision applied twice = identity; E and P sums exact.
Success: coefficient falls at least 10 times from sigma=1 to 4. Failure: it does not. Stop: 60 s.
