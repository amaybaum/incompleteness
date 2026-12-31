/-! Rounded rule, q = 2, on Z^3 (core Lean).  Slices: X n is the slice of tick n-1, so X 0 = older, X 1 = newer slice of tick 0.
    (H) law used below: every cell except S = (0,0,0) has exactly ONE slot fixed, the other slot is arbitrary. -/
namespace HalfKnown
abbrev Slice := Int → Int → Int → Bool
abbrev b2n (b : Bool) : Nat := if b then 1 else 0
def sum6 (f : Slice) (x y z : Int) : Nat :=
  b2n (f (x-1) y z) + b2n (f (x+1) y z) + b2n (f x (y-1) z) + b2n (f x (y+1) z) + b2n (f x y (z-1)) + b2n (f x y (z+1))
/-- toggle iff two, three or four neighbours are 1: R(m) mod 2 with R m = (m+1)/3, for m ≤ 6 -/
def F (m : Nat) : Bool := (m+1)/3 % 2 == 1
def Rule (X : Nat → Slice) : Prop := ∀ n x y z, X (n+2) x y z = (F (sum6 (X (n+1)) x y z) ^^ X n x y z)

/-- one excited cell beside each axis cell (k,0,0), its direction turning with k mod 4 -/
def rail (x y z : Int) : Bool :=
  decide (1 ≤ x ∧ ((x%4=1 ∧ y=1 ∧ z=0) ∨ (x%4=2 ∧ y=0 ∧ z=1) ∨ (x%4=3 ∧ y=-1 ∧ z=0) ∨ (x%4=0 ∧ y=0 ∧ z=-1)))

theorem F_low {m : Nat} (h : m ≤ 1) : F m = false := by
  have : m = 0 ∨ m = 1 := by omega
  rcases this with rfl | rfl <;> decide

theorem six_le_one : ∀ a b c d e f : Bool, (a && b) = false → (a && c) = false → (a && d) = false → (a && e) = false → (a && f) = false →
    (b && c) = false → (b && d) = false → (b && e) = false → (b && f) = false → (c && d) = false → (c && e) = false → (c && f) = false →
    (d && e) = false → (d && f) = false → (e && f) = false → b2n a + b2n b + b2n c + b2n d + b2n e + b2n f ≤ 1 := by decide

