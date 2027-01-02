import Final
import OIBridge.CellsLinksModel
/-! Independent checks of `native`. 1. The statement again, with the native definitions of `OIBridge` and
Mathlib only: none of the auxiliary definitions of the adapter occurs in it. 2. The interface `Common` is inhabited. -/
open OIBridge.Cells OIBridge.Cells.World OIBridge.Cells.Qu
noncomputable section

/-- **The square test in plain words.** One sharp question `a`, one contact `G` that records it and can be undone, its
fixed start `G.r`, one pair of output readings `e`, `f`, one further direct reading `l`, and four preparations `x 0 … x 3`.
Three numbers are taken on each: the chance of `a`, the chance of `l`, the joint chance of `e` and `f` after the contact.
Their changes against `x 0` are three independent rows. -/
def PlainSquare {W : World} {Z : W.Labels} (X : W.Exact) : Prop :=
  ∃ a, W.Sharp a ∧ ∃ G : Rec Z X a, ∃ e f l : W.Read W.cell, ∃ x : Fin 4 → W.V, (∀ i, x i ∈ W.K) ∧
    LinearIndependent ℝ ![
      fun i : Fin 3 => W.val (X.e a) (x i.succ) - W.val (X.e a) (x 0),
      fun i : Fin 3 => W.val l (x i.succ) - W.val l (x 0),
      fun i : Fin 3 => W.val (W.joint e f) (G.g (W.prod (x i.succ) G.r)) - W.val (W.joint e f) (G.g (W.prod (x 0) G.r))]

theorem rank3_iff {S V : Type} (v : S → V) (w : Four.Probes S) (f g h : V → ℝ) (x : Fin 4 → V)
    (e0 : x 0 = v w.o) (e1 : x 1 = v w.a) (e2 : x 2 = v w.b) (e3 : x 3 = v w.c) :
    Four.Rank3 w (fun s => f (v s)) (fun s => g (v s)) (fun s => h (v s)) ↔ LinearIndependent ℝ ![fun i : Fin 3 => f (x i.succ) - f (x 0),
      fun i : Fin 3 => g (x i.succ) - g (x 0), fun i : Fin 3 => h (x i.succ) - h (x 0)] := by
  have s0 : x (Fin.succ 0) = v w.a := e1
  have s1 : x (Fin.succ 1) = v w.b := e2
  have s2 : x (Fin.succ 2) = v w.c := e3
  rw [Fintype.linearIndependent_iff]
  constructor
  · intro H c hc
    have k := fun i => congrFun hc i
    simp only [Fin.sum_univ_three, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val] at k
    have k0 := k 0; have k1 := k 1; have k2 := k 2
    rw [s0, e0] at k0; rw [s1, e0] at k1; rw [s2, e0] at k2
    have := H (c 0) (c 1) (c 2) ⟨by linarith, by linarith, by linarith⟩
    intro i; fin_cases i
    exacts [this.1, this.2.1, this.2.2]
  · intro H a b c ⟨h1, h2, h3⟩
    have := H ![a, b, c] (by
      funext i
      simp only [Fin.sum_univ_three, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val]
      fin_cases i
      · change a * (f (x (Fin.succ 0)) - f (x 0)) + b * (g (x (Fin.succ 0)) - g (x 0)) + c * (h (x (Fin.succ 0)) - h (x 0)) = 0
        rw [s0, e0]; linarith
      · change a * (f (x (Fin.succ 1)) - f (x 0)) + b * (g (x (Fin.succ 1)) - g (x 0)) + c * (h (x (Fin.succ 1)) - h (x 0)) = 0
        rw [s1, e0]; linarith
      · change a * (f (x (Fin.succ 2)) - f (x 0)) + b * (g (x (Fin.succ 2)) - g (x 0)) + c * (h (x (Fin.succ 2)) - h (x 0)) = 0
        rw [s2, e0]; linarith)
    exact ⟨this 0, this 1, this 2⟩

theorem square_plain {W : World} {Z : W.Labels} (H : Common W Z) :
    NativeAccess.Square H ↔ PlainSquare (Z := Z) H.X := by
  constructor
  · rintro ⟨⟨⟨a, ha⟩, G⟩, ⟨e, f⟩, w, l, h⟩
    refine ⟨a, ha, G, e, f, l, ![w.o.1, w.a.1, w.b.1, w.c.1], ?_, ?_⟩
    · intro i; fin_cases i
      exacts [w.o.2, w.a.2, w.b.2, w.c.2]
    · exact (rank3_iff (fun s : NativeAccess.Input W => s.1) w (fun s => W.val (H.X.e a) s) (fun s => W.val l s)
        (fun s => W.val (W.joint e f) (G.g (W.prod s G.r))) ![w.o.1, w.a.1, w.b.1, w.c.1] rfl rfl rfl rfl).1 h
  · rintro ⟨a, ha, G, e, f, l, x, hx, h⟩
    exact ⟨⟨⟨a, ha⟩, G⟩, (e, f), ⟨⟨x 0, hx 0⟩, ⟨x 1, hx 1⟩, ⟨x 2, hx 2⟩, ⟨x 3, hx 3⟩⟩, l,
      (rank3_iff (fun s : NativeAccess.Input W => s.1) _ (fun s => W.val (H.X.e a) s) (fun s => W.val l s)
        (fun s => W.val (W.joint e f) (G.g (W.prod s G.r))) x rfl rfl rfl rfl).2 h⟩

/-- **The verified statement in native terms alone.** -/
theorem native_plain {W : World} {Z : W.Labels} (H : Common W Z) :
    PlainSquare (Z := Z) H.X ↔ StrongLink Z H.X ∧ ThreeEven H.X := (square_plain H).symm.trans (native H)

/-- **Not empty.** The quantum-bit world of `OIBridge` (density matrices) has the common ground … -/
theorem common_inhabited : ∃ (W : World) (Z : W.Labels), Nonempty (Common W Z) := ⟨QW, labels, ⟨common⟩⟩
/-- … and there both sides hold. -/
theorem square_in_qubits : NativeAccess.Square common ∧ StrongLink labels common.X ∧ ThreeEven common.X :=
  ⟨(native common).2 ⟨strong, three_even⟩, strong, three_even⟩
/-- the outstanding argument of the earlier adapter, for that world -/
example : NativeAccess.Data common := NativeAccess.data common
end
