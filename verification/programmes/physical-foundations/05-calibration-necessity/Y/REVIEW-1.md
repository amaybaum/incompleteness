# Critic Y, phase 2. Review of E/FIRST.md and X/PROOFS.md + Lean
Marks: H holds / N holds narrower / F fails / K known (place). My phase 1 found several of the same things alone (E2, E5b, X2, X5): agreement of one AI family, not outside confirmation. My run: chk2.py (0.02 s).

## Summary
| Item | Verdict |
|---|---|
| E1 bistochastic law | N. The sentence "contradicts H-slope" fails for 3+ states; GR doesn't make the identification, and mostly says so |
| E2 shared probe, area law, 1/4 without count | N. (c) mostly K |
| E3 sigma = ln q | F as a consequence of H-count; H as a conditional statement with (ii) |
| E4 motion, order v^2 | F as stated (order v^2 is an area mismatch); a shape effect remains at v^4 only for literally contracted surfaces |
| E5 additivity; second order | (a) N, (b) H, partly K |
| E6 whole modes | N, core K |
| X1 | H for a true two-level probe |
| X2 (i),(iii),(iv) | H |
| X2 (ii) and "one background" | N, hidden premises; the one-background argument has a gap (counterexample) |
| X3, X4 | H; X4 differential part K |
| X5 | H |
| X6 | computation H; consequence N, orientation part K |
| Lean | proofs match narrower statements than the text attaches to them |

## E1
Bistochasticity and "detailed balance + connected => symmetric" are correct. But H-slope speaks of ONE identified transition and needs neither detailed balance of T nor three thermal pairs. **Counterexample (computed, exact):** three states, |H|=4, uniform prior, counts N = [[1,1,2],[2,1,1],[1,2,1]]. All row and column sums are 4, so a bijection exists. Up/down is 1/2 on 1-2 and on 2-3 (thermal at equal gaps); only 1-3 gives 2. So a uniform-prior law can show a thermal ladder, with a circular flow.
**Corrected:** with uniform product prior, every two-state law, and every connected law with detailed balance, has ratio 1. A thermal law on all pairs is excluded.
**Does GR identify the two laws?** No. L92: a bare visible law from a closed unitary is bistochastic with ratio 1, so the ancilla form is needed. L102: shell-conditioned and fixed prior differ, "a different projection theorem". L104: other fixed priors are allowed. L160: the matching doesn't use Step 2; the identification is part of H-slope. New (not in what I read): the statement for ANY bijection with uniform prior, not just closed unitaries. "False, not open" is too strong; "false for the bare two-state law, open for probe+ancilla" is right. L160's "same physical degrees of freedom" is about modes, not priors: worth clarifying, not refuted.
**Constructive half:** correct for a product prior exp(-beta E_H) (standard: textbook). It chooses the needed beta by hand. "beta = ds_H/dE" also needs ensemble equivalence, s''<0: de Sitter at fixed Lambda has it. For Schwarzschild s''>0 and the canonical sum over the hole's own spectrum diverges, so "no shell needed" doesn't cover black holes.

