import Mathlib
/-! Operational state spaces. `ι` = finitely many preparations (e.g. the contents of a room), all mixtures allowed,
`p t i` = chance of "yes" to question t. Two mixtures with the same chances are the same operational state. -/
open Finset Matrix
open scoped ComplexOrder MatrixOrder
namespace States
variable {ι T : Type} [Fintype ι] [DecidableEq ι]
structure Weight (l : ι → ℝ) : Prop where
  nn : ∀ i, 0 ≤ l i
  one : ∑ i, l i = 1
def SameStats (p : T → ι → ℝ) (l m : ι → ℝ) : Prop := ∀ t, ∑ i, l i * p t i = ∑ i, m i * p t i
/-- different mixtures are different states: the state space is a simplex with the preparations as corners -/
def Simplex (p : T → ι → ℝ) : Prop := ∀ l m, Weight l → Weight m → SameStats p l m → l = m
/-- any two preparations are told apart with certainty by some question (perhaps another one for each pair) -/
def Certain (p : T → ι → ℝ) : Prop := ∀ i j, i ≠ j → ∃ t, p t i = 1 ∧ p t j = 0

/-- one Hilbert-space description of all preparations and questions, in which one operational state has one density matrix -/
structure Quantum (p : T → ι → ℝ) (d : Type) [Fintype d] [DecidableEq d] where
  ρ : ι → Matrix d d ℂ
  E : T → Matrix d d ℂ
  ρpos : ∀ i, (ρ i).PosSemidef
  ρone : ∀ i, (ρ i).trace = 1
  Epos : ∀ t, (E t).PosSemidef
  Ele : ∀ t, (1 - E t).PosSemidef
  born : ∀ t i, (ρ i * E t).trace = (p t i : ℂ)
  states : ∀ l m, Weight l → Weight m → SameStats p l m → ∑ i, (l i : ℂ) • ρ i = ∑ i, (m i : ℂ) • ρ i
/-- the same with ordinary hidden values: a value space, a distribution per state, a chance of "yes" per value -/
structure Ordinary (p : T → ι → ℝ) (L : Type) [Fintype L] where
  μ : ι → L → ℝ
  ξ : T → L → ℝ
  μw : ∀ i, Weight (μ i)
  ξ0 : ∀ t x, 0 ≤ ξ t x
  ξ1 : ∀ t x, ξ t x ≤ 1
  born : ∀ t i, ∑ x, μ i x * ξ t x = p t i
  states : ∀ l m, Weight l → Weight m → SameStats p l m → ∀ x, ∑ i, l i * μ i x = ∑ i, m i * μ i x

lemma mul_zero_of_trace {d : Type} [Fintype d] [DecidableEq d] {A B : Matrix d d ℂ} (hA : A.PosSemidef) (hB : B.PosSemidef)
    (h : (A * B).trace = 0) : A * B = 0 := by
  obtain ⟨X, rfl⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hA.nonneg
  obtain ⟨Y, rfl⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hB.nonneg
  simp only [star_eq_conjTranspose] at h ⊢
  have k : X * Yᴴ = 0 := by
    rw [← trace_conjTranspose_mul_self_eq_zero_iff, conjTranspose_mul, conjTranspose_conjTranspose]
    rw [← h, show Y * Xᴴ * (X * Yᴴ) = Y * (Xᴴ * X * Yᴴ) by simp only [Matrix.mul_assoc], trace_mul_comm]
    simp only [Matrix.mul_assoc]
  rw [show Xᴴ * X * (Yᴴ * Y) = Xᴴ * (X * Yᴴ) * Y by simp only [Matrix.mul_assoc], k]; simp

