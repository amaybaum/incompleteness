/-! L1. Field identities on Z^3 (finding A5 / P6). `F` = one whole number per cell. No start condition anywhere. -/
abbrev F := Int → Int → Int → Int
structure V3 where
  a : F
  b : F
  c : F
/-- forward / backward differences -/
def fx (f : F) : F := fun x y z => f (x+1) y z - f x y z
def fy (f : F) : F := fun x y z => f x (y+1) z - f x y z
def fz (f : F) : F := fun x y z => f x y (z+1) - f x y z
def bx (f : F) : F := fun x y z => f x y z - f (x-1) y z
def by' (f : F) : F := fun x y z => f x y z - f x (y-1) z
def bz (f : F) : F := fun x y z => f x y z - f x y (z-1)
/-- sum of the six neighbours -/
def six (f : F) : F := fun x y z =>
  f (x+1) y z + f (x-1) y z + f x (y+1) z + f x (y-1) z + f x y (z+1) + f x y (z-1)
def curlf (w : V3) : V3 := ⟨fun x y z => fy w.c x y z - fz w.b x y z, fun x y z => fz w.a x y z - fx w.c x y z,
  fun x y z => fx w.b x y z - fy w.a x y z⟩
def curlb (w : V3) : V3 := ⟨fun x y z => by' w.c x y z - bz w.b x y z, fun x y z => bz w.a x y z - bx w.c x y z,
  fun x y z => bx w.b x y z - by' w.a x y z⟩
def divf (w : V3) : F := fun x y z => fx w.a x y z + fy w.b x y z + fz w.c x y z
def divb (w : V3) : F := fun x y z => bx w.a x y z + by' w.b x y z + bz w.c x y z
/-- E(t) = -(curl_b w(t+1) - curl_b w(t)); B(t) = curl_f curl_b w(t) -/
def Ef (c n : V3) : V3 := ⟨fun x y z => (curlb c).a x y z - (curlb n).a x y z,
  fun x y z => (curlb c).b x y z - (curlb n).b x y z, fun x y z => (curlb c).c x y z - (curlb n).c x y z⟩
def Bf (c : V3) : V3 := curlf (curlb c)

/-- rule a second-order form: p, c, n are three successive slices, den*(n+p) = num * (six neighbours of c) -/
def Rule (num den : Int) (p c n : V3) : Prop := ∀ x y z,
  den * (n.a x y z + p.a x y z) = num * six c.a x y z ∧ den * (n.b x y z + p.b x y z) = num * six c.b x y z ∧
  den * (n.c x y z + p.c x y z) = num * six c.c x y z

