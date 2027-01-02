import Copies
/-! Opponent's additions for line Q. -/
namespace QX
open HD Q
variable {V : World Two om2} {Λ C : Type}
/-- **Reversible whole with fresh supply, no blanks.**  Carriers and whatever else stays: Λ, finite.  Every question meets one fresh cell
(contents C, finite) and acts on cell and carriers together by a one-to-one map π q; the used cell leaves for ever.  If every cell content
can meet every hidden state that occurs, capacity 4 and a half-step cannot both hold.  (Used cells are never looked at again.) -/
theorem no_reversible_without_blanks [Nonempty V.P] [Finite Λ] [Finite C] [Nonempty C] (D : Hid V Λ C) (cap : Cap V 4) {act sX sZ}
    (h : Exchange V Prod.mk act sX sZ) (half : (sX ^^ sZ) = true) (occ : ∃ s l, D.sup s l)
    (π : Two → Λ × C → Λ × C) (one : ∀ q, Function.Injective (π q)) (law : ∀ q c l, D.step q c l = (π q (l, c)).1) : False := by
  obtain ⟨s, l, hsl⟩ := occ
  refine no_return D cap h half (fun l => ∃ s, D.sup s l) ⟨l, s, hsl⟩ (fun _ h => h) (fun q _ l hl => ?_)
  let M := {l // ∃ s, D.sup s l}
  let g : M × C → M × C := fun m => (⟨(π q (m.1.1, m.2)).1, by
    obtain ⟨s, hs⟩ := m.1.2; rw [← law]; exact ⟨_, (D.ok s _ hs q m.2).2⟩⟩, (π q (m.1.1, m.2)).2)
  have gi : Function.Injective g := by
    rintro ⟨⟨a, ha⟩, c⟩ ⟨⟨b, hb⟩, d⟩ e
    have e1 := congrArg (fun z => z.1.1) e; have e2 := congrArg Prod.snd e
    have := one q (Prod.ext e1 e2)
    simp only [Prod.mk.injEq] at this; obtain ⟨rfl, rfl⟩ := this; rfl
  obtain ⟨c⟩ := ‹Nonempty C›
  obtain ⟨⟨m, d⟩, hm⟩ := Finite.surjective_of_injective gi (⟨l, hl⟩, c)
  exact ⟨m.1, d, m.2, by rw [law]; exact congrArg (fun z => z.1.1) hm⟩
/-- **A pair with four certain comparisons.**  By its own two lines through YY the four values add up to k + k' (1 with a half-step);
beside a copy they add up to the sum of the six constants of `two_boxes` (0).  So with a half-step NO such pair exists beside a copy;
it is not "an ordinary pair". -/
theorem none_beside_copy {Qu : Type} {om : Qu → Qu → Bool} {W : World Qu om} {xx zx xz zz xx' zx' yy P1 P2 P3 P4 r : Qu} {k k' k1 k2 k3 k4 k5 k6}
    (l4 : Fixed W xx zz yy k) (l5 : Fixed W zx xz yy k') (c1 : om yy xx = false ∧ om yy zz = false ∧ om yy zx = false ∧ om yy xz = false)
    (f1 : Fixed W xx xx' P1 k1) (f2 : Fixed W zx zx' P2 k2) (g : Fixed W P1 P2 r k5)
    (f3 : Fixed W xz xx' P3 k3) (f4 : Fixed W zz zx' P4 k4) (g' : Fixed W P3 P4 r k6)
    (o : om P1 xx = false ∧ om P1 xx' = false ∧ om P2 zx = false ∧ om P2 zx' = false ∧ om r P1 = false ∧ om r P2 = false ∧
         om P3 xz = false ∧ om P3 xx' = false ∧ om P4 zz = false ∧ om P4 zx' = false ∧ om r P3 = false ∧ om r P4 = false)
    (odd : (k ^^ k' ^^ k1 ^^ k2 ^^ k3 ^^ k4 ^^ k5 ^^ k6) = true)
    {s a b c d e f} (h1 : Sure W s xx a) (h2 : Sure W s zx b) (h3 : Sure W s xz c) (h4 : Sure W s zz d) (h5 : Sure W s xx' e) (h6 : Sure W s zx' f) : False := by
  have A := two_boxes f1 f2 g f3 f4 g' o h1 h2 h3 h4 h5 h6
  have B := (third_sure l4 c1.1 c1.2.1 h1 h4).uniq (third_sure l5 c1.2.2.1 c1.2.2.2 h2 h3)
  clear h1 h2 h3 h4 h5 h6 l4 l5 f1 f2 f3 f4 g g' o c1
  revert A B odd; revert a b c d k k' k1 k2 k3 k4 k5 k6; decide

/-! ### Frequencies: two independent copies give 2√2 -/
/-- joint chances of two yes/no answers -/
structure Joint where
  (pp pm mp mm : ℝ)
  h1 : 0 ≤ pp
  h2 : 0 ≤ pm
  h3 : 0 ≤ mp
  h4 : 0 ≤ mm
  one : pp + pm + mp + mm = 1
namespace Joint
/-- mean of the first answer, of the second, and of their product (answers counted ±1) -/
def fst (w : Joint) : ℝ := w.pp + w.pm - w.mp - w.mm
def snd (w : Joint) : ℝ := w.pp - w.pm + w.mp - w.mm
def prod (w : Joint) : ℝ := w.pp - w.pm - w.mp + w.mm
theorem low (w : Joint) : w.fst + w.snd - 1 ≤ w.prod := by
  have := w.h1; have := w.h2; have := w.h3; have := w.h4; have := w.one; unfold fst snd prod; linarith
theorem high (w : Joint) : w.prod ≤ 1 - (w.fst - w.snd) := by
  have := w.h1; have := w.h2; have := w.h3; have := w.h4; have := w.one; unfold fst snd prod; linarith
end Joint
/-- **2√2 from two copies.**  c a b = mean of (near answer a)·(far answer b) in one pair.  Two independent copies.  The far side asks b on copy 1 and
b' on copy 2.  Then the near joint question "answer a on both copies agree?" has, counted against the far answers, mean c a b · c a b' (this uses
that the joint answer is the sum of the single ones, and independence).  The near side asks it for a = X and a = Z together (they are compatible;
`w b b'` = the joint chances).  In the product of the two the far answers cancel, so its mean is a near statistic, which the far choice must not
change (`still`: no message).  Then S² ≤ 8. -/
theorem copies_bound (c : Bool → Bool → ℝ) (w : Bool → Bool → Joint)
    (ind1 : ∀ b b', (w b b').fst = c false b * c false b') (ind2 : ∀ b b', (w b b').snd = c true b * c true b')
    (still : ∀ b b₁ b', (w b b').prod = (w b₁ b').prod) :
    (c false false + c false true + c true false - c true true) ^ 2 ≤ 8 := by
  have a1 := (w false false).low; have a2 := (w true false).high
  have b1 := (w true true).low; have b2 := (w false true).high
  rw [ind1, ind2] at a1 a2 b1 b2
  have e1 := still false true false; have e2 := still false true true
  nlinarith [sq_nonneg (c false false + c false true - (c true false - c true true))]
/-- the bound is reached by numbers that obey every hypothesis, so these hypotheses give nothing better -/
theorem reached : ∃ (c : Bool → Bool → ℝ) (w : Bool → Bool → Joint), (∀ b b', (w b b').fst = c false b * c false b') ∧
    (∀ b b', (w b b').snd = c true b * c true b') ∧ (∀ b b₁ b', (w b b').prod = (w b₁ b').prod) ∧
    (c false false + c false true + c true false - c true true) ^ 2 = 8 := by
  have q : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
  refine ⟨fun a b => if a && b then -(Real.sqrt 2 / 2) else Real.sqrt 2 / 2,
    fun b b' => if b = b' then ⟨1/2, 1/4, 1/4, 0, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩ else
      ⟨1/4, 1/2, 0, 1/4, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩, ?_, ?_, ?_, ?_⟩
  · intro b b'; cases b <;> cases b' <;> simp [Joint.fst] <;> nlinarith
  · intro b b'; cases b <;> cases b' <;> simp [Joint.snd] <;> nlinarith
  · intro b b₁ b'; cases b <;> cases b₁ <;> cases b' <;> simp [Joint.prod] <;> norm_num
  · simp; nlinarith
#print axioms no_reversible_without_blanks
#print axioms none_beside_copy
#print axioms copies_bound
#print axioms reached
end QX