## E2 and X2
**Is portability a disguised universal hbar?** Partly. Given the matching at each horizon, a_h IS E_p'(0) at h. So "same E_p'(0) at h1,h2" and "hbar_1=hbar_2" are then logically equivalent. It gains content only if E_p'(0) is defined and measurable away from horizons (one matter law). State it so: "ordinary matter has one energy-per-frequency ratio wherever it is" + H-slope => common count slope. It moves the universality assumption from horizons to matter.
**Disguised zeroth law?** No. Temperatures are unequal and no equilibrium between horizons is used; only transitivity through a shared body is similar.
**What "area law forced" conceals:**
1. H-slope at EVERY horizon in the interval. GR calibrates only at exact, empty de Sitter (L56, L104). ds = (tau/a)dE plus the first law is the usual integration dS=dE/T. The count premise has been exchanged for thermality f=1 and j=1 along a whole family: not fewer assumptions, different ones.
2. **A common speed cone.** Record 01 A3 (F4/T3): at exact de Sitter all species see 2pi/H, but at black holes the period goes as 1/c_s^3. "Different probes at one horizon agree without further premise, since tau belongs to the horizon" thus FAILS for species with different speeds at black holes. Going there imports a premise the de Sitter calibration didn't need.
3. A shell, count and first law for the black hole's own hidden sector.
4. Only eta = sigma/eps^2 is forced equal, not eps and sigma separately (E2's wording "same epsilon and sigma ... is a consequence" is wrong).
**One background: gap.** At fixed mass a shared probe gives only s'(A_b(m)) = s'(A_c(m)). **Counterexample (computed):** s'(A)=1+(x-x^3)^2, x=r/R, is a function of mass: equal at both horizons for every mass, not constant (1.0098, 1.0745, 1.1406 at x_b=0.1, 0.3, 0.5). Constancy needs the probe ratio to stay the same ACROSS MASSES too. With that added, X2 (ii) holds on (0,A_N) and (A_N,A_dS) with one eta. The two integration constants may differ unless the count is one continuous function.
**Slopes at both SdS horizons?** Not one thermal state: no stationary state regular on both full bifurcate horizons at unequal temperatures (textbook, from memory). An Unruh-type state, thermal per direction, is a consistent premise, so H-slope PER CHANNEL is available as an assumption. A detector sees the mixture: only Sum w_h(tau_h - a beta_h)=0, one equation for two unknowns; separation needs varied weights and the same weights in both descriptions. Helpful: the static clock is common, so one stationary probe between the horizons suffices; no transport there.
**(iii),(iv)** H. **(c)/X4:** GR L336 already says 1/4 is fixed by Hawking temperature and first law; record 01 A3 F3: one equation under several names. Record 03 table 2.3: common hbar needs only the form of the first law, not its constant. The converse and the f/j factor are not in what I read.

## E3
H-count (L58) fixes s only up to a constant. **Counterexample:** s(A) = N ln q - eta(A_0-A), any eta. It meets E3 (i),(iii),(iv), H-count, first law and the thermal calibration, and sigma = eta eps^2 is free below ln q. So sigma=ln q rests on (ii), no constant. E3 lists that objection itself but headlines "the framework's own counting fixes sigma". The calibration uses the local slope, (ii) an average from zero area.
Record 04 section 3 agrees: sigma is a local slope, 2.3 to 0.2 nats in a model; independent switching near "all links active" gives the wrong sign. E3's reading (fixed links, A labels classes) is a consistent version of "state-dependent count", but N there is fixed while GR's mode number A/eps^2 falls with A. **Corrected:** if entropy classes include every link configuration and s has no constant, sigma = ln q up to ln K/N. The exclusion of small eps and the clash with the alphabet hypothesis hold only then.

## E4 and X6
**E4.** (1+2/gamma)/3 = 1 - v^2/3c^2 is right as a shadow count, but the ordinary area of the same contracted surface falls by the same -v^2/3. **Computed:** links per Euclidean area change by -1.7e-6, -2.8e-5, -5.2e-4 at v=0.1, 0.2, 0.4, about -0.017 v^4. This follows from X6: contraction is l=0 and l=2 at first order, and both keep count/area.
The v^2 effect thus comes from comparing a flat contracted surface with the invariant area A. That mixes two geometries. If link lengths are the metric's lengths in the slice, the cross-section stays intrinsically a round sphere of area A; embedded in a flat slice it is a round sphere (rigidity: textbook), and the count is 3A/2 for any v. E4 survives only if the lattice is tied to far-frame coordinates and not to the metric. That is a separate assumption, contrary to GR's horizon-frame condition. "3e-7 at 10^-3 c" and "most direct test" should be withdrawn or made conditional on it.
**X6.** Algebra H: on each equator mean K4 = 3/4-3/5 = 0.15, doubled 0.3. Consequence N: it tests a cut that MOVES with the deformed horizon. GR L120 says the link count gives the mean density of the empty state, not the change in an exchange; record 04 makes the moving cut one of three readings, already problematic. Orientation dependence is K (GR L120; record 01 A3 F6). New to me: it survives the sphere average at first order through l=4. "Universality forces the count to depend on area alone" holds only if non-spherical exchanges are in the compared class.

## E5, E6
**E5(a)** H, but "one f for all probes and composites" is again universality for matter; H-balance is replaced, not weakened. **(b)** H; same as X5 and my T6. Signs and 2pi, 4pi rechecked. The size-independent form is good; it is GR L69-70 rewritten for de Sitter.
**E6:** no slope below one mode is K (GR L72; record 04 J4, Lean). Holds only if every transition moves whole cells. The finite-step replacement isn't in what I read; exact equality for all n clashes with E5(b), as kappa changes along the steps. exp(-sigma)=1/q inherits E3's gap.

## X1
**H.** The ratio of conditional probabilities P(d->u)/P(u->d)=w(u)/w(d) needs positive w(u),w(d); Lean gives equal FLOWS only. For short times it is the ratio of rates; for longer times it still holds but isn't a rate.
- "The rest" is everything but the probe. Its count is then of horizon + other matter, and H-count's s_H is only the horizon. The slopes agree if that matter is in equilibrium with the horizon at the shell. That should be a stated premise.
- Omega_rest(E-e_u) also needs additive energy (weak coupling), as in GR L102.
- For a many-level probe, cutting "u" against "not u" balances the sum over all other levels, not the pair u,d. The two-state cut is legitimate only if no third level takes part. E1's counterexample shows the failure.
- omega->0 needs a family of two-level probes with shrinking gaps, or one tunable probe: one two-level probe gives one point. X2's "one probe" must mean that family.
- Dropped for this case: reversal symmetry and even coarse states. Not dropped: invariance of the weight. With uniform weight on a finite shell that IS one-to-one, so injectivity is freed only for other weights.

## X3, X5
H. X3: the alpha-vacuum's ln R is odd in frequency, so for f<1 matched by s', second order (X5) doesn't expose the state; it exposes only s. X5's "a portable e(w) can't exist" needs exact balance at both horizons.

## Lean
No sorry or added axiom; run2.out shows standard axioms only. Not covered by Lean although nearby text may suggest it:
- `two_state_balance`: flows, not probability ratio, entropy or slope.
- `portable_forces_count`: s1 j1 f2 = s2 j2 f1 at two horizons. Not X2(ii): no function s(A), no integration, no areas.
- `one_slope_suffices`: assumes the same s*j by using one variable.
- `second_order`, `no_common_law`: coefficient algebra; the expansions and E_dS are paper steps.
- X2(iv): only two of the three directions are in Lean.
run1-failed.out and run1.out are byte-identical (cmp): keep one, marked failed.

## Must be fixed before use
1. X2: add portability across masses; add common speed cone at black holes; list H-slope at every horizon as the price.
2. E3: headline conditional on "no constant". 3. E4: withdraw the v^2 number. 4. E1: restrict to two-state or detailed-balance laws; quote L92, L102, L104, L160.
5. Never count "area law dropped" as a net reduction in premises without naming the replacements.
