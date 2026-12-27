# Report: which conditions does the calibration of ħ need?

27 December 2026. Round 1, authorized by the owner on [#1068](https://github.com/amaybaum/incompleteness/issues/1068). No premise, manuscript or claim changes here. No literature search.

**Status words:** *proved* (on paper) · *Lean* · *computed* · *argued* · *known* (already in the papers, in records 01–04 or in textbooks). The first law of horizons and thermal horizon states are taken from textbooks, as *GR* does. All workers belong to one AI family. **There is no outside confirmation.** "New" means only: not in the material we read.

**Symbols.** e: energy step of a probe. ω: its frequency. β: how much hidden entropy a unit of energy is worth at the horizon. τ: slope of the rate ratio in frequency; 2πc/κ if the horizon is thermal. η = σ/ε²: entropy per area. κ: surface gravity.

# 1. Summary

**Does the calibration rest on fewer conditions than *GR* lists? The list gets shorter, but its unexplained core doesn't.**

- **Not needed, new in this round:** a finite total system; reversal symmetry, for a probe with two states; reversal-even states; an interior that takes no energy.
- **Only reasons for H-slope, known from record 01:** H-frame, the H-Hawking conditions and local boosts, on exact de Sitter for free fields.
- **Still needed and not derived from OI:** the horizon first law, the link between counted entropy and exchanged energy, and H-slope (the horizon responds thermally at low frequency). **H-slope is as strong as the result itself:** once the counting side is given, it holds exactly when ħ comes out right.

**What forces one ħ for all horizons? There are two routes, and neither comes from OI.** Either every horizon has the same entropy per area, or matter keeps one ratio of energy to frequency wherever it is used. Given thermal horizons and right energy bookkeeping at each, either one implies the other. Entropy is then proportional to area, up to a constant.

**A more fundamental question that we had overlooked:** which statistical weight on the hidden states is the physical one? The same law can keep different weights, each with its own temperature. So the law alone doesn't choose one.

# 2. Discoveries, in order of weight

*Three words used below.* **Thermal:** steps up and steps down in energy differ by the factor that belongs to the horizon's temperature. **Energy shell:** all states with one fixed total energy. **Weight:** how much each hidden state counts in averages.

## D1. The energy clause J1 is sufficient, not necessary *(proved; example computed)*

J1 says that the mass seen at the horizon changes by exactly the energy exchanged. The value of ħ needs less: **the whole hidden entropy must change by β₀ per unit of energy, wherever that energy goes.** Here β₀ = 8πGη/(c²κ). If the horizon books only the share k of the energy, the requirement is

> k + (entropy gained by the other hidden parts per unit of exchanged energy) / β₀ = 1.

J1 is the case k = 1 with nothing elsewhere. **Heat sharing** is another: the rest goes to hidden parts in equilibrium with the horizon. *GR*'s factor 1 − δ is right for its own case, where the missing share carries no entropy.

**Limit:** "= 1" presupposes the right first law and H-slope. It isn't shown that an OI law meets the weaker clause either. Equilibrium with the horizon is an assumption of its own. *Origin:* the investigator's formula and theorem contradicted each other; the critic found it and gave the corrected form.

## D2. One portable probe ties universality, thermality and the count together *(proved; algebra for two horizons in Lean)*

At every horizon e/ω = c³f/(4Gη j), where f is the thermal factor (1 if H-slope holds) and j the energy factor (1 under J1). κ and the clock cancel. So, **of these three, any two give the third** (with j = 1):

1. η is the same at all horizons;
2. H-slope holds at all horizons;
3. matter has one ratio e/ω, equal to c³/(4Gη).

Two uses:
- **With one count, H-slope at a single horizon is enough.** The probe carries it to the others. The first law and the energy clause are still needed at each.
- **With H-slope everywhere, the area law is forced:** s = ηA + constant. A term b·ln A is excluded, unless f or j varies to match it.

**This exchanges premises; it doesn't save any by itself.** The second use needs H-slope and the energy clause at every horizon, for black holes also one common speed. "Portable" has content of its own only as a statement about matter away from horizons. Three workers found the core separately, one of them without any hint.

## D3. The hidden weight is a separate choice *(proved by example; the reading of* GR *argued)*

- For a two-state probe, any weight that the law keeps gives: **rate ratio = odds of the two states** *(flows in Lean)*. In the proof, a kept weight with the right odds can stand in for finiteness, the energy shell, uniform weighting and reversal symmetry. **It names those odds; it doesn't explain them.**
- **The same law can keep a weight for every temperature.** An infinite, one-to-one example does this exactly. A second example isn't one-to-one. It shows the ratio only: no energy passes to a horizon there. So law, cut and count don't fix the temperature.
- **Uniform weight on all states of a product system gives ratio 1**, that is infinite temperature, for a two-state probe and any one-to-one law. *GR* §2.3 already says this for a law read directly off a closed unitary; the extension to every one-to-one law with uniform hidden weight wasn't there. In our small model each inner energy shell is thermal and the mixture still gives 1.

***GR* names most of this:** it restricts to a shell (§2.3), says that shell weight and fixed prior differ, and leaves the choice of the slope open. **What we didn't find there:** its prerequisite (ii) gives a unique description for the weight of maximal entropy. That doesn't automatically cover the shell weight on which the thermal side rests.

*A possible way out (argued):* if the total states obey a gravitational constraint that ties the horizon area to the visible mass, the uniform weight on the *allowed* states is already thermal. This assumes the energy link (J1) in another form.

## D4. At second order, three statements exclude each other *(proved three times separately; coefficients in Lean)*

These can't all hold for a horizon of finite size:
1. an exactly thermal rate ratio (H-balance);
2. E = ħω + constant;
3. *GR*'s second-order energy clause.

*GR* §2.3 says that full H-balance "is still required" for 2. With 3 it instead rules 2 out at second order. What fits is ln R = s(E − ħω) − s(E): the horizon's own change must be counted. For energies near the horizon's temperature the size is about 10⁻¹²²; it grows with the energy. **ħ and the 1/4 aren't affected.** *GR* already says that finite-size corrections change the second coefficient. What we didn't find there is that its sentence on full H-balance then fails. The form is known from textbook treatments of tunnelling.

## D5. Rotating horizons extend the calibration to angular momentum *(proved; algebra in Lean)*

If the rate ratio of a rotating horizon depends on ω − nΩ (n: winding number of the wave, Ω: rotation rate) and equals 1 at ω = nΩ, then a probe used at two such horizons with different Ω obeys **e = ħω and ℓ = ħn with the same ħ**. This needs one further input: waves with n = 0 carry no angular momentum. Three rotation rates do without it. Clock, axis and angle must be matched between the horizons, and the horizons must be large.

This is a consistency result: the thermal response already uses the same rotation for wave and charge. **It adds a demand:** a law must book angular momentum at the horizon as well as energy. A cubic lattice doesn't conserve it exactly.

## D6. Smaller results

- **A literal link count isn't a function of area** *(computed exactly)*. A slight deformation of the sphere of the form n₁⁴+n₂⁴+n₃⁴ leaves the area unchanged at first order and changes the number of crossed links by 0.3 of the deformation. *GR* already says that the link count isn't the change in an exchange. Nothing in the lattice yet supplies a dependence on area alone.
- **Comparing empty de Sitter horizons of different Λ tests nothing at leading order** *(proved, given limits)*. One background with a black hole tests a whole function.
- **Smoothness below one mode** can follow if modes have slightly unequal prices *(proved in a model)*.

# 3. The conditions, one by one

**N** needed in this argument · **S** sufficient, stronger than needed · **R** only a reason for another condition · **–** not used · **U** unresolved.

| Condition | ħ exists | ħ universal | Value of ħ | 1/4 | What suffices instead, or what fails without it |
|---|---|---|---|---|---|
| Exact de Sitter horizon | S | S | S | S | a stationary horizon with one κ in first law and period; expanding universe: U |
| First law, form | S | N | N | N | that a common ħ needs only the form is *known, record 03* |
| First law, constant with G | – | – | N | N | other gravity theories |
| Finite total system | S | S | S | S | finite weight of the compared states |
| Conserved energy shell | S | S | S | S | the right odds in a weight that the law keeps |
| Uniform weighting | S | S | S | S | the same |
| Entropy σA/ε² | S | exchangeable (D2) | N, only η | – locally; N for S = A/4l² | s′(A) exists and isn't zero |
| σ and ε separately | – | – | – | – | needed only to interpret ε |
| Total hidden entropy change per unit of energy (D1) | N, not zero | N, same combination | N, = β₀ | N | J1 or heat sharing. Without any link the slope is zero |
| Silent interior | S | S | S | S | an interior in equilibrium with the horizon |
| Entropy depends on the state | N | N | N | N | fixed count: slope zero *(known)* |
| Smoothness below one mode | N in effect | N | N | N | D6 |
| J1, first order | S | S | S | S | D1 |
| J1, second order or exact | – | – | – | – | only for finite-size corrections and exact spectra |
| Symmetric detailed balance | S | S | S | S | not needed for a two-state probe; with several levels, reversal symmetry or an asymmetry that vanishes at first order |
| Reversal-even states | – | – | – | – | sum over reversed pairs |
| One-to-one law, linearity | – | – | – | – | but uniform weight on a finite set is kept only by a one-to-one law |
| H-slope | S | S, or exchangeable | N | N | equivalent to the result |
| Same events, one clock | N | N | N | N | counting a click twice doubles ħ |
| H-frame, H-Hawking | R | R | R | R | reasons for H-slope *(known, record 01)* |
| Local boosts | R | R | R | R | *known, record 01*; black holes and interacting fields: U |
| H-state, H-spectrum | R | R | R | R | imply H-slope |

**"N" is relative.** Two errors can cancel: factors for the thermal slope (f), the first law (p), the energy booked and the entropy per area only have to combine to 1. **So measured values of ħ and G can never confirm these conditions one by one.** For most entries N, `D/FIRST.md` gives a failing case with the others held fixed. For smoothness the slope is then undefined. For the form of the first law no separate case was built.

**Removing a name isn't removing its content.** H-Hawking disappears from the list because its infrared content *is* H-slope. By contrast, total finiteness, reversal symmetry and the silent interior lose real content.

# 4. Four separate conclusions

| | What it needs |
|---|---|
| **An action scale exists** | both slopes exist and aren't zero, for the same events on one clock |
| **It is universal** | a constant combination of the factors at every horizon; a portable probe turns this into one statement about matter |
| **Its value c³ε²/(4Gσ)** | first law with its constant, total hidden slope β₀, H-slope. Only η = σ/ε² enters |
| **The 1/4** | first law, H-slope and the right energy bookkeeping. **The count drops out**: this is Hawking's temperature plus the first law *(known, GR §5)*. The formula S = A/4l² also needs the area law and a constant equal to zero |

**No independent confirmation is hidden here.** ħ, ε/√σ and the 1/4 are one relation, not three tests *(known)*. OI's own contribution would be to derive the entropy per area, the energy bookkeeping or H-slope. None is derived yet.

# 5. Converse and compensation

- **Forced by one ħ alone:** only that (energy factor) × s′(A) / (thermal factor) is the same at all horizons.
- **Forced in addition, if the factors are constant and the count is one function of area:** s = ηA + constant, on a connected range of areas.
- **Never forced:** the number 2π, the size of η, or the constant.
- **Within one universe** (fixed Λ), a probe can visit a black hole and the cosmological horizon. For the area law it must also keep its ratio when the masses change; at one mass a counterexample exists. **Between universes** of different Λ nothing travels. Equality there is a postulate about constants.
- **Compensation:** a common factor in both slopes is a change of clock and has no physical content. On a fixed clock it is a real cancellation: a non-thermal state matched by a different count, for instance. **We found no principle that forces such a cancellation.** The nearest thing to a common mechanism is D3: both slopes describe the odds of one weight.

# 6. Finiteness and the other retired premises

| Retired premise | Needed? | Where it entered |
|---|---|---|
| Finite total system | **No** *(proved; exact infinite examples)* | it made uniform weights possible and turned β into a count |
| Fundamental reversibility | **No** for the ratio of a two-state probe | it kept the uniform weight. Another kept weight can take its place |
| Microscopic linearity | **No** | nowhere |

**What replaces finiteness:** the law keeps a weight in which the compared states have finite shares, and the horizon's entropy changes by a finite amount. A finite horizon area alone isn't enough, because it doesn't fix the weight. **Equal but infinite weights don't work:** then the flows up and down can differ.

**The price:** without a finite count, β becomes a property of the chosen weight. That leads straight to D3. (*GR*'s Appendix B already treats hidden sectors of any size for the *visible transition data*. That is a different question from the energy count.) A horizon that only grows has no kept weight; the argument then doesn't start.

# 7. Discovery inventory

| Lead | Found by | Outcome |
|---|---|---|
| Uniform hidden prior can't be thermal | explorer | downgraded by the explorer; kept as D3 |
| Shared probe; area law; 1/4 without a count | explorer, critic, coordinator | D2 |
| σ = ln q | explorer | **fails** as a consequence of H-count, which leaves a constant free; holds only if that constant is zero |
| Moving horizon changes the link count at order v²/c² | explorer; used by the investigator | **withdrawn**, with a number that the investigator built on it: the flat area shrinks just as much |
| Total hidden slope, heat sharing | investigator, critic | D1 |
| A thermal period that follows the horizon makes E = ħω consistent at all orders | investigator | **narrowed**: consistent, not derived |
| Spreading the total energy over many shells to get smoothness | investigator | **failed**: it smooths populations, not rates |
| One ħ for all symmetries of one de Sitter space | investigator | idea only; works for short waves |
| Weight on the horizon's own energy levels | explorer | idea, not pursued |
| Adding many copies turns H-slope into E = ħω at all frequencies | explorer | holds if "one function for all matter" is assumed |
| Whole modes: no slope at small frequency | explorer | core known (record 04) |
| Finiteness, reversal, silent interior | investigator | section 3 |
| A ladder probe needs no reversal symmetry | investigator, explorer | **narrowed**: two levels, or a single step |
| Unequal mode prices give smoothness | investigator | D6, in a model |
| Link count and shape | coordinator | D6 |
| Rotation | coordinator, corrected by the investigator | D5 |
| Second-order conflict | explorer, critic, coordinator | D4 |
| Horizon temperature × entropy gives the critical density; Page time; heat engine between horizons | explorer | restatements, dropped |

The coordinator's sealed expectation is in `CO/EXPECTATION.md`. It had D2 and D4 and the two-state result. It didn't have D1, D3 or D5, and it wrongly held that J1 couldn't be weakened.

# 8. Evidence

| Finding | Proof on paper | Lean | Reviewed by a non-author |
|---|---|---|---|
| D1 | `Y/REVIEW-2.md`, `D/FIRST.md` P4 | no | the coordinator (`X/own.py`) and the final reader derived it again |
| D2 | `X/PROOFS.md` X2, `Y/OWN.md` T1–T5, `E/FIRST.md` 2 | `X/Cal.lean`: two horizons, products only | yes, narrowed |
| D3 | `E/DEEP.md`, `X/PROOFS.md` X1 | `X/Cal.lean`: equal flows for any map | yes, narrowed |
| D4 | `X/PROOFS.md` X5, `Y/OWN.md` T6–T7, `E/FIRST.md` 5 | `X/Cal.lean`: coefficients | yes |
| D5 | `X/PROOFS-2.md`, `D/DEEP.md` | `X/Rot2.lean`: two horizons; `D/Rot.lean`: three | yes, corrected |
| Finiteness, reversal | `D/FIRST.md` P1–P3 | `D/Rev.lean`: pairing of steps | yes, narrowed |
| D6 | `X/shape.py`, `D/DEEP.md`, `D/FIRST.md` P8 | no | yes |

**Main Lean statements:** `two_state_balance`, `three_state_current` (a loop breaks the balance), `portable_forces_count`, `one_slope_suffices`, `second_order`, `no_common_law`, `rotation_splits`, `two_rotations_reflection`, `three_rotations`, `two_not_enough`, `rev_pair`.

**Not in Lean:** functions of area and their integration, the step from equal flows to probabilities and slopes, the first law, thermal states, expansions in the energy, and every physical reading. All Lean files use only `propext`, `Quot.sound` and `Classical.choice`.

# 9. Criticism and corrections

The critic first worked alone and then wrote two reviews with 12 required corrections. A final reader who had taken no part found three of them only partly followed and asked for 11 corrections in this report (`K/READING.md`). All are made. The numbered corrections there refer to the draft. Original files stay as they were; `X/CORRECTIONS.md` lists the changes to the coordinator's proofs. The main ones: J1 isn't necessary; the area law isn't a net saving; one mass isn't enough; the claims on σ and on moving horizons fall; the choice of weight is an open point that *GR* partly names, not a contradiction.

**Remaining difference:** the explorer calls the choice of weight the central question. The critic sees a known open point, sharpened. We report it as the most useful next question, not as an error in *GR*.

# 10. What it means for *GR*

- **No main number and no status changes.** ħ, the 1/4 and the discreteness scale stay conditional. The accepted reading stands: J1 was part of H-count all along.
- **The area law** and a common ħ are two sides of one condition, given thermal horizons and equal bookkeeping.
- **Dark energy and vacuum energy (§§6, 7):** nothing changes. They compare different backgrounds, for which one ħ is a postulate at leading order.
- **Closure argument (§4):** unchanged; still one relation.

**Proposals only, nothing adopted:**
1. §2.3: list total finiteness, shell, uniform weight and reversal symmetry as *one sufficient route*, not as requirements.
2. §§2.3, 5, 8.5: call H-frame, H-Hawking and local boosts reasons for H-slope on exact de Sitter. *(Known from record 01.)*
3. §2.3: limit "full H-balance is still required for the global statement" to first order.
4. §2.3: say that J1 is sufficient and name the weaker requirement (D1).
5. Prerequisites (ii): say whether the unique description also covers the shell weight.

# 11. Next steps, by expected value

| | Question | Why | Needs |
|---|---|---|---|
| 1 | **Which weight on the hidden states may an embedded observer use, and does a gravitational constraint choose it?** | decides whether β can come from OI at all | your decision: it touches *Main* and perhaps the quantum programme |
| 2 | **Can a local law meet the weaker energy requirement (D1) although it fails J1?** | the most direct new chance on the oldest gap | belongs with the reserved question on position-dependent energy |
| 3 | A count that depends on area alone, not on shape or direction | D2 and D6 demand it | a bounded paper study |
| 4 | The five text proposals | cheap | a manuscript decision |
| 5 | Rotating horizons in more depth | a second demand on any law | later |

# 12. Round 2, reassessed

**Still useful, but smaller at first.** Record 01 found no circle in *GR*. This round suggests that its bigger issue is long lists that mix requirements with reasons, and results that share one hidden assumption.

- **Start with *GR* §§2–5 and 8.5 only**, then decide on *Substratum* and *SM*.
- **Eight labels:** genuine circle, stated condition, independent assumption, consistency check, alternative route, redundant premise, shared hidden assumption, conclusion stronger than its premises.
- **No single pass mark for agreement.** Every disputed dependency that matters is decided on its own or left open.
- **Blindness:** this report now names expected answers for *GR*. The readers must not see it, this folder or the pull request before their returns are frozen.
- **Controls:** J1 as a stated condition; H-frame as a reason; "ħ, ε/√σ and 1/4" as results with one shared assumption.

# 13. Resources and exposure

| | Limit | Used |
|---|---|---|
| Elapsed time | 45 min | about 20 min, from the start to the finished package |
| Workers, coordinator included | 5 | 5: explorer, investigator, critic, final reader, coordinator |
| Computing for the research | 240 s | about 17 s, of which Lean 14 s |
| Replay of all five records (check of the package) | in the same limit | twice, about 15 s on four cores each, at most 122 s of processor time |

One Lean run failed (`X/run1-failed.out`) and was corrected. Very short text searches weren't timed. The four other workers together wrote about 130,000 tokens and read about 7.8 million, most of it from cache. That is the system's count, without the coordinator's share. **The cost in money can't be read from here.** Unused resources don't carry over.

**Exposure.** No closed content was met. A search of the research guide for this programme's name also showed the coordinator one paragraph on the status and effort split of the quantum investigations. It holds no scientific finding; nothing was used or passed on. The critic's search in *GR* showed cut-off lines outside the first reading range; unused. The workers were separated by instructions, not by technical barriers.

# 14. Preservation

Everything is on the draft pull request [#2062](https://github.com/amaybaum/incompleteness/pull/2062) in this folder: plan, sealed expectation, first returns, choice of leads, proofs, programs, Lean files, both reviews and the final reading. Nothing is merged.
