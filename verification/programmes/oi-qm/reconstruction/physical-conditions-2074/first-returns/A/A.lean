/- weights of one full state x given (a,b): natural numbers p00 p01 p10 p11 -/
structure W where
  p00 : Nat
  p01 : Nat
  p10 : Nat
  p11 : Nat
def ab (z : Int) : Int := if 0 ≤ z then z else -z
def tot (w : W) : Int := w.p00 + w.p01 + w.p10 + w.p11
def gA (w : W) : Int := ab ((w.p00:Int) + w.p01 - w.p10 - w.p11)
def gB (w : W) : Int := ab ((w.p00:Int) + w.p10 - w.p01 - w.p11)
def gC (w : W) : Int := ab ((w.p00:Int) + w.p11 - w.p01 - w.p10)
def S (f : W → Int) : List W → Int
  | [] => 0
  | w :: l => f w + S f l
theorem point (w : W) : gA w + gB w ≤ tot w + gC w := by
  simp only [gA, gB, gC, tot, ab]; split <;> split <;> split <;> omega
/-- a + b ≤ 1 + c for every finite world state space (any size), unnormalised -/
theorem relation_bound (l : List W) : S gA l + S gB l ≤ S tot l + S gC l := by
  induction l with
  | nil => simp [S]
  | cons w l ih => have := point w; simp only [S]; omega
/-- relation absent from the world: the ALTERNATIVES already obey a+b ≤ 1 -/
theorem absent_relation (l : List W) (h : ∀ w ∈ l, gC w = 0) : S gA l + S gB l ≤ S tot l := by
  induction l with
  | nil => simp [S]
  | cons w l ih =>
    have h1 := point w; have h2 := h w (by simp)
    have h3 := ih (fun v hv => h v (by simp [hv]))
    simp only [S]; omega

/-- iterate -/
def it (g : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => it g n (g x)
/-- copy then undo: g has finite order n+1 on the worlds, copying writes the record into a blank protected cell and leaves the world alone -/
theorem copy_undo {X R Q : Type} (g h : X → X) (n : Nat) (fin : ∀ x, it g (n+1) x = x)
    (ra : X → R) (rb : X → Q) (copy : X × Option R → X × Option R)
    (hc : ∀ x, copy (x, none) = (x, some (ra x))) (x : X) :
    let s := copy (g x, none)
    (rb (h (it g n s.1)), s.2) = (rb (h x), some (ra (g x))) := by
  have := fin x
  simp only [it] at this
  simp [hc, this]

/-- invariant (unreadable) set of signed differences: survival under every word of devices -/
theorem invariant_survives {V Dev : Type} (T : Dev → V → V) (N : V → Prop) (vis : V → Int)
    (inv : ∀ d v, N v → N (T d v)) (hid : ∀ v, N v → vis v = 0) (v : V) (h : N v) (ds : List Dev) :
    vis (ds.foldl (fun u d => T d u) v) = 0 := by
  induction ds generalizing v with
  | nil => exact hid v h
  | cons d ds ih => exact ih (T d v) (inv d v h)
#print axioms relation_bound
#print axioms absent_relation
#print axioms copy_undo
#print axioms invariant_survives
