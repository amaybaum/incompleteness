# Second check 9
New proofs: `PROOFS.md` (unreviewed).

## 1. K1's points
**Corrections "content × residue function": K1 is right, and "argued" becomes a proof.** *New theorem, d ≥ 2:* let the correction be a sum of terms (window values, degree ≤ 2) × (function of the values mod 3^D). From a white start, and after about 3D ticks, the mean gain per cell and tick is still exactly (2/27)·w̄; w̄ now belongs to the quadratic part averaged over residues. So both lower bounds extend. *Conditions:* noise depth well above 6D; given wave of spatial mean 0. *Gap left:* other moduli, other growing functions.
*Test:* once settled, two examples stayed at 0 within 1.8 scatters over 200 ticks, while ⟨x²⟩ rose from 7 to 73.

**"The scatter bound doesn't extend": right.** Example: the average of E over the next eight ticks is itself a finite-window quantity. Its one-tick mean square is 0.15 of E's. Over 100 ticks the ratio is 0.99. *Changed statement:* corrections can postpone scatter, not remove it.

**"2/27 proved for T ticks from noise of width 3^T": right**, and it can be sharpened. Only x(0) needs the noise; x(−1) may be anything. Long heating isn't proved. "Roughly 8 ticks" at q = 2¹⁶ is typical. *Guaranteed* are 6 (centred noise, x(−1) = 0, no wave).

**"14,000·C ticks": right in general.** Bounded functions of base-3 residues cause no such delay: their mean is constant.

**"512 times more slowly": right** for Fejér weights over 8 cells (window W = 9). My "unheated excludes positive" is true but misleading. **Universality is the obstacle, not positivity.**

**"All candidates" too strong; uneven warmth allowed; gap theorem no loss rate for long waves: all right.** The mean source of E° vanishes at each cell, for any contents on top of white noise.

## 2. `GravityWhiteResidues.lean`: FAITHFUL
No hidden hypothesis, not vacuous. Not recompiled.
> For d ≥ 1, any finite set C of cells, any T, any given x(−1) and X: if x(0) = X + f, with f running through all values 0 … 3^T−1 on a large enough finite set of cells, then every pattern of the residues Sx(t) mod 3 on C for t = 0,…,T−1 occurs equally often.

*Warnings:* whole numbers, infinite net. The heating rate, and that residues and contents are uncorrelated, are paper only.

## 3. Corrected Answer
How fast energy heats on average depends on the energy chosen; the accumulated scatter belongs to the rule. Rounding residues are exactly independent for T ticks if the start contains even, independent noise of width 3^T (Lean). For quantities that are quadratic, plus bounded or residue-dependent corrections, the mean gain per active cell and tick is then 2/27 times the average weight given to all waves (paper). Counting every wave within a fraction δ costs at least (1−δ)·2/27. A positive energy must heat, but only at (2/27)/(W−1)³, which is negligible for wide windows. A signed, smoothed energy without self-terms has no mean gain. It isn't conserved: it performs a random walk. In simulations of warm space it kept its value within about 1–2% while the ordinary energy grew up to 25-fold. In cold space it can fail completely. Weak noise over long times is simulated, not proved. No energy in this class can both count all waves and stay unheated.

**Sentence for the report:** *For free long waves in three dimensions, in surroundings warm everywhere and before values wrap, OI's rounded rule offers a smoothed long-wave energy without mean drift and with relative scatter of about (0.14/A)√n per wavelength cube after n periods; it ignores heat and short waves, so it can't be a universal source.*
