# Report: are the dependencies in *GR* §§2 to 5 and 8.5 sound?

27 December 2026. Round 2, authorized by the owner on [#1067](https://github.com/amaybaum/incompleteness/issues/1067). No premise, manuscript or claim changes here. Numbers in brackets are lines of *GR* at commit `2afe2847117b14de1fc50aabc7d11ae19235641e`. All workers belong to one AI family. **There is no outside confirmation.**

# 1. Summary

**The calibration of ħ isn't circular. It is a sound conditional derivation.** All three readers found that, one of them blind. The value of ħ isn't put in anywhere: the counting side contains no ħ, and the thermal side is stated in frequency only.

**The weak place isn't the algebra but the bridge between two descriptions.** *GR* describes the same jump twice: once by counting hidden states, once as a quantum transition. The two descriptions average over the hidden states differently. The count uses only the hidden states that the visible energy leaves over. The quantum description uses one fixed weight for all of them. If that fixed weight is uniform, jumps up and down are equally likely, as at infinite temperature. So "the same transitions" is a substantial physical premise. *GR* names it, but passes over it in several places.

**The premise lists are both too long and too short.**
- **Too long:** H-frame, H-Hawking and local boosts are listed beside H-slope, although they only support it. The universality claim also asks that the past can be read back from the hidden part (C4), although *GR* says elsewhere that the calibration doesn't use it.
- **Too short:** three things that are used are missing from the lists: hidden weights that make both descriptions agree; one ratio of energy to frequency for the horizon probe and the laboratory; and, where *GR* claims E = ħω exactly, an entropy that grows exactly in proportion to the energy.

**How much is explained?** ħ, the cell size and the 1/4 are one relation. If entropy is defined by heat divided by temperature, the first law and the horizon temperature (with the measured ħ) give the 1/4 without any count of modes. That this entropy is the counted one is a further premise. So agreement with 1/4 isn't evidence for the count.

# 2. How independent were the readings?

**Less than planned.** The system attached the owner's letter, with the findings of round 1, to every worker that the coordinator started. Readers P and Q declared this at once. A third reader started the same way was stopped before it returned anything. **Reader V** then worked in a separate session that held only the text and the brief, and declares no exposure. The start of its transcript was checked.

| Reading | Blind? | Use |
|---|---|---|
| V | yes | independent evidence |
| P, Q | **no**; blind to each other only | second opinion; later critics of each other |

**So the plan of two blind readings was met only by one.** A second replacement would have exceeded five participants. Details: `CO/EXPOSURE.md`. The returns are `V/`, `P/`, `Q/`, each frozen with checksums before it was compared.

# 3. Agreement

**Premises listed as used or required, all eight conclusions (`agree.py`, `AGREE.out`):**

| Pair | All items | Used in the argument | Openly listed conditions |
|---|---|---|---|
| V and P | 73 % | 57 % | 71 % |
| V and Q | 71 % | 66 % | 58 % |
| P and Q | 68 % | 69 % | 60 % |

Names were matched by the coordinator (`NAMES.csv`). Six of the nine values lie below the warning mark of 70 %, so every difference was looked at. Most come from splitting: one reader lists "exact de Sitter" as a condition, another as an import. **The few that matter:**

| Difference | Decision |
|---|---|
| Laboratory ħ equals the ħ of the probe: V lists it under the cell size; P and Q name a universal scale only under ħ | **used.** Line 94 assumes it; lines 104, 336 and 648 don't list it |
| The state argument needs the counted temperature: only P's list has it; Q and V say it in prose | **used**, at 94, without a name |
| First law under the universality claim: P and V list it, Q says it in prose | **used**; missing in the theorem (698) for part (a) |
| Symmetric rate ratio under ħ: P, V yes, Q no | used on the rate route only |

**Classification, main relations:**

| Relation | V (blind) | P | Q | Decision |
|---|---|---|---|---|
| ħ from H-count and H-slope | conditional, no circle | same | same | **conditional derivation** |
| ħ, ε, 1/4 | shared assumption | same | same | **shared underlying assumption** |
| Two weights behind "the same transitions" | unresolved | unresolved | unresolved | **unresolved dependency** |
| H-shell "not load-bearing" (102) | unresolved | tension | too strong | **unsupported strengthening** |
| H-energy "redundant" (102) | too strong | not decided | too strong | **too strong as written**; right only if the identification belongs to H-slope |
| H-frame, H-Hawking, boosts beside H-slope | redundant | redundant | redundant | **redundant premise**, supports |
| Exact line E = ħω + const (86, 90) | too strong | too strong | too strong | **unsupported strengthening** |
| Theorem at 698, part (a) | too strong | too strong | too strong | **a premise is missing** |
| Readback in the class (638) | mentioned | redundant | redundant | **redundant premise** |
| Mode density "a consequence of the definition" (172) | understated | too strong | too strong | **unsupported strengthening** |
| Scale separation (674) | weak feedback | *circle*, later withdrawn | not found | **no circle**; the check uses the result |

# 4. Discoveries, in order of weight

**A. One transition can't carry both weights** *(proved, Lean)*. Equal counts in both directions give ratio 1 with a fixed uniform weight, and N_j/N_i on the shell. A transition that really happens can't obey both unless both visible states have equally many hidden partners (infinite temperature). This isn't a contradiction in *GR*: a fixed weight with the right odds repairs it, and line 104 allows other weights. **Smallest condition:** *the identified transitions, computed with the hidden weights that define the emergent description, have the energy slope β_E.* The weights are passed over in silence at 94, 648, 694 and 698; 86 to 90 say half of it; 102 states the difference. Section 3.3 names a consistency condition for shell representations (206) and an identification of transitions (218). Line 241 repeats that the calibration uses "the identified operational transitions", but no line ties these two named conditions to the lists for ħ. *(Found by all three. For P and Q the topic was prepared by the letter, for V it wasn't.)*