omit [DecidableEq ι] in
/-- **Certain questions leave no room between classical and non-quantum.** -/
theorem quantum_simplex {p : T → ι → ℝ} (c : Certain p) {d : Type} [Fintype d] [DecidableEq d] (q : Quantum p d) : Simplex p := by
  have orth : ∀ i j, i ≠ j → q.ρ j * q.ρ i = 0 := by
    intro i j n
    obtain ⟨t, h1, h0⟩ := c i j n
    have a : q.ρ j * q.E t = 0 := mul_zero_of_trace (q.ρpos j) (q.Epos t) (by rw [q.born, h0]; simp)
    have b : (1 - q.E t) * q.ρ i = 0 := mul_zero_of_trace (q.Ele t) (q.ρpos i) (by
      rw [trace_mul_comm, Matrix.mul_sub, trace_sub, Matrix.mul_one, q.born, h1, q.ρone]; simp)
    calc q.ρ j * q.ρ i = q.ρ j * q.E t * q.ρ i + q.ρ j * ((1 - q.E t) * q.ρ i) := by
          rw [Matrix.sub_mul, Matrix.mul_sub, Matrix.one_mul, Matrix.mul_assoc]; abel
      _ = 0 := by rw [a, b]; simp
  intro l m hl hm s
  funext k
  have e := congrArg (fun M => (q.ρ k * M).trace) (q.states l m hl hm s)
  have r : ∀ l : ι → ℝ, (q.ρ k * ∑ i, (l i : ℂ) • q.ρ i).trace = l k * (q.ρ k * q.ρ k).trace := by
    intro l
    rw [Matrix.mul_sum, Finset.sum_eq_single k]
    · simp
    · intro i _ n; rw [Matrix.mul_smul, orth i k n, smul_zero]
    · simp
  simp only [r] at e
  have nz : (q.ρ k * q.ρ k).trace ≠ 0 := by
    intro z
    have h := (q.ρpos k).isHermitian
    have : (q.ρ k)ᴴ * q.ρ k = q.ρ k * q.ρ k := by rw [h.eq]
    rw [← this, trace_conjTranspose_mul_self_eq_zero_iff] at z
    have := q.ρone k; rw [z] at this; simp at this
  exact_mod_cast mul_right_cancel₀ nz e

omit [DecidableEq ι] in
theorem ordinary_simplex {p : T → ι → ℝ} (c : Certain p) {L : Type} [Fintype L] (q : Ordinary p L) : Simplex p := by
  classical
  -- where a value occurs, a surely answered question is answered so
  have disj : ∀ i j x, i ≠ j → q.μ i x ≠ 0 → q.μ j x = 0 := by
    intro i j x n hx
    obtain ⟨t, h1, h0⟩ := c i j n
    have z : ∑ x, q.μ i x * (1 - q.ξ t x) = 0 := by
      simp only [mul_sub, mul_one, sum_sub_distrib, q.born, (q.μw i).one, h1, sub_self]
    have z1 := (sum_eq_zero_iff_of_nonneg fun x _ => mul_nonneg ((q.μw i).nn x) (sub_nonneg.2 (q.ξ1 t x))).1 z x (mem_univ x)
    have z2 := (sum_eq_zero_iff_of_nonneg fun x _ => mul_nonneg ((q.μw j).nn x) (q.ξ0 t x)).1 ((q.born t j).trans h0) x (mem_univ x)
    have : q.ξ t x = 1 := by rcases mul_eq_zero.1 z1 with a | a; exact absurd a hx; linarith
    simpa [this] using z2
  intro l m hl hm s
  funext k
  obtain ⟨x, hx⟩ : ∃ x, q.μ k x ≠ 0 := by
    by_contra h; push Not at h
    have := (q.μw k).one; simp [h] at this
  have e := q.states l m hl hm s x
  rw [Finset.sum_eq_single k (fun i _ n => by rw [disj k i x (Ne.symm n) hx, mul_zero]) (by simp),
    Finset.sum_eq_single k (fun i _ n => by rw [disj k i x (Ne.symm n) hx, mul_zero]) (by simp)] at e
  exact mul_right_cancel₀ hx e

/-- the converse: a simplex is ordinary … -/
theorem simplex_ordinary {p : T → ι → ℝ} (h0 : ∀ t i, 0 ≤ p t i) (h1 : ∀ t i, p t i ≤ 1) (s : Simplex p) :
    Nonempty (Ordinary p ι) :=
  ⟨{ μ := fun i x => if x = i then 1 else 0, ξ := p, ξ0 := h0, ξ1 := h1
     μw := fun i => ⟨fun x => by split_ifs <;> norm_num, by simp⟩
     born := fun t i => by simp
     states := fun l m hl hm e x => by rw [s l m hl hm e] }⟩
