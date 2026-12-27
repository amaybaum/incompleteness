# Review of thread A

**Verdict: stands with corrections.** b₀ = 2π/κ is not exact in general. It is exact for one chiral half on linear flow. The returns agree on the main formula, and it matches CONTROL.md.

### Required corrections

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

### What may be reported

- **Proved (in the model):** the chiral linear flow is exact for all ω and ε, given an outgoing mode read at k → 0. The full linear flow gives (2π/κ)(1−ρ)/(1+ρ).
- **Derived formally, confirmed numerically:** Δb₀/b₀ = ε²(κ²v⁗ − 4κv″v‴ + 3v″³)/(144κ⁴) for smooth flows with v₋ < −1 < v₊ < 0. Either sign occurs. The quartic and sine dispersions share this term. There is no error bound.
- **Perturbative, checked:** −(κε)²/32 for the edge start and −(κε)⁴/4608 for the adiabatic start.
- **Argued:** the coth formula for the sine; the cubic case is solved in CONTROL.md.
- **Imported:** the 2π/κ continuum result and lines 670–672.
- **Open:** a central detector on de Sitter, site insertion, 3+1 dimensions and interactions.

*GR* may no longer say that vanishing at zero frequency is simply undecided for this model class: it generally fails there. For the actual substratum it stays open. H-slope remains an assumption.

### Conditions against *GR*

The citations of lines 56, 90, 670–672 and 674 are correct. Both returns properly mark the extra premises as not in the passages. Return 2's "start inside the first zone" is its own inference.

### What I repeated

- **Symbolic:** both returns' formulas and the control's −ε²c₂/6 are identical.
- **Full quartic:** a separate finite-ω fourth-order solver, four flows. At ε = 0.025, shift/ε² is 0.02102, −0.000003, 0.33410 and −0.19249, matching Return 2.
- **Sine, chiral and full:** a zero-frequency null-vector solver at ε = 0.05. T+T²/2 gives 0.0217 and 0.0216 (predicted 0.0208). T+2T⁴ gives 0.3385 for both (predicted 0.3333). My first versions failed from poor boundary treatment and the missing factor in correction 2.
- **Mixing:** 64ρ/(κε)² = 1.002 at κε = 0.025. The start at 3π/ε gives ρ = 0.497, so b₀ → one third of 2π/κ. The adiabatic start at the zone edge scattered (0.2 to 1.2); started at kε = 2 it gave 1.024.
- **Scripts:** both returns' scripts reproduce their tables.

### Exposure

I knew nothing of this paper or its answer beforehand. After TASK.md and TEXT.md I expected exactness for chiral linear flow, a profile-dependent (εκ)² shift otherwise, and trouble at Ω = 0. I installed numpy, scipy and sympy with pip. I also sent the parent session a short summary.

# Review of thread B

**Verdict: stands with corrections.** The "no" and the exchange theorem hold. The Kerr numbers, the two-horizon conditions and the rotation part need correction.

### Required corrections

1. **Kerr row (F, section 6).** It uses the mean link density N/A. The calibration needs the response ds/dA in an exchange, and line 120 separates the two. At fixed J, I get a_*/a_sphere = 0.9957 (spin 0.5) and 0.9265 (spin 0.8). The return has 1.0014 and 1.0212, so the sign of the shift reverses. Replace the row label with: "Ratio of mean link densities, sphere/Kerr. This is not a calibrated a_*. The calibration needs ds/dA in the exchange, which the link count doesn't fix (line 120)."

2. **Two horizons (sections 1 and 5).** "Plus equal η" is incomplete. Write: "Equality follows if every condition of §8.5(b) holds at each horizon, with common c, G and η=σ/ε² (lines 42, 774). *GR* states its calibration on exact de Sitter only (lines 56, 104). A black-hole horizon needs its own thermal and frame conditions (line 336)." Add these to the table.

3. **Unequal η in one spacetime (F).** Add: "The example with different η applies to two spacetimes, or to horizons that share no probe. If one probe travels between two horizons and is calibrated at both, unequal η is contradictory: H-slope, H-count or free transport must fail."

4. **Rotation (G).** It assumes "the same calibrated scale", which is what was asked. Replace with: "Suppose e−Ω_iℓ=a_i(ω−nΩ_i) at two horizons for the same matter. If a₁=a₂=ħ, then e=ħω and ℓ=ħn. If a₁ and a₂ are unknown, equality needs ℓ=0 at n=0, or a third rotation rate. The co-rotating slope and the booking of angular momentum are further premises, not in *GR*'s passages; record D5 assumes the slope."

