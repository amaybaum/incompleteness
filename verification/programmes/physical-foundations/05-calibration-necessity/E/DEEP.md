# Lead 1, depth: which weight on the hidden states? (explorer E)
Read: SELECTION, X/PROOFS, Y/OWN 5, X/Cal.lean, GR l.20, 58-108, 122-172, 206-218, 634-706, record 04 REPORT; record 03 by keyword only. [Main] not read.
Setting: X = all total states; phi: X -> X the law; D, U = "probe down / up"; e = energy step; P = a weight of total mass 1.

## Verdict first
- Find 1 of FIRST.md is true as mathematics but was **stated too strongly**. It is not a contradiction in GR. Downgraded to: "the canonical (uniform) weight of GR l.20 gives infinite temperature; what makes it thermal is fixing the total energy".
- The positive result is stronger than I expected: one premise W does the work of five, and it is also necessary.
- But W is close to the conclusion. It is a cleaner premise, not a derivation.

## a. Premise W and its converse
**W.** The law phi leaves one probability weight P on the total states unchanged, and in P the probe has the odds P(U)/P(D) = exp[s_H(after) - s_H(before)], at first order exp(-beta e).
**A1 (sufficient).** W gives r(D->U)/r(U->D) = P(U)/P(D). *Proof:* X1; flows across the cut are equal because P(phi^-1 U) = P(U); divide by P(D), P(U). Rates are averages over P restricted to D or U. PROVED (LEAN core: X's `two_state_balance`).
**A2 (converse).** For ANY unchanged probability weight with nonzero flow: ratio = exp(-beta e) IFF P(U)/P(D) = exp(-beta e). Same line read backwards. PROVED. So within "some unchanged weight" nothing weaker than W works. Any set of conditions that gives the ratio gives W's odds.
**A3 (many probe states).** If the allowed one-step changes of the probe form a chain or a tree (e.g. a ladder, one rung per step), detailed balance holds on every link without reversal symmetry. *Proof:* cutting one link splits the states in two; apply A1 to the cut; only that link crosses it. PROVED. Reversal is needed only when the probe graph has loops (X: `three_state_current`).
**A4 (fixed hidden prior: energy conservation comes out).** Let the prior mu(h) be the same for all visible starts, p(i) the visible weight, phi one-to-one on a finite set, all weights positive. The product p x mu is unchanged IFF K = -ln p(i) - ln mu(h) is conserved by phi in every single move. *Proof:* invariance under a bijection means equal weight at x and phi(x). PROVED. With p(U)/p(D) = exp(-beta e), every move D->U lowers -ln mu(h) by exactly beta e. So "an unchanged non-uniform product weight" already IS a conserved additive energy, E_hidden = -(1/beta) ln mu + const. For uniform weight K is constant and says nothing.
**What each old premise was for:** finite total system -> only to norm the uniform weight; shell -> to make the odds non-trivial; uniform on the shell -> to read odds as a count; reversal, reversal-even states -> only for looped probe graphs. None is needed under W.
**What W does not give.** beta. In A4 any beta fits any count: a product Gibbs weight has beta as a free number. The link beta = ds_H/dE enters only through the words "odds = exp(change of s_H)". So the count premise in its smallest form is: **at the horizon, log odds of the unchanged weight = change of eta A.** Plus first law and energy clause J1, untouched.

## b. Infinite hidden sector
**Statement.** W needs a probability weight, not a finite set. "Only ratios of an infinite measure" is NOT enough: on the whole numbers with n -> n+1 and equal weights, U = {n >= 0}: flow into U is 1, out of U is 0, though the weight is unchanged. PROVED. Repair: P(U), P(D) finite, or a family of finite shells.
**Example B1 (infinite, one-to-one, no shell).** Hidden bits h_n, n any integer, independent with odds q = exp(-beta e); swap v with h_0, then shift the hidden row. P is unchanged; r(D->U) = q/(1+q), r(U->D) = 1/(1+q). Ratio exactly q, at every number of steps. Total energy is infinite.
**Example B2 (infinite, NOT one-to-one, NOT linear).** Bits h_0, h_1, ...: first swap h_1, h_2 if h_0 = 1 (nonlinear, keeps energy); then v := h_0, shift down, forget old v. Two starts give one result, P is still unchanged. Ratio q at 1, 2, 3 steps. PROVED (independent bits stay independent); COMPUTED exactly, deep.py.
So **neither finiteness, nor invertibility, nor linearity, nor reversal** enters. In a FINITE set, though, an unchanged weight lives only on states where phi is one-to-one, so B2 is truly an infinite case.
**B3 (important).** In B1 and B2 the same law phi keeps the weight for EVERY q, including q = 1 (ratio 1). So law, cut and mode count do not choose the temperature. Weight selection can't be removed by studying phi alone. PROVED by example.

## c. Clash with the uniform prior: what the text already says
Concessions:
- l.92: a bare visible law "read off a closed unitary would be bistochastic ... giving ratio 1, the infinite-temperature value ... so H-slope requires the ancilla-carrying form together with a detector gap, an interaction and an identification of ... channels."
- l.102: "[Main]'s channel uses a fixed hidden prior; substituting one for the other would replace a product preparation by a correlated ensemble and a different projection theorem."
- l.104: "The finite representation admits different fixed hidden priors for the same update and partition. Selection of the physical slope remains an additional condition." (This is B3 in words.)
- l.86: sameness of transitions is an unproved "identification of observables".
**No sentence in what I read says that the uniform-prior law is the thermal law.** Nearest: l.160, both temperatures "refer to the same physical degrees of freedom", with T_ij reconstructed under the uniform prior of l.128; but it adds "the matching does not use it". And l.20(ii): the description is fixed "under the canonical measure ... selected by maximal entropy". Hence the downgrade.
**What is left beyond the text**
1. The ratio-1 result covers the MARGINAL after tracing out hidden states with uniform prior, for every one-to-one phi and every number of steps, not only a closed visible unitary.
2. **Where the temperature goes.** Uniform weight on everything is a mixture of energy shells. Each inner shell is thermal; the mixture has ratio exactly 1. COMPUTED: 6 hidden levels with 2^E states, arbitrary shell-keeping bijection without reversal symmetry: every inner shell gives 1/2, all together 1. The top edge shell, where "down" is impossible, holds 32 of 63 "up" states and cancels the rest. With beta > 0 the uniform weight always sits at such an edge. So the missing step is: **fix the total energy (or the horizon area) as known**, and the weight then depends on the visible state. That is exactly the "correlated ensemble" that l.102 says needs a different projection theorem.
3. So l.102's conclusion "H-shell is not load-bearing" is only half right: the calibration needs no Gibbs form of the shell, but it does need the dependence of the hidden weight on the visible energy (or a Gibbs product prior), and a uniform fixed prior has neither.
**Escapes checked**
- Several steps: phi^n is also one-to-one; still ratio 1.
- Conditioning on the past: can give ratio other than 1, but it replaces the uniform weight by another one.
- Coarse visible states: ratio = g_U/g_D, a count of visible states, not s_H.
- Detector + visible rest: thermal if the visible rest carries thermal weights. Works, but then the temperature sits in the visible preparation, and the hidden count doesn't produce it.
- Conditioning on total energy: works; this is W.

## d. Does the boundary-only lemma (l.128-150) survive?
- **Part (a), any fixed prior mu:** yes, unchanged. The result after n steps does not depend on d, so T_ij = Sum_b mu_B(b) [...], mu_B the share of mu on B_n. Neither uniform nor product form is needed. PROVED.
- **Part (a), fixed total energy:** the law is still decided inside the cone, but the weight of b given visible i is ~ Omega_deep(E - e_i - e_b): the deep sector enters through its slope. So "deep-sector size is gauge" becomes "deep sectors with the same slope are equivalent". PROVED for additive energy. H-count's clause that the deep part has no energy-dependent multiplicity is just what removes this, but then all of beta must come from B_n. For small n, B_n is the neighbourhood of V, so a laboratory far inside sees no horizon mode at all within n steps; the thermal weight must reach it as a prior.
- **Part (b):** the proof counts d's, so it needs repair. With H-BD read in weight, and additive conserved energy, the weight lost per step gets a factor exp[beta(E_VB(0) - E_VB(s))]. Bound: 2 (Delta t/tau_BD) Sum_s exp[beta(E_VB(0) - E_VB(s))]. PROVED under these readings. It is the old bound if the reference path keeps the energy of V+B; useless if V+B hands energy much larger than 1/beta to the deep part.

## e. Attempts to break it
1. *"W is the conclusion in other words."* Largely true (A2). Gain: five premises were not needed, and the remaining content is one sentence. It is NOT progress on why the odds are exp(change of eta A). With W one may even define s_H as log odds; then "count" has no job (agrees with X4 and my find 2c).
2. *Does W hide finiteness?* No (B1). *Hide reversibility?* No (B2). *Hide energy conservation?* For a fixed-prior weight YES (A4); for a shell weight energy is named outright. So J1 isn't removed: that conserved K must be the horizon's energy.
3. *Is stationarity itself safe?* It is a real assumption: a horizon that only grows has no unchanged weight. W says "stationary horizon", in line with the exact de Sitter scope.
4. *Does P have to be the observer's weight?* Yes, open: which weight an embedded observer may use depends on [Main] (Lemma 3, the projection theorem). Not examined; left open.
5. *Is ratio 1 of the uniform weight an artefact of finite edges?* In the infinite case with uniform bits it is 1 too (B1, q = 1), without edges. So no.
6. *Independence of successive kicks.* A1 is about one step in P; rates over long times average over P only if P is the weight actually sampled (mixing). ARGUED.

## Consequence for the framework
Replace, in H-count: finite total system + shell + uniform weight + reversal + reversal-even states, by W (loops: add reversal). The open question becomes one line: **why does an embedded observer's weight fix the total energy, when the canonical weight of GR l.20 does not?** Uniform-with-energy-known = thermal; uniform-with-energy-unknown = infinite temperature.

Lean: no new file; the core is X's `two_state_balance`; A2-A4 and d are paper proofs. Compute 0.05 s, all runs worked (COMPUTE.log).
