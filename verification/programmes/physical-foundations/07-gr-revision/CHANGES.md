# Changes, one by one

Base: main at `3c7901f728bf20cdcfc157dc938e7dce6fd44c45`. "Line" is the line in the base file. Every book change is made in the same words in `book/The-Incompleteness-of-Observation-FULL.md`. "P" numbers are those of section 11 of record 06; "KMS" and "spectrum" are explained in section 10 of the inventory.

## 1. `papers/GR.md`, line 12 · P11 · simplification

**Before:** Under H-count, H-slope on identified transitions, the horizon and frame conditions of §§2 and 8.5, local boost structure and symmetric detailed-balance rates, the thermal calibration gives

**After:** Under H-count, H-slope on identified transitions and symmetric detailed-balance rates, the thermal calibration gives

## 2. `papers/GR.md`, line 12 · P11 · simplification

**Before:** with $\sigma$ the entropy per counted boundary mode. The calibrated count

**After:** with $\sigma$ the entropy per counted boundary mode. The horizon and frame conditions of §§2 and 8.5 and local boost structure support H-slope. The calibrated count

## 3. `papers/GR.md`, line 24 · P11 · simplification

**Before:** Under H-count, H-slope, the horizon and frame conditions, local boost structure and the symmetric detailed-balance ratio, it gives $\hbar=c^3\epsilon^2/(4G\sigma)$.

**After:** Under H-count, H-slope and the symmetric detailed-balance ratio, it gives $\hbar=c^3\epsilon^2/(4G\sigma)$; the horizon and frame conditions and local boost structure support H-slope.

## 4. `papers/GR.md`, line 28 · P11 · simplification

**Before:** are conditional on H-slope together with H-count, the horizon and frame conditions (§§2, 5), local boost structure at the horizon and the symmetric detailed-balance rate ratio (§8.5), and the quoted value

**After:** are conditional on H-slope, which the horizon and frame conditions (§2) and local boost structure at the horizon support, together with H-count and the symmetric detailed-balance rate ratio (§8.5), and the quoted value

## 5. `papers/GR.md`, line 52 · P11 · simplification

**Before:** The action-scale calibration is carried by H-slope together with the horizon and frame conditions and H-count, without a readback premise.

**After:** The action-scale calibration is carried by H-slope together with the horizon and frame conditions that support it, H-count and the symmetric detailed-balance rate ratio, without a readback premise.

## 6. `papers/GR.md`, line 86 · P2 · mathematical correction

**Before:** hence $dE/d\omega=\tau_K/\beta_E$ in the infrared, and on a connected accessible sector $E_n=\hbar\omega_n+E_0$. The relation naive H-energy tried to assume emerges instead from thermal rate consistency.

**After:** hence $dE/d\omega=\tau_K/\beta_E$ in the infrared, with $e_i$ and $e_j$ both tending to zero. With H-balance at the finite frequencies of a set of levels connected by identified transitions it gives $E_n=\hbar\omega_n+E_0$ for these levels, to first order in the exchanged energies. To that order, the proportionality of level differences that naive H-energy assumed follows from thermal rate consistency. A relation between the generators as operators does not follow.

## 7. `papers/GR.md`, line 90 · P6 · correction of scope

**Before:** the finite-bath and lattice-dispersion corrections alter $d$ and higher coefficients, not the linear IR action scale. Full H-balance is still required for the global statement $E_n=\hbar\omega_n+E_0$ across a connected spectrum.

**After:** with H-slope taken as exact, the finite-bath and lattice-dispersion corrections alter $d$ and higher coefficients, not the linear IR action scale. The support that the H-Hawking conditions give to H-slope is approximate: §8.5 estimates a relative departure of the horizon temperature of order at most $\tfrac19(\epsilon_{\rm lat}\kappa/c^2)^2$, and whether the departure vanishes at zero frequency is open. Statements at finite frequency across a connected spectrum require full H-balance. With energies measured from the lowest state, it gives $s_H(E)-s_H(E-e_n)=\tau_K\omega_n$. Under the second-order energy clause, division by $\beta_E$ gives $e_n+e_n^2/E_{\rm dS}+O(e_n^3)=\hbar\omega_n$, a relative correction of order $\hbar\omega_n/E_{\rm dS}$; the first-order clause does not fix its size. The relation $E_n=\hbar\omega_n+E_0$ therefore holds to first order, and would be exact only for an entropy exactly linear in the exchanged energies.

