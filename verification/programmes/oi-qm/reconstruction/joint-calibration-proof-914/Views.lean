import Installation

/-!
# Exact records, ignorance and the two sectors

Specialize the full-support record criterion of MeasRec and RecordUse
to attempts indexed by both labels. Prior ignorance is a separate test.
-/

namespace A3

def symbols : List K := [0, 1, 2, 3, 4]

theorem mem_symbols : ∀ x : K, x ∈ symbols := by decide

private theorem mapped_perm {f : K → K} (h : Injective f) (l r : List K)
    (hn : l.Nodup) (hs : ∀ a ∈ l, f a ∈ r) (hl : l.length = r.length) :
    (l.map f).Perm r := by
  induction l generalizing r with
  | nil =>
    have hr : r = [] := List.eq_nil_of_length_eq_zero hl.symm
    rw [hr]
    exact .nil
  | cons a l ih =>
    have ha := hs a List.mem_cons_self
    obtain ⟨ha', hn'⟩ := List.nodup_cons.mp hn
    have hc : ∀ b ∈ l, f b ∈ r.erase (f a) := by
      intro b hb
      have ne : f b ≠ f a := fun e => ha' (h e ▸ hb)
      exact (List.mem_erase_of_ne ne).mpr (hs b (List.mem_cons_of_mem _ hb))
    have len : l.length = (r.erase (f a)).length := by
      rw [List.length_erase_of_mem ha, ← hl, List.length_cons, Nat.add_sub_cancel]
    rw [List.map_cons]
    apply ((ih _ hn' hc len).cons (f a)).trans
    obtain ⟨l₁, l₂, _, e, e'⟩ := List.exists_erase_eq ha
    rw [e', e]
    exact List.perm_middle.symm

theorem perm_symbols {f : K → K} (h : Injective f) : (symbols.map f).Perm symbols :=
  mapped_perm h _ _ (by decide) (fun _ _ => mem_symbols _) rfl

theorem bij_of_inj {f : K → K} (h : Injective f) : Bij f := by
  refine ⟨h, ?_⟩
  intro y
  obtain ⟨x, _, he⟩ := List.mem_map.mp ((perm_symbols h).mem_iff.mpr (mem_symbols y))
  exact ⟨x, he⟩

theorem reads_iff (v : K → K → Pair) (q : K → K → K) :
    Reads v q ↔ ∀ x y x' y', v x y = v x' y' → q x y = q x' y' := by
  classical
  constructor
  · rintro ⟨d, hd⟩ x y x' y' eq
    exact (hd x y).symm.trans ((congrArg d eq).trans (hd x' y'))
  · intro h
    let seen := fun p => ∃ a : K × K, v a.1 a.2 = p
    refine ⟨fun p => if hit : seen p then q hit.choose.1 hit.choose.2 else 0, ?_⟩
    intro x y
    have ht : seen (v x y) := ⟨(x,y), rfl⟩
    simp only [dif_pos ht]
    exact h _ _ _ _ ht.choose_spec

theorem R_iff (c : Cal) (i : Site) (t : Nat) (q : K → K → K) :
    R c i t q ↔
      ∀ x y x' y', V c i t x y = V c i t x' y' → q x y = q x' y' :=
  reads_iff _ _

/-- At fixed other label, the five target values have mass 1/5.
    For singleton events target=x and history=z, independence after
    clearing the denominator 25 is five times the joint count equal
    to the history count. The target count is one. -/
noncomputable def indicator (p : Prop) : Nat := by
  classical
  exact if p then 1 else 0

def Independent {α : Type} (f : K → α) : Prop :=
  ∀ x z, 5 * indicator (f x = z) =
    indicator (f 0 = z) + indicator (f 1 = z) + indicator (f 2 = z) +
    indicator (f 3 = z) + indicator (f 4 = z)

theorem independent_iff {α : Type} (f : K → α) :
    Independent f ↔ ∀ x x', f x = f x' := by
  classical
  constructor
  · intro hyp x x'
    have he := (hyp x (f x')).trans (hyp x' (f x')).symm
    by_cases hh : f x = f x'
    · exact hh
    · simp [indicator, hh] at he
  · intro hyp x z
    rw [hyp 0 x, hyp 1 x, hyp 2 x, hyp 3 x, hyp 4 x]
    omega

theorem prefix_X (c : Cal) (s : Nat) :
    I_X c s ↔ ∀ y, Independent (fun x => L c s x y) :=
  forall_congr' (fun _ => (independent_iff _).symm)

theorem prefix_Y (c : Cal) (s : Nat) :
    I_Y c s ↔ ∀ x, Independent (L c s x) :=
  forall_congr' (fun _ => (independent_iff _).symm)

/-- An entire sector agrees. At color b the sector supplies the current,
    and at the other color it supplies the lag. -/
def Agree (b : Bool) (v w : Slice) : Prop :=
  (∀ i, color i = b → (v i).1 = (w i).1) ∧
  (∀ i, color i = !b → (v i).2 = (w i).2)

theorem agree_step (b : Bool) (v w : Slice) (h : Agree b v w) :
    Agree (!b) (step v) (step w) := by
  constructor
  · intro i hi
    have ht : total (fun j => (v j).1) (neighbors i) =
        total (fun j => (w j).1) (neighbors i) := by
      rw [sum_eq, sum_eq]
      apply congrArg List.sum
      apply List.map_congr_left
      intro j hj
      exact h.1 j (by rw [bipartite i j hj, hi, Bool.not_not])
    unfold step
    rw [ht, h.2 i hi]
  · intro i hi
    rw [Bool.not_not] at hi
    exact h.1 i hi

def phase (b : Bool) : Nat → Bool
  | 0 => b
  | t + 1 => !phase b t

theorem agree_trace (b : Bool) (c c' : Cal) (x y x' y' : K)
    (h : Agree b (initial c x y) (initial c' x' y')) (t : Nat) :
    Agree (phase b t) (trace c x y t) (trace c' x' y' t) := by
  induction t with
  | zero => exact h
  | succ t ih => exact agree_step _ _ _ ih

theorem opposite (c : Cal) (x y x' y' : K) (t : Nat) :
    Agree (phase true t) (trace c x y t) (trace c x' y' t) := by
  apply agree_trace
  constructor <;> intro i <;> cases i <;> intro hi <;> first | rfl | contradiction

/-- Pick the slot opposite the sector seeded by the color-one currents. -/
def slot (i : Site) (t : Nat) (p : Pair) : K :=
  if color i = phase true t then p.2 else p.1

theorem V_eq_iff (c : Cal) (i : Site) (t : Nat) (x y x' y' : K) :
    V c i t x y = V c i t x' y' ↔
      slot i t (V c i t x y) = slot i t (V c i t x' y') := by
  refine ⟨congrArg _, ?_⟩
  have h := opposite c x y x' y' t
  intro e
  by_cases hc : color i = phase true t
  · simp only [slot, if_pos hc] at e
    exact Prod.ext (h.1 i hc) e
  · simp only [slot, if_neg hc] at e
    have h' : color i = !phase true t := by
      revert hc
      cases color i <;> cases phase true t <;> decide
    exact Prod.ext e (h.2 i h')

/-- Full target range is needed only for saturation of a single slot. -/
theorem R_iff_slot (c : Cal) (i : Site) (t : Nat) (q : K → K → K)
    (full : ∀ z, ∃ x y, q x y = z) :
    R c i t q ↔ ∃ l, Bij l ∧ ∀ x y, slot i t (V c i t x y) = l (q x y) := by
  rw [R_iff]
  constructor
  · intro h
    let a := fun z => (full z).choose
    let b := fun z => (full z).choose_spec.choose
    have eq : ∀ z, q (a z) (b z) = z := fun z => (full z).choose_spec.choose_spec
    let l := fun z => slot i t (V c i t (a z) (b z))
    have hl : Bij l := by
      apply bij_of_inj
      intro z z' e
      exact (eq z).symm.trans ((h _ _ _ _ ((V_eq_iff c i t _ _ _ _).mpr e)).trans (eq z'))
    refine ⟨l, hl, ?_⟩
    intro x y
    obtain ⟨z, hz⟩ := hl.2 (slot i t (V c i t x y))
    have e := h (a z) (b z) x y ((V_eq_iff _ _ _ _ _ _ _).mpr hz)
    rw [← e, eq]
    exact hz.symm
  · rintro ⟨l, hl, e⟩ x y x' y' hv
    exact hl.1 ((e x y).symm.trans
      (((V_eq_iff _ _ _ _ _ _ _).mp hv).trans (e x' y')))

/-- Apply the full-slot criterion when the signal depends on x alone. -/
theorem R_X_iff (c : Cal) (i : Site) (t : Nat) (l : K → K)
    (he : ∀ x y, slot i t (V c i t x y) = l x) :
    R c i t X ↔ Bij l := by
  rw [R_iff_slot c i t X (fun z => ⟨z, 0, rfl⟩)]
  constructor
  · rintro ⟨l', hb, eq⟩
    have same : l = l' := funext fun x => (he x 0).symm.trans (eq x 0)
    exact same.symm ▸ hb
  · exact fun hb => ⟨l, hb, he⟩

theorem sub_right : ∀ a b c : K, a - c = b - c ↔ a = b := by decide
theorem sub_left : ∀ a b c : K, a - b = a - c ↔ b = c := by decide

theorem Nine.h_bij (n : Nine) : Bij n.h := by
  apply bij_of_inj
  intro x x' hh
  simpa only [Nine.h, Nine.P₂, Nine.r, sub_right, g_eq_iff, add_right] using hh

theorem Nine.f_bij (n : Nine) : Bij n.f := by
  apply bij_of_inj
  intro x x' hf
  simpa only [Nine.f, Nine.Q₂, Nine.s, sub_right, g_eq_iff, add_right] using hf

/-- These identities unfold the entire trace up to each indicated site
    and cut. No value in the opposite sector has been fixed to zero. -/
theorem cur_H3 (c : Cal) (x y : K) : cur c .H 3 x y = (extract c).h x := rfl
theorem cur_F3 (c : Cal) (x y : K) : cur c .F 3 x y = (extract c).f x := rfl
theorem cur_H5 (c : Cal) (x y : K) : cur c .H 5 x y = (extract c).j x := rfl
theorem cur_F5 (c : Cal) (x y : K) : cur c .F 5 x y = (extract c).B x := rfl
theorem cur_H7 (c : Cal) (x y : K) : cur c .H 7 x y = (extract c).H₇ x := rfl

/-- The actuator expression with the exact parentheses of the update. -/
def Nine.raw (n : Nine) (x t : K) : K :=
  g (n.A x + (g (n.B x + (g (n.e x + t) - n.D)) - n.e x)) - n.B x

theorem cur_F7_raw (c : Cal) (x y : K) :
    cur c .F 7 x y = (extract c).raw x (η c y) := rfl

theorem R_H3_iff (c : Cal) : R c .H 3 X ↔ Bij (extract c).h :=
  R_X_iff _ _ _ _ (cur_H3 c)
theorem R_F3_iff (c : Cal) : R c .F 3 X ↔ Bij (extract c).f :=
  R_X_iff _ _ _ _ (cur_F3 c)
theorem R_H4_iff (c : Cal) : R c .H 4 X ↔ Bij (extract c).h :=
  R_X_iff _ _ _ _ (cur_H3 c)
theorem R_H5_iff (c : Cal) : R c .H 5 X ↔ Bij (extract c).j :=
  R_X_iff _ _ _ _ (cur_H5 c)
theorem R_H6_iff (c : Cal) : R c .H 6 X ↔ Bij (extract c).j :=
  R_X_iff _ _ _ _ (cur_H5 c)
theorem R_H7_iff (c : Cal) : R c .H 7 X ↔ Bij (extract c).H₇ :=
  R_X_iff _ _ _ _ (cur_H7 c)

theorem ignorant_X (c : Cal) : I_X c 3 := by
  intro y x x'
  funext t
  unfold L
  have cut : t.val = 0 ∨ t.val = 1 ∨ t.val = 2 := by omega
  rcases cut with (e | e | e) <;> rw [e] <;>
    exact Prod.ext ((V_eq_iff _ _ _ _ _ _ _).mpr rfl) ((V_eq_iff _ _ _ _ _ _ _).mpr rfl)

theorem ignorant_Y (c : Cal) : I_Y c 7 := by
  intro x y y'
  funext t
  unfold L
  have cut : t.val = 0 ∨ t.val = 1 ∨ t.val = 2 ∨ t.val = 3 ∨
      t.val = 4 ∨ t.val = 5 ∨ t.val = 6 := by omega
  have h := (cur_H3 c x y).trans (cur_H3 c x y').symm
  have f := (cur_F3 c x y).trans (cur_F3 c x y').symm
  have j := (cur_H5 c x y).trans (cur_H5 c x y').symm
  have b := (cur_F5 c x y).trans (cur_F5 c x y').symm
  rcases cut with (e | e | e | e | e | e | e) <;> rw [e] <;>
    refine Prod.ext ((V_eq_iff _ _ _ _ _ _ _).mpr ?_) ((V_eq_iff _ _ _ _ _ _ _).mpr ?_)
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · exact h
  · exact f
  · exact h
  · exact f
  · exact j
  · exact b
  · exact j
  · exact b

theorem first_reads (c : Cal) : P c :=
  ⟨ignorant_X c, (R_H3_iff c).mpr (extract c).h_bij, (R_F3_iff c).mpr (extract c).f_bij⟩

theorem t2 (c : Cal) : I_X c 3 ∧ I_Y c 7 ∧ P c :=
  ⟨ignorant_X c, ignorant_Y c, first_reads c⟩

/- Semantic controls, independent of the installation verdict. -/

theorem pooled_collision :
    (∀ x, ∃ d : Pair → K, ∀ y, d (x + y, 0) = y) ∧
    ¬ Reads (fun x y => (x + y, 0)) Y' := by
  refine ⟨fun x => ⟨fun p => p.1 - x, fun y => ?_⟩, ?_⟩
  · exact (congrArg (fun t => t - x) (add_comm x y)).trans (add_sub y x)
  · intro h
    exact (by decide : (1 : K) ≠ 0) ((reads_iff _ _).mp h 0 1 1 0 rfl)

theorem lag_only : Reads (fun x _ => (0, x)) X := ⟨Prod.snd, fun _ _ => rfl⟩

def leak (x : K) (t : Fin 2) : Pair × Pair :=
  if t.val = 0 then ((x, 0), (0, 0)) else ((0, 0), (0, 0))

theorem early_leak : (∀ x x', leak x 1 = leak x' 1) ∧ ¬ Independent leak := by
  refine ⟨fun _ _ => rfl, ?_⟩
  intro hi
  have he := congrFun ((independent_iff _).mp hi 0 1) 0
  exact (by decide : leak 0 0 ≠ leak 1 0) he

#print axioms mem_symbols
#print axioms mapped_perm
#print axioms perm_symbols
#print axioms bij_of_inj
#print axioms reads_iff
#print axioms R_iff
#print axioms independent_iff
#print axioms prefix_X
#print axioms prefix_Y
#print axioms agree_step
#print axioms agree_trace
#print axioms opposite
#print axioms V_eq_iff
#print axioms R_iff_slot
#print axioms R_X_iff
#print axioms sub_right
#print axioms sub_left
#print axioms Nine.h_bij
#print axioms Nine.f_bij
#print axioms cur_H3
#print axioms cur_F3
#print axioms cur_H5
#print axioms cur_F5
#print axioms cur_H7
#print axioms cur_F7_raw
#print axioms R_H3_iff
#print axioms R_F3_iff
#print axioms R_H4_iff
#print axioms R_H5_iff
#print axioms R_H6_iff
#print axioms R_H7_iff
#print axioms ignorant_X
#print axioms ignorant_Y
#print axioms first_reads
#print axioms t2
#print axioms pooled_collision
#print axioms lag_only
#print axioms early_leak

end A3