**B. The step from the horizon to the laboratory** *(argued)*. H-slope fixes the ħ of a probe at a horizon. The Planck length contains the ħ measured in laboratories. Setting them equal needs one ratio of energy to frequency for all matter. *GR* writes this into line 94 ("some universal a_*") and leaves it out of its lists. *(V, blind; the counterpart of record 05, D2.)*

**C. The exact line needs more than H-balance** *(proved in record 05; found again here)*. It also needs a hidden entropy that is exactly linear in the exchanged energy. *GR*'s own second-order clause excludes that. Only exactness is lost; the size is negligible.

**D. The theorem in §8.5 omits a premise** *(textual, certain)*. (U1) uses the first law and an entropy per mode. S1 to S4 contain neither, and line 684 calls the results unconditional. Lines 636 and 640 do name the inputs. Part (b) isn't affected, because H-count refers to the first law (58).

**E. An average isn't a response** *(argued)*. ε² = A/N defines the average area per mode. The calibration needs the entropy *gained* when the area grows. *GR* says so at 120, but 172 says the density follows from the definition.

**F. Is the slope at zero frequency exact on a lattice?** *(unresolved)*. Line 90 says that lattice corrections don't touch it. Lines 670 to 674 bound a shift of the temperature itself, up to (ε_lat κ/c²)²/9. Whether that shift goes away at zero frequency can't be decided from the text. If it stays, "one ħ for all horizons" holds only for horizons with κ far below c²/ε_lat. For a black hole of mass M the bound is σ/24 × (Planck mass/M)²: about 10⁻⁷⁷ for the Sun's mass, a few per cent at the Planck mass.

**Harmless after all:** the closed path through the scale separation (674), see `TABLES.md`, section 4. And no reader found an error in the algebra they checked: the area expansion, both curvatures, the α-vacuum slope, the dispersion bound.

# 5. Smallest sufficient sets

From `X/graph.py`. They say what the recorded arguments need, not what nature needs.

| Conclusion | Smallest sets |
|---|---|
| ħ of the probe, as in *GR* | first law · entropy change per area · J1 · shell weight · reversal symmetry · same transitions · H-slope (value) |
| the same, weakest known | first law · entropy change per area · weaker energy clause · any weight with the right odds · same transitions · H-slope (value) |
| the same, by the state | first law · entropy change per area · J1 or weaker · thermal emergent state · that state has the counted temperature |
| ε and l_p | add: one scale for probe and laboratory |
| S = A/(4l_p²) | add: η constant as the area grows, no added constant |
| one ħ for all horizons | ħ of the probe at each horizon · same η, c, G |
| exact line | thermal ratio over the whole connected spectrum · exactly linear entropy · same transitions |

**In every recorded route:** the first law, the entropy change per area, an energy clause, a thermal condition in frequency, and one identification of the two descriptions.

**Nowhere needed for ħ or the 1/4:** the lattice count, a finite total system, readback.

**The thermodynamic route to the 1/4** (dS = dE/T) isn't in this table.

**The 1/4 with errors allowed** *(Lean, `X/One.lean`)*: if the thermal slope is off by a factor f and the energy bookkeeping by j, the 1/4 survives exactly when f = j. So even a confirmed 1/4 wouldn't confirm each one separately.

# 6. The questions for the comparison

