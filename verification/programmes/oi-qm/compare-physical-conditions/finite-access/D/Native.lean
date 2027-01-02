import OIBridge.CellsTwo
import Hull

/- UNVERIFIED integration candidate. This is a conditional target.
Even successful elaboration requires a separate construction of Data.
This file is excluded from the standalone Std replay. -/
namespace NativeAccess
open OIBridge.Cells OIBridge.Cells.World
open Four
noncomputable section
variable {W : World} {Z : W.Labels}

abbrev Input (W : World) := {s : W.V // s ∈ W.K}
abbrev Question (W : World) := W.Read W.cell
abbrev Setting (H : Common W Z) :=
  (a : {a : W.V // W.Sharp a}) × Rec Z H.X a.val

def eval (e : Question W) (x : Input W) : ℝ := W.val e x.val
def ask (H : Common W Z) (c : Setting H) := H.X.e c.1.val
def output (H : Common W Z) (c : Setting H) (x : Input W) : W.P :=
  c.2.g (W.prod x.val c.2.r)
def jointAt (ef : Question W × Question W) (x : W.P) : ℝ :=
  W.val (W.joint ef.1 ef.2) x
def sep (W : World) : Set W.P :=
  convexHull ℝ {z : W.P | ∃ p ∈ W.K, ∃ q ∈ W.K, z = W.prod p q}

def Square (H : Common W Z) : Prop :=
  ∃ (c : Setting H) (ef : Question W × Question W) (w : Probes (Input W)) (l : Question W),
    Rank3 w (eval (ask H c)) (eval l) (fun x => jointAt ef (output H c x))

/-- The unresolved adapter has to supply actual model and hull laws.
    No arbitrary extra settings, substitute readouts or weaker fits. -/
structure Data (H : Common W Z) where
  M : Model ℝ (Input W) (Question W) (Setting H)
  T : ResponseHull.Test M W.P
  sharpEq : ∀ x, M.sharp x ↔ W.Sharp x.val
  readEq : ∀ l x, M.read l x = eval l x
  askEq : ∀ x, M.ask x = H.X.e x.val
  pole : ∀ c, (M.a c).val = c.1.val
  jointEq : ∀ c ef x, M.j c ef x = jointAt ef (output H c x)
  hullEq : ∀ x, T.sep x ↔ x ∈ sep W
  valEq : ∀ ef x, T.val ef x = jointAt ef x
  shape2 : Module.finrank ℝ W.V0 = 2 → ∃ u v, Plane M u v


variable {H : Common W Z} (D : Data H)

theorem center : Center D.M ⟨H.X.c,Exact.c_mem⟩ := by
  constructor
  · intro x hx
    rw [D.readEq,D.askEq]
    exact H.X.yes ((D.sharpEq x).mp hx)
  · intro x hx
    rw [D.readEq,D.askEq]
    change 2 * W.val (H.X.e x.val) H.X.c = 1
    rw [Exact.val_c (X:=H.X) ((D.sharpEq x).mp hx)]
    norm_num

theorem linkEq : ResponseHull.strong D.T ↔ StrongLink Z H.X := by
  simp only [ResponseHull.strong, ResponseHull.fits,D.sharpEq,D.hullEq,D.jointEq,D.valEq]
  constructor
  · rintro ⟨⟨a,G⟩,s,hs,hn⟩
    refine ⟨a.val,a.property,G,s.val,hs,?_⟩
    rintro ⟨m,hm,he⟩
    exact hn ⟨m,hm,fun t => he t.1 t.2⟩
  · rintro ⟨a,ha,G,s,hs,hn⟩
    refine ⟨⟨⟨a,ha⟩,G⟩,⟨s,hs.1⟩,hs,?_⟩
    rintro ⟨m,hm,he⟩
    exact hn ⟨m,hm,fun e f => he (e,f)⟩

theorem evenEq : Four.R5 D.M ↔ ThreeEven H.X := by
  have bias (x y : Input W) :
      Bias (D.M.read (D.M.ask x) y) ↔ |W.val (H.X.e x.val) y.val - 1/2| < 1/4 := by
    rw [D.readEq,D.askEq]
    unfold Bias eval
    rw [abs_lt]
    constructor <;> rintro ⟨h,k⟩ <;> constructor <;> linarith
  simp only [Four.R5, D.sharpEq,bias]
  constructor
  · rintro ⟨a,b,c,ha,hb,hc,h1,h2,h3,h4,h5,h6⟩
    refine ⟨![a.val,b.val,c.val],?_,?_⟩
    · intro i
      fin_cases i <;> assumption
    · intro i j h
      fin_cases i <;> fin_cases j <;> first | exact (h rfl).elim | assumption
  · rintro ⟨a,ha,h⟩
    exact ⟨⟨a 0,(ha 0).1⟩,⟨a 1,(ha 1).1⟩,⟨a 2,(ha 2).1⟩,ha 0,ha 1,ha 2,
      h 0 1 (by decide),h 0 2 (by decide),h 1 0 (by decide),h 1 2 (by decide),
      h 2 0 (by decide),h 2 1 (by decide)⟩

theorem axes3 (hs : StrongLink Z H.X) (dim : Module.finrank ℝ W.V0 = 3) :
    ThreeEven H.X := by
  have ex := exists_coord H.X (fun ha => (blank_everywhere H hs ha).choose) H.unlinked
  rw [dim] at ex
  obtain ⟨C⟩ := ex
  let a (i : Fin 3) := C.pt 1 (EuclideanSpace.single i 1)
  have ha (i : Fin 3) : W.Sharp (a i) := C.sharp_pt (by simp)
  refine ⟨a,ha,?_⟩
  intro i j hij
  rw [C.val_e (blank_everywhere H hs (ha i)).choose (ha i) H.unlinked, W.Ω_unit (ha j).1]
  simp [a,EuclideanSpace.inner_single_right, hij, Ne.symm hij] <;> norm_num

include D in
theorem viaData : Square H ↔ StrongLink Z H.X ∧ ThreeEven H.X := by
  have low : ResponseHull.strong D.T → ¬ R5 D.M → ∃ u v, Plane D.M u v := by
    intro hs no
    have link := (linkEq D).mp hs
    rcases two_or_three H link with h|h
    · exact D.shape2 h
    · exact (no ((evenEq D).mpr (axes3 (H:=H) link h))).elim
  have small : Four.Small D.M ↔ Square H := by
    have ep : ∀ c, p D.M c = eval (ask H c) := by
      intro c
      funext x
      rw [p,D.readEq,D.askEq,D.pole]
      rfl
    have er : ∀ l, D.M.read l = eval l := fun l => funext (D.readEq l)
    have ej : ∀ c ef, D.M.j c ef = fun x => jointAt ef (output H c x) :=
      fun c ef => funext (D.jointEq c ef)
    simp only [Four.Small,Square,ep,er,ej]
  rw [← small, (ResponseHull.bridge D.T (center D) low).1,linkEq D,evenEq D]
end
end NativeAccess
#print axioms NativeAccess.viaData
