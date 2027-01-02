/-! CONSTANT PRODUCT FROM LIKENESS OF PAIRS.  Core Lean.
`false` is "+", `true` is "−".  A *result* is what a full comparison of a pair shows: (XX, YY, ZZ). -/
set_option maxRecDepth 100000
namespace Product
structure Res where (x y z : Bool) deriving DecidableEq
def sg : Bool → Int | false => 1 | true => -1
def all : List Res := [false, true].flatMap fun a => [false, true].flatMap fun b => [false, true].map fun c => ⟨a, b, c⟩
/-- product of the three signs: `false` even, `true` odd -/
def odd (t : Res) : Bool := t.x ^^ t.y ^^ t.z
def sum (m : Res → Nat) (f : Res → Int) : Int := (all.map fun t => (m t : Int) * f t).sum
/-- m and m' : two mixtures of sorted pairs, m t parts with result t. Made even by common half turns, each part has fair single answers and the signs t for XX, YY, ZZ.
So the two mixtures have the same table of single answers if they have the same size and the same three sums. -/
def sameTable (m m' : Res → Nat) : Prop := sum m (fun _ => 1) = sum m' (fun _ => 1) ∧ sum m (sg ·.x) = sum m' (sg ·.x) ∧ sum m (sg ·.y) = sum m' (sg ·.y) ∧ sum m (sg ·.z) = sum m' (sg ·.z)
/-- **Likeness of pairs**, only for the sorted pairs that occur: two mixtures with the same table show each result of a full comparison equally often.
(A part sorted by t shows t again, so m shows s in m s parts.) -/
def PairsAlike (occ : Res → Bool) : Prop := ∀ m m' : Res → Nat, (∀ t, occ t = false → m t = 0 ∧ m' t = 0) → sameTable m m' → ∀ s, m s = m' s
/-- every two of the three comparisons show all four combinations -/
def Free (occ : Res → Bool) : Prop := (∀ a b, ∃ c, occ ⟨a, b, c⟩ = true) ∧ (∀ a c, ∃ b, occ ⟨a, b, c⟩ = true) ∧ (∀ b c, ∃ a, occ ⟨a, b, c⟩ = true)

instance (p : Res → Prop) [DecidablePred p] : Decidable (∀ t, p t) :=
  decidable_of_iff (∀ a b c, p ⟨a, b, c⟩) ⟨fun h t => h t.x t.y t.z, fun h a b c => h ⟨a, b, c⟩⟩
def occOf (v : Bool × Bool × Bool × Bool × Bool × Bool × Bool × Bool) (t : Res) : Bool := match t with
  | ⟨false, false, false⟩ => v.1 | ⟨false, false, true⟩ => v.2.1 | ⟨false, true, false⟩ => v.2.2.1 | ⟨false, true, true⟩ => v.2.2.2.1
  | ⟨true, false, false⟩ => v.2.2.2.2.1 | ⟨true, false, true⟩ => v.2.2.2.2.2.1 | ⟨true, true, false⟩ => v.2.2.2.2.2.2.1 | ⟨true, true, true⟩ => v.2.2.2.2.2.2.2
/-- pairs of mixtures with equal tables and different results: the four corners of a face or of a diagonal rectangle; one corner twice and its opposite against three. -/
def two (a b : Res) : Res → Nat := fun t => (if t = a then 1 else 0) + (if t = b then 1 else 0)
def opp (t : Res) : Res := ⟨!t.x, !t.y, !t.z⟩
def face : List ((Res → Nat) × (Res → Nat)) := [false, true].flatMap fun s =>
  [(two ⟨s, false, false⟩ ⟨s, true, true⟩, two ⟨s, false, true⟩ ⟨s, true, false⟩), (two ⟨false, s, false⟩ ⟨true, s, true⟩, two ⟨false, s, true⟩ ⟨true, s, false⟩),
   (two ⟨false, false, s⟩ ⟨true, true, s⟩, two ⟨false, true, s⟩ ⟨true, false, s⟩)]
def rect : List ((Res → Nat) × (Res → Nat)) := let d := [(⟨false, false, false⟩ : Res), ⟨false, false, true⟩, ⟨false, true, false⟩, ⟨true, false, false⟩]
  d.flatMap fun a => d.map fun b => (two a (opp a), two b (opp b))
def five : List ((Res → Nat) × (Res → Nat)) := all.map fun t =>
  (fun s => if s = opp t then 2 else if s = t then 1 else 0, fun s => if s = t then 0 else if odd s = odd t then 1 else 0)
def pairs := face ++ rect ++ five
theorem pairs_same : ∀ p ∈ pairs, sameTable p.1 p.2 := by unfold sameTable; decide +kernel
/-- all 256 sets of results: free ones either have a constant product or contain two such mixtures -/
theorem check : ∀ v1 v2 v3 v4 v5 v6 v7 v8 : Bool, let occ := occOf (v1, v2, v3, v4, v5, v6, v7, v8)
    Free occ → (∃ s, ∀ t, occ t = true → odd t = s) ∨ ∃ p ∈ pairs, (∀ t, occ t = false → p.1 t = 0 ∧ p.2 t = 0) ∧ ∃ a b c, p.1 ⟨a, b, c⟩ ≠ p.2 ⟨a, b, c⟩ := by
  unfold Free; decide +kernel
