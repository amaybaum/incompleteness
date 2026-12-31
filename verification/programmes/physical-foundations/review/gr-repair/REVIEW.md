# Review of the GR section 2.3 / 3.1 / 7.2 / 7.3 repair
Own derivation first (OWN.md); algebra replayed in chk.py. Masked passages, SM, Main, the rest of the book, .tex and .pdf were not seen.

## Verdict per point
1. **Formulas, signs, numbers: correct, with one definition wrong at second order.** Confirmed independently: A(m) coefficients -2, -2; beta and kappa = c^2/R; s_H'' = -2beta/E_dS; exponent -beta e^2/E_dS; 1/(2 s_H) = 5e-123; quadratic term -beta(b+1/E_dS)e^2; family slope +beta and curvature +beta/E_dS; mode energy sigma/beta; (d-1)/(d-2), 2/(d-2), and 2 and 1 at d = 3, 4.
   Wrong: m "measured on the clock of the central worldline". The coefficient -2m^2/E_dS^2 holds for the Schwarzschild-de Sitter mass parameter, conjugate to the static time outside the matter. With matter present the central clock runs differently at order m. For a shell at radius r0 (G = c = 1) the energy on the central clock is m + m^2 R^2/[2 r0 (R^2-r0^2)] + ..., a change of the quadratic term larger than the term itself when r0 is well below R. The first order is unaffected. The source of A(m), a solution of Einstein's equations, is also not named, although section 6 lists the covariant field equations as open.
   General d: numbers right, but E_dS is defined only as c^4R/G. Its d-dimensional meaning (integral of the first law along the empty horizons) was carried by "first-law shell energy" and is now missing.
2. **Three strengths: correct.** a = 1 fixes the slope, a = 1 and b = 0 the curvature, both converses fail (e + e^2/E, e + e^3/E^2). "Neither size nor sign" is right (zero at b = -1/E_dS, positive below). "Share delta -> 1-delta" is right as reworded, with kappa at its actual value; the old wording mixed it with the E^2 family.
3. **New or stronger assumption: mostly no; three exact failures.**
   a. The Schwarzschild-de Sitter solution enters as an unnamed input (see 1). The slope needs only the first law; the curvature needs the solution.
   b. The strength carried by "H-count" is ambiguous. Its defining sentence (hidden energy *is* the first-law energy) together with P(i) ~ Omega_H(E-e_i) is the exact form. "Status" uses first order. The text must say what a bare "H-count" elsewhere needs.
   c. "The slope also requires a count that varies smoothly" is stated as an extra requirement outside H-count, but the "Status" list ("requires ...") omits it. It is already implied by s_H'(E); say so.
   Not new: "A a property of the state" (implied by s_H(E-e_i) = sigma A/eps^2); fixed Lambda; the identification e = m(e), formerly silent in "the shell energy E being the energy of the horizon first law". Calling it an assumption weakens, not strengthens. The curvature claim is now properly conditional.
4. **Link count: the set statement is true; the sentence before it is too broad.** "It does not give the change of the entropy in one exchange" is unconditional, but the reason covers only a fixed partition. The record allows a cut that follows the horizon if cells changing side are silent. GR itself defines the region by causal reach (2.1) and uses a moving partition with n_B = A/eps^2 in the evaporation appendix ("The partition boundary at the black hole horizon moves"). No conflict with N_modes = A/eps^2: that is defined by area, and equals the link number on the reference sphere. "Reference sphere" is undefined.
5. **Heat direction: correct and consistent.** "From the boundary" agrees with "the boundary's entropy reduction is Q/T" and with dE_H = -dm; the value 2 pi M c^2/(hbar H) = beta M c^2 agrees to first order. No "delivered to the boundary", no +beta/E as a probe curvature, no 1/(4 s_H), and no exchangeable c^4R/G remains in visible text. Residue: "heat input" (lines 12, 30, 494, 567, 702) has no direction, not wrong. Line 86 "two controlled corrections" is loose now that first order leaves the curvature open; harmless in the infrared limit used there.
6. **Book mirrors: same meaning**, ch07 = FULL and appendix-b = FULL in the changed lines. They state only the first-order use, so R1-R3 need no mirror. The diff contains no .tex/.pdf; regenerate or flag them.
7. **Style: acceptable.** No history, no meta-commentary, no caps. One clumsy phrase in 7.3 ("takes ... to be taken").

