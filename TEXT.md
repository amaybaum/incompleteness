# Passages


## GR

86: **Classical microreversibility already gives the classical half.** With $M_i$ the shell microstates compatible with visible macrostate $i$, $N_i=|M_i|$ and $N_{ij}=|\{x\in M_i:\varphi(x)\in M_j\}|$, time-reversal invariance and time-reversal-even coarse states give a bijection between $i\to j$ and $j\to i$ trajectories, so $N_{ij}=N_{ji}$ and hence $N_iP_{ij}=N_jP_{ji}$ exactly. With $N_i=\Omega_H(E-e_i)$ this yields $\ln(P_{ij}/P_{ji})=-\beta_E(e_j-e_i)+\tfrac12 s_H''(E)(e_j^2-e_i^2)+\cdots$, with $\beta_E=s_H'(E)$ taking the boundary-count value above under H-count — the thermal rate ratio from finite deterministic reversible counting, with no quantum mechanics. Equating the two descriptions of the same observable rate ratio gives $\beta_E\Delta E=\tau_K\Delta\omega$ up to two corrections, of second or higher order in the energies $e_i,e_j$ and in $\Delta\omega$, hence $dE/d\omega=\tau_K/\beta_E$ in the infrared, with $e_i$ and $e_j$ both tending to zero. With H-balance at the finite frequencies of a set of levels connected by identified transitions it gives $E_n=\hbar\omega_n+E_0$ for these levels, to first order in the exchanged energies. To that order, the proportionality of level differences that naive H-energy assumed follows from thermal rate consistency. A relation between the generators as operators does not follow. The remaining qualification is an identification of observables — that the classical shell transitions and the frequency-resolved detector transitions are the same operational transitions — which, if it requires arbitrary detector couplings, touches the coherent operational completion, which §3.3 characterizes, within complex matrix kinematics taken as given, by completion conditions whose physical sourcing is open.

[...]

90: **H-slope: the minimal condition the calibration needs, and its status.** Only the infrared slope is load-bearing. Writing the classical shell rate ratio $R_E$ and the observer frequency response $R_\omega$ for the same operational transition with $\Delta E=E(\omega)$ measured from the reference level $e_i=0$, $E(0)=0$, and $-\partial_{\Delta E}\ln R_E|_0=\beta_E$, the single requirement is $-\partial_\omega\ln R_\omega|_0=\tau_K$ (**H-slope**), whence, with $\beta_E$ at its H-count value, $E'(0)=\tau_K/\beta_E=c^3\epsilon^2/(4G\sigma)=\hbar$. Expanding $\ln R_E=-\beta_EE+BE^2+\cdots$, $\ln R_\omega=-\tau_K\omega+C\omega^2+\cdots$ and $E(\omega)=a\omega+d\omega^2+\cdots$ gives $\beta_Ea=\tau_K$ at first order exactly: with H-slope taken as exact, the finite-bath and lattice-dispersion corrections alter $d$ and higher coefficients, not the linear IR action scale. The support that the H-Hawking conditions give to H-slope is approximate: §8.5 estimates a relative departure of the horizon temperature of order at most $\tfrac19(\epsilon_{\rm lat}\kappa/c^2)^2$, and whether the departure vanishes at zero frequency is open. Statements at finite frequency across a connected spectrum require full H-balance. With energies measured from the lowest state, it gives $s_H(E)-s_H(E-e_n)=\tau_K\omega_n$. Under the second-order energy clause, division by $\beta_E$ gives $e_n+e_n^2/E_{\rm dS}+O(e_n^3)=\hbar\omega_n$, a relative correction of order $\hbar\omega_n/E_{\rm dS}$; the first-order clause does not fix its size. The relation $E_n=\hbar\omega_n+E_0$ therefore holds to first order, and would be exact only for an entropy exactly linear in the exchanged energies.

92: **H-balance is a selection condition, not a representation theorem.** [Main]'s intervention-dilation theorem realizes any finite action-labelled conditional family with one finite reversible dynamics, a fixed prior and permutation interventions. Take a two-gap probe with $\omega_2=2\omega_1$ and $R(\omega_1)=R(\omega_2)=\tfrac12$: thermality at gap one forces $\tau=\ln2/\omega_1$ and hence $R(\omega_2)=\tfrac14$, so the family is nonthermal for every common inverse temperature — yet it is OI-realizable. So finite realization, reversibility and finite intervention statistics do not give H-balance, and by the $\alpha$-vacuum slope above the failure already occurs at H-slope. Note also that a bare visible-space transition law read off a closed unitary would be bistochastic — for two levels the forward and reverse moduli coincide, giving ratio $1$, the infinite-temperature value — which is one more reason that form is unavailable in general (Main §3.1); so H-slope requires the ancilla-carrying $Q_{\rm fb}$ form together with a detector gap, an interaction and an identification of excitation and de-excitation channels. Those are exactly the structures the composite and coherent instrument lift leaves open. **H-slope is therefore not an independent bridge to gravity; it is a horizon-specific selection test on that open lift.** Complete passivity is the natural candidate selector — it forces every transition to carry one common temperature and singles out Gibbs/KMS states — but it quantifies over composites, so invoking it relocates H-slope into the same open layer rather than discharging it.

