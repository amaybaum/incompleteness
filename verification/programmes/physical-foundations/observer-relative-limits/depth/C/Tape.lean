import Std

/-!
Finite prediction trees for geometric tape requests. A depth n tree
describes a nonempty set of n-bit replies by their common prefixes.
The cost is summed over all source words with weights 2^(n-j).
-/

namespace GeometricTape

def Bits : Nat → Type
  | 0 => Unit
  | n+1 => Bool × Bits n

inductive Book : Nat → Type where
  | endWord : Book 0
  | one {n} (bit : Bool) (rest : Book n) : Book (n+1)
  | fork {n} (zeroBranch oneBranch : Book n) : Book (n+1)

open Book

def size : {n : Nat} → Book n → Nat
  | _, endWord => 1
  | _, one _ t => size t
  | _, fork s t => size s + size t

def penalty (n : Nat) (a b : Bool) : Nat := if a = b then 0 else 2^n

def nearest : {n : Nat} → Book n → Bits n → Nat
  | 0, endWord, _ => 0
  | n+1, one b t, (a,x) => penalty n a b + nearest t x
  | n+1, fork s t, (a,x) =>
      min (penalty n a false + nearest s x) (penalty n a true + nearest t x)

def sumWords : (n : Nat) → (Bits n → Nat) → Nat
  | 0, f => f ()
  | n+1, f => sumWords n (fun x => f (false,x)) + sumWords n (fun x => f (true,x))

def cost {n : Nat} (t : Book n) : Nat := sumWords n (nearest t)

/-- Twice the sum of distances plus the constant from a guessed tail. -/
def shifted {n : Nat} (t : Book n) : Nat := 2 * cost t + 2^n

theorem size_pos {n : Nat} (t : Book n) : 0 < size t := by
  induction t <;> simp [size] <;> omega

theorem nearest_lt {n : Nat} (t : Book n) (x : Bits n) : nearest t x < 2^n := by
  induction t with
  | endWord => simp [nearest]
  | @one n b t ih =>
    obtain ⟨a,x⟩ := x
    have h := ih x
    simp only [nearest, penalty, Nat.pow_succ]
    split <;> omega
  | @fork n s t ihs iht =>
    obtain ⟨a,x⟩ := x
    have h := ihs x
    have h' := iht x
    cases a <;> simp [nearest, penalty, Nat.pow_succ] <;> omega

theorem sumWords_add (n c : Nat) (f : Bits n → Nat) :
    sumWords n (fun x => c + f x) = 2^n * c + sumWords n f := by
  induction n with
  | zero => simp [sumWords]
  | succ n ih =>
    simp only [sumWords, ih, Nat.pow_succ]
    grind

theorem cost_one {n : Nat} (b : Bool) (t : Book n) :
    cost (one b t) = 2 * cost t + 4^n := by
  have h : 2^n * 2^n = (4 : Nat)^n := by rw [← Nat.mul_pow]
  cases b <;> simp only [cost, sumWords, nearest, penalty, Bool.false_eq_true,
    Bool.true_eq_false, ↓reduceIte, Nat.zero_add, sumWords_add, h] <;> grind

theorem nearest_false {n : Nat} (s t : Book n) (x : Bits n) :
    nearest (fork s t) (false,x) = nearest s x := by
  have h := nearest_lt s x
  simp [nearest, penalty]
  omega

theorem nearest_true {n : Nat} (s t : Book n) (x : Bits n) :
    nearest (fork s t) (true,x) = nearest t x := by
  have h := nearest_lt t x
  simp [nearest, penalty]
  omega

theorem cost_fork {n : Nat} (s t : Book n) :
    cost (fork s t) = cost s + cost t := by
  simp only [cost, sumWords, nearest_false, nearest_true]

theorem shifted_one {n : Nat} (b : Bool) (t : Book n) :
    shifted (one b t) = 2 * shifted t + 2 * 4^n := by
  simp only [shifted, cost_one, Nat.pow_succ]
  omega

theorem shifted_fork {n : Nat} (s t : Book n) :
    shifted (fork s t) = shifted s + shifted t := by
  simp only [shifted, cost_fork, Nat.pow_succ]
  omega

