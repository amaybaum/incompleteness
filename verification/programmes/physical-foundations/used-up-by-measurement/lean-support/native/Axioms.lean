import Control
/-! For every constant of the listed modules: collect its axioms. Prints the count, and every constant outside the three standard ones. -/
open Lean Elab Command
run_cmd do
  let env ← getEnv
  for m in [`Record, `Geometry, `Exact, `Ranks, `Equivalence, `Projection, `Pivot, `Hull, `Native, `Build, `Final, `Control,
      `OIBridge.CellsBasic, `OIBridge.CellsLinks, `OIBridge.CellsTwo, `OIBridge.CellsLinksModel] do
    let some i := env.getModuleIdx? m | throwError m!"no module {m}"
    let names := env.header.moduleData[i.toNat]!.constNames
    let mut thm : Nat := 0; let mut bad := #[]; let mut ax : Nat := 0; let mut op : Nat := 0
    for n in names do
      match env.find? n with
      | some (.thmInfo _) => thm := thm + 1
      | some (.axiomInfo _) => ax := ax + 1
      | some (.opaqueInfo _) => op := op + 1
      | _ => pure ()
    for n in names do
      let a ← liftCoreM (collectAxioms n)
      unless a.all (· ∈ [``propext, ``Classical.choice, ``Quot.sound]) do bad := bad.push (n, a)
    logInfo m!"{m}: {names.size} constants, {thm} theorems, axioms declared {ax}, opaque {op}, outside the standard three {bad}"
