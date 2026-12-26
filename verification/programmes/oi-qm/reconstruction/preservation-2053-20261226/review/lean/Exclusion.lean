/- No Mathlib. Real or rational weights, arbitrary finite additive group.
   An independent proof by normality instead of Fourier inversion. -/
open Lean.Grind Std
namespace Exclusion
variable {G R : Type} [AddCommGroup G] [CommRing R]
open AddCommGroup AddCommMonoid
def tot (l : List G) (f : G → R) : R := match l with
  | [] => 0
  | a::t => f a + tot t f

omit [AddCommGroup G] in
theorem perm {l k : List G} (h : l.Perm k) (f : G → R) : tot l f = tot k f := by
  induction h with
  | nil => rfl
  | cons a h ih => simp only [tot, ih]
  | swap a b l => simp only [tot]; grind
  | trans a b ih jh => exact ih.trans jh

structure Space (G : Type) where
  pts : List G
  nd : pts.Nodup
  full : ∀ x, x ∈ pts

theorem shift (s : Space G) (v : G) (f : G → R) :
    tot s.pts (fun z => f (z + v)) = tot s.pts f := by
  have inj : ∀ (l : List G), l.Nodup → (l.map (· + v)).Nodup := by
    intro l
    induction l with
    | nil => simp
    | cons a l ih =>
      simp only [List.nodup_cons, List.map_cons]
      intro h
      refine ⟨?_, ih h.2⟩
      intro he
      obtain ⟨b,hb,hv⟩ := List.mem_map.mp he
      have eq : b = a := by
        simpa only [add_sub_cancel] using congrArg (· - v) hv
      exact h.1 (eq ▸ hb)
  have hp : (s.pts.map (· + v)).Perm s.pts := by
    apply (List.perm_ext_iff_of_nodup (inj _ s.nd) s.nd).mpr
    exact fun a => ⟨fun _ => s.full a, fun _ =>
      List.mem_map.mpr ⟨a-v,s.full _,sub_add_cancel ..⟩⟩
  refine Eq.trans ?_ (perm hp f)
  generalize s.pts = l
  induction l with
  | nil => rfl
  | cons a l ih => simp only [List.map_cons, tot, ih]

omit [AddCommGroup G] in
theorem split (l : List G) (f g : G → R) :
    tot l (fun t => f t + g t) = tot l f + tot l g := by
  induction l <;> simp only [tot, *] <;> grind

omit [AddCommGroup G] in
theorem scale (l : List G) (a : R) (f : G → R) :
    tot l (fun t => a * f t) = a * tot l f := by
  induction l <;> simp only [tot, *] <;> grind

omit [AddCommGroup G] in
theorem sub (l : List G) (f g : G → R) :
    tot l (fun t => f t - g t) = tot l f - tot l g := by
  induction l <;> simp only [tot, *] <;> grind

omit [AddCommGroup G] in
theorem ztot (l : List G) : tot l (fun _ => (0:R)) = 0 := by
  induction l <;> simp only [tot, *, zero_add]

omit [AddCommGroup G] in
theorem swap (l k : List G) (f : G → G → R) :
    tot l (fun x => tot k (f x)) = tot k (fun y => tot l fun x => f x y) := by
  induction l with
  | nil => simp only [tot,ztot]
  | cons a l ih => simp only [tot,split,ih]

theorem msub (a b c : R) : a * (b-c) = a*b - a*c := by grind

variable (s : Space G)
def conv (u x : G → R) (z : G) : R := tot s.pts fun t => u t * x (z-t)
def back (u x : G → R) (z : G) : R := tot s.pts fun t => u t * x (z+t)
def ip (x y : G → R) : R := tot s.pts fun t => x t * y t

theorem adjoint (u x y : G → R) : ip s x (conv s u y) = ip s (back s u x) y := by
  unfold ip conv back
  simp only [← scale]
  rw [swap]
  conv => rhs; arg 2; ext z; rw [CommSemiring.mul_comm _ (y z), ← scale]
  conv => rhs; rw [swap]
  apply congrArg (tot s.pts)
  funext t
  rw [← shift s t (fun z => x z * (u t * y (z - t)))]
  simp only [add_sub_cancel]
  apply congrArg (tot s.pts)
  funext z
  grind

