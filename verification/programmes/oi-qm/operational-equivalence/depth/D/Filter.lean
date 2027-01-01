import Link

/-! The H preparation service only. Signs are inaccessible internal data.
    A reported click retires the marker. A timeout offers delayed tests. -/
namespace FilterCase
open Joint
open Remote (Probe)

inductive Report where
  | plus | minus | timeout
  deriving DecidableEq

inductive Stage where
  | source | raw (b : Report) | returned (b : Report)
  deriving DecidableEq

abbrev Law := Stage × Bool
abbrev Key := Sum (Option Report) Probe
abbrev Stop := Option Probe
abbrev Protocol := Tree Unit Report Stop
abbrev Input := Model Law Key Unit Report Stop Bool

def rate : Report → Rat
  | .plus | .minus => 2 / 5
  | .timeout => 1 / 5

def prob : Probe → Rat
  | .z0 => 17 / 25
  | .z1 => 8 / 25
  | .x => 37 / 50
  | .y => 1 / 2

def amount : Stage → Rat
  | .raw b => rate b
  | _ => 1

def probe : Stage → Probe → Rat
  | .raw .timeout | .returned .timeout => prob
  | _ => fun _ => 0

def flag : Stage → Option Report
  | .raw b | .returned b => some b
  | .source => none

def visibleStage : Option Report → Stage
  | none => .source
  | some b => .returned b

def weights (p : Law) : Key → Rat
  | .inl a => if flag p.1 = a then amount p.1 else 0
  | .inr e => probe p.1 e * amount p.1

def ready : Stage → Prop
  | .raw _ => False
  | _ => True

def offered (s : Stage) : Stop → Prop
  | none => True
  | some _ => s = .returned .timeout

def answer : Stop → Bool → Rat
  | none, true => 1
  | none, false => 0
  | some e, true => prob e
  | some e, false => 1 - prob e

def legal : Protocol → Stage → Prop
  | .stop v, s => offered s v
  | .step _ next, s => s = .source ∧ ∀ b, legal (next b) (.returned b)

def M : Input where
  reports := ⟨[.plus,.minus,.timeout],by decide +kernel,by intro b; cases b <;> decide +kernel⟩
  replies := ⟨[true,false],by decide +kernel,by intro z; cases z <;> decide +kernel⟩
  reachable := fun p => ready p.1
  mass := fun p => amount p.1
  weight := weights
  action := fun p _ => p.1 = .source
  terminal := fun p v => offered p.1 v
  legal := fun p t => legal t p.1
  update := fun p _ b => (.raw b,p.2)
  posterior := fun p _ => match p.1 with
    | .raw b => (.returned b,p.2)
    | _ => p
  read := fun _ => answer

theorem pos (b : Report) : 0 < rate b := by cases b <;> decide +kernel
theorem nz (b : Report) : rate b ≠ 0 := by cases b <;> decide +kernel

theorem closed : Closed M := by
  intro p _ u _ b h
  refine ⟨trivial,rfl,?_⟩
  funext i
  change weights (.returned b,p.2) i = weights (.raw b,p.2) i / rate b
  cases i with
  | inl a =>
    -- Public stage tags for a sublaw and its normalized version coincide.
    change (if some b = a then (1:Rat) else 0) = (if some b = a then rate b else 0) / rate b
    by_cases e : some b = a
    · rw [if_pos e, if_pos e]
      cases b <;> decide +kernel
    · rw [if_neg e, if_neg e]
      cases b <;> decide +kernel
  | inr e =>
    have same : probe (.returned b) e = probe (.raw b) e := by cases b <;> rfl
    simp only [weights, amount, Rat.mul_one, same, Rat.mul_div_cancel (nz b)]

theorem comp : Composition M where
  stop := by intro p _ v; exact Iff.rfl
  step := by
    intro p _ u next
    change (p.1 = .source ∧ ∀ b, legal (next b) (.returned b)) ↔
      (p.1 = .source ∧ ∀ b, 0 < rate b → legal (next b) (.returned b))
    exact ⟨fun h => ⟨h.1,fun b _ => h.2 b⟩,fun h => ⟨h.1,fun b => h.2 b (pos b)⟩⟩

