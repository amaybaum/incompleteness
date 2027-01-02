import Std

/- The admitted trajectories are integer displacements on an unbounded
   axial row. The input equations use an integer representative for each
   modular addition. The time coordinate includes the entire past. -/

namespace ReadersStream

abbrev Field := Int → Int → Int

def radius (z : Int) := if z < 0 then -z else z
def r (n : Int) := (1+n)/3
def law (u d : Field) : Prop :=
  ∀ t z, u (t+1) z = r (u t (z-1) + u t (z+1)) - u (t-1) z + d (t+1) z

/-- A possible location for a question, including a zero-valued output. -/
def site (e t z : Int) : Prop :=
  (t-e-z)%2 = 0 ∧ t-e-68 ≤ 3*radius z ∧ 3*radius z ≤ t-e+16

def gap (a b : Int) : Prop := a+90 ≤ b ∨ (a-b)%2 = 1

structure Frame where
  epoch : Int
  value : Field
  pulse : Field
  bounded : ∀ t z, -3 ≤ value t z ∧ value t z ≤ 3
  confined : ∀ t z, value t z ≠ 0 → site epoch t z
  evolves : law value pulse
  onset : ∀ t z, value t z ≠ 0 → 3*radius z = t-epoch+16 →
    t-epoch = -4 ∧ value t z = 1
  wake : ∀ t z, value t z ≠ 0 → 3*radius z = t-epoch-68 →
    t-epoch = 86 → value t z = -1

def spaced : List Frame → Prop := List.Pairwise (fun a b => gap a.epoch b.epoch)

theorem cadence (m n : Nat) (h : m < n) : gap (47*(m:Int)) (47*(n:Int)) := by
  unfold gap
  omega

theorem fastest (m n : Nat) (h : m < n) : gap (45*(m:Int)) (45*(n:Int)) := by
  unfold gap
  omega

theorem exclusive (a b t x y : Int) (g : gap a b) (h : site a t x)
    (close : x = y) (_parity : (x-y)%2 = 0) : ¬site b t y := by
  unfold site radius at *
  intro k
  unfold gap at g
  split at h <;> split at k <;> omega

def field (f : Frame → Field) (ws : List Frame) (t z : Int) : Int :=
  match ws with
  | [] => 0
  | w :: tail => f w t z + field f tail t z

abbrev signal := field Frame.value
abbrev drives := field Frame.pulse

theorem vanishes (ws : List Frame) (t z : Int)
    (h : ∀ w ∈ ws, ¬site w.epoch t z) : signal ws t z = 0 := by
  induction ws with
  | nil => rfl
  | cons w ws ih =>
    have hw : w.value t z = 0 := by
      apply Classical.byContradiction
      exact fun k => h w List.mem_cons_self (w.confined t z k)
    have ht := ih (fun b hb => h b (List.mem_cons_of_mem w hb))
    change w.value t z + signal ws t z = 0
    omega

theorem isolated (w : Frame) (ws : List Frame) (t x y : Int)
    (h : ∀ v ∈ ws, gap w.epoch v.epoch) (hw : w.value t x ≠ 0)
    (d : x = y) (p : (x-y)%2 = 0) : signal ws t y = 0 := by
  apply vanishes
  intro v hv
  exact exclusive _ _ _ _ _ (h v hv) (w.confined t x hw) d p

theorem read (ws : List Frame) (w : Frame) (h : spaced ws)
    (mem : w ∈ ws) (t z : Int) (target : site w.epoch t z) :
    signal ws t z = w.value t z := by
  induction ws with
  | nil => cases mem
  | cons v ws ih =>
    have ⟨head,tail⟩ := List.pairwise_cons.mp h
    change v.value t z + signal ws t z = _
    rcases List.mem_cons.mp mem with e | k
    · subst v
      have ht : signal ws t z = 0 := by
        apply vanishes
        intro x hx
        exact exclusive _ _ _ _ _ (head x hx) target (by omega) (by omega)
      omega
    have ht := ih tail k
    have e : v.value t z = 0 := by
      apply Classical.byContradiction
      intro ne
      exact exclusive _ _ _ _ _ (head w k) (v.confined t z ne) (by omega) (by omega) target
    omega

theorem crossing (w v : Frame) (t x y : Int) (g : gap w.epoch v.epoch)
    (a : w.value t x ≠ 0) (b : v.value t y ≠ 0)
    (d : x-2 ≤ y ∧ y ≤ x+2) (p : (x-y)%2 = 0) :
    w.value t x = -1 ∧ v.value t y = 1 := by
  have u := w.confined t x a
  have r := v.confined t y b
  have e : 3*radius x = t-w.epoch-68 ∧ 3*radius y = t-v.epoch+16 ∧
      w.epoch+90 = v.epoch := by
    unfold site radius at u r
    unfold gap at g
    unfold radius
    split at u <;> split at r <;> split <;> omega
  have j := v.onset t y b e.2.1
  exact ⟨w.wake t x a e.1 (by omega), j.2⟩