5. **"Shared contact with a horizon proves nothing" (E).** This is too strong and conflicts with A. Write: "Shared contact alone proves nothing. If laboratory matter also meets H-slope and the other calibration conditions there, its ratio is equal." Qualify "thermal contact" in section 5 the same way.

6. **Exchange theorem (section 1).** The summary omits premises. Write: "It follows if the two are linked by a resonant exchange with nonzero amplitude, frequencies add, and the counted energy is conserved with a correction regular in the coupling (**proved** at first order)."

7. **"Weakest" (E).** Write: "Weakest among conditions of the closed-exchange type, in this class." A slope τ_K for laboratory matter is a different sufficient condition, and neither has been shown weaker.

8. **Example B.** Say: "This is a model of the rate and counting conditions. S1–S4 and C1–C3 were not checked." So "it may not say that C1–C3 supply it" becomes "C1–C3 have not been shown to supply it."

9. **Table, "H-slope for laboratory matter: not in the passages".** This is too strong. Line 92 names complete passivity, which "forces every transition to carry one common temperature", as a candidate but doesn't adopt it. Write: "Not assumed in *GR*. Complete passivity of the composite, or a whole-state KMS condition, would give it (lines 92, 94); neither is derived."

### Optional

- A simpler counterexample is laboratory matter that never touches the horizon. No listed calibration condition then constrains its ratio.
- "Energy deficit" should be "energy mismatch"; the sign depends on which ratio is larger.

### What may be reported

- **Proved:**
  - The listed calibration conditions don't fix the laboratory ratio (at the level of those conditions).
  - Whole-state KMS plus Gibbs gives one ratio.
  - The exchange theorem and the span criterion, with the premises above.
  - Equality at two horizons, conditional on correction 2.
- **Computed:** the matrix residuals; the mean link densities, under the embedding assumption.
- **Argued:** transport of the ratio in a static spacetime; the experimental signatures.
- **Imported:** the first law, the Schwarzschild–de Sitter and Kerr geometry, and record D5's rotating slope.
- **Assumed about nature:** that the probe and laboratory matter are linked by such exchanges, and that η is equal at different horizons.
- **Open:** whether a microscopic OI update realises two ratios, and whether the counted energy is the one conserved in emergent exchanges.

### What I repeated

- **By hand:** A, C, the matrix-element step of D, the span argument of E, and G with two and three unknown scales. The coefficient ħ_lab/(4a_P) is right.
- **Script:** residuals 3·10⁻¹⁵, 0.0156724 and 1·10⁻¹⁵ reproduced.
- **Another route:** exact evolution at small finite coupling (10⁻³), ratios 1 and 1.3. On resonance the summed energy drifts by 0.30; detuned by 0.1, by 0.0002. This supports D and the need for resonance.
- **Kerr:** I recomputed the mean densities independently and they agree. The fixed-J response is new.
- **Not rerun:** the reservoir and Schwarzschild–de Sitter rows. The latter's signs agree with line 64.
- **Line references:** checked against TEXT.md; problems are listed above.

### Exposure

Before opening any file I knew nothing of this paper or its answer beyond the repository name. I read TASK.md and TEXT.md together, so my expectation was formed after both, but before opening RETURN.md. I expected "no", with two sectors as the counterexample and a joint conserving process as the remedy. For horizons I expected equality only under full conditions at each, plus a co-rotating version for rotation. TEXT.md contains records B, D2 and D5, so my view of the horizon parts isn't independent of them.

# Review of thread C

### Verdict: stands with corrections

Both class theorems, the local-gravity lemma and the density/response split are right. Two things must change. The "No" is stated more widely than it is proved. The item called "not decided" can be decided, and the answer is favourable.

### Required corrections

**1. Headline (§1).** Class P covers functions of which sites lie inside. The sentence says "every fixed local rule", and that is false.
- **Counterexample:** count the sites within Euclidean distance r of the surface. This is finite-range and translation-invariant, and uses only the lattice and the surface. By the tube formula its density is 2r/ε_lat³ for every normal. It also responds locally as δN = ηδA.

Replace the first two sentences of the answer with:
> "No, for every finite-range rule that reads only which lattice sites lie inside the surface, and for link counts with Σ|w(v)||v| < ∞ (proved). Yes, if the rule may use Euclidean distance to the surface: the number of sites within distance r has leading term 2rA/ε_lat³ for every smooth shape. That rule takes the area from the Euclidean metric and needs r as an extra input."

