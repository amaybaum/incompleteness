/- D, third stage. Core Lean, no Mathlib. -/
namespace D3
/-! 1. A pure real pair state is fixed by its joint local statistics.
    Real pair states with equal joint local statistics differ by t*K, K = y⊗y, v.Kv = 2(v2 v3 - v1 v4).
    s = (a,b,c,d) is the pure state. -/
theorem pure_real (a b c d t : Rat)
    (pos : ∀ p q r s : Rat, 0 ≤ (p*a + q*b + r*c + s*d)*(p*a + q*b + r*c + s*d) + t*(2*(q*r - p*s))) : t = 0 := by
  have sq : ∀ x : Rat, 0 ≤ x*x := by
    intro x
    rcases Rat.le_total (a := 0) (b := x) with h | h
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -x := by grind
      have := Rat.mul_nonneg h' h'
      grind
  have zero : ∀ x : Rat, x*x = 0 → x = 0 := fun x h => by
    rcases Rat.mul_eq_zero.mp h with h | h <;> exact h
  -- upper bound t <= 0
  have up : t ≤ 0 := by
    have h := pos (b-c) (-(a+d)) (a+d) (b-c)
    have k : ((b-c)*a + (-(a+d))*b + (a+d)*c + (b-c)*d) = 0 := by grind
    rw [k] at h
    rcases Rat.le_total (a := t) (b := 0) with g | g
    · exact g
    · have e : t*((b-c)*(b-c) + (a+d)*(a+d)) = 0 := by
        have := Rat.mul_nonneg g (sq (b-c)); have := Rat.mul_nonneg g (sq (a+d)); grind
      rcases Rat.mul_eq_zero.mp e with e | e
      · grind
      · have h1 := sq (b-c); have h2 := sq (a+d)
        have z1 := zero (b-c) (by grind); have z2 := zero (a+d) (by grind)
        have hb : b = c := by grind
        have hd : d = -a := by grind
        have h3 := pos 1 0 0 1
        have : (1*a + 0*b + 0*c + 1*d) = 0 := by grind
        rw [this] at h3; grind
  have lo : 0 ≤ t := by
    have h := pos (b+c) (d-a) (d-a) (-(b+c))
    have k : ((b+c)*a + (d-a)*b + (d-a)*c + (-(b+c))*d) = 0 := by grind
    rw [k] at h
    rcases Rat.le_total (a := 0) (b := t) with g | g
    · exact g
    · have g' : 0 ≤ -t := by grind
      have e : t*((b+c)*(b+c) + (d-a)*(d-a)) = 0 := by
        have := Rat.mul_nonneg g' (sq (b+c)); have := Rat.mul_nonneg g' (sq (d-a)); grind
      rcases Rat.mul_eq_zero.mp e with e | e
      · grind
      · have h1 := sq (b+c); have h2 := sq (d-a)
        have z1 := zero (b+c) (by grind); have z2 := zero (d-a) (by grind)
        have h3 := pos 1 0 0 (-1)
        have : (1*a + 0*b + 0*c + (-1)*d) = 0 := by grind
        rw [this] at h3; grind
  grind

/-! 2. The induction step. S: states of the world, Q: pure states of the model theory (n real bits),
    R, Rq: joint local readings of all cells. No linearity, no tomography, no count of numbers. -/
structure PairLaw (S Q Loc : Type) (R : S → Loc → Rat) (Rq : Q → Loc → Rat) where
  I : Type
  E : Type
  PS : Type
  join : I → E → Loc
  split : ∀ l, ∃ i e, join i e = l
  val : I → PS → Rat
  one : I
  val_one : ∀ r, val one r = 1
  gS : S → S
  gQ : Q → Q
  gP : PS → PS
  /-- P4 in the world -/
  stays : ∀ s e, ∃ (p : Rat) (r : PS), (∀ i, R s (join i e) = p * val i r) ∧ (∀ i, R (gS s) (join i e) = p * val i (gP r))
  /-- the model: given sharp results elsewhere a pure state leaves the pair in r, and r is fixed by its joint local statistics -/
  model : ∀ q e, ∃ (p : Rat) (r : PS), (∀ i, Rq q (join i e) = p * val i r) ∧ (∀ i, Rq (gQ q) (join i e) = p * val i (gP r))
            ∧ (∀ r', (∀ i, val i r' = val i r) → r' = r)

theorem step {S Q Loc : Type} {R : S → Loc → Rat} {Rq : Q → Loc → Rat} (L : PairLaw S Q Loc R Rq) (s : S) (q : Q)
    (h : ∀ l, R s l = Rq q l) : ∀ l, R (L.gS s) l = Rq (L.gQ q) l := by
  intro l
  obtain ⟨i, e, rfl⟩ := L.split l
  obtain ⟨p, r, h1, h2⟩ := L.stays s e
  obtain ⟨p', r', k1, k2, k3⟩ := L.model q e
  have hp : p = p' := by
    have a := h1 L.one; have b := k1 L.one; have c := h (L.join L.one e)
    rw [L.val_one] at a b; grind
  subst hp
  rw [h2, k2]
  rcases Classical.em (p = 0) with z | z
  · rw [z]; grind
  · have : r = r' := k3 r (fun j => by
      have a := h1 j; have b := k1 j; have c := h (L.join j e)
      have d : p * (L.val j r - L.val j r') = 0 := by grind
      rcases Rat.mul_eq_zero.mp d with d | d
      · exact absurd d z
      · grind)
    rw [this]

theorem words {S Q Loc : Type} {R : S → Loc → Rat} {Rq : Q → Loc → Rat} (Ls : List (PairLaw S Q Loc R Rq)) :
    ∀ (s : S) (q : Q), (∀ l, R s l = Rq q l) →
      ∀ l, R (Ls.foldl (fun u L => L.gS u) s) l = Rq (Ls.foldl (fun u L => L.gQ u) q) l := by
  induction Ls with
  | nil => intro s q h; simpa using h
  | cons L rest ih => intro s q h; exact ih _ _ (step L s q h)
end D3
#print axioms D3.pure_real
#print axioms D3.words
