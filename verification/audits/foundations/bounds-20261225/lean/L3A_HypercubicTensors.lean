/-
L3A_HypercubicTensors (Lean 4.33.0, core only)

PLAIN STATEMENT. G = signed 4×4 permutation matrices of determinant 1 (192, `card_G`). K any commutative ring in which
2 is not a zero divisor. Tensors with four values per index, no symmetry assumed:
`rank1`, `rank3`: G-invariant tensors vanish.  `rank2`: multiples of δ.
`rank4`: a δδ + b δδ + c δδ + d ε + e Σ_μ e_μ⊗⁴.  `rank4_antisym`: antisymmetric in one index pair ⇒ the e term is absent.
`form2`: a quadratic form in (p_0..p_3) unchanged by G is Z(p_0²+p_1²+p_2²+p_3²).
`formF`: a quadratic form in F_{μν} unchanged by G is Z(E²+B²) + θ E·B.  `gauge_kinetic`: for F = p∧A it is Z(p²A²-(p·A)²).
`scalar_shell`, `gauge_shell`: at p_0 = iE the shells are E² = A/Z + p⃗² and E² = p⃗²: coefficient of p⃗² one, for every Z.

DOES NOT SAY: that an action of the assumed kind exists or is generated (H-weight); anything on loops, renormalisation,
size of remainders, doublers, operators of dimension six or more.
MANUSCRIPT (SM §4, common limiting speed, proof): "Invariant tensors of rank ≤ 4 are products of δ, ε and Σ e_μ⊗⁴; the
last vanishes on antisymmetric index pairs". `InG` = hypercubic rotations; `form2` = the p² term of (i); E_k = F_{0k}.
-/
open Lean.Grind

/-! ### The group G -/

/-- sign of b - a -/
def sgn (a b : Fin 4) : Int := if a < b then 1 else if a = b then 0 else -1
/-- Levi-Civita symbol (0 unless i j k l is a permutation) -/
def eps (i j k l : Fin 4) : Int := sgn i j * sgn i k * sgn i l * sgn j k * sgn j l * sgn k l
/-- a sign: `true` means -1 -/
def sgI (b : Bool) : Int := if b then -1 else 1

/-- signed permutation matrix with entry ±1 (sign `s i`) at row i, column `p i`, zero elsewhere -/
structure SP where
  p : Fin 4 → Fin 4
  s : Fin 4 → Bool

/-- its determinant (0 if p is not a permutation) -/
def SP.det (g : SP) : Int :=
  eps (g.p 0) (g.p 1) (g.p 2) (g.p 3) * (sgI (g.s 0) * sgI (g.s 1) * sgI (g.s 2) * sgI (g.s 3))
/-- G: signed permutation matrices of determinant 1 -/
def SP.InG (g : SP) : Prop := g.det = 1
instance (g : SP) : Decidable g.InG := inferInstanceAs (Decidable (g.det = 1))

def mkp (i j k l : Fin 4) : Fin 4 → Fin 4 := fun x => if x = 0 then i else if x = 1 then j else if x = 2 then k else l
def fl (a b x : Fin 4) : Bool := decide (x = a) || decide (x = b)
/-- reversal of the two axes a, b -/
def flip2 (a b : Fin 4) : SP := ⟨id, fl a b⟩
/-- permutation, with the sign b in row 0 -/
def prm (i j k l : Fin 4) (b : Bool) : SP := ⟨mkp i j k l, fun x => decide (x = 0) && b⟩
def neg1 : SP := ⟨id, fun _ => true⟩

theorem flip2_in : ∀ a b, a ≠ b → (flip2 a b).InG := by decide +kernel
theorem prm_in : ∀ i j k l b, eps i j k l = sgI b → (prm i j k l b).InG := by
  intro i j k l b h; cases b
  · show eps i j k l * (1 * 1 * 1 * 1) = 1
    rw [h]; rfl
  · show eps i j k l * (-1 * 1 * 1 * 1) = 1
    rw [h]; rfl
theorem neg1_in : neg1.InG := by decide +kernel

