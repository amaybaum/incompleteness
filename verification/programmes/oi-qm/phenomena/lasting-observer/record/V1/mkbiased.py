"""Biased.lean is made from Area.lean by the replacements below (each must match exactly once unless stated)."""
s=open('Area.lean').read()
def cut(a,b):
    global s; i=s.index(a); j=s.index(b,i); s=s[:i]+s[j:]
def r(a,b,n=1):
    global s; assert s.count(a)==n,(s.count(a),a); s=s.replace(a,b)
s=s[s.index("set_option"):]
cut("/-- noise on the second half only","/-- noise on the second half only")
cut("noncomputable def fresh (A","/-- independent noise on n cells -/")
cut("/-- **Everything is forgotten","/-! ## Area law.")
cut("/-- two values: the sharp factor -/","end Area"); s=s[:s.index("#print")]
s="""import Mathlib
/-! Biased errors.  Every value written in the observer is, with probability d, replaced by one drawn from ANY fixed law π (π uniform is the case of Area.lean).
    The surface limit then gets a VOLUME term 2 n J(π), J(π) = log|A| - entropy of π.  Text of Area.lean with one extra constant s carried along. -/
"""+s.replace("namespace Forget","namespace Biased").replace("end Forget","end Biased")
r("structure Noise (κ : ℝ) (k","structure Noise (κ s : ℝ) (k")
r("→ J (app k f) ≤ κ * J f","→ J (app k f) ≤ κ * J f + s * ∑ x, f x")
s=s.replace("Noise κ K","Noise κ s K").replace("Noise κ k","Noise κ s k").replace("Noise κ l","Noise κ s' l").replace("Noise κ (all k n)","Noise κ (n * s) (all k n)")
s=s.replace("{κ} {k","{κ s} {k").replace("{κ} {K","{κ s} {K").replace("[Nonempty β] {κ} (h0","[Nonempty β] {κ s s'} (h0").replace("{κ} (h0","{κ s} (h0").replace("{κ} (hκ","{κ s} (hκ")
r("J (onB k f) ≤ κ * J f + (1 - κ) * J (fun a => ∑ b, f (a, b)) := by","J (onB k f) ≤ κ * J f + (1 - κ) * J (fun a => ∑ b, f (a, b)) + s * ∑ a, ∑ b, f (a, b) := by")
r("∑ a, J (fun b => onB k f (a, b)) ≤ ∑ a, κ * J (fun b => f (a, b)) :=","∑ a, J (fun b => onB k f (a, b)) ≤ ∑ a, (κ * J (fun b => f (a, b)) + s * ∑ b, f (a, b)) :=")
r("  rw [← mul_sum] at d; rw [e]; nlinarith","  rw [sum_add_distrib, ← mul_sum, ← mul_sum] at d; rw [e]; nlinarith")
r("J (fun b => ∑ a, onB k f (a, b)) ≤ κ * ∑ a, J (fun b => f (a, b)) := by","J (fun b => ∑ a, onB k f (a, b)) ≤ κ * ∑ a, J (fun b => f (a, b)) + s * ∑ a, ∑ b, f (a, b) := by")
r("  exact (h.decay _ fun _ => sum_nonneg fun _ _ => hf _).trans (mul_le_mul_of_nonneg_left (marg_le f hf) hκ)",
"""  have q := h.decay (fun b => ∑ a, f (a, b)) fun _ => sum_nonneg fun _ _ => hf _
  rw [sum_comm] at q
  have := mul_le_mul_of_nonneg_left (marg_le f hf) hκ
  linarith""")
