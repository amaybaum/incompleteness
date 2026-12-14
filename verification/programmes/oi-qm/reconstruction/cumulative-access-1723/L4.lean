import Std

/-!
# First mixed departures under centered rounded evolution

Frame 0 is the older initial slice. Frame 1 is the initial current.
All four input histories share the neighborhood and the update.
-/

namespace RoundedRectangle

def center (x : Int) : Int := (x + 32768) % 65536 - 32768
def drive (s : Int) : Int := (s + 1) / 3
def rem3 (s : Int) : Int := s - 3 * drive s
def pred4 (a b c : Int) : Int := center (b + c - a)
def error4 (a b c d : Int) : Int := rem3 a + rem3 d - rem3 b - rem3 c
def step (s p : Int) : Int := center (drive s - p)

theorem restore (x : Int) : center x = x - 65536 * ((x + 32768) / 65536) := by
  unfold center
  omega

theorem rem3_bounds (s : Int) : -1 ≤ rem3 s ∧ rem3 s ≤ 1 := by
  unfold rem3 drive
  omega

theorem error4_bounds (a b c d : Int) :
    -4 ≤ error4 a b c d ∧ error4 a b c d ≤ 4 := by
  have := rem3_bounds a
  have := rem3_bounds b
  have := rem3_bounds c
  have := rem3_bounds d
  unfold error4
  omega

theorem centered_eq (x y : Int) (h : ∃ k : Int, x = y + 65536 * k) :
    center x = center y := by
  obtain ⟨k,h⟩ := h
  unfold center
  omega

theorem three_inverse (e f k : Int) (h : 3 * f = 65536 * k - e) :
    center f = center (21845 * e) := by
  apply centered_eq
  exact ⟨f - 21845 * k, by omega⟩

theorem local_contrast (a b c d p q r : Int)
    (h : ∃ k : Int, d = b + c - a + 65536 * k) :
    center (step d (pred4 p q r) - pred4 (step a p) (step b q) (step c r)) =
      center (21845 * error4 a b c d) := by
  obtain ⟨k,h⟩ := h
  have aux : 3 * (drive d + drive a - drive b - drive c) =
      65536 * k - error4 a b c d := by
    unfold error4 rem3
    omega
  rw [← three_inverse _ _ _ aux]
  unfold pred4 step center
  omega

theorem nine_distinct (e f : Int) (he : -4 ≤ e ∧ e ≤ 4)
    (hf : -4 ≤ f ∧ f ≤ 4) (h : center (21845 * e) = center (21845 * f)) :
    e = f := by
  rw [restore, restore] at h
  omega

theorem no_sum_wrap (a b c d : Int) (h : a + d = b + c) :
    center (21845 * error4 a b c d) ∈ ([-1, 0, 1] : List Int) := by
  have hb := error4_bounds a b c d
  have he : error4 a b c d = -3 ∨ error4 a b c d = 0 ∨ error4 a b c d = 3 := by
    unfold error4 rem3 at *
    omega
  rcases he with e | e | e <;> rw [e] <;> decide

variable {V : Type}

abbrev Hist (V : Type) := Nat → V → Int
abbrev Net (V : Type) := V → List V

def gather (xs : List V) (f : V → Int) : Int := (xs.map f).sum

theorem gather_eq {xs : List V} {f g : V → Int} (h : ∀ i ∈ xs, f i = g i) :
    gather xs f = gather xs g := by
  exact congrArg List.sum (List.map_congr_left h)

theorem sum_wrap (xs : List V) (a b c : V → Int) :
    ∃ k : Int, gather xs (fun x => pred4 (a x) (b x) (c x)) =
      gather xs b + gather xs c - gather xs a + 65536 * k := by
  induction xs with
  | nil => exact ⟨0, rfl⟩
  | cons x xs ih =>
    obtain ⟨k, hk⟩ := ih
    refine ⟨k - (b x + c x - a x + 32768) / 65536, ?_⟩
    simp only [gather, List.map_cons, List.sum_cons] at hk ⊢
    rw [hk]
    unfold pred4
    rw [restore]
    omega

def Run (n : Net V) (a : Hist V) : Prop :=
  ∀ t x, a (t + 2) x = step (gather (n x) (a (t + 1))) (a t x)

/-- Order of inputs is 00, 10, 01. -/
def guess (a b c : Hist V) : Hist V :=
  fun t x => pred4 (a t x) (b t x) (c t x)

def flag (n : Net V) (a b c : Hist V) (t : Nat) (x : V) : Int :=
  error4 (gather (n x) (a (t + 1))) (gather (n x) (b (t + 1)))
    (gather (n x) (c (t + 1))) (gather (n x) (guess a b c (t + 1)))

