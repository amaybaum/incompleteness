/-! THE SUM RULE FROM TWO CONTACTS WITH A TRAVELLING HELPER.  Core Lean.
`V`: preparations of all bodies and helpers, runs counted but not normalised. Two preparations are identified if no later plan tells them apart, so an equation between preparations means "the same in all later counts".
`N v`: number (chance) of runs in v. `false` is "+", `true` is "−". Nothing says that V is a simplex, a cone of matrices, finite, or what the bodies contain. -/
set_option linter.unusedSectionVars false
namespace Helper
open Lean.Grind
variable {V R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]

/-- **Alone is enough.** If an act leaves the counts of a question alone as they were, for every preparation, and acts on other bodies (D) show no order, it leaves them beside those bodies, sorted in any way. -/
theorem alone_to_beside (N : V → R) (act e D : V → V) (alone : ∀ v, N (e (act v)) = N (e v))
    (c1 : ∀ v, D (act v) = act (D v)) (c2 : ∀ v, D (e v) = e (D v)) (v : V) : N (D (e (act v))) = N (D (e v)) := by rw [c2, c1, alone, c2]

/-- The equipment for comparing one letter on two bodies. -/
structure Kit (N : V → R) where
  /-- single question to body 1, to body 2, runs sorted by the answer -/
  S1 : Bool → V → V
  S2 : Bool → V → V
  /-- reading the helper -/
  H : Bool → V → V
  /-- contact of the helper with body 1, with body 2 -/
  K1 : V → V
  K2 : V → V
  /-- every run gives one of the two answers -/
  pos : ∀ v, 0 ≤ N v
  tot : ∀ v, N (H true v) + N (H false v) = N v
  tot1 : ∀ v, N (S1 true v) + N (S1 false v) = N v
  tot2 : ∀ v, N (S2 true v) + N (S2 false v) = N v
  /-- acts on separate things show no order -/
  s1s2 : ∀ a b v, S1 a (S2 b v) = S2 b (S1 a v)
  s1h : ∀ a c v, S1 a (H c v) = H c (S1 a v)
  s2h : ∀ b c v, S2 b (H c v) = H c (S2 b v)
  s1k2 : ∀ a v, S1 a (K2 v) = K2 (S1 a v)
  s2k1 : ∀ b v, S2 b (K1 v) = K1 (S2 b v)
  /-- **law of one contact**: a helper that is surely c is afterwards c·a, where a is the body's answer, and the body's answers are as frequent as before. One body and one *settled* helper, nothing about links. -/
  law1 : ∀ v c, N (H (!c) v) = 0 → ∀ a c', N (S1 a (H c' (K1 v))) = if c' = (c ^^ a) then N (S1 a v) else 0
  law2 : ∀ v c, N (H (!c) v) = 0 → ∀ b c', N (S2 b (H c' (K2 v))) = if c' = (c ^^ b) then N (S2 b v) else 0

variable {N : V → R} (k : Kit N)
/-- the comparison: helper surely +, one contact with each body, read the helper -/
def Kit.cmp (c : Bool) (v : V) : V := k.H c (k.K2 (k.K1 v))
/-- **Both parts at once.** v is any preparation of the bodies, linked and sorted ones included, with a fresh helper surely "+". The comparison shows c only together with single answers of product c, and disturbs no count of the two single answers. -/
theorem both_parts (v : V) (fresh : N (k.H true v) = 0) (a b c : Bool) :
    N (k.S1 a (k.S2 b (k.cmp c v))) = if c = (a ^^ b) then N (k.S1 a (k.S2 b v)) else 0 := by
  -- runs with answer a of body 1: the helper is surely a after the first contact
  have sure : N (k.H (!a) (k.S1 a (k.K1 v))) = 0 := by
    have h := k.law1 v false (by simpa using fresh) a (!a)
    rw [k.s1h] at h; rw [h]; cases a <;> simp
  have e1 : k.S1 a (k.S2 b (k.cmp c v)) = k.S2 b (k.H c (k.K2 (k.S1 a (k.K1 v)))) := by
    unfold Kit.cmp; rw [k.s1s2, k.s1h, k.s1k2]
  rw [e1, k.law2 _ a sure]
  -- sorted by b, the helper is still surely +
  have fb : N (k.H true (k.S2 b v)) = 0 := by
    have t := k.tot2 (k.H true v); rw [fresh, k.s2h, k.s2h] at t
    have p := k.pos (k.H true (k.S2 true v)); have q := k.pos (k.H true (k.S2 false v))
    cases b <;> grind
  have l := k.law1 (k.S2 b v) false (by simpa using fb) a
  have l1 := l true; have l2 := l false
  have t := k.tot (k.S1 a (k.K1 (k.S2 b v))); rw [← k.s1h, ← k.s1h, l1, l2] at t
  have e2 : N (k.S2 b (k.S1 a (k.K1 v))) = N (k.S1 a (k.S2 b v)) := by
    rw [← k.s1s2, k.s2k1, ← t]; cases a <;> simp <;> grind
  rw [e2]
