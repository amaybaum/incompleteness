import Std

/- A classical cut with k values gives a sum of k product terms.
   Rational factorization, with rows scaled to the conditional channel.
   No assumption of positivity in the rank argument. -/
namespace CausalMemory

abbrev Vec := Nat → Rat

def dot : Nat → Vec → Vec → Rat
  | 0, _, _ => 0
  | n+1, x, y => dot n x y + x n * y n

def mix (a b : Rat) (x y : Vec) : Vec := fun i => a*x i - b*y i

theorem left (k : Nat) (a b : Rat) (x y z : Vec) :
    dot k (mix a b x y) z = a * dot k x z - b * dot k y z := by
  induction k with
  | zero => simp [dot] <;> grind
  | succ k ih =>
    simp only [dot, ih]
    unfold mix
    grind only

theorem right (k : Nat) (a b : Rat) (x y z : Vec) :
    dot k z (mix a b x y) = a * dot k z x - b * dot k z y := by
  induction k with
  | zero => simp [dot] <;> grind
  | succ k ih =>
    simp only [dot, ih]
    unfold mix
    grind only

def skip (r i : Nat) := if i < r then i else i+1

theorem mul_ne (a b : Rat) (ha : a ≠ 0) (hb : b ≠ 0) : a*b ≠ 0 := by
  by_cases sa : 0 < a
  · by_cases sb : 0 < b
    · have := Rat.mul_pos sa sb
      grind
    · have := Rat.mul_pos sa (show 0 < -b by grind)
      grind
  · have n : 0 < -a := by grind
    by_cases sb : 0 < b
    · have := Rat.mul_pos n sb
      grind
    · have := Rat.mul_pos n (show 0 < -b by grind)
      grind

theorem rank (k m : Nat) (x y : Nat → Vec) (d : Rat) (hd : d ≠ 0)
    (dual : ∀ i j, i < m → j < m → dot k (x i) (y j) = if i=j then d else 0) :
    m ≤ k := by
  induction k generalizing m x y d with
  | zero =>
    by_cases h : 0 < m
    · have e := dual 0 0 h h
      simp [dot] at e
      exact False.elim (hd e.symm)
    · omega
  | succ k ih =>
    by_cases hp : ∃ r, r < m ∧ x r k ≠ 0
    · obtain ⟨r, hr, hn⟩ := hp
      let x' := fun i => mix (x r k) (x (skip r i) k) (x (skip r i)) (x r)
      let y' := fun j => y (skip r j)
      have reduced : m-1 ≤ k := by
        apply ih (m-1) x' y' (x r k * d) (mul_ne _ _ hn hd)
        intro i j hi hj
        have si : skip r i < m := by unfold skip; split <;> omega
        have sj : skip r j < m := by unfold skip; split <;> omega
        have ns : r ≠ skip r j := by unfold skip; split <;> omega
        have eq : skip r i = skip r j ↔ i = j := by
          unfold skip
          split <;> split <;> omega
        have h1 := dual (skip r i) (skip r j) si sj
        have h2 := dual r (skip r j) hr sj
        rw [dot,if_neg ns] at h2
        simp only [dot,eq] at h1
        dsimp only [x',y']
        rw [left]
        split <;> grind only
      omega
    · have reduced : m ≤ k := by
        apply ih m x y d hd
        intro i j hi hj
        have e := dual i j hi hj
        have zs : x i k = 0 := by
          apply Classical.byContradiction
          exact fun ne => hp ⟨i,hi,ne⟩
        simp [dot,zs] at e
        grind only
      omega

def rate (p : Rat) (i j : Nat) := if i%2 = j%2 then 1-p else p

def channel : Nat → Rat → Nat → Nat → Rat
  | 0, _, _, _ => 1
  | n+1, p, i, j => rate p i j * channel n p (i/2) (j/2)

def gap : Nat → Rat → Rat
  | 0, _ => 1
  | n+1, p => (1-2*p) * gap n p

