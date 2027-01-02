# Corrections and qualifications after independent review

These dispositions govern the interpretation of the preserved author reports and [assessment](../ASSESSMENT.md). Five fresh AI reviewers worked from the designated local snapshots. Their reports are adversarial checks with stated limits. No external scientific verification is claimed.

## [A](A.md) · Supports, refinements and time

Adopt both corrections. “Uncertainty survives” here means every target possibility survives. For a fixed finite distribution compare support preservation with equality of conditional laws only on its positive support. An almost-sure posterior statement need not cover a zero-mass run. The universal posterior statement uses strictly positive mass on each realized old-record and target pair and quantifies over its refinements. Its necessity needs access to those refinements. Gonda et al. Eq. 2.11 uses a single interaction for repeatability. The equilibrium example follows the time and selection restrictions in Dürr et al., including footnote 31. A retained transcript is a jointly accessible record. It cannot combine incompatible experimental choices. R6 quantifies over mathematical sequences, including fresh cells. Physical fresh-cell supply remains a separate task.

## [B](B.md) · Separation and geometry

Adopt the attribution correction. CDP (0908.1583v5) Definition 33 is the premise, Lemma 17 concerns real theory and Lemma 19 treats the pure joint case. The restriction to cell cuts and extension to mixed candidates in B use a finite decomposition. The lifted sharp question averages to one, so every positive term also scores one and has the required marginal. Apply the product result term by term. The hidden-sign example uses a ball of dimension at least two. The support uniqueness required in B is relative to the affine hull at three columns of the same maximizing frame. The disk threshold example permits attenuated readings. The synthesis uses the ball conclusion after R4 in place of a regularity postulate.

## [C](C.md) · Controllers and hidden coordinates

Adopt the stronger explicit hypotheses for §2. The controller is a group of like cells, or R2 and all required extensions hold across its cuts. Work on the full linear spaces spanned by normalized homogeneous states. Global symmetry maps pair-controller products s⊗p to Gₜs⊗Hₜp and respects pair marginals. Local extensions of the contact and its inverse preserve products and act on pair marginals as stated. Conditioning and discard are linear on unnormalized states and on **every** product of a possibly linked pair s with controller q satisfy

    T(s⊗q) = A(s₁) q.

Here T retains the controller after a first-cell yes and discards both cells. The equality includes every hidden controller coordinate. The same rule holds for the questions and either cell used in the residual-program step. Agreement only on later single-cell readings would not suffice. With these hypotheses use the endomorphism p ↦ R(T(U(z⊗p))) on the full controller span. Its eigenvectors pₜ have eigenvalues A(Fₜ(z)₁), constant by connectedness and finite dimensionality. Use the inverse group element and a rotated ready state to obtain the contradictory second preserved question. No arbitrary joint functional is required. The result without these additional conditions is open.

Call the covariance discrepancy an affine score difference. Its direct measurement requires those effects. A lower bound on implementation error under restricted dynamics excludes abstract R3 only if **all** qualifying contacts for the question are covered. A supplied phase reference and a readable clock are physical resources. No derivation of their manufacture is claimed.

## [D](D.md) · Exact and noisy records

Adopt the narrower wording. A perfect record determines one candidate mixture consistent with its record statistics. The question is whether this same mixture matches every other joint entry. For noisy records a collection of separate passes of the inequality does not certify a single matching mixture.

For example, mix the Bell state (00+11)/√2 with white noise at visibility 2/5. With the Bloch ball calibrated, XX−YY+ZZ has expectation 6/5, whereas every product gives at most 1 by Cauchy–Schwarz, including the reflection on the second vector. Yet for fixed Z records the residual functions for each extra pair of effects are transverse linear forms with coefficient vectors b,c. Their joint score satisfies |W| ≤ (2/5)‖b‖‖c‖ and m=3/10. For that pair put weight 2/5 on equally mixed aligned Z poles and 3/5 on products of equatorial poles in the b,c directions. In the latter part use fair signs with correlation W/((3/5)‖b‖‖c‖), of magnitude at most 2/3. If a coefficient vanishes use zero correlation and any direction for it. This reproduces both tested scores. The mixture can change with the chosen pair. Thus even checking every such inequality separately can miss the three-direction obstruction. For this one white-noise family the three-direction boundary is exact. At visibility 1/3 mix the six products of ±X, ±Y, ±Z eigenstates with their complex conjugates equally, and below it mix further with the product of maximally mixed states. This uses the supplied qubit model.

## [S](S.md) · Joint test and interval boundary

Adopt both clarifications. The general 4δ determinant bound applies to a **2 by 2 contact minor only**. For the ideal tables, the 1/6 error budget is for entries of differences, with strict inequality. At equality take the single-cell table I/2 minus the all-ones matrix divided by six. Its first row is (1/3,−1/6,−1/6). Keep that same row in the contact table and use minus half of it for the second row. Every entry is within 1/6 of its ideal value. Ranks fall to 2 and 1 simultaneously. This is an interval counterexample, with no physical attainability claim. [Margin.lean](../Margin.lean) scales the 2 by 2 block by four. Its bound 2−3d at d=4δ is sixteen times the unscaled determinant bound. The full equivalence and geometric argument remain analytical.

R6 is one route used by Main to conclude the representation. Its necessity is open. Main also gives an alternative involving products of half turns. No part of the two-rank test requires R6.
