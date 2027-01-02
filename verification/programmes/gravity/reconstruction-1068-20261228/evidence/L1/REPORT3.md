# L1 report, task 1c
Both files compile without warnings; axioms `propext, Classical.choice, Quot.sound` only. Lean time: 224 of 340 s.

## A. `GravityNoFlow.lean`: the stronger claim is true
T(x,y) = (y, (1/d)Σ_neighbours y − x), real values, every d ≥ 1 (1/3 for d = 3). **T is not S∘S for any continuous S.** Proved for three state spaces:
- `no_half_step_box`: box closed on itself, even side L, all states.
- `no_half_step_lattice`: Z^d, bounded states, S continuous for convergence at each cell.
- `no_half_step_lattice_sup`: the same for uniform convergence.

`no_flow_box`: so T is not φ₁ of any family φ_{s+t} = φ_s∘φ_t with φ_{1/2} continuous. Continuity in time isn't needed.

**The coordinator's proof, checked.** Right, with one gap: S may send b>0 into b<0, so "S∘S maps each piece into itself" needs a case argument. It holds: no map of two pieces squares to the swap.
**V is the plane**: `period_two`, proved for box and Z^d together.
D7's own proof of Theorem 3 is also right.

**Not covered.** Unbounded states on Z^d; odd sides; discontinuous S; a larger state space (complex values, extra variables), where a half-step can exist. The proof uses only the constant and the blinking chessboard state.

## B. `GravityDiscreteCommute.lean`: Theorem 7 is true, with fewer hypotheses
**`commute_of_commute_up_to_finite`.** X with closed points, Γ finite, U and W one-parameter groups for all real times, U jointly continuous, each W_t continuous. If for all s, t, ψ some g ∈ Γ gives U_sW_tψ = g·W_tU_sψ, then U_sW_t = W_tU_s for all s, t.

**The density of states without symmetry is superfluous**, as are smoothness and continuity of Γ's action.

*Proof.* Fix φ and t. Apply the hypothesis at times (−s, t) to U_sW_{−t}φ: the state U_{−s}W_tU_sW_{−t}φ is in Γφ, for every s. It moves continuously with s in a finite set and equals φ at s = 0. So it is always φ. ∎

`commute_of_commute_up_to`: the same for any set O(ψ) of "equivalent" states without connected pieces larger than a point.

**On D7's proof.** Its small-time step gives local commuting only at states without symmetry. Going on to all times there uses smooth vector fields, which the text doesn't list as a hypothesis.

**Limits.**
- For whole-number times it is false: two permutations of three cells (example in the file).
- Flows must exist for all times on the allowed set.
- Continuous relabelling groups are not covered.
