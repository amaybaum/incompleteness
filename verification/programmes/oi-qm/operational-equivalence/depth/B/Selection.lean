import Connected

namespace Moving
open RingRead Joint

/-! Turn the proposed H selections into explicit sublaws of one common
direct stock. These are initial diagnostic partitions, outside the later
differences-only menu. Prior labels are not retained in the comparison. -/

abbrev Tag := Bool × Bool × Bool

def tags : List Tag :=
  [(false,false,false),(false,false,true),(false,true,false),(false,true,true),
   (true,false,false),(true,false,true),(true,true,false),(true,true,true)]

def load (z : Tag) (s : State) : State :=
  ⟨fun i => if i = 0 then z.2.2 else if i = 11 then s.q 11 else false,
   fun i => if i = 11 then false else if i = 7 then z.1 else
     if i = 9 then z.2.1 else s.p i⟩

theorem stocked (z : Tag) (s : State) : Stock (load z s) := by
  refine ⟨rfl,?_⟩
  intro i i0 i11
  simp [load,i0,i11]

def signal (s : State) : Tag := (s.p 7,s.p 9,s.p 11)

theorem header (z : Tag) (s : State) :
    let r := run 2 (load z s)
    signal r = z ∧ r.q 10 = (z.2.1 ^^ z.2.2) ∧
      (wave r).q 9 = ((z.1 ^^ z.2.1) ^^ z.2.2) := by
  let d := load z s
  have h7 : (wave d).q 7 = z.1 := by
    change ((false ^^ false) ^^ z.1) = z.1
    simp
  have h9 : (wave d).q 9 = z.2.1 := by
    change ((false ^^ false) ^^ z.2.1) = z.2.1
    simp
  have h11 : (wave d).q 11 = z.2.2 := by
    change ((false ^^ z.2.2) ^^ false) = z.2.2
    simp
  have h8 : (run 2 d).q 8 = (z.1 ^^ z.2.1) := by
    change (((wave d).q 7 ^^ (wave d).q 9) ^^ false) = _
    rw [h7,h9]
    simp
  have h10 : (run 2 d).q 10 = (z.2.1 ^^ z.2.2) := by
    change (((wave d).q 9 ^^ (wave d).q 11) ^^ false) = _
    rw [h9,h11]
    simp
  refine ⟨?_, h10, ?_⟩
  · change ((wave d).q 7, (wave d).q 9, (wave d).q 11) = z
    rw [h7,h9,h11]
  · change (((run 2 d).q 8 ^^ (run 2 d).q 10) ^^ (wave d).q 9) = _
    rw [h8,h10,h9]
    exact (by decide : ∀ a b x : Bool, (((a ^^ b) ^^ (b ^^ x)) ^^ b) =
      ((a ^^ b) ^^ x)) z.1 z.2.1 z.2.2

theorem pair_load (z : Tag) (s : State) :
    pair 2 (run 2 (load z s)) = (z.2.2,s.p 0) :=
  delivered _ _ (stocked z s)

/-- Each row carries incident weight. All atoms with the same state are
summed by evaluation, so lists never grant access to a hidden row number. -/
def H (l : List Row) (z : Tag) : Law :=
  ⟨2,l.map (fun r => (run 2 (load z r.1),r.2))⟩

def stock (l : List Row) : List Row :=
  tags.flatMap (fun z => l.map (fun r => (load z r.1,r.2)))

def cut (l : List Row) : Law :=
  ⟨2,tags.flatMap (fun z => (H l z).rows)⟩

theorem bare_cut (l : List Row) :
    (cut l).rows = (stock l).map (fun r => (run 2 r.1,r.2)) := by
  simp only [cut,stock,List.map_flatMap,H,List.map_map,Function.comp_def]

def selectTag (p : Law) (z : Tag) : Law :=
  ⟨p.tick,p.rows.filter (fun r => decide (signal r.1 = z))⟩

theorem only_block (l : List Row) (z k : Tag) :
    ((H l z).rows.filter (fun r => decide (signal r.1 = k))) =
      if z = k then (H l z).rows else [] := by
  by_cases eq : z = k
  · rw [if_pos eq]
    apply List.filter_eq_self.mpr
    intro r hr
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp hr
    exact decide_eq_true ((header z x.1).1.trans eq)
  · rw [if_neg eq]
    apply List.filter_eq_nil_iff.mpr
    intro r hr
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp hr
    simp only [(header z x.1).1,eq,decide_false]
    decide

theorem exact_selection (l : List Row) (z : Tag) :
    selectTag (cut l) z = H l z := by
  have rows : ((cut l).rows.filter (fun r => decide (signal r.1 = z))) = (H l z).rows := by
    simp only [cut,tags,List.flatMap_cons,List.flatMap_nil,List.filter_append,
      List.filter_nil,only_block]
    rcases z with ⟨a,b,x⟩
    cases a <;> cases b <;> cases x <;> simp
  unfold selectTag
  rw [rows]
  rfl

theorem H_mass (l : List Row) (z : Tag) : mass (H l z) = total l Prod.snd := by
  simp only [mass,H,total_map]

theorem H_valid {l : List Row} (ok : Valid l (1/8)) (z : Tag) :
    Valid (H l z).rows (1/8) := by
  refine ⟨(H_mass l z).trans ok.1,?_⟩
  intro r hr
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hr
  exact ok.2 x hx

theorem all_trials {l : List Row} (ok : Valid l (1/8)) : Valid (cut l).rows 1 := by
  have all := valid_flat tags (fun z => (H l z).rows) (fun _ => 1/8) (H_valid ok)
  have one : total tags (fun _ => 1/8) = 1 := by
    simp only [tags,total]
    grind
  rw [one] at all
  exact all