| Question | Answer |
|---|---|
| Conditions and reasons kept apart? | **Not consistently.** 90, 102 and "support" in 662 do; 104, 336, 338, 636, 648, 694 and 698 put them in one list |
| Roles of the named conditions | H-slope: required. H-balance: for the exact line. H-spectrum, H-Hawking, H-frame, boosts: reasons |
| Assumed twice under two names? | T_cl and β_E are one relation (58, 642). H-frame may repeat H-Hawking (i); the text doesn't settle it |
| Does weakening J1 change later conclusions? | No. It only allows more mechanisms |
| Is ħ brought in before it is calibrated? | Its **value**: no. Its **universality**: yes, at 94, openly but outside the lists |
| Existence, universality and value kept apart? | Partly. 94 joins the first two; 124 and 326 are clear on the value |
| Comparisons between horizons | 42 and 156 name the common constants; 56 doesn't. Comparison within one Λ and between different Λ is kept apart at 74 |
| Does one horizon become all horizons? | At 56, by leaving out "with the same ε²/σ, c and G" |
| Which conclusions share the calibration? | ε, the 1/4, the sizes in §6.3 and the Type II reading (174, stated) |
| Are the routes to ħ independent? | Weakly. Rate route and state route share the counted slope, the period and the matching |
| Checks given too much weight? | 174 is clear. G_eff = G (176), T_micro = T_cl (58) and the dimensional step (156) are restatements |
| Shell and maximum-entropy weights | Stated once (102), then passed over; see A |
| First order against exact | Kept apart in 66 to 72; lost at 86 and in the last sentence of 90 |
| Finite-horizon corrections | Compatible with the first-order claims, not with the exact line |
| Assumptions from outside these sections | first law, thermal periodicity, universality of the emergent scale, boosts (*Main*, *SM*) |
| What survives without the strong assumptions? | Without H-spectrum, H-Hawking, H-frame, boosts as separate conditions: everything at first order. Without reversal symmetry: with a two-state probe. Without the first law or H-slope: nothing |

# 7. Reconciliation with record 05

| Record 05 | Here |
|---|---|
| J1 sufficient, not necessary | not testable from the text; compatible. The weaker clause enters the table as an alternative |
| Finiteness not needed | V, blind: listed as a condition, not named among what the argument uses |
| ħ, ε, 1/4 are one relation | confirmed blind |
| Supports listed as conditions | confirmed blind |
| One ħ and equal η belong together | **compatible, limited to a connected range of areas and to one background.** V finds the forward half |
| Hidden weight is the open question | **confirmed blind and made precise:** it already appears *inside* *GR*, as a clash of two weights at one transition |
| Second-order conflict | confirmed blind in substance |
| Proposal to say "reversal symmetry not needed" | **narrower than it sounds:** with several levels the shell route needs it |
| **New here** | B, D, E, F and the silent passages in A |

**An expectation of the coordinator failed.** The sealed note said that *GR* never moves between the two weights without saying so. It does. The other seven control cases were classified as expected by all readers who treated them.

# 8. Lean and its limits

| File | Shows |
|---|---|
| `X/Weights.lean` | equal counts: ratio 1 with a fixed uniform weight, N_j/N_i on the shell; both at once only for N_i = N_j; odds r in the weight give ratio r |
| `X/One.lean` | ħ, cell size and 1/4 are equivalent for given constants; the 1/4 survives exactly when f = j |
| `X/Graph.lean` | the ten listed sets suffice and are minimal; no cycle among derivation steps; without the calibration no cell size, 1/4 or common ħ |

**Not in Lean:** that the table reads *GR* correctly; that the ten sets are all (enumerated by program); limits, infinite systems, thermal states; any physical premise. The first Lean version tried all sets at once and was stopped (`X/v1/NOTE.md`).

# 9. Criticism and corrections

P examined Q's findings and Q examined P's and the coordinator's table (`C/`). Both had shared findings with the other and said so. **Results:**
- P withdrew "genuine circular derivation" for the scale separation.
- Q showed five mistakes in the first table: equal η was missing for "one ħ for all"; constancy was demanded where the local value is enough; H-spectrum was used too generously; reversal symmetry was missing for several levels; the universal scale was missing. All are corrected.
- Q limited D to part (a). P limited B: among probes that meet the conditions at one horizon, a common scale is *derived*; it is assumed only beyond them.

**Final review.** Reader V, who hadn't written the report, checked it against the text (`K/FINAL.md`) and asked for seven corrections. All are made. The most important: the summary had claimed the 1/4 without naming the premise that thermodynamic and counted entropy are the same, and proposal 9 had been called a clarification although it adds a premise. V had seen the report by then, so this isn't a second blind check. V didn't run the programs or Lean.

# 10. Consequences for *GR*

- **No number and no status changes.** ħ, the 1/4 and the discreteness scale stay conditional, as *GR* says.
- **Explained:** how the three quantities hang together, why κ cancels, and that no lattice detail enters.
- **Conditional:** everything in physical units.
- **Not explained:** the first law, the thermal slope, the change of entropy with energy, and why both descriptions use the same weights.
- **Could be simplified:** the lists reduce to H-count, H-slope, one scale for all matter, and the condition in A. That condition replaces the symmetric rate ratio. H-frame, H-Hawking and local boosts move to the reasons.