def Initial (a b c d : Hist V) : Prop :=
  (∀ x, d 0 x = guess a b c 0 x) ∧ (∀ x, d 1 x = guess a b c 1 x)

def Clean (n : Net V) (a b c d : Hist V) (t : Nat) (x : V) : Prop :=
  d t x = guess a b c t x ∧ ∀ y ∈ n x, d (t + 1) y = guess a b c (t + 1) y

variable {n : Net V} {a b c d : Hist V}

theorem first_law (ha : Run n a) (hb : Run n b) (hc : Run n c) (hd : Run n d)
    {t : Nat} {x : V} (h : Clean n a b c d t x) :
    center (d (t + 2) x - guess a b c (t + 2) x) =
      center (21845 * flag n a b c t x) := by
  rw [hd t x, h.1, gather_eq h.2]
  unfold guess
  rw [ha t x, hb t x, hc t x]
  exact local_contrast _ _ _ _ _ _ _ (sum_wrap (n x) (a (t+1)) (b (t+1)) (c (t+1)))

theorem flag_exact (ha : Run n a) (hb : Run n b) (hc : Run n c) (hd : Run n d)
    {t : Nat} {x : V} (h : Clean n a b c d t x) :
    d (t + 2) x = guess a b c (t + 2) x ↔ flag n a b c t x = 0 := by
  have hl := first_law ha hb hc hd h
  constructor
  · intro he
    rw [he, Int.sub_self] at hl
    exact nine_distinct _ 0 (error4_bounds _ _ _ _) (by decide) hl.symm
  · intro he
    rw [he] at hl
    rw [hd t x] at hl ⊢
    unfold guess pred4 step center at hl ⊢
    omega

/-- Every path starts with a birth and must respect the two different time increments.
The test on intermediate sites can be dropped to obtain a cone based on three histories. -/
inductive Arrives (n : Net V) (birth live : Nat → V → Prop) : Nat → V → Prop
  | first {t x} (h : birth t x) : Arrives n birth live (t + 2) x
  | hop {t x y} (hy : y ∈ n x) (prev : Arrives n birth live (t + 1) y)
      (h : live (t + 2) x) : Arrives n birth live (t + 2) x
  | lag {t x} (prev : Arrives n birth live t x)
      (h : live (t + 2) x) : Arrives n birth live (t + 2) x

theorem continuous_path (ha : Run n a) (hb : Run n b) (hc : Run n c) (hd : Run n d)
    (hi : Initial a b c d) {t : Nat} {x : V} (bad : d t x ≠ guess a b c t x) :
    Arrives n (fun s y => Clean n a b c d s y ∧ flag n a b c s y ≠ 0)
      (fun s y => d s y ≠ guess a b c s y) t x := by
  induction t using Nat.strongRecOn generalizing x with
  | ind t ih =>
    match t with
    | 0 => exact False.elim (bad (hi.1 x))
    | 1 => exact False.elim (bad (hi.2 x))
    | s + 2 =>
      by_cases hp : d s x = guess a b c s x
      · by_cases hw : ∃ y ∈ n x, d (s+1) y ≠ guess a b c (s+1) y
        · obtain ⟨y, hy, why⟩ := hw
          exact .hop hy (ih (s+1) (by omega) why) bad
        · have h : Clean n a b c d s x := ⟨hp, fun y hy =>
            Classical.byContradiction (fun z => hw ⟨y, hy, z⟩)⟩
          exact .first ⟨h, mt (flag_exact ha hb hc hd h).mpr bad⟩
      · exact .lag (ih s (by omega) hp) bad

theorem three_history_cone (ha : Run n a) (hb : Run n b) (hc : Run n c) (hd : Run n d)
    (hi : Initial a b c d) {t : Nat} {x : V} (bad : d t x ≠ guess a b c t x) :
    Arrives n (fun s y => flag n a b c s y ≠ 0) (fun _ _ => True) t x := by
  have hp := continuous_path ha hb hc hd hi bad
  clear bad
  induction hp with
  | first h => exact .first h.2
  | hop hy _ _ ih => exact .hop hy ih trivial
  | lag _ _ ih => exact .lag ih trivial

