import Std

namespace LocalFanIn

variable {Site Rec : Type}

theorem propagate_radius (distance : Site → Site → Nat) (changed : Nat → Site → Prop)
    (seed : Site) (diagonal : distance seed seed=0)
    (triangle : ∀ p q r, distance p r ≤ distance p q + distance q r)
    (start : ∀ p, changed 0 p → p=seed)
    (local_step : ∀ t p, changed (t+1) p → ∃ q, distance q p≤1 ∧ changed t q) :
    ∀ t p, changed t p → distance seed p≤t := by
  intro t
  induction t with
  | zero =>
    intro p h
    rw [start p h,diagonal]
    omega
  | succ t ih =>
    intro p h
    obtain ⟨q,edge,hq⟩ := local_step t p h
    have radius := ih q hq
    have hpath := triangle seed q p
    omega

theorem common_receiver_bound (distance : Site → Site → Nat)
    (symmetry : ∀ p q, distance p q = distance q p)
    (triangle : ∀ p q r, distance p r ≤ distance p q + distance q r)
    {left right receiver : Site} {elapsed : Nat}
    (first : distance left receiver≤elapsed) (second : distance right receiver≤elapsed) :
    distance left right ≤ 2*elapsed := by
  have path := triangle left receiver right
  rw [symmetry receiver right] at path
  omega

theorem two_sources_after_two (distance : Site → Site → Nat)
    (symmetry : ∀ p q, distance p q = distance q p)
    (triangle : ∀ p q r, distance p r ≤ distance p q + distance q r)
    {left right receiver : Site} {elapsed : Nat}
    (spacing : distance left right=4)
    (first : distance left receiver≤elapsed) (second : distance right receiver≤elapsed) :
    2≤elapsed := by
  have bound := common_receiver_bound distance symmetry triangle first second
  omega

theorem two_latches_by_tick_five (distance : Site → Site → Nat)
    (symmetry : ∀ p q, distance p q = distance q p)
    (triangle : ∀ p q r, distance p r ≤ distance p q + distance q r)
    {left right receiver : Site} {elapsed : Nat}
    (spacing : distance left right=6)
    (first : distance left receiver≤elapsed) (second : distance right receiver≤elapsed) :
    5≤2+elapsed := by
  have bound := common_receiver_bound distance symmetry triangle first second
  omega

def absolute (x : Int) : Int := if 0≤x then x else -x
def axialDistance (axis x y z : Int) : Int := absolute (x-axis)+absolute y+absolute z

theorem absolute_bounds (x : Int) : x≤absolute x ∧ -x≤absolute x ∧ 0≤absolute x := by
  unfold absolute
  split <;> omega

theorem unique_radius_two_intersection {x y z : Int}
    (left : axialDistance (-2) x y z≤2) (right : axialDistance 2 x y z≤2) :
    x=0 ∧ y=0 ∧ z=0 := by
  have a := (absolute_bounds (x-(-2))).1
  have b := (absolute_bounds (x-2)).2.1
  have c := absolute_bounds y
  have d := absolute_bounds z
  unfold axialDistance at left right
  omega

def selected (setting : Bool) (input : Bool × Bool) : Bool :=
  if setting then input.1 else input.2
def omitted (setting : Bool) (input : Bool × Bool) : Bool :=
  if setting then input.2 else input.1

theorem omitted_from_selected_fails (setting : Bool) :
    ∃ a b : Bool × Bool, selected setting a = selected setting b ∧ omitted setting a ≠ omitted setting b := by
  cases setting
  · exact ⟨(false,false),(true,false),by decide⟩
  · exact ⟨(false,false),(false,true),by decide⟩

theorem held_record_cannot_decode (read : Bool → Bool → Rec) (setting : Bool) :
    ∃ a b : Bool × Bool, read setting (selected setting a) = read setting (selected setting b) ∧
      omitted setting a ≠ omitted setting b := by
  obtain ⟨a,b,eq,ne⟩ := omitted_from_selected_fails setting
  exact ⟨a,b,congrArg (read setting) eq,ne⟩

theorem one_fixed_latch_cannot_decode_both (tap : Bool) :
    ¬ ∃ decode : Bool → Bool → Bool → Bool,
      ∀ setting input, decode setting (selected setting input) (selected tap input) = omitted setting input := by
  intro available
  obtain ⟨decode,all⟩ := available
  obtain ⟨a,b,eq,ne⟩ := omitted_from_selected_fails tap
  have d1 := all tap a
  have d2 := all tap b
  rw [eq,d2] at d1
  exact ne d1.symm

theorem switched_latch_recovers (setting : Bool) (input : Bool × Bool) :
    selected (!setting) input = omitted setting input := by
  cases setting <;> rfl

theorem two_latches_recover (setting : Bool) (input : Bool × Bool) :
    selected setting (selected true input, selected false input) = selected setting input ∧
    omitted setting (selected true input, selected false input) = omitted setting input := by
  cases setting <;> exact ⟨rfl,rfl⟩

def labels : List (Bool × Bool) := [(false,false),(false,true),(true,false),(true,true)]
def columnMaximum (read : Bool × Bool → Bool × Bool) (cell : Bool × Bool) : Nat :=
  if labels.any (fun input => read input == cell) then 1 else 0
def namingMass (read : Bool × Bool → Bool × Bool) : Nat := (labels.map (columnMaximum read)).sum

theorem selected_namingMass (setting : Bool) :
    namingMass (fun input => (selected setting input,false))=2 := by
  cases setting <;> decide

theorem both_latches_namingMass :
    namingMass (fun input => (selected true input,selected false input))=4 := by
  decide

#check propagate_radius
#print axioms propagate_radius
#check common_receiver_bound
#print axioms common_receiver_bound
#check two_sources_after_two
#print axioms two_sources_after_two
#check two_latches_by_tick_five
#print axioms two_latches_by_tick_five
#check absolute
#print axioms absolute
#check axialDistance
#print axioms axialDistance
#check absolute_bounds
#print axioms absolute_bounds
#check unique_radius_two_intersection
#print axioms unique_radius_two_intersection
#check selected
#print axioms selected
#check omitted
#print axioms omitted
#check omitted_from_selected_fails
#print axioms omitted_from_selected_fails
#check held_record_cannot_decode
#print axioms held_record_cannot_decode
#check one_fixed_latch_cannot_decode_both
#print axioms one_fixed_latch_cannot_decode_both
#check switched_latch_recovers
#print axioms switched_latch_recovers
#check two_latches_recover
#print axioms two_latches_recover
#check labels
#print axioms labels
#check columnMaximum
#print axioms columnMaximum
#check namingMass
#print axioms namingMass
#check selected_namingMass
#print axioms selected_namingMass
#check both_latches_namingMass
#print axioms both_latches_namingMass

end LocalFanIn