theorem divE (c n : V3) (x y z : Int) : divb (Ef c n) x y z = 0 := by
  simp only [divb, Ef, curlb, bx, by', bz]; omega
theorem divB (c : V3) (x y z : Int) : divf (Bf c) x y z = 0 := by
  simp only [divf, Bf, curlf, curlb, fx, fy, fz]; omega
/-- B(t+1) - B(t) = -curl_f E(t), for any two slices -/
theorem faraday (c n : V3) (x y z : Int) :
    (Bf n).a x y z - (Bf c).a x y z = -(curlf (Ef c n)).a x y z ∧
    (Bf n).b x y z - (Bf c).b x y z = -(curlf (Ef c n)).b x y z ∧
    (Bf n).c x y z - (Bf c).c x y z = -(curlf (Ef c n)).c x y z := by
  simp only [Bf, Ef, curlf, fx, fy, fz]; omega

/-- fourth equation, exact for any slices: the mismatch is the curl of the mismatch in the rule -/
theorem fourth_mismatch (num den : Int) (p c n : V3) (ra rb rc : F)
    (ha : ∀ x y z, den * (n.a x y z + p.a x y z) = num * six c.a x y z + ra x y z)
    (hb : ∀ x y z, den * (n.b x y z + p.b x y z) = num * six c.b x y z + rb x y z)
    (hc : ∀ x y z, den * (n.c x y z + p.c x y z) = num * six c.c x y z + rc x y z) (x y z : Int) :
    den * ((Ef c n).a x y z - (Ef p c).a x y z) = num * (curlb (Bf c)).a x y z
      + 2 * (den * (curlb c).a x y z) - 6 * (num * (curlb c).a x y z) - (curlb ⟨ra, rb, rc⟩).a x y z ∧
    den * ((Ef c n).b x y z - (Ef p c).b x y z) = num * (curlb (Bf c)).b x y z
      + 2 * (den * (curlb c).b x y z) - 6 * (num * (curlb c).b x y z) - (curlb ⟨ra, rb, rc⟩).b x y z ∧
    den * ((Ef c n).c x y z - (Ef p c).c x y z) = num * (curlb (Bf c)).c x y z
      + 2 * (den * (curlb c).c x y z) - 6 * (num * (curlb c).c x y z) - (curlb ⟨ra, rb, rc⟩).c x y z := by
  have a0 := ha x y z; have a1 := ha x (y-1) z; have a2 := ha x y (z-1)
  have b0 := hb x y z; have b1 := hb (x-1) y z; have b2 := hb x y (z-1)
  have c0 := hc x y z; have c1 := hc (x-1) y z; have c2 := hc x (y-1) z
  simp only [Ef, Bf, curlf, curlb, fx, fy, fz, bx, by', bz, six, Int.mul_add, Int.mul_sub,
    Int.add_sub_cancel, Int.sub_add_cancel] at *
  refine ⟨?_, ?_, ?_⟩ <;> omega

/-- coefficient 1/3: 3 (E(t) - E(t-1)) = curl_b B(t) -/
theorem fourth (p c n : V3) (h : Rule 1 3 p c n) (x y z : Int) :
    3 * ((Ef c n).a x y z - (Ef p c).a x y z) = (curlb (Bf c)).a x y z ∧
    3 * ((Ef c n).b x y z - (Ef p c).b x y z) = (curlb (Bf c)).b x y z ∧
    3 * ((Ef c n).c x y z - (Ef p c).c x y z) = (curlb (Bf c)).c x y z := by
  have := fourth_mismatch 1 3 p c n (fun _ _ _ => 0) (fun _ _ _ => 0) (fun _ _ _ => 0)
    (fun x y z => by have := (h x y z).1; omega) (fun x y z => by have := (h x y z).2.1; omega)
    (fun x y z => by have := (h x y z).2.2; omega) x y z
  simp only [curlb, bx, by', bz] at this ⊢
  omega

/-- the four together for a whole history w : time → fields; time from 0, nothing assumed about slices 0 and 1 -/
theorem net_maxwell (w : Nat → V3) (law : ∀ t, Rule 1 3 (w t) (w (t+1)) (w (t+2))) (t : Nat) (x y z : Int) :
    divb (Ef (w t) (w (t+1))) x y z = 0 ∧ divf (Bf (w t)) x y z = 0 ∧
    ((Bf (w (t+1))).a x y z - (Bf (w t)).a x y z = -(curlf (Ef (w t) (w (t+1)))).a x y z ∧
     (Bf (w (t+1))).b x y z - (Bf (w t)).b x y z = -(curlf (Ef (w t) (w (t+1)))).b x y z ∧
     (Bf (w (t+1))).c x y z - (Bf (w t)).c x y z = -(curlf (Ef (w t) (w (t+1)))).c x y z) ∧
    (3 * ((Ef (w (t+1)) (w (t+2))).a x y z - (Ef (w t) (w (t+1))).a x y z) = (curlb (Bf (w (t+1)))).a x y z ∧
     3 * ((Ef (w (t+1)) (w (t+2))).b x y z - (Ef (w t) (w (t+1))).b x y z) = (curlb (Bf (w (t+1)))).b x y z ∧
     3 * ((Ef (w (t+1)) (w (t+2))).c x y z - (Ef (w t) (w (t+1))).c x y z) = (curlb (Bf (w (t+1)))).c x y z) :=
  ⟨divE _ _ x y z, divB _ x y z, faraday _ _ x y z, fourth _ _ _ (law t) x y z⟩

/-- modulo q: whole-number representatives obeying the rule up to multiples of q give the fourth equation up to multiples of q
(the other three hold exactly for representatives) -/
theorem fourth_mod (q : Int) (p c n : V3)
    (h : ∀ x y z, q ∣ 3 * (n.a x y z + p.a x y z) - six c.a x y z ∧ q ∣ 3 * (n.b x y z + p.b x y z) - six c.b x y z ∧
      q ∣ 3 * (n.c x y z + p.c x y z) - six c.c x y z) (x y z : Int) :
    q ∣ 3 * ((Ef c n).a x y z - (Ef p c).a x y z) - (curlb (Bf c)).a x y z ∧
    q ∣ 3 * ((Ef c n).b x y z - (Ef p c).b x y z) - (curlb (Bf c)).b x y z ∧
    q ∣ 3 * ((Ef c n).c x y z - (Ef p c).c x y z) - (curlb (Bf c)).c x y z := by
  have m := fourth_mismatch 1 3 p c n (fun x y z => 3 * (n.a x y z + p.a x y z) - six c.a x y z)
    (fun x y z => 3 * (n.b x y z + p.b x y z) - six c.b x y z) (fun x y z => 3 * (n.c x y z + p.c x y z) - six c.c x y z)
    (fun x y z => by omega) (fun x y z => by omega) (fun x y z => by omega) x y z
  have sub4 : ∀ A B C D : Int, q ∣ A → q ∣ B → q ∣ C → q ∣ D → q ∣ -((A - B) - (C - D)) := fun A B C D a b c d =>
    Int.dvd_neg.mpr (Int.dvd_sub (Int.dvd_sub a b) (Int.dvd_sub c d))
  have tr : ∀ A B : Int, q ∣ A → A = B → q ∣ B := fun _ _ h e => e ▸ h
  refine ⟨?_, ?_, ?_⟩
  · have := sub4 _ _ _ _ (h x y z).2.2 (h x (y-1) z).2.2 (h x y z).2.1 (h x y (z-1)).2.1
    refine tr _ _ this ?_
    have := m.1; simp only [curlb, bx, by', bz] at this ⊢; omega
  · have := sub4 _ _ _ _ (h x y z).1 (h x y (z-1)).1 (h x y z).2.2 (h (x-1) y z).2.2
    refine tr _ _ this ?_
    have := m.2.1; simp only [curlb, bx, by', bz] at this ⊢; omega
  · have := sub4 _ _ _ _ (h x y z).2.1 (h (x-1) y z).2.1 (h x y z).1 (h x (y-1) z).1
    refine tr _ _ this ?_
    have := m.2.2; simp only [curlb, bx, by', bz] at this ⊢; omega

/-- CONTROL 1: coefficient 1 instead of 1/3. A field obeying the rule for which E(t)-E(t-1) differs from curl B. -/
theorem control_coefficient : ∃ p c n : V3, Rule 1 1 p c n ∧
    (Ef c n).c 0 0 0 - (Ef p c).c 0 0 0 ≠ (curlb (Bf c)).c 0 0 0 := by
  refine ⟨⟨fun _ _ _ => 0, fun _ _ _ => 0, fun _ _ _ => 0⟩, ⟨fun _ _ _ => 0, fun x _ _ => x, fun _ _ _ => 0⟩,
    ⟨fun _ _ _ => 0, fun x _ _ => 6 * x, fun _ _ _ => 0⟩, ?_, by decide⟩
  intro x y z; simp only [six]; omega
/-- CONTROL 2: a general field has divergence; curl fields don't. -/
theorem control_div : ∃ e : V3, divb e 0 0 0 ≠ 0 := ⟨⟨fun x _ _ => x, fun _ _ _ => 0, fun _ _ _ => 0⟩, by decide⟩
/-- CONTROL 3: the law is not empty: a non-zero solution with E and B not zero at a place exists for two steps' worth of slices -/
theorem control_nonzero : ∃ p c n : V3, Rule 1 3 p c n ∧ (Ef c n).c 0 0 0 ≠ 0 ∧ (Bf c).b 0 0 0 ≠ 0 := by
  refine ⟨⟨fun _ _ _ => 0, fun x _ _ => 2 * (x*x) + 2, fun _ _ _ => 0⟩, ⟨fun _ _ _ => 0, fun x _ _ => 3 * (x*x), fun _ _ _ => 0⟩,
    ⟨fun _ _ _ => 0, fun x _ _ => 4 * (x*x), fun _ _ _ => 0⟩, ?_, by decide, by decide⟩
  intro x y z
  simp only [six, Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul]; omega

/-- the third micro wave is unseen: adding a gradient changes neither E nor B -/
theorem gradient_unseen (w : V3) (g : F) :
    curlb ⟨fun x y z => w.a x y z + bx g x y z, fun x y z => w.b x y z + by' g x y z, fun x y z => w.c x y z + bz g x y z⟩
      = curlb w := by
  simp only [curlb, bx, by', bz, V3.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> (funext x y z; omega)

#print axioms net_maxwell
#print axioms fourth_mismatch
#print axioms fourth_mod
#print axioms control_coefficient
#print axioms control_nonzero
#print axioms gradient_unseen
