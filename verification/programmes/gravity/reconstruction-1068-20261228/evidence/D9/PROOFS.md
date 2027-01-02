# Proofs, direction 9 (one author, unreviewed)
State (x now, y before), whole numbers, V cells. M = S/3, S = sum over 6 neighbours (d = 3); in d = 1 (states equal along two axes) Mx = (x_l + x_r + 4x)/3. Symbol of M: s(k) = 2cos ω, |s| ≤ 2. Rule R1: x' = Mx − y + ε, ε ∈ {−1/3, 0, 1/3} (⌊(S+1)/3⌋ is rounding to nearest, odd). R2: ε = net outflow of bond residues δ ∈ {−1/3,0,1/3}. E = Σ(x² + y² − x My).

## 1. Identities
**P1.** E' − E = Σ ε(x' − y). *Proof.* E' − E = x'² − y² − x'Mx + yMx = (x' − y)(x' + y − Mx), summed (M symmetric). ∎
**P2 (local).** h = x² + y² − x(My): h' − h = ε(x' − y) − Σ_z J_{x→z}, J_{x→z} = (y_x x_z − x_x y_z)/3, antisymmetric. *Proof.* As P1; the rest is x My − y Mx. ∎ The error of the local balance is exactly ε(x' − y).
**P3.** E = Σ_k [(2−s)|u|² + ¼(2+s)|v|²] ≥ 0, u = (x+y)/2, v = x − y. Free wave of amplitude A: E/V = A² sin²ω.
**P4.** ‖Mx − 2y‖² ≤ 4E, since (sx − 2y)² = 4(x² + y² − sxy) − (4 − s²)x² per wave. For a free wave or independent waves its mean is 2E (per wave: 4 sin²ω·x² averages to 2E).

## 2. Worst case
**P5.** |√E(t) − √E(0)| ≤ t√V/3. *Proof.* √E is a seminorm, kept by the free step; the kick (ε,0) has √E = ‖ε‖ ≤ √V/3; triangle inequality. ∎ So |√E(t)/√E(0) − 1| ≤ t/(3A sin ω). R2: factor 2d.
With ω ≈ 2πc/λ, c = 1/√3, and t = n periods: ≤ nλ²/(2πA). *Guaranteed* good energy needs A ≫ nλ²/(2π).
**Local.** In a set B over t ticks the created amount is ≤ (1/3)Σ_tΣ_B|x' − y|; for a wave to leading order ≤ (2/3)Aω|B|t against A²ω²|B|: ratio 2t/(3Aω), the same exponents.
*Can it be reached?* Aligned residues (ε of the sign of x' − y everywhere) would; no start doing so was found.

## 3. Independent kicks
Assume residues uniform on the three values and uncorrelated with Mx − 2y and with each other at different places and ticks. As x' − y = Mx − 2y + ε, ⟨E' − E⟩ = V⟨ε²⟩: **e grows by s₂ = 2/27 per tick (R1), 2d·2/27 (R2)**. Each wave k gets s₂ (R1), s₂·Σ(2−2cos k_i) (R2). Random part of the sum over t ticks in V cells: variance ≈ 2e s₂ tV.
**Spread of x, d = 3, infinite net.** Wave with energy s₂t: ⟨|x_k|²⟩ = s₂t/(2 sin²ω). ∫1/(2sin²ω) = ½W, W = 1.51639 (Watson; 1/(1−a²) = ½[1/(1−a)+1/(1+a)], a = mean cos, both parts equal W). So variance = 0.758·s₂t = 0.0562t (R1).
**Finite box.** The waves k = 0 and chessboard have sin ω = 0, no restoring force: each has a random walk of its rate, variance s₂t³/(3V).
**Times** (c = 1/√3, ω² = 4π²/(3λ²)):
- heat equals wave energy: s₂t = A²ω² ⇒ t_h = 13.5·A²ω² = 178A²/λ²; in periods (λ√3 ticks) 103A²/λ³.
- only waves longer than λ: share k³/(6π²) = 4.19/λ³ ⇒ 42A²λ ticks, 25A² periods. R2: extra factor (3/5)k² ⇒ 1.8A²λ³ ticks, ≈ A²λ² periods.

## 4. Theorem: recurrence or unlimited heating
**On a finite box, whole numbers without wrap, R1 or R2: every orbit is either periodic up to adding a constant and a chessboard, or E → ∞ both as t → +∞ and as t → −∞.**
*Proof.* Adding c + c'χ to x and c − c'χ to y (c' a multiple of 3 for R2) maps orbits to orbits: M1 = 2, Mχ = −2χ, whole-number shifts pass through the rounding. (Where the chessboard isn't a zero wave, use constants only.) By P3, {E ≤ C} is bounded except along these shifts, so finite modulo them. The rule acts one-to-one on classes. A one-to-one orbit that visits a finite set infinitely often is periodic. ∎
*Consequence:* the only stationary probabilities (modulo shifts) are mixtures of cycles. There is no thermal state on whole numbers.
**Still states.** x = y with |Sx − 6x| ≤ 1 everywhere (R1), or all neighbour differences ≤ 1 in size (R2), never change. *Proof.* ε cancels the force; x' = 2x − x. ∎ For R2 every resting profile of slope ≤ 1 is stuck, up to height λ/4 in one dimension.
**Threshold.** The rate x − y is a whole number, the wave's rate is Aω. If Aω < 1/2 rounding to nearest gives rate 0 at most cells. *Argued; computed.*

## 5. A whole-number law with exact energy and interaction
Two kinds x, z on a chain; E = ½Σ(x_{i+1} − x_i)² + ½Σ(z_{i+1} − z_i)² + Σw(x_i,z_i), w ≥ 0 whole-valued, not a sum of functions of x and of z. Update even cells, then odd cells: x_i → x_{i−1} + x_{i+1} − x_i if this leaves w(x_i,z_i) unchanged, otherwise stay; then the same for z.
*Proof of the properties.* The quadratic part is symmetric under this reflection of x_i, so E is kept. The condition is symmetric between old and new value, so each move is its own inverse; cells of one half don't read each other. Without w this is the exact wave rule of speed one. With w, x feels z. ∎ In d = 3 the reflection is (1/3)Σneighbours − x_i: whole only if 3 divides the sum; "otherwise stay" keeps energy and one-to-one, but the wave then no longer follows the linear rule.
