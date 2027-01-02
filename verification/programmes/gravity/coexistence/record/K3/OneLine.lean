/-! One signal column of the stripes (or of the self-clearing rod): w(t+2,z) = w(t,z) xor (w(t+1,z-1) or w(t+1,z+1)).
A message is a stream of right movers A: cell z is marked at tick t iff A(z-t); no two marks at distance 2.
1. One flipped cell, anywhere, at any tick, inserts exactly ONE symbol into the stream (`one_flip_inserts`).
2. A checksum mod n+1 makes every such stream readable (`code_survives`).  Lean 4 core only. -/
set_option linter.unusedSectionVars false
set_option linter.deprecated false
namespace OneLine

def LineAt (w : Nat → Int → Bool) (t : Nat) : Prop :=
  ∀ z, w (t+2) z = xor (w t z) (w (t+1) (z-1) || w (t+1) (z+1))

/-- history of one ray: old value, one tick of the opposite of the old value, new value -/
def hist (a b : Bool) (τ t : Nat) : Bool := if t < τ then a else if t = τ then !a else b

/-- a ray with history `hist a b τ` hands its OLD value `a` to the ray behind it -/
theorem hand_down (D C : Nat → Bool) (a b a' : Bool) (τ : Nat) (hτ : 1 ≤ τ)
    (hC : ∀ t, C t = hist a b τ t) (hab : (a && b) = false) (haa : (a && a') = false)
    (d0 : D 0 = a') (d1 : D 1 = a') (hD : ∀ t, D (t+2) = xor (C t) (D (t+1) || C (t+1))) :
    ∀ t, D t = hist a' a (τ + 1 + a'.toNat) t := by
  have key : ∀ t, D t = hist a' a (τ + 1 + a'.toNat) t ∧ D (t+1) = hist a' a (τ + 1 + a'.toNat) (t+1) := by
    intro t
    induction t with
    | zero =>
      have h0 : 0 < τ + 1 + a'.toNat := by omega
      have h1 : 0 + 1 < τ + 1 + a'.toNat := by omega
      simp only [hist, h0, h1, if_true, d0]
      exact ⟨trivial, d1⟩
    | succ t ih =>
      refine ⟨ih.2, ?_⟩
      rw [show t+1+1 = t+2 from rfl, hD t, ih.2, hC t, hC (t+1)]
      clear ih hD hC d0 d1
      cases a <;> cases a' <;> cases b <;> simp at hab haa ⊢ <;> unfold hist
      all_goals
        by_cases p1 : t + 1 < τ
        · have q1 : t < τ := by omega
          have q2 : t + 1 < τ + 1 := by omega
          have q3 : t + 1 < τ + 1 + 1 := by omega
          have q4 : t + 2 < τ + 1 + 1 := by omega
          have q5 : t + 2 < τ + 1 := by omega
          simp [*]
        · by_cases p2 : t + 1 = τ
          · subst p2; simp
          · by_cases p3 : t = τ
            · subst p3; simp
            · have q1 : ¬ t < τ := by omega
              have q2 : ¬ t < τ + 1 := by omega
              have q3 : ¬ t = τ + 1 ∨ t = τ + 1 := by omega
              have q4 : ¬ t + 1 < τ := by omega
              have q5 : ¬ t + 1 < τ + 1 := by omega
              rcases q3 with q3 | q3
              · have q6 : ¬ t + 1 < τ + 1 + 1 := by omega
                have q7 : ¬ t + 2 < τ + 1 + 1 := by omega
                have q8 : ¬ t + 2 < τ + 1 := by omega
                have q9 : ¬ t + 1 = τ + 1 + 1 := by omega
                simp [*]
                try omega
              · subst q3
                have r1 : ¬ τ + 1 + 1 + 1 < τ + 1 := by omega
                have r2 : ¬ τ + 1 + 1 + 1 = τ + 1 := by omega
                have r3 : ¬ τ + 1 + 2 < τ + 1 := by omega
                have r4 : ¬ τ + 1 + 2 = τ + 1 := by omega
                have r5 : ¬ τ + 1 + 2 < τ + 1 + 1 := by omega
                have r6 : ¬ τ + 1 + 2 = τ + 1 + 1 := by omega
                simp only [q1, q2, q4, q5, p2, p3, r3, r4, r5, r6, if_true, if_false]
                try simp
  exact fun t => (key t).1

