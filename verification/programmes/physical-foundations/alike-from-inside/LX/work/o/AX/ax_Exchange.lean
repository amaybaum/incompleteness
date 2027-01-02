import Lean
import Exchange
open Lean Elab Command
/- every theorem that the module Exchange contains, with the axioms it rests on -/
run_cmd do
  let env ← getEnv
  let some i := env.getModuleIdx? `Exchange | throwError "no module"
  let std := [``propext, ``Classical.choice, ``Quot.sound]
  let mut n := 0; let mut bad := 0; let mut names := #[]
  for c in env.header.moduleData[i.toNat]!.constNames do
    if c.isInternalDetail then continue
    match env.find? c with
    | some (.axiomInfo _) => bad := bad + 1; logInfo m!"NOT STANDARD: new axiom {c}"
    | some (.thmInfo _) =>
      let a ← liftCoreM (collectAxioms c)
      n := n + 1; names := names.push c
      unless a.all (std.contains ·) do bad := bad + 1; logInfo m!"NOT STANDARD: {c} {a}"
    | _ => pure ()
  IO.println s!"TOTAL theorems {n}, all on propext/Classical.choice/Quot.sound: {bad == 0}"