## 8. `papers/GR.md`, line 102 · P3 · correction of scope

**Before:** H-shell is therefore not load-bearing here: the calibration needs only the scalar $\beta_E=\partial s_H/\partial E$, which follows from the horizon density of states and the first law under H-count, not a visible/hidden product Gibbs marginal. That matters independently, since

**After:** The scalar $\beta_E=\partial s_H/\partial E$ follows from the horizon density of states and the first law under H-count, without a visible/hidden product Gibbs marginal. The rate argument above needs more. Its ratio has the slope $\beta_E$ because the counts are the shell weights, $N_i=\Omega_H(E-e_i)$, so that $\ln N_i=\text{const}-\beta_Ee_i+O(e_i^2)$. H-shell is used there, to first order and in this form only. The difference between shell weights and a fixed prior carries content, since

## 9. `papers/GR.md`, line 102 · P3 · correction of scope

**Before:** a correlated ensemble and a different projection theorem. H-shell is retained as an auxiliary result on classical probe equilibration and finite-bath corrections.

**After:** a correlated ensemble and a different projection theorem. For equal nonzero forward and reverse counts, a uniform fixed prior with the same number of hidden states for every visible configuration gives the rate ratio $1$, not $e^{-\beta_E\Delta E}$ with $\Delta E\neq0$. The identification of the counted transitions with the emergent ones is therefore a substantive part of H-slope on identified transitions, and which hidden weights realize it is open. Beyond first order, H-shell serves the auxiliary results on classical probe equilibration and finite-bath corrections.

## 10. `papers/GR.md`, line 102 · P4 · correction of scope

**Before:** That relation follows automatically once H-spectrum supplies the KMS property, so H-energy is redundant rather than open.

**After:** The calibration does not use this form, and H-slope does not imply it. On identified transitions, H-slope with $\beta_E$ gives $dE/d\omega=\hbar$ at zero frequency, and H-balance gives, to first order in the exchanged energies, proportional energy and frequency differences within a set of levels connected by such transitions. Both concern level differences and leave eigenvectors free: for $\omega\neq0$, the static generator $K=\tfrac12\hbar\omega\,\sigma_x$ and the dynamical generator $\Omega=\tfrac12\omega\,\sigma_z$ have proportional level differences, but $K\neq a\,\Omega+c$ for all numbers $a$ and $c$. To obtain the modular form from H-balance, to first order in the exchanged energies, it is enough in addition that the two generators have common eigenspaces of equal multiplicity in which the identified levels correspond, and that the identified transitions reach and connect every level of the sector. The operator form of the gap equation above assumes, for the state of the observer, the KMS property and the Gibbs form for $H_{\rm phys}$ at the counted $\beta_E$. Neither is derived here.

## 11. `papers/GR.md`, line 104 · P11, P8 · simplification; clarification

**Before:** H-slope on identified transitions, H-frame, the relevant H-Hawking horizon and frame conditions (§8.5), local boost structure and the symmetric detailed-balance rate ratio. The freely falling adiabatic/de Sitter vacuum class (H-state with H-spectrum) suffices for the thermal slope in this setting. The calibration uses H-slope itself.

**After:** H-slope on identified transitions and the symmetric detailed-balance rate ratio with the shell weights to first order. H-slope is assumed. H-frame, the H-Hawking horizon and frame conditions (§8.5) and local boost structure are physical grounds for it and not further requirements of the calibration. The freely falling adiabatic/de Sitter vacuum class (H-state with H-spectrum) suffices for the thermal slope in this setting. The calibration fixes the action scale of transitions that meet these conditions at the horizon. Equating it with the $\hbar$ of laboratory matter uses the universal $a_*$ introduced above, one ratio of energy to frequency for the horizon probe and for all other matter, which is assumed.

## 12. `papers/GR.md`, line 102 · P4 · correction of scope

**Before:** **H-slope is the one load-bearing state condition: H-spectrum $\Rightarrow$ H-balance $\Rightarrow$ H-slope, and only the last is needed for the calibration.**

**After:** **H-slope is the one load-bearing state condition. On identified transitions, and for a frequency window that reaches $\omega\to0$, H-spectrum $\Rightarrow$ H-balance $\Rightarrow$ H-slope, and only the last is needed for the calibration.**

