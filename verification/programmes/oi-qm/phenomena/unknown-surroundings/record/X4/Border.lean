/-! X4.  The border of a finite region in the rounded rule (q = 2, raw rule on Z^3).  Core Lean.
(1) `excluded`, `behind_quiet_wall`: some arrivals ARE excluded, so "every arrival has positive chance after every past" is false for this rule.
(2) `corner_decides`: a finite region is never proof against every arrival: at its extreme cell three outside ones instead of three outside zeros reverse the next step. -/
namespace Border
abbrev W := Nat → Int → Int → Int → Bool
def b (x : Bool) : Nat := if x then 1 else 0
/-- R(m) = floor((m+1)/3), parity: the cell toggles its older value iff 2, 3 or 4 neighbours are 1 -/
def tog (m : Nat) : Bool := (m+1)/3 % 2 == 1
def low (X : W) (n : Nat) (x y z : Int) : Nat := b (X n (x-1) y z) + b (X n x (y-1) z) + b (X n x y (z-1))
def upp (X : W) (n : Nat) (x y z : Int) : Nat := b (X n (x+1) y z) + b (X n x (y+1) z) + b (X n x y (z+1))
def Rule (X : W) : Prop := ∀ n x y z, X (n+2) x y z = xor (X n x y z) (tog (low X (n+1) x y z + upp X (n+1) x y z))
theorem b_le (x : Bool) : b x ≤ 1 := by cases x <;> decide

theorem tog_small {m : Nat} (h : m ≤ 1) : tog m = false := by
  have : m = 0 ∨ m = 1 := by omega
  rcases this with rfl | rfl <;> rfl
/-- **An excluded arrival.**  If five neighbours of a cell are 0 at a tick, the cell cannot change, whatever the sixth (outer) neighbour is. -/
theorem excluded {X : W} (h : Rule X) {n : Nat} {x y z : Int} (l : low X (n+1) x y z = 0) (h1 : X (n+1) (x+1) y z = false) (h2 : X (n+1) x (y+1) z = false) :
    X (n+2) x y z = X n x y z := by
  have k := b_le (X (n+1) x y (z+1))
  rw [h n x y z, tog_small]
  · cases X n x y z <;> rfl
  · have e : b false = 0 := rfl
    simp only [upp, l, h1, h2, e]; omega

/-- **An infinite quiet wall two cells thick is perfect.**  Two planes z = 0, 1 that are 0 in both starting slices stay 0 for ever, whatever stands on either side. -/
theorem quiet_wall {X : W} (h : Rule X) (s : ∀ x y, X 0 x y 0 = false ∧ X 0 x y 1 = false ∧ X 1 x y 0 = false ∧ X 1 x y 1 = false) :
    ∀ n x y, X n x y 0 = false ∧ X n x y 1 = false := by
  have key : ∀ n, (∀ x y, X n x y 0 = false ∧ X n x y 1 = false) ∧ (∀ x y, X (n+1) x y 0 = false ∧ X (n+1) x y 1 = false) := by
    intro n
    induction n with
    | zero => exact ⟨fun x y => ⟨(s x y).1, (s x y).2.1⟩, fun x y => (s x y).2.2⟩
    | succ n ih =>
      refine ⟨ih.2, fun x y => ?_⟩
      have e : b false = 0 := rfl
      constructor
      · rw [h n x y 0, (ih.1 x y).1, tog_small]; · rfl
        have k := b_le (X (n+1) x y (0-1))
        simp only [low, upp, (ih.2 _ _).1, e, show (0:Int)+1 = 1 from rfl, (ih.2 _ _).2]; omega
      · rw [h n x y 1, (ih.1 x y).2, tog_small]; · rfl
        have k := b_le (X (n+1) x y (1+1))
        simp only [low, upp, (ih.2 _ _).2, e, show (1:Int)-1 = 0 from rfl, (ih.2 _ _).1]; omega
  exact fun n => (key n).1

