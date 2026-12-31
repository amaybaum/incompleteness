# #1838 | First recovery of the global sum in the wave-row span

**Minimal Lean plan, no execution.** [Owner scope](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7645106460) · [Accepted #1905, §2](https://github.com/amaybaum/incompleteness/blob/7cd32d980f4cd7ac41c345c52654e6e2551f7d31/verification/programmes/oi-qm/reconstruction/wave-returns-1838-20261212/RESULT.md#L1) · [Paper review](https://github.com/amaybaum/incompleteness/pull/1905#issuecomment-7644319412). Keep #1889 → #1897 → #1905 as the preservation order, with #1905 before or with any dependent Lean record. The sole aim is a reusable exact certificate for the timed observability step in the accepted model.

## Target

Use $h\ge3$, $N=2h$, $R=\mathbb Z/N$, $K=\mathbb F_3$, $V=R\to K$. The previous slice is zero. All initial currents in $V$ are admitted. Site zero retains the current at every cut from 0 to $T$ inclusive. Work with actual linear maps $V\to_K K$. Put $E_i(C)=C_i$, $S=\sum_{i\in R}E_i$ and use the existing closed form for each wave row,

$$
 H_t=\sum_{j=0}^{t} E_{[(t:\mathbb Z)-2(j:\mathbb Z)]_N}.
$$

Use integer subtraction before reduction. Sum over the index range, preserving multiplicity when endpoints coincide. No parity, coverage, endpoint, span or decoding assumption may enter the theorem.

1. `wave_sum_identity`. Prove the identity of linear maps $S=H_{h-1}+2^{-1}\cdot(H_h+H_{h-2})$ with the inverse in $K$.
2. `wave_sum_mem_span_iff`. For every $0\le T\le2h$, prove
$$
 S\in\operatorname{span}_K\{H_t:0\le t\le T\}\quad\Longleftrightarrow\quad h\le T .
$$
The proof may omit the redundant upper bound internally. Report the model only through its stated horizon. Include the earlier-cut separating current as a named lemma.

## Reuse and proof route

The pinned [ring update and coordinate theorem](https://github.com/amaybaum/incompleteness/blob/b95bd3fc815cd824cfe589cd5a2babd6e3e66442/verification/programmes/oi-qm/reconstruction/observer-foundations-1794-20261206/lean/ObsFoundRecord.lean#L3781-L3796) identify the site-zero reading. Use `ObsFound.leap_cheb` with previous slice zero [here](https://github.com/amaybaum/incompleteness/blob/b95bd3fc815cd824cfe589cd5a2babd6e3e66442/verification/programmes/oi-qm/reconstruction/observer-foundations-1794-20261206/lean/ObsFoundRecord.lean#L2433-L2437), [`cheb_add_inv`](https://github.com/amaybaum/incompleteness/blob/b95bd3fc815cd824cfe589cd5a2babd6e3e66442/verification/programmes/oi-qm/reconstruction/observer-foundations-1794-20261206/lean/ObsFoundRecord.lean#L2569-L2572) and [`ringShiftU_zpow`, `waveHom_one_eq`](https://github.com/amaybaum/incompleteness/blob/b95bd3fc815cd824cfe589cd5a2babd6e3e66442/verification/programmes/oi-qm/reconstruction/observer-foundations-1794-20261206/lean/ObsFoundRecord.lean#L2622-L2649). Evaluation on $C$ at zero gives the displayed row. Retain the antipode as an input coordinate. A retention row formed by deleting that coordinate cannot test the lower bound.

* Reuse Mathlib projection maps, finite sums, linear-map extensionality and the submodule span API. For $t<h$, evaluate on the unit spike at $h$. Every integer offset lies strictly between $-h$ and $h$ and misses that residue. Thus the entire earlier span lies in the kernel of this evaluation, whereas $S$ takes value one. [`ring_entry_far`](https://github.com/amaybaum/incompleteness/blob/b95bd3fc815cd824cfe589cd5a2babd6e3e66442/verification/programmes/oi-qm/reconstruction/observer-foundations-1794-20261206/lean/ObsFoundRecord.lean#L3137-L3145) already gives the corresponding dynamic spike statement. Avoid a second propagation proof.
* For the upper bound reindex the middle terms of $H_h$ as $H_{h-2}$. Both remaining endpoints contribute $E_h$. Interleave the offsets of $H_{h-1}$ with those of $H_{h-2}$ followed by the extra endpoint $-h$. The consecutive integers $h-1,\ldots,-h$ give each residue once. This proves $H_{h-1}+H_{h-2}+E_h=S$ for both parities. Combine in $K$ and use span closure. Check cut zero, $h-1$, $h$ and multiplicity by the uniform proof. No sample enumeration.

**Certification boundary.** The required kernel target starts at the explicit closed-form linear maps and proves both statements uniformly. The archived dynamical results are established separately. If the pinned `ObsFoundRecord` import is already available within budget, connect it by direct specialization after the two targets. Otherwise give the precise substitution above in the result and label this composition a paper bridge. Do not claim end-to-end kernel checking of the iterated update in that case. Do not assume the new identity or earlier annihilation, copy or rebuild a broad archive to connect them, or add a bridge axiom. See the [prior dependency preflight](https://github.com/amaybaum/incompleteness/blob/5060485a758368e45d4747b38d5da3c48b3f29ae/verification/programmes/oi-qm/reconstruction/ret-ring-lower-bound-1794-20261210/RUNNER-PREFLIGHT.md#L1).

## Resources and disposition

Propose 60 minutes including preflight, one isolated module of at most 400 lines, 10 minutes cumulative local checks including cache preparation, 12 GiB peak resident memory. Use Lean 4.33.0, Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`, existing isolated targeted cache procedure and base `b95bd3fc815cd824cfe589cd5a2babd6e3e66442`. Stop on missing pins, infeasible core dependencies, a substantive gap or a limit. Preserve precise partial status if either direction is missing. Archive exact source, command, kernel output and standard axiom reports. No `sorry`, added axioms, native shortcuts, new infrastructure, manuscript or premise changes.

This proves the time at which the **loaded sum** is recoverable. Distinguishing the preparation bit depends on the error law and other records. Keep the two-path aggregation control in the interpretation. The TV formula, channels, cooperation and physical sourcing are outside this formalization. No extension of the paper experiment. One independent plan review, separate owner freeze and execution approval, one independent result review if executed. Physical measurement sourcing remains NOT PASSED.
