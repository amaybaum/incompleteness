/- Sector separation for a second-order nearest-neighbour rule.
   An input site is prescribed, all other updates are local. -/
namespace Port

def raw (s t : Nat) : Nat :=
  (8 * (t/8 + [2,1,1,0][t%4]! + 6 - s) + 4*(t%8/4))%48

theorem alias :
    ∀ s : Fin 2, ∀ k : Fin 24, raw (s.val+1) (2*k.val) = raw s.val (2*k.val+1) := by
  decide +kernel

variable {Site V : Type}
def seen (color : Site → Nat) (side t : Nat) (x : Site) := (color x+t)%2 = side

/-- The assumptions allow any local update with the designated past dependencies.
    The start pair can itself include externally prescribed port values. -/
theorem sector (x y : Nat → Site → V) (color : Site → Nat) (side : Nat)
    (input : Site → Prop) (edge : Site → Site → Prop)
    (bipartite : ∀ i j, edge i j → (color j+1)%2 = color i%2)
    (init : ∀ t, t < 2 → ∀ i, seen color side t i → x t i = y t i)
    (port : ∀ t i, input i → seen color side t i → x t i = y t i)
    (update : ∀ t i, ¬ input i → x t i = y t i →
       (∀ j, edge i j → x (t+1) j = y (t+1) j) → x (t+2) i = y (t+2) i) :
    ∀ t i, seen color side t i → x t i = y t i := by
  intro t
  induction t using Nat.strongRecOn with
  | ind t ih =>
    intro i hs
    by_cases p : input i
    · exact port t i p hs
    match t with
    | 0 => exact init 0 (by decide) i hs
    | 1 => exact init 1 (by decide) i hs
    | n+2 =>
      unfold seen at hs
      apply update n i p
      · apply ih n (by omega) i
        unfold seen
        omega
      · intro j e
        have := bipartite i j e
        apply ih (n+1) (by omega) j
        unfold seen
        omega

#print axioms alias
#print axioms sector

/-- A command is the existence of a firing event from a fixed set.
    Each event has one color. Couple the three histories at the same seed. -/
theorem command {E : Type} (A B C : E → Prop) (blue : E → Prop)
    (left : ∀ e, blue e → B e → A e) (right : ∀ e, ¬blue e → B e → C e)
    (fire : ∃ e, B e) : (∃ e, A e) ∨ (∃ e, C e) := by
  obtain ⟨e,b⟩ := fire
  by_cases h : blue e
  · exact .inl ⟨e,left e h b⟩
  · exact .inr ⟨e,right e h b⟩

/-- Aggregated firing masses over m possible consecutive launch times.
    Two edge launches each cost at most one unit of mass. -/
theorem ceiling (p0 p1 p2 p4 m : Rat)
    (cover : p1 ≤ p0+p2+2) (one : p1 ≤ m) (four : p4 ≤ m) :
    2*(m-p0)+3*p1+2*(m-p2)+p4 ≤ 6*m+4 := by grind

#print axioms command
#print axioms ceiling
end Port
