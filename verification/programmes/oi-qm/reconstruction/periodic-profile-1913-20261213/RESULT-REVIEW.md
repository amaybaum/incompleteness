# #1921 · Independent result review

**Author commit** `5601bf5f34840e90614a09c5cedc4d2410ec3963`

**PeriodicProfile.lean SHA-256** `61877625df69ed7d31bf0e83aee5b351489470d7c3be09ce5b529c08e7baca5e`

**Goal link (§A.47).** For #1913, which hypotheses force a periodic profile to stay fixed, and how does the reduced W2 law meet them?

**Verdict.** Recommend separate owner acceptance of all three frozen targets. No material objection.

- An injective finite code and injective evolution on the visited states allow `CombRealization.exists_return` to give recurrence from time zero.
- If varying sites exist and are bounded above, the greatest has a constant right neighbour. The assumed monotonicity in either fixed direction, a positive period and antisymmetry force that site to stay fixed.
- For the ternary W2 law, phase recovery and carried neighbours give injectivity. With zero exterior throughout, phase and digits on the fixed finite interval give a faithful code. A constant right digit fixes the sign of increments. This proves #1919 §2, condition 1 → 2 for digits only. The two-slice reduction remains on paper. No conclusion follows about moving confinement, physical formation, mass or energy.

**Single strict replay.** Lean 4.33.0 calls 7–9 passed. Preflight, bridge and proof used 0.106, 2.157 and 2.263 seconds respectively. Call 9 matched `LEAN-CHECK.txt` byte for byte. All three reports list only `propext`, `Classical.choice` and `Quot.sound`. Replay used 4.526 seconds. Including the author's 11.282 seconds, total use was 15.808 of 300 seconds with two threads and a peak observed process-group footprint of 2,739,396 KiB under 12 GiB.

Signed by the independent non-author reviewer · 2026-12-13 UTC
