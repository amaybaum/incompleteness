import Mathlib
/-! Bounded integer solutions of a translation-invariant linear equation with integer
coefficients also solve the equation with every step multiplied by a large prime
(Kari--Szabados dilation lemma, proved here directly), and its use for the lattice wave equation. -/
open Finset
namespace B2

/-- shifts acting on functions with values in `ZMod P` -/
noncomputable def shift (P : ℕ) (G : Type*) [AddCommGroup G] :
    Multiplicative G →* Module.End (ZMod P) (G → ZMod P) where
  toFun v := { toFun := fun f g => f (g + v.toAdd), map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
  map_one' := by ext f g; simp
  map_mul' := fun v w => by
    ext f g
    simp [Module.End.mul_apply, add_assoc]

theorem dilate_mod {G ι : Type*} [AddCommGroup G] [Fintype ι] (P : ℕ) [hP : Fact P.Prime]
    (a : ι → ZMod P) (v : ι → G) (f : G → ZMod P)
    (h : ∀ g, ∑ j, a j * f (g + v j) = 0) : ∀ g, ∑ j, a j * f (g + P • v j) = 0 := by
  classical
  let Φ := AddMonoidAlgebra.lift (ZMod P) (Module.End (ZMod P) (G → ZMod P)) G (shift P G)
  let p : AddMonoidAlgebra (ZMod P) G := ∑ j, AddMonoidAlgebra.single (v j) (a j)
  have act : ∀ (w : ι → G) (g : G),
      (Φ (∑ j, AddMonoidAlgebra.single (w j) (a j)) f) g = ∑ j, a j * f (g + w j) := by
    intro w g
    simp [Φ, map_sum, AddMonoidAlgebra.lift_single, shift, LinearMap.sum_apply]
  have h0 : Φ p f = 0 := by ext g; rw [act v g]; simpa using h g
  have : CharP (AddMonoidAlgebra (ZMod P) G) P :=
    charP_of_injective_algebraMap (R := ZMod P) (algebraMap (ZMod P) (AddMonoidAlgebra (ZMod P) G)).injective P
  have : ExpChar (AddMonoidAlgebra (ZMod P) G) P := ExpChar.prime hP.out
  have hp : p ^ P = ∑ j, AddMonoidAlgebra.single (P • v j) (a j) := by
    simp only [p]
    rw [sum_pow_char]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [AddMonoidAlgebra.single_pow, ZMod.pow_card]
  have h1 : Φ (p ^ P) f = 0 := by
    rw [← pow_sub_one_mul hP.out.ne_zero p, map_mul, Module.End.mul_apply, h0, map_zero]
  intro g
  rw [← act (fun j => P • v j) g, ← hp, h1]; rfl

/-- the dilation lemma over the integers -/
theorem dilate {G ι : Type*} [AddCommGroup G] [Fintype ι] (P : ℕ) (hP : P.Prime)
    (a : ι → ℤ) (v : ι → G) (d : G → ℤ) (M : ℤ) (hd : ∀ g, |d g| ≤ M)
    (hM : (∑ j, |a j|) * M < P)
    (h : ∀ g, ∑ j, a j * d (g + v j) = 0) : ∀ g, ∑ j, a j * d (g + P • v j) = 0 := by
  have : Fact P.Prime := ⟨hP⟩
  intro g
  have hm := dilate_mod P (fun j => ((a j : ℤ) : ZMod P)) v (fun g => ((d g : ℤ) : ZMod P))
    (fun g => by have := congrArg (Int.cast : ℤ → ZMod P) (h g); push_cast at this; simpa using this) g
  have hdvd : (P : ℤ) ∣ ∑ j, a j * d (g + P • v j) := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]; push_cast; exact hm
  refine Int.eq_zero_of_abs_lt_dvd hdvd (lt_of_le_of_lt ?_ hM)
  calc |∑ j, a j * d (g + P • v j)| ≤ ∑ j, |a j * d (g + P • v j)| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ j, |a j| * M := Finset.sum_le_sum fun j _ => by
        rw [abs_mul]; exact mul_le_mul_of_nonneg_left (hd _) (abs_nonneg _)
    _ = _ := by rw [Finset.sum_mul]

/-- the lattice wave equation with step `n` in all four directions -/
def Wave (n : ℤ) (d : ℤ × ℤ × ℤ × ℤ → ℤ) : Prop := ∀ t x y z,
  3 * (d (t+n,x,y,z) + d (t-n,x,y,z)) =
    d (t,x+n,y,z) + d (t,x-n,y,z) + d (t,x,y+n,z) + d (t,x,y-n,z) + d (t,x,y,z+n) + d (t,x,y,z-n)

