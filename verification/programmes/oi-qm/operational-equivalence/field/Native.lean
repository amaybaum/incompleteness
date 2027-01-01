import Std

/- Local field identities for the selected binary rule. Space is a periodic
   lift to the integers when a ring hypothesis is used. Time is discrete.
   A trace is a mathematical observable, with no free embedded logger. -/
namespace OE.Native
abbrev Field := Int → Int → Bool
def Wave (u : Field) : Prop := ∀ t i : Int,
  (u (t+1) i ^^ u (t-1) i) = (u t (i+1) ^^ u t (i-1))

private theorem cross (a b c d : Bool) :
    (a ^^ b ^^ (c ^^ d)) = (a ^^ c ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

def temporal (u : Field) (i k t : Int) := u (t+k) i ^^ u (t-k) i
def spatial (u : Field) (i k t : Int) := u t (i+k) ^^ u t (i-k)

private theorem vt (u : Field) (i k t : Int) :
    (temporal u i (k+1) t ^^ temporal u i (k-1) t) =
    (temporal u i k (t+1) ^^ temporal u i k (t-1)) := by
  unfold temporal
  rw [show t+(k+1) = t+1+k by omega, show t-(k+1) = t-1-k by omega,
      show t+(k-1) = t-1+k by omega, show t-(k-1) = t+1-k by omega]
  exact (show ∀ a b c d : Bool, (a ^^ b ^^ (c ^^ d)) = (a ^^ d ^^ (c ^^ b)) by decide) _ _ _ _

private theorem hs {u : Field} (w : Wave u) (i k t : Int) :
    (spatial u i (k+1) t ^^ spatial u i (k-1) t) =
    (spatial u i k (t+1) ^^ spatial u i k (t-1)) := by
  unfold spatial
  rw [cross (u (t+1) (i+k)), w, w,
      show i+(k+1) = i+k+1 by omega, show i-(k+1) = i-k-1 by omega,
      show i+(k-1) = i+k-1 by omega, show i-(k-1) = i-k+1 by omega]
  exact (show ∀ a b c d : Bool, (a ^^ b ^^ (c ^^ d)) = (a ^^ c ^^ (d ^^ b)) by decide) _ _ _ _

/-- Time samples recover mirror sums, without choosing a preparation. -/
theorem diamond {u : Field} (w : Wave u) (i : Int) (n : Nat) :
    ∀ t, temporal u i n t = spatial u i n t := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro t
    match n with
    | 0 => simp [temporal, spatial]
    | 1 => simpa [temporal, spatial] using w t i
    | m+2 =>
      have h := vt u i ((m:Int)+1) t
      have a : ∀ s, temporal u i ((m:Int)+1) s = spatial u i ((m:Int)+1) s :=
        fun s => by simpa using ih (m+1) (by omega) s
      have b : temporal u i ((m:Int)+1-1) t = spatial u i ((m:Int)+1-1) t := by
        simpa using ih m (by omega) t
      rw [a, a, b, ← hs w] at h
      have r := Bool.xor_left_inj.mp h
      simpa [Int.add_assoc] using r

/-- On any even ring a full turn recurs. No dissipation or new input. -/
theorem recurrence {u : Field} (w : Wave u) (h : Nat)
    (per : ∀ t i, u t (i+2*(h:Int)) = u t i) (t i : Int) :
    u (t+2*(h:Int)) i = u t i := by
  have d := diamond w i h (t+h)
  unfold temporal spatial at d
  have p := per (t+h) (i-h)
  rw [show i-(h:Int)+2*(h:Int) = i+h by omega] at p
  rw [p, Bool.xor_self, show t+(h:Int)+h = t+2*(h:Int) by omega,
      show t+(h:Int)-h = t by omega] at d
  exact Bool.xor_left_inj.mp (d.trans (Bool.xor_self _).symm)


abbrev Line := Int → Bool
def lumps (i : Int) (x y : Line) : Prop :=
  x i = y i ∧ ∀ k, (x (i+k) ^^ x (i-k)) = (y (i+k) ^^ y (i-k))
def nbr (x : Line) (j : Int) := x (j+1) ^^ x (j-1)
def plus (x y : Line) : Line := fun j => x j ^^ y j

theorem lumps_add {i : Int} {x y z w : Line} (h : lumps i x y) (g : lumps i z w) :
    lumps i (plus x z) (plus y w) := by
  constructor
  · simp [plus, h.1, g.1]
  intro k
  unfold plus
  rw [cross, h.2, g.2, cross (y (i+k)) (w (i+k))]

private theorem shell (x : Line) (i k : Int) :
    (nbr x (i+k) ^^ nbr x (i-k)) =
    (x (i+(k+1)) ^^ x (i-(k+1)) ^^ (x (i+(k-1)) ^^ x (i-(k-1)))) := by
  unfold nbr
  rw [show i+(k+1) = i+k+1 by omega, show i-(k+1) = i-k-1 by omega,
      show i+(k-1) = i+k-1 by omega, show i-(k-1) = i-k+1 by omega]
  exact (show ∀ a b c d : Bool, (a ^^ b ^^ (c ^^ d)) = (a ^^ d ^^ (b ^^ c)) by decide) _ _ _ _

theorem lumps_nbr {i : Int} {x y : Line} (h : lumps i x y) : lumps i (nbr x) (nbr y) := by
  refine ⟨h.2 1, ?_⟩
  intro k
  rw [shell, shell, h.2, h.2]

structure State where
  q : Line
  p : Line

def MatchAt (i : Int) (s z : State) := lumps i s.q z.q ∧ lumps i s.p z.p
def ports (i : Int) (s : State) := (s.q i, s.p i, nbr s.q i)
def advance (s kick : State) : State :=
  ⟨plus (plus (nbr s.q) s.p) kick.q, plus s.q kick.p⟩
theorem local_eq {i : Int} {s z : State} (h : MatchAt i s z) :
    ports i s = ports i z := by
  simp only [ports, h.1.1, h.2.1, (lumps_nbr h.1).1]
theorem propagated {i : Int} {s z : State} (h : MatchAt i s z) (kick : State) :
    MatchAt i (advance s kick) (advance z kick) :=
  ⟨lumps_add (lumps_add (lumps_nbr h.1) h.2) ⟨rfl, fun _ => rfl⟩,
   lumps_add h.1 ⟨rfl, fun _ => rfl⟩⟩

/-- Even common spatially distributed additive forcing is allowed, as long
    as the controller only reads one local port, with the same memory.
    Clocks, tapes, past decisions and future common seeds may be in M. -/
def run {M : Type} (i : Int) (ctl : M → Bool × Bool × Bool → M × State) :
    Nat → M → State → M × State
  | 0, m, s => (m, s)
  | n+1, m, s =>
    let r := ctl m (ports i s)
    run i ctl n r.1 (advance s r.2)

theorem all_controls {M : Type} (i : Int) (ctl : M → Bool × Bool × Bool → M × State)
    (n : Nat) (m : M) {s z : State} (h : MatchAt i s z) :
    (run i ctl n m s).1 = (run i ctl n m z).1 ∧
    MatchAt i (run i ctl n m s).2 (run i ctl n m z).2 := by
  induction n generalizing m s z with
  | zero => exact ⟨rfl, h⟩
  | succ n ih =>
    simp only [run, local_eq h]
    exact ih _ (propagated h _)

def cut (u : Field) (t : Int) : State := ⟨u t, u (t-1)⟩

/-- Necessity when complete passive trajectories are available. -/
theorem from_trace {u v : Field} (a : Wave u) (b : Wave v) (i : Int)
    (h : ∀ t, u t i = v t i) (t : Int) : MatchAt i (cut u t) (cut v t) := by
  have z : ∀ s, lumps i (u s) (v s) := by
    intro s
    refine ⟨h s, ?_⟩
    have pos (n : Nat) : spatial u i n s = spatial v i n s := by
      rw [← diamond a, ← diamond b]
      simp only [temporal, h]
    intro k
    by_cases hk : 0 ≤ k
    · have r := pos k.toNat
      rw [Int.toNat_of_nonneg hk] at r
      exact r
    · have r := pos (-k).toNat
      rw [Int.toNat_of_nonneg (by omega : 0 ≤ -k)] at r
      unfold spatial at r
      rw [show i + -k = i-k by omega, show i - -k = i+k by omega,
          Bool.xor_comm, Bool.xor_comm (v s (i-k))] at r
      exact r
  exact ⟨z t, z (t-1)⟩

private theorem rightwards {u v : Field} (a : Wave u) (b : Wave v) (i : Int)
    (h : ∀ t, u t i = v t i) (g : ∀ t, u t (i+1) = v t (i+1)) (n : Nat) :
    ∀ t, u t (i+n) = v t (i+n) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro t
    match n with
    | 0 => simpa using h t
    | 1 => simpa using g t
    | m+2 =>
      have f : ∀ s, u s (i+m+1) = v s (i+m+1) := by
        intro s
        simpa [Int.add_assoc] using ih (m+1) (by omega) s
      have d := a t (i+m+1)
      rw [f, f, b, show i+(m:Int)+1-1 = i+m by omega, ih m (by omega) t] at d
      have r := Bool.xor_left_inj.mp d.symm
      simpa [Int.add_assoc] using r

/-- Two adjacent passive traces separate complete waves, on the full
    integer lattice, hence also on any periodic lift. -/
theorem adjacent {u v : Field} (a : Wave u) (b : Wave v) (i : Int)
    (h : ∀ t, u t i = v t i) (g : ∀ t, u t (i+1) = v t (i+1)) :
    ∀ t j, u t j = v t j := by
  intro t j
  have ge : ∀ k, i ≤ k → u t k = v t k := by
    intro k hk
    have r := rightwards a b i h g (k-i).toNat t
    rw [Int.toNat_of_nonneg (by omega : 0 ≤ k-i), show i+(k-i) = k by omega] at r
    exact r
  by_cases hj : i ≤ j
  · exact ge j hj
  have r := (from_trace a b i h t).1.2 (i-j)
  change (u t (i+(i-j)) ^^ u t (i-(i-j))) = (v t (i+(i-j)) ^^ v t (i-(i-j))) at r
  rw [ge _ (by omega), show i-(i-j) = j by omega] at r
  exact Bool.xor_right_inj.mp r


private theorem shifts {P : Int → Prop} (d : Int)
    (step : ∀ t, P (t+d) ↔ P t) {b : Int} (p : P b) (m : Int) : P (b+d*m) := by
  have pos (n : Nat) : P (b + d*(n:Int)) ∧ P (b - d*(n:Int)) := by
    induction n with
    | zero => simpa
    | succ n ih =>
      rw [Int.natCast_succ, Int.mul_add, Int.mul_one]
      constructor
      · rw [← Int.add_assoc, step]
        exact ih.1
      apply (step _).mp
      rw [show b - (d*(n:Int)+d) + d = b-d*(n:Int) by omega]
      exact ih.2
  cases m with
  | ofNat n => exact (pos n).1
  | negSucc n =>
    rw [Int.negSucc_eq, Int.mul_neg, ← Int.sub_eq_add_neg]
    exact (pos (n+1)).2

/-- A bounded consecutive window suffices on an even ring. -/
theorem full_window {u v : Field} (a : Wave u) (b : Wave v)
    (h : Nat) (hp : h > 0)
    (pu : ∀ t j, u t (j+2*(h:Int)) = u t j)
    (pv : ∀ t j, v t (j+2*(h:Int)) = v t j)
    (i t₀ : Int) (g : ∀ r : Int, 0 ≤ r → r < 2*(h:Int) → u (t₀+r) i = v (t₀+r) i) :
    ∀ t, u t i = v t i := by
  intro t
  let d := 2*(h:Int)
  have pos : 0 < d := by unfold d; omega
  have step : ∀ s, u (s+d) i = v (s+d) i ↔ u s i = v s i := by
    intro s
    rw [recurrence a h pu, recurrence b h pv]
  have e := g ((t-t₀)%d) (Int.emod_nonneg _ (by omega)) (Int.emod_lt_of_pos _ pos)
  have r := shifts (P := fun s => u s i = v s i) d step e ((t-t₀)/d)
  rw [Int.add_assoc, Int.emod_add_mul_ediv, show t₀+(t-t₀) = t by omega] at r
  exact r


/-- Half a circumference transfers the net physical input itself. -/
theorem half_force {u : Field} (w : Wave u) (h : Nat)
    (per : ∀ t i, u t (i+2*(h:Int)) = u t i) (t j : Int) :
    nbr (u (t+h)) j = nbr (u t) (j+h) := by
  have d := diamond w j (h+1) t
  unfold temporal spatial at d
  have a := recurrence w h per (t-((h:Int)+1)) j
  have b := per t (j-((h:Int)+1))
  rw [show t-((h:Int)+1)+2*h = t+h-1 by omega] at a
  rw [show j-((h:Int)+1)+2*h = j+h-1 by omega] at b
  unfold nbr
  rw [← w, a, b]
  simpa [Int.add_assoc] using d

theorem stock_impacts {u : Field} (w : Wave u)
    (per : ∀ t i, u t (i+12) = u t i)
    (empty2 : u 0 2 = false) (empty3 : u 0 3 = false) (empty10 : u 0 10 = false) :
    (u 7 5 ^^ u 5 5) = u 0 0 ∧ (u 7 7 ^^ u 5 7) = u 0 0 ∧
    (u 7 8 ^^ u 5 8) = u 0 1 := by
  have g (i : Int) : (u 7 i ^^ u 5 i) = nbr (u 0) (i+6) :=
    (w 6 i).trans (half_force w 6 per 0 i)
  rw [g, g, g]
  change (u 0 12 ^^ u 0 10) = u 0 0 ∧ (u 0 14 ^^ u 0 12) = u 0 0 ∧
    (u 0 15 ^^ u 0 13) = u 0 1
  rw [show u 0 12 = u 0 0 from per 0 0, show u 0 14 = u 0 2 from per 0 2,
    show u 0 15 = u 0 3 from per 0 3, show u 0 13 = u 0 1 from per 0 1,
    empty2, empty3, empty10, Bool.false_xor, Bool.false_xor, Bool.xor_false]
  exact ⟨rfl, rfl, rfl⟩

#print axioms half_force
#print axioms stock_impacts
#print axioms diamond
#print axioms recurrence
#print axioms propagated
#print axioms all_controls
#print axioms from_trace
#print axioms adjacent
#print axioms full_window
end OE.Native
