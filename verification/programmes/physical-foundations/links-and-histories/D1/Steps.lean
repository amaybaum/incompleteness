import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
/-! Steps of the classification (D1). e, z: asked part; x: cross part; j: joint number. -/

/-- Dimension count. Body: two sure answers (`Fin 2`) and n cross counts; the couple has J besides its table. A contact that can
be run back and reads like a reading for a device set to yes or no needs 2n ≤ n² + dim J. -/
theorem room (n : ℕ) (J : Type) [AddCommGroup J] [Module ℝ J] [FiniteDimensional ℝ J]
    (T : (((Fin 2 ⊕ Fin n) × (Fin 2 ⊕ Fin n) → ℝ) × J) →ₗ[ℝ] (((Fin 2 ⊕ Fin n) × (Fin 2 ⊕ Fin n) → ℝ) × J))
    (inj : Function.Injective T)
    (reads : ∀ w : (Fin 2 ⊕ Fin n) × (Fin 2 ⊕ Fin n) → ℝ,
      (∀ i k, (∀ x t, (i, k) ≠ (Sum.inr x, Sum.inl t)) → w (i, k) = 0) →
      ∀ i k, (∀ x y, (i, k) ≠ (Sum.inr x, Sum.inr y)) → (T (w, 0)).1 (i, k) = 0) :
    2 * n ≤ n ^ 2 + Module.finrank ℝ J := by
  let emb : (Fin n × Fin 2 → ℝ) →ₗ[ℝ] (((Fin 2 ⊕ Fin n) × (Fin 2 ⊕ Fin n) → ℝ) × J) :=
    { toFun := fun u => (fun p => match p with | (Sum.inr x, Sum.inl t) => u (x, t) | _ => 0, 0)
      map_add' := by intro u v; ext p <;> simp; rcases p with ⟨_ | _, _ | _⟩ <;> simp
      map_smul' := by intro c v; ext p <;> simp; rcases p with ⟨_ | _, _ | _⟩ <;> simp }
  let pr : (((Fin 2 ⊕ Fin n) × (Fin 2 ⊕ Fin n) → ℝ) × J) →ₗ[ℝ] ((Fin n × Fin n → ℝ) × J) :=
    { toFun := fun p => (fun q => p.1 (Sum.inr q.1, Sum.inr q.2), p.2)
      map_add' := by intro u v; rfl
      map_smul' := by intro c v; rfl }
  have hinj : Function.Injective (pr ∘ₗ T ∘ₗ emb) := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro u hu
    have h1 : T (emb u) = 0 := by
      have hz := reads (emb u).1 (by
        intro i k h; rcases i with i | x <;> rcases k with k | y
        · rfl
        · rfl
        · exact absurd rfl (h x k)
        · rfl)
      have he : ((emb u).1, (0 : J)) = emb u := rfl
      rw [he] at hz
      have h2 : pr (T (emb u)) = 0 := hu
      refine Prod.ext ?_ ?_
      · funext ⟨i, k⟩
        rcases i with i | x <;> rcases k with k | y
        · exact hz _ _ (by simp)
        · exact hz _ _ (by simp)
        · exact hz _ _ (by simp)
        · have h4 : (pr (T (emb u))).1 (x, y) = 0 := by rw [h2]; rfl
          exact h4
      · have h4 : (pr (T (emb u))).2 = 0 := by rw [h2]; rfl
        exact h4
    have h3 : emb u = 0 := inj (by rw [h1, map_zero])
    funext ⟨x, t⟩
    exact congrFun (congrArg Prod.fst h3) (Sum.inr x, Sum.inl t)
  have := LinearMap.finrank_le_finrank_of_injective hinj
  simpa [Module.finrank_prod, Module.finrank_fin_fun, Fintype.card_prod, mul_comm, pow_two] using this

/-- No room in the plane: one cross count and nothing beyond the table is impossible. -/
theorem no_table_world
    (T : (((Fin 2 ⊕ Fin 1) × (Fin 2 ⊕ Fin 1) → ℝ) × (Fin 0 → ℝ)) →ₗ[ℝ]
      (((Fin 2 ⊕ Fin 1) × (Fin 2 ⊕ Fin 1) → ℝ) × (Fin 0 → ℝ)))
    (inj : Function.Injective T)
    (reads : ∀ w : (Fin 2 ⊕ Fin 1) × (Fin 2 ⊕ Fin 1) → ℝ,
      (∀ i k, (∀ x t, (i, k) ≠ (Sum.inr x, Sum.inl t)) → w (i, k) = 0) →
      ∀ i k, (∀ x y, (i, k) ≠ (Sum.inr x, Sum.inr y)) → (T (w, 0)).1 (i, k) = 0) : False := by
  have := room 1 _ T inj reads; simp at this

/-- The bound is reached: one cross count and one joint number. This is the asked-and-cross part of the contact of quantum theory
with real numbers; the device is turned over when the body is surely "no". -/
noncomputable def real1 : (((Fin 2 ⊕ Fin 1) × (Fin 2 ⊕ Fin 1) → ℝ) × ℝ) → (((Fin 2 ⊕ Fin 1) × (Fin 2 ⊕ Fin 1) → ℝ) × ℝ) :=
  fun p => (fun q => match q with
    | (Sum.inl 0, k) => p.1 (Sum.inl 0, k)
    | (Sum.inl 1, Sum.inl t) => p.1 (Sum.inl 1, Sum.inl (1 - t))
    | (Sum.inl 1, Sum.inr y) => p.1 (Sum.inl 1, Sum.inr y)
    | (Sum.inr x, Sum.inl 0) => (p.1 (Sum.inr x, Sum.inr 0) + p.2)/2
    | (Sum.inr x, Sum.inl 1) => (p.1 (Sum.inr x, Sum.inr 0) - p.2)/2
    | (Sum.inr x, Sum.inr _) => p.1 (Sum.inr x, Sum.inl 0) + p.1 (Sum.inr x, Sum.inl 1),
    p.1 (Sum.inr 0, Sum.inl 0) - p.1 (Sum.inr 0, Sum.inl 1))
theorem real1_twice (p) : real1 (real1 p) = p := by
  refine Prod.ext ?_ ?_
  · funext ⟨i, k⟩
    rcases i with i | x
    · rcases k with k | y
      · fin_cases i <;> fin_cases k <;> simp [real1]
      · fin_cases i <;> simp [real1]
    · obtain rfl : x = 0 := Subsingleton.elim _ _
      rcases k with k | y
      · fin_cases k <;> simp [real1] <;> ring
      · obtain rfl : y = 0 := Subsingleton.elim _ _
        simp [real1] <;> ring
  · simp [real1] <;> ring

/-- Passing a state on from body to device to body: the cross count gets a factor m each time. If the states made in this way
have a bounded cross count, |m| ≤ 1. Start: yes along 60 degrees. -/
theorem growth (m : ℝ) (K : Set (ℝ × ℝ)) (h0 : ((1:ℝ)/2, √3/2) ∈ K)
    (hp : ∀ z x, (z, x) ∈ K → ((z + 1/2)/(1 + z/2), m * (√3/2) * x/(1 + z/2)) ∈ K)
    (hm : ∀ z x, (z, x) ∈ K → ((z - 1/2)/(1 - z/2), m * (√3/2) * x/(1 - z/2)) ∈ K)
    (B : ℝ) (hB : ∀ p ∈ K, |p.2| ≤ B) : |m| ≤ 1 := by
  have s : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num)
  have all : ∀ n : ℕ, ((1:ℝ)/2, (m^2)^n * (√3/2)) ∈ K := by
    intro n
    induction n with
    | zero => simpa using h0
    | succ n ih =>
      have h := hm _ _ (hp _ _ ih)
      have e : (((1:ℝ)/2 + 1/2)/(1 + 1/2/2) - 1/2)/(1 - ((1:ℝ)/2 + 1/2)/(1 + 1/2/2)/2) = 1/2 := by norm_num
      have e2 : m * (√3/2) * (m * (√3/2) * ((m^2)^n * (√3/2))/(1 + 1/2/2))/(1 - ((1:ℝ)/2 + 1/2)/(1 + 1/2/2)/2)
          = (m^2)^(n+1) * (√3/2) := by
        rw [pow_succ]; norm_num; linear_combination (m^2)^n * m^2 * √3 / 6 * s
      rw [e, e2] at h; exact h
  by_contra hc
  have h1 : 1 < m^2 := by rw [← sq_abs]; nlinarith [not_le.mp hc]
  have hs : (1:ℝ)/2 ≤ √3/2 := by nlinarith [Real.sqrt_nonneg 3]
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (2*B) h1
  have h2 := hB _ (all n)
  have h3 : 0 < (m^2)^n := by positivity
  have h4 := le_abs_self ((m^2)^n * (√3/2))
  simp only at h2
  nlinarith

/-- Steps, not a dial: (a, b) first row of the contact, (c, d) first column of the same block of its reverse. -/
theorem whole_steps (a b c d : ℝ) (h1 : |a + b| ≤ 1) (h2 : |a - b| ≤ 1) (h3 : |c + d| ≤ 1) (h4 : |c - d| ≤ 1)
    (one : a*c + b*d = 1) : (b = 0 ∧ d = 0 ∧ a = c ∧ a^2 = 1) ∨ (a = 0 ∧ c = 0 ∧ b = d ∧ b^2 = 1) := by
  rw [abs_le] at h1 h2 h3 h4
  have q1 : (a+b)^2 ≤ 1 := by nlinarith
  have q2 : (a-b)^2 ≤ 1 := by nlinarith
  have q3 : (c+d)^2 ≤ 1 := by nlinarith
  have q4 : (c-d)^2 ≤ 1 := by nlinarith
  have hac : a = c := by nlinarith [sq_nonneg (a-c), sq_nonneg (b-d)]
  have hbd : b = d := by nlinarith [sq_nonneg (a-c), sq_nonneg (b-d)]
  subst hac; subst hbd
  have hab : (a*b)^2 = 0 := by nlinarith [sq_nonneg (a*b)]
  have : a*b = 0 := by simpa using hab
  rcases mul_eq_zero.mp this with h | h
  · right; subst h; refine ⟨rfl, rfl, rfl, ?_⟩; nlinarith
  · left; subst h; refine ⟨rfl, rfl, rfl, ?_⟩; nlinarith

/-- The uncopied value in the plane: S = 1 + 9/8·m·k with link factor m and kick factor k. At most 17/8, and equal only if both
factors are full. -/
theorem uncopied (m k : ℝ) (hm : |m| ≤ 1) (hk : |k| ≤ 1) :
    1 + 9/8*(m*k) ≤ 17/8 ∧ (1 + 9/8*(m*k) = 17/8 ↔ m = k ∧ m^2 = 1) := by
  rw [abs_le] at hm hk
  refine ⟨by nlinarith [sq_nonneg (m-k)], ⟨fun h => ?_, fun ⟨h, h2⟩ => by subst h; nlinarith⟩⟩
  have e : m*k = 1 := by linarith
  have : m = k := by nlinarith [sq_nonneg (m-k)]
  subst this; exact ⟨rfl, by nlinarith⟩

/-- A cross count that is made only in part by a fair device gives a negative chance (device at cos 4/5, sin 3/5). -/
theorem full_part (a : ℝ) (h1 : a ≤ 1) (pos : 0 ≤ (1 - a)*(1 - 3/5 - 4/5)) : a = 1 := by linarith

/-- No room for a deviation. χ: the amplitude that the quantum rule gives to "start (p,q)⊗(r,t), then the plan, then yes".
The chance is the quantum one plus D times (sin of the body's start)·(cos of the device's start). If it is never negative and
χ is generic, D = 0. -/
theorem no_deviation (c0 c1 c2 c3 D : ℝ) (gen : c0^2 ≠ c1^2)
    (pos : ∀ p q r t : ℝ, 0 ≤ ((c0*p + c2*q)*r + (c1*p + c3*q)*t)^2 + D*((2*p*q)*(r^2 - t^2))) : D = 0 := by
  let g : ℝ → ℝ := fun q => ((c1 + c3*q)^2 - (c0 + c2*q)^2) * (c1^2 - c0^2)
  have hg : Continuous g := by fun_prop
  have h0 : 0 < g 0 := by
    have : c1^2 - c0^2 ≠ 0 := fun h => gen (by linarith)
    have h : g 0 = (c1^2 - c0^2)^2 := by simp only [g]; ring
    rw [h]; positivity
  obtain ⟨e, he, hb⟩ := Metric.eventually_nhds_iff.mp (hg.continuousAt.eventually (lt_mem_nhds h0))
  have b1 := hb (y := e/2) (by rw [Real.dist_eq, sub_zero, abs_of_pos (by linarith)]; linarith)
  have b2 := hb (y := -(e/2)) (by rw [Real.dist_eq, sub_zero, abs_neg, abs_of_pos (by linarith)]; linarith)
  have p1 := pos 1 (e/2) (c1 + c3*(e/2)) (-(c0 + c2*(e/2)))
  have p2 := pos 1 (-(e/2)) (c1 + c3*(-(e/2))) (-(c0 + c2*(-(e/2))))
  have k1 : 0 ≤ D * ((c1 + c3*(e/2))^2 - (c0 + c2*(e/2))^2) := by
    have : 0 ≤ e * (D * ((c1 + c3*(e/2))^2 - (c0 + c2*(e/2))^2)) := by nlinarith [p1]
    exact nonneg_of_mul_nonneg_right this he
  have k2 : D * ((c1 + c3*(-(e/2)))^2 - (c0 + c2*(-(e/2)))^2) ≤ 0 := by
    have : 0 ≤ e * (-(D * ((c1 + c3*(-(e/2)))^2 - (c0 + c2*(-(e/2)))^2))) := by nlinarith [p2]
    have := nonneg_of_mul_nonneg_right this he; linarith
  simp only [g] at b1 b2
  have u1 : 0 ≤ D * (c1^2 - c0^2) := by
    by_contra hh; rw [not_le] at hh
    nlinarith [mul_pos_of_neg_of_neg (sub_neg.mpr hh) (show (-1:ℝ) < 0 by norm_num), mul_nonneg k1 (sq_nonneg (c1^2-c0^2)),
      mul_pos (neg_pos.mpr hh) b1]
  have u2 : D * (c1^2 - c0^2) ≤ 0 := by
    by_contra hh; rw [not_le] at hh
    nlinarith [mul_pos hh b2, mul_nonneg (neg_nonneg.mpr k2) (sq_nonneg (c1^2-c0^2))]
  have : D * (c1^2 - c0^2) = 0 := le_antisymm u2 u1
  rcases mul_eq_zero.mp this with h | h
  · exact h
  · exact absurd (by linarith) gen

/-! Model: real amplitudes of two bodies. Chances are squares, and the contact acts on the letters by the first pattern. -/
structure Amp where (a b c d : ℝ)
def cnot (s : Amp) : Amp := ⟨s.a, s.b, s.d, s.c⟩
def let_ (s : Amp) : Fin 10 → ℝ := ![s.a^2+s.b^2+s.c^2+s.d^2, s.a^2-s.b^2+s.c^2-s.d^2, 2*(s.a*s.b+s.c*s.d),
  s.a^2+s.b^2-s.c^2-s.d^2, s.a^2-s.b^2-s.c^2+s.d^2, 2*(s.a*s.b-s.c*s.d), 2*(s.a*s.c+s.b*s.d), 2*(s.a*s.c-s.b*s.d),
  2*(s.a*s.d+s.b*s.c), 2*(s.a*s.d-s.b*s.c)]
/-- letters ee ez ex ze zz zx xe xz xx j after the contact: ez↔zz, xe↔xx, xz↔j, the rest stays -/
theorem model_contact (s : Amp) : let_ (cnot s) = ![let_ s 0, let_ s 4, let_ s 2, let_ s 3, let_ s 1, let_ s 5, let_ s 8,
    let_ s 9, let_ s 6, let_ s 7] := by
  funext i; fin_cases i <;> simp [let_, cnot] <;> ring
/-- the chance of "yes along p, yes along q" computed from the nine table letters is a square -/
theorem model_chance (s : Amp) (p q r t : ℝ) :
    let u := let_ ⟨p*r, p*t, q*r, q*t⟩; let v := let_ s
    u 0*v 0 + u 1*v 1 + u 2*v 2 + u 3*v 3 + u 4*v 4 + u 5*v 5 + u 6*v 6 + u 7*v 7 + u 8*v 8
      = 4*(s.a*p*r + s.b*p*t + s.c*q*r + s.d*q*t)^2 := by
  simp [let_]; ring
#print axioms room
#print axioms no_table_world
#print axioms real1_twice
#print axioms growth
#print axioms whole_steps
#print axioms uncopied
#print axioms no_deviation
#print axioms model_contact
#print axioms model_chance