/-- the certain part: what the comparison showed is borne out, in every run -/
theorem borne_out (v : V) (fresh : N (k.H true v) = 0) (a b c : Bool) (h : c ≠ (a ^^ b)) : N (k.S1 a (k.S2 b (k.cmp c v))) = 0 := by
  rw [both_parts k v fresh, ite_eq_right h]
/-- the gentle part: counts of both single answers, answer of the comparison not used -/
theorem gentle_part (v : V) (fresh : N (k.H true v) = 0) (a b : Bool) :
    N (k.S1 a (k.S2 b (k.cmp true v))) + N (k.S1 a (k.S2 b (k.cmp false v))) = N (k.S1 a (k.S2 b v)) := by
  rw [both_parts k v fresh, both_parts k v fresh]; cases a <;> cases b <;> simp <;> grind
/-- **The sum rule**, for every preparation: the comparison shows c as often as the two single answers have product c. -/
theorem sum_rule (v : V) (fresh : N (k.H true v) = 0) (c : Bool) :
    N (k.cmp c v) = N (k.S1 true (k.S2 (true ^^ c) v)) + N (k.S1 false (k.S2 (false ^^ c) v)) := by
  rw [← k.tot1 (k.cmp c v), ← k.tot2 (k.S1 true _), ← k.tot2 (k.S1 false _)]
  simp only [← k.s1s2, both_parts k v fresh]; cases c <;> simp <;> grind

/-- The other face of the same contact: a second letter, for the bodies and for the helper. -/
structure TwoFaced (N : V → R) extends Kit N where
  /-- the product of the two answers to the other letter: runs in which it is p -/
  P : Bool → V → V
  /-- reading the helper in the other letter -/
  HX : Bool → V → V
  /-- a half turn of body 1, of body 2 -/
  T1 : V → V
  T2 : V → V
  totX : ∀ v, N (HX true v) + N (HX false v) = N v
  pH : ∀ p c v, P p (H c v) = H c (P p v)
  pHX : ∀ p e v, P p (HX e v) = HX e (P p v)
  /-- the contacts leave the helper's other letter alone … -/
  x1 : ∀ e v, HX e (K1 v) = K1 (HX e v)
  x2 : ∀ e v, HX e (K2 v) = K2 (HX e v)
  /-- … and a helper settled in it does nothing ("+") or gives the body a half turn ("−") -/
  n1 : ∀ v, K1 (HX false v) = HX false v
  n2 : ∀ v, K2 (HX false v) = HX false v
  t1 : ∀ v, K1 (HX true v) = T1 (HX true v)
  t2 : ∀ v, K2 (HX true v) = T2 (HX true v)
  /-- turning a body and reading the helper show no order -/
  th : ∀ e v, T1 (HX e v) = HX e (T1 v)
  /-- a half turn of both bodies reverses both answers and so keeps the product -/
  both : ∀ p v, N (P p (T2 (T1 v))) = N (P p v)
/-- **Gentle to the fitting comparison.** Comparing one letter changes no count of the product of the other letter: the kicks are the same half turn on both bodies. Holds for every preparation, whatever the helper. -/
theorem gentle_to_fitting (k : TwoFaced N) (p : Bool) (v : V) :
    N (k.P p (k.cmp true v)) + N (k.P p (k.cmp false v)) = N (k.P p v) := by
  unfold Kit.cmp
  have a : k.K2 (k.K1 (k.HX false v)) = k.HX false v := by rw [k.n1, k.n2]
  have b : k.K2 (k.K1 (k.HX true v)) = k.T2 (k.T1 (k.HX true v)) := by rw [k.t1, k.th, k.t2]
  rw [k.pH, k.pH, k.tot, ← k.totX, ← k.pHX, ← k.pHX, k.x2, k.x1, k.x2, k.x1, a, b, k.both, k.pHX, k.pHX, k.totX]
end Helper
#print axioms Helper.alone_to_beside
#print axioms Helper.both_parts
#print axioms Helper.sum_rule
#print axioms Helper.gentle_to_fitting
