# Reconstruction of sections 2-5 and 8.5

Numbers are manuscript lines. "(E)" marks a finding whose topic I had seen before reading; see f.

## a. The conclusions

**C1, classical temperature.** Take the first law dE = c^2 kappa dA/(8 pi G) and dS = sigma dA/eps^2. Divide. Used: the first law (imported gravity), an entropy density that stays fixed while A changes, dE = T dS. H-count is needed only to call the result a shell temperature (642). H-link and the lattice count are not used.

**C2, slope beta_E.** Hidden entropy is sigma A/eps^2. An exchange e costs the hidden sector m(e) = e + O(e^2). The first law turns this into beta_E = 8 pi G sigma/(c^2 kappa eps^2). Used: first law, H-count (state-dependent area, silent deep sector, first-order energy clause, smoothness), one clock. Finiteness of the total system does no visible work in the formula. I re-derived the expansion in 62 and the curvatures -2 beta/E_dS (69) and +beta/E_dS (74). All right.

**C3, hbar.** The classical rate ratio has slope beta_E in energy. The observed ratio has slope tau_K = 2 pi c/kappa in frequency. If both describe the same transition, E'(0) = tau_K/beta_E = c^3 eps^2/(4 G sigma). Used: C2, H-slope (value and same-transition part), a classical rate ratio with slope beta_E, and one universal a_*. Not visibly used once H-slope is granted: H-frame, H-Hawking, local boost structure. Section 3.3 only explains why a scale must be put in (188, 314).

**C4.** C3 solved for eps^2 (326, 676).

**C5.** Put C4 into S = sigma A/eps^2. sigma, eps and kappa_m cancel. What remains is a constant density plus the first law plus the thermal slope.

**C6.** kappa cancels because both slopes go as 1/kappa. Used: the same c, G and eps^2/sigma for each horizon, and H-count and H-slope at each. 42 and 156 state the proviso; 56 doesn't.

**C7.** Equate the rate ratios edge by edge and sum over a connected sector. Used: H-balance over the window, same transitions, connectedness, and also zero curvature in the exchanged energy, which isn't listed.

**C8.** C3 to C5 with the conditions read as statements about any substratum. Used: H-count, H-slope, the symmetric ratio. Not visibly used: H-frame, H-Hawking and boost beside H-slope; and Main's C4 (disowned in 662).

## b. Consequential relations

1. **hbar, eps and the area law are one relation.** *Conditional derivation; shared underlying assumption.* 174, 326, 332-336, 676. One equation links hbar, G and eps^2/sigma. C4 rearranges it; C5 substitutes it. No *genuine circular derivation*: hbar isn't put into beta_E or tau_K. I tried two loops. S1 cites capacity S_dS ~ 10^122 (686), a number that uses the Planck length, but no step uses it. Jacobson's argument leads from dE = T dS to Einstein's equations, while here the first law is an input; 178 says the equations are used, not derived.

2. **Same transitions, different ensembles.** *Unresolved dependency.* The classical ratio at 86 and 90 uses N_i = Omega_H(E - e_i). The hidden states then depend on i. 102 says Main's channel uses a fixed hidden prior and calls swapping the two a different projection theorem. With a *uniform* fixed prior and a bijection, the visible table is doubly stochastic; with 86's reversal symmetry it is symmetric, so every ratio is 1 and its slope is zero. So the thermal classical ratio and the quantum description built from the uniform-prior data of the lemma (128) can't be the same transition statistics. Attempt to break it: a fixed but *non-uniform* prior, such as exp(-beta E_H), with energy-conserving moves does give the right first-order ratio, and 104 allows other priors. So this isn't a contradiction. But H-slope then includes a choice of hidden weights that its formula doesn't show. (E, in part: I knew the choice of weight had been called open. The clash of ensembles is my own.)

3. **H-shell is dropped but its content is used.** *Unsupported strengthening.* 102 says H-shell isn't load-bearing because only the scalar beta_E is needed. But 90 needs an observable ratio R_E with slope beta_E. The only route given, 86, uses N_i = Omega_H(E - e_i), which is the shell factorization (76). A scalar derivative of entropy alone gives no transition ratio. H-shell also keeps its unresolved pull against C1: negligible versus nonzero coupling (58, 76).

4. **"H-energy is redundant" goes too far.** *Unsupported strengthening.* 102 says the relation follows once H-spectrum gives KMS. KMS gives exp(-tau_K Omega) only. Equating that with exp(-beta_E a_* Omega) at 94 needs the emergent state to have the *classical* inverse temperature. That is the bridge itself.

5. **H-slope changes content, so the implication chain breaks.** *Unresolved dependency.* At 90 it is a slope value. At 160 it includes the identification of transitions. A state condition such as H-spectrum can imply the first, not the second. So "H-spectrum => H-balance => H-slope" (102) holds for the value only.

6. **Support counted as extra conditions.** *Redundant premise.* 90 and 102 call H-slope the single requirement on the state. 104, 336 and 648 then require H-frame, H-Hawking and boost structure beside it. 662 says these "support" the calibration. They are reasons to believe H-slope. H-Hawking (ii), cutoff modes in their ground state, also looks close to H-spectrum, so 648 seems to list a premise and its grounds together.