theorem rail_apart {x y z x' y' z' : Int} (h : (x' = x+2 ∧ y' = y ∧ z' = z) ∨ (x' = x+1 ∧ (y' - y) * (y' - y) + (z' - z) * (z' - z) = 1) ∨
    (x' = x ∧ (y' ≠ y ∨ z' ≠ z))) : (rail x y z && rail x' y' z') = false := by
  cases h1 : rail x y z with
  | false => rfl
  | true =>
    cases h2 : rail x' y' z' with
    | false => rfl
    | true =>
      exfalso
      simp only [rail, decide_eq_true_eq] at h1 h2
      obtain ⟨_, h1⟩ := h1
      obtain ⟨_, h2⟩ := h2
      rcases h1 with ⟨a, rfl, rfl⟩ | ⟨a, rfl, rfl⟩ | ⟨a, rfl, rfl⟩ | ⟨a, rfl, rfl⟩ <;>
      rcases h2 with ⟨b, rfl, rfl⟩ | ⟨b, rfl, rfl⟩ | ⟨b, rfl, rfl⟩ | ⟨b, rfl, rfl⟩ <;>
      simp at h <;> omega

theorem and_sw {a b : Bool} (h : (a && b) = false) : (b && a) = false := by rw [Bool.and_comm]; exact h

theorem rail_sum (x y z : Int) : sum6 rail x y z ≤ 1 := by
  apply six_le_one
  · exact rail_apart (Or.inl ⟨by omega, rfl, rfl⟩)
  · exact rail_apart (Or.inr (Or.inl ⟨by omega, by rw [show y-1-y = -1 by omega, show z - z = 0 by omega]; decide⟩))
  · exact rail_apart (Or.inr (Or.inl ⟨by omega, by rw [show y+1-y = 1 by omega, show z - z = 0 by omega]; decide⟩))
  · exact rail_apart (Or.inr (Or.inl ⟨by omega, by rw [show z-1-z = -1 by omega, show y - y = 0 by omega]; decide⟩))
  · exact rail_apart (Or.inr (Or.inl ⟨by omega, by rw [show z+1-z = 1 by omega, show y - y = 0 by omega]; decide⟩))
  · exact and_sw (rail_apart (Or.inr (Or.inl ⟨by omega, by rw [show y-(y-1) = 1 by omega, show z - z = 0 by omega]; decide⟩)))
  · exact and_sw (rail_apart (Or.inr (Or.inl ⟨by omega, by rw [show y-(y+1) = -1 by omega, show z - z = 0 by omega]; decide⟩)))
  · exact and_sw (rail_apart (Or.inr (Or.inl ⟨by omega, by rw [show z-(z-1) = 1 by omega, show y - y = 0 by omega]; decide⟩)))
  · exact and_sw (rail_apart (Or.inr (Or.inl ⟨by omega, by rw [show z-(z+1) = -1 by omega, show y - y = 0 by omega]; decide⟩)))
  all_goals exact rail_apart (Or.inr (Or.inr ⟨rfl, by omega⟩))

theorem rail_axis (k : Int) (hk : 1 ≤ k) :
    b2n (rail (k+1) 0 0) + b2n (rail k (0-1) 0) + b2n (rail k (0+1) 0) + b2n (rail k 0 (0-1)) + b2n (rail k 0 (0+1)) = 1 := by
  have h : k%4=0 ∨ k%4=1 ∨ k%4=2 ∨ k%4=3 := by omega
  rcases h with h | h | h | h <;> simp [rail, h, hk, b2n]

theorem sum6_congr {f g : Slice} {x y z : Int}
    (h1 : f (x-1) y z = g (x-1) y z) (h2 : f (x+1) y z = g (x+1) y z) (h3 : f x (y-1) z = g x (y-1) z)
    (h4 : f x (y+1) z = g x (y+1) z) (h5 : f x y (z-1) = g x y (z-1)) (h6 : f x y (z+1) = g x y (z+1)) :
    sum6 f x y z = sum6 g x y z := by simp only [sum6, h1, h2, h3, h4, h5, h6]

/-- the half space ahead of the front stays as prepared, whatever the rest of the world is -/
theorem ahead (X : Nat → Slice) (hX : Rule X)
    (h0 : ∀ x y z, 1 ≤ x → (x+y+z) % 2 = 1 → X 0 x y z = rail x y z)
    (h1 : ∀ x y z, 1 ≤ x → (x+y+z) % 2 = 0 → X 1 x y z = rail x y z) :
    ∀ n : Nat, (∀ x y z, (n:Int) + 1 ≤ x → (x+y+z+n) % 2 = 1 → X n x y z = rail x y z) ∧
               (∀ x y z, (n:Int) + 1 ≤ x → (x+y+z+n) % 2 = 0 → X (n+1) x y z = rail x y z) := by
  intro n
  induction n with
  | zero => exact ⟨fun x y z a b => h0 x y z (by omega) (by omega), fun x y z a b => h1 x y z (by omega) (by omega)⟩
  | succ n ih =>
    refine ⟨fun x y z a b => ih.2 x y z (by omega) (by omega), fun x y z a b => ?_⟩
    rw [hX n x y z]
    have e : sum6 (X (n+1)) x y z = sum6 rail x y z :=
      sum6_congr (ih.2 _ _ _ (by omega) (by omega)) (ih.2 _ _ _ (by omega) (by omega)) (ih.2 _ _ _ (by omega) (by omega))
        (ih.2 _ _ _ (by omega) (by omega)) (ih.2 _ _ _ (by omega) (by omega)) (ih.2 _ _ _ (by omega) (by omega))
    rw [e, F_low (rail_sum x y z), ih.1 x y z (by omega) (by omega)]; simp

/-- a bit at the origin runs along the rail, one cell per tick -/
theorem signal (X : Nat → Slice) (hX : Rule X)
    (h0 : ∀ x y z, 1 ≤ x → (x+y+z) % 2 = 1 → X 0 x y z = rail x y z)
    (h1 : ∀ x y z, 1 ≤ x → (x+y+z) % 2 = 0 → X 1 x y z = rail x y z) :
    ∀ k : Nat, X (k+1) k 0 0 = X 1 0 0 0 := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    have a := ahead X hX h0 h1 k
    have e0 : X k ((k:Int)+1) 0 0 = false := by
      rw [a.1 _ _ _ (by omega) (by omega)]; simp [rail]
    have hs : sum6 (X (k+1)) ((k:Int)+1) 0 0 = b2n (X 1 0 0 0) + 1 := by
      have r := rail_axis ((k:Int)+1) (by omega)
      unfold sum6
      rw [show ((k:Int)+1-1) = k by omega, ih, a.2 (k+1+1) 0 0 (by omega) (by omega), a.2 (k+1) (0-1) 0 (by omega) (by omega),
        a.2 (k+1) (0+1) 0 (by omega) (by omega), a.2 (k+1) 0 (0-1) (by omega) (by omega), a.2 (k+1) 0 (0+1) (by omega) (by omega)]
      omega
    have := hX k ((k:Int)+1) 0 0
    rw [show ((k+1 : Nat):Int) = (k:Int)+1 by omega, this, hs, e0]
    cases X 1 0 0 0 <;> decide

/-- The half-known law. Cells with x ≥ 1: even cells newer slot, odd cells older slot fixed.
    Cells with x ≤ 0 except S: even cells older slot, odd cells newer slot fixed. Exactly one slot per cell; nothing on S. -/
structure HLaw (p c : Slice) : Prop where
  right_even : ∀ x y z, 1 ≤ x → (x+y+z) % 2 = 0 → c x y z = rail x y z
  right_odd  : ∀ x y z, 1 ≤ x → (x+y+z) % 2 = 1 → p x y z = rail x y z
  left_even  : ∀ x y z, x ≤ 0 → ¬(x = 0 ∧ y = 0 ∧ z = 0) → (x+y+z) % 2 = 0 → p x y z = rail (-x) y z
  left_odd   : ∀ x y z, x ≤ 0 → (x+y+z) % 2 = 1 → c x y z = rail (-x) y z

theorem rail_zero (x y z : Int) (h : x ≤ 0) : rail x y z = false := by simp [rail]; omega

theorem sum6_mirror (f : Slice) (x y z : Int) : sum6 (fun a b c => f (-a) b c) x y z = sum6 f (-x) y z := by
  simp only [sum6, show -(x-1) = -x+1 by omega, show -(x+1) = -x-1 by omega]; omega

theorem b2n_le (b : Bool) : b2n b ≤ 1 := by cases b <;> decide

/-- MAIN. For EVERY filling of the unknown slots and every state (p,c) of S, writing X (n) for the slice of tick n-1:
    slice of tick k at (k,0,0) equals c(S); slice of tick k+1 at (-k,0,0) equals p(S). -/
theorem both_run (X : Nat → Slice) (hX : Rule X) (H : HLaw (X 0) (X 1)) :
    (∀ k : Nat, X (k+1) k 0 0 = X 1 0 0 0) ∧ (∀ k : Nat, X (k+2) (-(k:Int)) 0 0 = X 0 0 0 0) := by
  refine ⟨signal X hX H.right_odd H.right_even, ?_⟩
  -- the mirrored world, one tick later
  let Y : Nat → Slice := fun n x y z => X (n+1) (-x) y z
  have hY : Rule Y := by
    intro n x y z
    show X (n+1+2) (-x) y z = _
    rw [hX (n+1) (-x) y z]
    have := sum6_mirror (X (n+2)) x y z
    show (F (sum6 (X (n+2)) (-x) y z) ^^ X (n+1) (-x) y z) = _
    rw [← this]
  have sumle : ∀ x y z : Int, x ≤ -1 → (x+y+z) % 2 = 0 → sum6 (X 1) x y z ≤ 1 := by
    intro x y z hx hp
    have r := rail_sum (-x) y z
    rw [← sum6_mirror rail] at r
    have e : sum6 (X 1) x y z = sum6 (fun a b c => rail (-a) b c) x y z :=
      sum6_congr (H.left_odd _ _ _ (by omega) (by omega)) (H.left_odd _ _ _ (by omega) (by omega)) (H.left_odd _ _ _ (by omega) (by omega))
        (H.left_odd _ _ _ (by omega) (by omega)) (H.left_odd _ _ _ (by omega) (by omega)) (H.left_odd _ _ _ (by omega) (by omega))
    rw [e]; simpa using r
  have hS : X 2 0 0 0 = X 0 0 0 0 := by
    rw [hX 0 0 0 0]
    have : sum6 (X 1) 0 0 0 ≤ 1 := by
      unfold sum6
      rw [H.left_odd (0-1) 0 0 (by omega) (by omega), H.left_odd 0 (0-1) 0 (by omega) (by omega), H.left_odd 0 (0+1) 0 (by omega) (by omega),
        H.left_odd 0 0 (0-1) (by omega) (by omega), H.left_odd 0 0 (0+1) (by omega) (by omega)]
      have := b2n_le (X 1 (0+1) 0 0)
      have e : rail (-(0-1)) 0 0 = false := by decide
      rw [e, rail_zero (-0) _ _ (by omega), rail_zero (-0) _ _ (by omega), rail_zero (-0) _ _ (by omega), rail_zero (-0) _ _ (by omega)]
      show 0 + _ + 0 + 0 + 0 + 0 ≤ 1
      omega
    rw [F_low this]; simp
  have s := signal Y hY
    (fun x y z a b => by
      show X 1 (-x) y z = _
      rw [H.left_odd (-x) y z (by omega) (by omega), Int.neg_neg])
    (fun x y z a b => by
      show X 2 (-x) y z = _
      rw [hX 0 (-x) y z, F_low (sumle (-x) y z (by omega) (by omega)), H.left_even (-x) y z (by omega) (by omega) (by omega), Int.neg_neg]; simp)
  intro k
  have := s k
  exact this.trans hS

/-- Broadcasting of the complete state at every tick T ≥ 2 (T = m+2): the pair A = {(T-1,0,0), (-(T-2),0,0)} in its older slots
    and the disjoint pair B = {(T,0,0), (-(T-1),0,0)} in its newer slots each carry (c,p) of S as raw cell values. -/
theorem complete_state_broadcast (X : Nat → Slice) (hX : Rule X) (H : HLaw (X 0) (X 1)) (m : Nat) :
    (X (m+2) ((m:Int)+1) 0 0 = X 1 0 0 0 ∧ X (m+2) (-(m:Int)) 0 0 = X 0 0 0 0) ∧
    (X (m+3) ((m:Int)+2) 0 0 = X 1 0 0 0 ∧ X (m+3) (-((m:Int)+1)) 0 0 = X 0 0 0 0) := by
  have h := both_run X hX H
  refine ⟨⟨by simpa using h.1 (m+1), h.2 m⟩, ⟨by simpa using h.1 (m+2), by simpa using h.2 (m+1)⟩⟩

/-- the law is not empty for any state of S and any filling of the free slots -/
theorem law_exists (pS cS : Bool) (u : Slice) : ∃ p c, HLaw p c ∧ p 0 0 0 = pS ∧ c 0 0 0 = cS ∧
    (∀ x y z, ¬(x=0∧y=0∧z=0) → (if 1 ≤ x then ((x+y+z)%2=0 → p x y z = u x y z) ∧ ((x+y+z)%2=1 → c x y z = u x y z)
      else ((x+y+z)%2=0 → c x y z = u x y z) ∧ ((x+y+z)%2=1 → p x y z = u x y z))) := by
  refine ⟨fun x y z => if x=0∧y=0∧z=0 then pS else if 1 ≤ x then (if (x+y+z)%2=0 then u x y z else rail x y z) else (if (x+y+z)%2=0 then rail (-x) y z else u x y z),
          fun x y z => if x=0∧y=0∧z=0 then cS else if 1 ≤ x then (if (x+y+z)%2=0 then rail x y z else u x y z) else (if (x+y+z)%2=0 then u x y z else rail (-x) y z),
          ⟨?_, ?_, ?_, ?_⟩, by simp, by simp, ?_⟩
  · intro x y z a b; simp only [show ¬(x=0∧y=0∧z=0) by omega, a, b, ite_true, ite_false]
  · intro x y z a b; simp only [show ¬(x=0∧y=0∧z=0) by omega, a, show ¬((x+y+z)%2=0) by omega, ite_true, ite_false]
  · intro x y z a h b; simp only [h, show ¬(1 ≤ x) by omega, b, ite_true, ite_false]
  · intro x y z a b; simp only [show ¬(x=0∧y=0∧z=0) by omega, show ¬(1 ≤ x) by omega, show ¬((x+y+z)%2=0) by omega, ite_false]
  · intro x y z h
    by_cases a : 1 ≤ x <;> by_cases b : (x+y+z)%2=0 <;> simp [h, a, b]

/-- a quiet half space stays quiet for ever, whatever happens in the other half space (no assumption on it at all) -/
theorem quiet_half_space (X : Nat → Slice) (hX : Rule X) (h0 : ∀ x y z, 1 ≤ x → X 0 x y z = false) (h1 : ∀ x y z, 1 ≤ x → X 1 x y z = false) :
    ∀ n x y z, 1 ≤ x → X n x y z = false := by
  have : ∀ n, (∀ x y z, 1 ≤ x → X n x y z = false) ∧ (∀ x y z, 1 ≤ x → X (n+1) x y z = false) := by
    intro n; induction n with
    | zero => exact ⟨h0, h1⟩
    | succ n ih =>
      refine ⟨ih.2, fun x y z a => ?_⟩
      rw [hX n x y z, ih.1 x y z a]
      have : sum6 (X (n+1)) x y z ≤ 1 := by
        unfold sum6
        rw [ih.2 (x+1) y z (by omega), ih.2 x (y-1) z a, ih.2 x (y+1) z a, ih.2 x y (z-1) a, ih.2 x y (z+1) a]
        have := b2n_le (X (n+1) (x-1) y z)
        show _ + 0 + 0 + 0 + 0 + 0 ≤ 1; omega
      rw [F_low this]; rfl
  exact fun n => (this n).1

/-- Two ticks: with three or more free bits among the neighbours the toggle of a cell is never fixed (k = sum of the fixed ones). -/
theorem three_free_bits : ∀ k : Fin 4, (∃ i : Fin 4, F (k.1+i.1) = true) ∧ (∃ i : Fin 4, F (k.1+i.1) = false) := by decide
/-- Ignorance alone: if every configuration W of the slots is allowed and the dynamics Φ to the reading tick is onto,
    a function fixed by two disjoint parts P, Q (arbitrary decoders) is constant. No rule and no probability is used. -/
theorem no_copy_without_known_slots {I V D : Type} (Φ : (I → V) → (I → V)) (onto : ∀ v, ∃ w, Φ w = v) (P Q : I → Prop)
    (disj : ∀ i, P i → ¬ Q i) (f : (I → V) → D)
    (hP : ∀ w w', (∀ i, P i → Φ w i = Φ w' i) → f w = f w') (hQ : ∀ w w', (∀ i, Q i → Φ w i = Φ w' i) → f w = f w') :
    ∀ w w', f w = f w' := by
  classical
  intro w w'
  obtain ⟨u, hu⟩ := onto (fun i => if P i then Φ w i else Φ w' i)
  have a : f w = f u := hP w u (fun i hi => by rw [hu]; simp [hi])
  have b : f u = f w' := hQ u w' (fun i hi => by rw [hu]; simp [show ¬ P i from fun h => disj i h hi])
  exact a.trans b
end HalfKnown
#print axioms HalfKnown.both_run
#print axioms HalfKnown.complete_state_broadcast
#print axioms HalfKnown.law_exists
#print axioms HalfKnown.quiet_half_space
#print axioms HalfKnown.three_free_bits
#print axioms HalfKnown.no_copy_without_known_slots
