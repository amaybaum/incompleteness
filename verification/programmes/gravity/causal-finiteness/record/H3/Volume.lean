/- Everything in a box can be written and read through two opposite faces in one crossing time.
   Layers k = 1..L (L = 2m) of a box; G = values of one layer (a finite commutative group, e.g. (ZMod q)^(cross-section)).
   Rule with unit weight along the axis; Δ is ANY function of the layer's own present values, of time and of place
   (in-layer neighbours and the cells beside the box go into Δ).  Needs Mathlib. -/
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic
namespace Volume
variable {G : Type*} [AddCommGroup G]

/-- the rule inside the box, for a field X time layer -/
def Sol (Δ : ℕ → ℕ → G → G) (L : ℕ) (X : ℕ → ℕ → G) : Prop :=
  ∀ t k, 1 ≤ k → k ≤ L →
    X (t+2) k + X t k = X (t+1) (k+1) + X (t+1) (k-1) + Δ (t+1) k (X (t+1) k)

variable {Δ : ℕ → ℕ → G → G} {L m : ℕ} {X Y : ℕ → ℕ → G}

/-- sideways step to the right / to the left -/
theorem right (hX : Sol Δ L X) (hY : Sol Δ L Y) {t k : ℕ} (h1 : 1 ≤ k) (h2 : k ≤ L)
    (a : X t k = Y t k) (b : X (t+1) k = Y (t+1) k) (c : X (t+2) k = Y (t+2) k)
    (d : X (t+1) (k-1) = Y (t+1) (k-1)) : X (t+1) (k+1) = Y (t+1) (k+1) := by
  have p := hX t k h1 h2; have r := hY t k h1 h2
  rw [a, b, c, d, r] at p; simpa using p.symm

theorem left (hX : Sol Δ L X) (hY : Sol Δ L Y) {t k : ℕ} (h1 : 1 ≤ k) (h2 : k ≤ L)
    (a : X t k = Y t k) (b : X (t+1) k = Y (t+1) k) (c : X (t+2) k = Y (t+2) k)
    (d : X (t+1) (k+1) = Y (t+1) (k+1)) : X (t+1) (k-1) = Y (t+1) (k-1) := by
  have p := hX t k h1 h2; have r := hY t k h1 h2
  rw [a, b, c, d, r] at p; simpa using p.symm

theorem fwd (hX : Sol Δ L X) (hY : Sol Δ L Y) {t k : ℕ} (h1 : 1 ≤ k) (h2 : k ≤ L)
    (a : X t k = Y t k) (b : X (t+1) k = Y (t+1) k) (c : X (t+1) (k+1) = Y (t+1) (k+1))
    (d : X (t+1) (k-1) = Y (t+1) (k-1)) : X (t+2) k = Y (t+2) k := by
  have p := hX t k h1 h2; have r := hY t k h1 h2
  rw [a, b, c, d, ← r] at p; simpa using p

theorem bwd (hX : Sol Δ L X) (hY : Sol Δ L Y) {t k : ℕ} (h1 : 1 ≤ k) (h2 : k ≤ L)
    (a : X (t+2) k = Y (t+2) k) (b : X (t+1) k = Y (t+1) k) (c : X (t+1) (k+1) = Y (t+1) (k+1))
    (d : X (t+1) (k-1) = Y (t+1) (k-1)) : X t k = Y t k := by
  have p := hX t k h1 h2; have r := hY t k h1 h2
  rw [a, b, c, d, ← r] at p; simpa using p

