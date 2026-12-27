/-
  REV-III census, plan section 4 (C1): where bijectivity of an update enters the kernel.

  For every declaration of `OIBridge` and of the predecessor record modules (REV-FR, REV-MIN,
  REV-OBS, REV-RED), the metaprogram below records:

  * *typed*: the statement contains `Equiv.Perm _`, `Equiv α α`, `Function.Bijective`,
    `Function.Injective` or `Function.Surjective` of an endomap `α → α`, or a *carrier*: a structure
    of these modules with a field of such type, or a predicate (a `Prop`-valued definition) of these
    modules whose body contains one (closed under iteration). Polarity: `H` when a hit lies in a
    hypothesis (a binder of the statement's `∀`-telescope), `C` when it lies in the conclusion.
  * *uses*: the constant set of the declaration's value contains an inverse-dependent constant of the
    frozen list (`invDep` below); *trans*: the same for the transitive closure through the
    declarations of these modules.

  The list `cited.txt` (from `comp/cited_list.py`) is read from the path in the environment variable
  `REV3_CITED`; a declaration is *cited* when its full name, its name without the `OIBridge.`
  prefix, or its last component is on the list.

  Self-test (plan section 7): a planted typed-but-unused lemma must be typed and not using; a planted
  `Equiv.symm` user must be using; REV-MIN's T-A, T-B and C5 rows are printed for comparison with
  REV-MIN's classes (the comparison rule is stated in `CENSUS.md`).
-/
import OIBridge
import OIBridge.BridgeConverge
import OIBridge.BridgeDictionary
import OIBridge.EqvK2Block
import OIBridge.EqvK2Converse
import OIBridge.EqvK2Generation
import OIBridge.EqvK2Schema
import ForwardRootedReturn
import ForwardChannel
import ForwardOrder
import InterventionNecessity
import InterventionRealization
import ReducedAgreement

open Lean Meta Elab Command

namespace RevIIICensus

/-! ### Planted controls -/

/-- Typed (an `Equiv.Perm` hypothesis), no inverse-dependent use. -/
theorem planted_typed_unused (φ : Equiv.Perm (Fin 2)) (x : Fin 2) : φ x = φ x := rfl

/-- Typed, and its value contains `Equiv.symm`. -/
theorem planted_symm_user (φ : Equiv.Perm (Fin 2)) : ∃ ψ : Fin 2 → Fin 2, ∀ x, φ (ψ x) = x :=
  ⟨φ.symm, φ.apply_symm_apply⟩

/-- Not typed. -/
theorem planted_untyped (f : Fin 2 → Fin 2) (x : Fin 2) : f x = f x := rfl

/-! ### The frozen inverse-dependent list -/

/-- `Equiv.symm` and every `Equiv` lemma with a `symm` component; every constant whose last
component is `injective`, `surjective` or `bijective`; `Equiv.sum_comp`; the permutation group
instance (through which every group operation on `Equiv.Perm` is elaborated) and the `Equiv.Perm`
lemmas about its operations. -/
def invDep (n : Name) : Bool :=
  let s := n.toString
  let comps := n.components.map (·.toString)
  let last := comps.getLast?.getD ""
  (s.startsWith "Equiv." && comps.any (fun c => (c.splitOn "symm").length > 1)) ||
  last == "injective" || last == "surjective" || last == "bijective" ||
  n == ``Equiv.sum_comp ||
  s.startsWith "Equiv.Perm.permGroup" ||
  (s.startsWith "Equiv.Perm." &&
    ["mul", "inv", "one", "pow", "zpow", "orderOf"].any (fun k => (last.splitOn k).length > 1))

/-! ### Typed hits -/

/-- The bijective-type hits in `e`, given the carrier set. -/
partial def hits (carriers : NameSet) (e : Expr) : Array String :=
  let rec go (e : Expr) (acc : Array String) : Array String :=
    let acc :=
      match e.getAppFn, e.getAppArgs with
      | .const ``Equiv.Perm _, args => if args.size ≥ 1 then acc.push "Perm" else acc
      | .const ``Equiv _, args =>
          if args.size == 2 && args[0]! == args[1]! then acc.push "EquivEndo" else acc
      | .const ``Function.Bijective _, args =>
          if args.size ≥ 2 && args[0]! == args[1]! then acc.push "BijEndo" else acc
      | .const ``Function.Injective _, args =>
          if args.size ≥ 2 && args[0]! == args[1]! then acc.push "InjEndo" else acc
      | .const ``Function.Surjective _, args =>
          if args.size ≥ 2 && args[0]! == args[1]! then acc.push "SurjEndo" else acc
      | .const c _, _ => if carriers.contains c then acc.push ("carrier:" ++ c.toString) else acc
      | _, _ => acc
    match e with
    | .app f a => go a (go f acc)
    | .lam _ t b _ => go b (go t acc)
    | .forallE _ t b _ => go b (go t acc)
    | .letE _ t v b _ => go b (go v (go t acc))
    | .mdata _ b => go b acc
    | .proj _ _ b => go b acc
    | _ => acc
  go e #[]

/-- Hits in hypothesis and conclusion position of a statement. -/
def polarity (carriers : NameSet) (ty : Expr) : Array String × Array String :=
  let rec tel (e : Expr) (hyp : Array String) : Array String × Array String :=
    match e with
    | .forallE _ t b _ => tel b (hyp ++ hits carriers t)
    | .mdata _ b => tel b hyp
    | _ => (hyp, hits carriers e)
  tel ty #[]

def dedup (a : Array String) : List String :=
  (a.toList.foldl (fun acc s => if acc.contains s then acc else acc ++ [s]) [])

/-! ### The census -/

def inScope (env : Environment) (n : Name) : Option String :=
  match env.getModuleIdxFor? n with
  | none => some "Census"
  | some idx =>
      let m := env.header.moduleNames[idx.toNat]!
      if m.getRoot == `OIBridge || m == `ForwardRootedReturn || m == `ForwardChannel ||
          m == `ForwardOrder || m == `InterventionNecessity ||
          m == `InterventionRealization || m == `ReducedAgreement then some m.toString
      else none

def isPred (env : Environment) (ci : ConstantInfo) : Bool :=
  let rec body (e : Expr) : Expr := match e with
    | .forallE _ _ b _ => body b
    | e => e
  ci.isDef && body ci.type == .sort .zero && (env.find? ci.name).isSome

def userDecl (env : Environment) (n : Name) (ci : ConstantInfo) : Bool :=
  !n.isInternalDetail && !isAuxRecursor env n && !isNoConfusion env n &&
  !ci.isCtor && !(n.components.getLast?.map (·.toString.startsWith "eq_")).getD false &&
  !(match ci with | .recInfo _ => true | _ => false)

/-- Transitive inverse-dependent use, memoized. -/
partial def transUse (env : Environment) (n : Name) : StateM (Std.HashMap Name Bool) Bool := do
  if let some b := (← get)[n]? then return b
  modify (·.insert n false)
  let some ci := env.find? n | return false
  let consts := match ci.value? (allowOpaque := true) with
    | some v => v.getUsedConstants
    | none => #[]
  let mut r := consts.any invDep
  if !r then
    for c in consts do
      if (inScope env c).isSome && c != n then
        if (← transUse env c) then
          r := true
          break
  modify (·.insert n r)
  return r

def kindOf (ci : ConstantInfo) : String :=
  match ci with
  | .thmInfo _ => "thm"
  | .defnInfo _ => "def"
  | .inductInfo _ => "ind"
  | .opaqueInfo _ => "opaque"
  | .axiomInfo _ => "AXIOM"
  | _ => "other"

elab "#rev3_census" : command => do
  let env ← getEnv
  let citedPath := (← IO.getEnv "REV3_CITED").getD "cited.txt"
  let citedTxt ← IO.FS.readFile citedPath
  let cited : NameSet := citedTxt.splitOn "\n" |>.foldl
    (fun s l => if l.trim.isEmpty then s else s.insert l.trim.toName) {}
  -- scope
  let mut scope : Array (Name × ConstantInfo × String) := #[]
  for (n, ci) in env.constants.toList do
    if let some m := inScope env n then
      if userDecl env n ci then scope := scope.push (n, ci, m)
  scope := scope.qsort (fun a b => Name.lt a.1 b.1)
  -- carriers: structures with a typed field, and typed predicates, to a fixed point
  let mut carriers : NameSet := {}
  let mut changed := true
  while changed do
    changed := false
    for (n, ci, _) in scope do
      if carriers.contains n then continue
      let src : Option Expr :=
        if isStructure env n then
          (env.find? (getStructureCtor env n).name).map (·.type)
        else if isPred env ci then ci.value?
        else none
      if let some e := src then
        if !(hits (carriers.erase n) e).isEmpty then
          carriers := carriers.insert n
          changed := true
  let carrierList := carriers.toList.toArray.qsort Name.lt
  logInfo m!"CARRIERS {carrierList.size}: {carrierList.toList}"
  -- rows
  let mut memo : Std.HashMap Name Bool := {}
  let mut nOI := 0
  let mut nPred := 0
  let mut nTyped := 0
  let mut nTypedOI := 0
  let mut nH := 0
  let mut nC := 0
  let mut nUseH := 0
  let mut nAx := 0
  let mut lines : Array String := #[]
  let mut citedLines : Array String := #[]
  for (n, ci, m) in scope do
    if m.startsWith "OIBridge" then nOI := nOI + 1 else if m != "Census" then nPred := nPred + 1
    if kindOf ci == "AXIOM" then nAx := nAx + 1
    let (h, c) := polarity carriers ci.type
    let direct := match ci.value? (allowOpaque := true) with
      | some v => v.getUsedConstants.any invDep
      | none => false
    let (tr, memo') := (transUse env n).run memo
    memo := memo'
    let typed := !(h.isEmpty && c.isEmpty)
    let pol := (if h.isEmpty then "" else "H") ++ (if c.isEmpty then "" else "C")
    let short := n.replacePrefix `OIBridge .anonymous
    let isCited := cited.contains n || cited.contains short ||
      cited.contains (Name.mkSimple (n.components.getLast?.map (·.toString) |>.getD ""))
    if typed then
      nTyped := nTyped + 1
      if m.startsWith "OIBridge" then nTypedOI := nTypedOI + 1
      if c.isEmpty then
        nH := nH + 1
        if tr then nUseH := nUseH + 1
      else nC := nC + 1
      lines := lines.push s!"TYPED {n} | {m} | {kindOf ci} | pol={pol} | hits={dedup (h ++ c)} | direct={direct} | trans={tr} | cited={isCited}"
    if isCited && tr then
      citedLines := citedLines.push s!"CITED-USES {n} | {m} | {kindOf ci} | typed={typed} | pol={pol}"
  for l in lines do logInfo l
  for l in citedLines do logInfo l
  logInfo m!"TOTALS scope={scope.size} oibridge={nOI} predecessors={nPred} axiom-declarations={nAx} typed={nTyped} typed-oibridge={nTypedOI} typed-hyp-only={nH} typed-with-conclusion={nC} typed-hyp-only-using={nUseH} cited-using={citedLines.size}"
  -- self-test
  let row (n : Name) : StateM (Std.HashMap Name Bool) (Bool × Bool) := do
    let some ci := env.find? n | return (false, false)
    let (h, c) := polarity carriers ci.type
    return (!(h.isEmpty && c.isEmpty), ← transUse env n)
  let ((t1, u1), _) := (row ``planted_typed_unused).run memo
  let ((t2, u2), _) := (row ``planted_symm_user).run memo
  let ((t3, _), _) := (row ``planted_untyped).run memo
  let ok := t1 && !u1 && t2 && u2 && !t3
  logInfo m!"SELFTEST planted typed-unused typed={t1} uses={u1}; planted symm-user typed={t2} uses={u2}; planted untyped typed={t3}: {if ok then "pass" else "FAIL"}"
  for n in [``OIBridge.HiddenMemory.unavoidable_hidden_predictive_memory,
            ``OIBridge.HiddenMemory.capacity_floor_of_fun,
            ``OIBridge.RootedRecurrenceBridge.no_stochastic_divisor_of_return_nonperm,
            ``OIBridge.RootedRecurrenceBridge.pIndivisible_of_return_nonperm,
            ``OIBridge.RootedRecurrenceBridge.pIndivisible_at_order_of_nonperm,
            ``OIBridge.RootedRecurrenceBridge.exists_positive_rooted_period,
            ``OIBridge.EquivalenceChain.permMatrix_mem_unitaryGroup] do
    let ((t, u), _) := (row n).run memo
    logInfo m!"REVMIN-ROW {n} typed={t} uses={u}"

#rev3_census

#print axioms planted_typed_unused
#print axioms planted_symm_user
#print axioms planted_untyped

end RevIIICensus
