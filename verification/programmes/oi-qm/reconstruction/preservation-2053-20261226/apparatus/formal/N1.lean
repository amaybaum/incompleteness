import Std

/-!
# N1 on the full cubic lattice

A slot is one more than the physical tick. Thus slots 0 and 1 mean ticks
−1 and 0, the two start slices. The Boolean start index is false for the
previous slice and true for the current slice. A true colour means even
coordinate sum plus physical tick.

All histories below are mathematical histories of *unforced* starts.
Splicing is an operation on alternative starts, never an in-run write.
-/
namespace N1

structure Site where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq

abbrev Start := Bool → Site → Bool
abbrev History := Nat → Site → Bool
abbrev Key := Bool × Site

def origin : Site := ⟨0, 0, 0⟩

def neighbours (p : Site) : List Site :=
  [⟨p.x + 1, p.y, p.z⟩, ⟨p.x - 1, p.y, p.z⟩,
   ⟨p.x, p.y + 1, p.z⟩, ⟨p.x, p.y - 1, p.z⟩,
   ⟨p.x, p.y, p.z + 1⟩, ⟨p.x, p.y, p.z - 1⟩]

/-- Nat division gives the floor. Int subtraction avoids saturation at zero. -/
def update (previous : Bool) (bits : List Bool) : Bool :=
  let S := (bits.map Bool.toNat).sum
  let rounded : Nat := (S + 1) / 3
  decide (((rounded : Int) - (previous.toNat : Int)) % 2 = 1)

def history (a : Start) : History
  | 0, p => a false p
  | 1, p => a true p
  | n+2, p => update (history a n p) ((neighbours p).map (history a (n+1)))

def colour (n : Nat) (p : Site) : Bool :=
  decide ((p.x + p.y + p.z + (n : Int) - 1) % 2 = 0)

def initialColour (k : Key) : Bool := colour k.1.toNat k.2

theorem colour_prev (n : Nat) (p : Site) : colour n p = colour (n+2) p := by
  unfold colour
  apply decide_eq_decide.mpr
  omega

theorem colour_neighbour (n : Nat) (p q : Site) (h : q ∈ neighbours p) :
    colour (n+1) q = colour (n+2) p := by
  unfold colour
  apply decide_eq_decide.mpr
  simp [neighbours] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl <;> dsimp <;> omega

theorem colour_next (n : Nat) (p : Site) : colour (n+1) p = !colour n p := by
  unfold colour
  rw [← decide_not, decide_eq_decide]
  omega

private theorem twoStep {P : Nat → Prop} (base0 : P 0) (base1 : P 1)
    (step : ∀ n, P n → P (n+1) → P (n+2)) (n : Nat) : P n := by
  have both (k : Nat) : P k ∧ P (k+1) := by
    induction k with
    | zero => exact ⟨base0, base1⟩
    | succ i ih => exact ⟨ih.2, step i ih.1 ih.2⟩
  exact (both n).1

/-- A finite list of sufficient start coordinates. Repetitions are harmless.
This includes all incoming paths irrespective of any apparatus boundary. -/
def past : Nat → Site → List Key
  | 0, p => [(false,p)]
  | 1, p => [(true,p)]
  | n+2, p => past n p ++ (neighbours p).flatMap (past (n+1))

theorem past_colour (n : Nat) (p : Site) (k : Key) (hk : k ∈ past n p) :
    initialColour k = colour n p := by
  induction n using twoStep generalizing p with
  | base0 => simp only [past, List.mem_singleton] at hk; subst k; rfl
  | base1 => simp only [past, List.mem_singleton] at hk; subst k; rfl
  | step n ih0 ih1 =>
    rw [past, List.mem_append, List.mem_flatMap] at hk
    rcases hk with h | ⟨q,hq,h⟩
    · exact (ih0 p h).trans (colour_prev n p)
    · exact (ih1 q h).trans (colour_neighbour n p q hq)

def Agree (D : List Key) (a b : Start) : Prop :=
  ∀ k ∈ D, a k.1 k.2 = b k.1 k.2

theorem history_congr (a b : Start) (n : Nat) (p : Site)
    (h : Agree (past n p) a b) : history a n p = history b n p := by
  induction n using twoStep generalizing p with
  | base0 => exact h (false,p) (by simp [past])
  | base1 => exact h (true,p) (by simp [past])
  | step n ih0 ih1 =>
    have hp : history a n p = history b n p := by
      apply ih0
      exact fun k hk => h k (by rw [past]; exact List.mem_append.mpr (.inl hk))
    have hq : (neighbours p).map (history a (n+1)) =
        (neighbours p).map (history b (n+1)) := by
      apply List.map_congr_left
      intro q hq
      apply ih1
      intro k hk
      apply h
      rw [past, List.mem_append, List.mem_flatMap]
      exact .inr ⟨q,hq,hk⟩
    rw [history, history, hp, hq]

theorem history_sector (a b : Start) (n : Nat) (p : Site)
    (h : ∀ k : Key, initialColour k = colour n p → a k.1 k.2 = b k.1 k.2) :
    history a n p = history b n p :=
  history_congr a b n p fun k hk => h k (past_colour n p k hk)

