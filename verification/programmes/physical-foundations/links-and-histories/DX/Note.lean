import Rigid
/-! A COMPLETE WORLD WITH AN UNSEEN NOTE (DX, an AI participant; premises and amplitudes as in D1's Rigid.lean).
Each body remembers whom it met last as body (and forgets it at a turn, or when it serves as device).
One law for all, any number n of bodies, one-to-one on amplitudes: contact as in real quantum theory; if the body meets the SAME partner again, with nothing in between, it also gets a half turn about the axis.
Result: every premise of `World` holds except `cross`; the tables of every plan in which no body meets the same partner twice running are quantum (so S = 17/8); "contact, contact" isn't. -/
open Finset Function
namespace Note
open Rigid
variable {n : ℕ}
abbrev Tag (n : ℕ) := Fin n → Option (Fin n)
def sgn (i : Fin n) (ψ : Bits n → ℝ) : Bits n → ℝ := fun x => cond (x i) (-1) 1 * ψ x
def run' (c d : ℝ) : List (Act n) → Tag n → (Bits n → ℝ) → Bits n → ℝ
  | [], _, ψ => ψ
  | .turn i :: w, T, ψ => run' c d w (update T i none) (step c d (.turn i) ψ)
  | .con i j h :: w, T, ψ => run' c d w (update (update T j none) i (some j))
      (if T i = some j then sgn i (step c d (.con i j h) ψ) else step c d (.con i j h) ψ)
def T0 : Tag n := fun _ => none
def amp' (c d : ℝ) (w : List (Act n)) (s a : Dirs n) : ℝ := ∑ x, run' c d w T0 (pr s) x * pr a x
/-- the chances of this world -/
def ch (c d : ℝ) (w : List (Act n)) (s a : Dirs n) : ℝ := (amp' c d w s a)^2
theorem step_lin (c d : ℝ) (t : Act n) (ψ φ : Bits n → ℝ) (p q : ℝ) :
    step c d t (fun x => p * ψ x + q * φ x) = fun x => p * step c d t ψ x + q * step c d t φ x := by
  cases t with
  | con i j h => rfl
  | turn i => funext x; simp only [step, rot, v]; cases x i <;> simp <;> ring
theorem run_lin' (c d : ℝ) (w : List (Act n)) : ∀ (T : Tag n) (ψ φ : Bits n → ℝ) (p q : ℝ),
    run' c d w T (fun x => p * ψ x + q * φ x) = fun x => p * run' c d w T ψ x + q * run' c d w T φ x := by
  induction w with
  | nil => intros; rfl
  | cons a w ih =>
    intro T ψ φ p q
    cases a with
    | turn i => simp only [run', step_lin, ih]
    | con i j h =>
      simp only [run', step_lin]; split
      · rw [← ih]; congr 1; funext x; simp only [sgn]; ring
      · rw [ih]
theorem run_scale (c d : ℝ) (w : List (Act n)) (T : Tag n) (ψ : Bits n → ℝ) (p : ℝ) :
    run' c d w T (fun x => p * ψ x) = fun x => p * run' c d w T ψ x := by
  have := run_lin' c d w T ψ ψ p 0; simpa using this
/-- a body that is sure along the axis never shows its note: the two runs differ at most by a sign of the whole -/
theorem forget (c d : ℝ) (i j : Fin n) (b : Bool) (w : List (Act n)) : ∀ (T : Tag n) (ψ : Bits n → ℝ), (∀ x, x i ≠ b → ψ x = 0) →
    ∃ σ : ℝ, σ^2 = 1 ∧ run' c d w (update T i (some j)) ψ = fun x => σ * run' c d w (update T i none) ψ x := by
  induction w with
  | nil => intro T ψ _; exact ⟨1, by norm_num, by simp [run']⟩
  | cons t w ih =>
    intro T ψ hψ
    cases t with
    | turn k =>
      by_cases k1 : k = i
      · subst k1; exact ⟨1, by norm_num, by simp [run']⟩
      · simp only [run', update_comm (Ne.symm k1)]
        refine ih _ _ fun x hx => ?_
        have z : ∀ b', ψ (update x k b') = 0 := fun b' => hψ _ (by rwa [update_of_ne (Ne.symm k1)])
        simp only [step, rot, v, z]; cases x k <;> simp
    | con k l h =>
      by_cases k1 : k = i
      · subst k1
        have e : ∀ t : Option (Fin n), update (update (update T k t) l none) k (some l) = update (update T l none) k (some l) := fun t => by
          rw [update_comm h, update_idem]
        simp only [run', e, update_self]
        by_cases l1 : l = j
        · subst l1
          refine ⟨cond b (-1) 1, by cases b <;> norm_num, ?_⟩
          have s : sgn k (step c d (.con k l h) ψ) = fun x => cond b (-1) 1 * step c d (.con k l h) ψ x := by
            funext x; simp only [sgn]
            by_cases xb : x k = b
            · rw [xb]
            · have : step c d (.con k l h) ψ x = 0 := hψ _ (by rwa [update_of_ne h])
              rw [this]; simp
          simp [s, run_scale]
        · have l2 : ¬ (j = l) := fun g => l1 g.symm
          exact ⟨1, by norm_num, by simp [l2]⟩
      · by_cases l1 : l = i
        · subst l1; exact ⟨1, by norm_num, by simp [run', update_of_ne k1]⟩
        · have e : ∀ t : Option (Fin n), update (update (update T i t) l none) k (some l) = update (update (update T l none) k (some l)) i t := fun t => by
            rw [update_comm (Ne.symm l1), update_comm (Ne.symm k1)]
          simp only [run', e, update_of_ne k1]
          have z : ∀ x, x i ≠ b → step c d (.con k l h) ψ x = 0 := fun x hx => hψ _ (by rwa [update_of_ne (Ne.symm l1)])
          split
          · exact ih _ _ fun x hx => by simp only [sgn, z x hx, mul_zero]
          · exact ih _ _ z
theorem tag0 (i j : Fin n) : update (update (T0 : Tag n) j none) i (some j) = update T0 i (some j) := by
  congr 1; funext k; by_cases h : k = j
  · subst h; simp [T0]
  · simp [update_of_ne h]
theorem tag1 (i : Fin n) : update (T0 : Tag n) i none = T0 := by
  funext k; by_cases h : k = i
  · subst h; simp [T0]
  · simp [update_of_ne h]
theorem con_first (c d : ℝ) (i j : Fin n) (h : i ≠ j) (w s a) :
    amp' c d (.con i j h :: w) s a = ∑ x, run' c d w (update T0 i (some j)) (step c d (.con i j h) (pr s)) x * pr a x := by
  simp [amp', run', tag0, T0]
/-- a body sure along the axis: whatever the contact does to the product, the note adds nothing -/
theorem sure_con (c d : ℝ) (i j : Fin n) (h : i ≠ j) (w) (s s' a : Dirs n) (b : Bool) (e : s' i (!b) = 0)
    (k : step c d (.con i j h) (pr s) = pr s') : ch c d (.con i j h :: w) s a = ch c d w s' a := by
  obtain ⟨σ, hσ, f⟩ := forget c d i j b w T0 (pr s') fun x hx => by
    rw [pr_split s' i, show x i = !b by cases b <;> cases hh : x i <;> simp_all, e, zero_mul]
  unfold ch; rw [con_first, k, f, tag1]; simp only [amp', mul_assoc, ← mul_sum, mul_pow, hσ, one_mul]
/-- **All premises of D1's `World` except `cross`.** -/
theorem all_but_cross (c d : ℝ) :
    (∀ w s a, 0 ≤ ch (n := n) c d w s a) ∧
    (∀ s a, ch (n := n) c d [] s a = ∏ k, (s k false * a k false + s k true * a k true) ^ 2) ∧
    (∀ w s a i p q, ch (n := n) c d w (update s i (v p q)) a = p^2 * ch c d w (update s i (v 1 0)) a + q^2 * ch c d w (update s i (v 0 1)) a
      + p*q/2 * (ch c d w (update s i (v 1 1)) a - ch c d w (update s i (v 1 (-1))) a)) ∧
    (∀ w s, ∃ P : MvPolynomial (Fin n × Bool) ℝ, ∀ a, ch c d w s a = MvPolynomial.eval (fun q => a q.1 q.2) P) ∧
    (∀ i w s a, ch (n := n) c d (.turn i :: w) s a = ch c d w (update s i (rot c d (s i))) a) ∧
    (∀ i j h w s a, s i = v 1 0 → ch (n := n) c d (.con i j h :: w) s a = ch c d w s a) ∧
    (∀ i j h w s a, s i = v 0 1 → ch (n := n) c d (.con i j h :: w) s a = ch c d w (update s j (v (s j true) (s j false))) a) := by
  refine ⟨fun _ _ _ => sq_nonneg _, fun s a => ?_, fun w s a i p q => ?_, fun w s => ?_, fun i w s a => ?_, fun i j h w s a e => ?_, fun i j h w s a e => ?_⟩
  · rw [prod_pow, ← amp_none c d s a]; rfl
  · have l : ∀ p q, amp' c d w (update s i (v p q)) a = p * amp' c d w (update s i (v 1 0)) a + q * amp' c d w (update s i (v 0 1)) a := fun p q => by
      have : pr (update s i (v p q)) = fun x => p * pr (update s i (v 1 0)) x + q * pr (update s i (v 0 1)) x := by
        funext x; simp only [pr_up, v]; cases x i <;> simp
      unfold amp'; rw [this, run_lin', mul_sum, mul_sum, ← sum_add_distrib]; exact sum_congr rfl fun x _ => by ring
    unfold ch; rw [l p q, l 1 1, l 1 (-1)]; ring
  · exact ⟨(∑ x, MvPolynomial.C (run' c d w T0 (pr s) x) * ∏ k, MvPolynomial.X (k, x k))^2, fun a => by simp [ch, amp', pr]⟩
  · have : step c d (.turn i) (pr s) = pr (update s i (rot c d (s i))) := by
      funext x; rw [pr_up]; simp only [step]
      have e : (fun b => pr s (update x i b)) = fun b => s i b * ∏ k ∈ univ.erase i, s k (x k) := by
        funext b; rw [pr_split s i, rest_up, update_self]
      rw [e]; simp only [rot, v]; cases x i <;> simp <;> ring
    simp only [ch, amp', run', this, tag1]
  · refine sure_con c d i j h w s s a false (by rw [e]; rfl) (con_pr h c d s s (fun _ _ _ => rfl) ?_)
    intro p q; rw [e]; cases p <;> cases q <;> simp [v]
  · refine sure_con c d i j h w s _ a true (by rw [update_of_ne h, e]; rfl) (con_pr h c d s _ (fun k _ k2 => update_of_ne k2 _ _) ?_)
    intro p q; rw [update_self, update_of_ne h, e]; cases p <;> cases q <;> simp [v]
/-- one contact, and the contact of a used device with a third body: quantum, for all starts and questions. These are the plans of the uncopied test, so S = 17/8 -/
theorem uncopied_same (c d : ℝ) (i j k : Fin n) (h : i ≠ j) (g : k ≠ j) (ik : k ≠ i) (s a : Dirs n) :
    ch c d [.con i j h] s a = (amp c d [.con i j h] s a)^2 ∧ ch c d [.con i j h, .con k j g] s a = (amp c d [.con i j h, .con k j g] s a)^2 := by
  constructor <;> simp [ch, amp', run', amp, run, T0, update_of_ne ik, update_of_ne g]
/-- **Contact, contact**: body and device crosswise and blank. Quantum theory gives back the start for certain (weight 4), here it never does. -/
theorem again (c d : ℝ) :
    let s : Dirs 2 := ![v 1 1, v 1 0]
    (amp c d [.con 0 1 (by decide), .con 0 1 (by decide)] s s)^2 = 4 ∧ ch c d [.con 0 1 (by decide), .con 0 1 (by decide)] s s = 0 := by
  constructor
  · simp [amp, run, step, pr, ← (finTwoArrowEquiv Bool).symm.sum_comp, Fintype.sum_prod_type, v]; norm_num
  · simp [ch, amp', run', sgn, T0, step, pr, ← (finTwoArrowEquiv Bool).symm.sum_comp, Fintype.sum_prod_type, v]
/-- so `cross` carries the theorem: this world isn't a `World` -/
theorem not_world {c d : ℝ} (u : c^2 + d^2 = 1) : ¬ World c d 2 (ch c d) := fun W => by
  have h := again c d; simp only at h; rw [all_plans u W, h.1] at h; norm_num at h
#print axioms all_but_cross
#print axioms uncopied_same
#print axioms again
#print axioms not_world
end Note
