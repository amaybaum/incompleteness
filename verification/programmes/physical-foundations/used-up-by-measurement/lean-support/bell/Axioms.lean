import NotEmpty
/-! Collects the axioms of every constant of the five modules and prints the main statements. -/
open Lean Elab Command
run_cmd do
  let env ← getEnv
  for m in [`ClosedWorld, `Bell, `Rounded, `Needed, `NotEmpty] do
    let some i := env.getModuleIdx? m | throwError m!"no module {m}"
    let names := env.header.moduleData[i.toNat]!.constNames
    let mut thm : Nat := 0; let mut bad := #[]; let mut ax : Nat := 0
    for n in names do
      match env.find? n with
      | some (.thmInfo _) => thm := thm + 1
      | some (.axiomInfo _) => ax := ax + 1
      | _ => pure ()
      let a ← liftCoreM (collectAxioms n)
      unless a.all (· ∈ [``propext, ``Classical.choice, ``Quot.sound]) do bad := bad.push (n, a)
    logInfo m!"{m}: {names.size} constants, {thm} theorems, axioms declared {ax}, outside the standard three {bad}"
open ClosedWorld
#print axioms bell_rest
#print axioms bell_cut
#print axioms rounded_bell
#print axioms rounded_bell_indep
#print axioms independence_needed
#print axioms locality_needed
#print axioms counting_needed
#print axioms not_empty