7. **Exact linearity needs zero curvature.** *Unsupported strengthening.* 86 allows second-order corrections, then writes E_n = hbar omega_n + E_0 without a remainder. 90 says full H-balance is required for it. By 69 and 72 the exponent has the term -beta(b + 1/E_dS)e^2. With exact H-balance, exact linearity needs b = -1/E_dS. The second-order clause has b = 0. So those three can't all hold exactly, and if the curvature is nonzero, exact linearity *excludes* H-balance. The effect is of size e/E_dS; C3 is untouched. (E)

8. **A universal scale is assumed, not shown.** *Independent assumption*, only partly open. 94 states that the energy generator "can only be" a_* Omega with one universal a_*. The calibration fixes the ratio for one horizon probe. That a laboratory system has the same ratio comes from this sentence. At 94 the linear energy-frequency relation is therefore input, while at 86 it "emerges". (E, in part)

9. **Mean density versus response density.** *Unsupported strengthening* at 172; *independent assumption* at 58 and 120. The definition eps^2 = A/N gives a mean. beta_E needs the change of entropy when A changes. 120 itself says a fixed link count gives no change. So 172 is right only for the mean: that sigma/eps^2 is constant under exchange is physical content of H-count. It follows that the lattice value eps_lat = sqrt(6 sigma) l_p needs mean density = response density.

10. **The mode count isn't needed for 1/4.** *Redundant premise; alternative derivation.* Only a constant density eta matters: hbar = c^3/(4 G eta), so S = A/(4 l_p^2) (120). 338 says the Hawking temperature and the first law fix the coefficient. (E)

11. **The theorem at 698 omits the first law.** *Unsupported strengthening.* U1 to U3 are called unconditional results of S1 to S4 (684, 698). No S condition contains the first law, gravity, or an entropy per mode sigma. 640 does add them "on the stated ... inputs". For C8 the gap closes, since H-count contains the horizon first law.

12. **C8 includes a class condition that it doesn't need and OI isn't shown to meet.** *Redundant premise.* 638 requires C4 (history readback) of every member. 52 says C4 is "not presently discharged". 662 says it isn't a hypothesis of the calibration. So (b), read literally, isn't shown to apply to OI itself. 638 also requires determinism; 694 allows stochastic systems. 698 states the class through S1 to S4 instead.

13. **The agreements are not tests.** *Consistency check.* T_micro = T_cl (58) uses the same two inputs twice. G_eff = G (176) solves the same equation backwards. The dimensional form (156) is applied after A and kappa have cancelled. The boundary lemma's one-layer form fails for the update shown in Main (144), so there it can't support "same physical degrees of freedom" (160).

## c. Shifting terms

- *H-slope*: a value (90); value plus identification (104, 160).
- *Conditions of the calibration*: "single requirement" (90); six or more (104, 648); "support" (662).
- *H-frame*: named in 104, 336, 648, 694, 698, never defined in this text. 336 sends the reader to 2.3, which only says that the comoving frame is freely falling (56).
- *eps*: a definition (114, 172); a scale the model supplies (690); the one free parameter (326, although sigma is also free).
- *beta*: inverse energy (58), a pure number (158), a Euclidean period (160).
- *H-Hawking (iii)*: 674 reports the status of the other four, not of this one.

## d. Open exploration

- **Where the slope is taken.** H-slope is a limit at omega -> 0. Classically that means exchanges far below one mode's energy, sigma/beta, where a count in whole modes can't respond (72). Discrete differences would need exchanges above one mode, but then the frequency side needs H-balance over a finite window, not only its slope. So the weaker condition is paid for with the smoothness assumption. Against this: ln Omega_H for a shell of finite width may be smooth although modes are discrete. That is possible, but not shown.
- **One combination.** Even with every condition granted, the data are G, hbar and one unknown, eta. A test needs eta from the dynamics. The text says this (124, 326).

## e. Overall

The core is a sound conditional derivation. I found no circle and no algebraic error in the parts I checked. The weak points are the bridge between the two descriptions (2 to 5), the length and status of the condition list (6, 11, 12), and a few sentences stronger than their support (7, 9).

## f. Exposure

Before reading I saw, in material attached to my assignment, an owner's note listing accepted findings of an earlier review ("Round 1"). It covered finiteness and reversal symmetry being unnecessary under replacement conditions; weaker energy conditions; J1 being sufficient but not necessary; a conditional link between a universal action scale and a common entropy density; selection of statistical weights being open; exact balance, exact proportionality and the second-order energy clause being incompatible; and 1/4 not needing the mode count. I also saw the repository's contributor rules, which mention past overclaims. Findings 7 and 10, and parts of 2 and 8, are therefore **not blind**, nor is my remark on finiteness under C2. I checked them against the text, but they shouldn't count as independent confirmation.

Not read closely: most of 3.3 (212 to 310, sampled by keyword), the proofs in 128-154, the boost calculation in 674, and the closure theorems in 178. No neutrino values met in what I read.
