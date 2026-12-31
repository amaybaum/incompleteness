# Verification and limits

Provisional WP-2 research under #2131, outside the governed verification corpus. Run in this directory with Python 3.12 and optionally a prebuilt Lean 4.33.0 (Std only).

~~~sh
python3 -IB capture.py
python3 -IB polygon.py
lean -j1 Ceiling.lean
~~~

Each must exit 0. Keep Python assertions enabled. The first two emit JSON after all controls. Floating comparisons allow rounding and are diagnostics. The mathematical arguments are in FRONTS, RIGIDITY and POLYGONS.

* **capture.py** independently bisects 49,152 free trajectories up to the first encounter with a vertical grating. It tests both the side and eight bins of time against integrated (1). The largest absolute bin error here was about 0.000228, below one midpoint weight plus numerical tolerance. This checks a one-dimensional projection with turning. The finite-array continuous lower bounds at $(M,N)=(4,16),(16,256),(64,4096)$ and rate 4.3 are approximately 0.78063, 0.84149 and 0.85074. The two midpoint resolutions illustrate numerical convergence, with no certified quadrature error. The angular compression control gives 0.947214 at ratio 0.5. For the quarter-symmetric distortion, the witness with angular parameter separation $\pi/2-8a$ has excess divided by $a^2$ between 2.5 and 2.84 at five decreasing amplitudes. Right angles alone miss this departure.
* **polygon.py** enumerates polar face normals for 23 even sizes from 4 to 48 using quarter-edge grids. Each row gives size, optimized success and the probability gap in the later midpoint test. The first four scores round to 1, 0.875, 0.85355339 and 0.85676275. At eight sides the gap rounds to 0.07322330. The proof of (P) determines why this grid contains a maximizer.
* **Ceiling.lean** verifies the squared fair-score inequality for four arbitrary rational disk vectors and two rational disk reads, after centering the read biases. In FRONTS §3 the actual probability is $1/2+S/16$. The declaration `diskCeiling` concludes $S^2\le32$. Auxiliary declarations `sqpos`, `unitDot` and `fourTerms` express positivity, a projection bound and a sum of squares. Each reports exactly `propext`, `Classical.choice` and `Quot.sound`. The real inequality follows on paper by continuity and density (shrink boundary vectors before approximating). It does not establish the probability reduction, real extension, attainability, flux formula, dynamic converse, polygon classification or the physical interpretation.

The principal contact tests use

~~~sh
python3 -IB contact.py
python3 -IB curvature.py
lean -j1 Curvature.lean
~~~

* **contact.py** is the relevant selection of C's controls. It compares 15 real moment coordinates at three times to a complex partial swap, checks the second derivative at a forbidden outcome in dimensions 3 and 7, the noisy and square foils, deterministic classical maps, both parity mixtures and all eight conditional scores of the exact two-slot pulse protocol. Expect minimum derivatives 0 and approximately −0.302776, square 1, classical 0.75 and two-slot scores about 0.85355339. The short matrix series, trigonometric data and Poisson sum are numerical checks at fixed parameters. The optimized seven-coordinate negative second derivative is also $(6-\sqrt{52})/4$ analytically.
* **curvature.py** independently contracts the tensor twice on signed basis inputs using rational arithmetic for dimensions 3 through 9, then a separate seven-axis example. Columns give dimension, number of settings, squared tensor norm, minimum and average derivatives. The final row is `7 84 42 -3/10 -3/10`. The control tests the finite average in AXES, including synthetic tensors outside the contact hypotheses.
* **Curvature.lean** formalizes list aggregation conditional on entry and count identities as specified in AXES. The declarations `Curvature.budget`, `Curvature.deficit` and `Curvature.noContact` report the same three axioms as Ceiling. These modules are standalone local kernel checks on rational components. The hosted repository checks do not certify these scientific arguments.

The tests of SEPARATIONS are elementary finite sums and integrals given there. Numerical comparisons alone would not establish the sharp claims. The separate first-attempt programs, hypotheses and adverse trials are retained with the owner packet. They cover additional provisional alternatives that are not part of the decision.
