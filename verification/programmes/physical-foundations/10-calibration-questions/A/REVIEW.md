**Verdict: stands with corrections.** b₀ = 2π/κ is not exact in general. It is exact for one chiral half on linear flow. The returns agree on the main formula, and it matches CONTROL.md.

## Required corrections

1. **Return 1, (b)4, too strong.** "No power of ε" holds only for the chiral half. My full-field quartic runs on tanh flow (κ = 1, D = 0.3) give a shift/ε⁴ of −0.00447, −0.00465 and −0.00474 at ε = 0.05, 0.035 and 0.025.
   Replace with: *"For one chiral half the deviation is positive and exponentially small. For the full field (quartic dispersion, computed) a negative shift of order ε⁴ remains."*

2. **Return 2, (b)3, wrong factor.** With u = ∂φ, the substitution misses 1/|v₊|. Without this factor, my sine calculation is wrong by a factor of about |v₊| = 0.7. With it, the full field agrees with the chiral half.
   Replace with: *"C² becomes ∫u·∫(−v)u/|v₊|."*
   Return 2's reported numbers agree with mine, so only the text needs correcting.

3. **Both returns, full field on de Sitter.** The formula (1−ρ)/(1+ρ) concerns the asymptotic R of TASK.md. *GR* line 88 concerns a detector, and its slope factor (1−r)/(1+r) is linear in the mixing amplitude. For free low-k modes I derive Re[(α−β)/(α+β)]. An edge start with |β| ≈ κε/8 could therefore shift a detector's slope at first order in κε. This is argued, not computed for the lattice.
   In Return 1 §5, replace the third "may say" with: *"On exact de Sitter, the full-field departure of the asymptotic ratio R is of order (κε)² or smaller for the two starts treated. This does not bound the slope seen by a central detector, which is open."*
   Return 2 names this gap but should state the possible linear order.

4. **Return 2 §5, comparison with 1/9.** Line 672 takes 1/9 from the 3D axis coefficient, q = −1/36. The question's dispersion has q = −1/24, which gives 1/6.
   Replace "three times that" with: *"twice the 1/6 that line 670's formula gives for this dispersion."*
   In both returns, call line 672 an estimate (line 90: "estimates"), not a proven bound.

5. **Return 2, (c), too strong.** Line 674 (iii) says only "cutoff dynamics is adiabatic relative to κ". It names no starting state, and both starts are compatible with it at small κε.
   Replace "Condition (iii) also chooses between…" with: *"Neither (ii) nor (iii), as worded, chooses between…; a precise starting state is an extra premise."*

6. **Return 1, too weak.** It says the full sine field on finite flow was not run. Return 2 ran it, and so did I. The ε² term may be reported as computed there too.

## What may be reported

- **Proved (in the model):** the chiral linear flow is exact for all ω and ε, given an outgoing mode read at k → 0. The full linear flow gives (2π/κ)(1−ρ)/(1+ρ).
- **Derived formally, confirmed numerically:** Δb₀/b₀ = ε²(κ²v⁗ − 4κv″v‴ + 3v″³)/(144κ⁴) for smooth flows with v₋ < −1 < v₊ < 0. Either sign occurs. The quartic and sine dispersions share this term. There is no error bound.
- **Perturbative, checked:** −(κε)²/32 for the edge start and −(κε)⁴/4608 for the adiabatic start.
- **Argued:** the coth formula for the sine; the cubic case is solved in CONTROL.md.
- **Imported:** the 2π/κ continuum result and lines 670–672.
- **Open:** a central detector on de Sitter, site insertion, 3+1 dimensions and interactions.

*GR* may no longer say that vanishing at zero frequency is simply undecided for this model class: it generally fails there. For the actual substratum it stays open. H-slope remains an assumption.

## Conditions against *GR*

The citations of lines 56, 90, 670–672 and 674 are correct. Both returns properly mark the extra premises as not in the passages. Return 2's "start inside the first zone" is its own inference.

## What I repeated

- **Symbolic:** both returns' formulas and the control's −ε²c₂/6 are identical.
- **Full quartic:** a separate finite-ω fourth-order solver, four flows. At ε = 0.025, shift/ε² is 0.02102, −0.000003, 0.33410 and −0.19249, matching Return 2.
- **Sine, chiral and full:** a zero-frequency null-vector solver at ε = 0.05. T+T²/2 gives 0.0217 and 0.0216 (predicted 0.0208). T+2T⁴ gives 0.3385 for both (predicted 0.3333). My first versions failed from poor boundary treatment and the missing factor in correction 2.
- **Mixing:** 64ρ/(κε)² = 1.002 at κε = 0.025. The start at 3π/ε gives ρ = 0.497, so b₀ → one third of 2π/κ. The adiabatic start at the zone edge scattered (0.2 to 1.2); started at kε = 2 it gave 1.024.
- **Scripts:** both returns' scripts reproduce their tables.

## Exposure

I knew nothing of this paper or its answer beforehand. After TASK.md and TEXT.md I expected exactness for chiral linear flow, a profile-dependent (εκ)² shift otherwise, and trouble at Ω = 0. I installed numpy, scipy and sympy with pip. I also sent the parent session a short summary.