/-- G has 192 elements: count over the 4^4 choices of p and 2^4 of s -/
theorem card_G : ((List.finRange 4).flatMap fun i => (List.finRange 4).flatMap fun j =>
    (List.finRange 4).flatMap fun k => (List.finRange 4).flatMap fun l =>
    [false, true].flatMap fun a => [false, true].flatMap fun b => [false, true].flatMap fun c =>
    [false, true].filter fun d => eps i j k l * (sgI a * sgI b * sgI c * sgI d) == 1).length = 192 := by
  decide +kernel

variable {K : Type} [CommRing K]

/-- the sign in K -/
def c (g : SP) (i : Fin 4) : K := if g.s i then -1 else 1

/-! ### Invariant tensors.  (g t)_{ij..} = Σ g_{ii'} g_{jj'} .. t_{i'j'..} = s_i s_j .. t_{p i, p j, ..} -/

def Inv1 (t : Fin 4 → K) : Prop := ∀ g : SP, g.InG → ∀ i, c g i * t (g.p i) = t i
def Inv2 (t : Fin 4 → Fin 4 → K) : Prop := ∀ g : SP, g.InG → ∀ i j, c g i * c g j * t (g.p i) (g.p j) = t i j
def Inv3 (t : Fin 4 → Fin 4 → Fin 4 → K) : Prop := ∀ g : SP, g.InG → ∀ i j k,
  c g i * c g j * c g k * t (g.p i) (g.p j) (g.p k) = t i j k
def Inv4 (t : Fin 4 → Fin 4 → Fin 4 → Fin 4 → K) : Prop := ∀ g : SP, g.InG → ∀ i j k l,
  c g i * c g j * c g k * c g l * t (g.p i) (g.p j) (g.p k) (g.p l) = t i j k l

def dl (i j : Fin 4) : K := if i = j then 1 else 0
def epsK (i j k l : Fin 4) : K := if eps i j k l = 1 then 1 else if eps i j k l = -1 then -1 else 0
/-- components of Σ_μ e_μ⊗e_μ⊗e_μ⊗e_μ -/
def e4 (i j k l : Fin 4) : K := if i = j ∧ j = k ∧ k = l then 1 else 0

theorem rank1 (h2 : ∀ x : K, x + x = 0 → x = 0) (t : Fin 4 → K) (h : Inv1 t) (i : Fin 4) : t i = 0 := by
  have := h neg1 neg1_in i
  simp only [c, neg1, id, if_true] at this
  apply h2; grind

theorem rank3 (h2 : ∀ x : K, x + x = 0 → x = 0) (t : Fin 4 → Fin 4 → Fin 4 → K) (h : Inv3 t) (i j k : Fin 4) :
    t i j k = 0 := by
  have := h neg1 neg1_in i j k
  simp only [c, neg1, id, if_true] at this
  apply h2; grind

theorem rank2 (h2 : ∀ x : K, x + x = 0 → x = 0) (t : Fin 4 → Fin 4 → K) (h : Inv2 t) (i j : Fin 4) :
    t i j = t 0 0 * dl i j := by
  have c2 : ∀ i j : Fin 4, i ≠ j → ∃ a b, a ≠ b ∧ fl a b i = true ∧ fl a b j = false := by decide +kernel
  have c1 : ∀ i : Fin 4, ∃ j k l, eps i j k l = sgI false := by decide +kernel
  by_cases e : i = j
  · subst e
    obtain ⟨j, k, l, e⟩ := c1 i
    have := h _ (prm_in i j k l false e) 0 0
    simp [c, prm, mkp] at this
    simp only [dl, if_true]; grind
  · obtain ⟨a, b, hab, h1, h3⟩ := c2 i j e
    have := h _ (flip2_in a b hab) i j
    simp only [c, flip2, h1, h3, id, if_true] at this
    simp only [dl, e, if_false]
    have z : t i j = 0 := by apply h2; simp at this; grind
    rw [z]; grind