section
variable {w : Nat → Int → Bool} {A : Int → Bool} {z0 : Int}
  (free : ∀ u, (A u && A (u+2)) = false)
  (h0 : ∀ z, w 0 z = A z) (h1 : ∀ z, w 1 z = xor (A (z-1)) (decide (z = z0)))
  (hw : ∀ t, LineAt w t)
include free h0 h1 hw

theorem ray_rec (u : Int) (t : Nat) :
    w (t+2) (u+(t+2:Nat)) = xor (w t (u+2+t)) (w (t+1) (u+(t+1:Nat)) || w (t+1) (u+2+(t+1:Nat))) := by
  have := hw t (u+(t+2:Nat))
  rw [this]
  have e1 : u + ((t+2:Nat):Int) = u+2+t := by omega
  have e2 : u + ((t+2:Nat):Int) - 1 = u+((t+1:Nat):Int) := by omega
  have e3 : u + ((t+2:Nat):Int) + 1 = u+2+((t+1:Nat):Int) := by omega
  rw [e2, e3, e1]

/-- rays in front of the flip, and rays of the other sublattice, never change -/
theorem unhit : ∀ t : Nat, ∀ u : Int, (u > z0 - 1 ∨ (u - z0) % 2 = 0) → w t (u+t) = A u := by
  have key : ∀ t : Nat, (∀ u : Int, (u > z0 - 1 ∨ (u - z0) % 2 = 0) → w t (u+t) = A u) ∧
      (∀ u : Int, (u > z0 - 1 ∨ (u - z0) % 2 = 0) → w (t+1) (u+(t+1:Nat)) = A u) := by
    intro t
    induction t with
    | zero =>
      refine ⟨fun u _ => by simpa using h0 u, fun u hu => ?_⟩
      rw [h1]
      have : ¬ (u + ((0+1:Nat):Int) = z0) := by omega
      simp only [this, decide_false, Bool.xor_false]
      congr 1; omega
    | succ t ih =>
      refine ⟨ih.2, fun u hu => ?_⟩
      have r := ray_rec free h0 h1 hw u t
      rw [show t+1+1 = t+2 from rfl, r, ih.1 (u+2) (by omega), ih.2 u hu, ih.2 (u+2) (by omega)]
      have := free u
      revert this; cases A u <;> cases A (u+2) <;> simp
  exact fun t => (key t).1

/-- the hit ray -/
theorem hit (t : Nat) : w t (z0-1+t) = hist (A (z0-1)) (!A (z0-1) && !A (z0+1)) 1 t := by
  have key : ∀ t : Nat, w t (z0-1+t) = hist (A (z0-1)) (!A (z0-1) && !A (z0+1)) 1 t ∧
      w (t+1) (z0-1+(t+1:Nat)) = hist (A (z0-1)) (!A (z0-1) && !A (z0+1)) 1 (t+1) := by
    intro t
    induction t with
    | zero =>
      refine ⟨by simpa [hist] using h0 (z0-1), ?_⟩
      rw [h1]; simp [hist]
    | succ t ih =>
      refine ⟨ih.2, ?_⟩
      have r := ray_rec free h0 h1 hw (z0-1) t
      have u1 := unhit free h0 h1 hw t (z0-1+2) (by omega)
      have u2 := unhit free h0 h1 hw (t+1) (z0-1+2) (by omega)
      rw [show t+1+1 = t+2 from rfl, r, u1, u2, ih.2]
      have f := free (z0-1)
      rw [show z0-1+2 = z0+1 by omega] at f ⊢
      cases t <;> cases hA : A (z0-1) <;> cases hB : A (z0+1) <;> simp [hA, hB] at f ⊢ <;> simp [hist]
  exact (key t).1