/-- READING. Same outside, same values at the two faces during the L ticks 0..L-1: same content. -/
theorem read_unique (hL : L = 2*m) (hm : 1 ≤ m) (hX : Sol Δ L X) (hY : Sol Δ L Y)
    (o0 : ∀ t, t < L → X t 0 = Y t 0) (o1 : ∀ t, t < L → X t (L+1) = Y t (L+1))
    (f0 : ∀ t, t < L → X t 1 = Y t 1) (f1 : ∀ t, t < L → X t L = Y t L) :
    ∀ k, 1 ≤ k → k ≤ L → X 0 k = Y 0 k ∧ X 1 k = Y 1 k := by
  -- from the left
  have A : ∀ k, (∀ t, k ≤ t → t + (k+1) ≤ L → X t (k+1) = Y t (k+1)) ∧
      (∀ t, k ≤ t+1 → t + k ≤ L → t < L → X t k = Y t k) := by
    intro k
    induction k with
    | zero => exact ⟨fun t _ h => f0 t (by omega), fun t _ _ h => o0 t h⟩
    | succ k ih =>
      refine ⟨fun t h h' => ?_, fun t h h' _ => ih.1 t (by omega) (by omega)⟩
      obtain ⟨s, rfl⟩ : ∃ s, t = s+1 := ⟨t-1, by omega⟩
      exact right hX hY (by omega) (by omega) (ih.1 s (by omega) (by omega)) (ih.1 _ (by omega) (by omega))
        (ih.1 _ (by omega) (by omega)) (by simpa using ih.2 (s+1) (by omega) (by omega) (by omega))
  -- from the right; j = distance from layer L+1
  have B : ∀ j, j + 1 ≤ L → (∀ t, j ≤ t → t + (j+1) ≤ L → X t (L-j) = Y t (L-j)) ∧
      (∀ t, j ≤ t+1 → t + j ≤ L → t < L → X t (L+1-j) = Y t (L+1-j)) := by
    intro j
    induction j with
    | zero => exact fun _ => ⟨fun t _ h => f1 t (by omega), fun t _ _ h => o1 t h⟩
    | succ j ih =>
      intro hj
      have ih := ih (by omega)
      refine ⟨fun t h h' => ?_, fun t h h' _ => ?_⟩
      · obtain ⟨s, rfl⟩ : ∃ s, t = s+1 := ⟨t-1, by omega⟩
        have := left hX hY (t := s) (k := L-j) (by omega) (by omega) (ih.1 s (by omega) (by omega))
          (ih.1 _ (by omega) (by omega)) (ih.1 _ (by omega) (by omega))
          (by have := ih.2 (s+1) (by omega) (by omega) (by omega)
              rwa [show L+1-j = L-j+1 by omega] at this)
        rwa [show L-j-1 = L-(j+1) by omega] at this
      · have := ih.1 t (by omega) (by omega)
        rwa [show L+1-(j+1) = L-j by omega]
  -- the two middle times
  have C : ∀ k, 1 ≤ k → k ≤ L → X (m-1) k = Y (m-1) k ∧ X (m-1+1) k = Y (m-1+1) k := by
    intro k h1 h2
    by_cases hk : k ≤ m
    · obtain ⟨j, rfl⟩ : ∃ j, k = j+1 := ⟨k-1, by omega⟩
      exact ⟨(A j).1 _ (by omega) (by omega), (A j).1 _ (by omega) (by omega)⟩
    · have := B (L-k) (by omega)
      rw [show L-(L-k) = k by omega] at this
      exact ⟨this.1 _ (by omega) (by omega), this.1 _ (by omega) (by omega)⟩
  -- run back to the start
  have D : ∀ s, s ≤ m-1 → ∀ k, 1 ≤ k → k ≤ L →
      X (m-1-s) k = Y (m-1-s) k ∧ X (m-1-s+1) k = Y (m-1-s+1) k := by
    intro s
    induction s with
    | zero => exact fun _ => C
    | succ s ih =>
      intro hs k h1 h2
      have ih := ih (by omega)
      rw [show m-1-s = m-1-(s+1)+1 by omega] at ih
      have full : ∀ k, k ≤ L+1 → X (m-1-(s+1)+1) k = Y (m-1-(s+1)+1) k := by
        intro k hk
        rcases Nat.eq_zero_or_pos k with rfl | h
        · exact o0 _ (by omega)
        · rcases Nat.lt_or_ge L k with h' | h'
          · obtain rfl : k = L+1 := by omega
            exact o1 _ (by omega)
          · exact (ih k h h').1
      exact ⟨bwd hX hY h1 h2 (ih k h1 h2).2 (ih k h1 h2).1 (full _ (by omega)) (full _ (by omega)), (ih k h1 h2).1⟩
  intro k h1 h2
  have := D (m-1) le_rfl k h1 h2
  simpa using this

/-- WRITING. Same content at the start (times 0,1) and at the end (times L, L+1): same inflow at the times 1..L. -/
theorem write_unique (hL : L = 2*m) (hm : 1 ≤ m) (hX : Sol Δ L X) (hY : Sol Δ L Y)
    (i0 : ∀ k, 1 ≤ k → k ≤ L → X 0 k = Y 0 k) (i1 : ∀ k, 1 ≤ k → k ≤ L → X 1 k = Y 1 k)
    (e0 : ∀ k, 1 ≤ k → k ≤ L → X L k = Y L k) (e1 : ∀ k, 1 ≤ k → k ≤ L → X (L+1) k = Y (L+1) k) :
    ∀ t, 1 ≤ t → t ≤ L → X t 0 = Y t 0 ∧ X t (L+1) = Y t (L+1) := by
  have A : ∀ t, (∀ k, 1 ≤ k → k ≤ L → t ≤ k → t + k ≤ L+1 → X t k = Y t k) ∧
      (∀ k, 1 ≤ k → k ≤ L → t+1 ≤ k → t+1 + k ≤ L+1 → X (t+1) k = Y (t+1) k) := by
    intro t
    induction t with
    | zero => exact ⟨fun k a b _ _ => i0 k a b, fun k a b _ _ => i1 k a b⟩
    | succ t ih =>
      refine ⟨ih.2, fun k a b c d => fwd hX hY a b (ih.1 k a b (by omega) (by omega)) (ih.2 k a b (by omega) (by omega))
        (ih.2 _ (by omega) (by omega) (by omega) (by omega)) (ih.2 _ (by omega) (by omega) (by omega) (by omega))⟩
  have B : ∀ s, s ≤ L → (∀ k, 1 ≤ k → k ≤ L → s ≤ k → s + k ≤ L+1 → X (L+1-s) k = Y (L+1-s) k) ∧
      (∀ k, 1 ≤ k → k ≤ L → s+1 ≤ k → s+1 + k ≤ L+1 → X (L-s) k = Y (L-s) k) := by
    intro s
    induction s with
    | zero => exact fun _ => ⟨fun k a b _ _ => e1 k a b, fun k a b _ _ => e0 k a b⟩
    | succ s ih =>
      intro hs
      have ih := ih (by omega)
      refine ⟨fun k a b c d => by rw [show L+1-(s+1) = L-s by omega]; exact ih.2 k a b c d, fun k a b c d => ?_⟩
      have p := ih.1; have r := ih.2
      rw [show L+1-s = L-(s+1)+2 by omega] at p; rw [show L-s = L-(s+1)+1 by omega] at r
      exact bwd hX hY a b (p k a b (by omega) (by omega)) (r k a b (by omega) (by omega))
        (r _ (by omega) (by omega) (by omega) (by omega)) (r _ (by omega) (by omega) (by omega) (by omega))
  have mid : ∀ k, k = m ∨ k = m+1 → ∀ t, t ≤ L+1 → X t k = Y t k := by
    intro k hk t ht
    by_cases h : t ≤ m
    · exact (A t).1 k (by omega) (by omega) (by omega) (by omega)
    · have := (B (L+1-t) (by omega)).1 k (by omega) (by omega) (by omega) (by omega)
      rwa [show L+1-(L+1-t) = t by omega] at this
  have ends : ∀ t, t = 0 ∨ t = L+1 → ∀ k, 1 ≤ k → k ≤ L → X t k = Y t k := by
    rintro t (rfl | rfl) k a b
    · exact i0 k a b
    · exact e1 k a b
  have Lft : ∀ j, j + 1 ≤ m → ∀ t, t ≤ L+1 → X t (m-j) = Y t (m-j) ∧ X t (m-j+1) = Y t (m-j+1) := by
    intro j
    induction j with
    | zero => exact fun _ t ht => ⟨mid _ (.inl rfl) t ht, mid _ (.inr rfl) t ht⟩
    | succ j ih =>
      intro hj t ht
      have ih := ih (by omega)
      rw [show m-(j+1)+1 = m-j by omega]
      refine ⟨?_, (ih t ht).1⟩
      by_cases h : t = 0 ∨ t = L+1
      · exact ends t h _ (by omega) (by omega)
      · obtain ⟨s, rfl⟩ : ∃ s, t = s+1 := ⟨t-1, by omega⟩
        exact left hX hY (t := s) (k := m-j) (by omega) (by omega) (ih s (by omega)).1 (ih _ (by omega)).1
          (ih _ (by omega)).1 (ih _ (by omega)).2
  have Rgt : ∀ j, j + 1 ≤ m → ∀ t, t ≤ L+1 → X t (m+1+j) = Y t (m+1+j) ∧ X t (m+j) = Y t (m+j) := by
    intro j
    induction j with
    | zero => exact fun _ t ht => ⟨mid _ (.inr rfl) t ht, mid _ (.inl rfl) t ht⟩
    | succ j ih =>
      intro hj t ht
      have ih := ih (by omega)
      rw [show m+(j+1) = m+1+j by omega]
      refine ⟨?_, (ih t ht).1⟩
      by_cases h : t = 0 ∨ t = L+1
      · exact ends t h _ (by omega) (by omega)
      · obtain ⟨s, rfl⟩ : ∃ s, t = s+1 := ⟨t-1, by omega⟩
        exact right hX hY (t := s) (k := m+1+j) (by omega) (by omega) (ih s (by omega)).1 (ih _ (by omega)).1
          (ih _ (by omega)).1 (by rw [show m+1+j-1 = m+j by omega]; exact (ih _ (by omega)).2)
  intro t h1 h2
  obtain ⟨s, rfl⟩ : ∃ s, t = s+1 := ⟨t-1, by omega⟩
  have l := Lft (m-1) (by omega); have r := Rgt (m-1) (by omega)
  rw [show m-(m-1) = 1 by omega] at l; rw [show m+1+(m-1) = L by omega, show m+(m-1) = L-1 by omega] at r
  constructor
  · simpa using left hX hY (t := s) (k := 1) le_rfl (by omega) (l s (by omega)).1 (l _ (by omega)).1
      (l _ (by omega)).1 (l _ (by omega)).2
  · exact right hX hY (t := s) (k := L) (by omega) le_rfl (r s (by omega)).1 (r _ (by omega)).1
      (r _ (by omega)).1 (r _ (by omega)).2

/-- the field made from a start (a,b) and a given outside (u at layer 0, w at layer L+1) -/
def fld (Δ : ℕ → ℕ → G → G) (L : ℕ) (a b u w : ℕ → G) : ℕ → ℕ → G
  | 0, k => if k = 0 then u 0 else if k = L+1 then w 0 else a k
  | 1, k => if k = 0 then u 1 else if k = L+1 then w 1 else b k
  | t+2, k => if k = 0 then u (t+2) else if k = L+1 then w (t+2) else
      fld Δ L a b u w (t+1) (k+1) + fld Δ L a b u w (t+1) (k-1) + Δ (t+1) k (fld Δ L a b u w (t+1) k)
        - fld Δ L a b u w t k

theorem fld_sol (a b u w : ℕ → G) : Sol Δ L (fld Δ L a b u w) := by
  intro t k h1 h2
  rw [fld, if_neg (by omega), if_neg (by omega)]; abel

theorem fld_zero (a b u w : ℕ → G) (t : ℕ) : fld Δ L a b u w t 0 = u t := by
  rcases t with _ | _ | t <;> simp [fld]
theorem fld_top (a b u w : ℕ → G) (t : ℕ) : fld Δ L a b u w t (L+1) = w t := by
  rcases t with _ | _ | t <;> simp [fld]

/-- extend L symbols to a sequence, first symbol at place s -/
def ext (s : ℕ) (v : Fin L → G) (k : ℕ) : G := if h : k - s < L then v ⟨k - s, h⟩ else 0
theorem ext_at (s : ℕ) (v : Fin L → G) (i : Fin L) : ext s v (i + s) = v i := by simp [ext]

/-- EVERY content can be turned into EVERY other content in L ticks through the two faces, by exactly one inflow. -/
theorem write_any [Finite G] (hL : L = 2*m) (hm : 1 ≤ m) (a b : ℕ → G) (c d : Fin L → G) :
    ∃! p : (Fin L → G) × (Fin L → G), ∀ i : Fin L,
      fld Δ L a b (ext 1 p.1) (ext 1 p.2) L (i+1) = c i ∧ fld Δ L a b (ext 1 p.1) (ext 1 p.2) (L+1) (i+1) = d i := by
  let Φ : (Fin L → G) × (Fin L → G) → (Fin L → G) × (Fin L → G) := fun p =>
    (fun i => fld Δ L a b (ext 1 p.1) (ext 1 p.2) L (i+1), fun i => fld Δ L a b (ext 1 p.1) (ext 1 p.2) (L+1) (i+1))
  have inj : Function.Injective Φ := by
    intro p r h
    have h0 := fun i => congrFun (congrArg Prod.fst h) i
    have h1 := fun i => congrFun (congrArg Prod.snd h) i
    have key := write_unique hL hm (fld_sol (Δ := Δ) a b (ext 1 p.1) (ext 1 p.2)) (fld_sol a b (ext 1 r.1) (ext 1 r.2))
      (fun k h1 h2 => by simp [fld, show k ≠ 0 by omega, show k ≠ L+1 by omega])
      (fun k h1 h2 => by simp [fld, show k ≠ 0 by omega, show k ≠ L+1 by omega])
      (fun k hk hk' => by have := h0 ⟨k-1, by omega⟩; simpa [Φ, Nat.sub_add_cancel hk] using this)
      (fun k hk hk' => by have := h1 ⟨k-1, by omega⟩; simpa [Φ, Nat.sub_add_cancel hk] using this)
    refine Prod.ext (funext fun i => ?_) (funext fun i => ?_)
    · have := (key (i+1) (by omega) (by omega)).1
      rwa [fld_zero, fld_zero, ext_at, ext_at] at this
    · have := (key (i+1) (by omega) (by omega)).2
      rwa [fld_top, fld_top, ext_at, ext_at] at this
  have bij := Finite.injective_iff_bijective.1 inj
  obtain ⟨p, hp, un⟩ := bij.existsUnique (c, d)
  refine ⟨p, fun i => ⟨congrFun (congrArg Prod.fst hp) i, congrFun (congrArg Prod.snd hp) i⟩, fun r hr => un r ?_⟩
  exact Prod.ext (funext fun i => (hr i).1) (funext fun i => (hr i).2)

/-- With a fixed outside, contents and face records of L ticks are in one-to-one correspondence:
    2 faces × L ticks symbols, as many as the box holds. -/
theorem read_any [Finite G] (hL : L = 2*m) (hm : 1 ≤ m) (u w : ℕ → G) (c d : Fin L → G) :
    ∃! p : (Fin L → G) × (Fin L → G), ∀ t : Fin L,
      fld Δ L (ext 1 p.1) (ext 1 p.2) u w t 1 = c t ∧ fld Δ L (ext 1 p.1) (ext 1 p.2) u w t L = d t := by
  let Φ : (Fin L → G) × (Fin L → G) → (Fin L → G) × (Fin L → G) := fun p =>
    (fun t => fld Δ L (ext 1 p.1) (ext 1 p.2) u w t 1, fun t => fld Δ L (ext 1 p.1) (ext 1 p.2) u w t L)
  have inj : Function.Injective Φ := by
    intro p r h
    have h0 := fun i => congrFun (congrArg Prod.fst h) i
    have h1 := fun i => congrFun (congrArg Prod.snd h) i
    have key := read_unique hL hm (fld_sol (Δ := Δ) (ext 1 p.1) (ext 1 p.2) u w) (fld_sol (ext 1 r.1) (ext 1 r.2) u w)
      (fun t _ => by rw [fld_zero, fld_zero]) (fun t _ => by rw [fld_top, fld_top])
      (fun t ht => h0 ⟨t, ht⟩) (fun t ht => h1 ⟨t, ht⟩)
    refine Prod.ext (funext fun i => ?_) (funext fun i => ?_)
    · have := (key (i+1) (by omega) (by omega)).1
      simpa [fld, show (i:ℕ) ≠ L by omega, ext_at] using this
    · have := (key (i+1) (by omega) (by omega)).2
      simpa [fld, show (i:ℕ) ≠ L by omega, ext_at] using this
  have bij := Finite.injective_iff_bijective.1 inj
  obtain ⟨p, hp, un⟩ := bij.existsUnique (c, d)
  refine ⟨p, fun i => ⟨congrFun (congrArg Prod.fst hp) i, congrFun (congrArg Prod.snd hp) i⟩, fun r hr => un r ?_⟩
  exact Prod.ext (funext fun i => (hr i).1) (funext fun i => (hr i).2)

/-- the cubic instance: one layer = cross-section S, in-layer neighbours nb, cells beside the box side -/
def cubic {S : Type*} {q : ℕ} (nb : S → Finset S) (side : ℕ → ℕ → S → ZMod q) :
    ℕ → ℕ → (S → ZMod q) → (S → ZMod q) := fun t k g p => ∑ r ∈ nb p, g r + side t k p

/-- number of contents of an L×L×L box: exponent 2 L^3 -/
theorem contents (q L : ℕ) [NeZero q] :
    Nat.card ((Fin L → (Fin L × Fin L → ZMod q)) × (Fin L → (Fin L × Fin L → ZMod q))) = q ^ (2 * L^3) := by
  simp [Nat.card_eq_fintype_card, ← pow_mul]; rw [← pow_add]; ring_nf

/-- no constant c turns the surface 6 L^2 into a bound for 2 L^3 -/
theorem no_area_bound (c : ℕ) : ∃ L, c * (6 * L^2) < 2 * L^3 := ⟨3*c+1, by
  have := Nat.pow_pos (n := 2) (show 0 < 3*c+1 by omega)
  calc c * (6 * (3*c+1)^2) < c * (6 * (3*c+1)^2) + 2 * (3*c+1)^2 := by omega
    _ = 2 * (3*c+1)^3 := by ring⟩

#print axioms read_unique
#print axioms write_unique
#print axioms write_any
#print axioms read_any
#print axioms contents
#print axioms no_area_bound
end Volume
