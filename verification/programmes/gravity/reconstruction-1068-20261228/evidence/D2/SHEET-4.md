# Sheet D2-4: the rounded rule under even counting
Cell: two whole numbers (x now, y before) mod q=2^16. Rule x' = floor((S+1)/3) - y mod q, S = sum of 6 neighbours, d=3. Start: every state equally likely (this is stationary because the rule is one-to-one). Readout: centred value (x - q/2)/sd. No energy used. Observer reads averages of the readout.
Paper statement: the matrix L(k) of one-tick correlations must be a contraction; the wave rule's matrix [[Shat(k)/3,-1],[1,0]] is not one, so the average can't follow the wave rule.
Compute: coefficient of x' on y (wave rule: -1) and on one neighbour (1/3); share of variance not linear. Also check one-tick factor (1+i g n)^-3 of W5 by sampling, g=0.3.