/-- Supporting bound for every natural number m, regardless of how many
predictions occur. It is sharp when the count is between 2^m and 2^(m+1). -/
theorem support {n : Nat} (t : Book n) (m : Nat) :
    3 * 2^m * 4^n ≤ 2 * 4^m * shifted t + size t * 4^n := by
  induction t generalizing m with
  | endWord =>
    cases m with
    | zero => decide
    | succ m =>
      have h := Nat.pow_le_pow_left (show 2 ≤ 4 by decide) m
      simp only [shifted, cost, sumWords, nearest, size, Nat.pow_zero, Nat.pow_succ]
      grind
  | @one n b t ih =>
    cases m with
    | zero =>
      have h := ih 0
      have hk := Nat.mul_le_mul_right (4^n) (size_pos t)
      simp only [shifted_one, size, Nat.pow_succ, Nat.pow_zero] at h ⊢
      grind
    | succ m =>
      have h := ih m
      have hp := Nat.mul_le_mul_right (4^n)
        (Nat.pow_le_pow_left (show 2 ≤ 4 by decide) m)
      simp only [shifted_one, size, Nat.pow_succ]
      grind
  | @fork n s t ihs iht =>
    cases m with
    | zero =>
      have hs := ihs 0
      have ht := iht 0
      have hks := Nat.mul_le_mul_right (4^n) (size_pos s)
      have hkt := Nat.mul_le_mul_right (4^n) (size_pos t)
      simp only [shifted_fork, size, Nat.pow_succ, Nat.pow_zero] at hs ht ⊢
      grind
    | succ m =>
      have hs := ihs m
      have ht := iht m
      simp only [shifted_fork, size, Nat.pow_succ]
      grind

def constant : (n : Nat) → Book n
  | 0 => endWord
  | n+1 => one false (constant n)

theorem constant_size (n : Nat) : size (constant n) = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih

theorem constant_shifted (n : Nat) : shifted (constant n) = 4^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [constant, shifted_one, ih, Nat.pow_succ]
    omega

/-- At depth m, split j of the 2^m leaf prefixes once more. -/
theorem attained (m n j : Nat) (hn : m < n) (hj : j ≤ 2^m) :
    ∃ t : Book n, size t = 2^m + j ∧
      2 * 4^m * shifted t + size t * 4^n = 3 * 2^m * 4^n := by
  induction m generalizing n j with
  | zero =>
    cases n with
    | zero => omega
    | succ n =>
      have h : j = 0 ∨ j = 1 := by simp only [Nat.pow_zero] at hj; omega
      rcases h with rfl | rfl
      · refine ⟨constant (n+1), ?_, ?_⟩
        · simp [constant_size]
        · rw [constant_shifted, constant_size]
          grind
      · refine ⟨fork (constant n) (constant n), ?_, ?_⟩
        · simp [size, constant_size]
        · rw [shifted_fork, constant_shifted, size, constant_size, Nat.pow_succ]
          grind
  | succ m ih =>
    cases n with
    | zero => omega
    | succ n =>
      rw [Nat.pow_succ] at hj
      let a := min j (2^m)
      let b := j - a
      have ha : a ≤ 2^m := by unfold a; omega
      have hb : b ≤ 2^m := by unfold b a; omega
      have hab : a + b = j := by unfold b a; omega
      obtain ⟨s, hks, hs⟩ := ih n a (by omega) ha
      obtain ⟨t, hkt, ht⟩ := ih n b (by omega) hb
      refine ⟨fork s t, ?_, ?_⟩
      · rw [size, hks, hkt, Nat.pow_succ]
        omega
      · simp only [shifted_fork, size, Nat.pow_succ]
        grind

theorem bracket (n k : Nat) (hn : 0 < n) (hk : 0 < k) (hu : k ≤ 2^n) :
    ∃ m, m < n ∧ 2^m ≤ k ∧ k ≤ 2^(m+1) := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : 2^n ≤ k
    · exact ⟨n, by omega, h, hu⟩
    · have hn' : 0 < n := by
        cases n with
        | zero => simp at h; omega
        | succ n => omega
      obtain ⟨m, hm, hlo, hhi⟩ := ih hn' (by omega)
      exact ⟨m, by omega, hlo, hhi⟩

/-- Exact optimum among all trees of at most k leaves. All quantities
are integers. Divide cost by 4^n for the unnormalized truncated error. -/
theorem exact_cost (n k : Nat) (hn : 0 < n) (hk : 0 < k) (hu : k ≤ 2^n) :
    ∃ (m : Nat) (t : Book n), m < n ∧ 2^m ≤ k ∧ k ≤ 2^(m+1) ∧ size t = k ∧
      2 * 4^m * (2 * cost t + 2^n) = (3 * 2^m - k) * 4^n ∧
      ∀ s : Book n, size s ≤ k → cost t ≤ cost s := by
  obtain ⟨m, hm, hlo, hhi⟩ := bracket n k hn hk hu
  have hhi' := hhi
  rw [Nat.pow_succ] at hhi'
  obtain ⟨t, ht, he⟩ := attained m n (k - 2^m) hm (by omega)
  have hsize : size t = k := by omega
  rw [hsize] at he
  refine ⟨m, t, hm, hlo, hhi, hsize, ?_, ?_⟩
  · rw [Nat.sub_mul]
    unfold shifted at he
    omega
  · intro s hs
    have h := support s m
    have hs' := Nat.mul_le_mul_right (4^n) hs
    have hh : 2 * 4^m * shifted t ≤ 2 * 4^m * shifted s := by omega
    have hp : 0 < 2 * (4 : Nat)^m := Nat.mul_pos (by decide) (Nat.pow_pos (by decide))
    have h' := Nat.le_of_mul_le_mul_left hh hp
    unfold shifted at h'
    omega

