# Independent plan acceptance

One independent non-author review of the exact plan is required before the owner is asked to approve
execution. Physical measurement sourcing is **NOT PASSED**.

| Plan | Exact SHA-256 | Independent reviewer | Verdict |
| --- | --- | --- | --- |
| [Repeated reversible capture without a supplied detector law](PLAN.md) | `35ff7688f95c5ff96e1e53c28b752e4a52f072406c09191f206e86597fe5cbe1` | agent session uninvolved in authoring | accept |

| Version | Commit | PLAN.md SHA-256 | Verdict |
| --- | --- | --- | --- |
| r1 | `b9de7329f9ad436e5e9306c53637c940aa76103a` | `fac955d3d5cb45a9c71161cdd2a9a0d357d69ae79a2d48920de83ea4b677f183` | revise |
| r2 | `87e2f6adad08e769e2b2baca854d80a4992746e0` | `3f3c4b60373c27854d7be3565f3471f1e48841b657cde4f10c95756805ac2906` | revise |
| r3 | `8dab3bb0e0aa56097cea9ce6ea3372c6ece61734` | `35ff7688f95c5ff96e1e53c28b752e4a52f072406c09191f206e86597fe5cbe1` | accept |

Findings resolved in revision:

- under H-BACK the slot map on the hidden state is not injective; the permutation and fine-grained controls act on the global map on (h, archive, stock), which is injective and reversible into a space that grows with the archive, and H-RENEW's stock is carried as a supplied low-entropy state;
- selection is defined separately for Arm A (the baseline, decided by the x0+x1 mod 32 invariant) and Arm B (one limit-cycle law reached from every h, consistent with Main l.459);
- H-DOSE supplies the preparation dependence and the exponent: criterion (c) and label 5 are named dose-proportional, the result header states it, and the arming-identity check C-ARM runs first, decisive for Arm A and reporting for Arm B;
- the successive record law is tested to depth 3, with the predictability depth reported and the complete law stated to fail beyond it on finite carriers;
- the continuum check follows the same first-match rule, with the Sturmian (n+1) and general two-interval (at most 2n) factor bounds separated;
- reported checks are separated from discriminating criteria, every control has a fail condition and a checkpoint, the exhaustive enumeration (at most 2×8×2048 states) is mandatory, #1662 was checked, and BSM-1 on `main` is cited as support with BSM-2 kept as provenance.

Open owner question: whether the first execution includes Arm B, with H-BACK as a named conditional ingredient (reviewer's recommendation: include it; Arm B is the arm whose frequencies are not fixed by the arming identity). The three-trial test depth is settled in the plan.