theorem cls : ∀ i j k l : Fin 4,
    ((∃ a b, a ≠ b ∧ (fl a b i ^^ fl a b j ^^ fl a b k ^^ fl a b l) = true)
      ∧ ¬(i = j ∧ k = l) ∧ ¬(i = k ∧ j = l) ∧ ¬(i = l ∧ j = k) ∧ eps i j k l = 0)
    ∨ (i = j ∧ k = l ∧ i ≠ k) ∨ (i = k ∧ j = l ∧ i ≠ j) ∨ (i = l ∧ j = k ∧ i ≠ j) ∨ (i = j ∧ j = k ∧ k = l)
    ∨ ((eps i j k l = 1 ∨ eps i j k l = -1) ∧ ¬(i = j ∧ k = l) ∧ ¬(i = k ∧ j = l) ∧ ¬(i = l ∧ j = k)) := by
  decide +kernel

/-- RANK 4: all invariant tensors, no symmetry assumed -/
theorem rank4 (h2 : ∀ x : K, x + x = 0 → x = 0)
    (t : Fin 4 → Fin 4 → Fin 4 → Fin 4 → K) (h : Inv4 t) (i j k l : Fin 4) :
    t i j k l = t 0 0 1 1 * (dl i j * dl k l) + t 0 1 0 1 * (dl i k * dl j l) + t 0 1 1 0 * (dl i l * dl j k)
      + t 0 1 2 3 * epsK i j k l + (t 0 0 0 0 - t 0 0 1 1 - t 0 1 0 1 - t 0 1 1 0) * e4 i j k l := by
  have dd : ∀ a b c d : Fin 4, (dl a b * dl c d : K) = if a = b ∧ c = d then 1 else 0 := by
    intro a b c d; simp only [dl]; split <;> split <;> split <;> grind
  have e0 : ∀ i k, eps i i k k = 0 ∧ eps i k i k = 0 ∧ eps i k k i = 0 := by decide +kernel
  have c1 : ∀ i : Fin 4, ∃ j k l, eps i j k l = sgI false := by decide +kernel
  have cp : ∀ i j : Fin 4, i ≠ j → ∃ k l, eps i j k l = sgI false := by decide +kernel
  have sg : ∀ (b1 b2 b3 b4 : Bool) (x : K), (b1 ^^ b2 ^^ b3 ^^ b4) = true →
      (if b1 then (-1:K) else 1) * (if b2 then (-1:K) else 1) * (if b3 then (-1:K) else 1) * (if b4 then (-1:K) else 1) * x = x
      → x = 0 := by
    intro b1 b2 b3 b4 x hb e; apply h2; revert hb e; cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;> simp <;> grind
  rw [dd, dd, dd]
  rcases cls i j k l with ⟨⟨a, b, hab, ho⟩, n1, n2, n3, e⟩ | ⟨h1, h3, n⟩ | ⟨h1, h3, n⟩ | ⟨h1, h3, n⟩ | ⟨h1, h3, h4⟩ | ⟨e, n1, n2, n3⟩
  · have z := sg _ _ _ _ _ ho (h _ (flip2_in a b hab) i j k l)
    have n4 : ¬ (i = j ∧ j = k ∧ k = l) := fun q => n1 ⟨q.1, q.2.2⟩
    simp only [flip2, id] at z
    have z2 : (epsK i j k l : K) = 0 := by simp [epsK, e]
    rw [z, z2]; simp only [e4, n1, n2, n3, n4, if_false]; grind
  · subst h1; subst h3
    obtain ⟨k', l', e⟩ := cp i k n
    have := h _ (prm_in i k k' l' false e) 0 0 1 1
    simp [c, prm, mkp] at this
    have z2 : (epsK i i k k : K) = 0 := by simp [epsK, (e0 i k).1]
    rw [z2]; simp [e4, n]; grind
  · subst h1; subst h3
    obtain ⟨k', l', e⟩ := cp i j n
    have := h _ (prm_in i j k' l' false e) 0 1 0 1
    simp [c, prm, mkp] at this
    have z2 : (epsK i j i j : K) = 0 := by simp [epsK, (e0 i j).2.1]
    rw [z2]; simp [e4, n]; grind
  · subst h1; subst h3
    obtain ⟨k', l', e⟩ := cp i j n
    have := h _ (prm_in i j k' l' false e) 0 1 1 0
    simp [c, prm, mkp] at this
    have z2 : (epsK i j j i : K) = 0 := by simp [epsK, (e0 i j).2.2]
    rw [z2]; simp [e4, n]; grind
  · subst h1; subst h3; subst h4
    obtain ⟨j', k', l', e⟩ := c1 i
    have := h _ (prm_in i j' k' l' false e) 0 0 0 0
    simp [c, prm, mkp] at this
    have z2 : (epsK i i i i : K) = 0 := by simp [epsK, (e0 i i).1]
    rw [z2]; simp [e4]; grind
  · have n4 : ¬ (i = j ∧ j = k ∧ k = l) := fun q => n1 ⟨q.1, q.2.2⟩
    rcases e with e | e
    · have := h _ (prm_in i j k l false e) 0 1 2 3
      simp [c, prm, mkp] at this
      have z2 : (epsK i j k l : K) = 1 := by simp [epsK, e]
      rw [z2]; simp only [e4, n1, n2, n3, n4, if_false]; grind
    · have := h _ (prm_in i j k l true e) 0 1 2 3
      simp [c, prm, mkp] at this
      have z2 : (epsK i j k l : K) = -1 := by simp [epsK, e]
      rw [z2]; simp only [e4, n1, n2, n3, n4, if_false]; grind

/-- antisymmetric in the first pair (field strength, σ-matrix): the anisotropic tensor is absent -/
theorem rank4_antisym (h2 : ∀ x : K, x + x = 0 → x = 0)
    (t : Fin 4 → Fin 4 → Fin 4 → Fin 4 → K) (h : Inv4 t)
    (ha : ∀ i j k l, t i j k l = - t j i k l) (i j k l : Fin 4) :
    t i j k l = t 0 1 0 1 * (dl i k * dl j l - dl i l * dl j k) + t 0 1 2 3 * epsK i j k l := by
  have r := rank4 h2 t h
  have a1 := ha 0 0 0 0
  have a2 := ha 0 0 1 1
  have a3 := ha 0 1 1 0
  have a4 := r 1 0 1 0
  simp [dl, epsK, e4, eps, sgn] at a4
  have b2 : t 0 0 1 1 = 0 := by apply h2; grind
  have b1 : t 0 0 0 0 = 0 := by apply h2; grind
  have b3 : t 0 1 1 0 = - t 0 1 0 1 := by grind
  rw [r i j k l, b1, b2, b3]; grind

/-! ### Kinetic terms: invariance of the quadratic form itself -/

def s4 (f : Fin 4 → K) : K := f 0 + f 1 + f 2 + f 3
/-- the group acting on a vector -/
def act (g : SP) (p : Fin 4 → K) : Fin 4 → K := fun i => c g i * p (g.p i)
/-- general quadratic form in (p_0,..,p_3) -/
def Q (t : Fin 4 → Fin 4 → K) (p : Fin 4 → K) : K := s4 fun i => s4 fun j => t i j * p i * p j
def v4 (a b c d : K) : Fin 4 → K := fun x => if x = 0 then a else if x = 1 then b else if x = 2 then c else d

theorem forall4 {P : Fin 4 → Prop} (h0 : P 0) (h1 : P 1) (h2 : P 2) (h3 : P 3) : ∀ i, P i
  | 0 => h0 | 1 => h1 | 2 => h2 | 3 => h3

/-- every G-invariant quadratic form is Z(p_0²+p_1²+p_2²+p_3²) -/
theorem form2 (h2 : ∀ x : K, x + x = 0 → x = 0) (t : Fin 4 → Fin 4 → K)
    (h : ∀ g : SP, g.InG → ∀ p, Q t (act g p) = Q t p) (p : Fin 4 → K) :
    Q t p = t 0 0 * (p 0 * p 0 + p 1 * p 1 + p 2 * p 2 + p 3 * p 3) := by
  have f01 : ∀ a b c d, Q t (v4 (-a) (-b) c d) = Q t (v4 a b c d) := by
    intro a b c' d; rw [← h _ (flip2_in 0 1 (by decide)) (v4 a b c' d)]
    congr 1; funext x; revert x; apply forall4 <;> simp [act, c, flip2, fl, v4] <;> grind
  have f02 : ∀ a b c d, Q t (v4 (-a) b (-c) d) = Q t (v4 a b c d) := by
    intro a b c' d; rw [← h _ (flip2_in 0 2 (by decide)) (v4 a b c' d)]
    congr 1; funext x; revert x; apply forall4 <;> simp [act, c, flip2, fl, v4] <;> grind
  have s1 : ∀ a b c d, Q t (v4 b a d c) = Q t (v4 a b c d) := by
    intro a b c' d; rw [← h _ (prm_in 1 0 3 2 false (by decide)) (v4 a b c' d)]
    congr 1; funext x; revert x; apply forall4 <;> simp [act, c, prm, mkp, v4] <;> grind
  have s2 : ∀ a b c d, Q t (v4 c d a b) = Q t (v4 a b c d) := by
    intro a b c' d; rw [← h _ (prm_in 2 3 0 1 false (by decide)) (v4 a b c' d)]
    congr 1; funext x; revert x; apply forall4 <;> simp [act, c, prm, mkp, v4] <;> grind
  have q : ∀ a b c d, Q t (v4 a b c d) = t 0 0 * a * a + t 1 1 * b * b + t 2 2 * c * c + t 3 3 * d * d
      + (t 0 1 + t 1 0) * a * b + (t 0 2 + t 2 0) * a * c + (t 0 3 + t 3 0) * a * d
      + (t 1 2 + t 2 1) * b * c + (t 1 3 + t 3 1) * b * d + (t 2 3 + t 3 2) * c * d := by
    intro a b c d; simp [Q, s4, v4]; grind
  simp only [q] at f01 f02 s1 s2
  have e02 : t 0 2 + t 2 0 = 0 := by have := f01 1 0 1 0; clear f01 f02 s1 s2 q h; apply h2; clear h2; grind
  have e03 : t 0 3 + t 3 0 = 0 := by have := f01 1 0 0 1; clear f01 f02 s1 s2 q h; apply h2; clear h2; grind
  have e12 : t 1 2 + t 2 1 = 0 := by have := f01 0 1 1 0; clear f01 f02 s1 s2 q h; apply h2; clear h2; grind
  have e13 : t 1 3 + t 3 1 = 0 := by have := f01 0 1 0 1; clear f01 f02 s1 s2 q h; apply h2; clear h2; grind
  have e01 : t 0 1 + t 1 0 = 0 := by have := f02 1 1 0 0; clear f01 f02 s1 s2 q h; apply h2; clear h2; grind
  have e23 : t 2 3 + t 3 2 = 0 := by have := f02 0 0 1 1; clear f01 f02 s1 s2 q h; apply h2; clear h2; grind
  have d1 : t 1 1 = t 0 0 := by have := s1 1 0 0 0; clear f01 f02 s1 s2 q h h2; grind
  have d2 : t 2 2 = t 0 0 := by have := s2 1 0 0 0; clear f01 f02 s1 s2 q h h2; grind
  have d3 : t 3 3 = t 0 0 := by have := s2 0 1 0 0; clear f01 f02 s1 s2 q h h2; grind
  have hp : p = v4 (p 0) (p 1) (p 2) (p 3) := by funext x; revert x; apply forall4 <;> simp [v4]
  rw [hp, q, e02, e03, e12, e13, e01, e23, d1, d2, d3]; clear f01 f02 s1 s2 q h h2; simp [v4]; grind

