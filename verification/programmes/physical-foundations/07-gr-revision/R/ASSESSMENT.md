# RETURN

## Findings, most consequential first

| # | Line(s) | Text says | What the argument supports, and why | Kind | Smallest repair |
|---|---|---|---|---|---|
| 1 | 684, 698, 700 | "For any substratum S satisfying S1–S4, (U1)–(U3) follow" | S1–S4 don't suffice. U1 needs the first law dE = c²κ dA/(8πG). U1 and U2 need an entropy σ per mode; S3 supplies only an area per mode. U3 needs the two energy scales (M_Pl⁴ and H²/G). None is in S1–S4. | Missing premise | Add to the theorem: "with the horizon first law, a constant entropy σ per mode, and the two energy scales of U3 as inputs". |
| 2 | 102 (with 76, 86, 90, 104) | "H-shell is therefore not load-bearing here: the calibration needs only the scalar" β_E | The matching needs the classical *rate ratio* to have slope β_E, not only the number β_E. Line 86 gets this from N_i = Ω_H(E−e_i). That is H-shell as line 76 defines it, with weak coupling. Symmetric counting alone gives P_ij/P_ji = N_j/N_i; without N_i = Ω_H(E−e_i) up to first order, β_E does not enter. The later lists name no such condition. | Missing premise | Say that H-shell is needed to first order (ln N_i = const − β_E e_i + O(e_i²)), and add it to the lists. |
| 3 | 86, 90 | "Full H-balance is still required for the global statement E_n=ħω_n+E_0" | Even full H-balance does not give this exactly. From e_i = 0, the second-order clause gives ln R_E = −βE − βE²/E_dS. Equating with −τ_Kω gives E = ħω − (ħω)²/E_dS + …. The classical curvature remains when the frequency side is exact. Under the first-order clause its size is unknown. | Strength (mathematical) | "E_n = ħω_n + E_0 to first order; exact only if the classical log-ratio is also exactly linear." |
| 4 | 90, 102 against 104, 336, 648, 698 | "only the last is needed" against long lists of joint requirements | Line 90 uses β_E, the classical rate slope, and H-slope on identified transitions. Nothing else enters the algebra. H-frame, H-Hawking and local boost structure are reasons to expect H-slope; line 662 says they "support" the calibration. | Inconsistent list | Split every list: *used*: H-count, first-order shell, symmetric rate ratio, H-slope with identification. *Offered in support of H-slope*: H-frame, H-Hawking, boost structure. |
| 5 | 338, 704, 10 | "any measurement of a horizon's radiation would fix it directly" | A radiation measurement tests T = ħκ/(2πck_B). With the first law *assumed*, dS/dA = c³/(4Għ). This is the thermodynamic coefficient, up to a constant in S. It does not test the count: σ/ε² was set to this value by calibration and has no independent measurement. A black hole also needs its own conditions (336). A failure could mean a failed condition, not a failed conditional claim (704). | Explanation | "would test the thermal normalization and, given the first law, the coefficient; it would not test the mode count." In 704: "would test the claim together with its conditions". |
| 6 | 10, 26, 728 against 488 | "With the de Sitter temperature… gives the conditional scale a_0=cH/6" | Line 488 says that a_0 and v⁴ do not contain Step 1's ΔS, and use only c, H, G, M_B and the imported factor. So T_dS does not enter the value. A test of a_0(z) tests the scaling cH/6. It does not test T_dS, H-slope or the calibration. | Explanation / inconsistent | In 10, 26 and 728, say that the temperature and Q motivate the picture, and that the value follows from cH and the imported 1/6. |
| 7 | 102, 82 | "H-spectrum ⇒ H-balance ⇒ H-slope" | H-balance holds "over the finite frequency window the observer can probe", at positive ω. H-slope is a derivative at ω = 0. A window bounded away from zero does not fix it. H-slope also concerns the *same operational transition* as the classical count; neither H-balance nor KMS contains that. | Missing premise | Add "if the window reaches ω→0 with a smooth response, and on identified transitions". |
| 8 | 102 | "H-energy is redundant rather than open" | KMS gives a state ∝ e^{−τ_KΩ}. It says nothing about the classical thermodynamic energy. Agreement of the two generators needs the identification of transitions, which line 86 leaves as a "remaining qualification". | Missing premise | "H-energy is replaced by the identification of transitions in H-slope." |
| 9 | 638 against 662, 688, 694, 698 | "any finite deterministic substratum… and C4 (history readback)" | The class changes. Line 638 requires finite, deterministic and C1–C4. S2 requires only C1–C3. Line 694 admits stochastic dynamics. Line 662 says C4 is not a hypothesis. If 638 governs, the theorem does not reach the cosmological horizon, where C4 is "Not presently discharged" (52). | Inconsistent list | In 638, define the class by S1–S4. Drop C4 and "deterministic"; put finiteness in H-count. |
| 10 | 488 | "T_dS requires H-count" | T_dS = ħH/(2πk_B), with measured ħ, needs the frequency slope and E = ħω. H-count is needed only to equate it with T_cl and to express ħ through ε²/σ. | Listed but not used | Drop H-count for T_dS; keep it for the relation with ε. |
| 11 | 674 | "(iv) and (v) are discharged…; (i) and (ii) are open" | Condition (iii), adiabatic cutoff dynamics, gets no status. The support cited, "§4.1", is not in the §4 shown (320–328). | Inconsistent list | State the status of (iii); correct the reference. |
| 12 | 726 | "under the horizon, frame and detailed-balance conditions" | Local boost structure is missing; lines 10, 24, 26, 104, 336, 636, 648 and 698 have it. | Inconsistent list | Add it, or use the split of finding 4. |
| 13 | 704 against 338 | "a measured violation of the area theorem would challenge the classical horizon dynamics" | An evaporating black hole loses area. The burst that line 338 proposes as a test of 1/4 would itself be such a decrease, without challenging the classical dynamics. | Explanation | Add "in a regime where Hawking emission is negligible". |
| 14 | 50 | "A∼10^52 m² has order 10^122 modes" | With R = c/H ≈ 1.4×10²⁶ m, 4πR² ≈ 2.4×10⁵³ m². Then A/(4l_p²) ≈ 2×10¹²². An area of 10⁵² m² gives only about 10¹²¹. | Mathematical error (minor) | Write 10⁵³ m². |
| 15 | 326 | "one free geometric parameter (ε)"; "predictive content comes from the relationship ħ=…" | There are two undetermined quantities, ε and σ, and one relation. The same paragraph says that only ε/√σ is fixed. That relation is a calibration from measured ħ, so by itself it predicts nothing. | Explanation | "one free combination, ε/√σ, fixed by measured ħ". |
| 16 | 142 | "Part (b) can fail without (FVB)" | True for general updates, as the lemma is worded. But the example is not bijective: d = 1, 2, 3 all go to 0. | Correct but unclear | Add "the example is not a bijection". |

