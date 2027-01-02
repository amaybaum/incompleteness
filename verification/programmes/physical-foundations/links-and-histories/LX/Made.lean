import Reach
import Silent
/-! LX: E1's `made_limit` with the counts really seen in the joint run (B first, then A), and a model that meets its hypotheses with S = 5/2. -/
namespace E1L
theorem along {G : Type*} [AddCommGroup G] {w : G → ℝ} (h : NoLoss w) (L : G →+ G) : NoLoss fun s => w (L s) := by
  intro x y; simp only [map_add, map_sub]; exact h _ _
theorem port_noLoss {G : Type*} [AddCommGroup G] {w : G → ℝ} (h : NoLoss w) (A B : G →+ G) (a b : ℤ) : NoLoss fun s => port w s A B a b := by
  have e := along h (AddMonoidHom.id G + a • A + b • B + (a*b) • A.comp B)
  intro x y
  have this : w (x+y + a • A (x+y) + b • B (x+y) + (a*b) • A (B (x+y))) + w (x-y + a • A (x-y) + b • B (x-y) + (a*b) • A (B (x-y)))
      = 2 * w (x + a • A x + b • B x + (a*b) • A (B x)) + 2 * w (y + a • A y + b • B y + (a*b) • A (B y)) := e x y
  simp only [port]; linarith
theorem comb4 {G : Type*} [AddCommGroup G] {f g f' g' : G → ℝ} (a : NoLoss f) (b : NoLoss g) (c : NoLoss f') (d : NoLoss g') :
    NoLoss fun s => (f s + g s) - (f' s + g' s) := by
  intro x y; have := a x y; have := b x y; have := c x y; have := d x y; dsimp only; linarith
/-- Silence of the counts really seen, asked only for amounts that can be MADE ⇒ S ≤ 2√2 -/
theorem made_seen (s : Q4) (one : eQ s = 1) (A B : Bool → Bool → (Q4 →+ Q4)) (a : ∀ x y, Act eQ (A x y)) (b : ∀ x y, Act eQ (B x y))
    (silentA : ∀ x s, Made s → seenA eQ s (A x false) (B x false) = seenA eQ s (A x true) (B x true))
    (silentB : ∀ y s, Made s → seenB eQ s (A false y) (B false y) = seenB eQ s (A true y) (B true y)) :
    corr eQ s (A false false) (B false false) + corr eQ s (A false true) (B false true) + corr eQ s (A true false) (B true false)
      - corr eQ s (A true true) (B true true) ≤ 2 * √2 := by
  have h : NoLoss eQ := by intro x y; simp [eQ]; ring
  have pos : ∀ x, 0 ≤ eQ x := by intro x; unfold eQ; positivity
  exact silent_seen h pos s one A B a b
    (fun x s => sub_eq_zero.mp (made_enough (comb4 (port_noLoss h _ _ _ _) (port_noLoss h _ _ _ _) (port_noLoss h _ _ _ _) (port_noLoss h _ _ _ _)) (fun s m => sub_eq_zero.mpr (silentA x s m)) s))
    (fun y s => sub_eq_zero.mp (made_enough (comb4 (port_noLoss h _ _ _ _) (port_noLoss h _ _ _ _) (port_noLoss h _ _ _ _) (port_noLoss h _ _ _ _)) (fun s m => sub_eq_zero.mpr (silentB y s m)) s))
/-! The model: body asked along 0° or 120° (collision of masses 3 and 1), device looked at or recombined; one act per question. -/
def bodyQ (k : ℚ) : Q4 →+ Q4 := AddMonoidHom.mk' (fun v => ((v.1+k*v.2.2.1)/2, (v.2.1+k*v.2.2.2)/2, (3*k*v.1-v.2.2.1)/2, (3*k*v.2.1-v.2.2.2)/2)) (by intro a b; ext <;> simp <;> ring)
def lookQ : Q4 →+ Q4 := AddMonoidHom.mk' (fun v => (v.1, -v.2.1, v.2.2.1, -v.2.2.2)) (by intro a b; ext <;> simp <;> ring)
def flipQ : Q4 →+ Q4 := AddMonoidHom.mk' (fun v => (v.2.1, v.1, v.2.2.2, v.2.2.1)) (by intro a b; ext <;> simp)
def AQ (x _ : Bool) : Q4 →+ Q4 := bodyQ (if x then -1 else 1)
def BQ (_ y : Bool) : Q4 →+ Q4 := if y then flipQ else lookQ
theorem bodyQ_act (k : ℚ) (hk : k = 1 ∨ k = -1) : Act eQ (bodyQ k) := by
  constructor <;> intro x <;> rcases hk with rfl | rfl
  · ext <;> simp [bodyQ] <;> ring
  · ext <;> simp [bodyQ] <;> ring
  · simp [eQ, bodyQ]; ring
  · simp [eQ, bodyQ]; ring
theorem aQ (x y) : Act eQ (AQ x y) := by cases x <;> exact bodyQ_act _ (by simp)
theorem bQ (x y) : Act eQ (BQ x y) := by
  cases y <;> constructor <;> intro v <;> simp [BQ, lookQ, flipQ, eQ]; ring
/-- with `aQ`, `bQ`, the next two theorems and this one, all hypotheses of `made_seen` hold together, with S = 5/2 > 2 -/
theorem made_model_one : eQ (1,0,0,1) = 1 := by norm_num [eQ]
theorem made_model_silent : (∀ x s, seenA eQ s (AQ x false) (BQ x false) = seenA eQ s (AQ x true) (BQ x true)) ∧
    (∀ y s, seenB eQ s (AQ false y) (BQ false y) = seenB eQ s (AQ true y) (BQ true y)) := by
  constructor
  · intro x s; cases x <;> simp [seenA, port, eQ, AQ, BQ, bodyQ, lookQ, flipQ] <;> ring
  · intro y s; cases y <;> simp [seenB, port, eQ, AQ, BQ, bodyQ, lookQ, flipQ] <;> ring
theorem made_model_S : corr eQ (1,0,0,1) (AQ false false) (BQ false false) + corr eQ (1,0,0,1) (AQ false true) (BQ false true) + corr eQ (1,0,0,1) (AQ true false) (BQ true false)
      - corr eQ (1,0,0,1) (AQ true true) (BQ true true) = 5/2 := by
  simp [corr, port, eQ, AQ, BQ, bodyQ, lookQ, flipQ]; norm_num
end E1L
#print axioms E1L.made_seen
#print axioms E1L.made_model_silent
#print axioms E1L.made_model_S
#print axioms E1L.aQ
#print axioms E1L.bQ
