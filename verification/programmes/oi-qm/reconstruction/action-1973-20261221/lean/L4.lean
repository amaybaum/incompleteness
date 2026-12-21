import Std

/-!
A system-only reader receives one direction λ. At input r its weighting
relative to normalized area is 4 max(r·λ,0). The same response functions
must serve all rows. Mixed and deterministic responses are both covered.
-/
open Std Lean.Grind Lean.Grind.OrderedRing

namespace MarginalTrine

/-- Only declared integrable functions enter linearity and order. -/
structure Average (Ω R : Type) [Field R] [LE R] where
  ok : (Ω → R) → Prop
  E : (Ω → R) → R
  mono : ∀ {f g}, ok f → ok g → (∀ w, f w ≤ g w) → E f ≤ E g
  plus : ∀ {f g}, ok f → ok g →
    ok (fun w => f w + g w) ∧ E (fun w => f w + g w) = E f + E g
  minus : ∀ {f g}, ok f → ok g →
    ok (fun w => f w - g w) ∧ E (fun w => f w - g w) = E f - E g
  scale : ∀ c : R, ∀ {f}, ok f →
    ok (fun w => c * f w) ∧ E (fun w => c * f w) = c * E f

variable {Ω R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
variable [DecidableLE R]

def pos (x : R) := if 0 ≤ x then x else 0
def side (x : R) : R := if 0 ≤ x then 1 else 0

/-- x = m₁·λ, y = m₂·λ and x+y = −m₃·λ. The other row is −x. -/
def value (x y p q : R) :=
  4*pos y*p + 4*pos (x+y)*q - 4*pos x*q - 4*pos (-x)*p

/-- Labels 2 and 3 receive p and q. Label 1 receives the remainder. -/
theorem support (x y p q : R) (hp : 0 ≤ p) (hq : 0 ≤ q) (h : p+q ≤ 1) :
    value x y p q ≤ 4*pos y*side x + 4*pos (x+y)*(1-side x) := by
  let M := if 0 ≤ x then 4*pos y else 4*pos (x+y)
  have aux : 0 ≤ M ∧ 4*pos y - 4*pos (-x) ≤ M ∧ 4*pos (x+y) - 4*pos x ≤ M := by
    simp only [M, pos]
    grind
  have eq : 4*pos y*side x + 4*pos (x+y)*(1-side x) = M := by
    simp only [M, side]
    split <;> grobner
  have e : value x y p q = (4*pos y-4*pos (-x))*p + (4*pos (x+y)-4*pos x)*q := by
    unfold value
    grobner
  rw [eq, e]
  have f := mul_le_mul_of_nonneg_right aux.2.1 hp
  have g := mul_le_mul_of_nonneg_right aux.2.2 hq
  have r := mul_le_mul_of_nonneg_left h aux.1
  rw [Semiring.left_distrib, Semiring.mul_one] at r
  exact Std.le_trans (OrderedAdd.add_le_add f g) r

theorem maximizer (x y : R) :
    value x y (side x) (1-side x) = 4*pos y*side x + 4*pos (x+y)*(1-side x) := by
  unfold value side
  by_cases h : 0 ≤ x
  · have z : pos (-x) = 0 := by unfold pos; grind
    rw [z, if_pos h]
    grobner
  · have z : pos x = 0 := by unfold pos; grind
    rw [z, if_neg h]
    grobner

def paid (r p : Ω → R) := fun w => 4*pos (r w)*p w
def base (r : Ω → R) := fun w => 4*pos (r w)
def oddTerm (r p : Ω → R) := fun w => r w*(2*p w-1)
def evenTerm (r p : Ω → R) := fun w => (pos (r w)+pos (-r w))*(2*p w-1)

/-- For r·λ and a hemisphere response p with normal n, d represents r·n.
The last two equalities encode the signed first moment and cancellation
of the absolute part by antipodal pairing. -/
structure Slice (m : Average Ω R) (r p : Ω → R) (d : R) : Prop where
  br : m.ok (base r)
  norm : m.E (base r) = 1
  odd : m.ok (oddTerm r p)
  signed : 2*m.E (oddTerm r p) = d
  even : m.ok (evenTerm r p)
  cancels : m.E (evenTerm r p) = 0

theorem hemisphere (m : Average Ω R) (r p : Ω → R) (d : R) (h : Slice m r p d) :
    m.ok (paid r p) ∧ 2*m.E (paid r p) = 1+d := by
  have i := m.plus h.odd h.even
  have j := m.scale 2 i.1
  have u := m.plus h.br j.1
  have eq : (fun w => base r w + 2*(oddTerm r p w + evenTerm r p w)) =
      (fun w => 2*paid r p w) := by
    funext w
    simp only [base, oddTerm, evenTerm, paid, pos]
    by_cases a : 0 ≤ r w
    · have k : (if 0 ≤ -r w then -r w else 0) = 0 := by grind
      rw [if_pos a, k]
      grobner
    · have k : 0 ≤ -r w := by grind
      rw [if_neg a, if_pos k]
      grobner
  rw [eq] at u
  have hn : (2 : R) ≠ 0 := by grind
  have inv := Field.inv_mul_cancel hn
  have fair := m.scale ((2:R)⁻¹) u.1
  have id : (fun w => (2:R)⁻¹*(2*paid r p w)) = paid r p := by
    funext w
    rw [← Semiring.mul_assoc, inv, Semiring.one_mul]
  rw [id] at fair
  refine ⟨fair.1, ?_⟩
  rw [← (m.scale 2 fair.1).2, u.2, j.2, i.2, h.norm, h.cancels]
  have := h.signed
  grobner

/-- The four row entries of the signed witness. The premise on each
hemisphere supplies the scalar product −1/2 without division. -/
theorem integrated (m : Average Ω R) (x y p q : Ω → R) (d : R) (hd : 2*d = -1)
    (h₁ : Slice m y (fun w => side (x w)) d)
    (h₂ : Slice m (fun w => x w+y w) (fun w => 1-side (x w)) d)
    (resp : ∀ w, 0 ≤ p w ∧ 0 ≤ q w ∧ p w+q w ≤ 1)
    (o₁ : m.ok (paid y p)) (o₂ : m.ok (paid (fun w => x w+y w) q))
    (o₃ : m.ok (paid x q)) (o₄ : m.ok (paid (fun w => -x w) p)) :
    2*(m.E (paid y p) + m.E (paid (fun w => x w+y w) q)
      - m.E (paid x q) - m.E (paid (fun w => -x w) p)) ≤ 1 := by
  have u := hemisphere _ _ _ _ h₁
  have v := hemisphere _ _ _ _ h₂
  have target := m.plus u.1 v.1
  have a := m.plus o₁ o₂
  have b := m.minus a.1 o₃
  have c := m.minus b.1 o₄
  have le := m.mono c.1 target.1
    (fun w => support (x w) (y w) (p w) (q w) (resp w).1 (resp w).2.1 (resp w).2.2)
  rw [c.2, b.2, a.2, target.2] at le
  have u' := u.2
  have v' := v.2
  grind_linarith

omit [DecidableLE R] in
/-- The target row dots are 0, 0, −γ, −γ, with γ = √3/2.
The inputs are m₂, −m₃, m₁ and −m₁ in reward order. -/
theorem threshold (γ v A B C D : R) (pg : 0 < γ) (root : 4*γ^2 = 3)
    (a : 3*A = 1) (b : 3*B = 1) (c : 3*C = 1-v*γ) (d : 3*D = 1-v*γ)
    (cap : 2*(A+B-C-D) ≤ 1) : v ≤ γ ∧ γ < 1 := by
  have sq : γ^2 = γ*γ := by grobner
  rw [sq] at root
  constructor
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right pg).mp
    grind
  · by_cases lt : γ < 1
    · exact lt
    · have ge : 1 ≤ γ := by grind
      have g := mul_le_mul_of_nonneg_right ge (Std.le_of_lt pg)
      rw [Semiring.one_mul] at g
      grind

