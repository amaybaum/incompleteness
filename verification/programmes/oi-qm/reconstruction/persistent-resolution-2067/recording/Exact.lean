import Std

/-! Finite positive-weight mixtures for one scored event. Zero weights
can be dropped. The two calibration implications are assumptions on
this event at certain products, not on general states. -/
namespace Exact

structure Row (c d : Rat) where
  w : Rat
  a : Rat
  b : Rat
  event : Rat
  positive : 0 < w
  left : 0 ≤ a ∧ a ≤ 1
  right : 0 ≤ b ∧ b ≤ 1
  zero : a = 0 → b = 0 → event = c
  one : a = 1 → b = 1 → event = d

variable {c d : Rat}

def err (r : Row c d) := r.a*(1-r.b)+(1-r.a)*r.b

theorem product (r : Row c d) :
    0 ≤ err r ∧ (err r = 0 → (r.a = 0 ∧ r.b = 0) ∨
                               (r.a = 1 ∧ r.b = 1)) := by
  have l := r.left
  have t := r.right
  have x : 0 ≤ r.a*(1-r.b) := Rat.mul_nonneg l.1 (by grind)
  have y : 0 ≤ (1-r.a)*r.b := Rat.mul_nonneg (by grind) t.1
  constructor
  · unfold err; grind
  · intro h
    unfold err at h
    have xz : r.a*(1-r.b) = 0 := by grind
    have yz : (1-r.a)*r.b = 0 := by grind
    rw [Rat.mul_eq_zero] at xz yz
    grind

def total (f : Row c d → Rat) : List (Row c d) → Rat
  | [] => 0
  | r :: rs => r.w*f r + total f rs

theorem nonneg (rs : List (Row c d)) : 0 ≤ total err rs := by
  induction rs with
  | nil => simp only [total]; grind
  | cons r rs ih =>
    have p := r.positive
    have w := Rat.mul_nonneg (show 0 ≤ r.w by grind) (product r).1
    rw [total]; grind

theorem score (rs : List (Row c d)) (agree : total err rs = 0) :
    total Row.event rs =
    c * (total (fun _ => 1) rs - total Row.a rs) + d * total Row.a rs := by
  induction rs with
  | nil => simp only [total]; grind
  | cons r rs ih =>
    rw [total] at agree
    have w := r.positive
    have p := Rat.mul_nonneg (show 0 ≤ r.w by grind) (product r).1
    have t := nonneg rs
    have h : r.w*err r = 0 := by grind
    rw [Rat.mul_eq_zero] at h
    have z := (product r).2 (by grind)
    have e := ih (by grind)
    simp only [total, e]
    rcases z with ⟨a,b⟩ | ⟨a,b⟩
    · rw [r.zero a b, a]; grind
    · rw [r.one a b, a]; grind

theorem same (s t : List (Row c d)) (hs : total err s = 0)
    (ht : total err t = 0) (ws : total (fun _ => 1) s = 1)
    (wt : total (fun _ => 1) t = 1) (freq : total Row.a s = total Row.a t) :
    total Row.event s = total Row.event t := by
  rw [score s hs, score t ht, ws, wt, freq]

#print axioms product
#print axioms score
#print axioms same
end Exact
