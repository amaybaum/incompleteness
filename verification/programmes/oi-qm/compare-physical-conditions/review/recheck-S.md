# Targeted recheck

**Pass.** The checks manifest matched 5196ea7a36f2c7b21411deaf7e7c162e04010d868d1fde2f611cddf6016af70a and all three requested files matched their entries.

- **S.** The 4δ bound now explicitly concerns a 2×2 minor. At δ = 1/6 the centered matrix kills the all-ones direction and has eigenvalue 1/2 twice. The shared-row construction gives the contact second row (−1/6,1/12,1/12), within tolerance and proportional to the first. Both rank losses follow. The R6 qualification is accurate.
- **D.** Aligned poles contribute zero disagreement and zero transverse score. Equatorial products contribute disagreement 1/2, giving 3/10 overall. Fair signs of correlation ρ exist with weights (1+stρ)/4 for signs s,t because |ρ| ≤ 2/3. Their weighted score is W, including the zero-coefficient case. The mixture depends on the tested pair. The six conjugate products average to the Bell family at visibility 1/3 by cancellation of the local terms and reflection of Y.
- **Scale.** Fourfold entry scaling multiplies the determinant by 16. Thus (2−3·4δ)/16 = 1/8−3δ/4, positive for δ < 1/6. Lean accepted both Margin theorems with only propext, Classical.choice and Quot.sound. I inspected replay.py without running it. It checks the six-product boundary numerically. The general pairwise construction above is analytical.