theorem whole_window (ha : Run n a) (hb : Run n b) (hc : Run n c) (hd : Run n d)
    (hi : Initial a b c d) (T : Nat) :
    (∀ t ≤ T + 1, ∀ x, d t x = guess a b c t x) ↔
    (∀ s < T, ∀ x, flag n a b c s x = 0) := by
  constructor
  · intro h s hs x
    have clean : Clean n a b c d s x := ⟨h s (by omega) x, fun y _ => h (s+1) (by omega) y⟩
    exact (flag_exact ha hb hc hd clean).mp (h (s+2) (by omega) x)
  · intro h t
    induction t using Nat.strongRecOn with
    | ind t ih =>
      intro ht x
      match t with
      | 0 => exact hi.1 x
      | 1 => exact hi.2 x
      | s + 2 =>
        have clean : Clean n a b c d s x := ⟨ih s (by omega) (by omega) x,
          fun y _ => ih (s+1) (by omega) (by omega) y⟩
        exact (flag_exact ha hb hc hd clean).mpr (h s (by omega) x)

/-! A cubic test with just two nonblank input positions across the two slots. -/

def evolve (n : Net V) (older now : V → Int) : Hist V
  | 0 => fun i => center (older i)
  | 1 => fun i => center (now i)
  | t + 2 => fun i => step (gather (n i) (evolve n older now (t+1))) (evolve n older now t i)

theorem run_evolve (n : Net V) (older now : V → Int) :
    Run n (evolve n older now) := by
  intro t i
  rw [evolve]

/-- A change restricted to each of two different slices cannot create an earlier departure. -/
theorem separate_slices (n : Net V) (p q r s : V → Int) :
    ∀ t ≤ 2, ∀ i, evolve n q s t i =
      guess (evolve n p r) (evolve n q r) (evolve n p s) t i := by
  intro t ht i
  have cases : t = 0 ∨ t = 1 ∨ t = 2 := by omega
  rcases cases with e | e | e <;> subst t <;> unfold guess pred4 <;>
    simp only [evolve, step, center] <;> omega

abbrev Site := Int × Int × Int

def cubic : Net Site := fun (x, y, z) =>
  [(x+1, y, z), (x-1, y, z), (x, y+1, z), (x, y-1, z), (x, y, z+1), (x, y, z-1)]

def O : Site := (0,0,0)
def M : Site := (1,0,0)
def B : Site := (2,0,0)

def atSite (i : Site) (v : Int) (j : Site) : Int := if j = i then v else 0

def trial (p k : Int) : Hist Site :=
  evolve cubic (atSite M (-p)) (atSite B k)

theorem first_two (p q k : Int) :
    ∀ t ≤ 2, ∀ x, trial q k t x =
      guess (trial p 0) (trial q 0) (trial p k) t x :=
  separate_slices _ _ _ _ _

theorem only_parent (p k : Int) :
    gather (cubic O) (trial p k 2) = step (center k) (center (-p)) := by
  change step (center k + 0) (center (-p)) + 0 = _
  simp

theorem prepared_flag (p q k : Int) :
    flag cubic (trial p 0) (trial q 0) (trial p k) 1 O =
      error4 (step 0 (center (-p))) (step 0 (center (-q)))
        (step (center k) (center (-p))) (step (center k) (center (-q))) := by
  have hg : gather (cubic O) (guess (trial p 0) (trial q 0) (trial p k) 2) =
      gather (cubic O) (trial q k 2) :=
    gather_eq (fun i _ => (first_two p q k 2 (by decide) i).symm)
  unfold flag
  rw [hg, only_parent, only_parent, only_parent, only_parent]
  rfl

theorem sharp (e : Int) (he : -4 ≤ e ∧ e ≤ 4) :
    ∃ p q : Int, center (-p) ≠ center (-q) ∧
      flag cubic (trial p 0) (trial q 0) (trial p 6) 1 O = e ∧
      center (trial q 6 3 O - guess (trial p 0) (trial q 0) (trial p 6) 3 O) =
        center (21845 * e) := by
  suffices h : ∃ p q : Int, center (-p) ≠ center (-q) ∧
      error4 (step 0 (center (-p))) (step 0 (center (-q)))
        (step (center 6) (center (-p))) (step (center 6) (center (-q))) = e by
    obtain ⟨p, q, hpq, hv⟩ := h
    rw [← prepared_flag] at hv
    refine ⟨p, q, hpq, hv, ?_⟩
    have clean : Clean cubic (trial p 0) (trial q 0) (trial p 6) (trial q 6) 1 O :=
      ⟨first_two p q 6 1 (by decide) O, fun i _ => first_two p q 6 2 (by decide) i⟩
    rw [← hv]
    exact first_law (run_evolve _ _ _) (run_evolve _ _ _) (run_evolve _ _ _)
      (run_evolve _ _ _) clean
  have hs : e = -4 ∨ e = -3 ∨ e = -2 ∨ e = -1 ∨ e = 0 ∨ e = 1 ∨ e = 2 ∨ e = 3 ∨ e = 4 :=
    by omega
  rcases hs with h | h | h | h | h | h | h | h | h <;> subst e
  · exact ⟨-1, 32767, by decide⟩
  · exact ⟨32766, 32767, by decide⟩
  · exact ⟨32766, 0, by decide⟩
  · exact ⟨0, 32767, by decide⟩
  · exact ⟨0, 1, by decide⟩
  · exact ⟨32767, 0, by decide⟩
  · exact ⟨0, 32766, by decide⟩
  · exact ⟨32767, 32766, by decide⟩
  · exact ⟨32767, -1, by decide⟩