/-- **Constant product.** If pairs with equal tables are alike for a full comparison, and the three comparisons are free of one another two by two, then XX·YY·ZZ is the same in every run. -/
theorem constant (occ : Res → Bool) (free : Free occ) (like : PairsAlike occ) : ∃ s, ∀ t, occ t = true → odd t = s := by
  let v := (occ ⟨false, false, false⟩, occ ⟨false, false, true⟩, occ ⟨false, true, false⟩, occ ⟨false, true, true⟩, occ ⟨true, false, false⟩, occ ⟨true, false, true⟩, occ ⟨true, true, false⟩, occ ⟨true, true, true⟩)
  have e : occ = occOf v := by funext t; rcases t with ⟨_ | _, _ | _, _ | _⟩ <;> rfl
  rw [e] at free like ⊢
  rcases check _ _ _ _ _ _ _ _ free with h | ⟨p, hp, hs, a, b, c, hd⟩
  · exact h
  · exact absurd (like p.1 p.2 hs (pairs_same p hp) _) hd
/-- The same from a bound on kinds: if a full comparison can sort pairs into at most four kinds. -/
theorem constant_of_four (occ : Res → Bool) (free : Free occ) (four : (all.filter occ).length ≤ 4) : ∃ s, ∀ t, occ t = true → odd t = s := by
  have h : ∀ v1 v2 v3 v4 v5 v6 v7 v8 : Bool, let occ := occOf (v1, v2, v3, v4, v5, v6, v7, v8)
    Free occ → (all.filter occ).length ≤ 4 → ∃ s, ∀ t, occ t = true → odd t = s := by unfold Free; decide +kernel
  let v := (occ ⟨false, false, false⟩, occ ⟨false, false, true⟩, occ ⟨false, true, false⟩, occ ⟨false, true, true⟩, occ ⟨true, false, false⟩, occ ⟨true, false, true⟩, occ ⟨true, true, false⟩, occ ⟨true, true, true⟩)
  have e : occ = occOf v := by funext t; rcases t with ⟨_ | _, _ | _, _ | _⟩ <;> rfl
  rw [e] at free four ⊢; exact h _ _ _ _ _ _ _ _ free four
/-- **The sign from one pair.** If, besides, one pair answers oppositely in X, in Y and in Z (a pair whose total turning quantity is zero), every product is −1. -/
theorem odd_of_zero_pair (occ : Res → Bool) (free : Free occ) (like : PairsAlike occ) (zero : occ ⟨true, true, true⟩ = true) : ∀ t, occ t = true → odd t = true := by
  obtain ⟨s, h⟩ := constant occ free like
  intro t ht; rw [h t ht, ← h _ zero]; rfl
/-- and a pair that agrees in all three makes every product +1 -/
theorem even_of_agreeing_pair (occ : Res → Bool) (free : Free occ) (like : PairsAlike occ) (agree : occ ⟨false, false, false⟩ = true) : ∀ t, occ t = true → odd t = false := by
  obtain ⟨s, h⟩ := constant occ free like
  intro t ht; rw [h t ht, ← h _ agree]; rfl
/-- likeness can't be dropped: settled X, Y, Z show all eight (free, not alike) -/
theorem settled_free : Free (fun _ => true) ∧ ¬ PairsAlike (fun _ => true) :=
  ⟨by unfold Free; decide, fun h => absurd (h _ _ (by intro t ht; cases ht) (pairs_same (two ⟨false, false, false⟩ ⟨false, true, true⟩, two ⟨false, false, true⟩ ⟨false, true, false⟩) (List.mem_append_left _ (List.mem_append_left _ (List.Mem.head _)))) ⟨false, false, false⟩) (by decide)⟩

/-! Where `Free` comes from: bodies with X sure, whose Y and Z are fair. -/
section
open Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
/-- p a b: chance of a pair of signs. If the first is sure and the second is fair, both values of the second occur. -/
theorem both_occur (p : Bool → Bool → R) (pos : ∀ a b, 0 ≤ p a b) (one : p false false + p false true + p true false + p true true = 1) (s : Bool)
    (sure : p (!s) false + p (!s) true = 0) (fair : p false false + p true false = p false true + p true true) : ∀ b, 0 < p s b := by
  have h (a b) := pos a b
  have a1 := h true true; have a2 := h true false; have a3 := h false true; have a4 := h false false
  have z : (0:R) < 1 := OrderedRing.zero_lt_one
  intro b; cases s <;> cases b <;> simp at sure <;> grind
end
/-- common half turns, taken at random: a term (i, j) of the pair's table survives on average only if i = j. Letters 1, X, Y, Z as 0 to 3. -/
def half (h i : Fin 4) : Int := if h = 0 ∨ i = 0 ∨ h = i then 1 else -1
theorem twirl : ∀ i j : Fin 4, half 0 i * half 0 j + half 1 i * half 1 j + half 2 i * half 2 j + half 3 i * half 3 j = if i = j then 4 else 0 := by decide
end Product
#print axioms Product.constant
#print axioms Product.constant_of_four
#print axioms Product.odd_of_zero_pair
#print axioms Product.settled_free
#print axioms Product.both_occur
