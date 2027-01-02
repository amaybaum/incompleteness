import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
/-! THE WORLD OF AGES.  β: balls, any number. Each has a mark (in X), an age (an integer) and a pointer. No names, no keys.  Written by NR, after an idea of BX. -/
namespace Age
open Finset Function
variable {β X T Γ : Type} [DecidableEq β]
structure St (β X : Type) where
  m : β → X
  a : β → ℤ
  p : β → Bool
omit [DecidableEq β] in
theorem St.ext' {s s' : St β X} (h1 : s.m = s'.m) (h2 : s.a = s'.a) (h3 : s.p = s'.p) : s = s' := by cases s; cases s'; simp_all
variable (yes : T → X → Bool) (flip : X → X) (turn : Γ → X → X)
/-- ball j serves ball i along t. Both of age 0: the marks change places (the one that i gets is flipped if the answer is no) and j's pointer notes the answer. The age of j goes up by one in any case. -/
def meet (i j : β) (t : T) (s : St β X) : St β X :=
  if i = j then s else
  if s.a j = 0 ∧ s.a i = 0 then
    ⟨update (update s.m j (s.m i)) i (if yes t (s.m i) then s.m j else flip (s.m j)), update s.a j (s.a j + 1), update s.p j (xor (s.p j) (!yes t (s.m i)))⟩
  else ⟨s.m, update s.a j (s.a j + 1), s.p⟩
def unmeet (i j : β) (t : T) (s : St β X) : St β X :=
  if i = j then s else
  if s.a j = 1 ∧ s.a i = 0 then
    ⟨update (update s.m j (if yes t (s.m j) then s.m i else flip (s.m i))) i (s.m j), update s.a j (s.a j - 1), update s.p j (xor (s.p j) (!yes t (s.m j)))⟩
  else ⟨s.m, update s.a j (s.a j - 1), s.p⟩
/-- **One-to-one on ALL contents** (and every content is reached). -/
theorem meet_bijective (ff : ∀ x, flip (flip x) = x) (i j : β) (t : T) : Bijective (meet yes flip i j t) := by
  refine bijective_iff_has_inverse.2 ⟨unmeet yes flip i j t, fun s => ?_, fun s => ?_⟩
  · by_cases e : i = j
    · simp [meet, unmeet, e]
    by_cases h : s.a j = 0 ∧ s.a i = 0
    · apply St.ext' <;> funext b <;> by_cases b1 : b = i <;> by_cases b2 : b = j <;> by_cases y : yes t (s.m i) <;>
        simp_all [meet, unmeet, Ne.symm e]
    · have h' : ¬ (s.a j + 1 = 1 ∧ s.a i = 0) := fun q => h ⟨by omega, q.2⟩
      simp only [meet, unmeet, if_neg e, if_neg h, update_self, update_of_ne e, if_neg h']
      apply St.ext' <;> simp
  · by_cases e : i = j
    · simp [meet, unmeet, e]
    by_cases h : s.a j = 1 ∧ s.a i = 0
    · apply St.ext' <;> funext b <;> by_cases b1 : b = i <;> by_cases b2 : b = j <;> by_cases y : yes t (s.m j) <;>
        simp_all [meet, unmeet, Ne.symm e]
    · have h' : ¬ (s.a j - 1 = 0 ∧ s.a i = 0) := fun q => h ⟨by omega, q.2⟩
      simp only [meet, unmeet, if_neg e, if_neg h, update_self, update_of_ne e, if_neg h']
      apply St.ext' <;> simp
/-- acts: a contact; turning a ball; copying a pointer cleanly onto another ball -/
inductive Act (β T Γ : Type) where
  | meet (i j : β) (t : T)
  | turn (i : β) (g : Γ)
  | copy (j n : β)
def act : Act β T Γ → St β X → St β X
  | .meet i j t, s => meet yes flip i j t s
  | .turn i g, s => ⟨update s.m i (turn g (s.m i)), s.a, s.p⟩
  | .copy j n, s => if j = n then s else ⟨s.m, s.a, update s.p n (xor (s.p n) (s.p j))⟩
/-- **No plan leads back.** The sum of ages never falls, and rises at every contact of two balls. -/
theorem never_back [Fintype β] (c : Act β T Γ) (s : St β X) :
    ∑ b, s.a b ≤ ∑ b, (act yes flip turn c s).a b ∧ ∀ i j t, c = .meet i j t → i ≠ j → ∑ b, s.a b < ∑ b, (act yes flip turn c s).a b := by
  have key : ∀ j : β, ∑ b, update s.a j (s.a j + 1) b = ∑ b, s.a b + 1 := by
    intro j; rw [sum_update_of_mem (mem_univ j), ← add_sum_erase univ s.a (mem_univ j), sdiff_singleton_eq_erase]; ring
  cases c with
  | meet i j t =>
    by_cases e : i = j
    · subst e; simp [act, meet]
    · have : ∑ b, (act yes flip turn (.meet i j t : Act β T Γ) s).a b = ∑ b, s.a b + 1 := by
        simp only [act, meet, if_neg e]; split_ifs <;> exact key j
      rw [this]; exact ⟨by omega, fun _ _ _ _ _ => by omega⟩
  | turn i g => exact ⟨le_refl _, fun _ _ _ h => by cases h⟩
  | copy j n => exact ⟨by simp only [act]; split_ifs <;> exact le_refl _, fun _ _ _ h => by cases h⟩
/-- a plan: look at ALL ages and pointers, freely and without touching; choose act and next step by all that has been seen -/
inductive Plan (β T Γ : Type) where
  | stop (f : (β → ℤ) → (β → Bool) → ℝ)
  | go (c : (β → ℤ) → (β → Bool) → Act β T Γ) (k : (β → ℤ) → (β → Bool) → Plan β T Γ)
def val : Plan β T Γ → St β X → ℝ
  | .stop f, s => f s.a s.p
  | .go c k, s => val (k s.a s.p) (act yes flip turn (c s.a s.p) s)
/-- equal except for marks of balls whose age isn't 0 -/
def Same (s s' : St β X) : Prop := s.a = s'.a ∧ s.p = s'.p ∧ ∀ b, s.a b = 0 → s.m b = s'.m b
-- marks of aged balls never come back: but an age below 0 could still reach 0, so ages are taken ≥ 0
theorem same_act (c : Act β T Γ) {s s' : St β X} (h : Same s s') (pos : ∀ b, 0 ≤ s.a b) :
    Same (act yes flip turn c s) (act yes flip turn c s') ∧ ∀ b, 0 ≤ (act yes flip turn c s).a b := by
  obtain ⟨m, a, p⟩ := s; obtain ⟨m', a', p'⟩ := s'
  obtain ⟨h1, h2, h3⟩ := h; simp only at h1 h2 h3 pos; subst h1; subst h2
  cases c with
  | meet i j t =>
    by_cases e : i = j
    · simpa [act, meet, e] using ⟨⟨rfl, rfl, h3⟩, pos⟩
    have pj : ∀ b, 0 ≤ update a j (a j + 1) b := by
      intro b; by_cases q : b = j
      · subst q; simp; have := pos b; omega
      · simpa [q] using pos b
    by_cases z : a j = 0 ∧ a i = 0
    · have mi := h3 i z.2; have mj := h3 j z.1
      refine ⟨⟨by simp [act, meet, e, z], by simp [act, meet, e, z, mi], ?_⟩, by simpa [act, meet, e, z] using pj⟩
      intro b hb
      by_cases b1 : b = i
      · subst b1; simp [act, meet, e, z, mi, mj]
      · by_cases b2 : b = j
        · subst b2; simp [act, meet, e, z] at hb
        · have : a b = 0 := by simpa [act, meet, e, z, b2] using hb
          simpa [act, meet, e, z, b1, b2] using h3 b this
    · refine ⟨⟨by simp [act, meet, e, z], by simp [act, meet, e, z], ?_⟩, by simpa [act, meet, e, z] using pj⟩
      intro b hb
      by_cases b2 : b = j
      · subst b2; have := pos b; simp [act, meet, e, z] at hb; omega
      · have : a b = 0 := by simpa [act, meet, e, z, b2] using hb
        simpa [act, meet, e, z] using h3 b this
  | turn i g =>
    refine ⟨⟨rfl, rfl, ?_⟩, pos⟩
    intro b hb; by_cases q : b = i
    · subst q; simp [act, h3 b hb]
    · simpa [act, q] using h3 b hb
  | copy j n => by_cases e : j = n <;> simpa [act, e] using ⟨⟨rfl, rfl, h3⟩, pos⟩
theorem val_same (P : Plan β T Γ) : ∀ {s s' : St β X}, Same s s' → (∀ b, 0 ≤ s.a b) → val yes flip turn P s = val yes flip turn P s' := by
  induction P with
  | stop f => intro s s' h _; simp only [val, h.1, h.2.1]
  | go c k ih =>
    intro s s' h pos; simp only [val]; rw [← h.1, ← h.2.1]
    have q := same_act yes flip turn (c s.a s.p) h pos; exact ih _ _ q.1 q.2
variable {Y : Type} [Fintype Y]
def Good (h : Y → X) (q : T → Y → Bool) : Prop := ∀ t, ∃ t' s, ∀ y, yes t (h y) = xor s (q t' y)
theorem split (μ : Y → ℝ) (c : Y → Bool) (F : Bool → ℝ) : ∑ y, μ y * F (c y) = (∑ y, if c y then μ y else 0) * F true + (∑ y, μ y - ∑ y, if c y then μ y else 0) * F false := by
  rw [sub_mul, sum_mul, sum_mul, sum_mul, ← sum_sub_distrib, ← sum_add_distrib]; refine sum_congr rfl fun y _ => ?_
  cases e : c y <;> simp
theorem balance (μ ν : Y → ℝ) (q : T → Y → Bool) (tot : ∑ y, μ y = ∑ y, ν y) (one : ∀ t, (∑ y, if q t y then μ y else 0) = ∑ y, if q t y then ν y else 0)
    {h : Y → X} (g : Good yes h q) (t : T) (F : Bool → ℝ) : ∑ y, μ y * F (yes t (h y)) = ∑ y, ν y * F (yes t (h y)) := by
  obtain ⟨t', s, e⟩ := g t; simp only [e]
  rw [split μ (q t') fun b => F (xor s b), split ν (q t') fun b => F (xor s b), tot, one]
/-- **Alike for every plan, any number of balls, free looks, like helpers, known marks.**  `s` fixes all other balls completely. Ball b carries the unknown mark `h y`.
μ, ν: two spreads with the same chance for each single question. -/
theorem alike (fl : ∀ t x, yes t (flip x) = !yes t x) (cl : ∀ g t, ∃ t' s, ∀ x, yes t (turn g x) = xor s (yes t' x))
    (μ ν : Y → ℝ) (q : T → Y → Bool) (tot : ∑ y, μ y = ∑ y, ν y) (one : ∀ t, (∑ y, if q t y then μ y else 0) = ∑ y, if q t y then ν y else 0)
    (P : Plan β T Γ) : ∀ (b : β) (s : St β X) (h : Y → X), Good yes h q → (∀ b, 0 ≤ s.a b) →
    ∑ y, μ y * val yes flip turn P ⟨update s.m b (h y), s.a, s.p⟩ = ∑ y, ν y * val yes flip turn P ⟨update s.m b (h y), s.a, s.p⟩ := by
  induction P with
  | stop f => intro b s h _ _; simp only [val, ← sum_mul, tot]
  | go c k ih =>
    intro b s h g pos
    by_cases live : s.a b = 0
    swap
    · have : ∀ y, val yes flip turn (.go c k) ⟨update s.m b (h y), s.a, s.p⟩ = val yes flip turn (.go c k) s := fun y =>
        val_same yes flip turn _ ⟨rfl, rfl, fun d hd => by have : d ≠ b := fun z => live (z ▸ hd); simp [this]⟩ pos
      simp only [this, ← sum_mul, tot]
    simp only [val]
    have K := ih s.a s.p
    cases c s.a s.p with
    | turn i g' =>
      by_cases e : i = b
      · subst e
        have st : ∀ y, act yes flip turn (.turn i g' : Act β T Γ) ⟨update s.m i (h y), s.a, s.p⟩ = ⟨update s.m i (turn g' (h y)), s.a, s.p⟩ := by
          intro y; simp [act]
        simp only [st]
        refine K i s (fun y => turn g' (h y)) (fun t => ?_) pos
        obtain ⟨t1, s1, e1⟩ := cl g' t; obtain ⟨t2, s2, e2⟩ := g t1
        exact ⟨t2, xor s1 s2, fun y => by rw [e1, e2]; cases s1 <;> cases s2 <;> simp⟩
      · have st : ∀ y, act yes flip turn (.turn i g' : Act β T Γ) ⟨update s.m b (h y), s.a, s.p⟩ = ⟨update (update s.m i (turn g' (s.m i))) b (h y), s.a, s.p⟩ := by
          intro y; simp only [act, update_of_ne e]; rw [update_comm (Ne.symm e)]
        simp only [st]; exact K b ⟨update s.m i (turn g' (s.m i)), s.a, s.p⟩ h g pos
    | copy j n =>
      by_cases e : j = n
      · simp only [act, if_pos e]; exact K b s h g pos
      · simp only [act, if_neg e]; exact K b ⟨s.m, s.a, update s.p n (xor (s.p n) (s.p j))⟩ h g pos
    | meet i j t =>
      by_cases e : i = j
      · simp only [act, meet, if_pos e]; exact K b s h g pos
      have pj : ∀ d, 0 ≤ update s.a j (s.a j + 1) d := by
        intro d; by_cases q : d = j
        · subst q; simp; have := pos d; omega
        · simpa [q] using pos d
      by_cases z : s.a j = 0 ∧ s.a i = 0
      swap
      · simp only [act, meet, if_neg e, if_neg z]; exact K b ⟨s.m, update s.a j (s.a j + 1), s.p⟩ h g pj
      simp only [act, meet, if_neg e, if_pos z]
      by_cases bi : i = b
      · subst bi
        -- the unknown mark is read: only the answer matters, the old mark sits in an aged ball
        have st : ∀ y, val yes flip turn (k s.a s.p) ⟨update (update (update s.m i (h y)) j (update s.m i (h y) i)) i
              (if yes t (update s.m i (h y) i) then update s.m i (h y) j else flip (update s.m i (h y) j)), update s.a j (s.a j + 1), update s.p j (xor (s.p j) (!yes t (update s.m i (h y) i)))⟩
            = (fun r : Bool => val yes flip turn (k s.a s.p) ⟨update s.m i (if r then s.m j else flip (s.m j)), update s.a j (s.a j + 1), update s.p j (xor (s.p j) (!r))⟩) (yes t (h y)) := by
          intro y; refine val_same yes flip turn _ ⟨rfl, by simp, fun d hd => ?_⟩ pj
          have dj : d ≠ j := by intro q; subst q; simp [z.1] at hd
          by_cases di : d = i
          · subst di; simp [Ne.symm e]
          · simp [di, dj]
        simp only [st]; exact balance yes μ ν q tot one g t (fun r : Bool => val yes flip turn (k s.a s.p) ⟨update s.m i (if r then s.m j else flip (s.m j)), update s.a j (s.a j + 1), update s.p j (xor (s.p j) (!r))⟩)
      · by_cases bj : j = b
        · subst bj
          -- the unknown ball serves: its mark moves on, perhaps flipped
          have st : ∀ y, update (update (update s.m j (h y)) j (update s.m j (h y) i)) i (if yes t (s.m i) then update s.m j (h y) j else flip (update s.m j (h y) j))
              = update (update s.m j (s.m i)) i (if yes t (s.m i) then h y else flip (h y)) := by
            intro y; simp [e]
          have sp : ∀ y, yes t (update s.m j (h y) i) = yes t (s.m i) := by intro y; simp [e]
          simp only [sp, st]
          refine K i ⟨update s.m j (s.m i), update s.a j (s.a j + 1), update s.p j (xor (s.p j) (!yes t (s.m i)))⟩ (fun y => if yes t (s.m i) then h y else flip (h y)) ?_ pj
          intro t0; obtain ⟨t1, s1, e1⟩ := g t0
          cases yes t (s.m i)
          · exact ⟨t1, !s1, fun y => by simp [fl, e1]⟩
          · exact ⟨t1, s1, fun y => by simp [e1]⟩
        · have mi : ∀ y, update s.m b (h y) i = s.m i := fun y => update_of_ne bi _ _
          have mj : ∀ y, update s.m b (h y) j = s.m j := fun y => update_of_ne bj _ _
          have st : ∀ y v w, update (update (update s.m b (h y)) j v) i w = update (update (update s.m j v) i w) b (h y) := by
            intro y v w; funext d
            by_cases d1 : d = i
            · subst d1; simp [bi]
            · by_cases d2 : d = b
              · subst d2; simp [d1, Ne.symm bj]
              · by_cases d3 : d = j
                · subst d3; simp [d1, d2]
                · simp [d1, d2, d3]
          simp only [mi, mj, st]
          exact K b ⟨update (update s.m j (s.m i)) i (if yes t (s.m i) then s.m j else flip (s.m j)), update s.a j (s.a j + 1), update s.p j (xor (s.p j) (!yes t (s.m i)))⟩ h g pj
#print axioms meet_bijective
#print axioms never_back
#print axioms alike
end Age
