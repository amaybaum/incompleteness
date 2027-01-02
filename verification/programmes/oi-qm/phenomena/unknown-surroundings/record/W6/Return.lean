/-! Rounded rule, two values, raw rule on ℤ³ (core Lean).  A bit that leaves the observer completely and comes back with certainty, whatever the surroundings are. -/
namespace Return
abbrev Slice := Int → Int → Int → Bool
/-- number of ones among the six neighbours -/
def S (A : Slice) (x y z : Int) : Nat :=
  (A (x-1) y z).toNat + (A (x+1) y z).toNat + (A x (y-1) z).toNat + (A x (y+1) z).toNat + (A x y (z-1)).toNat + (A x y (z+1)).toNat
def F (n : Nat) : Bool := decide (2 ≤ n ∧ n ≤ 4)
def run (A B : Slice) : Nat → Slice
  | 0 => A
  | 1 => B
  | t+2 => fun x y z => xor (run A B t x y z) (F (S (run A B (t+1)) x y z))
theorem le1 (v : Bool) : v.toNat ≤ 1 := by cases v <;> decide
def b2i (b : Bool) : Int := b.toNat
/-- this is the rounded rule X(t+1) = (⌊(m+1)/3⌋ − X(t−1)) mod 2 -/
theorem rounded (A B : Slice) (t : Nat) (x y z : Int) :
    b2i (run A B (t+2) x y z) = (((S (run A B (t+1)) x y z : Int) + 1) / 3 - b2i (run A B t x y z)) % 2 := by
  have h : S (run A B (t+1)) x y z ≤ 6 := by
    unfold S
    have a := le1 (run A B (t+1) (x-1) y z); have b := le1 (run A B (t+1) (x+1) y z); have c := le1 (run A B (t+1) x (y-1) z)
    have d := le1 (run A B (t+1) x (y+1) z); have e := le1 (run A B (t+1) x y (z-1)); have f := le1 (run A B (t+1) x y (z+1)); omega
  show b2i (xor (run A B t x y z) (F (S (run A B (t+1)) x y z))) = _
  generalize S (run A B (t+1)) x y z = m at *
  unfold b2i F
  cases run A B t x y z <;> by_cases c : 2 ≤ m ∧ m ≤ 4 <;> simp [c] <;> omega

/-! ### 1. Forced flips -/
/-- known neighbours: c1 of them surely one, c0 surely zero, the rest unknown.  Two of each force the flip. -/
theorem forced (m c0 c1 : Nat) (h0 : 2 ≤ c0) (h1 : 2 ≤ c1) (a : c1 ≤ m) (b : m + c0 ≤ 6) : F m = true := by
  unfold F; simp; omega
/-- with three or more unknown neighbours nothing is forced: both answers occur -/
theorem need_four : ∀ (u : Fin 7) (k : Fin 7), 3 ≤ u.val → k.val + u.val ≤ 6 → ∃ i j : Fin 7, i.val ≤ u.val ∧ j.val ≤ u.val ∧ F (k.val + i.val) ≠ F (k.val + j.val) := by decide

/-! ### 2. The bit goes next door: a pairing of whole starts, for every start and every cell n -/
def flip (n : Int × Int × Int) (B : Slice) : Slice := fun x y z => if (x, y, z) = n then !(B x y z) else B x y z
/-- partner start: n flipped in slice 1, slice 0 corrected where that would show in slice 2 -/
def partner (n : Int × Int × Int) (A B : Slice) : Slice := fun x y z => xor (A x y z) (xor (F (S B x y z)) (F (S (flip n B) x y z)))
theorem flip_flip (n B) : flip n (flip n B) = B := by
  funext x y z; unfold flip; split <;> simp
theorem partner_partner (n A B) : partner n (partner n A B) (flip n B) = A := by
  funext x y z; unfold partner; rw [flip_flip]
  cases A x y z <;> cases F (S B x y z) <;> cases F (S (flip n B) x y z) <;> rfl
theorem at2 (n A B) : run (partner n A B) (flip n B) 2 = run A B 2 := by
  funext x y z
  show xor (partner n A B x y z) (F (S (flip n B) x y z)) = xor (A x y z) (F (S B x y z))
  unfold partner
  cases A x y z <;> cases F (S B x y z) <;> cases F (S (flip n B) x y z) <;> rfl
/-- slices 1, 2, 3 of the two worlds differ in the cell n only -/
theorem only_n (n A B x y z) (h : (x, y, z) ≠ n) :
    run (partner n A B) (flip n B) 1 x y z = run A B 1 x y z ∧ run (partner n A B) (flip n B) 2 x y z = run A B 2 x y z ∧ run (partner n A B) (flip n B) 3 x y z = run A B 3 x y z := by
  have e : flip n B x y z = B x y z := by unfold flip; rw [ite_eq_right h]
  refine ⟨e, by rw [at2], ?_⟩
  show xor (flip n B x y z) (F (S (run (partner n A B) (flip n B) 2) x y z)) = xor (B x y z) (F (S (run A B 2) x y z))
  rw [at2, e]