/- From prediction trees to unrestricted deterministic encoders and back. -/

def distance : (n : Nat) → Bits n → Bits n → Nat
  | 0, _, _ => 0
  | n+1, (a,x), (b,y) => penalty n a b + distance n x y

def path : (n : Nat) → Bits n → Book n
  | 0, _ => endWord
  | n+1, (a,x) => one a (path n x)

theorem path_size (n : Nat) (x : Bits n) : size (path n x) = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨b,x⟩ := x
    exact ih x

theorem nearest_path (n : Nat) (x y : Bits n) :
    nearest (path n y) x = distance n x y := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨a,x⟩ := x
    obtain ⟨b,y⟩ := y
    simp only [path, nearest, distance, ih]

theorem adjoin {n : Nat} (t : Book n) (y : Bits n) :
    ∃ u : Book n, size u ≤ size t + 1 ∧
      ∀ x, nearest u x ≤ nearest t x ∧ nearest u x ≤ distance n x y := by
  induction t with
  | endWord => exact ⟨endWord, by decide, fun _ => ⟨Nat.le_refl _, Nat.le_refl _⟩⟩
  | @one n b t ih =>
    obtain ⟨a,y⟩ := y
    by_cases h : a = b
    · subst a
      obtain ⟨u, hu, hnear⟩ := ih y
      refine ⟨one b u, hu, ?_⟩
      rintro ⟨c,x⟩
      obtain ⟨h1,h2⟩ := hnear x
      simp only [nearest, distance]
      omega
    · cases b <;> cases a <;> simp at h
      · refine ⟨fork t (path n y), by simp [size, path_size], ?_⟩
        rintro ⟨c,x⟩
        simp only [nearest, distance, nearest_path]
        omega
      · refine ⟨fork (path n y) t, by simp [size, path_size, Nat.add_comm], ?_⟩
        rintro ⟨c,x⟩
        simp only [nearest, distance, nearest_path]
        omega
  | @fork n s t ihs iht =>
    obtain ⟨a,y⟩ := y
    cases a with
    | false =>
      obtain ⟨u, hu, hnear⟩ := ihs y
      refine ⟨fork u t, by simp only [size]; omega, ?_⟩
      rintro ⟨c,x⟩
      obtain ⟨h1,h2⟩ := hnear x
      simp only [nearest, distance]
      omega
    | true =>
      obtain ⟨u, hu, hnear⟩ := iht y
      refine ⟨fork s u, by simp only [size]; omega, ?_⟩
      rintro ⟨c,x⟩
      obtain ⟨h1,h2⟩ := hnear x
      simp only [nearest, distance]
      omega

theorem cover {n : Nat} (ys : List (Bits n)) (h : 0 < ys.length) :
    ∃ t : Book n, size t ≤ ys.length ∧
      ∀ y ∈ ys, ∀ x, nearest t x ≤ distance n x y := by
  induction ys with
  | nil => simp at h
  | cons y ys ih =>
    by_cases hp : 0 < ys.length
    · obtain ⟨t, ht, he⟩ := ih hp
      obtain ⟨u, hu, hnear⟩ := adjoin t y
      refine ⟨u, by simp only [List.length_cons]; omega, ?_⟩
      intro z hz x
      rcases List.mem_cons.mp hz with rfl | hz
      · exact (hnear x).2
      · exact Nat.le_trans (hnear x).1 (he z hz x)
    · have hz : ys = [] := by simpa using hp
      subst ys
      refine ⟨path n y, by simp [path_size], ?_⟩
      intro z hz x
      have hzy : z = y := by simpa using hz
      rw [hzy, nearest_path]
      exact Nat.le_refl _

def predictions : {n : Nat} → Book n → List (Bits n)
  | _, endWord => [()]
  | _, one b t => (predictions t).map (fun y => (b,y))
  | _, fork s t => (predictions s).map (fun y => (false,y)) ++
      (predictions t).map (fun y => (true,y))

theorem predictions_length {n : Nat} (t : Book n) :
    (predictions t).length = size t := by
  induction t with
  | endWord => rfl
  | one b t ih => erw [predictions, List.length_map, ih, size]
  | fork s t ihs iht =>
    erw [predictions, List.length_append, List.length_map, List.length_map, ihs, iht, size]

