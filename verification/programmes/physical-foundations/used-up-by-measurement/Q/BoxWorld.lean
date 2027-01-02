import BoxA
import BoxB
import BoxC
import BoxD
/-! **Capacity and half-step do not limit one pair.**  A world with all the conditions of #2150 (repeatable, open, order-free, capacity 4 for tests of
every length, exact half-step) in which one preparation has all four comparisons of a Bell test certain, with Bell value 4.
420 preparations; the table is made by genbox.py, everything used about it is decided by the kernel. -/
namespace Q.Box
open HD Q
theorem bb : ∀ b : Bool, b ∈ [false, true] := by decide
theorem A1 (s : Fin 420) : c1 s = true := al_spec ok1 s s.2
theorem A2 (s : Fin 420) : c2 s = true := by
  have hs := s.2
  by_cases a : s.1 < 105
  · simpa using al_spec ok2A s a
  by_cases b : s.1 < 210
  · have := al_spec ok2B (s - 105) (by omega); rwa [show 105 * 1 + (s.1 - 105) = s by omega] at this
  by_cases c : s.1 < 315
  · have := al_spec ok2C (s - 210) (by omega); rwa [show 105 * 2 + (s.1 - 210) = s by omega] at this
  · have := al_spec ok2D (s - 315) (by omega); rwa [show 105 * 3 + (s.1 - 315) = s by omega] at this
abbrev ent (s : Nat) (q : Two) (a : Bool) : Nat := en (row s) (ix q) (b2 a)
theorem A1q (s : Fin 420) (q : Two) : (ent s q false ≠ 511 ∨ ent s q true ≠ 511) ∧ ∀ a, ent s q a = 511 ∨
    (ent s q a < 420 ∧ ent (ent s q a) q (!a) = 511 ∧ ent (ent s q a) q a = ent s q a) := by
  have h := A1 s; simp only [c1, Bool.and_eq_true] at h
  have h := List.all_eq_true.mp h.2 q (qs_all q); simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne] at h
  refine ⟨h.1, fun a => ?_⟩
  have := List.all_eq_true.mp h.2 a (bb a)
  simpa only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq, and_assoc] using this
theorem lt (s : Fin 420) (q a) (h : ent s q a ≠ 511) : ent s q a < 420 := (((A1q s q).2 a).resolve_left h).1
def nx (s : Fin 420) (q : Two) (a : Bool) : Fin 420 := if h : ent s q a ≠ 511 then ⟨ent s q a, lt s q a h⟩ else s
theorem nxv {s : Fin 420} {q a} (h : ent s q a ≠ 511) : (nx s q a).1 = ent s q a := by simp [nx, h]
theorem A2q (s : Fin 420) (p q : Two) (a b : Bool) (h : ent s p a ≠ 511) :
    (om2 p q = true → ent (ent s p a) q b ≠ 511) ∧ (om2 p q = false → ent (ent s p a) q b = 511 ∨
      ((Good p q → done (ent (ent s p a) q b) = true) ∧ ent s q b ≠ 511 ∧ ent (ent s q b) p a = ent (ent s p a) q b)) := by
  have k := A2 s; simp only [c2] at k
  have k := List.all_eq_true.mp (List.all_eq_true.mp k p (qs_all p)) a (bb a)
  simp only [Bool.or_eq_true, beq_iff_eq] at k
  have k := List.all_eq_true.mp (k.resolve_left h) q (qs_all q)
  constructor
  · intro o; rw [if_pos o] at k; simp only [Bool.and_eq_true, bne_iff_ne] at k; cases b; exacts [k.1, k.2]
  · intro o; rw [if_neg (by simp [o])] at k
    have k := List.all_eq_true.mp k b (bb b)
    simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, Bool.not_eq_true', decide_eq_false_iff_not] at k
    rcases k with k | ⟨k1, k2, k3⟩
    · exact .inl k
    · exact .inr ⟨fun g => k1.resolve_left (fun n => n g), k2, k3⟩