/-! A consequence for a fixed two-value equality code in one output cell. -/

theorem equality_gap (ha : Run n a) (hb : Run n b) (hc : Run n c) (hd : Run n d)
    {t : Nat} {x : V} (h : Clean n a b c d t x)
    (same : d (t+2) x = a (t+2) x) (diff : c (t+2) x = b (t+2) x) :
    ∃ j : Int, -2 ≤ j ∧ j ≤ 2 ∧
      (a (t+2) x - b (t+2) x - 21845 * j) % 32768 = 0 := by
  have hf := first_law ha hb hc hd h
  unfold guess pred4 at hf
  rw [same, diff] at hf
  unfold center at hf
  have bounds : -4 ≤ flag n a b c t x ∧ flag n a b c t x ≤ 4 := error4_bounds _ _ _ _
  refine ⟨flag n a b c t x / 2, ?_, ?_, ?_⟩ <;> omega

theorem equality_no_wrap (ha : Run n a) (hb : Run n b) (hc : Run n c) (hd : Run n d)
    {t : Nat} {x : V} (h : Clean n a b c d t x)
    (same : d (t+2) x = a (t+2) x) (diff : c (t+2) x = b (t+2) x)
    (hw : gather (n x) (a (t+1)) + gather (n x) (guess a b c (t+1)) =
      gather (n x) (b (t+1)) + gather (n x) (c (t+1))) :
    (a (t+2) x - b (t+2) x) % 32768 = 0 := by
  have hr : center (d (t+2) x - guess a b c (t+2) x) ∈ ([-1,0,1] : List Int) := by
    rw [first_law ha hb hc hd h]
    exact no_sum_wrap _ _ _ _ hw
  unfold guess pred4 at hr
  rw [same, diff] at hr
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
  unfold center at hr
  omega

/-- The second input has three prepared copies. The first uses the lag. -/
def antipodal (p k : Int) : Hist Site :=
  evolve cubic (atSite O p) (fun i => if i ∈ [M, (-1,0,0), (0,1,0)] then k else 0)

theorem antipodal_bypass :
    (antipodal 0 0 2 O, antipodal (-32768) 0 2 O,
      antipodal 0 (-32768) 2 O, antipodal (-32768) (-32768) 2 O) =
      (0, -32768, -32768, 0) := by rfl

/-! Controls on actual cubic histories. -/

def port (p q k : Int) (t : Nat) (i : Site) : Int × Int × Int × Int :=
  (trial p 0 t i, trial q 0 t i, trial p k t i, trial q k t i)

theorem additive_summary : port 0 3 9 3 O = (0,1,1,2) := by rfl

theorem silence_and_bypass :
    port 0 (-1) 3 2 M = (0,-1,1,0) ∧
    port 0 (-1) 3 3 O = (0,0,0,0) ∧
    port 0 (-1) 3 3 (1,1,0) = (0,0,1,0) := by
  exact ⟨rfl, rfl, rfl⟩

theorem relay_and_loss :
    port 0 1 3 3 O = (0,0,0,1) ∧
    port 0 1 3 3 (1,1,0) = (0,0,1,1) ∧
    port 0 1 3 4 (0,1,0) = (0,0,0,1) ∧
    port 0 1 3 4 (-1,0,0) = (0,0,0,0) := by
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem lag_cancellation : port 0 1 3 5 O = (0,0,0,0) := by rfl

#print axioms restore
#print axioms rem3_bounds
#print axioms error4_bounds
#print axioms centered_eq
#print axioms three_inverse
#print axioms local_contrast
#print axioms nine_distinct
#print axioms no_sum_wrap
#print axioms gather_eq
#print axioms sum_wrap
#print axioms first_law
#print axioms flag_exact
#print axioms continuous_path
#print axioms three_history_cone
#print axioms whole_window
#print axioms run_evolve
#print axioms separate_slices
#print axioms first_two
#print axioms only_parent
#print axioms prepared_flag
#print axioms sharp
#print axioms equality_gap
#print axioms equality_no_wrap
#print axioms antipodal_bypass
#print axioms additive_summary
#print axioms silence_and_bypass
#print axioms relay_and_loss
#print axioms lag_cancellation

end RoundedRectangle
