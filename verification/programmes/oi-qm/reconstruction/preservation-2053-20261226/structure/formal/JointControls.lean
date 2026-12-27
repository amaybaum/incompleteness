import Joint

/-!
# Independent word channels and explicit finite controls

All counts here include every ticket. The source word is fixed before
the noise tickets are used. The two stations are supplied classical
controls for the logic, with no claim that N1 prepares them.
-/
namespace JointControls
open Joint

variable {X Y : Type}

/-- Cartesian product of two uniform lists. -/
def product (u : List X) (v : List Y) : List (X × Y) :=
  u.flatMap fun a => v.map fun b => (a,b)

theorem product_count [DecidableEq X] [DecidableEq Y] (u : List X) (v : List Y) (x : X) (y : Y) :
    (product u v).count (x,y) = u.count x * v.count y := by
  have row (a : X) :
      (v.map (fun b => (a,b))).count (x,y) = if a = x then v.count y else 0 := by
    by_cases e : a = x
    · subst a
      induction v with
      | nil => simp
      | cons b v ih => simp [List.count_cons, ih, beq_iff_eq]
    · rw [if_neg e, List.count_eq_zero]
      simp [e]
  induction u with
  | nil => simp [product]
  | cons a u ih =>
    change ((v.map (fun b => (a,b))) ++ product u v).count (x,y) = _
    rw [List.count_append, row, ih, List.count_cons]
    by_cases e : a = x <;> simp [e, beq_iff_eq, Nat.add_mul, Nat.add_comm]

theorem cell_balance (a b c d : Nat) :
    a*c + b*d = a*d + b*c ↔ a = b ∨ c = d := by
  have e : ((a : Int) - b) * ((c : Int) - d) =
      ((a*c + b*d : Nat) : Int) - ((a*d + b*c : Nat) : Int) := by
    simp only [Int.natCast_mul, Int.natCast_add]
    grind
  rw [← Int.ofNat_inj, ← Int.sub_eq_zero, ← e, Int.mul_eq_zero, Int.sub_eq_zero,
    Int.sub_eq_zero, Int.ofNat_inj, Int.ofNat_inj]

/-- For a probability application, take nonempty u₀,u₁ of equal length and
nonempty v₀,v₁ of equal length. The exact multiset identity is general.
It concerns the full pair returned by ONE joint procedure. -/
theorem product_hiding_iff (u₀ u₁ : List X) (v₀ v₁ : List Y) :
    List.Perm (product u₀ v₀ ++ product u₁ v₁)
      (product u₀ v₁ ++ product u₁ v₀) ↔ u₀.Perm u₁ ∨ v₀.Perm v₁ := by
  classical
  rw [List.perm_iff_count, List.perm_iff_count, List.perm_iff_count]
  constructor
  · intro h
    by_cases e : ∀ x, u₀.count x = u₁.count x
    · exact .inl e
    right
    simp only [Classical.not_forall] at e
    obtain ⟨x,ne⟩ := e
    intro y
    have k := h (x,y)
    simp only [List.count_append, product_count, cell_balance] at k
    exact k.resolve_left ne
  · rintro h ⟨x,y⟩
    simp only [List.count_append, product_count, cell_balance]
    exact h.imp (fun f => f x) (fun g => g y)

abbrev Word := Bool × Bool

/-- A local register controls a subsequent transfer. The outputs are the
remaining and delivered loads. No station sees the other station. -/
def transfer (request loaded : Bool) : Word := (loaded && !request, loaded && request)

def register (content mask : Bool) : Bool := content ^^ mask

def delivered (content mask : Bool) : Bool := (transfer (register content mask) true).2

def action (x y : Bool) (rs : Word) : Word :=
  (delivered x rs.1, delivered y rs.2)

theorem effect_and_removal :
    (∀ z, transfer z false = (false,false)) ∧
    (∀ z, transfer z true = (!z,z)) ∧
    (∀ x r, delivered (!x) r = !delivered x r) := by decide

def matched (f : Bool → Bool → Word → Word) (l : List Word) (cross : Bool) :=
  l.map (f false cross) ++ l.map (f true (!cross))

def blocked (right c x y : Bool) := if right then action x c else action c y

/-- Either fixed input removes the contrast in the *whole* action law
under any common list of backgrounds. These are supplied controls. -/
theorem cut_either (noise : List Word) (right c : Bool) :
    List.Perm (matched (blocked right c) noise false) (matched (blocked right c) noise true) := by
  cases right
  · exact List.perm_append_comm
  · exact .rfl

