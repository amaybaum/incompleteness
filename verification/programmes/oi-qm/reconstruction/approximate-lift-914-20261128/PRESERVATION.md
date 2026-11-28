# Preservation of the approximate LIFT obstruction

**Accountable issue.** [#914, row 12][issue]. **Guiding draft.** [#1636][pr]. **Basis.** AGENTS.md §A.46 item 8.

**Goal link (§A.47).** Preserve the proved relation between wave-equation error and the tested robust readout for approximate LIFT. This specifies which approximation route is excluded at the declared accuracy and margin. [Scoped completion][closeout]

## Exact result and scope

The record uses the infinite binary cubic model at $(q,\alpha,d)=(2,1,3)$ with full product Haar, the raw current bit $u_0$, and the real coefficient $\beta=1/3$. The scalar $f$ is deterministic and measurable, with $|f|\le 1$ almost surely. Spatial equivariance and the previous-slice shift are exact. The one-tick defect $\delta(f)$ is the RMS of the current real wave residual under the native law.

The decoder uses a fixed zero threshold, gives bit zero on positive inputs and bit one on negative inputs, and scores a tie as failure. Robust success requires the correct bit under every additive perturbation of magnitude strictly less than $1/2$. With $b=(-1)^{u_0}$ this is $bf\ge 1/2$. The proof bounds its success probability $p(f)$ by

$$
p(f)\le \min\left\{1,\frac23\left(1+\frac{8\sqrt3}{\pi}\sqrt{\delta(f)}\right)\right\}.
$$

In particular, $p(f)\ge 3/4$ requires $\delta(f)\ge\pi^2/12288$. The proof uses the spectral measure of the bit's free Walsh orbit and the signed-margin inequality. Its constant and rescaled-bit controls distinguish robust accuracy from arbitrarily small sign encodings. The earlier exact LIFT proof excludes every exact lift under its contract. This result gives a new positive error floor for the stated approximate contract. Other decoders, laws and interfaces remain open, including the operational configuration-carrier map in L3. [Paper proof][proof] · [Preserved exact LIFT][exact]

## Reviewed files and evidence level

| File | Reviewed commit | SHA-256 |
| --- | --- | --- |
| [PLAN.md][plan] | `989d0158d311a16b3a59b13b53d1edda95b95368` | `c0c1dc0c07bbe486915419fe990d01cebe52a27f7c82e39c44bf4f99a306575b` |
| [REPORT.md][proof] | `96cbc12a9151a8a7d097a5e2eee2caefc5340d0c` | `640daa35bb14b248629b118e46336065679bbec958a22796ce5fb996eeffa09c` |

The independent plan ACCEPT preceded the report commit. The independent report ACCEPT checked the defect identity, the orbit projection, the density and endpoint estimate, the exact threshold convention, and the three controls. Ordinary CI at the proof head passed with 26 successes and one skip, including SC-42 and the release gate. The prospective landing has its own custody review and exact-head CI. [Plan review][plan-review] · [Report review][proof-review] · [Proof-head CI][ci]

The preservation basis is a paper proof with independent model review. An independent non-model proof check or a reviewed formal verification of the exact theorem and imported orbit result would supply independent mathematical verification for established-claim use. The broader L3 obligation in #914 would require a source-qualified configuration-level image and physically available operations. The recorded result concerns the scalar decoder above. [L3][l3]

## Dependency trace under §A.42 item 8

| Reference | Claim it supports or documents | Disposition through landing |
| --- | --- | --- |
| Exact LIFT plan, report and preservation record at `feca0cd4368d8845ea9570f77844df19098b81d8` | Native model, Haar law, exact real operator, free label orbit, constant kernel and bit-sign control | Support on `main`. The preserved exact report proves the orbit and kernel facts imported here. Its paper and model-review evidence level carries forward. |
| SM §4.1 at `feca0cd4` | Real target coefficient and exact lift context | Support on `main`. The target coefficient stays fixed in this test. |
| The L3 source audit at `feca0cd4` | Separate operational embedding and layer-flow obligation | Support on `main` for the scope comparison. |
| [Exact approximate LIFT plan][plan] | Fixed model, test contract and prior choice of the threshold, margin and target accuracy | Support carried by the proposed normal merge. The plan commit is an ancestor of the report and candidate. |
| [Exact approximate LIFT report][proof] | Analytic argument, inequality and controls | Complete proof text carried by the proposed normal merge. |
| [#914][issue] and the [original authorization][owner] | Responsible Issue and authority for the bounded paper test | Provenance of planning and authority. |
| [Plan review][plan-review] and [report review][proof-review] | Independent ACCEPT at the exact plan and report commits | Provenance of review. The proof text and its imported argument are retained in Git. |
| [Proof-head CI][ci] and the [Issue closeout][closeout] | Repository checks and completed test status | Provenance of checks and coordination. |
| [Preservation-preparation decision][prep] | Owner scope for adding this record | Provenance of preparation authority. |

## Landing conditions

The proposed change is confined to this custody file and the two byte-identical reviewed files. A normal merge preserves their ancestry. The separate owner merge decision, focused exact-head preservation review, green exact-head CI and current A1 gate check are required at landing. The added research files lie outside the active retirement corpus and protected path classes under the currently recorded DP-1 rules. O-4 controls any remaining landing after H designation. [DP-1][dp1] · [O-4][o4]

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[pr]: https://github.com/amaybaum/incompleteness/pull/1636
[closeout]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7241345067
[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7240989470
[plan]: https://github.com/amaybaum/incompleteness/blob/989d0158d311a16b3a59b13b53d1edda95b95368/verification/programmes/oi-qm/reconstruction/approximate-lift-914-20261128/PLAN.md#L1-L62
[proof]: https://github.com/amaybaum/incompleteness/blob/96cbc12a9151a8a7d097a5e2eee2caefc5340d0c/verification/programmes/oi-qm/reconstruction/approximate-lift-914-20261128/REPORT.md#L1-L118
[plan-review]: https://github.com/amaybaum/incompleteness/pull/1636#issuecomment-7241081688
[proof-review]: https://github.com/amaybaum/incompleteness/pull/1636#issuecomment-7241221922
[ci]: https://github.com/amaybaum/incompleteness/actions/runs/46157763552
[exact]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/programmes/oi-qm/reconstruction/lift-914-20261128/REPORT.md#L7-L82
[l3]: https://github.com/amaybaum/incompleteness/blob/feca0cd4368d8845ea9570f77844df19098b81d8/verification/audits/foundations/lift-source-audit.md#L293-L324
[prep]: https://github.com/amaybaum/incompleteness/pull/1636#issuecomment-7242667944
[dp1]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-7214186738
[o4]: https://github.com/amaybaum/incompleteness/pull/1477#issuecomment-7239387841
