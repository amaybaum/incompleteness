import Std

/-!
A general extension lemma for the turning experiment. Indices start with
physical time 84. The finite row hypotheses are checked in recovery.py.
-/
namespace ReturnWake

abbrev Row := Int → Int

def round (n : Int) : Int := (1+n)/3

def step (a b : Row) : Row := fun z => round (b (z-1)+b (z+1)) - a z

def expand (a : Row) : Row := fun z =>
  if z ≤ -8 then a (z+2) else if 8 ≤ z then a (z-2) else -a z

def Seam (a : Row) : Prop :=
  a (-8) = -a (-6) ∧ a (-7) = -a (-5) ∧ a 7 = -a 5 ∧ a 8 = -a 6

def Small (a : Row) : Prop := ∀ z, -3 ≤ a z ∧ a z ≤ 3

theorem preserve_seam (a : Row) (h : Seam a) : Seam (expand a) := by
  have ⟨_,hl,hr,_⟩ := h
  change a (-6) = - -a (-6) ∧ -a (-7) = - -a (-5) ∧
    -a 7 = - -a 5 ∧ a 6 = - -a 6
  omega

theorem preserve_bound (a : Row) (h : Small a) : Small (expand a) := by
  intro z
  unfold expand
  split
  · exact h _
  split
  · exact h _
  have := h z
  omega

theorem on_left (a : Row) (h : Seam a) (z : Int) (hz : z ≤ -7) :
    expand a z = a (z+2) := by
  by_cases he : z = -7
  · subst z
    change -a (-7) = a (-5)
    rw [h.2.1,Int.neg_neg]
  simp [expand,show z ≤ -8 by omega]

theorem on_right (a : Row) (h : Seam a) (z : Int) (hz : z ≥ 7) :
    expand a z = a (z-2) := by
  by_cases he : z = 7
  · subst z
    change -a 7 = a 5
    rw [h.2.2.1,Int.neg_neg]
  simp [expand,show ¬z ≤ -8 by omega,show z ≥ 8 by omega]

theorem on_middle (a : Row) (h : Seam a) (z : Int) (hl : -8 ≤ z) (hr : z ≤ 8) :
    expand a z = -a z := by
  by_cases he : z = -8
  · subst z
    change a (-6) = -a (-8)
    rw [h.1,Int.neg_neg]
  by_cases hf : z = 8
  · subst z
    change a 6 = -a 8
    rw [h.2.2.2,Int.neg_neg]
  simp [expand,show ¬z ≤ -8 by omega,show ¬8 ≤ z by omega]

theorem commute (a b : Row) (h : Seam b) :
    step (expand a) (expand b) = expand (step a b) := by
  funext z
  change round (expand b (z-1) + expand b (z+1)) - expand a z = _
  by_cases hl : z ≤ -8
  · rw [on_left _ h _ (by omega),on_left _ h _ (by omega)]
    simp only [expand,hl,if_true,step]
    rw [show z-1+2=z+2-1 by omega,show z+1+2=z+2+1 by omega]
  by_cases hr : 8 ≤ z
  · rw [on_right _ h _ (by omega),on_right _ h _ (by omega)]
    simp only [expand,hl,hr,if_true,if_false,step]
    rw [show z-1-2=z-2-1 by omega,show z+1-2=z-2+1 by omega]
  rw [on_middle _ h _ (by omega) (by omega),on_middle _ h _ (by omega) (by omega)]
  simp only [expand,hl,hr,if_false,step,round]
  omega

structure Initial (f : Nat → Row) : Prop where
  rule : ∀ n, f (n+2) = step (f n) (f (n+1))
  start : ∀ n, n < 6 → Seam (f n) ∧ Small (f n)
  first : f 6 = expand (f 0)
  second : f 7 = expand (f 1)

theorem extend (f : Nat → Row) (h : Initial f) (n : Nat) :
    Seam (f n) ∧ Small (f n) ∧ f (n+6) = expand (f n) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    have hs : Seam (f n) ∧ Small (f n) := by
      by_cases hn : n < 6
      · exact h.start n hn
      have ⟨se,sm,e⟩ := ih (n-6) (by omega)
      rw [Nat.sub_add_cancel (by omega)] at e
      rw [e]
      exact ⟨preserve_seam _ se,preserve_bound _ sm⟩
    refine ⟨hs.1,hs.2,?_⟩
    match n with
    | 0 => exact h.first
    | 1 => exact h.second
    | k+2 =>
      have ⟨se,_,e⟩ := ih (k+1) (by omega)
      have e0 := (ih k (by omega)).2.2
      change f (k+6+2) = expand (f (k+2))
      rw [h.rule (k+6), h.rule k, e0,show k+6+1=k+1+6 by omega,e,commute _ _ se]

theorem parity (f : Nat → Row) (h : Initial f) (n : Nat) :
    f (n+6) 0 = -f n 0 := by
  rw [(extend f h n).2.2]
  rfl

theorem moving (f : Nat → Row) (h : Initial f) (m n : Nat) :
    f (n+6*m) (-13-2*(m:Int)) = f n (-13) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Nat.mul_succ, ← Nat.add_assoc, (extend f h _).2.2, expand]
    split
    · rw [show -13-2*((m+1:Nat):Int)+2 = -13-2*(m:Int) by omega]
      exact ih
    · omega

end ReturnWake