theorem normal (u x : G → R) : conv s u (back s u x) = back s u (conv s u x) := by
  funext z
  unfold conv back
  simp only [← scale]
  rw [swap]
  apply congrArg (tot s.pts)
  funext a
  apply congrArg (tot s.pts)
  funext b
  have he : z - b + a = z + a - b := by
    rw [sub_eq_add_neg, sub_eq_add_neg, add_assoc, add_comm (-b), ← add_assoc]
  rw [he]; grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
omit [AddCommGroup G] in
theorem definite (x : G → R) (h : ip s x x = 0) : x = fun _ => 0 := by
  have nn : ∀ l : List G, 0 ≤ tot l (fun t => x t * x t) := by
    intro l
    induction l with
    | nil => exact Std.le_refl _
    | cons a l ih =>
      have ha := OrderedRing.sq_nonneg (a := x a)
      rw [Semiring.pow_two] at ha
      rw [tot]; grind
  have stop : ∀ l : List G, tot l (fun t => x t * x t) = 0 → ∀ t ∈ l, x t = 0 := by
    intro l
    induction l with
    | nil => simp
    | cons a l ih =>
      rw [tot]
      intro hz t ht
      have ha : x a = 0 := by
        apply Classical.byContradiction
        intro hne
        have hp := OrderedRing.sq_pos hne
        rw [Semiring.pow_two] at hp
        have := nn l
        grind
      rcases List.mem_cons.mp ht with rfl|ht
      · exact ha
      · exact ih (by rw [ha, Semiring.zero_mul, zero_add] at hz; exact hz) _ ht
  exact funext fun t => stop s.pts h t (s.full t)

theorem ker (u x : G → R) (h : conv s u x = fun _ => 0) : back s u x = fun _ => 0 := by
  apply definite s
  rw [← adjoint, normal, h]
  simp only [ip,back,Semiring.mul_zero,ztot]

def sums (u : G → R) : Nat → (G → R) → (G → R)
  | 0, x => x
  | n+1, x => sums u n (conv s u x)

theorem lower (u : G → R) (m : Nat) (x y : G → R)
    (h : sums s u (m+1) x = sums s u (m+1) y) : conv s u x = conv s u y := by
  induction m generalizing x y with
  | zero => exact h
  | succ m ih =>
    let d := fun z => conv s u x z - conv s u y z
    have hd : conv s u d = fun _ => 0 := by
      have eq := ih (conv s u x) (conv s u y) h
      funext z
      simp only [conv,d,msub,sub]
      exact sub_eq_zero_iff.mpr (congrFun eq z)
    have hb := ker s u d hd
    have eq' (w : G → R) : ip s d (conv s u w) = 0 := by
      rw [adjoint,hb]; simp only [ip,Semiring.zero_mul,ztot]
    have hh : ip s d d = 0 := by
      have hid : ip s d d = ip s d (conv s u x) - ip s d (conv s u y) := by
        unfold ip
        rw [← sub]
        apply congrArg (tot s.pts); funext z; unfold d; grind
      rw [hid,eq',eq',sub_self]
    have h0 := definite s d hh
    exact funext fun z => sub_eq_zero_iff.mp (congrFun h0 z)

/-- Equality of the two sum distributions using either reference, for any
positive reference count. The conclusion is equality of signed tables. -/
theorem exclusion (u v : G → R) (m : Nat)
    (hu : sums s u (m+1) u = sums s u (m+1) v)
    (hv : sums s v (m+1) u = sums s v (m+1) v) : u = v := by
  let d := fun z => u z - v z
  have eq (w : G → R) (hw : sums s w (m+1) u = sums s w (m+1) v) : ip s w d = 0 := by
    have h0 : conv s w d = fun _ => 0 := by
      have eq := lower s w m u v hw
      funext z
      simp only [conv,d,msub,sub]
      exact sub_eq_zero_iff.mpr (congrFun eq z)
    have he := congrFun (ker s w d h0) 0
    simpa only [back, ip, zero_add] using he
  have hdd : ip s d d = 0 := by
    have ht : ip s d d = ip s u d - ip s v d := by
      unfold ip
      rw [← sub]
      apply congrArg (tot s.pts); funext t; unfold d; grind
    rw [ht,eq u hu,eq v hv,sub_self]
  have hzero := definite s d hdd
  exact funext fun z => sub_eq_zero_iff.mp (congrFun hzero z)
#print axioms exclusion
end Exclusion
