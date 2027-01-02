/-! Raw rule, q = 2, on any cell set with six neighbours. Values are Bool. Core Lean only.
A prepared background is a colouring g; its exact value at slice t is g xor (t/2 odd).
Live = cells that may carry anything. If every other cell has two like and two unlike neighbours that are not live,
the background off the live set is exact for ever, whatever the live cells contain and whatever noise strikes them. -/
namespace Shield
variable {α : Type}

def cnt (f : Fin 6 → Bool) : Nat :=
  (f 0).toNat + (f 1).toNat + (f 2).toNat + (f 3).toNat + (f 4).toNat + (f 5).toNat

/-- the rounded rule for q = 2: toggle the older value iff 2, 3 or 4 neighbours are 1 -/
def fire (n : Nat) : Bool := decide (((n + 1) / 3) % 2 = 1)

def ph (t : Nat) : Bool := decide ((t / 2) % 2 = 1)
def back (g : α → Bool) (t : Nat) (r : α) : Bool := xor (g r) (ph t)

theorem fire_iff (n : Nat) (h : n ≤ 6) : fire n = decide (2 ≤ n ∧ n ≤ 4) := by
  have : ∀ m : Fin 7, fire m.val = decide (2 ≤ m.val ∧ m.val ≤ 4) := by decide
  exact this ⟨n, by omega⟩

theorem pick (P : Fin 6 → Prop) (h0 : P 0) (h1 : P 1) (h2 : P 2) (h3 : P 3) (h4 : P 4) (h5 : P 5) :
    ∀ i, P i := by
  intro i
  match i with
  | ⟨0, _⟩ => exact h0
  | ⟨1, _⟩ => exact h1
  | ⟨2, _⟩ => exact h2
  | ⟨3, _⟩ => exact h3
  | ⟨4, _⟩ => exact h4
  | ⟨5, _⟩ => exact h5

theorem two_true (f : Fin 6 → Bool) : ∀ i j : Fin 6, i ≠ j → f i = true → f j = true → 2 ≤ cnt f := by
  apply pick <;> apply pick <;> intro h a b <;>
    first
    | exact absurd rfl h
    | (simp only [cnt, a, b, Bool.toNat_true]; omega)

theorem two_false (f : Fin 6 → Bool) : ∀ i j : Fin 6, i ≠ j → f i = false → f j = false → cnt f ≤ 4 := by
  have le1 : ∀ i, (f i).toNat ≤ 1 := fun i => by cases f i <;> decide
  have := le1 0; have := le1 1; have := le1 2; have := le1 3; have := le1 4; have := le1 5
  apply pick <;> apply pick <;> intro h a b <;>
    first
    | exact absurd rfl h
    | (simp only [cnt, a, b, Bool.toNat_false]; omega)

theorem cnt_mid (f : Fin 6 → Bool) (i j k l : Fin 6) (hij : i ≠ j) (hkl : k ≠ l) (v : Bool)
    (hi : f i = v) (hj : f j = v) (hk : f k = !v) (hl : f l = !v) : 2 ≤ cnt f ∧ cnt f ≤ 4 := by
  cases v
  · exact ⟨two_true f k l hkl hk hl, two_false f i j hij hi hj⟩
  · exact ⟨two_true f i j hij hi hj, two_false f k l hkl hk hl⟩

theorem cnt_le (f : Fin 6 → Bool) : cnt f ≤ 6 := by
  have le1 : ∀ i, (f i).toNat ≤ 1 := fun i => by cases f i <;> decide
  have := le1 0; have := le1 1; have := le1 2; have := le1 3; have := le1 4; have := le1 5
  unfold cnt; omega

theorem fire_mid (f : Fin 6 → Bool) (h : 2 ≤ cnt f ∧ cnt f ≤ 4) : fire (cnt f) = true := by
  rw [fire_iff _ (cnt_le f)]; simp [h]

/-- a cell is shielded: two like and two unlike neighbours outside the live set -/
def Shielded (nb : α → Fin 6 → α) (g : α → Bool) (live : α → Prop) (r : α) : Prop :=
  ∃ i j k l : Fin 6, i ≠ j ∧ k ≠ l ∧
    (¬ live (nb r i) ∧ g (nb r i) = g r) ∧ (¬ live (nb r j) ∧ g (nb r j) = g r) ∧
    (¬ live (nb r k) ∧ g (nb r k) = !g r) ∧ (¬ live (nb r l) ∧ g (nb r l) = !g r)

theorem ph_two (t : Nat) : ph (t + 2) = !ph t := by
  unfold ph
  have : (t + 2) / 2 = t / 2 + 1 := by omega
  rw [this]
  rcases Nat.mod_two_eq_zero_or_one (t / 2) with h | h <;> simp [h, Nat.add_mod]

