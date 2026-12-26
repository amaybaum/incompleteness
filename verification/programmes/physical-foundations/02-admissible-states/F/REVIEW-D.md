# F: review of D (2a)
Own program `F/f.py`; Lean `F/F.lean`. "Own" = found here, unreviewed.

**Verdict: "none deserves computation" is fair; the reason given for C1 isn't the best.** The sealed card asks for mass and polarisations, not spin ½, so spin can't exclude C1. Pulse speeds weren't measured, so it can't be a "go" either. Correct label: **C1 not passed, class not fallen.** Point 1 is the stronger reason.

1. **C1 "breaking: p = 2": narrower** *(own, argued)*. Free: right. With loops, T5's use sets r = O((Ma)²). But the record has c₄²−c_A² = g₄²D(N), D ≈ −0.006/N², which depends on ring length N, not on M ≈ √κ θ/N. For k ≫ M the third polarisation is the A₄ wave, so it keeps this offset as θ → 0.
   *Corrected:* "Free difference m²/12. With interaction, p = 2 only at fixed θ. At fixed N the third polarisation keeps a mass-independent remainder ~g₄²/N², about 10⁻⁵ in the recorded window N ≲ 10; limit 5×10⁻¹⁵." Rests on a scalar loop and a Euclidean threshold.

2. **F5: direction holds, wording wrong twice.** Reproduced: D·N² = −0.00585; D/N = 0.00261.
   - Equal energy is worse than p = 0. D's own electric prescription has a zeroth-order term D omitted: light gets a gap ω² ≈ 0.030·g₀²T, also at N = 16 *(own, computed, scalar loop; control: 0 for noise ∝ 1/ω)*. Below the gap wavenumber there is no limiting speed; 0.0026·g₀²T isn't a measurable speed difference.
   - "Only with noise ∝ 1/ω" is too narrow. *Corrected:* "N⁻² assumes constant action per mode up to about 1/R, and axis symmetry above. The equal-energy state fails."
   - Drift to equal energy is only expected: the state question is open.

3. **F6/T2: proof holds; the headline is narrower.** Used: d ≥ 2, finite range, one invariant cone of signature (1,d), net symmetry without species mixing. *Protection* of a second speed falls. The exchange itself doesn't. *Counterexample to the wide reading (own, proved):* 2−2cos 2(ω+k) = α(2−2cos(ω−k)) + β(2−2cos q), α, β > 0, α+β ≤ 1, in 2+1: local, explicit, reversible, stable, exactly t↔x symmetric. Its waves drift, x→−x is broken, α stays free, as T2 says.
   *Corrected:* "No t↔x exchange for an isotropic cone; no net symmetry fixes a second speed." Not covered: exchange mixed with species; laws without a linear wave regime.

4. **F1/T1: holds; one gloss is wrong.** One-to-one is never used, in proof or Lean; QT = Tρ(P) is. A supercharge commuting with Q doesn't escape: its photon partner is neutral. It escapes only corollary (3), equal spin.

5. **F2/T3: holds.** Recomputed from an energy form: 0.2, 0.3, 0.3 for α = 0.2, κ = 0.3. Falls only for an *elementary* order field with its own number. The loop term in the other two polarisations is argued. Composite order field: open, so "class falls" needs that condition.

6. **F3: holds.** Ratio to m²/12 is 1.00004 at φ = 0.1. It equals κφ²/12: purely the discrete time step.

7. **F4/T5: holds** as linear algebra; the p = 0 remainder needs "generically, if r₀ doesn't depend on M".

8. **F7, Test 2: coefficients hold** (1/45, 7/240, 1/20, 2/15, 8/15; minimum 1/144 at κ = ¼). For N = 3 stability allows κ ≤ 4/15; light is still slower. Only for the nearest-square law: longer range could cancel by a tuned number.
   *σ ranges:* flight-time inputs are recorded (Substratum:478); arithmetic right; D should cite it. The cosmic-ray column only rescales "conflict at σ = 1"; it isn't a limit. Label it "illustration".

9. **R3 control:** recorded, not rerun. Acceptable: nothing was simulated.
