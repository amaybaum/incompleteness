import Joined
/-! A better witness that the nine hypotheses can be met: here the link really changes B's answer. -/
open Finset Joined Joined.World Joined.Worlds
noncomputable section
/-- m shared, τ even. B's answer is m + x*y as long as x lies in cell 0; A's answer is m + τ*x. -/
def busy : World (Bool × Bool) Bool ℕ Bool Bool Unit Unit where
  p _ := 1/4
  acts := 1
  a x o := xor o.1 (o.2 && x)
  rcd _ x _ o := xor o.1 (o.2 && x)
  h _ _ o := o.1
  w v x _ i := if i = v then x else if i = 5 then decide (v = 1) else false
  b y h w := xor h (y && w 0)
  reads _ _ _ := {0}
  known _ := false
  far0 := ()
  contact := look
theorem busy_ok : busy.Silent 1 ∧ CH (busy.E 0) = 2 ∧
    ∀ o, busy.b true (busy.h 0 true o) (busy.w 0 true o) ≠ busy.b true (busy.h 0 false o) (busy.w 0 false o) := by
  refine ⟨⟨⟨fun _ => by norm_num [busy], by norm_num [busy]⟩, fun _ _ _ _ => rfl, ⟨?_, fun _ _ _ => by simp [busy]⟩, ?_,
    fun _ a b h => Prod.ext (by simpa [busy, look] using h) rfl, fun h h' hn => ⟨[()], look_dead [] _ rfl h h' hn⟩, ?_, fun _ _ => rfl,
    fun _ _ => rfl⟩, ?_, ?_⟩
  · intro y h w w' hw; simp [busy] at hw ⊢; rw [hw]
  · intro x o i hi; simp [World.cells, busy] at hi; subst hi; simp [busy]
  · intro v hv x y
    have : v = 0 := by simp [busy] at hv; exact hv
    subst this; cases x <;> cases y <;> simp [E, busy, Joined.sg, Fintype.sum_prod_type]
  · simp [CH, E, busy, Joined.sg, Fintype.sum_prod_type]; norm_num
  · rintro ⟨m, t⟩; cases m <;> simp [busy]
end
#print axioms busy_ok