/-- the group acting on a field strength F_{ij} -/
def act2 (g : SP) (F : Fin 4 → Fin 4 → K) : Fin 4 → Fin 4 → K := fun i j => c g i * c g j * F (g.p i) (g.p j)
def Anti (F : Fin 4 → Fin 4 → K) : Prop := ∀ i j, F i j = - F j i
def s6 (f : Fin 6 → K) : K := f 0 + f 1 + f 2 + f 3 + f 4 + f 5
/-- the six components: E_k = F_{0k}, B = (F_23, F_31, F_12) -/
def comp (F : Fin 4 → Fin 4 → K) : Fin 6 → K
  | 0 => F 0 1 | 1 => F 0 2 | 2 => F 0 3 | 3 => F 2 3 | 4 => F 3 1 | 5 => F 1 2
/-- general quadratic form in the six components -/
def QF (m : Fin 6 → Fin 6 → K) (F : Fin 4 → Fin 4 → K) : K :=
  s6 fun A => s6 fun B => m A B * comp F A * comp F B
/-- the antisymmetric F with given E, B -/
def mkF (a b c x y z : K) : Fin 4 → Fin 4 → K := fun i => match i with
  | 0 => v4 0 a b c
  | 1 => v4 (-a) 0 z (-y)
  | 2 => v4 (-b) (-z) 0 x
  | 3 => v4 (-c) y (-x) 0

