# Five conditional results on spectra, preparation and repeated evidence

These standalone proofs support the reconstruction questions in #1973. The [preservation decision](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-7909488086) identifies the scope and authority. The source files give the complete mathematical statements. Here a mean action is an independently supplied quantity and the common coefficient has units of action squared.

## What is proved

| Source | Theorems | Definitions | Interpretation and limits |
|---|---:|---:|---|
| [L6](lean/L6.lean) | 12 | 3 | For positive actions and a common nonnegative coefficient a, the sum operation (xy+a)/(x+y) is positive and associative. Successive contacts give the integer harmonics, including the zero-coefficient case. The contact equations and their physical availability are separate assumptions. |
| [L7](lean/L7.lean) | 17 | 7 | Compares the inferred coefficients from two doublings and a mixed contact. The third-frequency prediction uses the first doubling and the same coefficient on the mixed contact. The ordered, nondegenerate readings admit a sharp common-offset fit test with unrestricted offset and coefficient. Positivity and physical calibration need separate checks. |
| [L8](lean/L8.lean) | 20 | 7 | Given a nonnegative b, positive values and the sum law with coefficient b² at every pair of positive frequencies, the indicated Archimedean and analytic hypotheses give the reciprocal, constant or exponential-ratio family. The file states the exponential and logarithmic properties it uses. The extension and uniqueness statements require compatible data. A finite set of measurements cannot establish the full sum law. |
| [L9](lean/L9.lean) | 15 | 8 | For the two transfer equations on one stock, covariance positivity restricts the two readings. The converse is matrix completion for the specified variances. It does not ensure a probability law with nonnegative actions and prescribed marginals. Joint delivery, phase assumptions and contact dynamics are inputs. |
| [L10](lean/L10.lean) | 28 | 10 | Finite records with conditional error bounds on both hypotheses at each prefix have an affinity bound. One common channel and the specified product return or joint approximation then constrain reuse. The probability interpretation requires normalized masses and appropriate nonnegative square roots. The logarithmic ceiling needs a genuine increasing logarithm with positive affinities and a discount strictly between zero and one. Weak monotonicity alone allows a zero logarithm and gives no informative logarithmic limit. |

The 92 theorem declarations and 35 definitions include intermediate lemmas. The scopes above leave the physical source and magnitude of any positive universal scale, measurement construction, composition and independent replenishment open. These proofs do not change a premise, a manuscript claim or the evidence status of an experiment.

## Reproduction

Each module imports only Std. Use the [pinned distribution](../../../../lean-mathlib/lean-toolchain), Lean 4.33.0, with its bundled library. From a clean directory containing only the five Lean sources, place the pinned binary directory first on PATH and run

```sh
set -eu
unset LEAN_PATH
for file in L6.lean L7.lean L8.lean L9.lean L10.lean
do
  lean -j1 "$file"
done
```

Check the exit status, diagnostics, printed types and axiom reports. The declarations were checked locally and replayed independently by a non-author on these exact sources. The reported logical dependencies are subsets of `propext`, `Classical.choice` and `Quot.sound`. The kernel and the imported distribution are part of the trust boundary. No external data, repository build, private evidence or additional proof file is needed for replay. Ordinary repository CI is separate from this standalone replay.
