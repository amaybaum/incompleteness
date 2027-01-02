# Sheet 1 (sealed before any run). Law: e^{ix'} = (z/|z|)^2 e^{-i x_before}, z = sum of neighbours' e^{ix}
Known on paper beforehand: E = sum over neighbour pairs of 1-cos(x(n)-x_before(m)) and P = the same with sin are both kept exactly; hence no friction expected.
Question 1: are E and P constant to rounding? Prediction: |change| < 1e-9 per cell. Control: mode 1 (a cell whose |z|^2 falls in a fixed 5 % set of values copies x_before) keeps E but NOT P.
Question 2: does the loss rate Gamma(k) go to 0 with k? Prediction: for the law Gamma ~ k^p with p between 2 and 4, p > 1.6 certain; for the control p < 0.7 (friction). FAIL of my theory if the law's p < 1.5.
Question 3: Gamma falls with T at least like T^2 (heuristic T^4 with logs, or T^2 k^(d+1)).
Method: Gibbs start at temperature T (heat bath), standing waves of phase amplitude A seeded in 3 (d=2) or 7 (d=3) directions, fit exp(-Gamma t) cos. Pilot: d=2 L=64, T=0.5, n=1,2,4 (wavelength 64,32,16); d=3 L=32, T=1.2, n=1,2.
Stop: pilot at most 15 s. Then sheet 2 with the numbers for the decisive runs.
