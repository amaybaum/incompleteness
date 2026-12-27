# Consolidated dependency tables

Text: *GR* at commit `2afe2847117b14de1fc50aabc7d11ae19235641e`, sections 2 to 5 and 8.5. Numbers in brackets are its lines. P, Q, V: the three readings. The machine-readable table is `X/graph.py`; `X/graph.out` lists all minimal sets.

## 1. Premises

| Name in `X/graph.py` | Meaning | Kind | Lines |
|---|---|---|---|
| `firstLaw` | horizon first law with its constant | physical, imported from Einstein's equations | 58, 64, 114 |
| `etaHere` | the hidden entropy changes by η = σ/ε² per area at this horizon | physical, part of H-count | 58, 120 |
| `energyClause` | J1: mass change at the horizon = energy exchanged, to first order; silent interior; smooth count; common clock | physical, part of H-count | 58, 66 to 72 |
| `energyWeaker` | only the total hidden entropy per unit of energy must be right | not in *GR*; record 05, D1 | – |
| `shellWeight` | hidden states counted on the energy shell that is left over (H-shell) | physical, used at 86, called "not load-bearing" at 102 | 58, 76, 86 |
| `reversal` | reversal symmetry, reversal-even states | physical; for a two-state probe a bijection is enough (record 05) | 84, 86 |
| `thermalPrior` | a fixed weight on hidden states whose odds give the right ratio | not used in *GR*; allowed by 104 | 104 |
| `sameTransitions` | the counted and the observed transitions are the same, under the same weights | physical identification | 86, 104, 160 |
| `slopeValue` | the observed rate ratio has frequency slope τ = 2πc/κ | physical (H-slope, value) | 90 |
| `KMSstate` | the emergent state is thermal in frequency with period τ, exactly | physical; for a lattice theory H-Hawking gives it only up to a bound | 94, 160 |
| `bridgeState` | that same state has the counted inverse temperature in energy | physical identification, silent | 94 |
| `universalScale` | one ratio of energy to frequency for the horizon probe and for laboratory matter | physical, stated only at 94 | 94, 124 |
| `etaAcross` | the same η, c, G at every horizon compared | physical | 42, 156 |
| `entropyAbsolute` | η constant as the area grows, no added constant | physical | 58, 644 |
| `HBalance`, `zeroCurvature` | thermal ratio over a whole connected spectrum; hidden entropy exactly linear in the exchanged energy | physical; the second isn't listed in *GR* | 86, 90 |

## 2. Steps

| Conclusion | From | Lines |
|---|---|---|
| counted slope β_E | `firstLaw` + `etaHere` + (`energyClause` or `energyWeaker`) | 58 |
| classical rate ratio | β_E + (`shellWeight` + `reversal`, or `thermalPrior`) | 86 |
| ħ of the probe, rate route | rate ratio + (`slopeValue` or `KMSstate`) + `sameTransitions` | 90 |
| ħ of the probe, state route | β_E + `KMSstate` + `bridgeState` | 94 |
| ħ of the laboratory | ħ of the probe + `universalScale` | 94, 124 |
| ε = 2√σ l_p | ħ of the laboratory, rearranged | 326 |
| S = A/(4l_p²) | the same + `entropyAbsolute` | 336 |
| one ħ for all horizons | ħ of the probe at each + `etaAcross` | 42, 56 |
| exact line E = ħω + const | rate ratio + `sameTransitions` + `HBalance` + `zeroCurvature` | 86, 90 |

**Support, not derivation:** H-spectrum, H-Hawking, H-frame and local boosts for `slopeValue` (102, 662); scale separation for H-Hawking (674); the link count for the average of η (120).

**Text only:** the list of names repeated at 104, 336, 338, 636, 648, 694 and 698. H-frame is defined in section 7.2 (488), while 336 refers to section 2.3 for it.

## 3. What each group is needed for

Every recorded route to the ħ of the probe fails if one of these is missing (`X/graph.out`; Lean for the listed sets):

1. the first law; 2. the entropy change per area; 3. an energy clause, J1 or the weaker one; 4. a thermal frequency condition; 5. an identification of the counted with the observed description; 6. on the rate route, a weight that makes the counted transitions thermal.

This says what the *recorded* routes need. It doesn't prove that no other route exists.

## 4. Cycles

Derivation steps alone: none. With the support steps there is one closed path: ε → scale separation → H-Hawking (v) → support for H-slope → ħ → ε. Two of its steps are support, so nothing is derived from itself. An independent upper bound on ε opens it: for the cosmological horizon a cell below one metre is already enough.
