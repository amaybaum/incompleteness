import Std

/-!
A thick slab of an infinite lattice. A row may be a whole transverse plane.
A spatial coordinate consists of a side and a natural number, counted from
the two middle planes. The rule can be nonlinear. The three identities say
that each of the temporal neighbours, and the outer spatial neighbour,
is determined when the other arguments are fixed. No measure theory here.
-/

namespace Slab

structure Equation (α : Type) where
  next : α → α → α → α → α
  prev : α → α → α → α → α
  outer : α → α → α → α → α
  produce : ∀ p i c n, next p i c (outer p i c n) = n
  solve : ∀ p i c o, outer p i c (next p i c o) = o
  earlier : ∀ p i c o, prev (next p i c o) i c o = p

variable {α : Type}
abbrev Law (α : Type) := Bool → Equation α
abbrev World (α : Type) := Bool → Nat → Int → α
abbrev Data (α : Type) := Bool → Int → α

def inside (u : World α) (b : Bool) : Nat → Int → α
  | 0 => u (!b) 0
  | j+1 => u b j

def Native (r : Law α) (u : World α) : Prop :=
  ∀ b j t, (r b).next (u b j (t-1)) (inside u b j t) (u b j t) (u b (j+1) t)
    = u b j (t+1)

def extend (r : Law α) (x : Data α) (b : Bool) : Nat → Int → α
  | 0 => x b
  | 1 => fun t => (r b).outer (x b (t-1)) (x (!b) t) (x b t) (x b (t+1))
  | j+2 => fun t => (r b).outer (extend r x b (j+1) (t-1))
      (extend r x b j t) (extend r x b (j+1) t) (extend r x b (j+1) (t+1))

theorem legal (r : Law α) (x : Data α) : Native r (extend r x) := by
  intro b j t
  cases j <;> simp only [extend, inside] <;> apply Equation.produce

theorem farther {r : Law α} {u : World α} (hu : Native r u) (b j t) :
    u b (j+1) t = (r b).outer (u b j (t-1)) (inside u b j t) (u b j t) (u b j (t+1)) := by
  rw [← hu b j t, Equation.solve]

theorem unique {r : Law α} {u : World α} (hu : Native r u) :
    u = extend r (fun b => u b 0) := by
  funext b j
  induction j using Nat.strongRecOn with
  | ind j ih =>
    cases j with
    | zero => rfl
    | succ k =>
      funext t
      rw [farther hu, farther (legal _ _), ih k (by omega)]
      cases k with
      | zero => rfl
      | succ l => simp only [inside, ih l (by omega)]

def stamp (future : Bool) (t : Int) : Int := if future then -t else t

def Same (u v : World α) (w : Bool → Nat) (future : Bool) (z : Int) : Prop :=
  ∀ b k t, k ≤ w b → stamp future t ≤ z → u b k t = v b k t

def Core (u v : World α) (w : Bool → Nat) (future : Bool) (z : Int) : Prop :=
  ∀ b t, stamp future t ≤ z + w b → u b 0 t = v b 0 t

def Balanced (w : Bool → Nat) : Prop := ∀ b, w b ≤ w (!b) + 1

variable {r : Law α} {u v : World α} {w : Bool → Nat} {f : Bool} {z : Int}