/-- every G-invariant quadratic form in F: equal weights for E² and B², and E·B ~ F·F̃ -/
theorem formF (h2 : ∀ x : K, x + x = 0 → x = 0) (m : Fin 6 → Fin 6 → K)
    (h : ∀ g : SP, g.InG → ∀ F, Anti F → QF m (act2 g F) = QF m F) (F : Fin 4 → Fin 4 → K) :
    QF m F = m 0 0 * (F 0 1 * F 0 1 + F 0 2 * F 0 2 + F 0 3 * F 0 3 + F 2 3 * F 2 3 + F 3 1 * F 3 1 + F 1 2 * F 1 2)
      + (m 0 3 + m 3 0) * (F 0 1 * F 2 3 + F 0 2 * F 3 1 + F 0 3 * F 1 2) := by
  have an : ∀ a b c x y z : K, Anti (mkF a b c x y z) := by
    intro a b c x y z i j; revert i j
    apply forall4 <;> apply forall4 <;> simp [mkF, v4] <;> grind
  have q0 : ∀ F, QF m F = QF m (mkF (F 0 1) (F 0 2) (F 0 3) (F 2 3) (F 3 1) (F 1 2)) := by
    intro F; simp [QF, s6, comp, mkF, v4]
  have f1 : ∀ a b c x y z, QF m (mkF a (-b) (-c) x (-y) (-z)) = QF m (mkF a b c x y z) := by
    intro a b c' x y z; rw [← h _ (flip2_in 0 1 (by decide)) _ (an a b c' x y z), q0 (act2 _ _)]
    simp [act2, c, flip2, fl, mkF, v4]
    clear h h2 q0 an; congr 2 <;> grind
  have f2 : ∀ a b c x y z, QF m (mkF (-a) b (-c) (-x) y (-z)) = QF m (mkF a b c x y z) := by
    intro a b c' x y z; rw [← h _ (flip2_in 0 2 (by decide)) _ (an a b c' x y z), q0 (act2 _ _)]
    simp [act2, c, flip2, fl, mkF, v4]
    clear h h2 q0 an; congr 2 <;> grind
  have r1 : ∀ a b c x y z, QF m (mkF b c a y z x) = QF m (mkF a b c x y z) := by
    intro a b c' x y z; rw [← h _ (prm_in 0 2 3 1 false (by decide)) _ (an a b c' x y z), q0 (act2 _ _)]
    simp [act2, c, prm, mkp, mkF, v4]
    clear h h2 q0 an; congr 2 <;> grind
  have r2 : ∀ a b c x y z, QF m (mkF a (-z) y x (-c) b) = QF m (mkF a b c x y z) := by
    intro a b c' x y z; rw [← h _ (prm_in 1 0 2 3 true (by decide)) _ (an a b c' x y z), q0 (act2 _ _)]
    simp [act2, c, prm, mkp, mkF, v4]
    clear h h2 q0 an; congr 2 <;> grind
  have q : ∀ a b c x y z, QF m (mkF a b c x y z) = m 0 0 * a * a
      + m 1 1 * b * b
      + m 2 2 * c * c
      + m 3 3 * x * x
      + m 4 4 * y * y
      + m 5 5 * z * z
      + (m 0 1 + m 1 0) * a * b
      + (m 0 2 + m 2 0) * a * c
      + (m 0 3 + m 3 0) * a * x
      + (m 0 4 + m 4 0) * a * y
      + (m 0 5 + m 5 0) * a * z
      + (m 1 2 + m 2 1) * b * c
      + (m 1 3 + m 3 1) * b * x
      + (m 1 4 + m 4 1) * b * y
      + (m 1 5 + m 5 1) * b * z
      + (m 2 3 + m 3 2) * c * x
      + (m 2 4 + m 4 2) * c * y
      + (m 2 5 + m 5 2) * c * z
      + (m 3 4 + m 4 3) * x * y
      + (m 3 5 + m 5 3) * x * z
      + (m 4 5 + m 5 4) * y * z := by
    intro a b c x y z; simp [QF, s6, comp, mkF, v4]; grind
  have z01 : m 0 1 + m 1 0 = 0 := by have := f1 1 1 0 0 0 0; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h; apply h2; clear h2; grind
  have z02 : m 0 2 + m 2 0 = 0 := by have := f1 1 0 1 0 0 0; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h; apply h2; clear h2; grind
  have z04 : m 0 4 + m 4 0 = 0 := by have := f1 1 0 0 0 1 0; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h; apply h2; clear h2; grind
  have z05 : m 0 5 + m 5 0 = 0 := by have := f1 1 0 0 0 0 1; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h; apply h2; clear h2; grind
  have z13 : m 1 3 + m 3 1 = 0 := by have := f1 0 1 0 1 0 0; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h; apply h2; clear h2; grind
  have z23 : m 2 3 + m 3 2 = 0 := by have := f1 0 0 1 1 0 0; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h; apply h2; clear h2; grind
  have z34 : m 3 4 + m 4 3 = 0 := by have := f1 0 0 0 1 1 0; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h; apply h2; clear h2; grind
  have z35 : m 3 5 + m 5 3 = 0 := by have := f1 0 0 0 1 0 1; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h; apply h2; clear h2; grind
  have z12 : m 1 2 + m 2 1 = 0 := by have := f2 0 1 1 0 0 0; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h; apply h2; clear h2; grind
  have z15 : m 1 5 + m 5 1 = 0 := by have := f2 0 1 0 0 0 1; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h; apply h2; clear h2; grind
  have z24 : m 2 4 + m 4 2 = 0 := by have := f2 0 0 1 0 1 0; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h; apply h2; clear h2; grind
  have z45 : m 4 5 + m 5 4 = 0 := by have := f2 0 0 0 0 1 1; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h; apply h2; clear h2; grind
  have d1 : m 1 1 = m 0 0 := by have := r1 0 1 0 0 0 0; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h h2; grind
  have d2 : m 2 2 = m 0 0 := by have := r1 1 0 0 0 0 0; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h h2; grind
  have d5 : m 5 5 = m 0 0 := by have := r2 0 1 0 0 0 0; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h h2; grind
  have d4 : m 4 4 = m 5 5 := by have := r1 0 0 0 0 0 1; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h h2; grind
  have d3 : m 3 3 = m 5 5 := by have := r1 0 0 0 1 0 0; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h h2; grind
  have c1 : m 1 4 + m 4 1 = m 0 3 + m 3 0 := by have := r1 0 1 0 0 1 0; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h h2; grind
  have c2 : m 2 5 + m 5 2 = m 0 3 + m 3 0 := by have := r1 1 0 0 1 0 0; simp only [q] at this; clear f1 f2 r1 r2 q q0 an h h2; grind
  rw [q0, q, z01, z02, z04, z05, z13, z23, z34, z35, z12, z15, z24, z45, d1, d2, d4, d3, d5, c1, c2]; clear f1 f2 r1 r2 q q0 an h h2; grind

