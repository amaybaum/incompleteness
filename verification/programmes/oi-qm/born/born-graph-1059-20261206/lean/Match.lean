import GraphParity
import OIBridge.SecondOrderCircuit

/-! The graph update of `GraphParity.lean` is `OIBridge.SecondOrderCircuit.leap` with drive
`F c = A *ᵥ c`, the form `ruleDynamics` uses (`OIBridge/SecondOrderDrive.lean`). -/

open Matrix in
theorem BornGraph.step_eq_leap {V : Type} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] {R : Type} [CommRing R] :
    BornGraph.step (R := R) G = OIBridge.SecondOrderCircuit.leap (fun c => G.adjMatrix R *ᵥ c) :=
  rfl

#print axioms BornGraph.step_eq_leap
