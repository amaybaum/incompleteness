## #1838 | Wave recovery formalization complete for owner decision

**Goal link (§A.47).** [Draft #1907](https://github.com/amaybaum/incompleteness/pull/1907) at `a827aaf715347e043de8c6f04a20a10f4e9ae277` establishes when the retained ideal wave history first suffices to recover the loaded sum. [Frozen plan and writer](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7645498408) · [Preregistration](https://github.com/amaybaum/incompleteness/commit/215c02738848507d4e0cad89c95bef776ee7b0a1) · [Independent acceptance with exact reproduction](https://github.com/amaybaum/incompleteness/pull/1907#issuecomment-7645610632) · [Ordinary CI passed](https://github.com/amaybaum/incompleteness/actions/runs/48937561059).

For the explicit ternary rows on $N=2h\ge6$ sites,
$$
 S\in\operatorname{span}\{H_0,\ldots,H_T\}\iff h\le T,\qquad
 S=H_{h-1}+2^{-1}(H_h+H_{h-2}).
$$
The antipodal unit current separates every earlier cut. At contact both endpoints count, for either parity of $h$. [Lean source](https://github.com/amaybaum/incompleteness/blob/a827aaf715347e043de8c6f04a20a10f4e9ae277/verification/programmes/oi-qm/reconstruction/wave-span-1838-20261212/WaveSpan.lean#L1) · [six axiom reports](https://github.com/amaybaum/incompleteness/blob/a827aaf715347e043de8c6f04a20a10f4e9ae277/verification/programmes/oi-qm/reconstruction/wave-span-1838-20261212/LEAN-CHECK.txt#L1) · [reproduction](https://github.com/amaybaum/incompleteness/blob/a827aaf715347e043de8c6f04a20a10f4e9ae277/verification/programmes/oi-qm/reconstruction/wave-span-1838-20261212/BUILD.md#L1). One 186-line module. Cumulative local preparation and checks including the independent run took 16.935 seconds with peak 2,847,484 KiB. Only the standard three foundations occur.

**Boundary.** The compiled archived import was unavailable. The [reviewed paper bridge](https://github.com/amaybaum/incompleteness/blob/a827aaf715347e043de8c6f04a20a10f4e9ae277/verification/programmes/oi-qm/reconstruction/wave-span-1838-20261212/RESULT.md#L1) connects the iterated rule with zero previous slice to these explicit rows. No bridge axiom or broad build. The loaded sum includes the error sum. Recovering the original preparation, supplying a physical readout and selecting a law remain separate questions. #1905's aggregation control retains its paper status.

Keep #1897 then #1905 before or with dependent integration. Scientific acceptance of #1907 and later exact-head merge decisions remain with the owner. No further ring work. No board change. Physical measurement sourcing remains **NOT PASSED**. Stage 1 and Q2R remain stopped.
