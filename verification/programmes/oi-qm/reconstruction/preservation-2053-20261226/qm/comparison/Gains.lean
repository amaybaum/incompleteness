import JointRange
open Std Lean.Grind Lean.Grind.OrderedRing Overlap JointRange
namespace Gains
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] [DecidableLE R]

def cx (r : Row R) := 2*r.x - r.mass
def cy (r : Row R) := 2*r.y - r.mass

-- One sign per remote transcript. Identical rows may use different signs.
inductive scores : Table R → R → R → Prop
| nil : scores [] 0 0
| pos {r : Row R} {c : Table R} {x y : R} :
    scores c x y → scores (r::c) (cx r+x) (cy r+y)
| neg {r : Row R} {c : Table R} {x y : R} :
    scores c x y → scores (r::c) (-cx r+x) (-cy r+y)

def adjust (h u v : R) (r : Row R) : Row R :=
  ⟨r.mass, h*(r.mass+u*cx r), h*(r.mass+v*cy r)⟩

def applyMenu (h u v : R) (cs : List (Table R)) :=
  cs.map (List.map (adjust h u v))

omit [DecidableLE R] in
theorem survives {h u v : R} (half : h+h=1)
    (hu : 0 ≤ u ∧ u ≤ 1) (hv : 0 ≤ v ∧ v ≤ 1)
    {r : Row R} (hr : good r) : good (adjust h u v r) := by
  have mono : ∀ m a t : R, 0 ≤ a → a ≤ m → 0 ≤ t ∧ t ≤ 1 →
      0 ≤ h*(m+t*(2*a-m)) ∧ h*(m+t*(2*a-m)) ≤ m := by
    intro m a t ha ham ht
    have p := mul_le_mul_of_nonneg_left (show -m ≤ 2*a-m by grind) ht.1
    have q := mul_le_mul_of_nonneg_left (show 2*a-m ≤ m by grind) ht.1
    have s := mul_le_mul_of_nonneg_right ht.2 (show 0 ≤ m by grind)
    have f : 2*(h*(m+t*(2*a-m))) = m+t*(2*a-m) := by grind
    grind
  exact ⟨(mono r.mass r.x u hr.1 hr.2.1 hu).1,(mono r.mass r.x u hr.1 hr.2.1 hu).2,
     mono r.mass r.y v hr.2.2.1 hr.2.2.2 hv⟩

omit [DecidableLE R] in
theorem scaled (h u v : R) (c : Table R) :
    total Row.mass (c.map (adjust h u v)) = total Row.mass c ∧
    total Row.x (c.map (adjust h u v)) =
        h*(total Row.mass c+u*(2*total Row.x c-total Row.mass c)) ∧
    total Row.y (c.map (adjust h u v)) =
        h*(total Row.mass c+v*(2*total Row.y c-total Row.mass c)) := by
  induction c with
  | nil => simp only [List.map,total]; grind
  | cons r c ih =>
    simp only [List.map_cons,total]
    rw [ih.1,ih.2.1,ih.2.2]
    simp only [adjust,cx,cy]
    grind

omit [DecidableLE R] in
theorem readyScaled {h u v x y : R} (half : h+h=1)
    (hu : 0 ≤ u ∧ u ≤ 1) (hv : 0 ≤ v ∧ v ≤ 1)
    {cs : List (Table R)} (ok : common cs x y) :
    common (applyMenu h u v cs) (h*(1+u*(2*x-1))) (h*(1+v*(2*y-1))) := by
  intro c hc
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hc
  obtain ⟨m,i,j,k⟩ := ok b hb
  refine ⟨?_,?_⟩
  · intro r hr
    obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hr
    exact survives half hu hv (m s hs)
  · rw [(scaled h u v b).1,(scaled h u v b).2.1,(scaled h u v b).2.2,i,j,k]
    simp

def norm (p q : R) (r : Row R) := mag (p*cx r+q*cy r)

theorem support {c : Table R} {x y : R} (s : scores c x y) (p q : R) :
    p*x+q*y ≤ total (norm p q) c := by
  induction s with
  | nil => simp only [total]; grind
  | @pos r c x y _ ih =>
    rw [total]
    have l : p*cx r+q*cy r ≤ norm p q r := by unfold norm mag; split <;> grind
    grind
  | @neg r c x y _ ih =>
    rw [total]
    have l : -(p*cx r+q*cy r) ≤ norm p q r := by unfold norm mag; split <;> grind
    grind

theorem attains (c : Table R) (p q : R) :
    ∃ x y, scores c x y ∧ p*x+q*y = total (norm p q) c := by
  induction c with
  | nil => exact ⟨0,0,.nil,by rw [total]; grind⟩
  | cons r c ih =>
    obtain ⟨x,y,s,e⟩ := ih
    by_cases w : p*cx r+q*cy r ≤ 0
    · exact ⟨_,_,.neg s,by rw [total, norm, mag, if_pos w]; grind⟩
    · exact ⟨_,_,.pos s,by rw [total, norm, mag, if_neg w]; grind⟩

theorem twice (x y : R) (k : 2*x=y) : 2*mag x = mag y := by
  unfold mag
  split <;> split <;> grind

theorem signedContrasts {h : R} (half : h+h=1) (c : Table R) (u v : R) :
    2 * total align (c.map (adjust h u v)) = total (norm u v) c ∧
    2 * total oppose (c.map (adjust h u v)) = total (norm u (-v)) c := by
  induction c with
  | nil => simp only [List.map,total]; grind
  | cons r c ih =>
    have h₁ : 2*align (adjust h u v r) = norm u v r := by
      apply twice
      simp only [adjust]
      grind
    have h₂ : 2*oppose (adjust h u v r) = norm u (-v) r := by
      apply twice
      simp only [adjust]
      grind
    simp only [List.map_cons,total]
    grind

def bell (cs : List (Table R)) (u v d : R) :=
  ∀ c ∈ cs, ∀ b ∈ cs, ∀ i j k l, scores c i j → scores b k l →
    u*(i+k)+v*(j-l) ≤ 2+4*d

theorem weighted_iff {cs : List (Table R)} {x y h u v d : R} (ok : common cs x y)
    (half : h+h=1) (hu : 0 ≤ u ∧ u ≤ 1) (hv : 0 ≤ v ∧ v ≤ 1) (hd : 0 ≤ d) :
    extension (applyMenu h u v cs) (h*(1+u*(2*x-1))) (h*(1+v*(2*y-1))) d ↔
    bell cs u v d := by
  rw [joint_iff (readyScaled half hu hv ok) hd]
  constructor
  · intro e c hc b hb i j k l w a
    have h₁ := (signedContrasts half c u v).1
    have h₂ := (signedContrasts half b u v).2
    have s₁ := support w u v
    have s₂ := support a u (-v)
    have t := e _ (List.mem_map_of_mem hc) _ (List.mem_map_of_mem hb)
    grind
  · intro h₀ C hC B hB
    obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hC
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hB
    obtain ⟨i,j,w,y₁⟩ := attains c u v
    obtain ⟨k,l,a,y₂⟩ := attains b u (-v)
    have h₁ := (signedContrasts half c u v).1
    have h₂ := (signedContrasts half b u v).2
    have t := h₀ c hc b hb i j k l w a
    grind

end Gains