## REQUIRED
**R1** (section 2.3, "The exchange at fixed Lambda"; points 1, 3a)
Old: `At fixed $\Lambda$, for a spherically symmetric state with vacuum at the horizon, a mass of energy $m$ seen at the horizon, measured on the clock of the central worldline, gives the horizon area`
New: `At fixed $\Lambda$, for a spherically symmetric state with vacuum at the horizon, the geometry at the horizon is taken to be the Schwarzschild–de Sitter solution of Einstein's equations. Let $m$ be its mass parameter times $c^2$. This is the energy with respect to the static time of that solution, which at $m=0$ is the clock of the central worldline. The horizon area is`

**R2** (section 2.3, "The energy clause"; point 3b)
Old: `and it is what the calibration of $\hbar$ and the $1/4$ coefficient use.`
New: `and it is what the calibration of $\hbar$ and the $1/4$ coefficient use. Where H-count is named as a condition without a strength, only this form is needed.`

**R3** (section 2.3; point 3c)
Old: `The slope also requires a count that varies smoothly below the energy $\sigma/\beta$ of one mode.`
New: `By using the derivative $s_H'(E)$, H-count also assumes a count that varies smoothly below the energy $\sigma/\beta$ of one mode.`

**R4** (section 3.1; point 4)
Old: `The link count gives the mean density on the reference sphere. It does not give the change of the entropy in one exchange (§2.3): for a fixed partition the set of crossing links is the same in every state, and so is any number that depends on that set alone.`
New: `The link count gives the mean density on the horizon sphere of the empty state. For a fixed partition it does not give the change of the entropy in one exchange (§2.3): the set of crossing links is then the same in every state, and so is any number that depends on that set alone.`

**R5** (section 7.2, general d; point 1)
Old: `The energy $E_{\rm dS}$ of §2.3, which labels empty horizons of different $\Lambda$, is in $d$ dimensions $(d-1)/(d-2)$ times larger for $d\geq3$;`
New: `The energy $E_{\rm dS}$ of §2.3, which labels empty horizons of different $\Lambda$, is in $d$ dimensions the integral of the first law along those horizons. It is $(d-1)/(d-2)$ times larger than this product for $d\geq3$;`

## OPTIONAL
**O1** (section 2.3; shows that the energy balance comes from H-count)
Old: `The hidden sector's energy falls by the amount by which $m$ rises, so $dE_H=-dm=c^2\kappa\,dA/(8\pi G)$: more visible energy goes with a smaller horizon, and the slope`
New: `The first law of this solution is $c^2\kappa\,dA/(8\pi G)=-dm$, so under H-count the hidden sector's energy changes by $dE_H=-dm$. A larger mass goes with a smaller horizon, and the slope`

**O2** (section 7.3; grammar)
Old: `writing $Q=M_Bc^2$ takes the entire rest energy of a static configuration to be taken as heat from the boundary, the direction of the exchange at fixed $\Lambda$ in §2.3.`
New: `writing $Q=M_Bc^2$ assumes that the entire rest energy of a static configuration is taken as heat from the boundary, the direction of the exchange at fixed $\Lambda$ in §2.3.`

**O3** (section 7.3, Step 1)
Old: `This step uses the reversible static heat input.`
New: `This step assumes that the heat $Q$ is taken from the boundary reversibly.`

**O4** (section 2.3, microreversibility)
Old: `up to the two controlled corrections, hence`
New: `up to two corrections of higher order in $\Delta E$ and $\Delta\omega$, hence`

Outside the files seen: search SM (section 3.2 is cited for the energy comparison), Main and the rest of the book for "first-law shell energy", "delivered", "1/(4s_H)" and the E^2 formula.

## Overall
Physics and numbers of the repair are right and the main intention is met. Accept after R1-R5; none changes a result.
