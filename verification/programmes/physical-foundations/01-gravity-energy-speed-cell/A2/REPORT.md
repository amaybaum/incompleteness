# A2 report: one cell size?
Paths: GR, SM, Main, Substratum = PR/merged-safe/papers. Numbers: calc.py, calc.out (0.03 CPU s). σ in nats; ε = 2√σ l_P; ε_lat = √(6σ) l_P (GR.md:104).

## Answer
**Undetermined, because the records don't say of which variable, under which law, σ is the entropy.** For fixed readings:
- **Counting law on free cells:** σ = ln q, or 2 ln q if a mode is a (previous, current) pair. So σ ≥ 0.69. Gravity (as an average over a sphere, finding 6), entropy, Planck relations and coupling fit accept this. Cosmic-ray limits accept it only for heavy primaries. **With proton primaries the range is empty**; entropy and dispersion clash by a factor of 92 to 5·10⁵.
- **Any other law:** a small σ is possible, at a price (findings 2–4). No such law is on record.
- **Different limiting speeds (dimension four): no σ helps in any reading.** In the recorded model, a much smaller cell makes the colour–weak difference larger, though the quark–lepton one falls 13 %.

Under the counting law σ = 1 never occurs: e is not an integer.

## Findings
1. **σ = ln q ≥ ln 2.** *Hypotheses:* uniform law; modes are separate free coordinates. *Status:* proved (recorded, LIVT/PROOFS P8). *Without free cells it fails:* if m cells always carry one common value, the law is uniform on the allowed states and σ = ln q/m. So "small σ needs a biased law" is false in general.
2. **Price in records.** Counting law restricted to an event of weight e^(−R): σ ≥ ln q · S/(S+R), with S the joint boundary entropy. *Status:* proved. If R ≤ S, then σ ≥ (ln q)/2 ≥ 0.35. For σ = 1.4·10⁻⁶ and q = 2, R ≥ 5·10⁵ S. *It doesn't exclude* a law on a low-energy shell: there R can grow with the volume.
3. **σ must not depend on the horizon.** ħ is the same for all areas exactly if s_H = A/(4l_P²) + constant. *Status:* proved from H-count, the first law and the thermal match (GR.md:58, 144). If low energy density makes cells nearly empty, σ falls with A and this fails *(argued)*. So the low-energy way out of finding 2 costs a universal ħ and the 1/4. What remains is a hard constraint, or a biased law, that is the same for all horizons.
4. **Bias.** If the modes are independent, the most likely state of each has probability ≥ e^(−σ). *Status:* proved. At σ = 1.4·10⁻⁶ and q = 2, the other state has probability 8·10⁻⁸. The uniform start measure and posit (iv), the maximal-entropy law compatible with the records (Main.md:779), don't give this unless the records or the constraint do.
5. **The smaller cell doesn't make a finer world.** The area per free q-valued datum is 4 ln q · l_P² for every σ. Extra cells are redundant *(proved)*.
6. **Directions.** A flat patch has entropy density ∝ σ(|n₁|+|n₂|+|n₃|) (GR.md:104). It varies by √3 with direction. **No single σ makes it equal on all local horizons** *(proved from that count)*. GR calls the point open.
7. **Dimension four.** With a fixed rule, all of whose numbers are dimensionless, ratios of limiting speeds don't change with the cell size. *Status:* proved. Only the couplings can carry a dependence. In the recorded model (LIVT/PROOFS P5, not OI's law) the difference κ(α₂−α₃) is 7.6·10⁻⁴ at σ = 1, 7.9·10⁻⁴ at ln 2 and **1.7·10⁻³ at 1.4·10⁻⁶** *(computed)*. The gaps of 11 to 21 powers of ten stay (LIVT/FINAL §2). H-weight (SM.md:140, not adopted) would remove it, also without σ.
8. **Coupling fit: no useful restriction.** A solution with A, B > 0 exists for 10⁻¹⁴⁰ < σ < 2.5·10³, by formula *(computed; below 10⁻⁴⁵ the U(1) coupling diverges)*. Above M_Pl it needs Standard Model running without gravity; no record justifies that.

