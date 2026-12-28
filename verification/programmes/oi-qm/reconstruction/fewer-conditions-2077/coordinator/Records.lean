/- R7: records force roundness and free turning. Algebraic core. Core Lean, no Mathlib.
   States are functions ι → Rat. The invariant scalar product is a hypothesis; compactness and
   "every direction meets the boundary exactly once" enter as the function lam. -/
namespace R7
variable {ι : Type}
abbrev V (ι : Type) := ι → Rat
def comb (s : Rat) (x : V ι) (t : Rat) (y : V ι) : V ι := fun i => s * x i + t * y i

/-- `f` keeps combinations with weights 2 and -1 (true for every affine map). -/
def Aff (f : V ι → V ι) : Prop := ∀ x y, f (comb 2 x (-1) y) = comb 2 (f x) (-1) (f y)

/-- 1. Off position + records from two opposite states: the fourth partner state gives `2D - 1`.
    `E y` is the cell's change when the partner starts in `y`; `mix` is "equal fair mixtures act equally". -/
theorem switch {P : Type} (E : P → V ι → V ι) (D : V ι → V ι) (r r' w w' : P)
    (mix : ∀ x i, E r x i + E r' x i = E w x i + E w' x i)
    (off : ∀ x, E w x = x) (rec1 : ∀ x, E r x = D x) (rec2 : ∀ x, E r' x = D x) :
    ∀ x, E w' x = comb 2 (D x) (-1) x := by
  intro x; funext i
  have h := mix x i
  rw [off, rec1, rec2] at h
  simp only [comb]; grind

/-- 2. A record repeated is the same record, so `2D - 1` is its own inverse. -/
theorem involution (D : V ι → V ι) (aff : Aff D) (idem : ∀ x, D (D x) = D x) (x : V ι) :
    comb 2 (D (comb 2 (D x) (-1) x)) (-1) (comb 2 (D x) (-1) x) = x := by
  rw [aff, idem]; funext i; simp only [comb]; grind

/-- 3. The half turn about `m = u + v` carries `u` to `v`, if both have the same length. -/
theorem half_turn (ip : V ι → V ι → Rat) (symm : ∀ x y, ip x y = ip y x)
    (lin : ∀ s x t y z, ip (comb s x t y) z = s * ip x z + t * ip y z)
    (u v : V ι) (len : ip u u = ip v v) (nz : ip (comb 1 u 1 v) (comb 1 u 1 v) ≠ 0) :
    comb (2 * (ip u (comb 1 u 1 v) / ip (comb 1 u 1 v) (comb 1 u 1 v))) (comb 1 u 1 v) (-1) u = v := by
  have a : ip u (comb 1 u 1 v) = ip u u + ip u v := by rw [symm, lin, symm v u]; grind
  have b : ip v (comb 1 u 1 v) = ip u u + ip u v := by rw [symm, lin, len]; grind
  have c : ip (comb 1 u 1 v) (comb 1 u 1 v) = 2 * ip u (comb 1 u 1 v) := by
    conv => lhs; rw [lin]
    grind
  have k : 2 * (ip u (comb 1 u 1 v) / ip (comb 1 u 1 v) (comb 1 u 1 v)) = 1 := by
    have : ip u (comb 1 u 1 v) = ip (comb 1 u 1 v) (comb 1 u 1 v) / 2 := by grind
    rw [this]; grind
  rw [k]; funext i; simp only [comb]; grind

/-- 4. Half turns that keep the body make all radii equal. `lam u` is the largest `s` with `s u` in the body. -/
theorem round {U : Type} (lam : U → Rat) (inK : Rat → U → Prop)
    (top : ∀ u s, inK s u → s ≤ lam u) (mem : ∀ u, inK (lam u) u)
    (carry : ∀ u v s, inK s u → inK s v) (u v : U) : lam u = lam v :=
  Rat.le_antisymm (top v _ (carry u v _ (mem u))) (top u _ (carry v u _ (mem v)))
end R7
#print axioms R7.switch
#print axioms R7.involution
#print axioms R7.half_turn
#print axioms R7.round