## 13. `papers/GR.md`, line 88 · P6 · correction of scope

**Before:** Dispersive corrections vanish as $k\to0$, but de Sitter admits

**After:** Corrections to the free dispersion relation vanish as $k\to0$, but de Sitter admits

## 14. `papers/GR.md`, line 102 · P4 · correction of scope

**Before:** H-energy in its naive form — configuration energies as eigenvalues of $\hat H_{\rm eff}$ — is false by the no-go above; its meaningful form is modular, that the static thermodynamic generator (the Hamiltonian of mean force at non-negligible coupling) agrees with

**After:** H-energy in its naive form — configuration states as eigenstates of $\hat H_{\rm eff}$, with the configuration energies as eigenvalues — is excluded by the no-go above when configurations evolve; its meaningful form is modular, that the static thermodynamic generator (the Hamiltonian of mean force at non-negligible coupling) of the observer's state, not of the configuration-diagonal shell state, agrees with

## 15. `papers/GR.md`, line 94 · P4 · correction of scope

**Before:** is Gibbs with exponent $-\tau_K\Omega$, so $e^{-\tau_K\Omega_{\rm eff}}=e^{-\beta_Ea_*\Omega_{\rm eff}}$ up to normalization,

**After:** is Gibbs with exponent $-\tau_K\Omega$. If the same state is Gibbs for $H_{\rm phys}$ at the counted $\beta_E$, then $e^{-\tau_K\Omega_{\rm eff}}=e^{-\beta_Ea_*\Omega_{\rm eff}}$ up to normalization,

## 16. `papers/GR.md`, line 90 · P4 · correction of scope

**Before:** with $\Delta E=E(\omega)$, $E(0)=0$, and

**After:** with $\Delta E=E(\omega)$ measured from the reference level $e_i=0$, $E(0)=0$, and

## 17. `papers/GR.md`, line 94 · KMS · correction of units and symbols

**Before:** supplies an inverse time, $\tau_K=2\pi c/\kappa$.

**After:** supplies a time, the KMS period $\tau_K=2\pi c/\kappa$.

## 18. `papers/GR.md`, line 94 · spectrum · clarification of a mathematical condition

**Before:** up to normalization, giving $\tau_K=\beta_Ea_*$ and

**After:** up to normalization. If $\Omega_{\rm eff}$ has at least two distinct eigenvalues, as it does wherever there is an identified transition between levels of $\Omega_{\rm eff}$ with nonzero frequency, comparing their weights gives $\tau_K=\beta_Ea_*$ and

## 19. `papers/GR.md`, line 98 · KMS · correction of units and symbols

**Before:** The action scale is exactly the conversion between an inverse-energy temperature obtained classically under H-count and an inverse-time KMS period obtained independently of it.

**After:** The action scale is exactly the conversion between $\beta_E$, an inverse energy obtained classically under H-count, and the KMS period $\tau_K$, a time obtained independently of it, so that $[\tau_K/\beta_E]=\text{energy}\times\text{time}$.

## 20. `papers/GR.md`, line 160 · KMS · correction of units and symbols

**Before:** requires Euclidean period $\beta = 2\pi c/\kappa$, giving

**After:** requires Euclidean period $\tau_K = 2\pi c/\kappa$, giving

## 21. `book/appendix-b-derivations.md`, line 206 · KMS · correction of units and symbols

**Before:** requires Euclidean period $\beta = 2\pi c / \kappa$; any QFT

**After:** requires Euclidean period $\tau_K = 2\pi c / \kappa$; any QFT

## 22. `book/appendix-c-objections.md`, line 232 · KMS · correction of units and symbols

**Before:** The KMS periodicity $\beta_E = 2\pi c / \kappa$ follows

**After:** The KMS periodicity $\tau_K = 2\pi c / \kappa$ follows

## 23. `papers/GR.md`, line 114 · P5 · correction of scope

**Before:** Thus $dS = \sigma\,dA/\epsilon^2$. Equating:

**After:** If this density is the same after a change of the area, $dS = \sigma\,dA/\epsilon^2$; for one system this response is part of H-count (§2.3). Equating:

## 24. `papers/GR.md`, line 172 · P5 · correction of scope

**Before:** The mode density $1/\epsilon^2$ in $\eta = \sigma/\epsilon^2$ is therefore not an independent physical ansatz but a consequence of the definition of $\epsilon$; $\sigma$ is a separate input,