## Upper limits on σ, by assumption
Average coefficient 2σ/15. In isotropic rows, using the axis value instead divides by 2.5. Every row but the last assumes one coefficient for the fields involved. Sources: LIVD/PROOFS P4 and P7, LIVD/FINAL §4, LV-FINAL.

| Primaries | Violation | Treatment | σ below | against ln 2 |
|---|---|---|---|---|
| none needed | isotropic | photon only | 4·10¹² | fits |
| proton | isotropic | point-like, p and π equal | 7.5·10⁻³ | clash |
| proton | isotropic | point-like, proton limit 10⁻⁶ | 7.5·10⁻⁶ | clash |
| one hadron, 3·10²⁰ eV, A = 1 | isotropic | partons | 1.4·10⁻⁶ | clash |
| same, nitrogen | isotropic | A² to A⁴ weaker | 2.7·10⁻⁴ to 0.054 | clash |
| same, iron | isotropic | A² to A⁴ weaker | 4.4·10⁻³ to 14 | open |
| 46 events, all protons | cubic, best orientation | partons | 1.5·10⁻⁵ | clash |
| 46 events, at most 4 protons | cubic | partons | none from the protons | fits |
| all nitrogen | cubic | x_B ≤ 2 / ≤ 8 / kinematics | 0.15 / 0.009 / 0.003 | clash |
| all silicon | cubic | same | 2.3 / 0.14 / 0.012 | fits / clash / clash |
| all iron | cubic | same | 37 / 2.3 / 0.05 | fits / fits / clash |
| any | separate coefficients | – | none derived | undetermined |

Only x_B ≤ 2 is measured. Cubic rows below σ = 1 come from a search, not a proof. The true mixture isn't known; protons are below 20 % above 5 EeV (LIVD/FINAL §3).

## What each change of σ repairs and damages
| Use | σ from 1 to ln 2 (q = 2) | σ to 1.4·10⁻⁶ | σ to ln 20–ln 200 |
|---|---|---|---|
| Horizon 1/4 | unchanged | unchanged only if σ is the same on all horizons | unchanged |
| Entropy | **repaired:** ln 2 is attainable | **damaged:** redundant or strongly biased cells | counting law fits |
| ε_lat | 2.04 l_P | 0.0029 l_P; lattice scale 345 M_Pl | 4.2 to 5.6 l_P |
| Vacuum ratio/S (GR.md:366) | doubles | **×5·10¹¹** | falls |
| Higgs scale, v/f (SM.md:1640) | v/f × 0.83 | **v/f × 0.0012** | v/f × 1.7 to 2.3 |
| δ₀; B | 10.4; 8.0 | 6.1; 1.4 (series milder) | 10.9 to 11.1; 13 to 16 |
| Dimension six | thresholds up 10 % only | **repaired**, if coefficients are equal | **damaged:** down 24 to 34 % |
| Dimension four, α₂−α₃ | up 4 % | **up 120 %** | down 12 to 19 % |
| Composite particles | p → pγ still opens | thresholds ×29; reaction not closed | thresholds lower |

- **Composites.** Parton shares (proton 0.55 %) don't depend on σ. Only thresholds move, as σ^(−1/4).
- **Large q.** Weak gauge coupling was checked for q = 15–200 (SM.md:875–877). With σ = ln q this means σ = 2.7–5.3. That fits iron at x_B ≤ 2, not silicon.
- **Even q.** The selected rule prepares no region for even q (SM.md:314). If that is needed, σ ≥ ln 3 = 1.10.

## Undetermined conventions
1. Which variable: one value (ln q) or the pair (2 ln q).
2. Which law: free counting, energy shell, constrained or biased.
3. Which patch calibrates: axis 1, sphere 3/2, diagonal √3. This moves ε_lat² and every σ limit.
4. q itself.
5. Matching scale (SM.md:759), and running above M_Pl.
6. One coefficient per species.

## Level of failure
Proton primaries with σ ≥ ln 2: the **candidate law** (tree dispersion with equal coefficients) fails, not the framework. σ = 1 as an entropy of one q-state mode: a **calculation convention** fails. Direction dependence: a **reconstruction argument** is incomplete.

## Exposure
In parallel with the brief, before reading its rule, I opened assigned passages (lines 28–312) of papers/GR.md in the main checkout. After that, only masked copies. I saw no closed matter in them.