/-- three more ones always reverse the step -/
theorem three (k : Nat) (h : k ≤ 3) : tog (k+3) = !tog k := by
  have : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 := by omega
  rcases this with rfl | rfl | rfl | rfl <;> rfl

/-- lexicographic order -/
def lt (p q : Int × Int × Int) : Prop := p.1 < q.1 ∨ p.1 = q.1 ∧ (p.2.1 < q.2.1 ∨ p.2.1 = q.2.1 ∧ p.2.2 < q.2.2)
/-- **Every finite region has an extreme cell**: its three upper neighbours are outside. -/
theorem extreme : ∀ D : List (Int × Int × Int), D ≠ [] → ∃ p, p ∈ D ∧ ∀ q, q ∈ D → ¬ lt p q
  | [], h => absurd rfl h
  | [p], _ => ⟨p, by simp, fun q hq => by simp at hq; subst hq; unfold lt; omega⟩
  | p :: q :: D, _ => by
    obtain ⟨m, hm, mx⟩ := extreme (q :: D) (by simp)
    by_cases c : lt m p
    · refine ⟨p, by simp, fun r hr => ?_⟩
      rcases List.mem_cons.1 hr with rfl | hr
      · unfold lt; omega
      · have := mx r hr; unfold lt at *; omega
    · exact ⟨m, List.mem_cons_of_mem _ hm, fun r hr => by
        rcases List.mem_cons.1 hr with rfl | hr
        · exact c
        · exact mx r hr⟩
/-- **No finite region is proof against every arrival.**  For every nonempty finite region D there is a cell p of D with its three upper neighbours outside D, such that:
two worlds that agree on D's side (p's older value and its three lower neighbours), one with outer zeros and one with outer ones, differ at p one tick later.
So whatever D contains, no content fixes its own next step. -/
theorem corner_decides (D : List (Int × Int × Int)) (hD : D ≠ []) : ∃ p : Int × Int × Int, p ∈ D ∧
    (p.1+1, p.2.1, p.2.2) ∉ D ∧ (p.1, p.2.1+1, p.2.2) ∉ D ∧ (p.1, p.2.1, p.2.2+1) ∉ D ∧
    ∀ X Y : W, Rule X → Rule Y → ∀ n, X n p.1 p.2.1 p.2.2 = Y n p.1 p.2.1 p.2.2 → low X (n+1) p.1 p.2.1 p.2.2 = low Y (n+1) p.1 p.2.1 p.2.2 →
      upp X (n+1) p.1 p.2.1 p.2.2 = 0 → upp Y (n+1) p.1 p.2.1 p.2.2 = 3 → Y (n+2) p.1 p.2.1 p.2.2 = !X (n+2) p.1 p.2.1 p.2.2 := by
  obtain ⟨p, hp, mx⟩ := extreme D hD
  refine ⟨p, hp, fun h => mx _ h (Or.inl (Int.lt_succ _)), fun h => mx _ h (Or.inr ⟨rfl, Or.inl (Int.lt_succ _)⟩), fun h => mx _ h (Or.inr ⟨rfl, Or.inr ⟨rfl, Int.lt_succ _⟩⟩), ?_⟩
  intro X Y hX hY n e l u0 u3
  rw [hX n, hY n, e, l, u0, u3, Nat.add_zero, three _ (by
    have a := b_le (Y (n+1) (p.1-1) p.2.1 p.2.2); have c := b_le (Y (n+1) p.1 (p.2.1-1) p.2.2); have d := b_le (Y (n+1) p.1 p.2.1 (p.2.2-1))
    unfold low; omega)]
  cases Y n p.1 p.2.1 p.2.2 <;> cases tog (low Y (n+1) p.1 p.2.1 p.2.2) <;> rfl
end Border
#print axioms Border.excluded
#print axioms Border.quiet_wall
#print axioms Border.extreme
#print axioms Border.corner_decides