/-- a plane wave F_ij = p_i A_j - p_j A_i: the invariant form is Z(p²A² - (p·A)²); its transverse part has p² = 0 -/
theorem gauge_kinetic (h2 : ∀ x : K, x + x = 0 → x = 0) (m : Fin 6 → Fin 6 → K)
    (h : ∀ g : SP, g.InG → ∀ F, Anti F → QF m (act2 g F) = QF m F) (p A : Fin 4 → K) :
    QF m (fun i j => p i * A j - p j * A i) = m 0 0 * (s4 (fun i => p i * p i) * s4 (fun i => A i * A i)
      - s4 (fun i => p i * A i) * s4 (fun i => p i * A i)) := by
  rw [formF h2 m h]; simp only [s4]; grind

/-- the anisotropic tensor contracted with an antisymmetric pair vanishes -/
theorem e4_antisym (h2 : ∀ x : K, x + x = 0 → x = 0) (F G : Fin 4 → Fin 4 → K) (hF : Anti F) :
    s4 (fun i => F i i * G i i) = 0 := by
  have z : ∀ i, F i i = 0 := by intro i; apply h2; have := hF i i; grind
  simp only [s4, z]; grind

/-- SPEED, scalars. iu = i, p_0 = iE; A = constant term, w = 1/Z. Zero of A + Q(p): E² = M² + p⃗², M² = A/Z,
the coefficient of p⃗² is 1 for every field, whatever A and Z -/
theorem scalar_shell (h2 : ∀ x : K, x + x = 0 → x = 0) (t : Fin 4 → Fin 4 → K)
    (h : ∀ g : SP, g.InG → ∀ p, Q t (act g p) = Q t p) (iu w A E p1 p2 p3 : K)
    (hi : iu * iu = -1) (hw : w * t 0 0 = 1) :
    A + Q t (v4 (iu * E) p1 p2 p3) = 0 ↔ E * E = A * w + (p1 * p1 + p2 * p2 + p3 * p3) := by
  rw [form2 h2 t h]; simp only [v4]; constructor <;> intro e <;> simp at e ⊢ <;> grind

