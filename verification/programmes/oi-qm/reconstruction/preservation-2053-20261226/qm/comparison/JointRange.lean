import RemoteRows
open Std Lean.Grind Lean.Grind.OrderedRing Overlap
namespace JointRange
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] [DecidableLE R]

abbrev Table (R : Type) := List (Row R)

def ready (c : Table R) := ∀ r ∈ c, good r

def total (f : Row R → R) : Table R → R
  | [] => 0
  | r::t => f r + total f t

def fits : Table R → R → Prop
  | [], z => z = 0
  | r::c, z => ∃ w q, cells r w ∧ fits c q ∧ w+q=z

theorem limits {c : Table R} (h : ready c) : total low c ≤ total high c := by
  induction c with
  | nil => simp [total]
  | cons r c ih =>
    have p := cellExists r (h r (by simp))
    have q := ih (fun v hv => h v (by simp [hv]))
    simp only [total]
    grind

theorem allocation {c : Table R} (h : ready c) (z : R) :
    fits c z ↔ total low c ≤ z ∧ z ≤ total high c := by
  induction c generalizing z with
  | nil =>
    simp only [fits,total]
    grind
  | cons r c ih =>
    have h' : ready c := fun v hv => h v (by simp [hv])
    have p := cellExists r (h r (by simp))
    simp only [fits,total,cellRange,ih h']
    exact sumInterval _ _ _ _ _ p (limits h')

def mag (x : R) := if x ≤ 0 then -x else x

def align (r : Row R) := mag (r.x+r.y-r.mass)
def oppose (r : Row R) := mag (r.x-r.y)

theorem parts (c : Table R) :
    total align c = 2 * total low c - total Row.x c - total Row.y c + total Row.mass c ∧
    total oppose c = total Row.x c + total Row.y c - 2 * total high c := by
  induction c with
  | nil => simp only [total]; grind
  | cons r c ih =>
    simp only [total]
    have h : align r = 2 * low r - r.x - r.y + r.mass := by
      unfold align mag low
      split <;> split <;> grind
    have k : oppose r = r.x + r.y - 2 * high r := by
      unfold oppose mag high
      split <;> split <;> grind
    grind

theorem peak (f : Table R → R) (cs : List (Table R)) (h : cs ≠ []) :
    ∃ p ∈ cs, ∀ c ∈ cs, f c ≤ f p := by
  induction cs with
  | nil => contradiction
  | cons a l ih =>
    by_cases k : l = []
    · subst l
      exact ⟨a,by simp,by simp⟩
    obtain ⟨p,hp,hm⟩ := ih k
    by_cases z : f a ≤ f p
    · refine ⟨p,by simp [hp],?_⟩
      intro c hc
      rcases List.mem_cons.mp hc with rfl | u
      · exact z
      · exact hm c u
    · refine ⟨a,by simp,?_⟩
      intro c hc
      rcases List.mem_cons.mp hc with rfl | u
      · simp
      · have := hm c u
        grind

def common (cs : List (Table R)) (x y : R) :=
  ∀ c ∈ cs, ready c ∧ total Row.mass c = 1 ∧ total Row.x c = x ∧ total Row.y c = y

-- Twice TV of the four output masses for given plus marginals.
def diff (x y z w : R) := mag (z-w) + mag ((x-z)-(x-w)) +
              mag ((y-z)-(y-w)) + mag ((1-x-y+z)-(1-x-y+w))

theorem variation (x y z w d : R) :
    diff x y z w ≤ 4*d ↔ (z ≤ w+d ∧ w ≤ z+d) := by
  have h₀ : (x-z)-(x-w) = w-z := by grind
  have h₁ : (y-z)-(y-w) = w-z := by grind
  have h₂ : (1-x-y+z)-(1-x-y+w) = z-w := by grind
  unfold diff
  rw [h₀,h₁,h₂]
  unfold mag
  split <;> split <;> grind

def extension (cs : List (Table R)) (x y d : R) :=
  ∃ z : Table R → R, (∀ c ∈ cs, fits c (z c)) ∧
    ∀ c ∈ cs, ∀ b ∈ cs, diff x y (z c) (z b) ≤ 4*d

theorem joint_iff {cs : List (Table R)} {x y d : R}
    (h : common cs x y) (hd : 0 ≤ d) :
    extension cs x y d ↔ ∀ c ∈ cs, ∀ b ∈ cs, total align c + total oppose b ≤ 1+2*d := by
  have eq : ∀ c ∈ cs, ∀ b ∈ cs, total align c + total oppose b ≤ 1+2*d ↔
      total low c ≤ total high b + d := by
    intro c hc b hb
    obtain ⟨_,p,q,r⟩ := h c hc
    obtain ⟨_,s,t,u⟩ := h b hb
    rw [(parts c).1,(parts b).2,p,q,r,t,u]
    grind
  constructor
  · rintro ⟨z,H,V⟩ c hc b hb
    apply (eq c hc b hb).mpr
    have := (variation _ _ _ _ _).mp (V c hc b hb)
    have F := (allocation (h c hc).1 _).mp (H c hc)
    have G := (allocation (h b hb).1 _).mp (H b hb)
    grind
  · intro hall
    by_cases emp : cs = []
    · subst cs
      exact ⟨fun _ => 0,by simp⟩
    obtain ⟨p,hp,top⟩ := peak (total low) cs emp
    let z := fun b => if total high b ≤ total low p then total high b else total low p
    have aux : ∀ b ∈ cs, fits b (z b) ∧ z b ≤ total low p ∧ total low p ≤ z b + d := by
      intro b hb
      have k := (eq p hp b hb).mp (hall p hp b hb)
      have g := limits (h b hb).1
      have j := top b hb
      rw [allocation (h b hb).1]
      dsimp [z]
      split <;> grind
    refine ⟨z,fun b hb => (aux b hb).1,?_⟩
    intro c hc b hb
    apply (variation _ _ _ _ _).mpr
    have k := (aux b hb).2
    have l := (aux c hc).2
    grind

end JointRange