/-! ### 3. The ring of eight columns, period 4.  1, 0 = known, 2 = not known (centre and everything outside) -/
def L : List Nat := [1,0,0, 0,2,0, 0,0,1,   1,1,1, 0,2,0, 1,1,1,   0,0,1, 0,2,0, 1,0,0,   1,0,1, 1,2,1, 1,0,1]
def T (x y r : Int) : Nat := if 0 ≤ x ∧ x ≤ 2 ∧ 0 ≤ y ∧ y ≤ 2 then L.getD (x + 3*y + 9*r).toNat 2 else 2
def one (a : Nat) : Nat := if a = 1 then 1 else 0
def nul (a : Nat) : Nat := if a = 0 then 1 else 0
def c1 (x y r p q : Int) : Nat := one (T (x-1) y r) + one (T (x+1) y r) + one (T x (y-1) r) + one (T x (y+1) r) + one (T x y p) + one (T x y q)
def c0 (x y r p q : Int) : Nat := nul (T (x-1) y r) + nul (T (x+1) y r) + nul (T x (y-1) r) + nul (T x (y+1) r) + nul (T x y p) + nul (T x y q)
theorem four (z : Int) : (z % 4 = 0 ∧ (z-1) % 4 = 3 ∧ (z+1) % 4 = 1) ∨ (z % 4 = 1 ∧ (z-1) % 4 = 0 ∧ (z+1) % 4 = 2) ∨ (z % 4 = 2 ∧ (z-1) % 4 = 1 ∧ (z+1) % 4 = 3) ∨ (z % 4 = 3 ∧ (z-1) % 4 = 2 ∧ (z+1) % 4 = 0) := by omega
/-- every ring cell, and the centre at heights 1 and 3 mod 4, has two known ones and two known zeros beside it -/
theorem two (x y z : Int) (h : T x y (z%4) ≠ 2 ∨ (x = 1 ∧ y = 1 ∧ (z%4 = 1 ∨ z%4 = 3))) : 2 ≤ c1 x y (z%4) ((z-1)%4) ((z+1)%4) ∧ 2 ≤ c0 x y (z%4) ((z-1)%4) ((z+1)%4) := by
  have bx : 0 ≤ x ∧ x ≤ 2 ∧ 0 ≤ y ∧ y ≤ 2 := by
    rcases h with h | h
    · unfold T at h; split at h
      · assumption
      · exact absurd rfl h
    · omega
  have hx : x = 0 ∨ x = 1 ∨ x = 2 := by omega
  have hy : y = 0 ∨ y = 1 ∨ y = 2 := by omega
  rcases four z with ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩ <;> rw [b, c] <;> rw [a] at h ⊢ <;> clear a b c bx <;>
    rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;> revert h <;> decide

def half (t : Nat) : Bool := decide ((t/2) % 2 = 1)
theorem half2 (t) : half (t+2) = !half t := by unfold half; by_cases h : (t/2) % 2 = 1 <;> simp [h] <;> omega
/-- what a known neighbour contributes -/
theorem contrib (a : Nat) (v c : Bool) (h : a ≠ 2 → v = xor (decide (a = 1)) c) : one a ≤ (xor v c).toNat ∧ nul a + (xor v c).toNat ≤ 1 := by
  unfold one nul
  by_cases h1 : a = 1
  · subst h1; have := h (by decide); subst this; cases c <;> decide
  · by_cases h0 : a = 0
    · subst h0; have := h (by decide); subst this; cases c <;> decide
    · simp [h1, h0]; cases v <;> cases c <;> decide
theorem tn (v c : Bool) : v.toNat = if c then 1 - (xor v c).toNat else (xor v c).toNat := by cases v <;> cases c <;> rfl

/-- Z t = the heights at which the ring is still exact at slice t.  Z = everything: endless ring.  Z t = |z| + t ≤ 4: finite block. -/
structure Range (Z : Nat → Int → Prop) : Prop where
  old : ∀ t z, Z (t+2) z → Z t z
  mid : ∀ t z, Z (t+2) z → Z (t+1) z
  dn : ∀ t z, Z (t+2) z → Z (t+1) (z-1)
  up : ∀ t z, Z (t+2) z → Z (t+1) (z+1)
/-- the only thing that is known at the start: the ring -/
def Ring (Z : Nat → Int → Prop) (A B : Slice) : Prop := ∀ x y z, T x y (z%4) ≠ 2 → (Z 0 z → A x y z = decide (T x y (z%4) = 1)) ∧ (Z 1 z → B x y z = decide (T x y (z%4) = 1))

