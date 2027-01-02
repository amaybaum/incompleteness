# Sheet 4: the many-valued gas in d=3
Law: 6 channels, A_i = n_{+i}+n_{-i}, P_i = n_{+i}-n_{-i}. Collision: A_i -> 2c_i - A_i, P_i kept, with c = E/3(1,1,1) if 3 | E, else nearest whole centre c=((E-s)/3)(1,1,1)+s e_j, s=+-1, j = hidden register of the cell (never changes, uniform). Accepted if label < min(G,G'), otherwise nothing happens. One-to-one (own inverse), keeps E,P. Even count. K=200.
Question: same behaviour as in d=2? Prediction: eta (memory loss of A_1-E/3) falls about like 1/sigma (rejections dominate; simple collision), nu=(1/3)eta/(2-eta) within 35 %, Gamma=nu k^2/2; exponent 2+-0.3 between wavelength 16 and 32 at sigma=1; speed within 1 % of cos w=(2+cos k)/3.
Control that must fail: collision switched off (mode 2): no wave of the predicted law, i.e. amplitude below 1/e within 60 ticks.
Success: coefficient falls at least 2-fold from sigma=1 to 4. Stop: 45 s.