## Checked and found right

- **Calibration algebra** (94–97, 160–168, 324): (2πc/κ) ÷ [8πGσ/(c²κε²)] = c³ε²/(4Gσ). κ cancels. ε² = 4σl_p² and σA/ε² = A/(4l_p²) follow, and σ cancels. The linear coefficient is unaffected by second-order terms (90).
- **Schwarzschild–de Sitter** (60–74): the horizon root is r/R = 1 − δ − (3/2)δ², with δ = m/E_dS. The area factor is 1 − 2δ − 2δ². The first-law sign, s″ = −2β/E_dS, the shell exponent, 1/(2s_H) and −β(b+1/E_dS) are right. Along the Λ family the second derivative is +β/E_dS. The three strengths are ordered correctly, and first order is enough for the slope.
- **Deep-sector share** (58): the factor 1−δ.
- **Dynamical horizon** (56): 0.775 at Ω_m = 0.3.
- **Rate ratios** (82–92): time-reversed counting, the need for time-reversal-even states, the α-vacuum slope (1−r)/(1+r), and the two-gap example.
- **No-go** (100): the logarithm of a positive diagonal state is diagonal, so it generates no configuration dynamics.
- **Link count** (120, 176): mean link density 3/2, 6N₂ crossing links, ε² = (2/3)ε_lat², √6 l_p, and G_eff between (√3/2)G and (3/2)G.
- **Boundary lemma** (128–144): parts (a) and (b), the bound 2t/τ_BD, the countermodel's value 2 > 1, the bit example, and the linear-update dichotomy. Line 146 is right that the lemma does not bear on ħ.
- **Compatible Hamiltonians** (152): both invariances.
- **Dispersion** (664–673): the coefficient (1/24)(1/3 − Σn_i⁴), the range [−1/36, 0], 1 + 4q a²k², and the 1/9. The sizes 6×10⁻¹²² and 3×10⁻⁷⁷ are right.
- **Other scales**: mean ST density equals the critical density in three dimensions; r_M = √(6GM_B/(cH)).

## Undecided

- Whether H-count, H-slope or the identification of transitions holds for any actual update.
- Whether H-count is meant to contain the first-order shell statement. If so, finding 2 becomes one of wording: line 102 would still need changing.
- The imported results: phase-locking, closure theorem, Schützhold–Unruh bound, Verlinde's factor, custodial running, and all observational significances.
- The rest of the a_0 derivation, which is left out. Finding 6 relies on line 488's own description.

## Exposure

Nothing besides BRIEF.md and TEXT.md told me anything about this manuscript or an assessment of it. I saw only the repository name, the account's email address, and the messages that set this task. The calculations were done by hand.

**Not read closely:** the literature claims in 178, the running and threshold details in 674, the infinite-sector hypotheses in 148–154, and the framework summaries in 20, 30 and 730.