def co : Fin 8 → ℤ := ![3,3,-1,-1,-1,-1,-1,-1]
def ve : Fin 8 → ℤ × ℤ × ℤ × ℤ :=
  ![(1,0,0,0),(-1,0,0,0),(0,1,0,0),(0,-1,0,0),(0,0,1,0),(0,0,-1,0),(0,0,0,1),(0,0,0,-1)]

/-- A bounded integer solution of the lattice wave equation solves it at every prime step `P > 12 M`. -/
theorem wave_dilate (d : ℤ × ℤ × ℤ × ℤ → ℤ) (M : ℤ) (hd : ∀ g, |d g| ≤ M) (h : Wave 1 d)
    (P : ℕ) (hP : P.Prime) (hM : 12 * M < P) : Wave P d := by
  have key := dilate P hP co ve d M hd (by simpa [co, Fin.sum_univ_succ] using (by linarith : (12:ℤ) * M < P))
    (by rintro ⟨t,x,y,z⟩
        have := h t x y z
        simp [co, ve, Fin.sum_univ_succ, ← sub_eq_add_neg]
        linarith)
  intro t x y z
  have this := key (t,x,y,z)
  have e : ∀ a b c e : ℤ, P • ((a,b,c,e) : ℤ × ℤ × ℤ × ℤ) = (P*a, P*b, P*c, P*e) := by
    intro a b c e; simp [Prod.smul_mk]
  rw [Fin.sum_univ_eight] at this
  change 3 * d ((t,x,y,z) + P • ((1,0,0,0) : ℤ × ℤ × ℤ × ℤ)) + 3 * d ((t,x,y,z) + P • ((-1,0,0,0) : ℤ × ℤ × ℤ × ℤ))
    + (-1) * d ((t,x,y,z) + P • ((0,1,0,0) : ℤ × ℤ × ℤ × ℤ)) + (-1) * d ((t,x,y,z) + P • ((0,-1,0,0) : ℤ × ℤ × ℤ × ℤ))
    + (-1) * d ((t,x,y,z) + P • ((0,0,1,0) : ℤ × ℤ × ℤ × ℤ)) + (-1) * d ((t,x,y,z) + P • ((0,0,-1,0) : ℤ × ℤ × ℤ × ℤ))
    + (-1) * d ((t,x,y,z) + P • ((0,0,0,1) : ℤ × ℤ × ℤ × ℤ)) + (-1) * d ((t,x,y,z) + P • ((0,0,0,-1) : ℤ × ℤ × ℤ × ℤ)) = 0 at this
  simp only [e, Prod.mk_add_mk, mul_one, mul_zero, mul_neg, add_zero, ← sub_eq_add_neg] at this
  linarith

/-! ### exact small facts about the rounded rule -/
def R (m : ℤ) : ℤ := (m + 1) / 3

/-- Dither identity: averaged over one full set of residues, rounding acts as division by three. -/
theorem dither (c s : ℤ) : (R (3*c-1+s) - R (3*c-1)) + (R (3*c+s) - R (3*c)) + (R (3*c+1+s) - R (3*c+1)) = s := by
  unfold R; omega

/-- Residue zero is stiff: a unit change of the sum does nothing. -/
theorem stiff (c s : ℤ) (h : |s| ≤ 1) : R (3*c+s) = R (3*c) := by
  unfold R; rw [abs_le] at h; omega

/-- a displacement whose neighbour sum is divisible by three sees no rounding, on any background -/
theorem transparent (S m : ℤ) : R (S + 3*m) = R S + m := by unfold R; omega

/-- period-four vacuum: if the neighbour sum of `X-c` stays in {-1,0,1} the force is 2c -/
theorem frozen (c s : ℤ) (h : |s| ≤ 1) : R (6*c+s) = 2*c := by
  unfold R; rw [abs_le] at h; omega

/-- indicator of the code set `x+3y+5z ∈ {0,1} mod 12`, written with floors -/
def ind (x y z : ℤ) : ℤ := (x+3*y+5*z)/12 - (x+3*y+5*z-2)/12

theorem ind_eq (x y z : ℤ) : ind x y z = if (x+3*y+5*z) % 12 < 2 then 1 else 0 := by
  unfold ind; split_ifs <;> omega

/-- sum over the six neighbours -/
def nb (u : ℤ → ℤ → ℤ → ℤ) (x y z : ℤ) : ℤ :=
  u (x+1) y z + u (x-1) y z + u x (y+1) z + u x (y-1) z + u x y (z+1) + u x y (z-1)