theorem live (n : Nat) (p : Rat) (hp : 1-2*p ≠ 0) : gap n p ≠ 0 := by
  induction n with
  | zero => rw [gap]; decide
  | succ n ih => exact mul_ne _ _ hp ih

def combine (p : Rat) (j : Nat) (y : Nat → Vec) (l : Nat) : Vec :=
  if j%2 = 0 then mix (1-p) p (y (2*l)) (y (2*l+1))
  else mix (1-p) p (y (2*l+1)) (y (2*l))

theorem step (k n i j l : Nat) (p s : Rat) (x : Vec) (y : Nat → Vec)
    (a : dot k x (y (2*l)) = s * channel (n+1) p i (2*l))
    (b : dot k x (y (2*l+1)) = s * channel (n+1) p i (2*l+1)) :
    dot k x (combine p j y l) =
      (if i%2 = j%2 then s*(1-2*p) else 0) * channel n p (i/2) l := by
  have h0 : 2*l/2 = l := by omega
  have h1 : (2*l+1)/2 = l := by omega
  have k0 : (2*l)%2 = 0 := by omega
  have k1 : (2*l+1)%2 = 1 := by omega
  rw [channel,h0,rate,k0] at a
  rw [channel,h1,rate,k1] at b
  have ri : i%2 = 0 ∨ i%2 = 1 := by omega
  have rj : j%2 = 0 ∨ j%2 = 1 := by omega
  rcases ri with ii|ii <;> rcases rj with jj|jj <;>
    simp only [combine,ii,jj, ↓reduceIte, Nat.zero_ne_one, Nat.one_ne_zero, right] at * <;>
    grind only

theorem extract (k n : Nat) (p : Rat) (j : Nat) (hj : j < 2^n) (y : Nat → Vec) :
    ∃ z : Vec, ∀ (x : Vec) (i : Nat) (s : Rat), i < 2^n →
    (∀ l, l < 2^n → dot k x (y l) = s * channel n p i l) →
    dot k x z = if i=j then s*gap n p else 0 := by
  induction n generalizing j y with
  | zero =>
    refine ⟨y 0, ?_⟩
    intro x i s hi h
    have e : i=j := by simp at hi hj; omega
    rw [if_pos e,gap,h 0 (by decide),channel]
  | succ n ih =>
    rw [Nat.pow_succ] at hj
    obtain ⟨z,hz⟩ := ih (j/2) (by omega) (combine p j y)
    refine ⟨z, ?_⟩
    intro x i s hi h
    rw [Nat.pow_succ] at hi h
    have u := hz x (i/2) (if i%2 = j%2 then s*(1-2*p) else 0) (by omega)
      (fun l hl => step k n i j l p s x y (h (2*l) (by omega)) (h (2*l+1) (by omega)))
    rw [u,gap]
    by_cases e : i=j
    · subst i
      simp only [↓reduceIte]
      grind only
    · rw [if_neg e]
      by_cases q : i/2=j/2
      · have a : i%2 ≠ j%2 := by omega
        rw [if_pos q,if_neg a]
        simp
      · rw [if_neg q]

theorem exact_capacity (n k : Nat) (p : Rat) (hp : 1-2*p ≠ 0)
    (x y : Nat → Vec)
    (screen : ∀ i j, i < 2^n → j < 2^n → dot k (x i) (y j) = channel n p i j) :
    2^n ≤ k := by
  classical
  let z := fun j => if h : j < 2^n then (extract k n p j h y).choose else fun _ => (0 : Rat)
  apply rank k (2^n) x z (gap n p) (live n p hp)
  intro i j hi hj
  dsimp only [z]
  rw [dif_pos hj]
  have v := (extract k n p j hj y).choose_spec (x i) i 1 hi
    (by intro l hl; simpa using screen i l hi hl)
  simpa using v

#print axioms rank
#print axioms step
#print axioms extract
#print axioms exact_capacity
end CausalMemory
