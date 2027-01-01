import Std

/- A transparent export bound. Finite binary phase space, signs ±1.
   The character-table input is orthogonality of distinct columns.
   The cardinal proof does not use an asserted dimension bound. -/
namespace PC.Capacity

variable {A I V B : Type}

def total (l : List A) (f : A → Int) := (l.map f).sum

@[simp] theorem empty (f : A → Int) : total [] f = 0 := rfl
@[simp] theorem step (a : A) (l : List A) (f : A → Int) :
    total (a::l) f = f a + total l f := by simp [total]

theorem add (l : List A) (f g : A → Int) :
    total l (fun a => f a + g a) = total l f + total l g := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [step, ih]; omega

theorem scale (l : List A) (c : Int) (f : A → Int) :
    total l (fun a => c * f a) = c * total l f := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [step, ih, Int.mul_add]

theorem scale' (l : List A) (c : Int) (f : A → Int) :
    total l (fun a => f a * c) = total l f * c := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [step, ih, Int.add_mul]

theorem exchange (l : List A) (r : List B) (f : A → B → Int) :
    total l (fun a => total r (f a)) = total r (fun b => total l (fun a => f a b)) := by
  induction l with
  | nil =>
    simp only [empty]
    induction r with
    | nil => rfl
    | cons b r ih => simp [← ih]
  | cons a l ih => simp only [step, add, ih]

theorem constant (l : List A) (f : A → Int) (c : Int) (h : ∀ a ∈ l, f a = c) :
    total l f = l.length * c := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.mem_cons, forall_eq_or_imp] at h
    simp [h.1, ih h.2, Int.add_mul, Int.add_comm]

theorem inline_eq (l : List A) (f g : A → Int) (h : ∀ a ∈ l, f a = g a) :
    total l f = total l g := by
  unfold total
  rw [List.map_inj_left.mpr h]

