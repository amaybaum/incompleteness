# #1838 | The loaded sum first enters the retained row span at cut N/2

**Lean result on the explicit wave rows.** For $N=2h\ge6$ sites, let $K=\mathbb F_3$, $V=(\mathbb Z/N\to K)$, and let $E_i:V\to K$ evaluate the loaded current at site $i$. In the linear dual of $V$ set

$$
 S=\sum_{i\in\mathbb Z/N}E_i,\qquad
 H_t=\sum_{j=0}^{t}E_{[t-2j]_N}.
$$

The offset is computed in the integers before reduction. All initial currents are in the domain, including the antipode. With cut zero retained, the checked conclusions are

$$
 S=H_{h-1}+2^{-1}(H_h+H_{h-2}),\qquad
 S\in\operatorname{span}_K\{H_t:0\le t\le T\}\quad\Longleftrightarrow\quad h\le T .
$$

Here $2^{-1}$ is in $K$. The code establishes the span statement for natural $T$ with no upper bound. The [accepted paper](https://github.com/amaybaum/incompleteness/blob/7cd32d980f4cd7ac41c345c52654e6e2551f7d31/verification/programmes/oi-qm/reconstruction/wave-returns-1838-20261212/RESULT.md#L1) uses $0\le T\le N$. The kernel starts at the displayed rows. The precise connection to the iterated update is given below on paper.

[Owner decision and §A.47 goal](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7645498408) · [Preregistration](https://github.com/amaybaum/incompleteness/commit/215c02738848507d4e0cad89c95bef776ee7b0a1) · [Source](WaveSpan.lean) · [Reproduction](BUILD.md) · [Axiom reports](LEAN-CHECK.txt)

## Proof checked in this module

All names are in `WaveSpan`. The hypothesis `NeZero (2*h)` provides a finite residue type. It is automatic at $h\ge3$.

* `separating_current` and `earlier_nonmembership` use the unit spike at $h$. For $0\le j\le t<h$, adding $h$ places the integer offset strictly between zero and $2h$, excluding the antipodal residue. Evaluation on the spike kills the whole earlier span while giving one on $S$.
* `doubled_endpoint` reindexes the middle of the cut-$h$ row as $H_{h-2}$. The two endpoints are $h$ and $-h$ at the same site. Each contributes a separate evaluation.
* `preceding_rows` interleaves $H_{h-1}$ with $H_{h-2}$ and one extra antipodal evaluation. The descending run from $h-1$ to $-h$ is a full set of residues. A bijection proves this for either parity of $h$.
* `wave_sum_identity` combines those identities. `wave_sum_mem_span_iff` uses earlier separation in one direction and the three retained witnesses in the other. Neither the decoding relation nor the disappearance of any early coefficient is an input.

## Paper bridge to the archived dynamics

The pinned project lacks a compiled `ObsFoundRecord` and its Mathlib umbrella. Direct specialization was deferred as planned. The following composition of archived results is explicit so its status can be distinguished from the new standalone kernel check.

1. Take $L=2h$, $q=3$. In the archived one-coordinate presentation put $x(i)=(0,C(i(0)))$ for $i:\mathrm{Fin}\ 1\to\mathbb Z/L$. At $i=0$, [`ObsFound.iterate_leap_wave_one`](https://github.com/amaybaum/incompleteness/blob/b95bd3fc815cd824cfe589cd5a2babd6e3e66442/verification/programmes/oi-qm/reconstruction/observer-foundations-1794-20261206/lean/ObsFoundRecord.lean#L3781-L3796) identifies the iteration with `ringStep` at zero from the pair $(0,C)$.
2. Apply [`leap_cheb`](https://github.com/amaybaum/incompleteness/blob/b95bd3fc815cd824cfe589cd5a2babd6e3e66442/verification/programmes/oi-qm/reconstruction/observer-foundations-1794-20261206/lean/ObsFoundRecord.lean#L2433-L2437) to $F=$ `waveHom 1 L 3 1`. Take the second component. The previous-slice contribution is zero, leaving the degree-$t$ Chebyshev operator on $i\mapsto C(i(0))$.
3. Use [`waveHom_one_eq` and `ringShiftU_zpow`](https://github.com/amaybaum/incompleteness/blob/b95bd3fc815cd824cfe589cd5a2babd6e3e66442/verification/programmes/oi-qm/reconstruction/observer-foundations-1794-20261206/lean/ObsFoundRecord.lean#L2622-L2649). For $s=$ `ringShiftU L 3`, the coupling is $s+s^{-1}$. [`cheb_add_inv`](https://github.com/amaybaum/incompleteness/blob/b95bd3fc815cd824cfe589cd5a2babd6e3e66442/verification/programmes/oi-qm/reconstruction/observer-foundations-1794-20261206/lean/ObsFoundRecord.lean#L2569-L2571) gives $\sum_{j=0}^t s^{t-2j}$. Evaluate each translate at zero to get $\sum_{j=0}^t C([t-2j]_L)=H_t(C)$, counting repeated sites. The new proof assumes no bridge axiom.

## Scientific scope

**Recoverable quantity.** The threshold concerns the sum of the loaded currents. In #1905 that sum is the input plus the sum of the errors. The input may remain masked even when the loaded sum is known. The accepted aggregation control shows why access to the relevant aggregate can suffice without returning every microscopic error separately.

**Outside this certificate.** The probability law, total variation formula, actual return schedules, cooperating observers, physical preparation, readiness and availability of the record interface keep their prior status. No stronger assertion of universality, quantum selection or native access follows. Preserve #1897 then #1905 before or with integration. Physical measurement sourcing remains **NOT PASSED**. Stage 1 and Q2R remain stopped.
