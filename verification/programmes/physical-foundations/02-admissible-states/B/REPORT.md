# B: constraints kept or restored by local laws
Unreviewed. Proofs: PROOFS.md; Lean: B1.lean.

## Answer
**The candidate principle forces the field law of light, up to a fixed background charge at each place. It does not force readable energy.** The charge it creates always has both signs. The reciprocity that forces this law also forbids its later repair: a violation stays for ever where it is.

**Genuine restoration by a local law is possible**, for light's constraint and for a surface-readable energy alike. It costs reciprocity and the second-order form (xiii). Waves survive. If only recurring states count, as in Main §1.2's finite representative, the constraint then needs no special start. But the restoring term is put in by hand. At most *partial*.

S and K are of another kind. Calm surroundings don't follow.

## Findings
**1. Forced: constancy, not zero** (T1, proved; extends recorded P3″). Hypotheses: form (xiii) [P]; equal response [X]; one-parameter local symmetry acting equally on both slices [X]. Then "flux minus charge" is constant at every place, in *every* law of the class.
*Drop equal response:* links ignore matter, the relation fails (computed). *Drop locality:* only the total is kept. *Only finite symmetry:* not covered.

**2. Not energy** (T2, proved; Lean core). The charge changes sign when the two slices are exchanged. So it is never a positive energy.
*Drop (xiii):* first-order matter has m|ψ|² ≥ 0 with flux, a rest-mass label.

**3. Energy as its own source is frozen** (T3, proved, continuous time). Hypotheses: reciprocal flux registers; e depends on matter only; relation kept in all states; e ≥ 0; energy generates its own motion. Then no energy moves.
*Drop reciprocity:* finding 4. *Drop "all states":* linearised gravity (published). *Drop self-generation:* charge labels. *Drop e ≥ 0:* explicit example.
*Not covered:* e depending on the register's partner; discrete time.

**4. "Can carry" is cheap** (T4, proved). Any conserved local density, real wave energy included, can be booked on one-way link registers [M, A]. *Changes* of energy inside are then readable in every state, without constraint.

**5. What becomes of a violating state**

| Case | Verdict |
|---|---|
| 2 restored | **impossible** in the class of finding 1. For any law of form (xiii) on finitely many real cells: impossible for bounded paths, except a set of volume zero (T6). **Possible** outside, finding 6 |
| 3 escapes | recorded for law 1 only; not restoration |
| 4 background | every state has a sector (T5). An isolated one looks ordinary from afar, but never moves |
| 5 noticed | **typical states.** Under the uniform law the background is as uneven as possible: any N−1 places independent (proved, finite abelian links). Real independent values: static field, mean square 0.084σ² per link |

So sectors don't remove the need for a special start. For energy: in a closed world without background, total energy is zero; there a background is compulsory. S: unknown backgrounds add volume-like hidden entropy, making S worse. K: no sectors, since K limits probabilities, not states.

**6. Genuine restoration** (T7, proved; computed) [A, X]. Add to the link rule a term proportional to the gradient of the mismatch R. Then R′ = R + μΔR, whatever matter does.
- On a finite net R becomes the same number everywhere, from every start; zero if total charge is zero.
- On constrained states the law is unchanged. In the linear link law transverse waves are undamped.
- Local U(1) symmetry survives; reciprocity and (xiii) don't.
- *Computed:* 0.61 → 4·10⁻¹⁶ in 400 ticks with matter and links; the original law keeps 0.61. Energy register: same.
- Finitely many values: it must merge states. Real values: it shrinks volume.
- *Obstruction:* conserved free charge forbids restoration faster than size/reach (T8). A cube of side a is readable to one unit only after a time of order a⁴.
- *Drop charge conservation:* "charge := flux" restores in one tick; it invents matter.

**7. With recurrence, no special start** (T10, proved; Lean core) [F: recurrence; X: leak]. For any map on a finite set, the invariant law of largest entropy is uniform on the states that recur. If every violation eventually falls, those are exactly the constrained states.
*Exact example:* ring, 12,996 states, two registers: 36 recur, exactly those obeying both relations. Without the leak all recur. Energy is only a label there; finding 6 also covers genuine wave energy.
*Price:* recurring states don't form a product of site spaces (viii). Nobody inside can detect the leak. With residue-valued registers some uniform violations persist. A fixed finite alphabet for all sizes: open.

**8. L, S and K separate** (T9, proved). Restored L still leaves about |A|^(2n) link states in a cube of n places: volume, not area. A deterministic law never raises total ignorance, so merging can't repair K. 

**9. When preservation is automatic.** Every reciprocal contact with an invariant energy term; every quantum step commuting with the local charges. *Broken by* link-blind hops, one-way contacts, charged–neutral changes. For energy: forces between neighbours put energy into bonds; neighbouring energies then don't commute, leading to finding 3.

## Level of failure
Excluded: this principle as source of E; restoration inside (xiii). Not excluded: dressed energies, gravity-like constraints, OI.

## Weakest points
1. The leak names the mismatch it removes: the wanted restriction is inside it.
2. For E, the register is a silent bookkeeper.
3. Finding 1 relies on equal response, which isn't an OI premise.

## Worth a Lean check
1. **T1:** V: ℝᵐ→ℝ, X antisymmetric, ⟨∇V(z),Xz⟩ = 0 for all z, z″ = ∇V(z′) − z ⇒ ⟨z″,Xz′⟩ = ⟨z′,Xz⟩.
2. **T7a:** R = Div E − q, q′ − q = Div J, E′ = E + J + C + μ∇R, Div C = 0 ⇒ R′ = R + μ Div∇R; and R = 0 ⇒ R′ = 0.
3. **T10:** finite X, v never rises and, if positive, falls later; f one-to-one on C = {v = 0}, f(C) ⊆ C ⇒ eventual image = C.
