import QMR.Basic
open QMR
#check @World.Record
#check @World.Exact
#check @World.Contact
#check @World.Unlinked
#check @World.Sharp
#print World.Exact
open Lean Elab Command in
run_cmd do
  let env ← getEnv
  for (n,_) in env.constants.map₁.toList do
    if (`QMR).isPrefixOf n && !n.isInternal && !(n.toString.splitOn "mk").length > 1 then
      if let some (.thmInfo _) := env.find? n then logInfo m!"{n}"