theorem fires {Z} (hZ : Range Z) (X : Slice) (t : Nat) (x y z : Int) (inn : Z (t+2) z)
    (k : ∀ x y z, T x y (z%4) ≠ 2 → Z (t+1) z → X x y z = xor (decide (T x y (z%4) = 1)) (half (t+1)))
    (h : T x y (z%4) ≠ 2 ∨ (x = 1 ∧ y = 1 ∧ (z%4 = 1 ∨ z%4 = 3))) : F (S X x y z) = true := by
  obtain ⟨p, q⟩ := two x y z h
  have m := hZ.mid _ _ inn; have d := hZ.dn _ _ inn; have u := hZ.up _ _ inn
  have a1 := contrib _ (X (x-1) y z) (half (t+1)) (fun e => k _ _ _ e m)
  have a2 := contrib _ (X (x+1) y z) (half (t+1)) (fun e => k _ _ _ e m)
  have a3 := contrib _ (X x (y-1) z) (half (t+1)) (fun e => k _ _ _ e m)
  have a4 := contrib _ (X x (y+1) z) (half (t+1)) (fun e => k _ _ _ e m)
  have a5 := contrib _ (X x y (z-1)) (half (t+1)) (fun e => k _ _ _ e d)
  have a6 := contrib _ (X x y (z+1)) (half (t+1)) (fun e => k _ _ _ e u)
  unfold c1 at p; unfold c0 at q
  unfold F S
  rw [tn (X (x-1) y z) (half (t+1)), tn (X (x+1) y z) (half (t+1)), tn (X x (y-1) z) (half (t+1)), tn (X x (y+1) z) (half (t+1)), tn (X x y (z-1)) (half (t+1)), tn (X x y (z+1)) (half (t+1))]
  generalize half (t+1) = c at a1 a2 a3 a4 a5 a6 ⊢
  clear k
  cases c <;> simp only [Bool.false_eq_true, ite_true, ite_false, decide_eq_true_eq] at * <;> omega

/-- the ring keeps its values, whatever is inside the hole and outside -/
theorem ring {Z} (hZ : Range Z) (A B : Slice) (h : Ring Z A B) : ∀ t x y z, T x y (z%4) ≠ 2 → Z t z → run A B t x y z = xor (decide (T x y (z%4) = 1)) (half t) := by
  have key : ∀ t, (∀ x y z, T x y (z%4) ≠ 2 → Z t z → run A B t x y z = xor (decide (T x y (z%4) = 1)) (half t)) ∧
      (∀ x y z, T x y (z%4) ≠ 2 → Z (t+1) z → run A B (t+1) x y z = xor (decide (T x y (z%4) = 1)) (half (t+1))) := by
    intro t
    induction t with
    | zero => exact ⟨fun x y z e i => by rw [show half 0 = false from rfl, Bool.xor_false]; exact (h x y z e).1 i, fun x y z e i => by rw [show half (0+1) = false from rfl, Bool.xor_false]; exact (h x y z e).2 i⟩
    | succ t ih =>
      refine ⟨ih.2, fun x y z e i => ?_⟩
      show xor (run A B t x y z) (F (S (run A B (t+1)) x y z)) = xor (decide (T x y (z%4) = 1)) (half (t+2))
      rw [fires hZ _ t x y z i ih.2 (Or.inl e), ih.1 x y z e (hZ.old _ _ i), half2]
      cases decide (T x y (z%4) = 1) <;> cases half t <;> rfl
  exact fun t => (key t).1

/-- centre cells at heights 1 and 3 mod 4 toggle always: the unknown cell n keeps its secret, the plug p its known value -/
theorem centre {Z} (hZ : Range Z) (A B : Slice) (h : Ring Z A B) (t : Nat) (z : Int) (hz : z%4 = 1 ∨ z%4 = 3) (i : Z (t+2) z) : run A B (t+2) 1 1 z = !(run A B t 1 1 z) := by
  show xor (run A B t 1 1 z) (F (S (run A B (t+1)) 1 1 z)) = _
  rw [fires hZ _ t 1 1 z i (fun x y z e j => ring hZ A B h (t+1) x y z e j) (Or.inr ⟨rfl, rfl, hz⟩)]
  cases run A B t 1 1 z <;> rfl
theorem centre' {Z} (hZ : Range Z) (A B : Slice) (h : Ring Z A B) (z : Int) (hz : z%4 = 1 ∨ z%4 = 3) :
    ∀ k, (Z (2*k) z → run A B (2*k) 1 1 z = xor (A 1 1 z) (decide (k%2 = 1))) ∧ (Z (2*k+1) z → run A B (2*k+1) 1 1 z = xor (B 1 1 z) (decide (k%2 = 1))) := by
  intro k
  induction k with
  | zero => exact ⟨fun _ => by simp [run], fun _ => by simp [run]⟩
  | succ k ih =>
    have e : decide ((k+1)%2 = 1) = !decide (k%2 = 1) := by by_cases h : k%2 = 1 <;> simp [h] <;> omega
    refine ⟨fun i => ?_, fun i => ?_⟩
    · have i : Z (2*k+2) z := i
      show run A B (2*k+2) 1 1 z = _
      rw [centre hZ A B h _ z hz i, ih.1 (hZ.old _ _ i), e]; cases A 1 1 z <;> cases decide (k%2 = 1) <;> rfl
    · have i : Z (2*k+1+2) z := i
      show run A B (2*k+1+2) 1 1 z = _
      rw [centre hZ A B h _ z hz i, ih.2 (hZ.old _ _ i), e]; cases B 1 1 z <;> cases decide (k%2 = 1) <;> rfl
