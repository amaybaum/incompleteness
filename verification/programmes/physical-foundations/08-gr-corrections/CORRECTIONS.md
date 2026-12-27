# Six corrections in *GR* with the matching passages of the book

**Goal link:** [#1067](https://github.com/amaybaum/incompleteness/issues/1067), [#1068](https://github.com/amaybaum/incompleteness/issues/1068). Branch `revision/gr-corrections-1067-20261227`. It builds on [#2065](https://github.com/amaybaum/incompleteness/pull/2065), which is on main (merge commit `042fdfeb112bd2232ababa96c4a95cda94954a27`).

**Standing.** Accepted by the owner, with version A of section 3, and on main since 27 December 2026 (merge commit `fd12f9fd654b5f058d2cf5cc433230a27fefd774`). Author and readers belong to one AI family; there is no outside confirmation.

# 1. The corrections

| Line in *GR* | What was wrong | Correction | Effect on results |
|---|---|---|---|
| 50 | horizon area "10⁵² m²" | A = 4π(c/H)² ≈ 2 × 10⁵³ m² | none: the number of modes, about 10¹²², was already right |
| 160 | two scope limits were called load-bearing without saying for what | they limit the grounds for H-slope and the reading of T_Q as a temperature. The calibration needs H-slope, not the KMS property. The support from H-Hawking is approximate | none |
| 326 | "one free geometric parameter (ε)"; the relation for ħ called predictive | two undetermined quantities, ε and σ. The measured ħ fixes ε/√σ = 2 l_p, neither alone. The relation is a calibration | **weaker:** the relation is not counted as a prediction |
| 488 | the temperature of the horizon was said to need every condition of the calibration | see section 2 | **fewer** conditions for the temperature, the same for its identification with the boundary count |
| 638, 648, 694, 698 | the class was finite and deterministic in one place and any S1–S4 system in others; stochastic dynamics was given as an example of nonlinearity | see section 3 | none for OI's own class |
| 704 | any violation of the area theorem would count against the framework | only where the theorem's hypotheses hold and Hawking emission is negligible | **narrower** criterion |

**22 changes in all**, 16 in *GR* and 6 in the book: [CHANGES.md](CHANGES.md). No formula, number other than the area, or prediction changes. No premise is added.

**Check of line 50.** For H between 67 and 73 km/s/Mpc, A lies between 2.4 and 2.0 × 10⁵³ m² and A/(4 l_p²) between 2.3 and 1.9 × 10¹²². The old value is close to (c/H)² without the factor 4π. It is used nowhere else in the papers and chapters searched.

# 2. Line 488: what the temperature needs

| Statement | Needs |
|---|---|
| Reading T_dS as the temperature of a reservoir that supplies heat (Step 1) | in addition the assumption that the boundary is such a reservoir. Line 490 already says so |
| T_dS as the temperature of the emergent description, k_B T = ħ/τ_K with the measured ħ | H-slope and the universal action scale. H-frame, H-Hawking and local boosts support H-slope |
| Thermal behaviour at finite frequencies | H-balance |
| T_dS equals the classical temperature of the boundary count | in addition H-count, the symmetric rate ratio, shell weights to first order |
| The displaced entropy is entropy of the boundary count | H-count |

The sentence on where T_dS is evaluated is corrected too: Step 1 uses the temperature at H₀; Step 2 and the redshift extension use the rate H, as line 532 already says.

# 3. Lines 638 and 694: which class of systems?

Main says "any finite deterministic substratum" in line 638, but the theorem in line 698 covers any system satisfying S1–S4, and line 694 admits stochastic dynamics.

| Property | Part (a) | Part (b) |
|---|---|---|
| Finite number of boundary modes | needed (S3) | needed |
| Finite total system | not needed | needed through H-count, as it is defined |
| Determinism, bijection | not needed | not needed as such. They don't give the symmetric rate ratio alone: the cycle 1→2→3→1 is a bijection, but 1→2 has no reverse |
| Time-reversal invariance with even coarse states | not needed | one way to the symmetric rate ratio |
| Linearity | not needed | not needed |

Stochastic and nonlinear are different things: a deterministic rule can be nonlinear, and a stochastic one can be linear on probabilities.

**The scope was put to the owner, who accepted version A on 27 December 2026.** Kept with it: part (a) doesn't need fundamental determinism or a finite total system; part (b) keeps the finite system and the conserved energy shell through H-count as it is defined; stochastic and nonlinear are different; the symmetric rate ratio must be shown wherever the microreversibility argument doesn't apply. The whole calibration isn't claimed for arbitrary infinite or stochastic systems.

| Version | What the paper then claims |
|---|---|
| **A, in this draft:** any system satisfying S1–S4, deterministic or not | what the theorem in line 698 already claims; OI is one example. Part (b) for other dynamics holds only if its conditions are shown for them. No such stochastic example is given |
| **B:** only finite deterministic systems | also consistent, but it claims less than the argument supports, and lines 694 to 700 and chapter 9 would have to be narrowed. It would make finiteness and determinism look necessary, which the owner has retired as general assumptions |

B's judgement: for the theorem, version A is a repair of a contradiction, since lines 656, 694, 698 and 700 already claim the wider class; it is still a choice of scope. No number or prediction depends on it.

# 4. Independent assessment and review

The author's draft was written and its checksum fixed (SHA-256 `4032ac63169cca1184f953f4b55831c6de1109cadef5bbc6f6fc5fd89d6cc2ad`) before the reader's assessment was opened. A fresh reader (B) worked in a separate session, with the text and a [neutral brief](R/BRIEF.md) that named the lines but no expected fault. B knew the repository's name and had only a vague idea of its subject from training. The assessment was saved unchanged before the draft was shown: [ASSESSMENT.md](R/ASSESSMENT.md), SHA-256 `0d4410ae501b46acb71a1861e5114a54a9b7c67ae16d8ffa3e6f4558517e5fe3`.

| Line | Agreement | Taken from B |
|---|---|---|
| 50 | the same area | the formula in the text |
| 160 | the same | "approximately", as line 674 says |
| 326 | the same | the calibration predicts no number unless ε or σ is known |
| 488 | B found two readings, a detector temperature and a temperature of the shell | both are now kept apart; H-balance for finite frequencies; the wrong place of H₀ |
| 638, 694 | the same | bijection alone doesn't give the rate ratio, with the three-cycle; the matching words in 648 and 698 |
| 704 | the same | the clause on what a test of 1/4 would test |

**Review of the draft.** B required seven corrections ([REVIEW.md](R/REVIEW.md)). All are made: the book no longer lists supports as requirements; the reservoir assumption, already in *GR* line 490, is named among the conditions; the draft's claim that OI's lattice is an example of the class is out; nonlinearity is kept apart from A2–A4; the condition on the rate ratio now refers to the derivation in §2.3; the cosmological horizon is added in line 704; the book ties the results to the conditions. B then read the final wording: all seven rightly made, no error, no new premise, no stronger claim; accept. Three optional suggestions are made; the fourth, on 0.775, is outside the authorization (section 6).

# 5. Effect on the scientific conclusions

- The calibration of ħ, the cell size and the 1/4 keep their formulas, numbers and conditional status.
- The dark-sector account keeps its conditions. Only their assignment to the single steps is more exact.
- No claim is promoted. The open question which hidden weights are physical is not touched.

# 6. Not done

| Place | Point |
|---|---|
| *GR* 10, 26, 728 | a test of a₀ doesn't test the de Sitter temperature |
| *GR* 674 | condition (iii) of H-Hawking has no stated status; its reference to "§4.1" can't be traced |
| *GR* 142 | the counterexample isn't a bijection |
| *GR* 56, 488 against 532 | 0.775 belongs to Ω_m = 0.30; line 532 uses 0.315, which gives 0.764 (found by B) |
| *Structure* 450, *SM* 1474 | they name the longer list of conditions. Not false, but they don't separate requirements from grounds |
| proposals 9 and 13 to 18 of [record 06](../06-gr-dependency-audit/REPORT.md) | deferred. The first half of 17 is covered by line 326 here |

The gaps V17, V19 and V21 to V23 in [SUPPORT.md](../SUPPORT.md) stay open.

# 7. Checks

Passed on the final text: history narration, repeated paragraphs, withdrawn claims, stale builds, placement of files, the audit census, the kernel text guard, both builds. No guard or census entry is changed. One stored check result was regenerated with its own tool: `sc42-integration-result.json` in the Bell audit quotes the beginning of every changed book line, and three of those lines changed here. Its verdict stays "PASS". No proof system was used; the corrections need only elementary algebra.

# 8. Open points and their kind

None of these is changed here. Each stays open in the issue named, except where [record 09](../09-gr-closing-text/CLOSING.md) settles it. V numbers are those of [SUPPORT.md](../SUPPORT.md), proposal numbers those of section 11 of [record 06](../06-gr-dependency-audit/REPORT.md).

| Where | Open point | Kind | Issue |
|---|---|---|---|
| *GR* 142 | The counterexample isn't a bijection | mathematical correction | #1067 |
| *GR* 10, 26, 728 | A test of a₀ isn't a test of the de Sitter temperature | explanatory clarification | #1067 |
| *GR* 674 | Condition (iii) of H-Hawking has no stated status | unresolved scientific obligation | #1068 |
| *GR* 674 | Its reference to "§4.1" can't be traced | editorial inconsistency | #1067 |
| *GR* 56, 488 and 532 | Ω_m = 0.30 in two places, 0.315 in the third | editorial inconsistency | #1067 |
| *Structure* 450, *SM* 1474 | The longer list of conditions doesn't separate requirements from grounds | explanatory clarification | #1067 |
| Proposals 9, 18 | State the hidden weights behind the identified transitions as a condition; whether one emergent description covers the shell weight | unresolved scientific obligation | #1068 |
| Proposals 13, 14 | Present the present route and J1 as sufficient, not necessary | explanatory clarification | #1068 |
| Proposals 15, 16, 17 | Where H-frame is defined; a bound on ε that doesn't use the calibration; the free ratio ε/√σ (done in part by #2066) | explanatory clarification | #1067 |
| V17, V22 | Which hidden weight is physical, and why the same weight holds on both sides of "the same transitions" | unresolved scientific obligation | #1068 |
| V19, V21 | One ratio of energy to frequency for all matter and all horizons | unresolved scientific obligation | #1068 |
| V23 | The thermal slope at zero frequency on a lattice | unresolved scientific obligation | #1068 |
| Correspondence of the counted and the emergent transitions and generators | Assumed on identified transitions, not derived | unresolved scientific obligation | #1068 |