/-- every site has exactly one of its six neighbours in the code set -/
theorem perfect (x y z : ℤ) : nb ind x y z = 1 := by
  unfold nb ind
  have e1 : x+1+3*y+5*z = (x+3*y+5*z)+1 := by ring
  have e2 : x-1+3*y+5*z = (x+3*y+5*z)-1 := by ring
  have e3 : x+3*(y+1)+5*z = (x+3*y+5*z)+3 := by ring
  have e4 : x+3*(y-1)+5*z = (x+3*y+5*z)-3 := by ring
  have e5 : x+3*y+5*(z+1) = (x+3*y+5*z)+5 := by ring
  have e6 : x+3*y+5*(z-1) = (x+3*y+5*z)-5 := by ring
  rw [e1,e2,e3,e4,e5,e6]
  generalize x+3*y+5*z = n
  omega

/-- time pattern (u, w, -u, -w) about a constant c -/
def vac (c : ℤ) (u w : ℤ → ℤ → ℤ → ℤ) (t x y z : ℤ) : ℤ :=
  if t % 4 = 0 then c + u x y z else if t % 4 = 1 then c + w x y z
  else if t % 4 = 2 then c - u x y z else c - w x y z

theorem nb_small (u : ℤ → ℤ → ℤ → ℤ) (h : ∀ x y z, |u x y z| ≤ ind x y z) (x y z : ℤ) :
    -1 ≤ nb u x y z ∧ nb u x y z ≤ 1 := by
  have p := perfect x y z
  unfold nb at *
  have a := abs_le.mp (h (x+1) y z); have b := abs_le.mp (h (x-1) y z)
  have c := abs_le.mp (h x (y+1) z); have d := abs_le.mp (h x (y-1) z)
  have e := abs_le.mp (h x y (z+1)); have f := abs_le.mp (h x y (z-1))
  constructor <;> linarith [a.1,a.2,b.1,b.2,c.1,c.2,d.1,d.2,e.1,e.2,f.1,f.2]

/-- **Code vacuum.** Arbitrary signs -1,0,1 on the code set, independently on two slices, give an
exact period-four solution of the rounded rule on all of `ℤ³`, with values in {c-1,c,c+1}. -/
theorem code_vacuum (c : ℤ) (u w : ℤ → ℤ → ℤ → ℤ) (hu : ∀ x y z, |u x y z| ≤ ind x y z)
    (hw : ∀ x y z, |w x y z| ≤ ind x y z) (t x y z : ℤ) :
    vac c u w (t+1) x y z = R (nb (vac c u w t) x y z) - vac c u w (t-1) x y z := by
  have h1 := nb_small u hu x y z
  have h2 := nb_small w hw x y z
  have h : t % 4 = 0 ∨ t % 4 = 1 ∨ t % 4 = 2 ∨ t % 4 = 3 := by omega
  unfold nb at *
  rcases h with h|h|h|h
  · have hp : (t+1)%4 = 1 := by omega
    have hm : (t-1)%4 = 3 := by omega
    simp only [vac, h, hp, hm, R]; norm_num; omega
  · have hp : (t+1)%4 = 2 := by omega
    have hm : (t-1)%4 = 0 := by omega
    simp only [vac, h, hp, hm, R]; norm_num; omega
  · have hp : (t+1)%4 = 3 := by omega
    have hm : (t-1)%4 = 1 := by omega
    simp only [vac, h, hp, hm, R]; norm_num; omega
  · have hp : (t+1)%4 = 0 := by omega
    have hm : (t-1)%4 = 2 := by omega
    simp only [vac, h, hp, hm, R]; norm_num; omega

/-- Four body-diagonal families in both senses: arbitrary integer profiles, exact on any
background without wrap, since every neighbour sum they contribute is divisible by three. -/
theorem diagonal (f : ℤ → ℤ) (t x y z S : ℤ) :
    R (S + nb (fun x y z => f (x+y+z-t)) x y z) = R S + f (x+y+z-(t+1)) + f (x+y+z-(t-1)) := by
  unfold nb
  have a1 : x+1+y+z-t = x+y+z-(t-1) := by ring
  have a2 : x-1+y+z-t = x+y+z-(t+1) := by ring
  have a3 : x+(y+1)+z-t = x+y+z-(t-1) := by ring
  have a4 : x+(y-1)+z-t = x+y+z-(t+1) := by ring
  have a5 : x+y+(z+1)-t = x+y+z-(t-1) := by ring
  have a6 : x+y+(z-1)-t = x+y+z-(t+1) := by ring
  simp only [a1,a2,a3,a4,a5,a6, R]
  omega

end B2
#print axioms B2.dilate
#print axioms B2.wave_dilate
#print axioms B2.dither
#print axioms B2.stiff
#print axioms B2.transparent
#print axioms B2.perfect
#print axioms B2.code_vacuum
#print axioms B2.diagonal
