# B: where does C* come from?
**Short answer.** None of the proposed sources gives it: a quaternionic pair meets all of them at once. C* can't simply be dropped either. It can be replaced by a weaker, better motivated condition together with C2p, at the price of a strong symmetry premise.
Weaker conditions. **C\*half**: a number that turning cell 1 changes and turning cell 2 doesn't is already visible in cell 1. **Scr**: a completely random turn of one cell cuts every link, leaving (other cell) x (centre). Local tomography => Scr => C*half; C* => C*half. Neither reverse holds (W3; real pair).

## Results
| No. | Statement | Label, standing |
|---|---|---|
| B1 **UNEXPECTED** | **Quaternionic pair (W2), d=3.** 4x4 quaternionic density matrices, laws Sp(4), qubit cells, 12 further numbers. Satisfies H1, H3, C1p, C2p, all pure states connected, at most 4 distinguishable alternatives, pure states leave nothing more to know, no number conserved by all laws. C* fails, T18's conclusion fails. Joint local readings always show an allowed two-qubit state; only the laws betray the difference | Counterexample; paper, exact counts, Lean for a concrete law |
| B2 **UNEXPECTED** | **Without C\*, balls of every dimension d>=2 have a pair with connected reversible laws and Bell value 2 sqrt2** (Clifford cells, W1). So H1+H3+Bell violation doesn't single out d=2,3 | Counterexample; paper for all d, exact check for d=5 |
| B3 | **C\* can't be weakened to C\*half or Scr in T18**: d=5, laws SO(16), 36 visible + 100 further numbers of type (skew,skew), Bell value 2 sqrt2 (W3) | Counterexample; exact |
| B4 | C1p+C2p: a pure product has no hidden alternative. Excludes uncorrelated hidden labels (all label worlds here, also full qubits) and hidden mixed factors, for any law group, no continuity needed | Sufficiency; paper, two-branch inequality in Lean |
| B5 | **Theorem J.** Strong symmetry (states are mixtures of distinguishable pure ones; equal-length lists of distinguishable pure states are interchangeable by laws) + ball cells with all turns, products, joint readings + C2p => pair is the 4-level system over R, C or H; d=2 (R,C,H), d=3 (C,H), **d>=4 impossible**; C1p follows. Add C*half: real pair (d=2) or complex pair (d=3), so C* then follows. **Add Scr: only the complex pair, d=3** | Uniqueness, conditional; paper, small exact checks. Step (i) cites Barnum-Hilgert from memory |

What B5 gains: with Scr, a single premise replaces C* and also T19's readable energy; d=3 comes out; a non-local law and connected contacts aren't premises (single-cell turns are continuous). What it costs: strong symmetry, which isn't derived and is much stronger than T18's H1. So it's an alternative list, not a net proof from fewer principles.

## Questions of the task
1. **Certainty conditions => C\*? No** (B1; for d=2 also the full complex pair read in the disc). They do exclude hidden labels and stores (B4).
2. Other sources: connected pure states, "nothing more to know", capacity 4, no perpetual store: **no**, singly or together (B1). Symmetric roles of system and frame: for a pair state unchanged by joint turns the quaternionic numbers vanish, but general pair states aren't such; no derivation. Larger apparatus: **open**. In W1 (d>=4, or a hidden factor) a contact leaves a single cell with numbers outside its ball, so "each cell stays complete" excludes it; W2 violates C*half, but I haven't shown that a third cell can read this number.
3. Worlds against C* and conclusion:

| World | C* | T18's conclusion | Bell violation | Excluded by |
|---|---|---|---|---|
| hidden label, random local turns (any d) | fails | fails | none for local turns | C1p+C2p |
| hidden mixed factor / Clifford cells | fails | fails | yes | C2p, C*half |
| d=5, SO(16) | fails | fails | yes | C2p; passes C*half, Scr |
| quaternionic pair, d=3 | fails | fails | yes | C*half, Scr; passes C1p, C2p |
| complex pair read in the disc, d=2 | fails | fails (not the real pair) | yes | C*half; passes C1p, C2p |

4. **Where T18 uses C\*:** only at second order. The first-order step (generators lie in aut x aut) is independent of it. Back coupling through E can compensate the negative terms; in W3 this keeps "turn x boost" alive at d=5. Restricting C* to numbers created from products gains nothing.

## Attack on B5
- Strong symmetry does the main work (it forces a Jordan algebra). Put in by hand. C2p then fixes four levels; C*half or Scr removes the quaternions.
- C*half isn't proved to follow from "cells are complete": a hidden number could be unmoved by turns of cell 2 and still need both cells to be read (label worlds are like this).
- Scr can be tested: turn one cell at random, then try every later contact. A failure refutes it; passing never confirms it fully. No law is shown to enforce it. The real pair violates it, as y x y survives turns in the disc.
- Pairs only. Whether the quaternionic pair has a consistent third cell isn't settled here.

## Failures
No derivation of C* from an inside observer's limits. No full classification of all modules M+E for d=3 without strong symmetry. For C1p+C2p+C*half without strong symmetry I have neither proof nor counterexample.

## Checks
`chk.py`, `chk2.py`, `chk3.py`: small integer matrices, ranks modulo 1000003 (the full ranks are certified, "fixed" dimensions agree with representation theory). `B.lean`: W2's law creates from |00> an unseen number, a turn of cell 1 changes it, it returns into what is seen; two-branch inequality of B4. Lean covers **not** Theorem J, W1 or W3. Axioms: propext, Quot.sound.

## Known (memory)
Quaternionic and real alternatives, failure of local tomography, Jordan composites (Barnum, Graydon, Wilce); strongly symmetric bodies are Jordan (Barnum, Hilgert). Don't know: use of C2p to fix the rank, C*half/Scr as selectors, the d=5 world as a test of T18.

## Most valuable next step
Show, or refute by a world, that C1p+C2p+C*half with a connected law group suffices without strong symmetry. Second: whether a third cell enforces C*half.
