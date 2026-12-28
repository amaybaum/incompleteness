/- C1p + records + "looks like nothing is nothing", odd number of questions => no further pair numbers. Core Lean.
   V = values of the further numbers (index type any). S a, S' b = half turns of cell 1, cell 2 on them. -/
abbrev Vec (ι : Type) := ι → Int
def ng {ι : Type} (x : Vec ι) : Vec ι := fun i => - x i
def ad {ι : Type} (x y : Vec ι) : Vec ι := fun i => x i + y i
def z0 {ι : Type} : Vec ι := fun _ => 0
def run {V : Type} : List (V → V) → V → V
  | [], x => x
  | f :: l, x => f (run l x)
/-- if every map of an odd list sends each multiple ±v to its negative, the product sends v to -v -/
theorem run_neg {ι : Type} (l : List (Vec ι → Vec ι)) (v : Vec ι)
    (h1 : ∀ f ∈ l, f v = ng v) (h2 : ∀ f ∈ l, f (ng v) = v) :
    run l v = if l.length % 2 = 0 then v else ng v := by
  induction l with
  | nil => simp [run]
  | cons f l ih =>
    have b := ih (fun g hg => h1 g (by simp [hg])) (fun g hg => h2 g (by simp [hg]))
    have c1 := h1 f (by simp)
    have c2 := h2 f (by simp)
    simp only [run, List.length_cons]; rw [b]
    rcases Nat.mod_two_eq_zero_or_one l.length with e | e
    · have : (l.length + 1) % 2 = 1 := by omega
      simp [e, this, c1]
    · have : (l.length + 1) % 2 = 0 := by omega
      simp [e, this, c2]
theorem zero_of {ι : Type} (v : Vec ι) (h : v = ng v) : v = z0 := by
  funext i; have := congrFun h i; simp only [ng] at this; simp only [z0]; omega
theorem flips {ι : Type} (f : Vec ι → Vec ι) (v : Vec ι) (h : ad v (f v) = z0) : f v = ng v := by
  funext i; have := congrFun h i; simp only [ad, z0] at this; simp only [ng]; omega
/-- Main step. `C`: after a record of a on cell 1 and of b on cell 2 no further number is left
    ((1+S'_b)(1+S_a) h = 0). `N1`,`N2`: an odd list of questions whose half turns do nothing together. -/
theorem no_hidden {ι A B : Type} (S : A → Vec ι → Vec ι) (S' : B → Vec ι → Vec ι)
    (o : ∀ a v, S a (ng v) = ng (S a v)) (o' : ∀ b v, S' b (ng v) = ng (S' b v))
    (C : ∀ a b h, ad (ad h (S a h)) (S' b (ad h (S a h))) = z0)
    (la : List A) (lb : List B) (oa : la.length % 2 = 1) (ob : lb.length % 2 = 1)
    (N1 : ∀ h, run (la.map S) h = h) (N2 : ∀ h, run (lb.map S') h = h) (h : Vec ι) : h = z0 := by
  have nn : ∀ v : Vec ι, ng (ng v) = v := fun v => by funext i; simp [ng]
  have key : ∀ a, ad h (S a h) = z0 := by
    intro a
    have f : ∀ b, S' b (ad h (S a h)) = ng (ad h (S a h)) := fun b => flips _ _ (C a b h)
    have r := run_neg (lb.map S') (ad h (S a h))
      (by intro g hg; obtain ⟨b, _, rfl⟩ := List.mem_map.mp hg; exact f b)
      (by intro g hg; obtain ⟨b, _, rfl⟩ := List.mem_map.mp hg; rw [o', f b, nn])
    rw [N2] at r; simp [ob] at r; exact zero_of _ r
  have f : ∀ a, S a h = ng h := fun a => flips _ _ (key a)
  have r := run_neg (la.map S) h
    (by intro g hg; obtain ⟨b, _, rfl⟩ := List.mem_map.mp hg; exact f b)
    (by intro g hg; obtain ⟨b, _, rfl⟩ := List.mem_map.mp hg; rw [o, f b, nn])
  rw [N1] at r; simp [oa] at r; exact zero_of _ r
#print axioms no_hidden