Add this rule under "Escapes". There, replace "so the lattice doesn't supply the area law" with "so the area comes from the Euclidean metric, not from the lattice sites alone".

**2. "A single nonlinear rule of infinite range is not decided" (§4).** It is decided: one exists.
- **Rule:** at each crossing link, take the largest ball in which the site pattern agrees with some half-space. Let n̂ be the normal of one such half-space. Give the link weight 1/(|n̂₁|+|n̂₂|+|n̂₃|).
- **Proof:** fix a radius ρ. For a smooth curved surface scaled up, the share of links whose ρ-ball pattern differs from that of the tangent half-space goes to 0. For the other links, n̂ is within O(1/ρ) of the true normal. The weights are bounded, so limsup |N/A − 1| ≤ O(1/ρ) for every ρ. Hence N/A → 1.

Replace with:
> "A single nonlinear rule of unbounded range can do it at leading order (proved for smooth curved surfaces scaled up). Its weights are chosen to reproduce Euclidean area; the lattice doesn't select them."

Also delete "That is a different rule for each size", or limit it to linear weights.

**3. "For this class the question left open at 120 is closed negatively" (§5).** This is too strong. Line 120 asks about the emergent description, not about site-pattern counts. Replace with:
> "No count in classes P and W supplies an orientation-independent density. Whether the emergent description carries one (120) stays open."

**4. ħ row of the table.** "Its density isn't needed" is true of the slope, but not of the formula cited. Line 166 uses ε² = A/N (114). Replace with:
> "The slope σ dN/dA fixes ħ. The formula at 166, with ε² = A/N, also needs dN/dA = N/A."

In the next row, write "equal σ dN/dA".

**5. "The local argument also needs a response that such counts lack" (§4).** Limit this to class P and convergent class W. The distance count has the response.

### Optional points

- Define δ as (max−min)/(max+min).
- "Not proved optimal" is too weak numerically. A minimax linear programme gives the same δ values. Non-negative weights reach the same optimum, so negative weights aren't needed.
- In the P theorem, say that the step from planes to curved surfaces is at leading order.
- *GR* already denies the patch-by-patch relation (176) and already says that the definition doesn't fix the response (114, 172). The first two "may not say" items confirm its text; they don't correct it.

### What may be reported

- **Proved:** both class theorems; the floor tan²(π/4N); zero leading local response where η is linear; the finite-values lemma, given its premises; the factor 1/(4λ), within the return's model n(A); the two positive rules above.
- **Computed:** the δ table; Gaussian scaling; spheroid ratios; bump tests.
- **Argued:** the table of conclusions; the black-hole case, which needs a round section in the lattice slice.
- **Imported:** injectivity of the cosine transform; the first law; flat Painlevé slices.
- **Assumed:** H-count, H-slope, and that the active count follows the area.
- **Open:** rotating or moving holes; what *GR* actually counts.

### What I repeated

- **Class P:** rederived. The return's script gives ratio 1.00002; small bump ΔA = 40.7 with no change in either count; large bump 4134 and 4941.
- **Class W, the floor, the |v|⁻⁴ logarithm and the 1.6 ratio:** rederived by hand.
- **Weights:** linear programme gives 0.26795, 0.07621, 0.04461, 0.01391, 0.00244. All agree.
- **Gaussian:** 0.043, 0.0099, 0.0024, 0.0006. Same scaling; I used other normals.
- **Record's 0.3:** confirmed by the shadow areas, 1.8π/6π.
- **Spheroid, axis ratio 0.5, along (001), (111), (125):** links/(1.5A) = 0.967, 1.025, 0.991. The distance count with r = 0.5, 1, 2 stays between 0.9995 and 1.0013 of 2rA. This control could have failed.
- **Gravity lemma:** checked. Multiplication by 1/η preserves a nine-dimensional space, so a continuous η is constant. It needs arbitrary T.
- **Line references:** the ones I checked support what they are cited for. The premises listed as "not in the passages" are indeed absent.
- **Not run:** the infinite-range rule. I only proved it.

### Exposure

- **Before the return:** I knew only the general programme, not this question or its answer.
- **My expectation, after TASK.md and TEXT.md:** link and finite-pattern counts fail; Euclidean-distance counts succeed; longer range improves the approximation; a fixed set gives no response. The return missed the second point.