theorem obstruction (m : Average Ω R) (x y p q : Ω → R) (d γ v : R)
    (hd : 2*d = -1) (pg : 0 < γ) (root : 4*γ^2 = 3)
    (h₁ : Slice m y (fun w => side (x w)) d)
    (h₂ : Slice m (fun w => x w+y w) (fun w => 1-side (x w)) d)
    (resp : ∀ w, 0 ≤ p w ∧ 0 ≤ q w ∧ p w+q w ≤ 1)
    (o₁ : m.ok (paid y p)) (o₂ : m.ok (paid (fun w => x w+y w) q))
    (o₃ : m.ok (paid x q)) (o₄ : m.ok (paid (fun w => -x w) p))
    (a : 3*m.E (paid y p) = 1)
    (b : 3*m.E (paid (fun w => x w+y w) q) = 1)
    (c : 3*m.E (paid x q) = 1-v*γ)
    (e : 3*m.E (paid (fun w => -x w) p) = 1-v*γ) :
    v ≤ γ ∧ γ < 1 :=
  threshold γ v _ _ _ _ pg root a b c e
    (integrated m x y p q d hd h₁ h₂ resp o₁ o₂ o₃ o₄)

section Ranking

def mix (k p q : R) := ((1-k)+k*(p+q))/3