def coupled : List Word :=
  [(false,false),(false,false),(false,false),(false,true),
   (true,false),(true,true),(true,true),(true,true)]

def fresh : List Word := product [false,true] [false,true]
def clear : List Word := [(false,false)]

def trials (x y : Bool) := coupled.map (action x y)

theorem fresh_counts :
    ∀ x y a b, (fresh.map (action x y)).count (a,b) = 1 := by decide

/-- Exact launch counts and positive support of every action pair. -/
theorem coupled_counts :
    ∀ x y : Bool, (trials x y).length = 8 ∧
      (trials x y).count (true,true) = (if x = y then 3 else 1) ∧
      (∀ z, ((trials x y).map Prod.fst).count z = 4) ∧
      (∀ z, ((trials x y).map Prod.snd).count z = 4) ∧
      (∀ r s, (r,s) ∈ trials x y) := by decide

/-- Full access to a station's delivered load. Other local operations
postprocessing this load are also covered by Determines.post. -/
def direct : Menu Bool where
  Test := Unit
  Out _ := Bool
  run _ := id

theorem same_marginals (x y x' y' : Bool) :
    Same direct ((trials x y).map Prod.fst) ((trials x' y').map Prod.fst) ∧
    Same direct ((trials x y).map Prod.snd) ((trials x' y').map Prod.snd) := by
  have l := coupled_counts x y
  have r := coupled_counts x' y'
  constructor
  · apply Same.of_perm direct (by simp [l.1])
    exact List.perm_iff_count.mpr fun z => (l.2.2.1 z).trans (r.2.2.1 z).symm
  · apply Same.of_perm direct (by simp [l.1])
    exact List.perm_iff_count.mpr fun z => (l.2.2.2.1 z).trans (r.2.2.2.1 z).symm

/-- The same complete right path at each ticket does not suffice if the
local law was compared *before* conditioning on that path. -/
theorem fixed_paths_different_joint (x y : Bool) :
    (∀ rs, (action x y rs).2 = (action (!x) y rs).2) ∧
    ¬ List.Perm (trials x y) (trials (!x) y) := by
  refine ⟨fun _ => rfl, ?_⟩
  intro h
  have e := h.count_eq (true,true)
  rw [(coupled_counts x y).2.1, (coupled_counts (!x) y).2.1] at e
  cases x <;> cases y <;> simp at e

/-- Conditioning on the right noise exposes the failed premise. -/
theorem conditional_failure :
    ∀ x s : Bool, let slice := coupled.filter (fun rs => rs.2 == s)
      slice.length = 4 ∧
      (slice.map (fun rs => delivered x rs.1)).count true =
        (if x = s then 1 else 3) := by decide

theorem recoupling_counter : ¬ Robust direct direct (fun p => p) := by
  intro h
  obtain ⟨l,r⟩ := same_marginals false false true false
  have e := h l r
  exact (fixed_paths_different_joint false false).2 (by simpa using e)

def U (l : List Word) := matched action l false
def V (l : List Word) := matched action l true

/-- Compare equal and unequal fair sources. A joint count is a diagnostic
of co-delivery. It confers no equality gate on either recipient. -/
theorem source_counts :
    (U coupled).length = 16 ∧ (V coupled).length = 16 ∧
    (U coupled).count (true,true) = 6 ∧ (V coupled).count (true,true) = 2 ∧
    (U fresh).length = 8 ∧ (V fresh).length = 8 ∧
    (∀ a b, (U fresh).count (a,b) = 2 ∧ (V fresh).count (a,b) = 2) ∧
    (U clear).length = 2 ∧ (V clear).length = 2 ∧
    (U clear).count (true,true) = 1 ∧ (V clear).count (true,true) = 0 := by decide

/-- Both matched sources have identical local marginals even with clean
registers, and both actions together tell them apart. -/
theorem clean_marginals :
    List.Perm ((U clear).map Prod.fst) ((V clear).map Prod.fst) ∧
    List.Perm ((U clear).map Prod.snd) ((V clear).map Prod.snd) ∧
    ¬ List.Perm (U clear) (V clear) := by
  refine ⟨.rfl, .swap _ _ [], ?_⟩
  intro h
  have e := h.count_eq (true,true)
  exact (by decide : (U clear).count (true,true) ≠ (V clear).count (true,true)) e

end JointControls
