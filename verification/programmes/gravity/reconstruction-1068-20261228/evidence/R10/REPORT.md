# Statement review 10
## `L1/GravityBasicRule.lean`: FAITHFUL
Statements read, not recompiled.
- **The rule is OI's basic one:** factor 1, no rounding. `OI_basic_rule` is ℤ³, q = 65536. The general theorems also hold on tori, where OI puts it.
- **Balances, symmetry of T:** exact at every cell and edge. Every start has a solution.
- **Constraints:** V = P and s = 2ρ, once true, stay true for any f. h and p needn't be symmetric; symmetry isn't claimed.
- **Total ρ:** kept on finite nets, with the stated formula.

**Not vacuous**, but no start with ρ ≠ 0 that meets the constraints is given. On the infinite net one exists (my paper check, non-symmetric tensors).

**Don't conclude:** a size, sign or positive energy (values mod q); conserved real energy; gravity, waves or back-reaction. For even q, s = 2ρ fixes ρ only mod q/2.

## `L2/Theorem1Basic.lean`: FAITHFUL
> For d ≥ 2 and every q ≥ 1: densities of one finite window, any size, whose total change is multiplied by a fixed κ each step, have zero total change between states differing at finitely many cells.

- *Values:* real, complex, or without q-torsion.
- *Torus:* E∘F = kE + b, k ≠ 0, forces E constant; sides ≥ 2w + 3.
- *d = 1:* a kept count exists on rings.

No hidden hypothesis; q = 1 is trivial.

**Not covered:** values mod q (where ρ is kept), larger windows on tori, non-additive or approximate quantities, special starts.