def prob (a : R) := 0 ≤ a ∧ a ≤ 1

omit [DecidableLE R] in
theorem mixEq (k p q : R) : 3*mix k p q = (1-k)+k*(p+q) := by
  have hn : (3:R) ≠ 0 := by grind
  have inv := Field.mul_inv_cancel hn
  rw [mix, Field.div_eq_mul_inv]
  grobner

omit [DecidableLE R] in
theorem mixNonnegative (k p q : R) (hk : prob k) (hp : prob p) (hq : prob q) :
    0 ≤ mix k p q := by
  have pos : (0:R) < 3 := by grind
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left pos).mp
  rw [Semiring.mul_zero, mixEq]
  have s := mul_nonneg hk.1 (show 0 ≤ p+q by have := hp.1; have := hq.1; grind)
  have u := hk.2
  grind

omit [DecidableLE R] in
/-- p, q, r are the wins of 1 over 2, 1 over 3 and 2 over 3.
Using complements handles ties as long as each comparison is paid once. -/
theorem simplex (k p q r : R) (hk : prob k) (hp : prob p) (hq : prob q) (hr : prob r) :
    0 ≤ mix k p q ∧ 0 ≤ mix k (1-p) r ∧ 0 ≤ mix k (1-q) (1-r) ∧
    mix k p q + mix k (1-p) r + mix k (1-q) (1-r) = 1 := by
  have opp : ∀ a : R, prob a → prob (1-a) := by unfold prob; grind
  refine ⟨mixNonnegative _ _ _ hk hp hq, mixNonnegative _ _ _ hk (opp p hp) hr,
    mixNonnegative _ _ _ hk (opp q hq) (opp r hr), ?_⟩
  have h := mixEq k p q
  have i := mixEq k (1-p) r
  have j := mixEq k (1-q) (1-r)
  grind

/-- For one label, a is its input dot and b,c are the others.
The comparison axes are normalized trine differences of length 2γ. -/
def Comparisons (m : Average Ω R) (r p q : Ω → R) (γ a b c : R) : Prop :=
  ∃ d e, Slice m r p d ∧ Slice m r q e ∧ 2*γ*d = a-b ∧ 2*γ*e = a-c

def Hit (m : Average Ω R) (r p : Ω → R) (v a : R) : Prop :=
  m.ok (paid r p) ∧ 3*m.E (paid r p) = 1+v*a

