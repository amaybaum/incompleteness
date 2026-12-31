# C: merging laws
**Answer.** None of the three motives selects the wanted constraint: close 2a. The failure lies with the motives, not with OI: [F] neither demands nor forbids merging. "Evenly spread violations survive in every fixed-alphabet law" is true for residues with uniform charge, false for bounded whole numbers with neutral starts. Uniform starts don't give uniform survivors; GR's slope gets an extra term. Rate ratios need an extra balance condition.

## 2a. Motives (all proved, PROOFS M1–M3)
**1. One-to-one world, part ignored [F-compatible, class level].** If the visible law is closed, it is onto; a finite visible law is then one-to-one. No visible state is excluded. With chance or memory, and uniform counting on a finite world, every visible state still recurs. *Exception:* an infinite, specially prepared outside [X]; then violations leave, they don't heal. Lean.
**2. Memory is overwritten [motive level].** It selects "memory = local function of recent matter". Flux can't be that when charge is free and conserved (T8, recorded). Nor does it force merging: old contents can be swapped out. The Definition bounds V, not S.
**3. Conserved amounts are exchanged [motive level].** In its natural form it *keeps* every violation. Letting the violation itself spread heals; but that names it.
Near miss: hopping bodies plus overwritten registers reach a Gauss-like relation unnamed, at half filling, but with only 2 end states and no energy. No motive is claimed impossible beyond these three.

## 2b. Fixed alphabet [A]
**4. Survival, proved, Lean.** Shift-symmetric law, charge with a local current, a site content of charge q ≢ 0 mod M: the uniform state violates by −q for ever. Locality isn't needed. Drop conservation: one tick heals.
**5. Twisted registers, proved.** If the law reads residues only through differences, E_n = gn violates for ever, even with neutral matter.
**6. Counterexample, proved, computed; steps in Lean.** Ring, registers −B..B, charges −Q..Q, zero total: a local law with one alphabet for all sizes heals *every* neutral start within (2B+Q)N²/2 ticks. With energy quanta that decide where charges move, the recurring states are exactly all neutral allowed states; exponentially many; charges go on moving (N=4: 24,624 starts, 560 survivors, exhaustive). It answers the question open in T10(iv) for one dimension. **The rule names the violation**, so it gives no motive.
**7.** Any dimension: a law healing all neutral starts exists and doesn't name the violation, but its charges and flux die out: the relation ends as 0 = 0. Whether *all* allowed neutral states can survive in d ≥ 2: **open**.
**8. Costs, proved.** Time at least ~N/(4r). Bounded registers limit the net charge in a cube to ~a^{d−1}; healing must move charge. A non-neutral closed world can't be healed.

## 2c. Weights
**9. Exact condition, proved.** Uniform on a shell at all late ticks ⟺ all recurring states have equally many T-tick ancestors; on time average ⟺ basin/length is equal for all cycles. Smallest difference: 3 states, weights 1/3 and 2/3. In law 6 the ratio varies from 1 to 779 inside one shell. Agreement: homomorphisms of finite groups; a symmetry acting transitively on the survivors; one cycle per shell.
**10. What replaces Ω_H, proved.** P(i) ∝ (survivors showing i) × (their mean basin).
- Hidden part isolated, energy kept: the weight is the count of **all** hidden states, survivors or not. So merging doesn't trim Ω_H.
- One cycle per total shell: the count of survivors.

b = ds_survivors/dE + λ, λ = d ln(mean basin)/dE. Example: units with g states, r surviving, energy ε₀: λ = ln(g/r)/ε₀, whatever the size. Such a fixed shift matters less if the slope grows with size, as in GR's de Sitter case. λ = 0 exactly when mean basin doesn't depend on energy, e.g. when the healed variables carry no energy (law 6: 1539/35 at every energy, despite uneven weights).
Hence: "constrained survivors have area entropy" doesn't give H-count. Extra needed [X]: uniform weight on survivors, or λ = 0.

## 2d. Reversal
**11. Before settling, proved.** No reversal map exists on all states. N_ij = N_ji needs each visible class to have as many predecessors as members. Smallest failure: 2 states, ratio infinite.
**12. After settling, proved.** N_ij = N_ji ⟺ the net visible circulation of the cycles, weighted by basin/length, cancels. Reversal on the survivors isn't enough; reversed cycles must have equal basins (sufficient). Then ln(P_ij/P_ji) = −b_W(e_j−e_i)+…, with the slope of **weights**. With two visible states equality always holds. Failure with 7 states: equal energies, equal visible weights, ratio 4/3.

## Level
2a: motive (2,3), class (1). 2b: class, boundary now known in one dimension. 2c, 2d: GR's steps need [X] for merging laws; not a refutation of GR, which uses one-to-one laws.
Not said: nothing on which starts are prepared; law 6 is no candidate world.

## Worth a critic
B3's flow argument; M1. Lean `C1.lean`: `closed_onto`, `uniform_violation_stays`, `repair_ok`, `waiting` pass, standard axioms only, unreviewed. Not in Lean: B3's termination, B2, B5, 2c, 2d. Next check: D2; W3(a) (map keeping energy: late total of a shell = its size).
CPU: py 1.9 s, Lean 0.7 s.