/-- **Closed live set.** X is any history. Off the live set it obeys the raw rule and starts exact on two slices.
Nothing at all is assumed about the live cells: their content, their law and any noise on them are free.
Then every cell off the live set carries its exact background value at every tick. -/
theorem closed (nb : α → Fin 6 → α) (g : α → Bool) (live : α → Prop)
    (hs : ∀ r, ¬ live r → Shielded nb g live r) (X : Nat → α → Bool)
    (h0 : ∀ r, ¬ live r → X 0 r = back g 0 r) (h1 : ∀ r, ¬ live r → X 1 r = back g 1 r)
    (law : ∀ t r, ¬ live r → X (t + 2) r = xor (X t r) (fire (cnt fun k => X (t + 1) (nb r k)))) :
    ∀ t r, ¬ live r → X t r = back g t r := by
  have both : ∀ t, (∀ r, ¬ live r → X t r = back g t r) ∧ (∀ r, ¬ live r → X (t + 1) r = back g (t + 1) r) := by
    intro t
    induction t with
    | zero => exact ⟨h0, h1⟩
    | succ t ih =>
      refine ⟨ih.2, fun r hr => ?_⟩
      obtain ⟨i, j, k, l, hij, hkl, a, b, c, d⟩ := hs r hr
      have hm := cnt_mid (fun k => X (t + 1) (nb r k)) i j k l hij hkl (back g (t + 1) r)
        (by simp only [ih.2 _ a.1, back, a.2]) (by simp only [ih.2 _ b.1, back, b.2])
        (by simp only [ih.2 _ c.1, back, c.2]; cases g r <;> cases ph (t + 1) <;> rfl)
        (by simp only [ih.2 _ d.1, back, d.2]; cases g r <;> cases ph (t + 1) <;> rfl)
      rw [law t r hr, fire_mid _ hm, ih.1 r hr]
      simp only [back, ph_two]
      cases g r <;> cases ph t <;> rfl
  exact fun t => (both t).1

/-- the background itself solves the raw rule as soon as every cell has 2 like and 2 unlike neighbours -/
theorem background (nb : α → Fin 6 → α) (g : α → Bool) (hs : ∀ r, Shielded nb g (fun _ => False) r)
    (X : Nat → α → Bool) (h0 : X 0 = back g 0) (h1 : X 1 = back g 1)
    (law : ∀ t r, X (t + 2) r = xor (X t r) (fire (cnt fun k => X (t + 1) (nb r k)))) :
    ∀ t r, X t r = back g t r := fun t r =>
  closed nb g (fun _ => False) (fun r _ => hs r) X (fun r _ => by rw [h0]) (fun r _ => by rw [h1])
    (fun t r _ => law t r) t r (fun h => h)

end Shield
#print axioms Shield.closed
#print axioms Shield.background

namespace Outflow
/-- One isolated lane. Place 0 is driven in any way by the device. At places 1, 2, ... the lane obeys the law of an
isolated wire (a mark toggles iff one of its two wire neighbours is wrong) and starts empty.
Then every mark moves outwards one cell per tick: nothing ever comes back. -/
theorem outflow (m : Nat → Nat → Bool)
    (law : ∀ t i, m (t + 2) (i + 1) = xor (m t (i + 1)) (m (t + 1) i || m (t + 1) (i + 2)))
    (h0 : ∀ i, m 0 (i + 1) = false) (h1 : ∀ i, m 1 (i + 1) = false) :
    ∀ t i, m (t + 1) (i + 2) = m t (i + 1) := by
  have key : ∀ t, (∀ i, m (t + 1) (i + 2) = m t (i + 1)) ∧ (∀ i, m (t + 2) (i + 2) = m (t + 1) (i + 1)) := by
    intro t
    induction t with
    | zero =>
      refine ⟨fun i => by rw [h0, h1], fun i => ?_⟩
      rw [law 0 (i + 1), h0, h1, h1]; rfl
    | succ t ih =>
      refine ⟨ih.2, fun i => ?_⟩
      have e1 := ih.2 (i + 1)
      have e2 := ih.1 i
      have e3 := law t i
      have e4 := law (t + 1) (i + 1)
      have e4' : m (t + 3) (i + 2) = xor (m (t + 1) (i + 2)) (m (t + 2) (i + 1) || m (t + 2) (i + 3)) := e4
      have e1' : m (t + 2) (i + 3) = m (t + 1) (i + 2) := e1
      show m (t + 3) (i + 2) = m (t + 2) (i + 1)
      rw [e4', e1', e2, e3, e2.symm]
      rw [e2]
      cases m t (i + 1) <;> cases m (t + 1) i <;> cases m (t + 1) (i + 2) <;> simp_all
  exact fun t => (key t).1

/-- so an inner cell of the lane that sees the outside only through its neighbour could as well see a cell that
repeats, one tick later, what the last simulated cell showed ("matched load"): the replacement is exact. -/
theorem load (m : Nat → Nat → Bool)
    (law : ∀ t i, m (t + 2) (i + 1) = xor (m t (i + 1)) (m (t + 1) i || m (t + 1) (i + 2)))
    (h0 : ∀ i, m 0 (i + 1) = false) (h1 : ∀ i, m 1 (i + 1) = false) (t : Nat) :
    m (t + 2) 1 = xor (m t 1) (m (t + 1) 0 || m t 1) := by
  rw [law t 0, outflow m law h0 h1 t 0]
end Outflow
#print axioms Outflow.outflow
#print axioms Outflow.load