theorem H_cell (l : List Row) (z : Tag) (k : Bits) :
    cell (H l z) k =
      total l (fun r => if k = (z.2.2,r.1.p 0) then r.2 else 0) := by
  simp only [cell,event,H,total_map,pair_load,decide_eq_true_eq]

/-- The seed set here names exactly the eight diagnostic restrictions
and their positive normalizations. It assumes the prior label can be
used for selection and then forgotten. -/
def signalSeed (l : List Row) (p : Law) : Prop :=
  ∃ z, p = selectTag (cut l) z ∨
    ∃ h, p = normalize (selectTag (cut l) z) h

theorem H_reach {l : List Row} (ok : Valid l (1/8)) (z : Tag) :
    Reach (signalSeed l) (H l z) := by
  apply Reach.start
  · exact ⟨z,.inl (exact_selection l z).symm⟩
  · refine ⟨(H_valid ok z).2,?_⟩
    rw [H_mass,ok.1]
    decide +kernel

theorem H_pos {l : List Row} (ok : Valid l (1/8)) (z : Tag) : 0 < mass (H l z) := by
  rw [H_mass,ok.1]
  decide +kernel

def conditional {l : List Row} (ok : Valid l (1/8)) (z : Tag) : Law :=
  normalize (H l z) (H_pos ok z)

theorem conditional_reach {l : List Row} (ok : Valid l (1/8)) (z : Tag) :
    Reach (signalSeed l) (conditional ok z) := by
  apply Reach.start
  · refine ⟨z,.inr ?_⟩
    rw [exact_selection]
    exact ⟨H_pos ok z,rfl⟩
  · constructor
    · intro r hr
      obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hr
      exact div_pos ((H_valid ok z).2 x hx) (H_pos ok z)
    · unfold conditional
      rw [normal_mass]
      exact Rat.le_refl

/-- For each fixed X, varying either old p7 or p9 has no effect on the
entire subsequent diagnostic record. This statement covers incident
weights and conditional laws separately. -/
theorem H_records {l : List Row} (ok : Valid l (1/8)) (z k : Tag)
    (sameX : z.2.2 = k.2.2) (t : Protocol) :
    let m := model (signalSeed l)
    records m t (H l z) = records m t (H l k) ∧
    records m t (conditional ok z) = records m t (conditional ok k) ∧
    direct t (H l z) = direct t (H l k) ∧
    direct t (conditional ok z) = direct t (conditional ok k) := by
  have eq (x : Bits) : cell (H l z) x = cell (H l k) x := by
    rw [H_cell,H_cell,sameX]
  have eq' (x : Bits) : cell (conditional ok z) x = cell (conditional ok k) x := by
    unfold conditional cell
    rw [normal_event,normal_event,H_mass,H_mass]
    exact congrArg (fun r => r / total l Prod.snd) (eq x)
  have a := H_reach ok z
  have b := H_reach ok k
  have c := conditional_reach ok z
  have d := conditional_reach ok k
  exact ⟨(difference_records _ a b rfl eq t).1,(difference_records _ c d rfl eq' t).1,
    direct_agreement _ a b rfl eq t,direct_agreement _ c d rfl eq' t⟩

/-- A diagnostic of an individual slot or a later native write,
outside the moving-pair comparison. -/
def outside (p : Law) (g : State → Bool) : Rat :=
  total p.rows (fun r => if g r.1 then r.2 else 0)

theorem fixed_slot {l : List Row} (ok : Valid l (1/8)) (z : Tag)
    (g : State → Bool) (v : Bool) (fixed : ∀ s, g (run 2 (load z s)) = v) :
    outside (H l z) g = if v then 1/8 else 0 := by
  simp only [outside,H,total_map,fixed]
  cases v
  · exact total_zero _
  · exact ok.1

abbrev h000 : Tag := (false,false,false)
abbrev h100 : Tag := (true,false,false)
abbrev h010 : Tag := (false,true,false)
abbrev h001 : Tag := (false,false,true)

theorem lost_and_returned {l : List Row} (ok : Valid l (1/8)) :
    outside (H l h000) (fun s => s.p 7) = 0 ∧
    outside (H l h100) (fun s => s.p 7) = 1/8 ∧
    outside (H l h000) (fun s => (wave s).q 9) = 0 ∧
    outside (H l h100) (fun s => (wave s).q 9) = 1/8 ∧
    outside (H l h000) (fun s => s.q 10) = 0 ∧
    outside (H l h010) (fun s => s.q 10) = 1/8 := by
  exact ⟨fixed_slot ok h000 _ false (fun s => congrArg Prod.fst (header h000 s).1),
    fixed_slot ok h100 _ true (fun s => congrArg Prod.fst (header h100 s).1),
    fixed_slot ok h000 _ false (fun s => (header h000 s).2.2),
    fixed_slot ok h100 _ true (fun s => (header h100 s).2.2),
    fixed_slot ok h000 _ false (fun s => (header h000 s).2.1),
    fixed_slot ok h010 _ true (fun s => (header h010 s).2.1)⟩

theorem retained {l : List Row} (ok : Valid l (1/8)) :
    read (H l h000) .first (true,false) = 0 ∧
    read (H l h001) .first (true,false) = 1/8 := by
  simp only [read,event,H,total_map,pair_load,h000,h001,expose,decide_eq_true_eq]
  simp [total_zero,ok.1]

end Moving

#print axioms Moving.header
#print axioms Moving.bare_cut
#print axioms Moving.exact_selection
#print axioms Moving.all_trials
#print axioms Moving.H_records
#print axioms Moving.lost_and_returned
#print axioms Moving.retained