94: **The gap equation in its cleanest form: $\hbar=\tau_K/\beta_E$.** Write the emergent evolution as $U_t=e^{-it\Omega_{\rm eff}}$ with $[\Omega_{\rm eff}]=\text{time}^{-1}$. Before the action scale is fixed the physical energy generator can only be $H_{\rm phys}=a_*\Omega_{\rm eff}$ for some universal $a_*$ with units of action; determining $a_*$ is what this section does, so it must not be set to $\hbar$ in advance. Classical horizon counting supplies an inverse energy, $\beta_E=\partial s_H/\partial E=8\pi G\sigma/(c^2\kappa\epsilon^2)$ under H-count. The emergent horizon state, conditional on H-spectrum, supplies an inverse time, $\tau_K=2\pi c/\kappa$. For a finite system a KMS state for evolution generated by $\Omega$ is Gibbs with exponent $-\tau_K\Omega$. If the same state is Gibbs for $H_{\rm phys}$ at the counted $\beta_E$, then $e^{-\tau_K\Omega_{\rm eff}}=e^{-\beta_Ea_*\Omega_{\rm eff}}$ up to normalization, giving $\tau_K=\beta_Ea_*$ and
95: $$
96:  a_*=\frac{\tau_K}{\beta_E}=\frac{2\pi c/\kappa}{8\pi G\sigma/(c^2\kappa\epsilon^2)}=\frac{c^3\epsilon^2}{4G\sigma}=\hbar .
97: $$
98: The action scale is exactly the conversion between an inverse-energy temperature obtained classically under H-count and an inverse-time KMS period obtained independently of it. No quantum mechanics enters the classical side and no $\hbar$ is inserted into $\tau_K$ beforehand.

[...]

116: $$T_{\text{cl}} = \frac{c^2 \epsilon^2 \kappa}{8\pi G k_B \sigma}$$

118: For de Sitter ($\kappa = cH$): $k_B T_{\text{cl}} = c^3 \epsilon^2 H / (8\pi G \sigma)$. No $\hbar$ appears. Every value quoted here and in the companion papers assumes $\sigma = 1$, one nat per boundary mode. That is an assumption about the entropy of a mode, not a choice of units, since entropy is already measured in nats; under the bound $\sigma \leq \ln q$ it is unavailable for a single mode with $q = 2$.

[...]

160: **Step 4: Thermal self-consistency.** The classical substratum assigns the partition boundary a temperature $k_B T_{\text{cl}} = c^2 \epsilon^2 \kappa / (8\pi G \sigma)$ (§3.1), containing no $\hbar$. The emergent QFT of Part I lives on this classical background. On the exact de Sitter calibration of §2 that background has a bifurcate Killing horizon with surface gravity $\kappa$, and regularity of the Wick-rotated metric requires Euclidean period $\beta = 2\pi c/\kappa$, giving a KMS state at $T_Q = \hbar\kappa/(2\pi c k_B)$ with $\hbar$ unknown. Two scope limits apply and are load-bearing. First, periodicity is not inherited by every QFT on this background: a preferred-frame dispersive lattice theory satisfies it only under the H-Hawking conditions of §8.5, and the dispersive-Hawking literature supplies counterexamples where they fail, so periodicity does not hold for every QFT on this background. Second, the KMS temperature parameter is fixed kinematically by $\kappa$; whether the emergent state belongs to that KMS class is state-dependent, and which class it occupies is H-spectrum, which §2 records as underivable from S1–S4. The equality below is therefore a conditional infrared calibration, not a theorem within the derived QFT. The two temperatures are computed independently — $T_{\text{cl}}$ from the classical substratum alone (no QM), $T_Q$ from the emergent QFT alone (no classical substratum details) — but they refer to the **same physical degrees of freedom**: the boundary modes $V \times B$ across which $H_{\text{int}}$ couples the visible and hidden sectors. Under H-BD and (FVB), Step 2's boundary-only dependence shows that the visible transition data from which the emergent QFT is reconstructed are fixed, up to $\mathcal{O}(t/\tau_{BD})$, by these same $V \times B$ dynamics; the matching does not use it, the identification of the two descriptions' transitions being part of H-slope (§2.3). H-slope fixes the frequency slope for the same operational transitions as those counted under H-count. The slopes satisfy $\beta_E\hbar=\tau_K$. In temperature units, this is $T_{\text{cl}}=T_Q$ for the calibration:

