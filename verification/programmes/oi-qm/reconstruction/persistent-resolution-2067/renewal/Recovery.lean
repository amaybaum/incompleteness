import Std

/-!
A finite ambiguity budget. A candidate report at index n can list
at most n settings. The sum of hit probabilities at distinct settings
is then at most n under any one reference law. Use integer lower
scores in units of 1/b to allow arbitrary probabilities outside Lean.
The kernel argument starts at the resulting finite score budgets.
-/
namespace Recovery

variable {X : Type}

/-- Quantitative finite witness. With score scale b, if every candidate
had reference hit score at least h, they could not outnumber this budget.
Use upper confidence on a miss from the integer rounding separately. -/
theorem witness (xs : List X) (s : X → Nat) (b n h : Nat)
    (cap : (xs.map s).sum ≤ b*n) (many : b*n < xs.length*h) :
    ∃ a, a ∈ xs ∧ s a < h := by
  apply Classical.byContradiction
  intro bad
  have all (a : X) (ha : a ∈ xs) : h ≤ s a := by
    by_cases p : s a < h
    · exact False.elim (bad ⟨a,ha,p⟩)
    · omega
  have low (ys : List X) (f : ∀ a, a ∈ ys → h ≤ s a) :
      ys.length*h ≤ (ys.map s).sum := by
    induction ys with
    | nil => simp
    | cons a ys ih =>
      have l := f a (by simp)
      have r := ih (fun q hq => f q (by simp [hq]))
      simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
      omega
  have := low xs all
  omega

theorem boundedSet (p : X → Prop) (M : Nat)
    (cap : ∀ xs : List X, xs.Nodup → (∀ x, x ∈ xs → p x) → xs.length ≤ M) :
    ∃ xs : List X, xs.length ≤ M ∧ ∀ x, p x → x ∈ xs := by
  apply Classical.byContradiction
  intro bad
  have build (k : Nat) : ∃ xs : List X,
      xs.length = k ∧ xs.Nodup ∧ (∀ x, x ∈ xs → p x) := by
    induction k with
    | zero => exact ⟨[],rfl,by simp,by simp⟩
    | succ k ih =>
      obtain ⟨xs, hlen, nodup, each⟩ := ih
      have found : ∃ x, p x ∧ x ∉ xs := by
        apply Classical.byContradiction
        intro none
        apply bad
        refine ⟨xs,cap xs nodup each,?_⟩
        intro x px
        exact Classical.byContradiction (fun z => none ⟨x,px,z⟩)
      obtain ⟨a,pa,nmem⟩ := found
      refine ⟨a::xs,by simp [hlen],List.nodup_cons.mpr ⟨nmem,nodup⟩,?_⟩
      intro x hx
      rcases List.mem_cons.mp hx with rfl|h
      · exact pa
      · exact each x h
  obtain ⟨xs,len,nd,each⟩ := build (M+1)
  have := cap xs nd each
  omega

/-- Scores for all reference indices i, list budgets n and settings x.
A positive score on some list for some reference suffices. -/
theorem countableCover (s : Nat → Nat → X → Nat) (b : Nat)
    (budget : ∀ i n (xs : List X), xs.Nodup → (xs.map (s i n)).sum ≤ b*n)
    (found : ∀ x, ∃ i n, 0 < s i n x) :
    ∃ lists : Nat → Nat → List X,
      (∀ i n, (lists i n).length ≤ b*n) ∧
      ∀ x, ∃ i n, x ∈ lists i n := by
  have each (i n : Nat) : ∃ xs : List X,
      xs.length ≤ b*n ∧ ∀ x, 0 < s i n x → x ∈ xs := by
    apply boundedSet
    intro xs nd pos
    apply Classical.byContradiction
    intro too
    obtain ⟨a,mem,small⟩ := witness xs (s i n) b n 1 (budget i n xs nd) (by omega)
    have := pos a mem
    omega
  let lists := fun i n => Classical.choose (each i n)
  refine ⟨lists,fun i n => (Classical.choose_spec (each i n)).1,?_⟩
  intro x
  obtain ⟨i,n,h⟩ := found x
  exact ⟨i,n,(Classical.choose_spec (each i n)).2 x h⟩

/-- Changing one of countably many coordinates in a product is
not itself a countable statistical factorization. By contrast, at
a variable finite handoff a known inverse gives a candidate list. -/
theorem atTime {W : Type} (f g : W → W) (inv : ∀ w, g (f w) = w)
    (read : W → X)
    (walk back : Nat → W → W)
    (zero : ∀ w, walk 0 w = w) (step : ∀ n w, walk (n+1) w = f (walk n w))
    (start : ∀ w, back 0 w = w) (undo : ∀ n w, back (n+1) w = back n (g w))
    (w : W) (n : Nat) : read (back n (walk n w)) = read w := by
  induction n with
  | zero => rw [zero,start]
  | succ n ih => rw [step,undo,inv,ih]

#print axioms witness
#print axioms boundedSet
#print axioms countableCover
#print axioms atTime

end Recovery
