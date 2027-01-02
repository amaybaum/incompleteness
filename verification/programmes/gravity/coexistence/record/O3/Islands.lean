import Copies
/-! O3.  Which columns can influence which, q = 2, stripes, raw rule on ℤ³.
`W` = the set of columns that carry (or will ever carry) anything: signals, gates, helpers, errors.
If every column outside `W` has at least two of its four side neighbours outside `W`, nothing ever enters it.
If moreover no column of a part `A ⊆ W` is adjacent to a column of `W` outside `A`, then `A` never notices the rest —
whatever is prepared there, voters included, and at any time. -/
namespace Islands
open Copies

/-- at least two of the four side neighbours of (x,y) lie outside W -/
def Free2 (W : Int → Int → Prop) (x y : Int) : Prop :=
  (¬ W (x-1) y ∧ ¬ W (x+1) y) ∨ (¬ W x (y-1) ∧ ¬ W x (y+1)) ∨
  ((¬ W (x-1) y ∨ ¬ W (x+1) y) ∧ (¬ W x (y-1) ∨ ¬ W x (y+1)))

/-- **Nothing leaves W.** Inside W anything may happen (errors, hands, gates) at any tick. -/
theorem closed {W : Int → Int → Prop} {w : Nat → Int → Int → Int → Bool}
    (thin : ∀ x y, ¬ W x y → Free2 W x y)
    (law : ∀ t x y z, ¬ W x y → LawAt w t x y z)
    (h0 : ∀ s < 2, ∀ x y z, ¬ W x y → w s x y z = false) :
    ∀ t x y z, ¬ W x y → w t x y z = false := by
  have key : ∀ t, (∀ x y z, ¬ W x y → w t x y z = false) ∧ (∀ x y z, ¬ W x y → w (t+1) x y z = false) := by
    intro t
    induction t with
    | zero => exact ⟨h0 0 (by omega), h0 1 (by omega)⟩
    | succ t ih =>
      refine ⟨ih.2, fun x y z h => ?_⟩
      have l := law t x y z h
      unfold LawAt at l
      simp only [ih.1 x y z h, ih.2 x y (z-1) h, ih.2 x y (z+1) h] at l
      rw [show t+1+1 = t+2 by omega, l]
      have two : (w (t+1) (x-1) y z = false ∧ w (t+1) (x+1) y z = false) ∨
          (w (t+1) x (y-1) z = false ∧ w (t+1) x (y+1) z = false) ∨
          ((w (t+1) (x-1) y z = false ∨ w (t+1) (x+1) y z = false) ∧
           (w (t+1) x (y-1) z = false ∨ w (t+1) x (y+1) z = false)) := by
        rcases thin x y h with ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩
        · exact .inl ⟨ih.2 _ _ _ a, ih.2 _ _ _ b⟩
        · exact .inr (.inl ⟨ih.2 _ _ _ a, ih.2 _ _ _ b⟩)
        · exact .inr (.inr ⟨a.imp (ih.2 _ _ _) (ih.2 _ _ _), b.imp (ih.2 _ _ _) (ih.2 _ _ _)⟩)
      revert two
      generalize w (t+1) (x-1) y z = a, w (t+1) (x+1) y z = b, w (t+1) x (y-1) z = c, w (t+1) x (y+1) z = d
      revert a b c d
      decide
  exact fun t => (key t).1

/-- the marks of a 0/1 field -/
def mk (X : Nat → Int → Int → Int → Int) : Nat → Int → Int → Int → Bool :=
  fun t x y z => decide (X t x y z ≠ bg t x y)

theorem rep {X} (b : Bin X) : X = field (mk X) := by
  funext t x y z
  have a := b t x y z; have c := bg01 t x y
  by_cases q : X t x y z = bg t x y
  · simp [field, mk, fl, q]
  · simp only [field, mk, fl, q, ne_eq, not_false_eq_true, decide_true, ite_true]; omega

/-- **Islands never talk.** `X`, `Y`: two worlds whose marks start inside W; outside A everything in W may differ and may be
tampered with at every tick; on A both obey the rule and start equal.  Then they agree on A for ever. -/
theorem islands {W A : Int → Int → Prop} {X Y : Nat → Int → Int → Int → Int} (bX : Bin X) (bY : Bin Y)
    (thin : ∀ x y, ¬ W x y → Free2 W x y)
    (sep : ∀ x y, A x y → (W (x-1) y → A (x-1) y) ∧ (W (x+1) y → A (x+1) y) ∧ (W x (y-1) → A x (y-1)) ∧ (W x (y+1) → A x (y+1)))
    (rX : ∀ t x y z, (A x y ∨ ¬ W x y) → RuleAt X t x y z) (rY : ∀ t x y z, (A x y ∨ ¬ W x y) → RuleAt Y t x y z)
    (cX : ∀ s < 2, ∀ x y z, ¬ W x y → X s x y z = bg s x y) (cY : ∀ s < 2, ∀ x y z, ¬ W x y → Y s x y z = bg s x y)
    (same : ∀ s < 2, ∀ x y z, A x y → X s x y z = Y s x y z) :
    ∀ t x y z, A x y → X t x y z = Y t x y z := by
  have lX : ∀ t x y z, (A x y ∨ ¬ W x y) → LawAt (mk X) t x y z := fun t x y z h => (law_iff ..).1 (rep bX ▸ rX t x y z h)
  have lY : ∀ t x y z, (A x y ∨ ¬ W x y) → LawAt (mk Y) t x y z := fun t x y z h => (law_iff ..).1 (rep bY ▸ rY t x y z h)
  have oX := closed (w := mk X) thin (fun t x y z h => lX t x y z (.inr h)) (fun s hs x y z h => by simp [mk, cX s hs x y z h])
  have oY := closed (w := mk Y) thin (fun t x y z h => lY t x y z (.inr h)) (fun s hs x y z h => by simp [mk, cY s hs x y z h])
  have key : ∀ t, (∀ x y z, A x y → mk X t x y z = mk Y t x y z) ∧ (∀ x y z, A x y → mk X (t+1) x y z = mk Y (t+1) x y z) := by
    intro t
    induction t with
    | zero => exact ⟨fun x y z h => by simp [mk, same 0 (by omega) x y z h], fun x y z h => by simp [mk, same 1 (by omega) x y z h]⟩
    | succ t ih =>
      refine ⟨ih.2, fun x y z h => ?_⟩
      have side : ∀ a b, (W a b → A a b) → mk X (t+1) a b z = mk Y (t+1) a b z := fun a b g => by
        by_cases c : W a b
        · exact ih.2 a b z (g c)
        · rw [oX _ a b z c, oY _ a b z c]
      have l := lX t x y z (.inl h)
      have l' := lY t x y z (.inl h)
      unfold LawAt at l l'
      have s := sep x y h
      rw [show t+1+1 = t+2 by omega, l, l', ih.1 x y z h, ih.2 x y (z-1) h, ih.2 x y (z+1) h,
        side _ _ s.1, side _ _ s.2.1, side _ _ s.2.2.1, side _ _ s.2.2.2]
  intro t x y z h
  rw [rep bX, rep bY]; unfold field; rw [(key t).1 x y z h]
end Islands
#print axioms Islands.closed
#print axioms Islands.islands