/-- the world of the table -/
def BW : World Two om2 where
  P := Fin 420
  poss s q a := ent s q a ≠ 511
  next := nx
  ans s q := by rcases (A1q s q).1 with h | h; exacts [⟨_, h⟩, ⟨_, h⟩]
  rep s q a b h k := by
    rw [nxv h] at k
    have := (((A1q s q).2 a).resolve_left h).2.1
    by_contra ne
    have e : b = !a := by cases a <;> cases b <;> simp_all
    rw [e] at k; exact k this
  opn s p q a b o h := by rw [nxv h]; exact (A2q s p q a b h).1 o
  comm s p q a b o h k := by
    have k' := k; rw [nxv h] at k'
    obtain ⟨-, k2, k3⟩ := ((A2q s p q a b h).2 o).resolve_left k'
    have k4 : ent (nx s q b) p a ≠ 511 := by rw [nxv k2, k3]; exact k'
    exact ⟨k2, k4, Fin.ext (by rw [nxv k, nxv k4, nxv h, nxv k2, k3])⟩
theorem sure_iff {s : Fin 420} {q a} : Sure BW s q a ↔ ent s q (!a) = 511 := by
  constructor
  · intro h; by_contra k; have := h (!a) k; cases a <;> simp at this
  · intro h b hb; by_contra ne
    have e : b = !a := by cases a <;> cases b <;> simp_all
    rw [e] at hb; exact hb h
