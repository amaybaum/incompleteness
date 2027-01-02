import Rates
/-! Exact finite permutation recorder for common-denominator integer rows.
A final physical slot is (y,i) with 0 ≤ i < c y. Its preimage is numbered
in the initial register 0,...,K-1. The first D preimages are equally likely. -/
namespace Stock
open Orders

def slot (c : Row) (m y i : Nat) := y < m ∧ i < c y

def Bijective (m : Nat) (c : Row) (f : Nat → Nat → Nat) :=
  (∀ y i, slot c m y i → f y i < pref c m) ∧
  (∀ p, p < pref c m → ∃ y i, slot c m y i ∧ f y i = p) ∧
  (∀ y i z j, slot c m y i → slot c m z j → f y i = f z j → y = z ∧ i = j)

def flat (c : Row) (y i : Nat) := pref c y + i

theorem dense (m : Nat) (c : Row) : Bijective m c (flat c) := by
  have bound : ∀ y i, slot c m y i → flat c y i < pref c m := by
    intro y i h
    have x := pre_le c (y+1) m h.1
    rw [pref] at x
    unfold flat
    have := h.2
    omega
  have different : ∀ y z i j, y < z → i < c y → flat c y i < flat c z j := by
    intro y z i j yz iok
    have x := pre_le c (y+1) z yz
    rw [pref] at x
    unfold flat
    omega
  refine ⟨bound,?_,?_⟩
  · intro p
    clear bound
    induction m with
    | zero => simp [pref]
    | succ t ih =>
      intro hp
      by_cases a : p < pref c t
      · obtain ⟨y,i,h,e⟩ := ih a
        exact ⟨y,i,⟨Nat.lt_succ_of_lt h.1,h.2⟩,e⟩
      rw [pref] at hp
      exact ⟨t,p-pref c t,⟨by omega,by omega⟩,by unfold flat; omega⟩
  · intro y i z j u v eq
    by_cases yz : y < z
    · have := different y z i j yz u.2; omega
    by_cases zy : z < y
    · have := different z y j i zy v.2; omega
    have h : y = z := by omega
    subst y
    unfold flat at eq
    exact ⟨rfl,by omega⟩

def rest (a c : Row) (y : Nat) := c y - a y

def preimage (a c : Row) (D y i : Nat) :=
  if i < a y then flat a y i
  else D + flat (rest a c) y (i - a y)

theorem split_capacity (a c : Row) (m : Nat)
    (h : ∀ y, y < m → a y ≤ c y) : pref c m = pref a m + pref (rest a c) m := by
  induction m with
  | zero => simp [pref]
  | succ t ih =>
    have v := ih (fun y q => h y (by omega))
    have u := h t (by omega)
    simp only [pref]
    rw [show rest a c t = c t - a t from rfl]
    omega

theorem install (m : Nat) (a c : Row) (D : Nat) (norm : pref a m = D)
    (cap : ∀ y, y < m → a y ≤ c y) :
    Bijective m c (preimage a c D) ∧
    ∀ y i, slot c m y i → (preimage a c D y i < D ↔ i < a y) := by
  have e := split_capacity a c m cap
  obtain ⟨a1,a2,a3⟩ := dense m a
  obtain ⟨b1,b2,b3⟩ := dense m (rest a c)
  have small : ∀ y i, slot c m y i → (preimage a c D y i < D ↔ i < a y) := by
    intro y i h
    unfold preimage
    split
    · rename_i u; have := a1 y i ⟨h.1,u⟩; omega
    · omega
  have right : ∀ y i, slot c m y i → a y ≤ i → slot (rest a c) m y (i-a y) := by
    intro y i h t
    exact ⟨h.1,by have := h.2; unfold rest; omega⟩
  refine ⟨⟨?_,?_,?_⟩,small⟩
  · intro y i h
    unfold preimage
    split
    · rename_i u; have := a1 y i ⟨h.1,u⟩; omega
    · have := b1 y _ (right y i h (by omega)); omega
  · intro p hp
    by_cases t : p < D
    · obtain ⟨y,i,h,z⟩ := a2 p (by omega)
      exact ⟨y,i,⟨h.1,Nat.lt_of_lt_of_le h.2 (cap y h.1)⟩,by rw [preimage,if_pos h.2,z]⟩
    obtain ⟨y,i,h,z⟩ := b2 (p-D) (by omega)
    have u := h.2
    unfold rest at u
    exact ⟨y,i+a y,⟨h.1,by omega⟩,by rw [preimage,if_neg (by omega),Nat.add_sub_cancel,z]; omega⟩
  · intro y i z j h g p
    have iff1 := small y i h
    have iff2 := small z j g
    by_cases w : i < a y
    · have w' : j < a z := by omega
      rw [preimage,if_pos w,preimage,if_pos w'] at p
      exact a3 _ _ _ _ ⟨h.1,w⟩ ⟨g.1,w'⟩ p
    have w' : ¬ j < a z := by omega
    rw [preimage,if_neg w,preimage,if_neg w'] at p
    obtain ⟨s,r⟩ := b3 _ _ _ _ (right _ _ h (by omega)) (right _ _ g (by omega)) (by omega)
    subst z
    exact ⟨rfl,by omega⟩

theorem optimal {α : Type} (m D : Nat) (table : α → Row) (peaks : Row)
    (norm : ∀ x, pref (table x) m = D)
    (cap : ∀ x y, y < m → table x y ≤ peaks y)
    (tight : ∀ y, y < m → ∃ x, table x y = peaks y) :
    (∀ x, Bijective m peaks (preimage (table x) peaks D) ∧
      ∀ y i, slot peaks m y i → (preimage (table x) peaks D y i < D ↔ i < table x y)) ∧
    (∀ c : Row, (∀ x y, y < m → table x y ≤ c y) → pref peaks m ≤ pref c m) := by
  refine ⟨fun x => install _ _ _ _ (norm x) (cap x),?_⟩
  intro c v
  have z : ∀ r, r ≤ m → pref peaks r ≤ pref c r := by
    intro r
    induction r with
    | zero => simp [pref]
    | succ t ih =>
      intro h
      obtain ⟨x,p⟩ := tight t h
      rw [pref,pref,← p]
      exact Nat.add_le_add (ih (by omega)) (v x t h)
  exact z m (Nat.le_refl _)
end Stock