162: $$\frac{c^2 \epsilon^2 \kappa}{8\pi G\sigma} = \frac{\hbar \kappa}{2\pi c}$$

[...]

170: The gap equation determines the action scale from the boundary count and the matched transition slopes. H-count gives the scalar inverse-energy slope $\beta_E$. H-slope supplies $\tau_K$ for the identified transitions. The finite-horizon fixed-basis representation of [Main] by itself fixes neither the physical calibration nor a coherent operational completion (§3.3).

[...]


## Book, chapter 7

50: **Step 4 (thermal self-consistency).** On exact de Sitter the KMS frequency scale is set by the Euclidean period $\tau_K=2\pi c/\kappa$ under the stated horizon and state conditions. The corresponding temperature is $k_BT_Q=\hbar/\tau_K$. The calibration itself uses the infrared slope H-slope, taken as exact. The support from the horizon conditions is approximate, up to a Planck-suppressed departure whose behaviour at zero frequency is open [GR §8.5].

52: The frequency slope is matched to the classical energy slope $\beta_E$ for the same operational transitions under H-count. The classical rates, with symmetric detailed balance, have the slope $\beta_E$ when the counts are, to first order, the shell weights [GR §2.3]; which hidden weights realize the identification with the emergent transitions is open. On these conditions $\beta_E\hbar=\tau_K$, or $T_{\rm cl}=T_Q$ in temperature units:
53: $$\frac{c^2 \epsilon^2 \kappa}{8\pi G \sigma} = \frac{\hbar \kappa}{2\pi c}.$$
54: The common surface gravity $\kappa$ cancels. Solving gives
55: $$\boxed{\hbar = \frac{c^3 \epsilon^2}{4G\sigma}}.$$


[...]


## Book, appendix B

196: **Step 3: Dimensional determination.** The thermal matching of Step 4 expresses $\hbar$ through boundary quantities, the classical temperature under H-count (Chapter 7 §7.3); the dimensional argument checks the form of that result. The boundary carries both *local* geometric data ($\epsilon$, $\kappa$, and the constants $c$, $G$ of the classical Hamiltonian) and a *global* quantity: the total area $A$, which forms the dimensionless ratio $A/\epsilon^2 = S_{\text{dS}}/\sigma$. If $\hbar$ depended on $S_{\text{dS}}$, it would be observer-dependent — different observers have different horizon areas — contradicting the universality of the emergent action scale. The surface gravity $\kappa$ is excluded because it varies between observers and epochs while $\hbar$ is observed to be universal across observers and constant in time.

198: The unique combination of $c$, $G$, $\epsilon$ with dimensions of action is
199: $$\hbar = \beta \frac{c^3 \epsilon^2}{G}$$
200: with unknown dimensionless coefficient $\beta$.

202: **Step 4: Thermal self-consistency.** On the H-count branch, with a finite counting model, a conserved energy shell, one boundary mode of entropy $\sigma$ per area $\epsilon^2$ and an exchanged energy that equals, to first order, the change of the mass seen at the horizon at fixed $\Lambda$ ([GR §2.3]), the classical first law gives
203: $$k_B T_{\text{cl}} = \frac{c^2 \epsilon^2 \kappa}{8\pi G \sigma}$$
204: containing no $\hbar$. This is computable entirely from classical-horizon thermodynamics with no reference to quantum mechanics.

206: On the exact de Sitter calibration, the emergent QFT of the framework's Part I content lives on a classical background that has a bifurcate Killing horizon with surface gravity $\kappa$ (the bifurcate structure presupposes emergent local boost invariance at the horizon, a dependency carried in [GR §8.5]). Regularity of the Wick-rotated metric at the horizon requires Euclidean period $\beta = 2\pi c / \kappa$; any QFT on this background — including a lattice-regularized one — is periodic in imaginary time with that period only under the H-Hawking conditions, giving a KMS state at temperature
207: $$T_Q = \frac{\hbar \kappa}{2\pi c k_B}$$
208: with $\hbar$ unknown. The periodicity holds under the H-Hawking conditions and the KMS identification requires the emergent state to belong to that class (H-spectrum), so the matching below is a conditional infrared calibration, not a theorem within the derived QFT ([GR §3.2]).