r("onB k f ((σ q.1).symm q.2, q.1))) ≤ κ * J f := by","onB k f ((σ q.1).symm q.2, q.1))) ≤ κ * J f + (s + s') * ∑ p, f p := by")
r("  have C : J (onB k f) ≤ J (fun a => ∑ b, f (a, b)) + κ * ∑ a, J (fun b => f (a, b)) := by","  have C : J (onB k f) ≤ J (fun a => ∑ b, f (a, b)) + κ * ∑ a, J (fun b => f (a, b)) + s * ∑ a, ∑ b, f (a, b) := by")
r("  rw [chain f]\n  have p1","""  have W : ∑ b : β, ∑ a : α, onB k f (a, b) = ∑ p, f p := by
    rw [Fintype.sum_prod_type]
    rw [sum_comm]; exact sum_congr rfl fun a _ => app_total hk fun b => f (a, b)
  rw [W] at A; rw [← Fintype.sum_prod_type] at B C
  rw [chain f]
  have p1""")
# all_noise, zero and succ
r("    rw [this, this, mul_zero]","    rw [this, this]; simp")
r("ih h (fun _ => Equiv.refl _)","ih h (fun _ => Equiv.refl _)")
r("      rw [J_equiv c f] at T\n","      rw [J_equiv c f, c.sum_comp f] at T\n      have cs : ((n + 1 : ℕ) : ℝ) * s = n * s + s := by push_cast; ring\n      rw [cs]\n")
r("J (tick K τ (tick K σ f)) ≤ κ * J f := by","J (tick K τ (tick K σ f)) ≤ κ * J f + 2 * s * ∑ p, f p := by")
r("  rw [E] at T\n  exact T","""  rw [E] at T
  have E2 : ∑ q : V × V, f ((σ q.1).symm q.2, q.1) = ∑ p, f p := e.sum_comp f
  rw [E2, ← two_mul] at T
  exact T""")
r("J (own (world K T γ δ (world K S β ε f))) ≤ κ * (J (own f) + 2 * Real.log (Fintype.card C)) := by","J (own (world K T γ δ (world K S β ε f))) ≤ κ * (J (own f) + 2 * Real.log (Fintype.card C)) + 2 * s := by")
r("≤ ∑ c : C × C, κ * J (fun q => g (q, c)) :=","≤ ∑ c : C × C, (κ * J (fun q => g (q, c)) + 2 * s * ∑ q, g (q, c)) :=")
r("  rw [← mul_sum] at P\n","  rw [sum_add_distrib, ← mul_sum, ← mul_sum] at P\n")
r("  refine (M.trans P).trans (mul_le_mul_of_nonneg_left ?_ h0)\n  linarith","""  have tt : ∑ c : C × C, ∑ q, g (q, c) = 1 := by rw [sum_comm, ← Fintype.sum_prod_type]; exact tot
  rw [tt, mul_one] at P
  refine (M.trans P).trans (add_le_add_left (mul_le_mul_of_nonneg_left ?_ h0) _)
  linarith""")