theorem hit {n : Nat} (t : Book n) (x : Bits n) :
    ∃ y ∈ predictions t, distance n x y = nearest t x := by
  induction t with
  | endWord => exact ⟨(), List.mem_cons_self, rfl⟩
  | @one n b t ih =>
    obtain ⟨a,x⟩ := x
    obtain ⟨y, hy, he⟩ := ih x
    refine ⟨(b,y), List.mem_map.mpr ⟨y,hy,rfl⟩, ?_⟩
    simp only [distance, nearest, he]
  | @fork n s t ihs iht =>
    obtain ⟨a,x⟩ := x
    cases a with
    | false =>
      obtain ⟨y, hy, he⟩ := ihs x
      refine ⟨(false,y), List.mem_append_left _ (List.mem_map.mpr ⟨y,hy,rfl⟩), ?_⟩
      rw [nearest_false, distance, he]
      simp [penalty]
    | true =>
      obtain ⟨y, hy, he⟩ := iht x
      refine ⟨(true,y), List.mem_append_right _ (List.mem_map.mpr ⟨y,hy,rfl⟩), ?_⟩
      rw [nearest_true, distance, he]
      simp [penalty]

def risk (n k : Nat) (encode : Bits n → Fin k) (decode : Fin k → Bits n) : Nat :=
  sumWords n (fun x => distance n x (decode (encode x)))

theorem sumWords_mono (n : Nat) (f g : Bits n → Nat) (h : ∀ x, f x ≤ g x) :
    sumWords n f ≤ sumWords n g := by
  induction n with
  | zero => exact h ()
  | succ n ih =>
    rw [sumWords, sumWords]
    exact Nat.add_le_add (ih _ _ (fun x => h (false,x))) (ih _ _ (fun x => h (true,x)))

theorem lower (n k : Nat) (hk : 0 < k) (e : Bits n → Fin k) (d : Fin k → Bits n) :
    ∃ t : Book n, size t ≤ k ∧ cost t ≤ risk n k e d := by
  obtain ⟨t, ht, h⟩ := cover (List.ofFn d) (by simpa using hk)
  refine ⟨t, by simpa using ht, sumWords_mono n _ _ ?_⟩
  intro x
  exact h _ (List.mem_ofFn.mpr ⟨e x,rfl⟩) x

theorem realize {n k : Nat} (t : Book n) (h : size t = k) :
    ∃ (e : Bits n → Fin k) (d : Fin k → Bits n), risk n k e d = cost t := by
  have hl := (predictions_length t).trans h
  let d : Fin k → Bits n := fun i => (predictions t).get (Fin.cast hl.symm i)
  have he : ∀ x, ∃ i, distance n x (d i) = nearest t x := by
    intro x
    obtain ⟨y, hy, hx⟩ := hit t x
    obtain ⟨i, hi⟩ := List.get_of_mem hy
    refine ⟨Fin.cast hl i, ?_⟩
    unfold d
    rw [Fin.cast_cast, Fin.cast_refl, id_eq, hi, hx]
  refine ⟨fun x => Classical.choose (he x), d, ?_⟩
  exact congrArg (sumWords n) (funext fun x => Classical.choose_spec (he x))

/-- Optimal deterministic risk for all n-bit source words, k messages and
n-bit decoded predictions. To get the conditional error on the finite
menu, divide risk by (2^n) * (2^n - 1). -/
theorem optimal_risk (n k : Nat) (hn : 0 < n) (hk : 0 < k) (hu : k ≤ 2^n) :
    ∃ (m : Nat) (e : Bits n → Fin k) (d : Fin k → Bits n),
      m < n ∧ 2^m ≤ k ∧ k ≤ 2^(m+1) ∧
      2 * 4^m * (2 * risk n k e d + 2^n) = (3 * 2^m - k) * 4^n ∧
      ∀ (e' : Bits n → Fin k) (d' : Fin k → Bits n), risk n k e d ≤ risk n k e' d' := by
  obtain ⟨m,t,hm,hlo,hhi,ht,he,hmin⟩ := exact_cost n k hn hk hu
  obtain ⟨e,d,hr⟩ := realize t ht
  refine ⟨m,e,d,hm,hlo,hhi,hr.symm ▸ he,?_⟩
  intro e' d'
  obtain ⟨s,hs,hl⟩ := lower n k hk e' d'
  exact hr.symm ▸ Nat.le_trans (hmin s hs) hl

end GeometricTape

#print axioms GeometricTape.nearest_lt
#print axioms GeometricTape.cost_one
#print axioms GeometricTape.cost_fork
#print axioms GeometricTape.support
#print axioms GeometricTape.attained
#print axioms GeometricTape.exact_cost
#print axioms GeometricTape.lower
#print axioms GeometricTape.realize
#print axioms GeometricTape.optimal_risk