theorem rankingHit (m : Average Ω R) (r p q : Ω → R) (γ k a b c : R)
    (pg : 0 < γ) (root : 4*γ^2 = 3) (dots : a+b+c = 0)
    (h : Comparisons m r p q γ a b c) :
    Hit m r (fun w => mix k (p w) (q w)) (k*γ) a := by
  obtain ⟨d,e,hd,he,id,ie⟩ := h
  have u := hemisphere m r p d hd
  have v := hemisphere m r q e he
  have i := m.scale (1-k) hd.br
  have j := m.plus u.1 v.1
  have s := m.scale k j.1
  have t := m.plus i.1 s.1
  have w := m.scale ((3:R)⁻¹) t.1
  have fn :
      (fun l => (3:R)⁻¹ * ((1-k)*base r l + k*(paid r p l + paid r q l))) =
      paid r (fun l => mix k (p l) (q l)) := by
    funext l
    simp only [base, paid, mix, Field.div_eq_mul_inv]
    grobner
  rw [fn] at w
  refine ⟨w.1, ?_⟩
  rw [w.2, t.2, i.2, s.2, j.2, hd.norm, ← Semiring.mul_assoc,
    Field.mul_inv_cancel (show (3:R) ≠ 0 by grind), Semiring.one_mul]
  have uu := u.2
  have vv := v.2
  have eq : 2*γ*(d+e-2*γ*a) = 0 := by grobner
  have hn : 2*γ ≠ 0 := (Std.ne_of_lt (mul_pos (show (0:R) < 2 by grind) pg)).symm
  have sum := (Field.of_mul_eq_zero eq).resolve_left hn
  grobner

/-- For each visibility through γ there is one simplex response,
simultaneous on all rows for which the supplied comparison data hold. -/
theorem attainable (m : Average Ω R) (p q s : Ω → R) (γ v : R)
    (pg : 0 < γ) (root : 4*γ^2 = 3) (pv : 0 ≤ v) (vg : v ≤ γ)
    (ok : ∀ w, prob (p w) ∧ prob (q w) ∧ prob (s w)) :
    ∃ i j k : Ω → R, (∀ w, 0 ≤ i w ∧ 0 ≤ j w ∧ 0 ≤ k w ∧ i w+j w+k w = 1) ∧
    ∀ (r : Ω → R) (a b c : R), a+b+c = 0 →
      Comparisons m r p q γ a b c →
      Comparisons m r (fun w => 1-p w) s γ b a c →
      Comparisons m r (fun w => 1-q w) (fun w => 1-s w) γ c a b →
      Hit m r i v a ∧ Hit m r j v b ∧ Hit m r k v c := by
  let t := v/γ
  have hn : γ ≠ 0 := by grind
  have inv := Field.inv_mul_cancel hn
  have tv : t*γ = v := by
    rw [show t = v/γ from rfl, Field.div_eq_mul_inv, Semiring.mul_assoc, inv, Semiring.mul_one]
  have pt : prob t := by
    constructor
    · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right pg).mp
      rw [Semiring.zero_mul, tv]
      exact pv
    · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right pg).mp
      rw [Semiring.one_mul, tv]
      exact vg
  refine ⟨fun w => mix t (p w) (q w), fun w => mix t (1-p w) (s w),
    fun w => mix t (1-q w) (1-s w), ?_, ?_⟩
  · intro w
    exact simplex _ _ _ _ pt (ok w).1 (ok w).2.1 (ok w).2.2
  · intro r a b c dots h i j
    rw [← tv]
    exact ⟨rankingHit _ _ _ _ _ t _ _ _ pg root dots h,
      rankingHit _ _ _ _ _ t b a c pg root (by grobner) i,
      rankingHit _ _ _ _ _ t c a b pg root (by grobner) j⟩

end Ranking

#check support
#print axioms support
#check maximizer
#print axioms maximizer
#check hemisphere
#print axioms hemisphere
#check integrated
#print axioms integrated
#check threshold
#print axioms threshold
#check obstruction
#print axioms obstruction
#check mixEq
#print axioms mixEq
#check mixNonnegative
#print axioms mixNonnegative
#check simplex
#print axioms simplex
#check rankingHit
#print axioms rankingHit
#check attainable
#print axioms attainable

end MarginalTrine