**After:** The average mode density $1/\epsilon^2$ in $\eta = \sigma/\epsilon^2$ is therefore not an independent physical ansatz but a consequence of the definition of $\epsilon$. The definition does not fix how the entropy responds when the area changes in an exchange; that response is part of H-count (§§2.3, 3.1). $\sigma$ is a separate input,

## 25. `papers/GR.md`, line 336 · P11 · simplification

**Before:** conditional on H-slope (§3.2), H-count (§2.3), H-frame (§2.3), the H-Hawking conditions of §8.5, local boost structure at the horizon and the symmetric detailed-balance rate ratio (§8.5). For the single-link

**After:** conditional on H-slope and H-count (§2.3) and the symmetric detailed-balance rate ratio (§8.5). H-frame, the H-Hawking conditions of §8.5 and local boost structure at the horizon support H-slope. For the single-link

## 26. `papers/GR.md`, line 338 · P11 · simplification

**Before:** conditional on H-slope, H-count, the horizon and frame conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio (§8.5), with no direct empirical test at present; the area comparison

**After:** conditional on H-slope, H-count and the symmetric detailed-balance rate ratio (§8.5), with no direct empirical test at present; the area comparison

## 27. `papers/GR.md`, line 338 · P7 · correction of scope

**Before:** so any measurement of a horizon's radiation would fix it directly.

**After:** so any measurement of a horizon's radiation would, with the first law, fix the thermodynamic coefficient. It would test the temperature normalization; the first law is assumed in the inference. It would not test the mode count, since the calibrated count gives $1/4$ for every $\epsilon$ and $\sigma$, and the identification of the counted entropy with the thermodynamic one belongs to H-count.

## 28. `papers/GR.md`, line 636 · P11 · simplification

**Before:** under H-count, H-slope, the horizon and frame conditions, local boost structure and symmetric detailed-balance rates. The G3 coupling

**After:** under H-count, H-slope and symmetric detailed-balance rates. The G3 coupling

## 29. `papers/GR.md`, line 638 · P12 · simplification

**Before:** satisfying [Main]'s structural conditions C1 (non-trivial coupling), C2 (record persistence — slow bath $\tau_S \ll \tau_B$ the realization), C3 (sufficient memory capacity — $N_H \gg N_V$ the comfortable regime), and C4 (history readback).

**After:** satisfying [Main]'s structural conditions C1 (non-trivial coupling), C2 (record persistence — slow bath $\tau_S \ll \tau_B$ the realization) and C3 (sufficient memory capacity — $N_H \gg N_V$ the comfortable regime). History readback C4 is a condition of the memory-bearing application (§2.2), and parts (a) and (b) do not use it.

## 30. `papers/GR.md`, line 648 · P11 · simplification

