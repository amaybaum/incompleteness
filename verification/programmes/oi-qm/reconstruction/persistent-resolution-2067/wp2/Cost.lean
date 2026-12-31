import Std

/-!
Selected finite components of STATISTICS.md. A list contains the two
complementary routes, with each weight used exactly once. We work with
rational gaps. The passage from physical prefix access to step bounds,
limits, and regular conditional probabilities is in the paper proof.
-/
namespace PreparationCost

structure Step where
  width : Rat
  tail : Rat
  useLeft : Bool

def walk (left : Bool) : List Step → Rat
  | [] => 0
  | s::ss => (if s.useLeft = left then s.width else 0) + walk left ss

def budget : List Step → Rat
  | [] => 0
  | s::ss => (s.tail - s.width) + budget ss

/-- An oriented path of increments requires only the subadditivity
on that path. Both endpoint excesses share one budget. -/
theorem complementary (gap : Rat → Rat) (base : gap 0 = 0)
    (triangle : ∀ a b, gap (a+b) ≤ gap a + gap b)
    (ss : List Step) (step : ∀ s ∈ ss, gap s.width ≤ s.tail) :
    (gap (walk true ss) - walk true ss) +
    (gap (walk false ss) - walk false ss) ≤ budget ss := by
  induction ss with
  | nil => simp [walk, budget, base]; grind
  | cons s ss ih =>
    specialize ih (fun t ht => step t (by simp [ht]))
    have h := step s (by simp)
    have hl := triangle s.width (walk true ss)
    have hr := triangle s.width (walk false ss)
    cases e : s.useLeft <;> simp [walk, budget, e] <;> grind

/-- Integer histograms for one common sample bin. Entries need no
positivity beyond the Nat type. Twice-TV is the sum of these gaps. -/
def variation : List (Nat × Nat) → Nat
  | [] => 0
  | (a,b)::xs => (a-b) + (b-a) + variation xs

theorem sameRows (xs : List (Nat × Nat)) :
    variation xs = 0 ↔ xs.map Prod.fst = xs.map Prod.snd := by
  induction xs with
  | nil => simp [variation]
  | cons h t ih =>
    obtain ⟨a,b⟩ := h
    simp only [variation, List.map_cons, List.cons.injEq, ← ih]
    omega

/-- The sample bin has the same mass in every setting covering it.
At such a bin all joint variation is excess. An error budget of zero
identifies each histogram with that of a chosen covering label. -/
theorem tile {X Z : Type} (active : X → Z → Prop)
    (owner : Z → X) (covers : ∀ z, active (owner z) z)
    (row : X → Z → List Nat)
    (pairs : X → X → Z → List (Nat × Nat))
    (fst : ∀ x y z, (pairs x y z).map Prod.fst = row x z)
    (snd : ∀ x y z, (pairs x y z).map Prod.snd = row y z)
    (overlap : ∀ x y z, active x z → active y z → variation (pairs x y z) = 0) :
    ∃ common : Z → List Nat, ∀ x z, active x z → row x z = common z := by
  refine ⟨fun z => row (owner z) z, ?_⟩
  intro x z hx
  have h := (sameRows _).mp (overlap x (owner z) z hx (covers z))
  rwa [fst, snd] at h

/-- On a common sample bin, the excess in unnormalized histograms
is exact. Outside, absence of one entire row gives no excess. -/
theorem binIdentity (xs : List (Nat × Nat)) (liveLeft liveRight : Bool)
    (mass : Nat)
    (left : (xs.map Prod.fst).sum = if liveLeft then mass else 0)
    (right : (xs.map Prod.snd).sum = if liveRight then mass else 0) :
    variation xs = (if liveLeft = liveRight then 0 else mass) +
      (if liveLeft && liveRight then variation xs else 0) := by
  have zeroRight (l : List (Nat × Nat)) (h : (l.map Prod.snd).sum = 0) :
      variation l = (l.map Prod.fst).sum := by
    induction l with
    | nil => rfl
    | cons a t ih =>
      obtain ⟨a,b⟩ := a
      simp only [List.map_cons, List.sum_cons] at h
      simp only [List.map_cons, List.sum_cons, variation]
      specialize ih (by omega)
      omega
  have zeroLeft (l : List (Nat × Nat)) (h : (l.map Prod.fst).sum = 0) :
      variation l = (l.map Prod.snd).sum := by
    induction l with
    | nil => rfl
    | cons a t ih =>
      obtain ⟨a,b⟩ := a
      simp only [List.map_cons, List.sum_cons] at h
      simp only [List.map_cons, List.sum_cons, variation]
      specialize ih (by omega)
      omega
  cases liveLeft <;> cases liveRight <;> simp at left right ⊢
  · rw [zeroLeft xs left, right]
  · rw [zeroLeft xs left, right]
  · rw [zeroRight xs right, left]

#print axioms complementary
#print axioms sameRows
#print axioms tile
#print axioms binIdentity
end PreparationCost
