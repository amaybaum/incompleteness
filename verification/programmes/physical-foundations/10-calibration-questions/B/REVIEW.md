**Verdict: stands with corrections.** The "no" and the exchange theorem hold. The Kerr numbers, the two-horizon conditions and the rotation part need correction.

## Required corrections

1. **Kerr row (F, section 6).** It uses the mean link density N/A. The calibration needs the response ds/dA in an exchange, and line 120 separates the two. At fixed J, I get a_*/a_sphere = 0.9957 (spin 0.5) and 0.9265 (spin 0.8). The return has 1.0014 and 1.0212, so the sign of the shift reverses. Replace the row label with: "Ratio of mean link densities, sphere/Kerr. This is not a calibrated a_*. The calibration needs ds/dA in the exchange, which the link count doesn't fix (line 120)."

2. **Two horizons (sections 1 and 5).** "Plus equal η" is incomplete. Write: "Equality follows if every condition of §8.5(b) holds at each horizon, with common c, G and η=σ/ε² (lines 42, 774). *GR* states its calibration on exact de Sitter only (lines 56, 104). A black-hole horizon needs its own thermal and frame conditions (line 336)." Add these to the table.

3. **Unequal η in one spacetime (F).** Add: "The example with different η applies to two spacetimes, or to horizons that share no probe. If one probe travels between two horizons and is calibrated at both, unequal η is contradictory: H-slope, H-count or free transport must fail."

4. **Rotation (G).** It assumes "the same calibrated scale", which is what was asked. Replace with: "Suppose e−Ω_iℓ=a_i(ω−nΩ_i) at two horizons for the same matter. If a₁=a₂=ħ, then e=ħω and ℓ=ħn. If a₁ and a₂ are unknown, equality needs ℓ=0 at n=0, or a third rotation rate. The co-rotating slope and the booking of angular momentum are further premises, not in *GR*'s passages; record D5 assumes the slope."

5. **"Shared contact with a horizon proves nothing" (E).** This is too strong and conflicts with A. Write: "Shared contact alone proves nothing. If laboratory matter also meets H-slope and the other calibration conditions there, its ratio is equal." Qualify "thermal contact" in section 5 the same way.

6. **Exchange theorem (section 1).** The summary omits premises. Write: "It follows if the two are linked by a resonant exchange with nonzero amplitude, frequencies add, and the counted energy is conserved with a correction regular in the coupling (**proved** at first order)."

7. **"Weakest" (E).** Write: "Weakest among conditions of the closed-exchange type, in this class." A slope τ_K for laboratory matter is a different sufficient condition, and neither has been shown weaker.

8. **Example B.** Say: "This is a model of the rate and counting conditions. S1–S4 and C1–C3 were not checked." So "it may not say that C1–C3 supply it" becomes "C1–C3 have not been shown to supply it."

9. **Table, "H-slope for laboratory matter: not in the passages".** This is too strong. Line 92 names complete passivity, which "forces every transition to carry one common temperature", as a candidate but doesn't adopt it. Write: "Not assumed in *GR*. Complete passivity of the composite, or a whole-state KMS condition, would give it (lines 92, 94); neither is derived."

## Optional

- A simpler counterexample is laboratory matter that never touches the horizon. No listed calibration condition then constrains its ratio.
- "Energy deficit" should be "energy mismatch"; the sign depends on which ratio is larger.

## What may be reported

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

## What I repeated

- **By hand:** A, C, the matrix-element step of D, the span argument of E, and G with two and three unknown scales. The coefficient ħ_lab/(4a_P) is right.
- **Script:** residuals 3·10⁻¹⁵, 0.0156724 and 1·10⁻¹⁵ reproduced.
- **Another route:** exact evolution at small finite coupling (10⁻³), ratios 1 and 1.3. On resonance the summed energy drifts by 0.30; detuned by 0.1, by 0.0002. This supports D and the need for resonance.
- **Kerr:** I recomputed the mean densities independently and they agree. The fixed-J response is new.
- **Not rerun:** the reservoir and Schwarzschild–de Sitter rows. The latter's signs agree with line 64.
- **Line references:** checked against TEXT.md; problems are listed above.

## Exposure

Before opening any file I knew nothing of this paper or its answer beyond the repository name. I read TASK.md and TEXT.md together, so my expectation was formed after both, but before opening RETURN.md. I expected "no", with two sectors as the counterexample and a joint conserving process as the remedy. For horizons I expected equality only under full conditions at each, plus a co-rotating version for rotation. TEXT.md contains records B, D2 and D5, so my view of the horizon parts isn't independent of them.
