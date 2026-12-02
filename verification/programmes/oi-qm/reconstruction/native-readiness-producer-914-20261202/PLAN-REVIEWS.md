# Independent plan acceptance

One independent non-author reviewer reviews the exact plan file before any execution. Execution then needs a separate owner approval. [Owner decision, #914 comment 7359862656](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7359862656)

| Plan | Exact SHA-256 | Independent reviewer | Verdict |
| --- | --- | --- | --- |
| [Native readiness by exact self-imaging in the linear update](PLAN.md) | `b1623a65b50562e8c98bd80bbd859a092df52c7206468b75b78e92d3ba1491c6` | agent session uninvolved in authoring | accept |

| Version | Commit | PLAN.md SHA-256 | Verdict |
| --- | --- | --- | --- |
| r1 | `7406412523c10114724c8a798cfafdd8598809f1` | `7b1bfc23bab35d775b0a222d078df0eadf1366e63a8ef2270831de7d39430b14` | revise |
| r2 | `6b404ed309fb476199ff9f03e26797e069cf3f95` | `3118037b221e1ae3a275e5d39ff0fc01913c91029fbddbf4b2f2c081a5833f6f` | accept, with one advisory |
| r3 | `7110fc8d3ebd6bd66d5c7c7db59b82ccdf27af8f` | `b1623a65b50562e8c98bd80bbd859a092df52c7206468b75b78e92d3ba1491c6` | accept |

Cited lines were checked at `0907679d79ab0dea95e8c17fb87e4632b206ce94`. The identity (D1) was verified on paper (Cayley–Hamilton with det M = 1; tr(A²) = tr(A)² in characteristic 2; Frobenius) and numerically in exact GF(2) arithmetic (16 basis seeds and a random state, k = 1, 2, 3). The review found no duplication of #1461, RECFORM-1/2, P8, #1733 or #1734. Linearity is carried as an explicit local hypothesis; the seed and the quiet region are unsourced; negatives are scoped to the construction; no premise is adopted. Findings resolved in revision:

- the torus control's known answer is M^{2^k}z = M^{−2^k}z elementwise (verified for k = 1, 2), with wrap detection as a separate control;
- a positive control, the first-order parity rule, has a derived answer, verified for k = 1, 2, 3: the full 8-dimensional space at G-site and G-full, and a minimal G-cone window of exactly 2^k − 2;
- record persistence is a G-cone window, and two consequences of G and determinism are stated and not scored;
- the G-cone window is capped at τ_max = 2^k, stopping at the first failure;
- the quiet region consumed per copy is counted in the resource ledger, with the bound radius 2^{k+1} + 2τ_max + 2 about B; the Goal link bounds the best outcome to relocation in an instance whose characteristic-2 mechanism has no independent physical motivation, and states that using a copy in a measurement interaction needs a hypothesis beyond linearity;
- record persistence uses the window τ_P = 2^k − 2 that an ideal replicator meets, benchmarked by the positive control, and is scored for k ≥ 2.

Open owner questions:

- whether circulating and periodic structures in rule Q stay with #1461 (reviewer's recommendation: keep them there; revisit only after #1461 round 5 is independently reviewed);
- whether a positive or partial result at q = 2 is followed by other q (reviewer's recommendation: stop at q = 2; an odd prime would need a separate plan, and q = 2¹⁶ cannot use this mechanism).

Physical measurement sourcing is **NOT PASSED**.