210: The two temperatures are computed independently — $T_{\text{cl}}$ from the classical substratum alone (no QM), $T_Q$ from the emergent QFT alone (no classical substratum details) — but they refer to the *same physical degrees of freedom*: the boundary modes $V \times B$ across which $H_{\text{int}}$ couples the visible and hidden sectors. Under H-BD and (FVB), Step 1's boundary-only dependence shows that the visible transition data from which the emergent QFT is reconstructed are fixed, up to $\mathcal{O}(t/\tau_{BD})$, by these same $V \times B$ dynamics; the matching does not use it, the identification of the two descriptions' transitions being part of H-slope. Temperature is a state property; two complete descriptions of the same modes cannot assign different temperatures without logical contradiction. The matching $T_{\text{cl}}=T_Q$ identifies the slopes on the same transitions by $\tau_K=\hbar\beta_E$, where $\beta_E=(k_B T_{\text{cl}})^{-1}$. It requires H-count and H-slope, with the same operational transitions and the stated horizon conditions (Chapter 7 §7.3 and [GR §§2.3, 8.5]). This gives
211: $$\frac{c^2 \epsilon^2 \kappa}{8\pi G \sigma} = \frac{\hbar \kappa}{2\pi c}$$

213: For transition rates satisfying detailed balance, $p_m W_{m\to n}=p_n W_{n\to m}$. On a connected graph with the KMS slope for the stated transitions, the ratio is $W_{m\to n}/W_{n\to m}=p_n/p_m=\exp[-\tau_K(\omega_n-\omega_m)]$. This fixes the populations. A Gibbs density matrix additionally requires control of coherences, for instance a diagonal state in that basis.

215: The surface gravity $\kappa$ cancels — a non-trivial cross-check on Step 3, which excluded $\kappa$ from $\hbar$ on observer-universality grounds. Solving:
216: $$\boxed{\hbar = \frac{c^3 \epsilon^2}{4G\sigma}}$$

218: The derivation is a gap equation: $\epsilon$ is the free geometric input, $\hbar$ is the output. The gap equation calibrates the action scale conditional on identifying the two transition slopes. Fixed-basis data alone leave the energy scale and the physical QFT reconstruction open.

220: The KMS periodicity is a *geometric* condition (Euclidean smoothness at the horizon), not a quantum condition; it does not assume $\hbar$. The $\hbar$ enters only through the emergent QFT's *interpretation* of this periodicity as a temperature. The matching is therefore between a geometric quantity (periodicity) and an emergent quantity (temperature), not between two quantities that both assume $\hbar$.

[...]


## Book, appendix C

226: *Step 1.* Under the canonical measure of Lemma 3 of Chapter 1, the framework's partition-relativity result proves that the emergent description is determined by the partition. This is a structural claim about the framework's setup, not a quantum assumption.

228: *Step 2.* Step 1's result concerns the transition probabilities, which determine frequencies, not the action scale: converting a frequency to an energy requires $\hbar$ itself (Appendix B.7), so no value of $\hbar$ follows from the transition data alone.

230: *Step 3.* Dimensional analysis on $c$, $G$ and $\epsilon$ gives $\hbar = \beta \cdot c^3 \epsilon^2 / G$ with unknown dimensionless coefficient $\beta$. This is a consistency check: the functional form is fixed by the matching of Step 4, which also fixes $\beta$.

232: *Step 4.* The KMS periodicity $\beta_E = 2\pi c / \kappa$ follows from Euclidean regularity of the metric at the horizon — a *geometric* condition, not a quantum one. The emergent QFT interprets this periodicity as a temperature $T_Q = \hbar \kappa / (2\pi c k_B)$ with $\hbar$ initially unknown. Matching $T_Q$ to the classical temperature $T_{\text{cl}} = c^2 \epsilon^2 \kappa / (8\pi G k_B \sigma)$, with $\sigma$ the entropy of one boundary mode, fixes $\beta = 1/(4\sigma)$.

234: **The crucial point.** The KMS periodicity does *not* assume $\hbar$. (It does presuppose emergent local boost structure at the horizon — a separate, declared dependency, [GR §8.5] — which is a Lorentz-sector condition, not a quantum one.) It assumes the Wick-rotated metric is smooth at the horizon, which is a condition on the geometry (the imaginary-time geometry must close smoothly at the horizon to avoid a conical singularity). The $\hbar$ enters only through the emergent QFT's interpretation of this periodicity as a temperature. The matching is between a *geometric* quantity (periodicity) and an *emergent* quantity (temperature), not between two quantities that both assume $\hbar$.

236: The structure of the derivation is therefore:
237: - Geometry → KMS periodicity (no $\hbar$ used).
238: - Emergent QFT → temperature from KMS periodicity (with $\hbar$ as unknown).
239: - Classical-temperature matching → $\hbar$ fixed in terms of $\epsilon$ (conditional on H-slope, Chapter 7 §7.3, and the further conditions of [GR §8.5(b)]).

241: The $\hbar$ being "derived" enters only in the second step (as an unknown to be determined), not in the first step (which provides the geometric input independent of $\hbar$). The derivation is therefore non-circular.

[...]