theorem half_even (k) : half (2*k) = decide (k%2 = 1) := by unfold half; congr 2; omega
theorem half_odd (k) : half (2*k+1) = decide (k%2 = 1) := by unfold half; congr 2; omega

/-- the plug p just below s has value 1 in both start slices -/
def Plug (Z : Nat → Int → Prop) (A B : Slice) (m : Int) : Prop := (Z 0 (4*m-1) → A 1 1 (4*m-1) = true) ∧ (Z 1 (4*m-1) → B 1 1 (4*m-1) = true)
theorem plug {Z} (hZ : Range Z) (A B : Slice) (h : Ring Z A B) (m : Int) (p : Plug Z A B m) (t : Nat) (i : Z t (4*m-1)) (o : ∀ t z, Z (t+2) z → Z 0 z ∧ Z 1 z) : run A B t 1 1 (4*m-1) = !half t := by
  have c := centre' hZ A B h (4*m-1) (Or.inr (by omega)) (t/2)
  by_cases e : t % 2 = 0
  · have q : t = 2*(t/2) := by omega
    have i' : Z (2*(t/2)) (4*m-1) := by rw [← q]; exact i
    have a : A 1 1 (4*m-1) = true := by
      match t, i with
      | 0, i => exact p.1 i
      | 1, _ => exact absurd e (by decide)
      | t+2, i => exact p.1 (o _ _ i).1
    rw [q, c.1 i', half_even, a]; cases decide ((t/2)%2 = 1) <;> rfl
  · have q : t = 2*(t/2)+1 := by omega
    have i' : Z (2*(t/2)+1) (4*m-1) := by rw [← q]; exact i
    have a : B 1 1 (4*m-1) = true := by
      match t, i with
      | 0, _ => exact absurd rfl e
      | 1, i => exact p.2 i
      | t+2, i => exact p.2 (o _ _ i).2
    rw [q, c.2 i', half_odd, a]; cases decide ((t/2)%2 = 1) <;> rfl

/-- one step of the stored cell s = (1,1,4m): it takes up the deviation of n = (1,1,4m+1) -/
theorem stepS {Z} (hZ : Range Z) (o : ∀ t z, Z (t+2) z → Z 0 z ∧ Z 1 z) (A B : Slice) (h : Ring Z A B) (m : Int) (p : Plug Z A B m) (t : Nat) (i : Z (t+2) (4*m)) :
    run A B (t+2) 1 1 (4*m) = xor (run A B t 1 1 (4*m)) (xor (run A B (t+1) 1 1 (4*m+1)) (half (t+1))) := by
  have r : (4*m) % 4 = 0 := by omega
  have d := hZ.mid _ _ i
  have k : ∀ x y, T x y 0 ≠ 2 → run A B (t+1) x y (4*m) = xor (decide (T x y 0 = 1)) (half (t+1)) := by
    intro x y e; have := ring hZ A B h (t+1) x y (4*m) (by rw [r]; exact e) d; rw [r] at this; exact this
  have s1 := k (1-1) 1 (by decide); have s2 := k (1+1) 1 (by decide); have s3 := k 1 (1-1) (by decide); have s4 := k 1 (1+1) (by decide)
  have s5 := plug hZ A B h m p (t+1) (hZ.dn _ _ i) o
  show xor (run A B t 1 1 (4*m)) (F (S (run A B (t+1)) 1 1 (4*m))) = _
  unfold S; rw [s1, s2, s3, s4, s5]
  cases half (t+1) <;> cases run A B (t+1) 1 1 (4*m+1) <;> congr 1

/-- **The stored cell at every slice**: even slices b, b ⊕ h₁, b, b ⊕ h₁ …; odd slices likewise with h₀.  h₀, h₁ = unknown start values of n. -/
theorem shown {Z} (hZ : Range Z) (o : ∀ t z, Z (t+2) z → Z 0 z ∧ Z 1 z) (A B : Slice) (h : Ring Z A B) (m : Int) (p : Plug Z A B m) : ∀ k,
    (Z (2*k) (4*m) → run A B (2*k) 1 1 (4*m) = xor (A 1 1 (4*m)) (decide (k%2 = 1) && B 1 1 (4*m+1))) ∧
    (Z (2*k+1) (4*m) → run A B (2*k+1) 1 1 (4*m) = xor (B 1 1 (4*m)) (decide (k%2 = 1) && A 1 1 (4*m+1))) := by
  intro k
  have hn : (4*m+1) % 4 = 1 ∨ (4*m+1) % 4 = 3 := Or.inl (by omega)
  induction k with
  | zero => exact ⟨fun _ => by simp [run], fun _ => by simp [run]⟩
  | succ k ih =>
    have e : decide ((k+1)%2 = 1) = !decide (k%2 = 1) := by by_cases h : k%2 = 1 <;> simp [h] <;> omega
    refine ⟨fun i => ?_, fun i => ?_⟩
    · have i : Z (2*k+2) (4*m) := i
      show run A B (2*k+2) 1 1 (4*m) = _
      rw [stepS hZ o A B h m p _ i, ih.1 (hZ.old _ _ i), (centre' hZ A B h _ hn k).2 (hZ.up _ _ i), half_odd, e]
      cases A 1 1 (4*m) <;> cases B 1 1 (4*m+1) <;> cases decide (k%2 = 1) <;> rfl
    · have i : Z (2*k+1+2) (4*m) := i
      show run A B (2*k+1+2) 1 1 (4*m) = _
      have u := (centre' hZ A B h _ hn (k+1)).1 (hZ.up _ _ i)
      rw [stepS hZ o A B h m p _ i, ih.2 (hZ.old _ _ i), show 2*k+1+1 = 2*(k+1) from by omega, u, half_even, e]
      cases B 1 1 (4*m) <;> cases A 1 1 (4*m+1) <;> cases decide (k%2 = 1) <;> rfl

/-! ### 4. Endless ring: lost and returned for ever -/
def All : Nat → Int → Prop := fun _ _ => True
theorem all : Range All := ⟨fun _ _ _ => trivial, fun _ _ _ => trivial, fun _ _ _ => trivial, fun _ _ _ => trivial⟩
/-- the observer: the ring, all plugs, and the cells s at heights 4m -/
def Obs (x y z : Int) : Prop := T x y (z%4) ≠ 2 ∨ (x = 1 ∧ y = 1 ∧ (z%4 = 0 ∨ z%4 = 3))
def Start (A B : Slice) : Prop := Ring All A B ∧ ∀ m, Plug All A B m
/-- **Return for ever**: s shows its bit at the slices 4j, for every surroundings and every hidden value -/
theorem returned (A B : Slice) (h : Start A B) (m : Int) (j : Nat) : run A B (4*j) 1 1 (4*m) = A 1 1 (4*m) := by
  have := (shown all (fun _ _ _ => ⟨trivial, trivial⟩) A B h.1 m (h.2 m) (2*j)).1 trivial
  rw [show 2*(2*j) = 4*j from by omega] at this; rw [this]; simp
/-- **Loss for ever**: change all the bits at will and the hidden cells n in slice 1 accordingly (b ⊕ h₁ kept); the rest of the two worlds may differ in any way.
Then the whole observer is the same at slices 1, 2, 3 mod 4. -/
theorem lost (A B A' B' : Slice) (h : Start A B) (h' : Start A' B') (s1 : ∀ m, B' 1 1 (4*m) = B 1 1 (4*m)) (n0 : ∀ m, A' 1 1 (4*m+1) = A 1 1 (4*m+1))
    (sum : ∀ m, xor (A' 1 1 (4*m)) (B' 1 1 (4*m+1)) = xor (A 1 1 (4*m)) (B 1 1 (4*m+1))) (t : Nat) (ht : t % 4 ≠ 0) (x y z : Int) (hO : Obs x y z) :
    run A' B' t x y z = run A B t x y z := by
  have o : ∀ (t : Nat) (z : Int), All (t+2) z → All 0 z ∧ All 1 z := fun _ _ _ => ⟨trivial, trivial⟩
  rcases hO with e | ⟨rfl, rfl, e | e⟩
  · rw [ring all A B h.1 t x y z e trivial, ring all A' B' h'.1 t x y z e trivial]
  · obtain ⟨m, rfl⟩ : ∃ m, z = 4*m := ⟨z/4, by omega⟩
    have a := shown all o A B h.1 m (h.2 m) (t/2); have a' := shown all o A' B' h'.1 m (h'.2 m) (t/2)
    by_cases q : t % 2 = 0
    · have r : t = 2*(t/2) := by omega
      have w : (t/2) % 2 = 1 := by omega
      have b := a.1 trivial; have b' := a'.1 trivial
      rw [← r] at b b'; rw [b, b']; simp only [w, decide_true, Bool.true_and]; exact sum m
    · have r : t = 2*(t/2)+1 := by omega
      have b := a.2 trivial; have b' := a'.2 trivial
      rw [← r] at b b'; rw [b, b', s1, n0]
  · obtain ⟨m, rfl⟩ : ∃ m, z = 4*m-1 := ⟨(z+1)/4, by omega⟩
    rw [plug all A B h.1 m (h.2 m) t trivial o, plug all A' B' h'.1 m (h'.2 m) t trivial o]

/-! ### 5. Finite block, 58 known cells: eight columns of height 7, the plug (1,1,−1) and s = (1,1,0).  Everything else in space is arbitrary. -/
def Bl : Nat → Int → Prop := fun t z => -3 ≤ z ∧ z ≤ 3 ∧ z + t ≤ 4 ∧ (t:Int) - 4 ≤ z
theorem bl : Range Bl := by constructor <;> intro t z h <;> unfold Bl at * <;> omega
def Block (A B : Slice) : Prop := (∀ x y z, T x y (z%4) ≠ 2 → -3 ≤ z → z ≤ 3 → A x y z = decide (T x y (z%4) = 1) ∧ B x y z = decide (T x y (z%4) = 1)) ∧ A 1 1 (-1) = true ∧ B 1 1 (-1) = true
def n : Int × Int × Int := (1, 1, 1)
theorem back (A B : Slice) (h : Block A B) : run A B 4 1 1 0 = A 1 1 0 := by
  have r : Ring Bl A B := fun x y z e => ⟨fun i => (h.1 x y z e i.1 i.2.1).1, fun i => (h.1 x y z e i.1 i.2.1).2⟩
  have o : ∀ t z, Bl (t+2) z → Bl 0 z ∧ Bl 1 z := by intro t z h; unfold Bl at *; omega
  have := (shown bl o A B r 0 ⟨fun _ => h.2.1, fun _ => h.2.2⟩ 2).1 (by unfold Bl; omega)
  simpa using this
theorem sens {f f' : Nat} (h : F f = true) (h' : F f' = true) (b : Bool) : xor b (xor (F f) (F f')) = b := by rw [h, h']; cases b <;> rfl
theorem S_far (n : Int × Int × Int) (B : Slice) (x y z : Int) (h1 : (x-1,y,z) ≠ n) (h2 : (x+1,y,z) ≠ n) (h3 : (x,y-1,z) ≠ n) (h4 : (x,y+1,z) ≠ n) (h5 : (x,y,z-1) ≠ n) (h6 : (x,y,z+1) ≠ n) :
    S (flip n B) x y z = S B x y z := by unfold S flip; rw [ite_eq_right h1, ite_eq_right h2, ite_eq_right h3, ite_eq_right h4, ite_eq_right h5, ite_eq_right h6]
/-- the block of the partner world is the same block with the bit reversed -/
theorem partner_block (A B : Slice) (h : Block A B) : Block (partner n A B) (flip n B) ∧ partner n A B 1 1 0 = !(A 1 1 0) ∧ flip n B 1 1 0 = B 1 1 0 := by
  have fl : ∀ x y z, ¬ (x = 1 ∧ y = 1 ∧ z = 1) → flip n B x y z = B x y z := by
    intro x y z q; unfold flip n; rw [ite_eq_right]; simp only [Prod.mk.injEq]; exact q
  have hB : ∀ x y z, T x y (z%4) ≠ 2 → -3 ≤ z → z ≤ 3 → flip n B x y z = decide (T x y (z%4) = 1) := by
    intro x y z e a b
    rw [fl x y z (by rintro ⟨rfl, rfl, rfl⟩; exact e (by decide))]; exact (h.1 x y z e a b).2
  refine ⟨⟨fun x y z e a b => ⟨?_, hB x y z e a b⟩, ?_, ?_⟩, ?_, ?_⟩
  · by_cases w : -2 ≤ z ∧ z ≤ 2
    · have fire : ∀ C : Slice, (∀ x y z, T x y (z%4) ≠ 2 → -3 ≤ z → z ≤ 3 → C x y z = decide (T x y (z%4) = 1)) → F (S C x y z) = true := by
        intro C hC
        refine fires bl C 0 x y z (by unfold Bl; omega) (fun x y z e i => ?_) (Or.inl e)
        rw [show half (0+1) = false from rfl, Bool.xor_false]; exact hC x y z e i.1 i.2.1
      unfold partner
      rw [sens (fire B fun x y z e a b => (h.1 x y z e a b).2) (fire _ hB)]; exact (h.1 x y z e a b).1
    · unfold partner
      rw [S_far n B x y z] <;> first | (simp [n]; omega) | skip
      rw [Bool.xor_self, Bool.xor_false]; exact (h.1 x y z e a b).1
  · unfold partner; rw [S_far n B 1 1 (-1)] <;> first | (simp [n]) | skip
    exact h.2.1
  · rw [fl _ _ _ (by omega)]; exact h.2.2
  · have v : ∀ x y, T x y 0 ≠ 2 → B x y 0 = decide (T x y 0 = 1) := fun x y e => (h.1 x y 0 e (by omega) (by omega)).2
    have s1 := v (1-1) 1 (by decide); have s2 := v (1+1) 1 (by decide); have s3 := v 1 (1-1) (by decide); have s4 := v 1 (1+1) (by decide)
    have s5 : B 1 1 (0-1) = true := h.2.2
    unfold partner S
    rw [fl (1-1) 1 0 (by omega), fl (1+1) 1 0 (by omega), fl 1 (1-1) 0 (by omega), fl 1 (1+1) 0 (by omega), fl 1 1 (0-1) (by omega), s1, s2, s3, s4, s5]
    rw [show flip n B 1 1 (0+1) = !(B 1 1 (0+1)) from by unfold flip n; rw [ite_eq_left (by simp)]]
    cases B 1 1 (0+1) <;> cases A 1 1 0 <;> rfl
  · exact fl 1 1 0 (by omega)
/-- **Forgotten, then returned with certainty.**  Any world whose start contains the block.  (1) At tick 4 the cell s shows b.  (2) There is a partner start with the
same block and the opposite bit, such that at ticks 2 and 3 (slices 1, 2, 3) ALL cells of space except n look the same.  (3) The partner of the partner is the start
itself, so partners pair off equally likely surroundings: exactly no information outside n. -/
theorem forgotten_and_returned (A B : Slice) (h : Block A B) :
    run A B 4 1 1 0 = A 1 1 0 ∧
    (Block (partner n A B) (flip n B) ∧ partner n A B 1 1 0 = !(A 1 1 0) ∧ flip n B 1 1 0 = B 1 1 0 ∧
      ∀ x y z, (x, y, z) ≠ n → run (partner n A B) (flip n B) 1 x y z = run A B 1 x y z ∧ run (partner n A B) (flip n B) 2 x y z = run A B 2 x y z ∧ run (partner n A B) (flip n B) 3 x y z = run A B 3 x y z) ∧
    (partner n (partner n A B) (flip n B) = A ∧ flip n (flip n B) = B) := by
  obtain ⟨a, b, c⟩ := partner_block A B h
  exact ⟨back A B h, ⟨a, b, c, fun x y z q => only_n n A B x y z q⟩, partner_partner n A B, flip_flip n B⟩

/-! ### 6. Stripe ring around one lane: the lane is the known one-line law c ⊕ (left or right) -/
def str (t : Nat) (x y : Int) : Bool := decide (((t:Int)/2 + x + y) % 2 = 1)
def side (x y : Int) : Prop := 0 ≤ x ∧ x ≤ 2 ∧ 0 ≤ y ∧ y ≤ 2 ∧ ¬ (x = 1 ∧ y = 1)
theorem str2 (t x y) : str (t+2) x y = !str t x y := by unfold str; by_cases h : ((t:Int)/2 + x + y) % 2 = 1 <;> simp [h] <;> omega
theorem strn (t x y) : str t (x-1) y = !str t x y ∧ str t (x+1) y = !str t x y ∧ str t x (y-1) = !str t x y ∧ str t x (y+1) = !str t x y := by
  unfold str; by_cases h : ((t:Int)/2 + x + y) % 2 = 1 <;> simp [h] <;> omega
theorem wall (A B : Slice) (h : ∀ x y z, side x y → A x y z = str 0 x y ∧ B x y z = str 1 x y) : ∀ t x y z, side x y → run A B t x y z = str t x y := by
  have key : ∀ t, (∀ x y z, side x y → run A B t x y z = str t x y) ∧ (∀ x y z, side x y → run A B (t+1) x y z = str (t+1) x y) := by
    intro t
    induction t with
    | zero => exact ⟨fun x y z e => (h x y z e).1, fun x y z e => (h x y z e).2⟩
    | succ t ih =>
      refine ⟨ih.2, fun x y z e => ?_⟩
      show xor (run A B t x y z) (F (S (run A B (t+1)) x y z)) = str (t+2) x y
      obtain ⟨n1, n2, n3, n4⟩ := strn (t+1) x y
      have u := ih.2 x y (z-1) e; have v := ih.2 x y (z+1) e
      have fx : F (S (run A B (t+1)) x y z) = true := by
        have hx : (x = 0 ∨ x = 2) ∨ x = 1 := by unfold side at e; omega
        have w : (run A B (t+1) x (y-1) z = !str (t+1) x y ∨ run A B (t+1) x (y+1) z = !str (t+1) x y) ∧ (run A B (t+1) (x-1) y z = !str (t+1) x y ∨ run A B (t+1) (x+1) y z = !str (t+1) x y) ∨
            (run A B (t+1) x (y-1) z = !str (t+1) x y ∧ run A B (t+1) x (y+1) z = !str (t+1) x y) ∨ (run A B (t+1) (x-1) y z = !str (t+1) x y ∧ run A B (t+1) (x+1) y z = !str (t+1) x y) := by
          rcases hx with hx | hx
          · by_cases hy : y = 1
            · exact Or.inr (Or.inl ⟨(ih.2 x (y-1) z (by unfold side at *; omega)).trans n3, (ih.2 x (y+1) z (by unfold side at *; omega)).trans n4⟩)
            · refine Or.inl ⟨?_, ?_⟩
              · by_cases y0 : y = 0
                · exact Or.inr ((ih.2 x (y+1) z (by unfold side at *; omega)).trans n4)
                · exact Or.inl ((ih.2 x (y-1) z (by unfold side at *; omega)).trans n3)
              · by_cases x0 : x = 0
                · exact Or.inr ((ih.2 (x+1) y z (by unfold side at *; omega)).trans n2)
                · exact Or.inl ((ih.2 (x-1) y z (by unfold side at *; omega)).trans n1)
          · exact Or.inr (Or.inr ⟨(ih.2 (x-1) y z (by unfold side at *; omega)).trans n1, (ih.2 (x+1) y z (by unfold side at *; omega)).trans n2⟩)
        unfold S; rw [u, v]; revert w
        cases run A B (t+1) (x-1) y z <;> cases run A B (t+1) (x+1) y z <;> cases run A B (t+1) x (y-1) z <;> cases run A B (t+1) x (y+1) z <;> cases str (t+1) x y <;> decide
      rw [fx, ih.1 x y z e, str2]; cases str t x y <;> rfl
  exact fun t => (key t).1
/-- w = deviation of the lane cell from the stripes.  Exact law for every content of the lane and every outside. -/
theorem lane (A B : Slice) (h : ∀ x y z, side x y → A x y z = str 0 x y ∧ B x y z = str 1 x y) (t : Nat) (z : Int) :
    let w := fun t z => xor (run A B t 1 1 z) (str t 1 1)
    w (t+2) z = xor (w t z) (w (t+1) (z-1) || w (t+1) (z+1)) := by
  intro w
  have k := wall A B h (t+1)
  obtain ⟨n1, n2, n3, n4⟩ := strn (t+1) 1 1
  show xor (xor (run A B t 1 1 z) (F (S (run A B (t+1)) 1 1 z))) (str (t+2) 1 1) = xor (xor (run A B t 1 1 z) (str t 1 1)) (xor (run A B (t+1) 1 1 (z-1)) (str (t+1) 1 1) || xor (run A B (t+1) 1 1 (z+1)) (str (t+1) 1 1))
  unfold S
  rw [k (1-1) 1 z (by unfold side; omega), k (1+1) 1 z (by unfold side; omega), k 1 (1-1) z (by unfold side; omega), k 1 (1+1) z (by unfold side; omega), n1, n2, n3, n4, str2]
  cases run A B t 1 1 z <;> cases run A B (t+1) 1 1 (z-1) <;> cases run A B (t+1) 1 1 (z+1) <;> cases str t 1 1 <;> cases str (t+1) 1 1 <;> rfl
/-- a word of signals, no two ones two places apart, moves up the lane unchanged for ever -/
theorem stream (A B : Slice) (h : ∀ x y z, side x y → A x y z = str 0 x y ∧ B x y z = str 1 x y) (a : Int → Bool) (gap : ∀ i, (a i && a (i+2)) = false)
    (h0 : ∀ z, A 1 1 z = xor (str 0 1 1) (a z)) (h1 : ∀ z, B 1 1 z = xor (str 1 1 1) (a (z-1))) : ∀ (t : Nat) (z : Int), xor (run A B t 1 1 z) (str t 1 1) = a (z - t) := by
  have key : ∀ t : Nat, (∀ z, xor (run A B t 1 1 z) (str t 1 1) = a (z - t)) ∧ (∀ z, xor (run A B (t+1) 1 1 z) (str (t+1) 1 1) = a (z - (t+1 : Nat))) := by
    intro t
    induction t with
    | zero => 
      refine ⟨fun z => ?_, fun z => ?_⟩
      · show xor (A 1 1 z) (str 0 1 1) = _; rw [h0, show z - ((0:Nat):Int) = z from by omega]; cases str 0 1 1 <;> cases a z <;> rfl
      · show xor (B 1 1 z) (str 1 1 1) = _; rw [h1, show z - ((0+1:Nat):Int) = z - 1 from by omega]; cases str 1 1 1 <;> cases a (z-1) <;> rfl
    | succ t ih =>
      refine ⟨ih.2, fun z => ?_⟩
      have l := lane A B h t z
      simp only at l
      rw [show t+1+1 = t+2 from rfl, l, ih.1, ih.2, ih.2, show z - 1 - ((t+1:Nat):Int) = z - ((t+2:Nat):Int) from by omega, show z + 1 - ((t+1:Nat):Int) = z - t from by omega]
      have g := gap (z - ((t+2:Nat):Int)); rw [show z - ((t+2:Nat):Int) + 2 = z - t from by omega] at g; revert g
      cases a (z - ((t+2:Nat):Int)) <;> cases a (z - t) <;> decide
  exact fun t => (key t).1
end Return
#print axioms Return.rounded
#print axioms Return.forced
#print axioms Return.need_four
#print axioms Return.only_n
#print axioms Return.partner_partner
#print axioms Return.ring
#print axioms Return.shown
#print axioms Return.returned
#print axioms Return.lost
#print axioms Return.back
#print axioms Return.forgotten_and_returned
#print axioms Return.lane
#print axioms Return.stream