theorem outward (hu : Native r u) (hv : Native r v) (hw : Balanced w)
    (h : Core u v w f z) : Same u v w f z := by
  have claim (k : Nat) : ∀ b t, stamp f t + k ≤ z + w b → u b k t = v b k t := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro b t ht
      cases k with
      | zero => exact h b t (by omega)
      | succ j =>
        have h' := ih j (by omega)
        have hi : inside u b j t = inside v b j t := by
          cases j with
          | zero =>
            have := hw b
            exact h (!b) t (by omega)
          | succ i => exact ih i (by omega) b t (by omega)
        have hm : stamp f (t-1) ≤ stamp f t + 1 := by cases f <;> simp [stamp] <;> omega
        have hp : stamp f (t+1) ≤ stamp f t + 1 := by cases f <;> simp [stamp] <;> omega
        rw [farther hu, farther hv, hi, h' b (t-1) (by omega), h' b t (by omega),
          h' b (t+1) (by omega)]
  exact fun b k t hk ht => claim k b t (by omega)

theorem step (hu : Native r u) (hv : Native r v) (b : Bool) (j : Nat) (s : Int)
    (h : ∀ t, stamp f t < stamp f s → u b j t = v b j t)
    (hi : ∀ t, stamp f t + 1 = stamp f s → inside u b j t = inside v b j t)
    (ho : ∀ t, stamp f t + 1 = stamp f s → u b (j+1) t = v b (j+1) t) :
    u b j s = v b j s := by
  cases f <;> simp only [stamp, if_true, if_false, Bool.false_eq_true] at *
  · have h1 := hu b j (s-1)
    have h2 := hv b j (s-1)
    rw [h _ (by omega), hi _ (by omega), h _ (by omega), ho _ (by omega)] at h1
    rw [show s-1+1=s by omega] at h1 h2
    exact h1.symm.trans h2
  · have back {x : World α} (hx : Native r x) :
        (r b).prev (x b j (s+1+1)) (inside x b j (s+1)) (x b j (s+1))
          (x b (j+1) (s+1)) = x b j s := by
      rw [← hx b j (s+1), Equation.earlier, show s+1-1=s by omega]
    rw [← back hu, ← back hv, h _ (by omega), hi _ (by omega), h _ (by omega),
        ho _ (by omega)]

theorem inward (hu : Native r u) (hv : Native r v) (hw : Balanced w)
    (h : Same u v w f z) : Core u v w f z := by
  have claim (l : Nat) : ∀ b k t, k + l ≤ w b → stamp f t ≤ z + l → u b k t = v b k t := by
    induction l with
    | zero => exact fun b k t hk ht => h b k t (by omega) (by omega)
    | succ l ih =>
      intro b k t hk ht
      apply step (f:=f) hu hv
      · intro s hs
        exact ih b k s (by omega) (by omega)
      · intro s hs
        cases k with
        | zero =>
          have := hw b
          exact ih (!b) 0 s (by omega) (by omega)
        | succ i => exact ih b i s (by omega) (by omega)
      · intro s hs
        exact ih b (k+1) s (by omega) (by omega)
  exact fun b t ht => claim (w b) b 0 t (by omega) ht

theorem aperture (hu : Native r u) (hv : Native r v) (hw : Balanced w) :
    Same u v w f z ↔ Core u v w f z :=
  ⟨inward hu hv hw, outward hu hv hw⟩

theorem join_iff (hu : Native r u) (hv : Native r v) (hw : Balanced w) (p q : Int) :
    (∃ y, Native r y ∧ Same u y w false p ∧ Same v y w true (-q)) ↔
    ∀ b t, q - (w b : Int) ≤ t → t ≤ p + w b → u b 0 t = v b 0 t := by
  constructor
  · rintro ⟨y, hy, l, h⟩ b t hq hp
    have a := inward hu hy hw l b t (by simpa only [stamp, Bool.false_eq_true, if_false])
    have c := inward hv hy hw h b t (by simp [stamp]; omega)
    exact a.trans c.symm
  · intro h
    let x : Data α := fun b t => if t ≤ p + w b then u b 0 t else v b 0 t
    refine ⟨extend r x, legal _ _, outward hu (legal _ _) hw ?_, outward hv (legal _ _) hw ?_⟩
    · intro b t ht
      simp only [stamp, Bool.false_eq_true, if_false] at ht
      simp only [extend, x, if_pos ht]
    · intro b t ht
      simp only [stamp, if_true] at ht
      simp only [extend, x]
      split
      · exact (h b t (by omega) (by omega)).symm
      · rfl

#print axioms legal
#print axioms unique
#print axioms aperture
#print axioms join_iff
end Slab
