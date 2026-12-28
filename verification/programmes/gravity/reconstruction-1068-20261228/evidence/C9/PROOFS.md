# Proofs, second check 9 (unreviewed)
Notation of `D14/PROOFS.md`. White start of depth T: base-3 digits a (of x(0)) and b (of x(−1)) below T independent and even, on top of any fixed contents.

**Lemma A.** D ≥ 1, D+1 ≤ t ≤ T−D. Let ψ = exp(2πi 3^{−e}(⟨c,x(t)⟩ + ⟨c′,x(t−1)⟩)), e ≤ D, c, c′ finite, whole, not both 0 mod 3. Then E[ψ | b, x_i(0) for one cell i] = 0. For d ≥ 2 the same for two given cells. Also E[ψ | all ε(s), s < t−D] = 0. Hence (x(t), x(t−1)) mod 3^D is even and independent on every finite window, given these data.
*Proof.* Induction on e, slightly more generally with a factor h that depends only on digits a_m, m ≤ t−1.
(1) c ≠ 0 mod 3: digit a_{t+e−1} enters only through c·S^t, a non-zero polynomial mod 3. With t ≥ 1 it has at least 2 terms (3 for d ≥ 2, Newton polytope), so it reaches a cell that isn't given: mean 0.
(2) c = 3c₁: insert 3x(t) = Sx(t−1) + 3ε(t−1) − 3x(t−2). The factor with 3ε(t−1) depends on Sx(t−1) mod 3: an h. The coefficient of x(t−1) becomes c₂ = c′ + Sc₁. If c₂ ≠ 0 mod 3, digit a_{t+e−2} enters only through c₂S^{t−1} (e ≥ 2; for e = 1 there is no h and c = 0): mean 0 as in (1). If c₂ = 3c₃, then c₁ ≠ 0 mod 3, because c′ = −Sc₁ mod 3 isn't 0. ψ is now h times a character of order e−1 in (x(t−1), x(t−2)) with coefficients (c₃, −c₁). Expanding h in characters of Sx(t−1) mod 3 changes c₃ only. So the pair stays non-zero mod 3, and the induction applies at t−1. At most D−1 such steps occur, so the last time is ≥ 2.
Digits used have index ≥ t−D+1. Residues ε(s), s < t−D, don't contain them. ∎

**Theorem B (corrections content × residue function).** d ≥ 2. Let g_n be a finite sum of terms (monomial of degree ≤ 2 in window values) × p(window values mod 3^D). Split off the averages of the p; they give an ordinary quadratic quantity. For the rest (all averages 0), from a white start and for 3D+1 ≤ t ≤ T−3D:
E g_n(t) = constant + a fixed linear expression in the mean contents at n (the given wave, moved by the unrounded rule).
*Proof.* Every value x_j(t) is a finite combination of x_i(0), x_i(−1), old residues (s < t−D) and recent ones. Two factors without recent residues: mean over p is 0 by Lemma A. One such factor and one recent residue: (mean of the factor) × (fixed number), since p and the recent residues together are a function of the state at t−D modulo a power of 3, to which Lemma A applies (hence the narrower range of t). Two recent residues: a fixed number, by stationarity of the even measure. ∎

**Consequence.** If the given wave has spatial mean 0, the mean gain per cell between two such ticks t₁ < t₂ is **exactly (2/27)·w̄·(t₂−t₁)**, w̄ from the averaged quadratic part. No term 2C. Averaging over residues keeps E′ ≥ 0 and the scaling argument, so both lower bounds hold for this class.

**Not covered:** residues for moduli other than powers of 3; other growing functions; window depth D of order T.

**Scatter: an example that the one-tick bound does fail.** Ē = (E + E∘F + … + E∘F^{D−1})/D has a finite window (W + 2(D−1)), equals E up to bounded × linear content, and Ē∘F − Ē = (E∘F^D − E)/D. Its one-tick mean square is about 1/D of that of E. Over n ≫ D ticks nothing is gained: a correction whose variance per cell stays bounded can't change the growth of the accumulated scatter.
