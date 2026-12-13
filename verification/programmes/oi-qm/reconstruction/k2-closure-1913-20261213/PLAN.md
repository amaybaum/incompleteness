# #1913 · Can a disturbance move on a blank lattice at K2’s peak size?

[Owner direction](https://github.com/amaybaum/incompleteness/issues/1913#issuecomment-7666237176) · Planning only. Independent review and separate owner approval precede execution.

**Goal link (§A.47).** To track the same kind of structure across velocities, seek a feature that survives contact and free motion. Can an interaction shift the region that confines a disturbance using at most as many sites as K2? The same test bears on whether K2 can form independently and leave a small recoil free to escape.

## Why this question remains

The [in-phase diagonal pair](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/substratum/structures-1597-1461-20261205/S3-RESULT.md#L52-L60) interacts and cycles forever. Its input is already a phase of K2. The [two feeds](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/substratum/localized-standard-launch-1597-20261205/RESULT.md#L26-L35) write on a blank square, but nearby residue interrupts both cycles before launch. At the tested phase [nine of eleven perturbation classes on the same sublattice](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/substratum/structures-1597-1461-20261205/S1S2-RESULT.md#L245-L273) breach the ternary range. The surviving six-site domino shares K2’s period. Neither a breach nor a matching period decides transport.

K2 uses at most **four spatial sites across two successive slices**, attaining four when both diagonals are occupied. This gives a benchmark fixed before choosing any speed. Let shape, spacing, values, activity and period vary. A physical counterpart or its recoil could need more sites.

[UNIV-1](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L300-L309) tested small seeds and line windows. [DL1 §2.2](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/oi-qm/reconstruction/deliver-1-20261119/RESULT.md#L198-L214) proves closure invariance for the binary rule. [MQ1–2](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/oi-qm/reconstruction/meas-q-20261120/RESULT.md#L213-L240) give confinement on rounded Q with ternary boundary values. Test the full Q alphabet, including the very values that can activate a blank neighbour alone.

## One finite test

On the infinite cubic lattice use [rounded Q](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L113-L125) with $q=2^{16}$, blank $c=2^{15}$ and unsigned representatives
$$
x_{t+1}(i)=\left[\left\lfloor(1+\sum_{j\sim i}x_t(j))/3\right\rfloor-x_{t-1}(i)\right]\bmod q.
$$
Let $A_t$ contain the sites differing from blank in either slot of $(x_{t-1},x_t)$. Obtain $C_t$ by repeatedly adjoining sites with at least two face neighbours already present, starting from $A_t$. Compare actual lattice regions before removing location.

**Must $C_0=C_1$ whenever $|A_t|\le4$ at all six cuts $t=-2,\ldots,3$?** Six cuts match the number of K2 phases. Require the full update everywhere on slices $-3$ through $3$, including the exterior. The cap covers the whole disturbance, including any interacting components. No prepared wire, forcing, later edits or return assumption.

1. Use [parity independence](https://github.com/amaybaum/incompleteness/blob/9ddef982f69d4948112b7cea9fa6d83770679e1c/verification/programmes/oi-qm/reconstruction/univ-2-20261120/RESULT.md#L167-L173). Justify the cap in each component and recombine by taking the closure of the union. Apply MQ1 in both time directions to show that a mismatch requires a site with $|x_0-c|\ge2$.
2. In that component translate this site to the origin. Split by the number $n=1,2,3,4$ of occupied sites on slice zero. Count its six neighbours that receive no other input from occupied sites. Compare the maximum of two shared neighbours per companion with the $4-n$ places on each adjacent slice. Prove any restriction to distance two from the origin, including why no distant companion was discarded.
3. Resolve the surviving geometries by the exact sums through slices $\pm3$, with the radius-one exterior accounted for. Use inequalities over representatives, including modular endpoints. Justify all symmetries. No assumed sign symmetry at wrap. A negative answer needs the seven full slices and the differing closures. A positive answer needs every case.

**Controls.** Reuse the six K2 phases and the first departure from two isolated singletons. Compare with opposite unit signs on that same diagonal and the other slice blank. Require the latter pair to evolve independently with the same closure as K2. For a shorter window take deviation $+2$ at the origin alone on slice zero and $+1$ only at $\pm e_1,e_2$ on slice $-1$. Require a change of closure with both central cuts within budget. Check the surrounding cuts separately. Stop without a verdict if a control fails.

## Interpretation and limits

If equality holds, slide the window along a nonblank autonomous future obeying the cap. Use the finite bounding box of a closure to test escape and any full ordered-pair repeat with nonzero translation. Account for the first cuts before a full window is available. A finite counterexample alone refutes the proposed invariant and leaves sustained motion open.

For formation allow arbitrary earlier interactions from finite stock with both target slices blank. From release onward require the **entire pair** to consist of the isolated K2 cycle on that square and a separately evolving residue, possibly empty. Keep the residue at lattice distance at least three from the square forever. Apply the four-site cap to the whole residue alone. If confinement follows, use a common return of both parts and uniqueness of the full inverse to decide whether the blank past is possible. Temporary separation, continuing drive and larger or distributed debris remain open.

Closure concerns the whole field under the stated cap. Even a conserved shape after translation would need evidence of attribution to the same object through contact. Prepared persistence gives no independent source, dynamical selection or embedded read. Record those gaps separately under §A.47.

One paper note within 90 minutes including 30 for one independent non-author review. Stop at duplication, a needed premise, incomplete coverage at the ceiling or a failed control. No retuning, simulation, rule search, manuscript change or formalization. The short geometry argument tests whether a later Lean lemma on sparse support is worthwhile. [The W2 width question](https://github.com/amaybaum/incompleteness/blob/b0ca936077ca7ebbed6c347669c3e1596dae2598/verification/programmes/oi-qm/reconstruction/particle-internal-motion-1913-20261213/RESULT.md#L92-L97) stays closed. No new physical premise, mass or energy identification. Claude retains ENERGY-INV. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Node 3, Stage 1 and Q2R remain stopped.