# 11. Proposed changes of the text

**Nothing is adopted.** "R1" marks the five proposals of record 05.

| # | Place | Proposal | Kind |
|---|---|---|---|
| 1 | 684, 698 | (U1) needs S1 to S4 *plus the first law and an entropy per mode*; drop "unconditional" | necessary mathematical correction |
| 2 | 86, 90 | limit E = ħω + const to first order; the exact line would need an exactly linear hidden entropy, which the second-order clause (69) excludes (R1, no. 3) | necessary mathematical correction |
| 3 | 102 | say that the rate route uses the shell weights; H-shell can be dropped only with another bridge | correction of explanatory scope |
| 4 | 102 | "H-energy needs no separate name once H-slope includes the identification of the transitions" | correction of explanatory scope |
| 5 | 172 | the definition fixes the average density; the response is part of H-count | correction of explanatory scope |
| 6 | 90, 674 | exact slope only if H-slope is assumed exactly; through H-Hawking, up to a relative error of at most about (ε_lat κ/c²)²/9; whether the error vanishes at zero frequency is open | correction of explanatory scope |
| 7 | 338, 704 | a measured 1/4 would test the temperature and the first law, not the mode count | correction of explanatory scope |
| 8 | 104, 336, 648 | list "one scale for horizon probe and laboratory" | clarification of an existing assumption |
| 9 | 90, 94, 648, 694, 698 | state as a condition: the identified transitions, computed with the hidden weights that define the emergent description, have the energy slope β_E; whether this holds is open | **substantive scientific change, needs investigation:** a new explicit premise, used by the rate route, not shown |
| 10 | 56 | add "for horizons with the same ε²/σ, c and G" | clarification of an existing assumption |
| 11 | 104, 336, 338, 636, 648, 694, 698 | H-frame, H-Hawking and local boosts as reasons for H-slope, not beside it (R1, no. 2) | simplification of the premises |
| 12 | 638 | take readback (C4) out of the class, as 662 and 698 do | simplification of the premises |
| 13 | 58, 104 | finiteness, shell, uniform weight, reversal symmetry as *one sufficient route* (R1, no. 1) | simplification of the premises |
| 14 | 66, 104 | J1 is sufficient; name the weaker requirement (R1, no. 4) | simplification of the premises, after review of record 05 |
| 15 | 336 | H-frame is defined in §7.2 (488), not in §2.3 | optional improvement |
| 16 | 674 | condition (v): use a bound on ε that doesn't come from the calibration, or list it as assumed | optional improvement |
| 17 | 326 | the free parameter is ε/√σ, not ε | optional improvement |
| 18 | Prerequisites (ii) | whether the unique emergent description also covers the shell weight (R1, no. 5) | **substantive scientific change, needs investigation** |

# 12. Open questions and what to do next

| Order | Question | Gap |
|---|---|---|
| 1 | Which hidden weight is physical, and can it be the one that defines the emergent description? *High value.* | V17, V22 |
| 2 | One scale for horizon probe and laboratory | V19, V21 |
| 3 | Is the zero-frequency slope exact on the lattice? A bounded calculation could decide it. | V23 |
| 4 | What changes the count when the cut stays fixed? | V16, V20 |

**Recommendation:** decide first on proposals 1 to 8 and 10 to 12 as one small, reviewed change of *GR*. They need no new calculation. Proposals 9 and 18 belong with question 1, because they add or change a premise.

**For the owner's coordination:** question 1 concerns the weight that *Main* uses. No material of the other programme was opened. The overlap is recorded here as an open boundary only.

# 13. Resources and exposure

| | Limit | Used |
|---|---|---|
| Elapsed time | 45 min | about 19 min, from 05:18:57 UTC to the finished record |
| Participants | 5, coordinator included | 5: coordinator, P, Q, V, and one reader stopped after half a minute |
| At the same time | 5 | 3 |
| Computing | 120 s | about 97 s of processor time, 88 of them in the Lean run that was stopped |

P and Q served as critics, V as final reviewer. The workers wrote about 100,000 tokens; most of what they read came from cache. The system estimates US$2.13 for V, reading and review together. For P and Q no amount is shown; they used similar amounts, so about US$2 to 4 each. The coordinator's share is not included. These are estimates, not bills.

**The full replay of all records wasn't repeated,** because it would have exceeded the computing limit. The files of record 06 were replayed; those of 01 to 05 are unchanged since the last full replay.

**Exposure:** see section 2. No masked line, no neutrino value and no material of the other programme was opened. The separation is procedural, not technical.
