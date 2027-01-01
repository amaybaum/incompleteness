import Selection

namespace Moving
open RingRead Joint

/-! The 13 direct bits are the three tags and ten remaining fair bits.
This construction avoids evaluating a large list in the kernel. -/

def cube : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (cube n).map (false :: ·) ++ (cube n).map (true :: ·)

def twice : Nat → Rat → Rat
  | 0, x => x
  | n+1, x => twice n x + twice n x

theorem cube_length (n : Nat) : (cube n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [cube,List.length_append,List.length_map,List.length_map,ih,Nat.pow_succ,Nat.mul_two]

theorem cube_sum (n : Nat) (x : Rat) :
    total (cube n) (fun _ => x) = twice n x := by
  induction n with
  | zero => exact Rat.add_zero x
  | succ n ih => rw [cube,total_append,total_map,total_map,ih,twice]

/-- Remaining bits use positions 0,1 for p0,q11, 2–7 for p1 through p6,
8 for p8, and 9 for p10. All other entries are overwritten by load. -/
def decode (v : List Bool) : State :=
  ⟨fun _ => v[1]?.getD false,
   fun i => if i = 0 then v.headD false else
     if i = 8 then v[8]?.getD false else
     if i = 10 then v[9]?.getD false else v[i.val+1]?.getD false⟩

def fair : List Row := (cube 10).map (fun v => (decode v,1/8192))

theorem count : fair.length = 1024 ∧ (stock fair).length = 8192 := by
  have len : fair.length = 1024 := by
    rw [fair,List.length_map,cube_length]
  refine ⟨len,?_⟩
  simp only [stock,tags,List.flatMap_cons,List.flatMap_nil,List.length_append,
    List.length_map,List.length_nil,len]

theorem fair_valid : Valid fair (1/8) := by
  constructor
  · rw [fair,total_map]
    change total (cube 10) (fun _ => 1/8192) = 1/8
    rw [cube_sum]
    simp only [twice]
    grind
  · intro r hr
    obtain ⟨v,_,rfl⟩ := List.mem_map.mp hr
    exact (by decide +kernel : (0:Rat) ≤ 1/8192)

theorem fair_total : Valid (cut fair).rows 1 := all_trials fair_valid

theorem head_sum (n : Nat) (y : Bool) (x : Rat) :
    total (cube (n+1)) (fun v => if y = v.headD false then x else 0) = twice n x := by
  rw [cube,total_append,total_map,total_map]
  cases y <;> simp [total_zero,cube_sum,Rat.zero_add,Rat.add_zero]
  all_goals
    induction n with
    | zero => rfl
    | succ n ih => rw [twice,ih,Rat.zero_add]

theorem half_block : twice 9 (1/8192) = 1/16 := by
  simp only [twice]
  grind

theorem fair_cell (z : Tag) (k : Bits) :
    cell (H fair z) k = if k.1 = z.2.2 then 1/16 else 0 := by
  rw [H_cell,fair,total_map]
  change total (cube 10) (fun v =>
    if k = (z.2.2,v.headD false) then 1/8192 else 0) = _
  rcases k with ⟨x,y⟩
  by_cases eq : x = z.2.2
  · simp only [Prod.mk.injEq,eq,true_and,if_true]
    exact (head_sum 9 y _).trans half_block
  · simp only [Prod.mk.injEq,eq,false_and,if_false,total_zero]

theorem fair_conditional_cell (z : Tag) (k : Bits) :
    cell (conditional fair_valid z) k = if k.1 = z.2.2 then 1/2 else 0 := by
  unfold cell conditional
  rw [normal_event,H_mass,fair_valid.1]
  change cell (H fair z) k / (1/8) = _
  rw [fair_cell]
  split <;> grind

/-- Adaptive use is nonvacuous. Either second-bit result occurs with
positive weight in every block and determines the surviving pair. -/
theorem fair_branch (z : Tag) (y : Bool) :
    mass (update (H fair z) .second (false,y)) = 1/16 ∧
    mass (update (conditional fair_valid z) .second (false,y)) = 1/2 := by
  have f : read (H fair z) .second (false,y) = 1/16 := by
    simp only [read,event,H,total_map,pair_load,expose,decide_eq_true_eq,
      Prod.mk.injEq,true_and,fair]
    exact (head_sum 9 y _).trans half_block
  rw [read_mass,read_mass,f]
  refine ⟨rfl,?_⟩
  unfold read conditional
  rw [normal_event,H_mass,fair_valid.1]
  change read (H fair z) .second (false,y) / (1/8) = _
  rw [f]
  grind

theorem fair_comparison (t : Protocol) :
    let m := model (signalSeed fair)
    records m t (H fair h000) = records m t (H fair h100) ∧
    records m t (conditional fair_valid h000) =
      records m t (conditional fair_valid h100) ∧
    direct t (H fair h000) = direct t (H fair h100) ∧
    direct t (conditional fair_valid h000) = direct t (conditional fair_valid h100) :=
  H_records fair_valid h000 h100 rfl t

end Moving
#print axioms Moving.count
#print axioms Moving.fair_valid
#print axioms Moving.fair_total
#print axioms Moving.fair_cell
#print axioms Moving.fair_conditional_cell
#print axioms Moving.fair_branch
#print axioms Moving.fair_comparison

namespace Moving
open RingRead Joint

theorem branch_cell (p : Law) (u : Mode) (b z : Bits) :
    cell (update p u b) z = if b = expose u z then cell p z else 0 := by
  unfold cell
  rw [pull]
  by_cases yes : b = expose u z
  · rw [if_pos yes]
    unfold event
    apply congrArg (total p.rows)
    funext r
    by_cases eq : z = pair p.tick r.1
    · simp [← eq,yes]
    · simp [eq]
  · rw [if_neg yes]
    unfold event
    refine Eq.trans ?_ (total_zero p.rows)
    apply congrArg (total p.rows)
    funext r
    by_cases eq : z = pair p.tick r.1
    · simp [← eq,yes]
    · simp [eq]

theorem selected_pair (z : Tag) (y : Bool) (k : Bits)
    (pos : 0 < mass (update (H fair z) .second (false,y))) :
    cell (normalize (update (H fair z) .second (false,y)) pos) k =
      if k = (z.2.2,y) then 1 else 0 := by
  unfold cell
  rw [normal_event]
  change cell (update (H fair z) .second (false,y)) k / _ = _
  rw [branch_cell,fair_cell,(fair_branch z y).1]
  rcases k with ⟨i,j⟩
  simp only [expose,Prod.mk.injEq,true_and]
  split <;> split <;> grind

/-- A single terminal pooled read recovers all cells from any fixed
common tick. No assumption about a mixer or point preparations. -/
theorem iff_cells (seed : Law → Prop) {p q : Law}
    (hp : Reach seed p) (hq : Reach seed q) (clock : p.tick = q.tick) :
    (∀ t, records (model seed) t p = records (model seed) t q) ↔
    ∀ z, cell p z = cell q z := by
  constructor
  · intro eq z
    change (model seed).read p .both z = (model seed).read q .both z
    rw [← recover_terminal,← recover_terminal,eq (.stop .both)]
  · exact fun h t => (difference_records seed hp hq clock h t).1

end Moving

#print axioms Moving.branch_cell
#print axioms Moving.selected_pair
#print axioms Moving.iff_cells
#print axioms Moving.expand
#print axioms Moving.pull
#print axioms Moving.menus
#print axioms Moving.composition
#print axioms Moving.coverage
#print axioms Moving.actual_score
#print axioms Moving.stocked
#print axioms Moving.conditional_reach