/-- … and has a (diagonal) quantum description -/
theorem simplex_quantum {p : T → ι → ℝ} (h0 : ∀ t i, 0 ≤ p t i) (h1 : ∀ t i, p t i ≤ 1) (s : Simplex p) :
    Nonempty (Quantum p ι) :=
  ⟨{ ρ := fun i => diagonal fun x => if x = i then 1 else 0
     E := fun t => diagonal fun x => (p t x : ℂ)
     ρpos := fun i => PosSemidef.diagonal fun x => by dsimp; split_ifs <;> simp
     ρone := fun i => by simp [trace_diagonal]
     Epos := fun t => PosSemidef.diagonal fun x => by dsimp; exact_mod_cast h0 t x
     Ele := fun t => by
       have e : (1 : Matrix ι ι ℂ) - diagonal (fun x => (p t x : ℂ)) = diagonal fun x => ((1 - p t x : ℝ) : ℂ) := by
         rw [← diagonal_one, diagonal_sub]; congr 1; funext x; push_cast; rfl
       rw [e]; exact PosSemidef.diagonal fun x => by dsimp; exact_mod_cast sub_nonneg.2 (h1 t x)
     born := fun t i => by simp [diagonal_mul_diagonal, trace_diagonal]
     states := fun l m hl hm e => by rw [s l m hl hm e] }⟩

/-- **Main statement.** If any two preparations are told apart with certainty by some question, then: simplex, ordinary, and
quantum-representable are the same. -/
theorem three_in_one {p : T → ι → ℝ} (h0 : ∀ t i, 0 ≤ p t i) (h1 : ∀ t i, p t i ≤ 1) (c : Certain p) :
    (Simplex p ↔ Nonempty (Ordinary p ι)) ∧ (Simplex p ↔ Nonempty (Quantum p ι)) ∧
    ∀ (d : Type) [Fintype d] [DecidableEq d], Nonempty (Quantum p d) → Simplex p :=
  ⟨⟨simplex_ordinary h0 h1, fun ⟨q⟩ => ordinary_simplex c q⟩, ⟨simplex_quantum h0 h1, fun ⟨q⟩ => quantum_simplex c q⟩,
   fun _ _ _ ⟨q⟩ => quantum_simplex c q⟩

/-! ### One experiment that refines all others -/
omit [DecidableEq ι] in
/-- if one experiment `e` (noise allowed) refines all questions, and its own answers are among the questions, then its records
are an ordinary hidden value; no demand on certainty -/
theorem refiner_ordinary {X : Type} [Fintype X] (p : T → ι → ℝ) (e : ι → X → ℝ) (w : ∀ i, Weight (e i)) (h : T → X → ℝ)
    (h0 : ∀ t x, 0 ≤ h t x) (h1 : ∀ t x, h t x ≤ 1) (post : ∀ t i, ∑ x, e i x * h t x = p t i)
    (own : ∀ x, ∃ t, ∀ i, p t i = e i x) : Nonempty (Ordinary p X) :=
  ⟨{ μ := e, ξ := h, μw := w, ξ0 := h0, ξ1 := h1, born := post
     states := fun l m _ _ s x => by obtain ⟨t, k⟩ := own x; simpa [k] using s t }⟩
/-- a definite experiment that tells all preparations apart gives a simplex -/
theorem definite_refiner_simplex {X : Type} [DecidableEq X] (p : T → ι → ℝ) (e : ι → X) (inj : Function.Injective e)
    (own : ∀ x, ∃ t, ∀ i, p t i = if e i = x then 1 else 0) : Simplex p := by
  intro l m _ _ s; funext k
  obtain ⟨t, h⟩ := own (e k)
  have := s t
  simpa [h, inj.eq_iff] using this

/-! ### Smallest examples -/
/-- three contents: two questions, each singles one out. A simplex, although no single question tells all apart -/
def tri : Bool → Fin 3 → ℝ := fun t i => if (if t then i = 0 else i = 2) then 1 else 0
theorem tri_simplex : Simplex tri ∧ ¬ ∃ t, Function.Injective (tri t) := by
  constructor
  · intro l m hl hm s
    have a := s true; have b := s false; have c := hl.one; have d := hm.one
    simp [tri, Fin.sum_univ_three] at a b c d
    funext i; fin_cases i <;> simp <;> linarith
  · rintro ⟨t, h⟩
    cases t
    · exact absurd (h (a₁ := 0) (a₂ := 1) (by simp [tri])) (by decide)
    · exact absurd (h (a₁ := 1) (a₂ := 2) (by simp [tri])) (by decide)
