# COMP-1 general non-simplex composition under #868

**Goal link (§A.47).** Decide whether the fixed COMP-1 coordinate model permits distinct composite bodies whenever both local bodies are non-simplex. This is the remaining T3 direction of #1795. It tests how much the local convex geometry determines the joint state space, a conditional mathematical step in the #914 quantum reconstruction programme. [Reviewed #1795 result](https://github.com/amaybaum/incompleteness/pull/1795) · [Accountable issue #868](https://github.com/amaybaum/incompleteness/issues/868)

**Target.** Let $K_A\subseteq\mathbb R^{d_A}$ and $K_B\subseteq\mathbb R^{d_B}$ be nonempty compact convex bodies. Assume that neither satisfies #1795's `IsSimplexBody`, the convex hull of a finite affinely independent family. Establish the strict inclusion

$$
D.\mathrm{minBody}(K_A,K_B)\subsetneq D.\mathrm{maxBody}(K_A,K_B),
\qquad D=\mathrm{Model.modelData}(d_A,d_B).
$$

Retain the coordinate COMP-1 hypotheses and allow both bodies to have proper affine spans. Reuse `CompositeInterface.lean` for the product data, normalization and the existing inclusion. The source snapshot is `9251a2289483bf7e9323359f062df96343fa0756`. [Coordinate model](https://github.com/amaybaum/incompleteness/blob/9251a2289483bf7e9323359f062df96343fa0756/verification/lean-mathlib/OIBridge/CompositeInterface.lean#L575) · [T3 scope and prior results](https://github.com/amaybaum/incompleteness/blob/9251a2289483bf7e9323359f062df96343fa0756/verification/programmes/oi-qm/reconstruction/compose-868-20261206/RESULT.md#L29)

## Proposed bridge

Use Aubrun, Lami, Palazuelos and Plávala, *Entangleability of cones*, Geom. Funct. Anal. 31 (2021), 181–205. Its finite-dimensional proper-cone theorem identifies equality of the minimal and maximal tensor cones exactly when at least one factor is simplicial. Use its strictness direction as a published mathematical dependency. The starting theorem statement and bibliographic pin are in #1795's archived plan. At execution, record the theorem's precise cone conventions and their match to the steps below. [Published theorem](https://arxiv.org/abs/1911.09663) · [Archived source assessment](https://github.com/amaybaum/incompleteness/blob/9251a2289483bf7e9323359f062df96343fa0756/verification/programmes/oi-qm/reconstruction/compose-868-20261206/PLAN.md#L59)

1. **Build the cones in the correct spaces.** Use `Model.hom` to write $h(x)=(1,x)$. For each $K$, work in $V_K=\operatorname{span}h(K)$ and set $C_K=\{t h(x):t\ge0,\ x\in K\}$. Check closedness, convexity, pointedness and generation in $V_K$. Use $u_K(v)=v_0$ as the unit with base $u_K=1$. Match simpliciality of $C_K$ to `IsSimplexBody` by normalizing the independent generators and relating linear independence of the normalized lifts to affine independence.
2. **Normalize the external witness.** Take $w\in C_A\otimes_{\max} C_B$ outside $C_A\otimes_{\min} C_B$. Show that $m=(u_A\otimes u_B)(w)>0$ before dividing. Test the order-unit argument that uses compactness to dominate each signed functional by a multiple of $u_A$ or $u_B$ on its cone. At zero mass the product-positivity constraints should force all product pairings to vanish, hence $w=0$. Use $w/m$ and preserve exclusion from the minimal cone under positive scaling.
3. **Transfer to COMP-1.** Use the injection $J:V_A\otimes V_B\to\mathrm{Model.Carrier}(d_A,d_B)$ induced by the two span inclusions and the outer-product coordinates. Match $J(h(x)\otimes h(y))$ with `Model.pState` and the evaluation of embedded tensors with `Model.coeff` and `Model.pEffLin`. Restricted coefficients of every `IsEffectOn` effect are dual-positive on the corresponding cone. Check that $J(w/m)$ has unit pairing one and nonnegative product-effect pairings, so it belongs to the defined `maxBody`. Identify the embedded unit slice of the minimal cone with `minBody` via normalized positive sums of products. Account for compactness of the convex hull of product states if the source convention takes a closure. Injectivity then transfers nonmembership. These two membership tests suffice for strict inclusion.

## Lean target and controls

Start with the coordinate membership implication for an embedded tensor $z$. Given unit pairing one and positivity for every product of dual-positive functionals on the spans, prove $J(z)\in D.\mathrm{maxBody}(K_A,K_B)$. Reuse `Model.modelData_prodEff`, `Model.sum_coeff_hom` and the coefficient pairing. Pursue the injection, normalization and minimal-slice implications in Lean if the existing finite-dimensional and tensor-product library suffices. Any kernel statement using witness existence must take it as an explicit hypothesis and report the published result separately. If the Lean translation exceeds the budget, give the bridge on paper and identify the exact lemmas checked in the kernel. Use the published theorem by citation throughout.

Use #1795's established simplex equality in both factor positions and its Euclidean-ball separation as controls. Check that the proof's types also admit a two-dimensional disk in a proper affine plane of the ambient chart. These controls check the direction of the inclusions and the span restriction using existing evidence.

## Completion and scope

The proposed execution has one writer, up to two hours of research and 15 minutes of local Lean CPU, and one independent result review. Stop with a precise partial or open result if a source convention, unit normalization, tensor embedding, minimal-slice identification or hypothesis match remains unresolved at that limit. Before any execution, one independent reviewer assesses this plan's exact text. A separate owner decision governs execution and a later decision governs integration.

Report whether strictness is established for the full target, for a stated narrower class, or remains open. Identify each external theorem, paper argument and kernel-checked declaration at its actual evidence level. Strictness allows a mathematically nonseparable state in the maximal body. Physical preparation of any such state and selection of a specifically quantum composite each require further physical evidence. Physical measurement sourcing remains **NOT PASSED**.
