# Separated correlations and independent choices

WP-2 research for #2131 and draft #2132, M2 and M4 of #1973. Conditional research for owner assessment after one non-author review cycle. No framework premise is changed. No scientific exchange with parallel programmes.

**Question.** The [previous contact calculation](../contact-followup/PHYSICAL.md) supplies a conditional separated prediction. What must an actual response mechanism supply if the measurement choices come from independent sources, the stations keep records and the apparatus can change?

**Baseline.** [Released Main §3.3](../../../../../papers/Main.md#33-bell-inequality-violations) already rules out screened responses outside the microscopic graph cones. It also gives the necessary lower bound $(|S|-2)/2$ on the weight of tables with any hidden remote dependence. It retains measurement independence on the response variables. This investigation distinguishes that condition from two fair switches passing a statistical independence test. It also distinguishes ordinary propagation distances from the actual graph of an interaction.

**Common target.** Prepare opposite z poles, split by the proposed partial swap at angle π/4, then separate them. Each party either reads z directly or first interacts once through π/6 with a fresh partner, +x at Alice or +y at Bob. The pulled-back axes for the latter choices are $3z/4+\sqrt{3}y/4$ and $3z/4-\sqrt{3}x/4$. The split pair has zero singles and correlation tensor $-zz^\top+xy^\top-yx^\top$. Thus the four products have means $(-1,-3/4,-3/4,-3/8)$ in order 00,01,10,11 and marginals are fair. This finite test, first proposed in the preceding review, has CHSH magnitude 17/8. It buys shorter sequences by requiring independently available transverse preparations. MENUS uses the original equatorial construction with a different supply. All comparisons count every trial.

## Decision after one review cycle

**Keep the separated test as a constraint. The contact and the protection still lack a common physical derivation.** In the four-setting experiment, genuinely independent choices rule out a mechanism screened by the shared response data and using only local settings. The observed frequency of the switches cannot establish that independence. A common cause can fit the full table locally if it can tilt either of two conditionally independent coins as far as 5/9. Holding response data fixed and independently replacing the switches removes that option.

One candidate mechanism makes a specific prediction about apparatus construction. A receiver must be able to choose among many ways of comparing a sum, yet be unable to save the separate operands of a single collision. With the specified equal speeds and a common source of impacts, hiding closed excursions under all those comparisons forces three signal coordinates and the cosine law. Keeping a second copy or learning the sign of the current impact breaks the protection. Restricting the comparisons to separate blocks instead can hide an algebraic Bell score of four. These are physical alternatives even though the individual local readings can look equally random.

The same protected comparison gives the quantum two-bit retrieval bound **if** the receiver gets the separately specified opaque storage, complete product tests and restricted continuations. It does not supply a contact that mixes both inputs coherently and preserves the required joint statistics afterward. A device can pass the four joint distributions and a scalar ceiling on each identifiable branch, yet fail a two-use test. The first physical question for any successor is whether an independently motivated dynamics can allow the alternative comparisons while preventing a second read, including in the waste and under repeated two-output contacts. A second question is how to implement the independent setting changes while keeping the response ensemble fixed.

## Read by question

| Question | Evidence and boundary |
|---|---|
| Could ordinary looking setting coins conceal a common cause? | [Choice costs](CHOICES.md) gives exact probability floors and certified information intervals for the whole target. Conditioning variables and the physical meaning of interventions matter. |
| How could a remote interaction be invisible in local records? | [Construction](CONSTRUCTION.md) supplies a directed single-use contour and comparator model, including adaptive controllers, failed alternatives and a finite variant. It is an engineered example with real and discrete versions. |
| Why this geometry? | [Selection](SELECTION.md) starts with unknown travel times and unknown impacts. No-signalling for closed paths forces a Euclidean norm and, with equal speeds and full linear comparisons, dimension three. A two-block counterexample tests incomplete meter access. |
| What extra record can an enlarged apparatus retain? | [Records](RECORDS.md) derives approximate simulation from the sharp bit with optimal square-root order and tests the delayed retrieval implication under an extra storage rule. |
| What changes with many settings? | [Menus](MENUS.md) proves sharp common-record prediction bounds, a finite six-setting example and resource laws for the specified contact controls. Time, precision and menus are charged separately. |
| What must be renewed? | [Reuse](REUSE.md) gives reference-history entropy and forecasting inequalities, a matching schedule and a two-use attack on calibration by scalar bounds. |

These papers concern different classes. In particular the contour construction fits the table and the ideal cosine family. It does not derive the contact transformation, produce the required apparatus from generic initial conditions, or select general quantum dynamics. The ability to implement a delayed parity-hidden message and two interrogation settings is an additional condition. The deterministic microscopic constructions use a preparation ensemble. Nothing here reinstates fundamental reversibility, microscopic linearity or finite total state space.

See [review corrections and controls](BOUNDARIES.md) for the information leak in the first contact extension, the stronger-than-quantum finite detector, robustness with ties and the failure of uniform dimension selection on irregular speed shells.

## Replay

From this directory run the following with Python 3.12 and prebuilt Lean 4.33.0 (Std only). Enable assertions. No compilation of Mathlib or shared build edit is needed.

~~~sh
python3 -IB certify.py
python3 -IB crosscheck.py
python3 -IB ports.py
python3 -IB shell.py
python3 -IB limits.py
python3 -IB menus.py
python3 -IB stream.py
lean -j1 History.lean
lean -j1 Forecast.lean
~~~

* certify and crosscheck use rational arithmetic for the information enclosures in CHOICES, 33 floor cases per curve, dual vertices at four ratios and a 17 by 17 error grid. The score-only comparison uses floats. The analytic reductions are paper arguments.
* ports checks the four rational correlations, remote switch fractions 1/8 and 3/16 for this particular mechanism, stronger foil, 2,197 three-site command profiles, a two-tick example and 48-symbol finite control. shell checks a three-leg reversal with TV 0 versus 1/6 and 520 residual-record comparisons.
* limits separately checks the alternative source sectors, new finite detector commands, delayed retrieval, a triangle exposing the detector and the two-date choice defect.
* menus checks finite instances and numerical limits including the three-setting-per-wing example at 32 pulses, path cost near 0.460535 and limiting coefficient near 2.002574. The estimates come from proofs. Individual finite-precision checks are diagnostics, with tolerances in the code.
* stream checks both exact calendars, the one-use peak 14/5 and the two-use value 74/25. Entropy evaluations are rounded.
* Both Lean files should finish with only propext, Classical.choice and Quot.sound in the printed inventories. History proves the path and weighted Bayes error inequalities under stated marginal joins. Forecast proves the grouped counting inequality allowing setting bias. Both use finite lists and rational masses. They do not certify the entropy conversion, physical hypotheses, continuum geometry, limiting rates or apparatus constructions. No previous theorem on product no-signalling supplies these repeated-play reductions.

The review verdicts are tracked on draft #2132. A repository CI pass concerns compatibility. These research results have no empirical or literature priority claim.