**Before:** If, in addition, H-count holds for the hidden sector of $\mathcal{S}$, H-slope, H-frame and the H-Hawking conditions hold at its horizon, the emergent description has local boost structure there (the boost-channel Lorentz-sector item of [Main §3.5], carried by the KMS step below) and the symmetric detailed-balance rate ratio holds (

**After:** If, in addition, H-count holds for the hidden sector of $\mathcal{S}$, H-slope holds at its horizon on identified transitions for which the counts $N_i$ of §2.3 are, to first order, the shell weights, and the symmetric detailed-balance rate ratio holds (

## 31. `papers/GR.md`, line 650 · P8 · clarification

**Before:** where $\epsilon$ is the partition's discreteness scale and $\sigma$ the entropy per boundary mode (§3.2).

**After:** where $\epsilon$ is the partition's discreteness scale and $\sigma$ the entropy per boundary mode (§3.2). This is the action scale of the transitions that meet the conditions; its equality with the $\hbar$ of laboratory matter uses the universal $a_*$ of §2.3.

## 32. `papers/GR.md`, line 656 · P11 · simplification

**Before:** so the conditional is itself a universality-class statement: any substratum in the class that meets them obtains (C1$'$)–(C3$'$).

**After:** so the conditional is itself a universality-class statement: any substratum in the class that meets them obtains (C1$'$)–(C3$'$). H-frame, the H-Hawking conditions and local boost structure of the emergent description at the horizon (the boost-channel Lorentz-sector item of [Main §3.5], carried by the KMS step below) are the physical grounds for H-slope considered here.

## 33. `papers/GR.md`, line 662 · P11 · simplification

**Before:** On exact de Sitter, the H-Hawking and frame conditions, local boost structure and symmetric detailed-balance ratio support the calibration $\beta_E\hbar=\tau_K$. The boost prerequisite

**After:** The symmetric detailed-balance ratio, with the shell weights to first order and H-count, gives the classical shell slope. On exact de Sitter, the H-Hawking and frame conditions and local boost structure support H-slope, and with it the calibration $\beta_E\hbar=\tau_K$. The boost prerequisite

## 34. `papers/GR.md`, line 674 · P6 · correction of scope

**Before:** The dispersive corrections vanish as $k\to0$, so $\hbar=c^3\epsilon^2/(4G\sigma)$ and the $1/4$ coefficient survive as an infrared thermal-calibration statement, with Planck-suppressed departures at finite frequency — not as an exact microscopic KMS theorem.

**After:** With H-slope assumed exactly, $\hbar=c^3\epsilon^2/(4G\sigma)$ and the $1/4$ coefficient are exact infrared calibration relations. The H-Hawking conditions support H-slope only up to the Planck-suppressed departure estimated above, and no exact microscopic KMS theorem is available. The corrections to the free dispersion relation vanish as $k\to0$. That alone does not decide whether the departure of the thermal slope vanishes at zero frequency for a lattice theory at fixed $\kappa$, which is open.

## 35. `papers/GR.md`, line 684 · P1 · mathematical correction

**Before:** The unconditional results (U1)–(U3) require the following structural conditions on the substratum:

**After:** The results (U1)–(U3) take supplied inputs: the horizon first law for (U1), an entropy $\sigma$ per counted mode for (U1) and (U2), with $\epsilon^2$ and $\sigma$ unchanged as the area changes for (U1), and the two energy scales compared in (U3). They require the following structural conditions on the substratum:

## 36. `papers/GR.md`, line 694 · P1 · mathematical correction

**Before:** (e.g., a substratum with stochastic dynamics) would still produce (U1)–(U3).

**After:** (e.g., a substratum with stochastic dynamics) would still produce (U1)–(U3) with the same inputs.

## 37. `papers/GR.md`, line 694 · P11 · simplification

**Before:** supplied neither by S1–S4 nor by H-slope, H-frame and H-Hawking, and the calibration

**After:** supplied neither by S1–S4 nor by H-slope, and the calibration

## 38. `papers/GR.md`, line 698 · P1, P11 · mathematical correction; simplification

**Before:** For any substratum $\mathcal{S}$ satisfying S1–S4, (U1)–(U3) follow with the same content as derived in this paper for OI's specific substratum; if in addition H-count holds for its hidden sector, H-slope, H-frame and the H-Hawking conditions hold at its horizon and the emergent description has local boost structure there, together with the symmetric

**After:** For any substratum $\mathcal{S}$ satisfying S1–S4, with the horizon first law, an entropy $\sigma$ per counted mode, with $\epsilon^2$ and $\sigma$ unchanged as the area changes, and the two energy scales of (U3) supplied, (U1)–(U3) follow with the same content as derived in this paper for OI's specific substratum; if in addition H-count holds for its hidden sector and H-slope holds at its horizon on identified transitions for which the counts $N_i$ of §2.3 are, to first order, the shell weights, together with the symmetric

## 39. `papers/GR.md`, line 700 · P1 · mathematical correction

**Before:** each step a part uses depends only on S1–S4 and the named conditions,

**After:** each step a part uses depends only on S1–S4, the supplied inputs and the named conditions,

## 40. `papers/GR.md`, line 704 · P7 · correction of scope

**Before:** a direct empirical test of the $1/4$ coefficient, if one becomes available, would test the universality-class claim;

**After:** a direct empirical test of the $1/4$ coefficient, if one becomes available, would test the horizon temperature normalization and the first law on which the calibration rests, not the mode count (§5);

## 41. `papers/GR.md`, line 726 · P11 · simplification

**Before:** matching the H-count and H-slope thermal slopes under the horizon, frame and detailed-balance conditions gives

**After:** matching the H-count and H-slope thermal slopes with symmetric detailed-balance rates gives

## 42. `book/ch07-gravity.md`, line 12 · P11 · simplification

**Before:** conditional on the infrared detailed-balance slope of the horizon reservoir matching the Killing period (H-slope) together with H-count, the horizon and frame conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio.

**After:** conditional on the infrared detailed-balance slope of the horizon reservoir matching the Killing period (H-slope) together with H-count and the symmetric detailed-balance rate ratio; the horizon and frame conditions and local boost structure at the horizon support H-slope.

## 43. `book/ch07-gravity.md`, line 14 · P11 · simplification

**Before:** adds H-count, H-slope on identified transitions, the horizon and frame conditions, local boost structure, and symmetric detailed-balance rates. Interpreting

**After:** adds H-count, H-slope on identified transitions and symmetric detailed-balance rates. Interpreting

## 44. `book/ch07-gravity.md`, line 32 · P11, P8 · simplification; clarification

**Before:** The calibration uses H-count, H-slope on identified transitions, the horizon and frame conditions, local boost structure and symmetric detailed-balance rates. Cosmological readback

**After:** The calibration uses H-count, H-slope on identified transitions and symmetric detailed-balance rates. The horizon and frame conditions and local boost structure are physical grounds for H-slope. Equating the calibrated action scale with the $\hbar$ of laboratory matter uses one ratio of energy to frequency for all matter, which is assumed [GR §2.3]. Cosmological readback

## 45. `book/ch07-gravity.md`, line 50 · P3, P6 · correction of scope

**Before:** The calibration itself uses the infrared slope H-slope.

**After:** The calibration itself uses the infrared slope H-slope, taken as exact. The support from the horizon conditions is approximate, up to a Planck-suppressed departure whose behaviour at zero frequency is open [GR §8.5].

## 46. `book/ch07-gravity.md`, line 59 · P5 · correction of scope

**Before:** This counting fixes $\epsilon$, the horizon area per boundary mode being $\epsilon^2$, rather than adding an ansatz about the mode density.

**After:** This counting fixes $\epsilon$, the horizon area per boundary mode being $\epsilon^2$, rather than adding an ansatz about the average mode density. How the entropy responds when the area changes in an exchange is a separate input and part of H-count [GR §2.3].

## 47. `book/ch07-gravity.md`, line 104 · P11 · simplification

**Before:** conditional on H-slope, H-count, the horizon and frame conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio ([GR §8.5]), with no direct empirical test at present. The coefficient follows from the Hawking-temperature normalization, so a measured horizon radiation spectrum would fix it.

**After:** conditional on H-slope, H-count and the symmetric detailed-balance rate ratio ([GR §8.5]), with no direct empirical test at present. The coefficient follows from the Hawking-temperature normalization and the first law, so a measured horizon radiation spectrum would, with the first law, fix it. It would test the temperature normalization, not the first law or the mode count.

## 48. `book/ch07-gravity.md`, line 106 · P11 · simplification

**Before:** holding under H-slope together with H-count, the horizon and frame conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio on the gap-equation chain

**After:** holding under H-slope together with H-count and the symmetric detailed-balance rate ratio on the gap-equation chain

## 49. `book/ch07-gravity.md`, line 290 · P11 · simplification

**Before:** require H-count, H-slope on identified transitions and the horizon and frame conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio; the physical

**After:** require H-count, H-slope on identified transitions and the symmetric detailed-balance rate ratio; the physical

## 50. `book/ch07-gravity.md`, line 52 · P3 · correction of scope

**Before:** for the same operational transitions under H-count. Thus $\beta_E\hbar=\tau_K$, or

**After:** for the same operational transitions under H-count. The classical rates, with symmetric detailed balance, have the slope $\beta_E$ when the counts are, to first order, the shell weights [GR §2.3]; which hidden weights realize the identification with the emergent transitions is open. On these conditions $\beta_E\hbar=\tau_K$, or

## 51. `book/appendix-a-prediction-status.md`, line 116 · P11 · simplification

**Before:** conditional on H-count, H-slope, H-frame, the H-Hawking conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio ([GR §8.5(b)]), that fixes

**After:** conditional on H-count, H-slope and the symmetric detailed-balance rate ratio ([GR §8.5(b)]), that fixes

## 52. `book/ch09-universality.md`, line 14 · P1 · mathematical correction

**Before:** the classical horizon temperature of the boundary count and the finite counting of boundary modes unconditionally;

**After:** the classical horizon temperature of the boundary count and the finite counting of boundary modes, on the supplied first law and a constant area and entropy per mode;