theorem crossing_list (w : Frame) (ws : List Frame) (t x y : Int)
    (h : ∀ v ∈ ws, gap w.epoch v.epoch) (l : spaced ws)
    (d : x-2 ≤ y ∧ y ≤ x+2) (p : (x-y)%2 = 0) :
    w.value t x = 0 ∨ signal ws t y = 0 ∨
    (w.value t x = -1 ∧ signal ws t y = 1) := by
  by_cases e : w.value t x = 0
  · exact Or.inl e
  right
  by_cases f : signal ws t y = 0
  · exact Or.inl f
  have mem : ∃ v ∈ ws, site v.epoch t y := by
    apply Classical.byContradiction
    intro none
    exact f (vanishes ws t y (fun v hv a => none ⟨v,hv,a⟩))
  obtain ⟨v,hv,a⟩ := mem
  rw [read ws v l hv t y a] at f ⊢
  exact Or.inr (crossing w v _ _ _ (h v hv) e f d p)

theorem shared (w : Frame) (ws : List Frame)
    (h : ∀ v ∈ ws, gap w.epoch v.epoch) (l : spaced ws) (t z : Int) :
    r (signal (w::ws) t (z-1) + signal (w::ws) t (z+1)) =
      r (w.value t (z-1) + w.value t (z+1)) +
      r (signal ws t (z-1) + signal ws t (z+1)) := by
  change r (w.value t (z-1) + signal ws t (z-1) +
    (w.value t (z+1) + signal ws t (z+1))) = _
  have i : w.value t (z-1) = 0 ∨ signal ws t (z-1) = 0 :=
    Classical.or_iff_not_imp_left.mpr
      (fun e => isolated w ws t _ _ h e rfl (by omega))
  have j : w.value t (z+1) = 0 ∨ signal ws t (z+1) = 0 :=
    Classical.or_iff_not_imp_left.mpr
      (fun e => isolated w ws t _ _ h e rfl (by omega))
  have a := crossing_list w ws t (z-1) (z+1) h l (by omega) (by omega)
  have b := crossing_list w ws t (z+1) (z-1) h l (by omega) (by omega)
  unfold r
  omega

theorem superpose (ws : List Frame) (h : spaced ws) :
    law (signal ws) (drives ws) ∧ ∀ t z, -3 ≤ signal ws t z ∧ signal ws t z ≤ 3 := by
  induction ws with
  | nil =>
    constructor
    · intro t z
      change (0:Int) = r (0+0) - 0 + 0
      decide
    · intro t z
      change (-3:Int) ≤ 0 ∧ (0:Int) ≤ 3
      decide
  | cons w ws ih =>
    have ⟨head,tail⟩ := List.pairwise_cons.mp h
    have ⟨l,m⟩ := ih tail
    constructor
    · intro t z
      rw [shared w ws head tail t z]
      change w.value (t+1) z + signal ws (t+1) z = _ -
        (w.value (t-1) z + signal ws (t-1) z) + (w.pulse (t+1) z + drives ws (t+1) z)
      have a := w.evolves t z
      have b := l t z
      omega
    · intro t z
      change -3 ≤ w.value t z + signal ws t z ∧ w.value t z + signal ws t z ≤ 3
      by_cases e : w.value t z = 0
      · have a := m t z
        omega
      have cut := isolated w ws t z z head e (by omega) (by omega)
      have b := w.bounded t z
      omega

/-- The first free pair is indexed 0,1. Equality at a distance of six
    for that pair fixes every later displacement in the free tail. -/
theorem translated (v : Nat → Int → Int)
    (update : ∀ n z, v (n+2) z = r (v (n+1) (z-1) + v (n+1) (z+1)) - v n z)
    (start : ∀ z, v 6 z = v 0 (z-2)) (second : ∀ z, v 7 z = v 1 (z-2))
    (n : Nat) (z : Int) : v (n+6) z = v n (z-2) := by
  induction n using Nat.strongRecOn generalizing z with
  | ind n ih =>
    match n with
    | 0 => exact start z
    | 1 => exact second z
    | n+2 =>
      rw [show n+2+6 = n+6+2 by omega,update (n+6) z,update n (z-2),
        show n+6+1 = n+1+6 by omega,ih n (by omega),
        ih (n+1) (by omega),ih (n+1) (by omega),
        show z-1-2 = z-2-1 by omega,show z+1-2 = z-2+1 by omega]

end ReadersStream

#print axioms ReadersStream.cadence
#print axioms ReadersStream.fastest
#print axioms ReadersStream.exclusive
#print axioms ReadersStream.vanishes
#print axioms ReadersStream.isolated
#print axioms ReadersStream.read
#print axioms ReadersStream.crossing
#print axioms ReadersStream.crossing_list
#print axioms ReadersStream.shared
#print axioms ReadersStream.superpose
#print axioms ReadersStream.translated