theorem spike (r : List A) (f : A → Int) (a : A) (n : r.Nodup) (m : a ∈ r)
    (h : ∀ b ∈ r, a ≠ b → f b = 0) :
    total r f = f a := by
  induction r with
  | nil => simp at m
  | cons b r ih =>
    obtain ⟨nb,nr⟩ := List.nodup_cons.mp n
    by_cases e : a = b
    · subst b
      have z : total r f = r.length * 0 := constant _ _ _ (by
        intro t ht
        apply h t (by simp [ht])
        intro eq
        exact nb (eq.symm ▸ ht))
      simp [z]
    · have m' := (List.mem_cons.mp m).resolve_left e
      have hh : ∀ t ∈ r, a ≠ t → f t = 0 := fun t ht => h t (by simp [ht])
      simp [h b (by simp) e, ih nr m' hh]

theorem energy (u r : List A) (s : A → A → Int) (n : r.Nodup)
    (diag : ∀ a ∈ r, total u (fun i => s i a * s i a) = u.length)
    (cross : ∀ a ∈ r, ∀ b ∈ r, a ≠ b → total u (fun i => s i a * s i b) = 0) :
    total u (fun i => total r (s i) * total r (s i)) = r.length * (u.length : Int) := by
  simp only [← scale' r _ (s _)]
  rw [exchange]
  apply constant
  intro a ha
  simp only [← scale r _ (s _)]
  rw [exchange]
  exact (spike r _ a n ha (cross a ha)).trans (diag a ha)

theorem squares (l : List A) (f : A → Int) : 0 ≤ total l (fun a => f a * f a) := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [step]
    have h : 0 ≤ f a * f a := by
      by_cases h : 0 ≤ f a
      · exact Int.mul_nonneg h h
      · have t : 0 ≤ -f a := by omega
        simpa only [Int.neg_mul_neg] using Int.mul_nonneg t t
    omega

theorem rectangle (l r tail : List A) (s : A → A → Int) (n : r.Nodup)
    (ones : ∀ a ∈ l, ∀ b ∈ r, s a b = 1)
    (diag : ∀ a ∈ r, total (l++tail) (fun i => s i a * s i a) = (l++tail).length)
    (cross : ∀ a ∈ r, ∀ b ∈ r, a ≠ b → total (l++tail) (fun i => s i a * s i b) = 0) :
    (l.length : Int) * r.length ≤ (l++tail).length := by
  by_cases hr : r.length = 0
  · simp [hr]; omega
  have h := energy (l++tail) r s n diag cross
  have low : total l (fun i => total r (s i) * total r (s i)) =
      l.length * ((r.length : Int) * r.length) := by
    apply constant
    intro a ha
    simp [constant r _ 1 (ones a ha)]
  have rest := squares tail (fun i => total r (s i))
  have cat (f : A → Int) : total (l++tail) f = total l f + total tail f := by
    simp [total, List.sum_append]
  rw [cat, low, ← Int.mul_assoc, Int.mul_comm (r.length : Int) ((l++tail).length : Int)] at h
  apply Int.le_of_mul_le_mul_right (a := r.length) _ (by omega)
  omega

def bank (i : List I) (v : List V) (out : I → V → A) :=
  i.flatMap (fun t => v.map (out t))

theorem size (i : List I) (v : List V) (out : I → V → A) :
    (bank i v out).length = i.length * v.length := by
  induction i with
  | nil => simp [bank]
  | cons a l ih =>
    unfold bank at *
    simp [ih, Nat.add_mul, Nat.add_comm]

/-- out is the apparatus part on differences. If the source evolves
    passively, removing the source sign from the joint pairing gives
    pairing on the prepared apparatus. rad lists its radical.
    n says the output banks for the selected signals are distinct
    even as the prepared state varies. tail completes the enumeration. -/
theorem transparent (i : List I) (v rad : List V) (out : I → V → A)
    (tail : List A) (s : A → A → Int) (ready : V → V → Int) (source : I → I → Int)
    (nz : ∀ a b, source a b ≠ 0)
    (pres : ∀ a ∈ i, ∀ b ∈ i, ∀ u ∈ v, ∀ w ∈ rad,
      source a b * s (out a u) (out b w) = source a b * ready u w)
    (nulls : ∀ u ∈ v, ∀ w ∈ rad, ready u w = 1)
    (n : (bank i rad out).Nodup)
    (diag : ∀ a ∈ bank i rad out, total (bank i v out ++ tail)
      (fun t => s t a * s t a) = (bank i v out ++ tail).length)
    (cross : ∀ a ∈ bank i rad out, ∀ b ∈ bank i rad out, a ≠ b →
      total (bank i v out ++ tail) (fun t => s t a * s t b) = 0) :
    ((i.length : Int) * v.length) * (i.length * (rad.length : Int))
      ≤ (bank i v out ++ tail).length := by
  have h : ∀ a ∈ bank i v out, ∀ b ∈ bank i rad out, s a b = 1 := by
    intro a ha b hb
    obtain ⟨x,hx,ha'⟩ := List.mem_flatMap.mp ha
    obtain ⟨y,hy,hb'⟩ := List.mem_flatMap.mp hb
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp ha'
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hb'
    exact (Int.eq_of_mul_eq_mul_left (nz x y) (pres x hx y hy u hu w hw)).trans (nulls u hu w hw)
  have bound := rectangle _ _ tail s n h diag cross
  simpa only [size, Int.natCast_mul] using bound

#print axioms energy
#print axioms rectangle
#print axioms transparent

/- Character cancellation. The permutation is translation by a single
   coordinate paired to a difference between the two columns. -/
theorem total_perm {l m : List A} (p : l.Perm m) (f : A → Int) :
    total l f = total m f := by
  induction p with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap => simp only [step]; omega
  | trans _ _ i j => exact i.trans j

theorem cancel (l : List A) (f : A → Int) (τ : A → A)
    (perm : (l.map τ).Perm l) (flip : ∀ x, f (τ x) = -f x) :
    total l f = 0 := by
  have h : total l (fun x => (-1)*f x) = total l f := by
    rw [← total_perm perm f]
    simp [total, Function.comp_def, flip, Int.neg_mul]
  rw [scale] at h
  omega

abbrev Field (B : Type) := B → Bool
abbrev Slice (B : Type) := Field B × Field B
def foldX (l : List B) (f : Field B) : Bool :=
  match l with
  | [] => false
  | x :: xs => f x ^^ foldX xs f

def dot (l : List B) (u v : Field B) := foldX l (fun x => u x && v x)
def times (l : List B) (D : B → Field B) (u : Field B) := fun x => dot l (D x) u
def bil (l : List B) (a b : Slice B) : Bool := dot l a.1 b.2 ^^ dot l a.2 b.1
def sign (x : Bool) : Int := if x then -1 else 1
def tick (l : List B) (D : B → Field B) (x : Slice B) : Slice B :=
  (fun y => times l D x.1 y ^^ x.2 y, x.1)
def run (l : List B) (D : B → Field B) : Nat → Slice B → Slice B
  | 0,x => x
  | t+1,x => tick l D (run l D t x)

theorem xor_and (a b c : Bool) : ((a ^^ b) && c) = ((a && c) ^^ (b && c)) := by decide +revert
theorem and_xor (a b c : Bool) : (a && (b ^^ c)) = ((a && b) ^^ (a && c)) := by decide +revert
theorem mix (a b c d : Bool) : ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by decide +revert
theorem dup (a b c : Bool) : ((a ^^ b) ^^ (a ^^ c)) = (c ^^ b) := by decide +revert

theorem linearX (l : List B) (f g : Field B) :
    foldX l (fun i => f i ^^ g i) = (foldX l f ^^ foldX l g) := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [foldX, ih]; apply mix

theorem flipX (l : List B) (f : B → Field B) :
    foldX l (fun x => foldX l (f x)) = foldX l (fun y => foldX l (fun x => f x y)) := by
  suffices hh : ∀ m : List B, foldX m (fun x => foldX l (f x)) =
      foldX l (fun y => foldX m (fun x => f x y)) from hh l
  intro m
  induction m with
  | nil =>
    simp only [foldX]
    induction l with
    | nil => rfl
    | cons a l ih => simp [foldX, ← ih]
  | cons a m ih => simp only [foldX, linearX, ih]

theorem scaleX (l : List B) (f : Field B) (t : Bool) :
    (foldX l f && t) = foldX l (fun x => f x && t) := by
  induction l with
  | nil => rfl
  | cons x l ih => simp only [foldX, xor_and, ih]

theorem adjoint (l : List B) (D : B → Field B) (sym : ∀ x y, D x y = D y x) (a b : Field B) :
    dot l (times l D a) b = dot l a (times l D b) := by
  unfold times dot
  simp only [scaleX, Bool.and_comm (a _) (foldX _ _)]
  rw [flipX]
  congr 1
  funext x
  congr 1
  funext y
  rw [sym y x]
  ac_rfl

theorem conserves (l : List B) (D : B → Field B) (sym : ∀ x y, D x y = D y x)
    (x y : Slice B) (t : Nat) : bil l (run l D t x) (run l D t y) = bil l x y := by
  have one (a b : Slice B) : bil l (tick l D a) (tick l D b) = bil l a b := by
    have h := adjoint l D sym a.1 b.1
    unfold dot at h
    simp only [bil, tick, dot, xor_and, and_xor, linearX, h]
    apply dup
  induction t with
  | zero => rfl
  | succ t ih => simp only [run,one,ih]

/-- Geometry may vary with the installation. Use (i,v) only as labels
    for actual initial fields. p is the passive source pairing sign.
    Require a source/apparatus split at input and at output. -/
theorem installed (l : List B) (D : B → Field B) (sym : ∀ x y, D x y = D y x) (t : Nat)
    (start : I → V → Slice B) (i : List I) (v rad : List V) (out : I → V → A)
    (tail : List A) (s : A → A → Int) (ready : V → V → Int) (p : I → I → Int)
    (nz : ∀ a b, p a b ≠ 0)
    (input : ∀ a ∈ i, ∀ b ∈ i, ∀ u ∈ v, ∀ w ∈ rad,
      sign (bil l (start a u) (start b w)) = p a b * ready u w)
    (output : ∀ a ∈ i, ∀ b ∈ i, ∀ u ∈ v, ∀ w ∈ rad,
      sign (bil l (run l D t (start a u)) (run l D t (start b w))) = p a b * s (out a u) (out b w))
    (nulls : ∀ u ∈ v, ∀ w ∈ rad, ready u w = 1)
    (n : (bank i rad out).Nodup)
    (diag : ∀ a ∈ bank i rad out, total (bank i v out ++ tail)
      (fun z => s z a * s z a) = (bank i v out ++ tail).length)
    (flip : ∀ a ∈ bank i rad out, ∀ b ∈ bank i rad out, a ≠ b →
      ∃ τ : A → A, ((bank i v out ++ tail).map τ).Perm (bank i v out ++ tail) ∧
      ∀ x, s (τ x) a * s (τ x) b = -(s x a * s x b)) :
    ((i.length : Int) * v.length) * (i.length * (rad.length : Int))
      ≤ (bank i v out ++ tail).length := by
  apply transparent i v rad out tail s ready p nz _ nulls n diag
  · intro a ha b hb ne
    obtain ⟨τ, perm, neg⟩ := flip a ha b hb ne
    exact cancel _ _ τ perm neg
  · intro a ha b hb u hu w hw
    rw [← output a ha b hb u hu w hw, conserves l D sym, input a ha b hb u hu w hw]

#print axioms conserves
#print axioms installed

end PC.Capacity
