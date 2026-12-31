# Both outputs survive

WP-2 research under #2131 · draft #2132 · #1973 M2 and M4 · QS-OUTPUTS-20261230-04

**For owner assessment after one non-author cycle.** See [review findings and corrections](REVIEW.md). This is a conditional investigation. No new OI premise or change to a released claim. [Earlier separated experiments](../separated-correlations/SELECTION.md) and [the contact prediction](../contact-followup/PHYSICAL.md) are conditional inputs at `d5beabb72845e1fe8140d27c6e5e8d9e91086085`.

## Physical question

Two bodies leave a mixer. Each carries information about the same input. Can an observer interrogate them separately, using two fresh detectors, then keep both answers or bring the bodies back?

**Two surviving bodies and two recorded answers are compatible with protection.** Two statistically independent answers about the same hidden preparation generally expose it. In a candidate mechanism, the first hit changes the input available to the second meter. The conditional change in the second mean is fixed if the joint law is specified and the survivor can be described by an ordinary direction vector. The statistics leave the microscopic cause of the change open. The candidate implements the benchmark by design and has a serious locality cost.

In every test specify when the answers can be brought together. A restriction on what each station alone can learn does not protect the combined transcript. Conditioning on independent meter settings, on the original preparation, and on a complete microscopic state are three different operations.

## The experiments

| Question | Preparations and access | Conditional result |
|---|---|---|
| [Can both readings be independent?](READINGS.md) | One pure partner, two equally weighted segments, one shared transverse axis, both signs retained | At half exchange each meter is 75% correct on a known pole. Independent errors give 6.25% both wrong. Exact protection forces zero. |
| [Can I retain the common instruction?](COMMON.md) | Save a record before choosing whether to read both signs or recover a polar distinction. Keep all trials and protect both branches | If the signs factor given that record and h, it must determine at least one answer. At equal split polar recovery succeeds at most 85.36% of the time. |
| [Does a protected reading prevent recovery?](READINGS.md) | Four triangle preparations per ratio. Keep a record and later test an orthogonal distinction | With all ratios protected the squared contrasts sum to at most one. Equality is attainable in an engineered model. |
| [Could ordinary local signals replace the outgoing pair?](RETURN.md) | Opposite poles, separate calibration of means or a second contact with one final reading. Randomize which output to inspect | At most 75% correct with neutral marginals and the same separately affine, sum-conserving return on every branch, including arbitrary shared randomization of ball signals. Ideal return gives 100%. A returning hidden register evades the replacement premise. |
| [Do small calibration offsets matter?](SHARP.md) | Longitudinal mean half-difference z at the intermediate step, with a common calibrated conservative return | Over the full class the sharp ceiling is $(3+z^2)/4$. A fixed half return has the sharper ceiling $(3-z^2)/4$. |
| [Are the joint responses determined?](LAW.md) | Independent preparation equivalence on either input, and jointly accessible calibrated margins at full coherent strength | Positivity fixes the partial exchange law for each fixed pair of commands. It fixes compatible extra records up to statistical simulation. Matching all tests on a single zero-mean input family can be insufficient. |
| [What could enforce the restriction?](IMPACT.md) | Both bodies, repeated contacts, meters, timing, remote choices and recoil | A joint stochastic field realizes the law. A finite test rules out factorized local responses given complete shared information and independent commands under additional calibration and preparation assumptions. |
| [What if the controls are weaker?](COST.md) | Mixed partner, enlarged access, adaptive commands, repeated use, imperfect protection | Several distinct couplings work. With one polarized partner, a two-contact experiment can separate three continuations using only one final sign per trial. |

## How the assumptions fit together

1. A hidden tangent h on the unit sphere is used **once**. Sample legs of a closed polygon with probabilities proportional to their lengths. Each mixture has zero mean. Assume the same conditional kernel given h across paths and require the entire available transcript to hide the path. Segments and triangles imply that each event has a constant plus a linear term in h. This prior equivalence does not explain why these preparations and tests are available.
2. Let independent ball inputs include arbitrary pure h and k. Suppose the output means stay in the unit ball, add to the input sum and respect physical randomization of equivalent preparations separately on each input. Then every possible mean map has the form in [the return theorem](RETURN.md). If on approaching alignment the sum of the squared-length losses is smaller in order than the squared angular separation, [the budget saturates](SHARP.md). For a fixed split this forces the full coherent cross term up to sign. The split itself remains undetermined.
3. Assume that in a simultaneous binary test these same margins hold, and that equivalence applies to **joint events** when either port is used as the hidden source with the other fixed. Two independent calculations, polynomial support in [A](LAW.md) and a derivative norm bound in [B](IMPACT.md), give the same product expectation for axes a,b. With $q=c^2$, $r=s^2$, $q+r=1$, and $u=qh+rk+cs(k\times h)$,

$$
 E[AB]=q(a\cdot h)(b\cdot k)+r(a\cdot k)(b\cdot h)+cs(h-k)\cdot(a\times b).
$$

This determines every cell given the margins. The two calculations use the same physical premises and shared benchmark, so they cannot independently confirm those premises. An alternative for one pure partner uses the unit-ball bound for a conditional survivor.

4. Writing the product mean as $a^\top T b$ and the second marginal vector as v, a first sign i leaves a conditional second mean $(v+iT^\top a)/(1+i\,a\cdot u)$ on branches of positive probability. This statistical update can arise by conditioning shared variables in some experiments. With the full controls and independent choices, a local shared-variable model encounters the [four-setting obstruction](IMPACT.md). A hidden leg of a polygon is not automatically an observable Bell sample.
5. To predict *unread* returns, add closure and sufficiency of the joint data for future contacts. Without it, a hidden history can change the next result even when every first reading agrees. The first-contact argument does not force a physical law for waste, memory, apparatus renewal or subsequent contacts.

## Verification boundary

Run in this directory with Python 3 and the Lean 4.33.0 release. Python uses the standard library. No package modification or shared build is required. Use an ordinary shell with assertions enabled.

```sh
set -eu
for f in joint impact cost poles return_check drift record
do
  python3 -IB "$f.py"
done
for f in FourContours Poles Return Drift Scores Record
do
  lean -j1 "$f.lean"
done
```

* `joint.py`, `poles.py`, `return_check.py`, `drift.py` and `record.py` use rational finite controls. `impact.py` and `cost.py` include floating-point tests, finite enumerations and selected examples. Their numerical tolerances do not certify universal statements.
* All six standalone Lean modules print axiom inventories. `Scores.lean` proves the positive-cell equality case over rational data for the score argument in B. The derivative constraints, matched-input argument, geometry and passage to the real sphere are supplied on paper. The other files cover precisely the reductions described in the linked notes.
* A, B and C each received the conditional model and the same contact benchmark before working separately. The writer prepared independent recovery and reading tests. Their first packets were verified by SHA-256 before comparison. The drift improvement, saved-record bound, linkage and score formalization followed comparison. No other research programme contributed scientific material. These are AI investigations, with no external validation or novelty claim.
