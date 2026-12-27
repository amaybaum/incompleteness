/- D, second stage. Core Lean, no Mathlib. -/
namespace D2
theorem sqn (x : Rat) : 0 ≤ x * x := by
  rcases Rat.le_total (a := 0) (b := x) with h | h
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -x := by grind
    have := Rat.mul_nonneg h' h'
    grind

/-! ## (a) D3.  Pair states P, pair readings F, directions C of cell 3 with ip x (neg c) = -ip x c. -/
structure World (P F C S : Type) where
  prob  : F → P → Rat                    -- reading on a pair state
  ip    : C → C → Rat
  neg   : C → C
  ip_neg : ∀ x c, ip x (neg c) = - ip x c
  prod  : P → C → S                      -- r × c
  mix   : S → S → S                      -- even mixture
  joint : F → C → S → Rat                -- pair reading together with sharp reading x on cell 3
  joint_prod : ∀ f x r c, joint f x (prod r c) = prob f r * ((1 + ip x c)/2)
  joint_mix  : ∀ f x s t, joint f x (mix s t) = (joint f x s + joint f x t)/2

variable {P F C S : Type} (w : World P F C S)
def special (r r' : P) (c : C) : S := w.mix (w.prod r c) (w.prod r' (w.neg c))

theorem value (r r' : P) (f : F) (x c : C) :
    w.joint f x (special w r r' c) = (w.prob f r + w.prob f r' + (w.prob f r - w.prob f r') * w.ip x c)/4 := by
  unfold special; rw [w.joint_mix, w.joint_prod, w.joint_prod, w.ip_neg]; grind

/-- A turn of cell 3 (c to c') is noticed by no reading on which r and r' agree. -/
theorem unnoticed (r r' : P) (f : F) (h : w.prob f r = w.prob f r') (x c c' : C) :
    w.joint f x (special w r r' c) = w.joint f x (special w r r' c') := by
  rw [value, value, h]; grind
/-- A pair reading f (e.g. a local one after a law) that separates r and r' does notice it. -/
theorem noticed (r r' : P) (f : F) (h : w.prob f r ≠ w.prob f r') (x c c' : C) (hc : w.ip x c ≠ w.ip x c') :
    w.joint f x (special w r r' c) ≠ w.joint f x (special w r r' c') := by
  rw [value, value]; intro e
  have k : (w.prob f r - w.prob f r') * (w.ip x c - w.ip x c') = 0 := by grind
  rcases Rat.mul_eq_zero.mp k with k | k <;> grind
/-- C* for three cells, in the form "unnoticed turns change nothing", makes the local readings Loc complete. -/
theorem cstar3 (Loc : F → Prop) (x c c' : C) (hc : w.ip x c ≠ w.ip x c')
    (N : ∀ r r', (∀ f, Loc f → ∀ y, w.joint f y (special w r r' c) = w.joint f y (special w r r' c')) →
        ∀ f, w.joint f x (special w r r' c) = w.joint f x (special w r r' c')) :
    ∀ r r', (∀ f, Loc f → w.prob f r = w.prob f r') → ∀ f, w.prob f r = w.prob f r' := by
  intro r r' h f
  rcases Classical.em (w.prob f r = w.prob f r') with e | e
  · exact e
  · exact absurd (N r r' (fun g hg y => unnoticed w r r' g (h g hg) y c c') f) (noticed w r r' f e x c c' hc)

/-! ## (b) D1.  Vectors = lists of coordinates; results = finite lists of any length. -/
def sum {α : Type} (l : List α) (f : α → Rat) : Rat := l.foldr (fun a s => f a + s) 0
theorem sum_nonneg {α} (l : List α) (f : α → Rat) (h : ∀ a ∈ l, 0 ≤ f a) : 0 ≤ sum l f := by
  induction l with
  | nil => simp [sum]
  | cons a t ih =>
    have h1 := h a (by simp); have h2 := ih (fun b hb => h b (by simp [hb]))
    simp only [sum, List.foldr] at *; grind
theorem sum_mono {α} (l : List α) (f g : α → Rat) (h : ∀ a ∈ l, f a ≤ g a) : sum l f ≤ sum l g := by
  induction l with
  | nil => simp [sum]
  | cons a t ih =>
    have h1 := h a (by simp); have h2 := ih (fun b hb => h b (by simp [hb]))
    simp only [sum, List.foldr] at *; grind
theorem sum_add {α} (l : List α) (f g : α → Rat) : sum l (fun a => f a + g a) = sum l f + sum l g := by
  induction l with
  | nil => simp only [sum, List.foldr]; grind
  | cons a t ih => simp only [sum, List.foldr] at *; grind
theorem sum_smul {α} (l : List α) (k : Rat) (f : α → Rat) : sum l (fun a => k * f a) = k * sum l f := by
  induction l with
  | nil => simp [sum]
  | cons a t ih => simp only [sum, List.foldr] at *; grind
theorem sum_congr {α} (l : List α) (f g : α → Rat) (h : ∀ a, f a = g a) : sum l f = sum l g := by
  have : f = g := funext h
  rw [this]

/-- Bessel: n coordinates, index list I; r in the ball, u, v orthonormal. -/
theorem bessel {ι} (I : List ι) (r u v : ι → Rat)
    (hr : sum I (fun i => r i * r i) ≤ 1) (hu : sum I (fun i => u i * u i) = 1)
    (hv : sum I (fun i => v i * v i) = 1) (huv : sum I (fun i => u i * v i) = 0) :
    sum I (fun i => u i * r i) * sum I (fun i => u i * r i)
      + sum I (fun i => v i * r i) * sum I (fun i => v i * r i) ≤ 1 := by
  generalize hX : sum I (fun i => u i * r i) = X
  generalize hY : sum I (fun i => v i * r i) = Y
  have h0 := sum_nonneg I (fun i => (r i - X * u i - Y * v i) * (r i - X * u i - Y * v i)) (fun _ _ => sqn _)
  have e : sum I (fun i => (r i - X * u i - Y * v i) * (r i - X * u i - Y * v i))
      = sum I (fun i => r i * r i) + ((-2*X) * sum I (fun i => u i * r i) + ((-2*Y) * sum I (fun i => v i * r i)
        + (X*X * sum I (fun i => u i * u i) + (Y*Y * sum I (fun i => v i * v i) + 2*X*Y * sum I (fun i => u i * v i))))) := by
    rw [← sum_smul, ← sum_smul, ← sum_smul, ← sum_smul, ← sum_smul, ← sum_add, ← sum_add, ← sum_add, ← sum_add, ← sum_add]
    exact sum_congr _ _ _ (fun i => by grind)
  rw [e, hu, hv, huv, hX, hY] at h0
  grind

/-- Averaging over any finite number of results; b a = ±1 is the partner's result. -/
theorem average {α} (l : List α) (p b X : α → Rat) (hp : ∀ a ∈ l, 0 ≤ p a) (h1 : sum l p = 1)
    (hb : ∀ a, b a * b a = 1) :
    sum l (fun a => p a * (b a * X a)) * sum l (fun a => p a * (b a * X a)) ≤ sum l (fun a => p a * (X a * X a)) := by
  generalize hm : sum l (fun a => p a * (b a * X a)) = m
  have h0 := sum_nonneg l (fun a => p a * ((b a * X a - m) * (b a * X a - m)))
    (fun a ha => Rat.mul_nonneg (hp a ha) (sqn _))
  have e : sum l (fun a => p a * ((b a * X a - m) * (b a * X a - m)))
      = sum l (fun a => p a * (X a * X a)) + ((-2*m) * sum l (fun a => p a * (b a * X a)) + m*m * sum l p) := by
    rw [← sum_smul, ← sum_smul, ← sum_add, ← sum_add]
    exact sum_congr _ _ _ (fun a => by have := hb a; grind)
  rw [e, hm, h1] at h0
  grind

/-- Step (1): results a with weights p, signs β, ε, A's conditional state r a in the ball. -/
theorem step1 {α ι} (l : List α) (I : List ι) (p β ε : α → Rat) (r : α → ι → Rat) (u v : ι → Rat)
    (hp : ∀ a ∈ l, 0 ≤ p a) (h1 : sum l p = 1) (hβ : ∀ a, β a * β a = 1) (hε : ∀ a, ε a * ε a = 1)
    (hr : ∀ a ∈ l, sum I (fun i => r a i * r a i) ≤ 1) (hu : sum I (fun i => u i * u i) = 1)
    (hv : sum I (fun i => v i * v i) = 1) (huv : sum I (fun i => u i * v i) = 0) :
    let q := sum l (fun a => p a * (β a * sum I (fun i => u i * r a i)))
    let t := sum l (fun a => p a * (ε a * sum I (fun i => v i * r a i)))
    q*q + t*t ≤ 1 := by
  intro q t
  have hq := average l p β (fun a => sum I (fun i => u i * r a i)) hp h1 hβ
  have ht := average l p ε (fun a => sum I (fun i => v i * r a i)) hp h1 hε
  have hs := sum_mono l (fun a => p a * (sum I (fun i => u i * r a i) * sum I (fun i => u i * r a i))
      + p a * (sum I (fun i => v i * r a i) * sum I (fun i => v i * r a i))) p (fun a ha => by
    have := Rat.mul_nonneg (hp a ha) (show 0 ≤ 1 - (sum I (fun i => u i * r a i) * sum I (fun i => u i * r a i)
      + sum I (fun i => v i * r a i) * sum I (fun i => v i * r a i)) by
        have := bessel I (r a) u v (hr a ha) hu hv huv; grind)
    grind)
  rw [sum_add, h1] at hs
  show q*q + t*t ≤ 1
  grind

/-- End: rows x1,x2 of T in a principal basis of A's plane, y1,y2 of T'; A's own basis turned by (c,s),(c',s');
    unit partner directions enter only through the Cauchy bounds hB, hE on S, S'. -/
theorem finish (Q1 Q2 T1 T2 S S' : Rat) (h1 : Q1 + T2 ≤ 1) (h2 : Q2 + T1 ≤ 1)
    (hB : S*S ≤ 4*(Q1 + Q2)) (hE : S'*S' ≤ 4*(T1 + T2)) : S*S + S'*S' ≤ 8 := by grind
end D2
#print axioms D2.cstar3
#print axioms D2.step1
#print axioms D2.finish