r("κ^m * J (own f) + κ / (1 - κ) * (2 * Real.log (Fintype.card C)) := by","κ^m * J (own f) + κ / (1 - κ) * (2 * Real.log (Fintype.card C)) + 2 * s / (1 - κ) := by")
r("(h1 : κ < 1) {K : V → V → ℝ} (h : Noise κ s K)","(h1 : κ < 1) (hs : 0 ≤ s) {K : V → V → ℝ} (h : Noise κ s K)")
r("            show J (own f) ≤ _; linarith","            have : 0 ≤ 2 * s / (1-κ) := by positivity\n            show J (own f) ≤ _; linarith")
r("    rw [pow_succ]; nlinarith\n","    have e' : κ * (2 * s / (1-κ)) + 2 * s = 2 * s / (1-κ) := by field_simp; ring\n    rw [pow_succ]; nlinarith\n")
r("have s := area_step","have st := area_step"); r("refine s.trans","refine st.trans")
i=s.index("/-- **Area law.** n cells"); s=s[:i]+"""
/-- the error: with probability d the value is replaced by one drawn from the law π -/
def freshTo [DecidableEq A] (π : A → ℝ) (d : ℝ) (x y : A) : ℝ := (1 - d) * (if x = y then 1 else 0) + d * π y
theorem freshTo_noise [Fintype A] [DecidableEq A] [Nonempty A] {π : A → ℝ} (hπ : ∀ a, 0 ≤ π a) (hπ1 : ∑ a, π a = 1) {d : ℝ} (h0 : 0 ≤ d) (h1 : d ≤ 1) :
    Noise (1 - d) (d * J π) (freshTo π d) := by
  have hd : 0 ≤ 1 - d := by linarith
  refine ⟨fun x y => ?_, fun x => ?_, fun f hf => ?_⟩
  · unfold freshTo; have := hπ y; split_ifs <;> positivity
  · unfold freshTo; simp [sum_add_distrib, ← mul_sum, hπ1]
  · let g : Bool × A → ℝ := fun p => if p.1 then (1 - d) * f p.2 else (d * ∑ x, f x) * π p.2
    have hg : ∀ p, 0 ≤ g p := by
      intro p; have : 0 ≤ ∑ x, f x := sum_nonneg fun _ _ => hf _
      have := hf p.2; have := hπ p.2
      show 0 ≤ if p.1 then (1 - d) * f p.2 else (d * ∑ x, f x) * π p.2
      split_ifs <;> positivity
    have m := marg_le g hg
    have e : (fun b => ∑ a, g (a, b)) = app (freshTo π d) f := by
      funext y; simp only [Fintype.sum_bool, g, app, freshTo]
      simp [mul_add, sum_add_distrib, ← sum_mul]; ring
    rw [e, Fintype.sum_bool] at m
    simp only [g, if_true, Bool.false_eq_true, if_false] at m
    rw [J_smul, J_smul] at m; linarith
/-- **Surface limit with a volume term for biased errors.** -/
theorem area_biased [Fintype A] [DecidableEq A] [Nonempty A] [DecidableEq E] {π : A → ℝ} (hπ : ∀ a, 0 ≤ π a) (hπ1 : ∑ a, π a = 1) {d : ℝ} (h0 : 0 < d) (h1 : d ≤ 1) (n b : ℕ)
    (S : ℕ → (Fin b → A) → (Fin n → A) → Equiv.Perm (Fin n → A)) (β : ℕ → E → Fin b → A) (ε : ℕ → (Fin n → A) → E → E)
    (f : ((Fin n → A) × (Fin n → A)) × E → ℝ) (hf : ∀ p, 0 ≤ f p) (one : ∑ p, f p = 1) (m : ℕ) :
    J (own (life (all (freshTo π d) n) S β ε f (2*m))) ≤ (1-d)^m * (2 * n * Real.log (Fintype.card A)) + (1-d)/d * (2 * b * Real.log (Fintype.card A)) + 2 * n * J π := by
  have N := all_noise (by linarith) (by linarith) (freshTo_noise hπ hπ1 h0.le h1) n
  have pj : 0 ≤ J π := J_nonneg π hπ
  have G := area_general (by linarith) (by linarith) (by positivity) N S β ε f hf one m
  have own1 : ∑ p, own f p = 1 := by unfold own; rw [← Fintype.sum_prod_type]; exact one
  have I := J_le_max (own f) (fun p => sum_nonneg fun _ _ => hf _) own1
  have e1 : Real.log (Fintype.card ((Fin n → A) × (Fin n → A))) = 2 * n * Real.log (Fintype.card A) := by
    simp [Fintype.card_prod]; rw [← pow_add, Real.log_pow]; push_cast; ring
  have e2 : 2 * Real.log (Fintype.card (Fin b → A)) = 2 * b * Real.log (Fintype.card A) := by simp [Real.log_pow]; ring
  rw [e1] at I; rw [e2, sub_sub_cancel] at G
  have e3 : 2 * (↑n * (d * J π)) / d = 2 * n * J π := by field_simp
  rw [e3] at G
  have := mul_le_mul_of_nonneg_left I (pow_nonneg (show 0 ≤ 1 - d by linarith) m)
  linarith
end Area
end Biased
#print axioms Biased.area_biased
"""
open('Biased.lean','w').write(s)
