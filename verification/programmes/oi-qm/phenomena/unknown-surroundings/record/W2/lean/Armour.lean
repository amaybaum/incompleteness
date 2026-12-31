/-! Rounded rule, q = 2, on any cell set with six neighbours (core Lean).
`armour`: a region R whose outer cells ("skin") see, inside R, two pairs of opposite values, is untouched by everything outside R.
`peel_bound`: protection of this local kind costs at least one prepared cell per tick for a finite region. -/
namespace Armour
variable {α : Type}

def cnt (f : Fin 6 → Bool) : Nat :=
  (f 0).toNat + (f 1).toNat + (f 2).toNat + (f 3).toNat + (f 4).toNat + (f 5).toNat
/-- toggle the older value iff 2, 3 or 4 neighbours are 1 -/
def fire (n : Nat) : Bool := decide (((n + 1) / 3) % 2 = 1)
def RuleOn (nb : α → Fin 6 → α) (R : α → Prop) (X : Nat → α → Bool) : Prop :=
  ∀ t r, R r → X (t+2) r = xor (X t r) (fire (cnt fun k => X (t+1) (nb r k)))

def mk (a b c d e g : Bool) : Fin 6 → Bool := fun m => if m = 0 then a else if m = 1 then b else if m = 2 then c else if m = 3 then d else if m = 4 then e else g
theorem mk_eta (f : Fin 6 → Bool) : mk (f 0) (f 1) (f 2) (f 3) (f 4) (f 5) = f := by
  funext m
  match m with
  | ⟨0, _⟩ => rfl
  | ⟨1, _⟩ => rfl
  | ⟨2, _⟩ => rfl
  | ⟨3, _⟩ => rfl
  | ⟨4, _⟩ => rfl
  | ⟨5, _⟩ => rfl

/-- two disjoint pairs of opposite values among the six give 2, 3 or 4 ones -/
theorem fire_pairs : ∀ (i j k l : Fin 6), i ≠ j → k ≠ l → i ≠ k → i ≠ l → j ≠ k → j ≠ l →
    ∀ a b c d e g : Bool, mk a b c d e g i ≠ mk a b c d e g j → mk a b c d e g k ≠ mk a b c d e g l →
    fire (cnt (mk a b c d e g)) = true := by decide +kernel

theorem fire_pairs' (f : Fin 6 → Bool) (i j k l : Fin 6) (h : i ≠ j ∧ k ≠ l ∧ i ≠ k ∧ i ≠ l ∧ j ≠ k ∧ j ≠ l)
    (a : f i ≠ f j) (b : f k ≠ f l) : fire (cnt f) = true := by
  have key := fire_pairs i j k l h.1 h.2.1 h.2.2.1 h.2.2.2.1 h.2.2.2.2.1 h.2.2.2.2.2 (f 0) (f 1) (f 2) (f 3) (f 4) (f 5)
  rw [mk_eta] at key
  exact key a b

/-- In the history Y the cell r has, inside R, two disjoint pairs of neighbours with opposite values at every tick. -/
def Skin (nb : α → Fin 6 → α) (R : α → Prop) (Y : Nat → α → Bool) (r : α) : Prop :=
  ∃ i j k l : Fin 6, (i ≠ j ∧ k ≠ l ∧ i ≠ k ∧ i ≠ l ∧ j ≠ k ∧ j ≠ l) ∧ R (nb r i) ∧ R (nb r j) ∧ R (nb r k) ∧ R (nb r l) ∧
    ∀ t, Y t (nb r i) ≠ Y t (nb r j) ∧ Y t (nb r k) ≠ Y t (nb r l)

/-- **Armour.** Every cell of R has all six neighbours in R or is a skin cell of the wanted history Y.
Then any world X that starts like Y inside R equals Y inside R for ever.  Nothing is assumed about X outside R,
not even that it obeys the rule there. -/
theorem armour (nb : α → Fin 6 → α) (R : α → Prop) (X Y : Nat → α → Bool)
    (hR : ∀ r, R r → (∀ k, R (nb r k)) ∨ Skin nb R Y r)
    (hX : RuleOn nb R X) (hY : RuleOn nb R Y)
    (h0 : ∀ r, R r → X 0 r = Y 0 r) (h1 : ∀ r, R r → X 1 r = Y 1 r) : ∀ t r, R r → X t r = Y t r := by
  have both : ∀ t, (∀ r, R r → X t r = Y t r) ∧ (∀ r, R r → X (t+1) r = Y (t+1) r) := by
    intro t
    induction t with
    | zero => exact ⟨h0, h1⟩
    | succ t ih =>
      refine ⟨ih.2, fun r hr => ?_⟩
      show X (t+2) r = Y (t+2) r
      rw [hX t r hr, hY t r hr, ih.1 r hr]
      rcases hR r hr with h | ⟨i, j, k, l, d, a, b, c, e, op⟩
      · have : (fun k => X (t+1) (nb r k)) = fun k => Y (t+1) (nb r k) := by funext k; exact ih.2 _ (h k)
        rw [this]
      · have oy := op (t+1)
        rw [fire_pairs' (fun k => Y (t+1) (nb r k)) i j k l d oy.1 oy.2, fire_pairs' (fun k => X (t+1) (nb r k)) i j k l d]
        · show X (t+1) _ ≠ X (t+1) _; rw [ih.2 _ a, ih.2 _ b]; exact oy.1
        · show X (t+1) _ ≠ X (t+1) _; rw [ih.2 _ c, ih.2 _ e]; exact oy.2
  exact fun t => (both t).1