/-- with definite questions, three contents that can be told apart always give a simplex -/
theorem three_contents (p : T → Fin 3 → ℝ) (c : Certain p) (def_ : ∀ t i, p t i = 0 ∨ p t i = 1) : Simplex p := by
  intro l m hl hm s
  have o := hl.one; have o' := hm.one
  simp only [Fin.sum_univ_three] at o o'
  have key : ∀ t, (l 0 - m 0) * p t 0 + (l 1 - m 1) * p t 1 + (l 2 - m 2) * p t 2 = 0 := by
    intro t; have := s t; simp only [Fin.sum_univ_three] at this; linarith
  obtain ⟨t, a1, a2⟩ := c 0 1 (by decide)
  obtain ⟨u, b1, b2⟩ := c 0 2 (by decide)
  obtain ⟨v, c1, c2⟩ := c 1 2 (by decide)
  have kt := key t; have ku := key u; have kv := key v
  rw [a1, a2] at kt; rw [b1, b2] at ku; rw [c1, c2] at kv
  have : l 0 = m 0 ∧ l 1 = m 1 ∧ l 2 = m 2 := by
    rcases def_ t 2 with h | h <;> rcases def_ u 1 with k | k <;> rcases def_ v 0 with r | r <;> rw [h] at kt <;> rw [k] at ku <;>
      rw [r] at kv <;> refine ⟨?_, ?_, ?_⟩ <;> linarith
  funext i; fin_cases i
  · exact this.1
  · exact this.2.1
  · exact this.2.2
/-- four contents (x,p), one of the two questions x, p per run -/
def sq : Bool → Bool × Bool → ℝ := fun t i => if (if t then i.1 else i.2) then 1 else 0
theorem sq_certain_flip : ∀ i j : Bool × Bool, i ≠ j → ∃ t, sq t i ≠ sq t j := by
  rintro ⟨a, b⟩ ⟨c, d⟩ h
  by_cases k : a = c
  · refine ⟨false, ?_⟩; subst k; revert h; cases b <;> cases d <;> simp [sq]
  · refine ⟨true, ?_⟩; revert k; cases a <;> cases c <;> simp [sq]
/-- the same with "no" counted as an answer as well -/
def sq2 : Bool × Bool → Bool × Bool → ℝ := fun t i => if t.2 then sq t.1 i else 1 - sq t.1 i
theorem square_not_quantum : ¬ Simplex sq2 ∧ (∀ (d : Type) [Fintype d] [DecidableEq d], IsEmpty (Quantum sq2 d)) ∧
    ∀ (L : Type) [Fintype L], IsEmpty (Ordinary sq2 L) := by
  have c : Certain sq2 := by
    intro i j h
    obtain ⟨t, k⟩ := sq_certain_flip i j h
    have v : ∀ i, sq t i = 0 ∨ sq t i = 1 := fun i => by unfold sq; split_ifs <;> simp
    rcases v i with a | a <;> rcases v j with b | b
    · exact absurd (a.trans b.symm) k
    · exact ⟨(t, false), by simp [sq2, a], by simp [sq2, b]⟩
    · exact ⟨(t, true), by simp [sq2, a], by simp [sq2, b]⟩
    · exact absurd (a.trans b.symm) k
  have n : ¬ Simplex sq2 := by
    intro s
    have := s (fun i => if i.1 = i.2 then 1/2 else 0) (fun i => if i.1 = i.2 then 0 else 1/2)
      ⟨fun i => by split_ifs <;> norm_num, by simp [Fintype.sum_prod_type]⟩
      ⟨fun i => by split_ifs <;> norm_num, by simp [Fintype.sum_prod_type]; norm_num⟩ (by
        rintro ⟨a, b⟩; cases a <;> cases b <;> simp [sq2, sq, Fintype.sum_prod_type])
    have := congrFun this (true, true)
    norm_num at this
  exact ⟨n, fun d _ _ => ⟨fun q => n (quantum_simplex c q)⟩, fun L _ => ⟨fun q => n (ordinary_simplex c q)⟩⟩
end States
#print axioms States.three_in_one
#print axioms States.refiner_ordinary
#print axioms States.definite_refiner_simplex
#print axioms States.tri_simplex
#print axioms States.three_contents
#print axioms States.square_not_quantum