def splice (a b : Start) : Start :=
  fun i p => if initialColour (i,p) then a i p else b i p

/-- One identity for every site, slot, path and finite observation window. -/
theorem history_splice (a b : Start) :
    history (splice a b) =
      fun n p => if colour n p then history a n p else history b n p := by
  funext n p
  cases hc : colour n p <;> simp only [Bool.false_eq_true, ↓reduceIte]
  · apply history_sector
    intro k hk
    simp [splice, hk, hc]
  · apply history_sector
    intro k hk
    simp [splice, hk, hc]

/-- Two consecutive entries at a fixed site, starting at physical tick t. -/
def target (p : Site) (t : Nat) (a : Start) : Bool × Bool :=
  (history a (t+1) p, history a (t+2) p)

def Closed (E : Start → Prop) : Prop :=
  ∀ a b, E a → E b → E (splice a b)

theorem target_splice (p : Site) (t : Nat) (a b : Start) :
    target p t (splice a b) =
    if colour (t+1) p then ((target p t a).1, (target p t b).2)
    else ((target p t b).1, (target p t a).2) := by
  unfold target
  have hc : colour (t+2) p = !colour (t+1) p := colour_next (t+1) p
  simp only [history_splice, hc]
  cases colour (t+1) p <;> rfl

/-- The accepted target support is rectangular. The witness is the
corresponding splice, with its order determined by the site and tick. -/
theorem target_rectangle (p : Site) (t : Nat) (E : Start → Prop) (hc : Closed E)
    (a b : Start) (ha : E a) (hb : E b) :
    ∃ d, E d ∧ target p t d = ((target p t a).1, (target p t b).2) := by
  cases h : colour (t+1) p with
  | false => exact ⟨splice b a, hc b a hb ha, by rw [target_splice, h]; rfl⟩
  | true => exact ⟨splice a b, hc a b ha hb, by rw [target_splice, h]; rfl⟩

def Occurs (p : Site) (t : Nat) (E : Start → Prop) (x y : Bool) : Prop :=
  ∃ a, E a ∧ target p t a = (x,y)

theorem cross_pair {p : Site} {t : Nat} {E : Start → Prop} {x y u v : Bool}
    (hc : Closed E) (h₁ : Occurs p t E x y) (h₂ : Occurs p t E u v) :
    Occurs p t E x v := by
  obtain ⟨a, ha, hxy⟩ := h₁
  obtain ⟨b, hb, huv⟩ := h₂
  obtain ⟨d, hd, heq⟩ := target_rectangle p t E hc a b ha hb
  exact ⟨d, hd, by rw [heq, hxy, huv]⟩

/-- false denotes U (equal), true denotes V (opposite). -/
def partner (v x : Bool) : Bool := if v then !x else x

def ExactSupport (p : Site) (t : Nat) (E : Start → Prop) (v : Bool) : Prop :=
  ∀ x y, Occurs p t E x y ↔ y = partner v x

/-- Requires both advertised outcomes and excludes extraneous outcomes.
The premise does not require that acceptance itself be a parity test. -/
theorem no_exact_support (p : Site) (t : Nat) (E : Start → Prop)
    (hc : Closed E) (v : Bool) : ¬ ExactSupport p t E v := by
  intro h
  have h₀ := (h false (partner v false)).mpr rfl
  have h₁ := (h true (partner v true)).mpr rfl
  have bad := (h false (partner v true)).mp (cross_pair hc h₀ h₁)
  cases v <;> simp [partner] at bad

theorem origin_no_exact (E : Start → Prop) (hc : Closed E) :
    ¬ ExactSupport origin 2 E false ∧ ¬ ExactSupport origin 2 E true :=
  ⟨no_exact_support origin 2 E hc false, no_exact_support origin 2 E hc true⟩

/- Nonvacuity and a control with the closure hypothesis removed. -/

def uniform (x : Bool) : Start := fun _ _ => x

theorem history_uniform (x : Bool) (n : Nat) (p : Site) :
    history (uniform x) n p = x := by
  induction n using twoStep generalizing p with
  | base0 => rfl
  | base1 => rfl
  | step n ih0 ih1 =>
    have h : history (uniform x) (n+1) = fun _ => x := funext ih1
    rw [history, ih0, h]
    simp only [neighbours, List.map_cons, List.map_nil]
    cases x <;> decide

theorem all_closed : Closed (fun _ => True) := fun _ _ _ _ => trivial

theorem all_pairs (p : Site) (t : Nat) (x y : Bool) :
    Occurs p t (fun _ => True) x y := by
  have diag (z : Bool) : Occurs p t (fun _ => True) z z :=
    ⟨uniform z, trivial, by simp [target, history_uniform]⟩
  exact cross_pair all_closed (diag x) (diag y)

/-- An external grouping of finished pairs. No physical selector is posited. -/
def sorted (p : Site) (t : Nat) (v : Bool) (a : Start) : Prop :=
  (target p t a).2 = partner v (target p t a).1