theorem norm {p : Law} (h : M.reachable p) : M.mass p = 1 := by
  obtain ⟨s,σ⟩ := p
  cases s with
  | source => rfl
  | raw b => exact False.elim h
  | returned b => rfl

theorem bal : Balance M where
  input := by intro p hp; rw [norm hp]; decide +kernel
  step := by
    intro p hp u hu
    rw [norm hp]
    change total M.reports.items rate = 1 ∧ ∀ b, 0 ≤ rate b
    exact ⟨by decide +kernel,by intro b; cases b <;> decide +kernel⟩
  stop := by
    intro p hp v hv
    rw [norm hp]
    change total M.replies.items (answer v) = 1 ∧ ∀ z, 0 ≤ answer v z
    constructor
    · cases v with
      | none => decide +kernel
      | some e => cases e <;> decide +kernel
    · intro z
      cases v with
      | none => cases z <;> decide +kernel
      | some e => cases z <;> cases e <;> decide +kernel

theorem flag_eq {p : Law} (h : M.reachable p) : visibleStage (flag p.1) = p.1 := by
  obtain ⟨s,σ⟩ := p
  cases s with
  | source => rfl
  | raw b => exact False.elim h
  | returned b => rfl

theorem stage {p q : Law} (m : Matched M p q) : p.1 = q.1 := by
  have ht := congrFun m.2.2.2 (.inl (flag p.1))
  change (if flag p.1 = flag p.1 then M.mass p else 0) =
    (if flag q.1 = flag p.1 then M.mass q else 0) at ht
  by_cases e : flag q.1 = flag p.1
  · exact (flag_eq m.1).symm.trans ((congrArg visibleStage e.symm).trans (flag_eq m.2.1))
  · rw [if_pos rfl,if_neg e,norm m.1] at ht
    exact False.elim ((by decide +kernel : (1:Rat) ≠ 0) ht)

theorem menus : Menu M := by
  intro p q mpq
  change (∀ _ : Unit, p.1 = .source ↔ q.1 = .source) ∧ (∀ v, offered p.1 v ↔ offered q.1 v)
  rw [stage mpq]
  exact ⟨fun _ => Iff.rfl,fun _ => Iff.rfl⟩

theorem branches : Branch M := by
  intro p q _ u _ _ b
  exact ⟨rfl,by funext g; cases g <;> rfl⟩

theorem tests : Coverage M := fun _ _ _ _ _ _ _ => rfl

/-- Both inaccessible sign choices have equal legal terminal protocols
    and equal normalized complete record laws. -/
theorem all_records (t : Protocol) :
    (M.legal (.source,true) t ↔ M.legal (.source,false) t) ∧
    (M.legal (.source,true) t → records M t (.source,true) = records M t (.source,false) ∧
    Valid (records M t (.source,true)) 1 ∧ Valid (records M t (.source,false)) 1) := by
  exact reachable_joint_records M menus branches closed comp tests bal (.source,true) (.source,false)
    ⟨trivial,trivial,rfl,by funext g; cases g <;> rfl⟩ t

/-- Supplied conditional sampling law for this restricted apparatus. -/
def run : Scoring Law Unit Report Stop Bool
  | .stop v, _, f => total M.replies.items (fun z => answer v z * f ⟨[],v,z⟩)
  | .step u next, p, f => total M.reports.items
      (fun b => rate b * run (next b) (.returned b,p.2) (fun r => f (prepend u b r)))

theorem real : Realizes M run where
  stop := by intros; rfl
  step := by
    intro p _ u next _ f
    rw [run]
    apply congrArg (total M.reports.items)
    funext b
    have h : 0 < M.mass (M.update p u b) := pos b
    rw [dif_pos h]
    rfl

theorem realized_equal (t : Protocol) (leg : M.legal (.source,true) t) :
    M.legal (.source,false) t ∧ run t (.source,true) = run t (.source,false) :=
  realized_scores M menus branches closed comp tests real (.source,true) (.source,false)
    ⟨trivial,trivial,rfl,by funext g; cases g <;> rfl⟩ t leg
end FilterCase
#print axioms FilterCase.realized_equal
#print axioms FilterCase.all_records
#print axioms FilterCase.real
