import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Conditional probabilities a,b of positive answers are defined on one record.
   Independent coin extensions are algebraic witnesses for the marginals. -/
namespace CommonDecoding

variable {T R : Type} [Field R]

def total : List T → (T → R) → R
  | [], _ => 0
  | t::ts, f => f t + total ts f

def correct (p q r s a b : R) :=
  p*(a+b) + q*(a+(1-b)) + r*((1-a)+b) + s*((1-a)+(1-b))

def quad (p q r s a b : R) :=
  p*a*b + q*a*(1-b) + r*(1-a)*b + s*(1-a)*(1-b)

theorem coins (p q r s a b : R) :
    correct p q r s a b =
      p+q+r+s + quad p q r s a b - quad s r q p a b := by
  unfold correct quad
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def bounded (m x : R) := 0 ≤ x ∧ x ≤ m
def decoder (a : R) := bounded 1 a

theorem term {m p a b : R} (hp : bounded m p) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    0 ≤ p*a*b ∧ p*a*b ≤ m*a*b :=
  ⟨mul_nonneg (mul_nonneg hp.1 ha) hb,
   mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hp.2 ha) hb⟩

theorem oneCell {m p q r s a b : R} (hp : bounded m p) (hq : bounded m q)
    (hr : bounded m r) (hs : bounded m s) (ha : decoder a) (hb : decoder b) :
    correct p q r s a b ≤ p+q+r+s+m ∧ correct p q r s a b ≤ 4*m := by
  have ca : 0 ≤ 1-a := by have := ha.2; grind
  have cb : 0 ≤ 1-b := by have := hb.2; grind
  have pos := ha.1
  have pos' := hb.1
  constructor
  · have t₁ := (term hp pos pos').2
    have t₂ := (term hq pos cb).2
    have t₃ := (term hr ca pos').2
    have t₄ := (term hs ca cb).2
    have u₁ := (term hs pos pos').1
    have u₂ := (term hr pos cb).1
    have u₃ := (term hq ca pos').1
    have u₄ := (term hp ca cb).1
    rw [coins]
    unfold quad
    grind
  · have h₁ := mul_le_mul_of_nonneg_right hp.2 (show 0 ≤ a+b by grind)
    have h₂ := mul_le_mul_of_nonneg_right hq.2 (show 0 ≤ a+(1-b) by grind)
    have h₃ := mul_le_mul_of_nonneg_right hr.2 (show 0 ≤ (1-a)+b by grind)
    have h₄ := mul_le_mul_of_nonneg_right hs.2 (show 0 ≤ (1-a)+(1-b) by grind)
    unfold correct
    grind

def signs (p q r s a b : T → R) (x : T) :=
  correct (p x) (q x) (r x) (s x) (a x) (b x)

theorem fourRows {xs : List T} {m p q r s a b : T → R}
    (h : ∀ t ∈ xs, bounded (m t) (p t) ∧ bounded (m t) (q t) ∧
      bounded (m t) (r t) ∧ bounded (m t) (s t) ∧ decoder (a t) ∧ decoder (b t)) :
    total xs (signs p q r s a b) ≤ total xs p + total xs q + total xs r + total xs s + total xs m ∧
    total xs (signs p q r s a b) ≤ 4 * total xs m := by
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih =>
    obtain ⟨hp,hq,hr,hs,ha,hb⟩ := h x (by simp)
    obtain ⟨u,v⟩ := oneCell hp hq hr hs ha hb
    obtain ⟨i,j⟩ := ih (fun t ht => h t (by simp [ht]))
    simp only [total]
    unfold signs at *
    grind

/-- Four-cell channel with row entries (m,b,b,c) in coordinates relative
    to the correct signs. The other rows permute the cells by sign flips. -/
def witness (m b c : R) :=
  bounded m b ∧ bounded m c ∧ m+b+b+c = 1

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem peakTable (m b c : R) :
    correct m b b c 1 1 + correct b m c b 1 0 +
      correct b c m b 0 1 + correct c b b m 0 0 = 8*(m+b) := by
  unfold correct
  grind

theorem smallPeak {m : R} (lo : 1 ≤ 4*m) (hi : 3*m ≤ 1) :
    witness m m (1-3*m) ∧ 8*(m+m) = 4*(4*m) ∧ 4*m ≤ 1+m := by
  unfold witness bounded
  grind

theorem largePeak {m b : R} (lo : 1 ≤ 3*m) (hi : m ≤ 1) (hb : 2*b = 1-m) :
    witness m b 0 ∧ 8*(m+b) = 4+4*m ∧ 1+m ≤ 4*m := by
  unfold witness bounded
  grind

def gap (a b : R) := a*(1-b)+(1-a)*b

theorem triangle {a b c : R} (ha : decoder a) (hb : decoder b) (hc : decoder c) :
    gap a c ≤ gap a b + gap b c := by
  have ca : 0 ≤ 1-a := by have := ha.2; grind
  have cb : 0 ≤ 1-b := by have := hb.2; grind
  have cc : 0 ≤ 1-c := by have := hc.2; grind
  have u := mul_nonneg (mul_nonneg ca hb.1) cc
  have v := mul_nonneg (mul_nonneg ha.1 cb) hc.1
  unfold gap
  grind

theorem wrap {a b c d e : R} (ha : decoder a) (hb : decoder b) (hc : decoder c)
    (hd : decoder d) (he : decoder e) :
    1 ≤ gap a b + gap b c + gap c d + gap d e + gap e (1-a) := by
  have u := triangle ha hb hc
  have v := triangle ha hc hd
  have w := triangle ha hd he
  have z : gap a e + gap e (1-a) = 1 := by unfold gap; grind
  grind

def loss (p q a : R) := p*(1-a)+q*a
def retained (p q a b : R) := p+q-loss p q a-loss p q b

theorem edge {m p q a b : R} (hp : bounded m p) (hq : bounded m q)
    (ha : decoder a) (hb : decoder b) :
    retained p q a b ≤ m - m * gap a b := by
  have ca : 0 ≤ 1-a := by have := ha.2; grind
  have cb : 0 ≤ 1-b := by have := hb.2; grind
  have u := mul_nonneg (mul_nonneg (show 0 ≤ m-p+q by have := hp.2; have := hq.1; grind) ha.1) hb.1
  have v := mul_nonneg (mul_nonneg (show 0 ≤ m-q+p by have := hq.2; have := hp.1; grind) ca) cb
  unfold retained loss gap
  grind

def five (p q : Nat → R) (a b c d e : R) :=
  retained (p 0) (q 0) a b + retained (p 1) (q 1) b c + retained (p 2) (q 2) c d +
  retained (p 3) (q 3) d e + retained (p 4) (q 4) e (1-a)

theorem fiveCell {p q : Nat → R} {a b c d e m : R}
    (h : ∀ i, i < 5 → bounded m (p i) ∧ bounded m (q i))
    (ha : decoder a) (hb : decoder b) (hc : decoder c) (hd : decoder d) (he : decoder e) :
    five p q a b c d e ≤ 4*m := by
  obtain ⟨p₀,q₀⟩ := h 0 (by decide)
  obtain ⟨p₁,q₁⟩ := h 1 (by decide)
  obtain ⟨p₂,q₂⟩ := h 2 (by decide)
  obtain ⟨p₃,q₃⟩ := h 3 (by decide)
  obtain ⟨p₄,q₄⟩ := h 4 (by decide)
  have hn := le_trans p₀.1 p₀.2
  have u := mul_le_mul_of_nonneg_left (wrap ha hb hc hd he) hn
  have v₀ := edge p₀ q₀ ha hb
  have v₁ := edge p₁ q₁ hb hc
  have v₂ := edge p₂ q₂ hc hd
  have v₃ := edge p₃ q₃ hd he
  have z : decoder (1-a) := by unfold decoder bounded at *; grind
  have v₄ := edge p₄ q₄ he z
  unfold five
  grind

theorem fiveLinks {xs : List T} {p q : T → Nat → R} {m a b c d e : T → R}
    (h : ∀ t ∈ xs, ∀ i, i < 5 → bounded (m t) (p t i) ∧ bounded (m t) (q t i))
    (k : ∀ t ∈ xs, decoder (a t) ∧ decoder (b t) ∧ decoder (c t) ∧ decoder (d t) ∧ decoder (e t)) :
    total xs (fun t => five (p t) (q t) (a t) (b t) (c t) (d t) (e t)) ≤ 4 * total xs m := by
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih =>
    obtain ⟨ha,hb,hc,hd,he⟩ := k x (by simp)
    have hx := fiveCell (h x (by simp)) ha hb hc hd he
    have ht := ih (fun t ht => h t (by simp [ht])) (fun t ht => k t (by simp [ht]))
    simp only [total]
    grind

/-- With normalized input laws, total five equals ten minus the sum over
    ten poles of matched and adjacent errors. u and w are their averages. -/
theorem tradeoff {xs : List T} {p q : T → Nat → R} {m a b c d e : T → R}
    (h : ∀ t ∈ xs, ∀ i, i < 5 → bounded (m t) (p t i) ∧ bounded (m t) (q t i))
    (k : ∀ t ∈ xs, decoder (a t) ∧ decoder (b t) ∧ decoder (c t) ∧ decoder (d t) ∧ decoder (e t))
    {u w target err K : R} (cover : total xs m ≤ K)
    (measured : 10 - 10*u - 10*w =
       total xs (fun t => five (p t) (q t) (a t) (b t) (c t) (d t) (e t)))
    (near : w ≤ target + err) :
    2 ≤ 10*(target+err+u) + 4*(K-2) := by
  have bound := fiveLinks h k
  grind

#check total
#print axioms total
#check correct
#print axioms correct
#check quad
#print axioms quad
#check coins
#print axioms coins
#check bounded
#print axioms bounded
#check decoder
#print axioms decoder
#check term
#print axioms term
#check oneCell
#print axioms oneCell
#check signs
#print axioms signs
#check fourRows
#print axioms fourRows
#check witness
#print axioms witness
#check peakTable
#print axioms peakTable
#check smallPeak
#print axioms smallPeak
#check largePeak
#print axioms largePeak
#check gap
#print axioms gap
#check triangle
#print axioms triangle
#check wrap
#print axioms wrap
#check loss
#print axioms loss
#check retained
#print axioms retained
#check edge
#print axioms edge
#check five
#print axioms five
#check fiveCell
#print axioms fiveCell
#check fiveLinks
#print axioms fiveLinks
#check tradeoff
#print axioms tradeoff

end CommonDecoding
