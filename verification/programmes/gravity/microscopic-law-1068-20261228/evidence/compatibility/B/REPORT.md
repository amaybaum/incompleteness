# B: what would OI gain from the angle law?
3.8 of 35 s used. Details and failed predictions: `PROOFS.md`.

## Answer
**Little: one real gain, and neither open step is closed.** The angle law has an exact, real, never negative energy with an exact local flow. But it has no matching momentum, so it isn't a complete source for gravity. OI's wave rule does better there. Nor does it pick a quantum vacuum.

## Results
V1 = continuous, V2 = rounded, V3 = one register. The text below the table means V1.

| OI's open step | V1 | V2 | V3 |
|---|---|---|---|
| **SM 4.2:** "real positive-definite conserved energy" | **Changed form:** exact, ≥ 0, but semidefinite: one free angle per chequerboard world | Fails for this energy | Exact whole number, partly in registers |
| SM 4.2: compact shells | **Gain** (proved) | finite anyway | finite |
| SM 4.2: one orbit samples the whole shell | Fails on even boxes; joint shell of E and P of both worlds: not decided | not decided | not decided |
| SM 4.2: link to matter fields | was already open, unchanged | same | same |
| **GR 6.2:** local energy balance | **exact** (proved) | fails by up to 2dπ/q per cell | exact with registers |
| GR 6.2: momentum balance, stress | **fails** (proved) | not proved, no sign of one | same as V2 |
| GR 2.3: "conserved energy shell" | yes, but not a finite system | no | **yes, finite** |
| GR 2.3: H-count | **conflict** for this energy | same expected | same expected |

## 1. Energy (SM 4.2)
- The quadratic part of E is *d* times the energy SM 4.2 already writes down at α = 1/d. The wave rule already keeps that. **New are only the compact values and the interaction.**
- Calm states have the spectrum of classical heat, 1/ω². A vacuum has 1/ω. So SM's proposed covariance isn't delivered.
- The law selects no vacuum. The split into positive and negative frequencies exists only for the linear part, as for the wave rule. The interaction probably destroys a vacuum-like spectrum *(heuristic)*.

## 2. Source (GR 6.2)
GR needs "a local conserved source from the complete classical configurations"; the "stress or flux map" is open.
- **Proved:** the density e_n = Σ_m[1 − cos(x_n − y_m)] and the flow J(n→m) = cos(x_m − y_n) − cos(x_n − y_m) balance exactly in every cell. For long waves they become T⁰⁰ and T⁰ⁱ of a massless scalar. Wrong flows failed.
- P isn't spatial momentum. **Proved:** the total energy flow isn't conserved, and no local correction turns wave momentum into a conserved quantity. This already appears in the leading interaction of long waves, so it isn't just a grid effect.
- For weak long waves the violation vanishes, but so does the interaction. Exact lattice shifts give no conserved density.

**Compare:** gravity's linear equations need four balances. The wave rule has all four (public record, 4.10), the basic rule all four modulo q (4.12). The angle law has **one of four**.

## 3. Horizon chain (GR 2, 3, 5, 8.5, 8.7)
- *Helped:* the assumed energy shell, also in GR 8.7, and classical thermal weights at a boundary, given the neighbouring cells. H-Hawking (iv), the normalised wave branch, would follow from the law, but only in a calm start *(simulated)*.
- *Not helped:* H-slope. The temperature is uniform and set by hand, not tied to surface gravity. H-Hawking (ii) needs short waves in their ground state; here they are hot.
- *Harmed:* correlations between regions are limited by area (proved), but entropy that changes with energy grows with volume. H-count wants "no energy-dependent multiplicity" deep inside.
- *Still missing:* responding distances, a stress, one universal coupling.

## 4. New troubles
1. **Heat has weight.** GR 8.3 lets only a common constant cancel. The earlier excess at T = 10⁻⁶, about 117 powers of ten, would sit in the proposed source.
2. **State of rest:** heat and even the interaction single one out.
3. **Extra particles:** the ordered state has one massless scalar per world, so two. SM 9 says its H-link branch contains no "further fundamental scalars".
4. Above T ≈ 2.2 (d = 3, from memory) order is lost, in d = 2 always.

## Best attempt against my conclusion
Momentum might exist in a form my proof doesn't cover, for example not as a power series near the calm state.

## Strongest objection
The violation shrinks with wavelength and strength. For weak long waves an approximate source might be good enough. I gave no bound for a warm state.

## Not settled
Sampling of the joint shell; other local energies for V2; area law with heat removed.