/-! ### Confinement in quiet space (value 0): a set C such that no outside cell has two neighbours in C -/
theorem fire_le_one (f : Fin 6 → Bool) (h : cnt f ≤ 1) : fire (cnt f) = false := by
  have : ∀ m : Fin 2, fire m.val = false := by decide
  exact this ⟨cnt f, by omega⟩

theorem confined (nb : α → Fin 6 → α) (C : α → Prop) (X : Nat → α → Bool)
    (hC : ∀ r, ¬ C r → ∀ f : Fin 6 → Bool, (∀ k, ¬ C (nb r k) → f k = false) → cnt f ≤ 1)
    (hX : RuleOn nb (fun r => ¬ C r) X) (h0 : ∀ r, ¬ C r → X 0 r = false) (h1 : ∀ r, ¬ C r → X 1 r = false) :
    ∀ t r, ¬ C r → X t r = false := by
  have both : ∀ t, (∀ r, ¬ C r → X t r = false) ∧ (∀ r, ¬ C r → X (t+1) r = false) := by
    intro t
    induction t with
    | zero => exact ⟨h0, h1⟩
    | succ t ih =>
      refine ⟨ih.2, fun r hr => ?_⟩
      show X (t+2) r = false
      rw [hX t r hr, ih.1 r hr, fire_le_one _ (hC r hr _ fun k hk => ih.2 _ hk)]; rfl
  exact fun t => (both t).1

/-- Two histories that are quiet off C and start alike on a part D of C, D without neighbours in the rest of C, stay alike on D. -/
theorem sealed (nb : α → Fin 6 → α) (C D : α → Prop) (X Y : Nat → α → Bool)
    (hD : ∀ r, D r → ∀ k, D (nb r k) ∨ ¬ C (nb r k))
    (qX : ∀ t r, ¬ C r → X t r = false) (qY : ∀ t r, ¬ C r → Y t r = false)
    (hX : RuleOn nb D X) (hY : RuleOn nb D Y) (h0 : ∀ r, D r → X 0 r = Y 0 r) (h1 : ∀ r, D r → X 1 r = Y 1 r) :
    ∀ t r, D r → X t r = Y t r := by
  have both : ∀ t, (∀ r, D r → X t r = Y t r) ∧ (∀ r, D r → X (t+1) r = Y (t+1) r) := by
    intro t
    induction t with
    | zero => exact ⟨h0, h1⟩
    | succ t ih =>
      refine ⟨ih.2, fun r hr => ?_⟩
      show X (t+2) r = Y (t+2) r
      have : (fun k => X (t+1) (nb r k)) = fun k => Y (t+1) (nb r k) := by
        funext k
        rcases hD r hr k with h | h
        · exact ih.2 _ h
        · rw [qX _ _ h, qY _ _ h]
      rw [hX t r hr, hY t r hr, ih.1 r hr, this]
  exact fun t => (both t).1

/-! ### Price: at least one cell per tick -/
/-- Peeling: whenever something is still left after one more step, at least one cell was lost in that step.
Then a set that is not empty after T steps had more than T cells. -/
theorem peel_bound {β : Type} (S : Nat → List β) (lose : ∀ i, S (i+1) ≠ [] → (S (i+1)).length < (S i).length) :
    ∀ T, S T ≠ [] → (S T).length + T ≤ (S 0).length := by
  intro T
  induction T with
  | zero => intro _; omega
  | succ T ih =>
    intro h
    have a := lose T h
    have b := ih (by intro e; rw [e] at a; simp at a)
    omega
end Armour
#print axioms Armour.armour
#print axioms Armour.confined
#print axioms Armour.sealed
#print axioms Armour.peel_bound
