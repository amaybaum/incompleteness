# Review of the first draft by reader R, word for word

Reviewed text: first draft, commit `93a245c92dc88293c0d823f435391e76db5fe955` of #2065. Change numbers refer to [CHANGES-DRAFT1.md](CHANGES-DRAFT1.md).

## REQUIRED

**R1 (changes 20, 28).** Line 104 lists the shell weights; the formal statements don't. By line 102, symmetric counts alone allow ratio 1. Replace "H-slope holds on identified transitions at its horizon" in both by:
> H-slope holds at its horizon on identified transitions whose counts are, to first order, the shell weights of §2.3

This is no new premise; line 86 already uses it.

**R2 (change 23).** The first new sentence is false alone, for the same reason. Replace it by:
> The symmetric detailed-balance ratio, with the shell weights to first order and H-count, gives the classical shell slope.

**R3 (changes 25, 28, 42).** dS = σdA/ε² also needs ε² constant as the area changes. That is P5's own point, but it is missing from U1, and H-count enters only in (b).
- 25, replace "a constant entropy σ per counted mode for (U1) and (U2)" by:
> an entropy $\sigma$ per counted mode for (U1) and (U2), with $\epsilon^2$ and $\sigma$ unchanged as the area changes for (U1)
- 28, replace "a constant entropy σ per counted mode" by:
> an entropy $\sigma$ per counted mode, with $\epsilon^2$ and $\sigma$ unchanged as the area changes,
- 42, replace "a constant entropy per mode" by:
> a constant area and entropy per mode

**R4 (change 8).** Sign, order and size are right: s_H(E)−s_H(E−e) = β_E(e+e²/E_dS). But "this is" equates a dimensionless quantity with an energy. The stated size also holds only under the second-order clause; with m(e)=e+be², b is free. And line 672 has ≲, not "at most". Replace the two sentences from "Under the second-order" to the end by:
> Under the second-order energy clause, division by $\beta_E$ gives $e_n+e_n^2/E_{\rm dS}+O(e_n^3)=\hbar\omega_n$, a relative correction of order $\hbar\omega_n/E_{\rm dS}$; the first-order clause does not fix its size. The relation $E_n=\hbar\omega_n+E_0$ therefore holds to first order, and would be exact only for an entropy exactly linear in the exchanged energies.

Replace "of at most" by "of order at most".

**R5 (changes 17, 38).** A radiation measurement tests the temperature. The first law is used to infer the coefficient, so it is not tested.
- 17, replace "It would test the temperature normalization and the first law." by:
> It would test the temperature normalization; the first law is assumed in the inference.
- 38, replace "It would test those two, not the mode count." by:
> It would test the temperature normalization, not the first law or the mode count.

Change 30 may stay: a direct test of the coefficient tests both jointly.

**R6 (line 102, last sentence; no change number).** The revision puts the identification of transitions inside H-slope. The chain then claims that H-spectrum implies that identification. Replace the bold sentence by:
> **H-slope is the one load-bearing state condition. On identified transitions, and for a frequency window that reaches $\omega\to0$, H-spectrum $\Rightarrow$ H-balance $\Rightarrow$ H-slope, and only the last is needed for the calibration.**

If this is outside the authorization, report it: change 10 makes it visible.

## OPTIONAL

- **Line 88:** "Dispersive corrections vanish as k→0" now sits badly with 674. Write "Corrections to the free dispersion relation vanish".
- **Change 9:** "This difference" has no clear referent. Write "The difference between shell weights and a fixed prior carries content".
- **Line 160:** "Two scope limits apply and are load-bearing": add "for the support of H-slope".
- **Change 19:** (b) doesn't use C1–C3 in its algebra either. Singling out C4 suggests otherwise.
- **Changes 20, 28:** say "exact de Sitter horizon"; line 56 restricts the calibration to it.
- **Change 21** repeats change 12; either would do.

## Points attacked and found sound

- **Dropping H-frame, H-Hawking and boosts** loses nothing in (b) or the 1/4. τ_K = 2πc/κ is already the content of H-slope. The clocks and the common c belong to H-slope and the identification.
- **Ratio 1:** correct. Equal fibres and N_ij = N_ji ≠ 0 give P_ij = P_ji. The hypotheses are complete, and no selecting principle is hinted at.
- **Universal a_\*:** presented as already in line 94 and assumed, not as new.
- **674, "open":** justified. The estimate in 672 depends on κ, not on ω. Vanishing free-dispersion corrections do not settle the zero-frequency slope at fixed κ, and nothing in the text does.
- **Density against response:** correct at 114, at 172 and in the book.
- **Book and GR** agree in the changes shown, once R3 and R5 are made in both. I saw the book only through CHANGES.md.

## Table

| P | Needed? | Correct? | Claim becomes |
|---|---|---|---|
| 1 | yes | after R3 | weaker, rightly |
| 2 | yes | yes (change 7) | weaker, rightly |
| 3 | yes | after R1, R2 | weaker, rightly |
| 4 | yes | yes, with R6 | weaker, rightly |
| 5 | yes | yes | weaker, rightly |
| 6 | yes | after R4 | weaker, rightly |
| 7 | yes | after R5 | weaker, rightly |
| 8 | yes | yes | same; assumption made visible |
| 10 | no, but harmless | yes | same |
| 11 | yes | after R1 | more general, rightly |
| 12 | yes | yes | more general, rightly |

**The four I had not raised:**
- **P5: needed.** The definition ε² = A/N gives an average, not dS/dA. Line 120 says so, but 114 and 172 overreached.
- **P6: needed.** The old text inferred an exact infrared result from k→0 alone.
- **P8: needed**, once in GR and once in the book. Inserting measured ħ in §4 relies on it.
- **P10: could be dropped.** Line 42 already states it. Keeping it does no harm.

## My findings left undone

**The revised text stays wrong or contradictory:**
- **7:** see R6.
- **9 (rest):** 638 says "finite deterministic"; 694 admits stochastic dynamics.
- **10:** 488 still says T_dS requires H-count. The state conditions there are justified; H-count is not.
- **13:** 704 is too broad, since evaporation reduces the area.
- **14:** 10⁵² m² should be 10⁵³ m².
- **15:** "one free parameter" is false with σ undetermined.

**Incomplete or misleading, not false:**
- **6:** suggests that a_0 tests the temperature.
- **11:** (iii) has no status, and I can't trace "§4.1" in the excerpt.
- **16:** true as worded.

## Verdict

Accept after R1–R6. The direction is right, no numerical result changes and no new premise enters. The main defect is that the shell weights, now recognized at 102 and 104, are missing from the theorem. The gap about the hidden weights stays visible.