/-- the rays behind the flip: ray number i takes over the value of the ray before it, after tick at most 2i+1 -/
theorem behind (i : Nat) : ∃ τ, 1 ≤ τ ∧ τ ≤ 2*i+3 ∧
    ∀ t : Nat, w t (z0-1-2*(i+1:Nat)+t) = hist (A (z0-1-2*(i+1:Nat))) (A (z0-1-2*(i:Nat))) τ t := by
  have start : ∀ u : Int, u ≠ z0-1 → w 0 (u+(0:Nat)) = A u ∧ w 1 (u+(1:Nat)) = A u := by
    intro u hu
    refine ⟨by simpa using h0 u, ?_⟩
    rw [h1]
    have : ¬ (u + ((1:Nat):Int) = z0) := by omega
    simp only [this, decide_false, Bool.xor_false]; congr 1; omega
  have tn : ∀ b : Bool, b.toNat ≤ 1 := by intro b; cases b <;> decide
  induction i with
  | zero =>
    have f := free (z0-1-2*((0+1:Nat):Int))
    have e : z0-1-2*((0+1:Nat):Int)+2 = z0-1 := by omega
    have e' : z0-1-2*((0:Nat):Int) = z0-1 := by omega
    rw [e] at f
    refine ⟨1+1+(A (z0-1-2*((0+1:Nat):Int))).toNat, by omega, by have := tn (A (z0-1-2*((0+1:Nat):Int))); omega, ?_⟩
    have s := start (z0-1-2*((0+1:Nat):Int)) (by omega)
    rw [e']
    refine hand_down (fun t => w t (z0-1-2*((0+1:Nat):Int)+t)) (fun t => w t (z0-1+t)) _ _ _ 1 (by omega)
      (hit free h0 h1 hw) ?_ ?_ s.1 s.2 (fun t => ?_)
    · cases A (z0-1) <;> simp
    · rw [Bool.and_comm]; exact f
    · have r := ray_rec free h0 h1 hw (z0-1-2*((0+1:Nat):Int)) t
      rw [e] at r; exact r
  | succ i ih =>
    obtain ⟨τ, h1τ, h2τ, hC⟩ := ih
    have f := free (z0-1-2*((i+1+1:Nat):Int))
    have f' := free (z0-1-2*((i+1:Nat):Int))
    have e : z0-1-2*((i+1+1:Nat):Int)+2 = z0-1-2*((i+1:Nat):Int) := by omega
    have e' : z0-1-2*((i+1:Nat):Int)+2 = z0-1-2*((i:Nat):Int) := by omega
    rw [e] at f; rw [e'] at f'
    refine ⟨τ+1+(A (z0-1-2*((i+1+1:Nat):Int))).toNat, by omega, by have := tn (A (z0-1-2*((i+1+1:Nat):Int))); omega, ?_⟩
    have s := start (z0-1-2*((i+1+1:Nat):Int)) (by omega)
    refine hand_down (fun t => w t (z0-1-2*((i+1+1:Nat):Int)+t)) (fun t => w t (z0-1-2*((i+1:Nat):Int)+t)) _ _ _ τ h1τ hC f'
      ?_ s.1 s.2 (fun t => ?_)
    · rw [Bool.and_comm]; exact f
    · have r := ray_rec free h0 h1 hw (z0-1-2*((i+1+1:Nat):Int)) t
      rw [e] at r; exact r

/-- the stream after the flip: in front unchanged, one new symbol at the place of the flip, the rest set back by 2 -/
def after (A : Int → Bool) (z0 u : Int) : Bool :=
  if u > z0-1 ∨ (u-z0) % 2 = 0 then A u else if u = z0-1 then !A (z0-1) && !A (z0+1) else A (u+2)

/-- **One flip inserts one symbol.** Every ray u has its final value from tick max(2, z0+2−u) on. -/
theorem one_flip_inserts (u : Int) (t : Nat) (h2 : 2 ≤ t) (ht : z0 + 2 - u ≤ t) : w t (u+t) = after A z0 u := by
  unfold after
  by_cases c : u > z0-1 ∨ (u-z0) % 2 = 0
  · rw [if_pos c]; exact unhit free h0 h1 hw t u c
  · rw [if_neg c]
    by_cases c2 : u = z0-1
    · rw [if_pos c2, c2, hit free h0 h1 hw t]
      have a : ¬ t < 1 := by omega
      have b : ¬ t = 1 := by omega
      simp [hist, a, b]
    · rw [if_neg c2]
      obtain ⟨i, hi⟩ : ∃ i : Nat, u = z0-1-2*((i+1:Nat):Int) := ⟨((z0-1-u)/2 - 1).toNat, by omega⟩
      obtain ⟨τ, -, hτ, H⟩ := behind free h0 h1 hw i
      rw [hi, H t]
      have a : ¬ t < τ := by omega
      have b : ¬ t = τ := by omega
      simp only [hist, a, b, if_false]
      congr 1; omega
end

/-! ### Reading: a checksum -/

/-- Σ_{j<n} (j+1)·x_j, the checksum of Varshamov and Tenengolts -/
def chk (x : Nat → Bool) : Nat → Int
  | 0 => 0
  | n+1 => chk x n + (if x n then (n:Int)+1 else 0)

/-- the word with symbol `b` inserted at place i -/
def ins (x : Nat → Bool) (i : Nat) (b : Bool) (j : Nat) : Bool :=
  if j < i then x j else if j = i then b else x (j-1)

def v (b : Bool) : Int := if b then 1 else 0

/-- number of ones of r on [i, i+d) -/
def ones (r : Nat → Bool) (i : Nat) : Nat → Int
  | 0 => 0
  | d+1 => ones r i d + v (r (i+d))

theorem ones_le (r i d) : 0 ≤ ones r i d ∧ ones r i d ≤ d := by
  induction d with
  | zero => simp [ones]
  | succ d ih => unfold ones v; split <;> omega

theorem ones_zero (r i d) (h : ones r i d = 0) : ∀ j < d, r (i+j) = false := by
  induction d with
  | zero => intro j hj; omega
  | succ d ih =>
    have p := ones_le r i d
    unfold ones v at h
    intro j hj
    cases c : r (i+d)
    · simp only [c] at h
      by_cases e : j = d
      · rw [e]; exact c
      · exact ih (by simpa using h) j (by omega)
    · simp only [c, if_true] at h; omega

theorem ones_all (r i d) (h : ones r i d = d) : ∀ j < d, r (i+j) = true := by
  induction d with
  | zero => intro j hj; omega
  | succ d ih =>
    have p := ones_le r i d
    unfold ones v at h
    intro j hj
    cases c : r (i+d)
    · simp only [c] at h; simp at h; omega
    · simp only [c, if_true] at h
      by_cases e : j = d
      · rw [e]; exact c
      · exact ih (by omega) j (by omega)

/-- two words with the same outcome r after one insertion each, at places i and i+d: checksum difference -/
theorem chk_diff (x y r : Nat → Bool) (i d : Nat)
    (hx : ∀ j, x j = if j < i then r j else r (j+1)) (hy : ∀ j, y j = if j < i+d then r j else r (j+1)) (n : Nat) :
    (n ≤ i → chk x n = chk y n) ∧
    (∀ e, n = i+e → e ≤ d → chk x n - chk y n = n * v (r n) - i * v (r i) - ones r i e) ∧
    (i+d ≤ n → chk x n - chk y n = ((i+d : Nat):Int) * v (r (i+d)) - i * v (r i) - ones r i d) := by
  induction n with
  | zero =>
    refine ⟨fun _ => rfl, fun e he _ => ?_, fun h => ?_⟩
    · have : i = 0 := by omega
      have : e = 0 := by omega
      subst_vars; simp [chk, ones]
    · have : i = 0 := by omega
      have : d = 0 := by omega
      subst_vars; simp [chk, ones]
  | succ n ih =>
    obtain ⟨a, b, c⟩ := ih
    have B : ∀ e, n+1 = i+e → e ≤ d → chk x (n+1) - chk y (n+1) = ((n+1:Nat):Int) * v (r (n+1)) - i * v (r i) - ones r i e := by
      intro e he hd
      cases e with
      | zero =>
        have hn : n < i := by omega
        have hi : i = n+1 := by omega
        have := a (by omega)
        unfold chk
        have X : x n = r n := by rw [hx n, if_pos hn]
        have Y : y n = r n := by have q : n < i + d := by omega
                                 rw [hy n, if_pos q]
        rw [this, X, Y, hi]; simp only [ones]; omega
      | succ e =>
        have := b e (by omega) (by omega)
        have hn : n = i+e := by omega
        unfold chk ones
        have X : x n = r (n+1) := by have q : ¬ n < i := by omega
                                     rw [hx n, if_neg q]
        have Y : y n = r n := by have q : n < i + d := by omega
                                 rw [hy n, if_pos q]
        rw [X, Y]
        have m : ((n+1:Nat):Int) * v (r (n+1)) = if r (n+1) then (n:Int)+1 else 0 := by unfold v; split <;> simp
        have m' : (n:Int) * v (r n) = (if r n then (n:Int)+1 else 0) - v (r n) := by unfold v; split <;> simp <;> omega
        rw [m, ← hn]; rw [m'] at this; omega
    refine ⟨fun h => ?_, B, fun h => ?_⟩
    · have := a (by omega)
      unfold chk
      have q : n < i := by omega
      have q' : n < i + d := by omega
      rw [this, hx n, hy n, if_pos q, if_pos q']
    · by_cases e : n+1 = i+d
      · have := B d e (Nat.le_refl d); rw [e] at this ⊢; exact this
      · have := c (by omega)
        unfold chk
        have q : ¬ n < i := by omega
        have q' : ¬ n < i + d := by omega
        rw [hx n, hy n, if_neg q, if_neg q']; omega

theorem unins (x r : Nat → Bool) (i b) (h : ∀ j, r j = ins x i b j) : ∀ j, x j = if j < i then r j else r (j+1) := by
  intro j
  by_cases c : j < i
  · rw [if_pos c, h j, ins, if_pos c]
  · rw [if_neg c, h (j+1), ins, if_neg (by omega), if_neg (by omega)]; rfl

/-- **The checksum resolves one insertion.** Words of length n (0 beyond n), equal checksums mod n+1,
one insertion each at places ≤ n, same outcome: the words are equal. -/
theorem one_insertion_code (n : Nat) (x y r : Nat → Bool) (i i' : Nat) (b b' : Bool) (hi : i ≤ n) (hi' : i' ≤ n)
    (hx : ∀ j, r j = ins x i b j) (hy : ∀ j, r j = ins y i' b' j)
    (hc : (chk x n - chk y n) % ((n:Int)+1) = 0) : ∀ j, x j = y j := by
  have main : ∀ (x y : Nat → Bool) (i d : Nat), i + d ≤ n → (∀ j, x j = if j < i then r j else r (j+1)) →
      (∀ j, y j = if j < i+d then r j else r (j+1)) → (chk x n - chk y n) % ((n:Int)+1) = 0 → ∀ j, x j = y j := by
    intro x y i d hd hx hy hc
    have D := (chk_diff x y r i d hx hy n).2.2 hd
    have o := ones_le r i d
    -- r is constant on [i, i+d]
    have const : ∀ j, i ≤ j → j < i+d → r j = r (j+1) := by
      by_cases d0 : d = 0
      · intro j h1 h2; omega
      cases c : r (i+d)
      · have ri : ones r i d + i * v (r i) = 0 := by
          simp only [c, v] at D
          have hh : 0 ≤ (i:Int) * v (r i) ∧ (i:Int) * v (r i) ≤ i := by unfold v; split <;> simp
          simp only [v] at hh
          have q : chk x n - chk y n = -((i:Int) * v (r i) + ones r i d) := by simp [v] at D ⊢; omega
          rw [q] at hc
          simp only [v] at hc ⊢
          generalize (i:Int) * (if r i = true then 1 else 0) = p at *
          have : 0 ≤ p + ones r i d ∧ p + ones r i d ≤ n := by omega
          have h3 : (p + ones r i d) % ((n:Int)+1) = 0 := by
            have := Int.dvd_of_emod_eq_zero hc
            exact Int.emod_eq_zero_of_dvd ((Int.dvd_neg).1 this)
          rw [Int.emod_eq_of_lt (by omega) (by omega)] at h3; omega
        have hh : 0 ≤ (i:Int) * v (r i) := by unfold v; split <;> simp
        have z := ones_zero r i d (by omega)
        intro j h1 h2
        have a := z (j-i) (by omega)
        rw [show i+(j-i) = j by omega] at a
        by_cases e : j+1 = i+d
        · rw [e, a, c]
        · have b := z (j+1-i) (by omega)
          rw [show i+(j+1-i) = j+1 by omega] at b
          rw [a, b]
      · have q : ones r i d + i * v (r i) = i + d := by
          have hh : 0 ≤ (i:Int) * v (r i) ∧ (i:Int) * v (r i) ≤ i := by unfold v; split <;> simp
          simp only [c, v, if_true] at D
          simp only [v] at hh ⊢
          generalize (i:Int) * (if r i = true then 1 else 0) = p at *
          have D' : chk x n - chk y n = (i + d : Int) - p - ones r i d := by push_cast at D; omega
          rw [D', Int.emod_eq_of_lt (by omega) (by omega)] at hc; omega
        have hh : (i:Int) * v (r i) ≤ i := by unfold v; split <;> simp
        have z := ones_all r i d (by omega)
        intro j h1 h2
        have a := z (j-i) (by omega)
        rw [show i+(j-i) = j by omega] at a
        by_cases e : j+1 = i+d
        · rw [e, a, c]
        · have b := z (j+1-i) (by omega)
          rw [show i+(j+1-i) = j+1 by omega] at b
          rw [a, b]
    intro j
    rw [hx j, hy j]
    by_cases c1 : j < i
    · rw [if_pos c1, if_pos (by omega)]
    · by_cases c2 : j < i+d
      · rw [if_neg c1, if_pos c2, const j (by omega) c2]
      · rw [if_neg c1, if_neg c2]
  have ux := unins x r i b hx
  have uy := unins y r i' b' hy
  rcases Nat.le_total i i' with h | h
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    exact main x y i d hi' ux uy hc
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    have hc' : (chk y n - chk x n) % ((n:Int)+1) = 0 := by
      have := Int.dvd_of_emod_eq_zero hc
      rw [show chk y n - chk x n = -(chk x n - chk y n) by omega]
      exact Int.emod_eq_zero_of_dvd (Int.dvd_neg.2 this)
    exact fun j => (main y x i' d hi uy ux hc' j).symm

/-- the stream of a word: bit j rides on ray −2j -/
def stream (x : Nat → Bool) (u : Int) : Bool := if u ≤ 0 ∧ u % 2 = 0 then x ((-u/2).toNat) else false

/-- a legal run: message x of length n, one flipped cell z0 on slice 1 (any tick can be called 1) -/
structure Run (n : Nat) (x : Nat → Bool) (z0 : Int) (w : Nat → Int → Bool) : Prop where
  len : ∀ j, n ≤ j → x j = false
  free : ∀ j, (x j && x (j+1)) = false
  s0 : ∀ z, w 0 z = stream x z
  s1 : ∀ z, w 1 z = xor (stream x (z-1)) (decide (z = z0))
  rule : ∀ t, LineAt w t

/-- what the reader collects on rays 0, −2, −4, … is the word with one symbol inserted at a place ≤ n (or later, unseen) -/
theorem read_out {n x z0 w} (h : Run n x z0 w) : ∃ i ≤ n, ∃ b, ∀ j ≤ n, ∀ t : Nat, z0 + 2 + 2*j ≤ t → 2 ≤ t →
    w t (-2*(j:Int)+t) = ins x i b j := by
  have fr : ∀ u, (stream x u && stream x (u+2)) = false := by
    intro u
    by_cases c : u+2 ≤ 0 ∧ u % 2 = 0
    · have := h.free ((-(u+2)/2).toNat)
      have e : (-(u+2)/2).toNat + 1 = (-u/2).toNat := by omega
      rw [e] at this
      simp only [stream, show u ≤ 0 ∧ u % 2 = 0 by omega, show u+2 ≤ 0 ∧ (u+2) % 2 = 0 by omega, and_self, if_true]
      rw [Bool.and_comm]; exact this
    · have : ¬ (u+2 ≤ 0 ∧ (u+2) % 2 = 0) := by omega
      simp only [stream, this, if_false, Bool.and_false]
  have O := fun (u : Int) (t : Nat) => one_flip_inserts fr h.s0 h.s1 h.rule u t
  have sj : ∀ j : Nat, stream x (-2*(j:Int)) = x j := by
    intro j; simp only [stream, show (-2*(j:Int)) ≤ 0 ∧ (-2*(j:Int)) % 2 = 0 by omega, and_self, if_true]
    congr 1; omega
  by_cases p : z0 % 2 = 0
  · -- other sublattice: nothing happens
    refine ⟨n, Nat.le_refl _, false, fun j hj t ht h2 => ?_⟩
    rw [O _ t h2 (by omega), after, if_pos (by omega), sj, ins]
    by_cases c : j < n
    · rw [if_pos c]
    · rw [if_neg c, if_pos (by omega), h.len j (by omega)]
  by_cases a : z0 - 1 > 0
  · -- in front of the message: the whole word is set back by one place
    refine ⟨0, Nat.zero_le _, false, fun j hj t ht h2 => ?_⟩
    rw [O _ t h2 (by omega), after, if_neg (by omega), if_neg (by omega), ins, if_neg (by omega)]
    by_cases c : j = 0
    · subst c; simp [stream]
    · rw [if_neg c, show (-2*(j:Int)+2) = -2*((j-1:Nat):Int) by omega, sj]
  · obtain ⟨i, hi⟩ : ∃ i : Nat, z0 - 1 = -2*(i:Int) := ⟨(-(z0-1)/2).toNat, by omega⟩
    by_cases c : i ≤ n
    · refine ⟨i, c, !stream x (z0-1) && !stream x (z0+1), fun j hj t ht h2 => ?_⟩
      rw [O _ t h2 (by omega), after, ins]
      by_cases d : j < i
      · rw [if_pos (by omega), if_pos d, sj]
      · rw [if_neg (by omega), if_neg d]
        by_cases e : j = i
        · rw [if_pos (by omega), if_pos e]
        · rw [if_neg (by omega), if_neg e, show (-2*(j:Int)+2) = -2*((j-1:Nat):Int) by omega, sj]
    · refine ⟨n, Nat.le_refl _, false, fun j hj t ht h2 => ?_⟩
      rw [O _ t h2 (by omega), after, if_pos (by omega), sj, ins]
      by_cases d : j < n
      · rw [if_pos d]
      · rw [if_neg d, if_pos (by omega), h.len j (by omega)]

/-- **The message survives one arbitrary error on its own line.** Two words with the same checksum mod n+1, each hit by one
flip at an arbitrary place (also at different places): if the reader sees the same marks on the n+1 rays, the words are equal. -/
theorem code_survives {n x y z0 z0' w w'} (hx : Run n x z0 w) (hy : Run n y z0' w')
    (hc : (chk x n - chk y n) % ((n:Int)+1) = 0) (t : Nat) (h2 : 2 ≤ t) (ht : z0+2+2*n ≤ t) (ht' : z0'+2+2*n ≤ t)
    (same : ∀ j ≤ n, w t (-2*(j:Int)+t) = w' t (-2*(j:Int)+t)) : ∀ j, x j = y j := by
  obtain ⟨i, hi, b, H⟩ := read_out hx
  obtain ⟨i', hi', b', H'⟩ := read_out hy
  have E : ∀ j, ins x i b j = ins y i' b' j := by
    intro j
    by_cases c : j ≤ n
    · rw [← H j c t (by omega) h2, ← H' j c t (by omega) h2, same j c]
    · simp only [ins, show ¬ j < i by omega, show ¬ j = i by omega, show ¬ j < i' by omega, show ¬ j = i' by omega, if_false]
      rw [hx.len _ (by omega), hy.len _ (by omega)]
  exact one_insertion_code n x y (ins x i b) i i' b b' hi hi' (fun _ => rfl) E hc

end OneLine
#print axioms OneLine.one_flip_inserts
#print axioms OneLine.one_insertion_code
#print axioms OneLine.code_survives