theorem good : Empty BW ∧ AllLines BW ∧ Still BW := by
  refine ⟨fun (s : Fin 420) => ?_, fun p q g => ⟨kk (ix p) (ix q) == 1, fun (s : Fin 420) a b c h1 h2 h3 => ?_⟩, fun (s : Fin 420) => ?_, fun (s : Fin 420) p a h => ?_, fun (s : Fin 420) p q a b g h1 h2 x c hx => ?_⟩
  · have h := A1 s; simp only [c1, Bool.and_eq_true, beq_iff_eq] at h
    exact sure_iff.mpr h.1.1
  · have h := al_spec ok3 s s.2; simp only [c3] at h
    have h := List.all_eq_true.mp h p (qs_all p)
    rw [sure_iff] at h1 h2
    simp only [Bool.or_eq_true, Bool.and_eq_true, bne_iff_ne] at h
    have h := List.all_eq_true.mp (h.resolve_left (by rintro ⟨u, v⟩; cases a; exacts [v h1, u h1])) q (qs_all q)
    simp only [Bool.or_eq_true, Bool.not_eq_true', decide_eq_false_iff_not] at h
    have h := List.all_eq_true.mp (List.all_eq_true.mp (h.resolve_left (fun n => n g)) a (bb a)) b (bb b)
    simp only [Bool.or_eq_true, bne_iff_ne, beq_iff_eq] at h
    have h4 : Sure BW s (addL p q) _ := sure_iff.mpr (h.resolve_left (by rintro (u | u); exacts [u h1, u h2]))
    have := h4 c h3.poss
    rw [this]; exact (by decide : ∀ a b k : Bool, (a ^^ b ^^ (a ^^ b ^^ k)) = k) a b _
  · have h := A1 s; simp only [c1, Bool.and_eq_true, beq_iff_eq] at h
    have e : ent s (0,0) false = s := h.1.2
    exact Fin.ext (by show (nx s _ _).1 = _; rw [nxv (by rw [e]; have := s.2; omega), e])
  · have k := (((A1q s p).2 a).resolve_left h).2.2
    have k' : ent (nx s p a) p a ≠ 511 := by rw [nxv h, k]; exact h
    exact Fin.ext (by show (nx (nx s p a) p a).1 = (nx s p a).1; rw [nxv k', nxv h, k])
  · have h2' : ent (nx s p a) q b ≠ 511 := h2
    have d : done (nx (nx s p a) q b) = true := by
      rw [nxv h2', nxv h1]; rw [nxv h1] at h2'; exact (((A2q s p q a b h1).2 g.2.2.2).resolve_left h2').1 g
    generalize e : nx (nx s p a) q b = u at d
    have hx : Sure BW u x c := e ▸ hx
    have h := al_spec ok5 u u.2; simp only [c5, d, Bool.not_true, Bool.false_or] at h
    have h := List.all_eq_true.mp (List.all_eq_true.mp h x (qs_all x)) c (bb c)
    simp only [Bool.or_eq_true, bne_iff_ne, beq_iff_eq] at h
    have h : ent u x c = u := h.resolve_left (fun n => n (sure_iff.mp hx))
    show nx (nx (nx s p a) q b) x c = nx (nx s p a) q b
    rw [e]; exact Fin.ext (by rw [nxv (by rw [h]; have := u.2; omega), h])
theorem capacity : Cap BW 4 := cap_of_lines good.2.1 good.2.2 good.1
theorem A4 (s : Fin 420) : c4 s = true := al_spec ok4 s s.2
def halfStep (s : Fin 420) : Fin 420 := ⟨act s, by have := A4 s; simp only [c4, Bool.and_eq_true, decide_eq_true_eq] at this; exact this.1.1⟩
theorem exchange : Exchange BW Prod.mk halfStep false true := by
  have H := fun s : Fin 420 => by have := A4 s; simp only [c4, Bool.and_eq_true, decide_eq_true_eq] at this; exact this
  refine ⟨fun (s : Fin 420) a h => ?_, fun (s : Fin 420) a h => ?_, fun (s : Fin 420) a h => ?_, fun (s : Fin 420) q b hq h => ?_⟩
  · have := List.all_eq_true.mp (H s).1.2 a (bb a); simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, beq_iff_eq] at this
    rw [sure_iff] at h ⊢; rw [Bool.xor_false]; exact this.1.1.resolve_left (fun n => n h)
  · have := List.all_eq_true.mp (H s).1.2 a (bb a); simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, beq_iff_eq] at this
    rw [sure_iff] at h ⊢; rw [Bool.xor_true, Bool.not_not]; exact this.1.2.resolve_left (fun n => n h)
  · have := List.all_eq_true.mp (H s).1.2 a (bb a); simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, beq_iff_eq] at this
    rw [sure_iff] at h ⊢; exact this.2.resolve_left (fun n => n h)
  · have m : q.1 ∈ [1,2,3] := (by decide : ∀ q : Fin 4, q ≠ 0 → q.1 ∈ [1,2,3]) q hq
    have := List.all_eq_true.mp (List.all_eq_true.mp (H s).2 q.1 m) b (bb b)
    simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, beq_iff_eq] at this
    have i0 : ix (0, q) = q.1 := by simp [ix]
    have h' : ent (halfStep s) (0, q) b ≠ 511 := h
    have hh : en (row (act s)) q.1 (b2 b) ≠ 511 := by have := h'; simp only [ent, i0] at this; exact this
    obtain ⟨k1, k2⟩ := this.resolve_left hh
    have k1' : ent s (0, q) b ≠ 511 := by simp only [ent, i0]; exact k1
    refine ⟨k1', Fin.ext ?_⟩
    show (nx (halfStep s) (0, q) b).1 = act (nx s (0, q) b)
    rw [nxv h', nxv k1']; simp only [ent, i0]; exact k2.symm
/-- preparation 0: all four comparisons are certain -/
theorem four_certain : Sure BW (0 : Fin 420) (1,1) false ∧ Sure BW (0 : Fin 420) (1,2) false ∧ Sure BW (0 : Fin 420) (2,1) false ∧
    ∃ d, Sure BW (0 : Fin 420) (2,2) d := by
  have f : ∀ q a, ent 0 q (!a) = 511 → Sure BW (0 : Fin 420) q a := fun q a h => sure_iff.mpr h
  exact ⟨f _ _ (by decide +kernel), f _ _ (by decide +kernel), f _ _ (by decide +kernel), true, f _ _ (by decide +kernel)⟩
/-- **Capacity 4, a half-step and Bell value 4 live together in one pair.** -/
theorem box_world : ∃ (W : World Two om2) (act : W.P → W.P) (s : W.P), Cap W 4 ∧ Exchange W Prod.mk act false true ∧
    (∃ a, Sure W s (1,1) a) ∧ (∃ a, Sure W s (1,2) a) ∧ (∃ a, Sure W s (2,1) a) ∧ ∃ a, Sure W s (2,2) a :=
  ⟨BW, halfStep, (0 : Fin 420), capacity, exchange, ⟨_, four_certain.1⟩, ⟨_, four_certain.2.1⟩, ⟨_, four_certain.2.2.1⟩, four_certain.2.2.2⟩
#print axioms box_world
end Q.Box