/-- SPEED, gauge fields: on a transverse wave the form is Z p² A²; at p_0 = iE it vanishes, for A² ≠ 0
in the sense of having an inverse, exactly when E² = p⃗² -/
theorem gauge_shell (h2 : ∀ x : K, x + x = 0 → x = 0) (m : Fin 6 → Fin 6 → K)
    (h : ∀ g : SP, g.InG → ∀ F, Anti F → QF m (act2 g F) = QF m F) (A : Fin 4 → K) (iu w u E p1 p2 p3 : K)
    (hi : iu * iu = -1) (hw : w * m 0 0 = 1) (hA : u * s4 (fun i => A i * A i) = 1)
    (tr : s4 (fun i => v4 (iu * E) p1 p2 p3 i * A i) = 0) :
    QF m (fun i j => v4 (iu * E) p1 p2 p3 i * A j - v4 (iu * E) p1 p2 p3 j * A i) = 0
      ↔ E * E = p1 * p1 + p2 * p2 + p3 * p3 := by
  rw [gauge_kinetic h2 m h, tr]
  have e : s4 (fun i => v4 (iu * E) p1 p2 p3 i * v4 (iu * E) p1 p2 p3 i) = p1 * p1 + p2 * p2 + p3 * p3 - E * E := by
    simp [s4, v4]; grind
  rw [e]; generalize s4 (fun i => A i * A i) = N at *
  constructor <;> intro e <;> grind

#print axioms card_G
#print axioms rank1
#print axioms rank2
#print axioms rank3
#print axioms rank4
#print axioms rank4_antisym
#print axioms form2
#print axioms formF
#print axioms gauge_kinetic
#print axioms e4_antisym
#print axioms scalar_shell
#print axioms gauge_shell
