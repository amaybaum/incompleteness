# Statement review 2
Statements read, proofs not recompiled. Hashes match; no `sorry`; standard axioms. F = faithful, R = with remark. **No false or vacuous statement found.**

*Rule:* x′ = ⌊(Sx+r)/C⌋ − x_before, S = sum over the 2d neighbours, C ≥ 2, true floor. Mod q, S adds representatives 0…q−1, as in SM. *Densities:* may differ between cells; read x and x_before in one finite window.

| Theorem | | What is proved |
|---|---|---|
| `rounded_rule_no_conserved_quantity`, `OI_rule_…` | F | Whole numbers on Z^d: if finite-window densities have the same total change before and after a step, for all pairs of states differing at finitely many cells, that change is always 0. |
| `Theorem1Time` | F | The same for time-dependent densities (one common window), "kept by k steps", and "changes sign each step". |
| `rounded_rule_mod_no_conserved_quantity` | F | Values mod q: the same, also if each step applies a fixed automorphism to the change, for windows of at most 2j+3 cells along one axis, if (j+1)C^j + C + 1 ≤ q and q kills only 0 in the value group. |
| `…_mod_no_eigenquantity` | F | The same for real or complex densities with E∘F = kE + const, k ≠ 0. |
| `window_three_mod` | F | C = 3, q ≥ 5: no real quantity with windows up to 3 cells along one axis. |
| `window_nineteen_16bit` | F | C = 3, q = 65536: up to 19 cells. |
| `torus_no_conserved_quantity`, `torus_window_three` | F | Torus: if E(Fc) = kE(c) + b for all states, k ≠ 0, E is the same on all states; same window condition, and L_i ≥ 2w_i + 3 on *every* axis. |
| `bijection_lemma` | R | F one-to-one on a finite set, M ≠ 0 complex: if \|ΣM\*·(M∘F)\| = Σ\|M\|², then M∘F = cM with \|c\| = 1. |

All totals are true finite sums; the default value 0 is never used.

**OI's case** (d = 3, C = 3, r = 1, q = 65536) is an instance: j = 8 needs 59053, j = 9 needs 196834. So the theorem stops at 19 cells. Centring values at 2^15 only relabels cells: covered.

**Fading corollary: paper only.** The lemma is the right key step. Not in Lean: "≤" (Cauchy–Schwarz), the torus step being one-to-one, mean zero giving M = 0, the assembly. All easy. Based on the Lean torus theorem, it needs L_i ≥ 2w_i + 3, not K2's 2w + 1.

## Warnings when quoting
- **Torus size:** 19 cells need a side of at least 41. On SM's L = 20 torus every width must be at most 8.
- Not excluded: windows of 20 or more cells along every axis; non-additive or approximate quantities; ones conserved only on some states (such as small disturbances); values mod q.
- Mod q, time-dependent and k-step versions are paper only; so is fading over several ticks.
- "Fades" means only: overlap after one tick is below full. No rate; on a finite torus full overlap returns after F's period.
- `linear_rule_conserves_energy` is the contrast for whole numbers. Mod q Lean has none; K2's q = 4 example is on paper.
