import Mixed
/-! Stress tests at the grammar boundary. The second X output would fix
x₂−x₁ and y₂ if it were reused for a conjugate reading. No legal two-input
split mask has that event, even if all rows and outputs can be changed. -/
open Lean.Grind Std Join T9 T9Node T9Mask T9Circuit T9Compile T9Bridge
namespace T9Reuse

theorem must_x (m : Mark) (z : Z) (base : m.pass 0 0 = true)
    (fail : ¬ m.pass z 0 = true) : m = .x 0 ∧ z ≠ 0 := by
  cases m <;> simp [Mark.pass] at * <;> grind

theorem must_y (m : Mark) (u v : Z) (base : m.pass 0 0 = true)
    (free : m.pass 0 u = true) (fail : ¬ m.pass 0 v = true) :
    m = .y 0 ∧ u = 0 ∧ v ≠ 0 := by
  cases m <;> simp [Mark.pass] at * <;> grind

abbrev first : Ix two := .inl ()
abbrev second : Ix two := .inr ()

theorem coord {b : Layout} (g : Mat two b) (x y : Z) (i : Ix b) :
    get b (applyMat two b g (x,y)) i = g i first * x + g i second * y := by
  rw [applyMat,get_pack]
  rfl

theorem illegal {b : Layout} (g h : Mat two b) (m : Mask b)
    (valid : InverseTranspose two b g h) :
    ¬ ∀ x y : Vec two, meets b m (applyMat two b g x) (applyMat two b h y) = true ↔
        (T9Node.X.g x).2 = 0 ∧ (T9Node.X.h y).2 = 0 := by
  intro eq
  have test (a c d e : Z) :
      (∀ i : Ix b, (marker b m i).pass (g i first * a + g i second * c)
        (h i first * d + h i second * e) = true) ↔ c-a=0 ∧ e=0 := by
    have k := eq (a,c) (d,e)
    rw [meets_iff] at k
    have e1 : (∀ i : Ix b, (marker b m i).pass (g i first * a + g i second * c)
        (h i first * d + h i second * e) = true) ↔
        ∀ i : Ix b, (marker b m i).pass (get b (applyMat two b g (a,c)) i)
          (get b (applyMat two b h (d,e)) i) = true := by
      apply forall_congr'
      intro i
      rw [← coord g a c i,← coord h d e i]
    exact e1.trans k
  have z : ∀ a b : Z, a*0 + b*0 = 0 := by decide
  have l : ∀ a b : Z, a*1 + b*0 = a := by decide
  have r : ∀ a b : Z, a*0 + b*1 = b := by decide
  have base := (test 0 0 0 0).mpr (by decide)
  have free := (test 0 0 1 0).mpr (by decide)
  have badx := mt (test 0 1 0 0).mp (by decide)
  have bady := mt (test 0 0 0 1).mp (by decide)
  simp only [z,l,r] at base free badx bady
  obtain ⟨i,hi⟩ := Classical.not_forall.mp badx
  obtain ⟨j,hj⟩ := Classical.not_forall.mp bady
  obtain ⟨mi,ni⟩ := must_x _ _ (base i) hi
  obtain ⟨mj,uj,nj⟩ := must_y _ _ _ (base j) (free j) hj
  have orth := (valid.2.1 i j).trans (kron_ne b i j (disjoint m i j 0 0 mi mj))
  change g i first * h j first + g i second * h j second = 0 at orth
  rw [uj] at orth
  have obstruct : ∀ a b c : Z, b ≠ 0 → c ≠ 0 → a*0 + b*c ≠ 0 := by decide
  exact obstruct _ _ _ ni nj orth

variable {R : Type} [Field R]

theorem one_wire (w : Tab R) (i : Z) :
    let f := atom.seal (.x i)
    InverseTranspose .single f.out f.p.G f.p.H ∧
    fibre (.leaf w) f.out f.p.G f.p.H f.tests = sum3 (w i) ∧
    ∀ x y, projected (.leaf w) atom x y = w x y := by
  refine ⟨one.valid,?_,(atom_ok w).cell⟩
  change cost (.leaf w) (atom.seal (.x i)) = _
  refine (cost_seal (.leaf w) atom (.x i)).trans ?_
  refine (atom_ok w (fun a b => keep ((Mark.x i).pass a b) 1)).trans ?_
  simp only [keep_x]
  exact T9Local.pickX w i

theorem strict (w : Tab R) (i : Z) :
    let f := atom.seal (.x i)
    InverseTranspose .single f.out f.p.G f.p.H ∧
    ¬ Records.Raw (fun u => u=w) (fibre (.leaf w) f.out f.p.G f.p.H f.tests) [w] :=
  ⟨one.valid,no_unary w⟩

end T9Reuse
