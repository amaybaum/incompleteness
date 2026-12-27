# #1913 · Independent review of the Lean plan

**Plan SHA-256** `aa68b0cd3c2509847dd2705307df17569cf9e26487c8177d42b76d4924da7480`

**Goal link (§A.47).** For #1913, which hypotheses rule out internal motion in a confined profile, and which apply beyond W2?

**Verdict.** Ready for separate owner execution approval. No material objection.

- The step equation closes the orbit under evolution. The finite code and injectivity on that orbit suffice for `CombRealization.exists_return`. Propagating the return gives periodicity from cut zero.
- The cited Mathlib lemmas fit. A nonempty set of varying integer sites bounded above has a greatest member. Its constant right neighbour fixes the direction of monotonicity for all time. A positive period then forces equality at consecutive cuts by antisymmetry.
- In W2 the phase and zero exterior make the code faithful. Carried neighbours determine the inverse update. The ternary bounds give the required signs. This covers #1919 §2, condition 1 → 2 for digits only. The wire reduction stays on paper.

The limits are plausible for one module and one replay. The preflight, proof, review and budget stops cover the main risks. This review used source reading only. No Lean check ran.

Signed by the independent non-author reviewer · 2026-12-13 UTC