theorem sorted_exact (p : Site) (t : Nat) (v : Bool) :
    ExactSupport p t (sorted p t v) v := by
  intro x y
  constructor
  · rintro ⟨a, h, e⟩
    unfold sorted at h
    rwa [e] at h
  · intro h
    obtain ⟨a, _, e⟩ := all_pairs p t x y
    exact ⟨a, by unfold sorted; rw [e]; exact h, e⟩

theorem sorted_not_closed (p : Site) (t : Nat) (v : Bool) :
    ¬ Closed (sorted p t v) :=
  fun hc => no_exact_support p t _ hc v (sorted_exact p t v)

/- Arbitrary sector-local functions of the whole history. A response may
itself be a sequence of positions, times, failures, memory or actions.
Modes are separate parameters, without an assumption of statistical
independence. There is no argument allowing either function to consult
the other sector. -/

abbrev View (c : Bool) := (n : Nat) → { p : Site // colour n p = c } → Bool

def view (c : Bool) (a : Start) : View c :=
  fun n p => history a n p.val

theorem sector_view_splice (c : Bool) (a b : Start) :
    view c (splice a b) = if c then view c a else view c b := by
  cases c <;> funext n p <;> simp [view, history_splice, p.property]

theorem responses_splice {M N L R : Type}
    (f : M → View true → L) (g : N → View false → R)
    (m : M) (k : N) (a b : Start) :
    (f m (view true (splice a b)), g k (view false (splice a b))) =
    (f m (view true a), g k (view false b)) := by
  simp [sector_view_splice]

/-- A selected output may depend on the entire history of its colour.
This is a mathematical upper bound on possible sector-local readouts. -/
def separate (f : View true → Prop) (g : View false → Prop) (a : Start) : Prop :=
  f (view true a) ∧ g (view false a)

theorem separate_closed (f : View true → Prop) (g : View false → Prop) :
    Closed (separate f g) := by
  intro a b ha hb
  unfold separate
  simpa only [sector_view_splice, Bool.false_eq_true, ↓reduceIte] using
    And.intro ha.1 hb.2

theorem separate_no_exact (p : Site) (t : Nat)
    (f : View true → Prop) (g : View false → Prop) (v : Bool) :
    ¬ ExactSupport p t (separate f g) v :=
  no_exact_support p t _ (separate_closed f g) v

/- Passage from possible pairs to positive-probability pairs. We use
only the following properties of positivity. A probability law would
still need to supply them. A finite trigger can have a different
witness list for each accepted start. -/

def FinitelyWitnessed (E : Start → Prop) : Prop :=
  ∀ a, E a → ∃ D : List Key, ∀ b, Agree D a b → E b

structure FullSupport (Pos : (Start → Prop) → Prop) : Prop where
  inhabited : ∀ E, Pos E → ∃ a, E a
  monotone : ∀ E F, (∀ a, E a → F a) → Pos E → Pos F
  cylinder : ∀ a D, Pos (Agree D a)

theorem positive_iff_occurs (Pos : (Start → Prop) → Prop) (hs : FullSupport Pos)
    (p : Site) (t : Nat) (E : Start → Prop) (hf : FinitelyWitnessed E) (x y : Bool) :
    Pos (fun a => E a ∧ target p t a = (x,y)) ↔ Occurs p t E x y := by
  constructor
  · exact hs.inhabited _
  · rintro ⟨a,ha,hxy⟩
    obtain ⟨D,hd⟩ := hf a ha
    let W := D ++ (past (t+1) p ++ past (t+2) p)
    apply hs.monotone (Agree W a) _ _ (hs.cylinder a W)
    intro b h
    have h₀ : Agree D a b := fun k hk => h k (List.mem_append.mpr (.inl hk))
    have h₁ : Agree (past (t+1) p) a b :=
      fun k hk => h k (List.mem_append.mpr (.inr (List.mem_append.mpr (.inl hk))))
    have h₂ : Agree (past (t+2) p) a b :=
      fun k hk => h k (List.mem_append.mpr (.inr (List.mem_append.mpr (.inr hk))))
    refine ⟨hd b h₀, ?_⟩
    unfold target
    rw [← history_congr a b _ _ h₁, ← history_congr a b _ _ h₂]
    exact hxy

theorem no_exact_positive_support (Pos : (Start → Prop) → Prop) (hs : FullSupport Pos)
    (p : Site) (t : Nat) (E : Start → Prop) (hf : FinitelyWitnessed E)
    (hc : Closed E) (v : Bool) :
    ¬ (∀ x y, Pos (fun a => E a ∧ target p t a = (x,y)) ↔ y = partner v x) := by
  intro h
  apply no_exact_support p t E hc v
  intro x y
  exact (positive_iff_occurs Pos hs p t E hf x y).symm.trans (h x y)

theorem all_pairs_positive (Pos : (Start → Prop) → Prop) (hs : FullSupport Pos)
    (p : Site) (t : Nat) (x y : Bool) :
    Pos (fun a => target p t a = (x,y)) := by
  have hf : FinitelyWitnessed (fun _ => True) := fun _ _ => ⟨[], fun _ _ => trivial⟩
  simpa using (positive_iff_occurs Pos hs p t _ hf x y).mpr (all_pairs p t x y)

end N1
