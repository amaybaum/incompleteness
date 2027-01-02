/- Switching by a fact in two-valued matter. Core Lean 4.37.1, no Mathlib.
   Contents of one body: (q,p). `k i` names which of q, p, q+p of body i is unknown. -/
abbrev B := Bool × Bool
def plus (a b : B) : B := (a.1 ^^ b.1, a.2 ^^ b.2)
/-- xor of whole contents or records -/
def add {κ : Type} (f g : κ → Bool) : κ → Bool := fun j => f j ^^ g j

/-- y belongs to the spread around x in which, for each body i, only x i and x i + k i occur (equally often):
    "of every body exactly one of q, p, q+p is known". -/
def In {ι : Type} (k : ι → B) (x y : ι → B) : Prop := ∀ i, y i = x i ∨ y i = plus (x i) (k i)
def Unknown {ι : Type} (k : ι → B) : Prop := ∀ i, k i ≠ (false, false)
def flipAt {ι : Type} [DecidableEq ι] (c : ι) (u : B) (x : ι → B) : ι → B := fun i => if i = c then plus (x i) u else x i

theorem plus_self (a b : B) : plus a (plus a b) = b := by
  obtain ⟨a1, a2⟩ := a; obtain ⟨b1, b2⟩ := b; revert a1 a2 b1 b2; decide
theorem plus_ne (a u : B) (h : u ≠ (false,false)) : plus a u ≠ a := by
  obtain ⟨a1, a2⟩ := a; obtain ⟨b1, b2⟩ := u; revert a1 a2 b1 b2; decide
theorem apart (a y : B) (h1 : y = a ∨ y = plus a (true,false)) (h2 : y = a ∨ y = plus a (false,true)) : y = a := by
  obtain ⟨a1, a2⟩ := a; obtain ⟨y1, y2⟩ := y; revert a1 a2 y1 y2; decide
theorem plus_zero (b : B) : plus b (false,false) = b := by obtain ⟨b1, b2⟩ := b; revert b1 b2; decide

section main
variable {ι κ : Type} [DecidableEq ι] (F : (ι → B) → (κ → Bool))
/-- nothing enters from outside and nothing is merged: the act is one-to-one on each such spread -/
def Definite : Prop := ∀ k x, Unknown k → ∀ y z, In k x y → In k x z → F y = F z → y = z
/-- afterwards all that is known is again a set of parities: the possible contents are closed under a+b+c -/
def KeepsHalfKnown : Prop := ∀ k x, Unknown k → ∀ a b c, In k x a → In k x b → In k x c →
  ∃ d, In k x d ∧ F d = add (add (F a) (F b)) (F c)

omit [DecidableEq ι] in
theorem injective (h1 : Definite F) (y z : ι → B) (h : F y = F z) : y = z := by
  let k : ι → B := fun i => if y i = z i then (true,false) else plus (y i) (z i)
  have hk : Unknown k := by
    intro i; simp only [k]; split
    · decide
    · rename_i hn; intro e; apply hn
      have := plus_self (y i) (z i); rw [e, plus_zero] at this; exact this
  refine h1 k y hk y z (fun i => Or.inl rfl) (fun i => ?_) h
  simp only [k]; split
  · rename_i e; exact Or.inl e.symm
  · exact Or.inr (plus_self _ _).symm

/-- **No switch without loss.** An act that is one-to-one on what is accessible and leaves half-known matter half-known:
    flipping anything on body c never alters what flipping anything on another body a does. -/
theorem no_switch_without_loss (h1 : Definite F) (h2 : KeepsHalfKnown F) (c a : ι) (hca : c ≠ a) (u v : B) (x : ι → B) :
    F (flipAt c u (flipAt a v x)) = add (add (F x) (F (flipAt c u x))) (F (flipAt a v x)) := by
  have z0 := plus_zero
  by_cases hu : u = (false,false)
  · have e : ∀ y : ι → B, flipAt c u y = y := by intro y; funext i; simp [flipAt, hu, z0]
    rw [e, e]; funext j; simp [add]
  by_cases hv : v = (false,false)
  · have e : flipAt a v x = x := by funext i; simp [flipAt, hv, z0]
    rw [e]; funext j; simp only [add]; cases F x j <;> cases F (flipAt c u x) j <;> rfl
  let k (r : B) : ι → B := fun i => if i = c then u else if i = a then v else r
  have hk : ∀ r, r ≠ (false,false) → Unknown (k r) := by
    intro r hr i; simp only [k]; split
    · exact hu
    · split
      · exact hv
      · exact hr
  have i0 : ∀ r, In (k r) x x := fun r i => Or.inl rfl
  have i1 : ∀ r, In (k r) x (flipAt c u x) := by
    intro r i; simp only [flipAt, k]; split
    · exact Or.inr rfl
    · exact Or.inl rfl
  have i2 : ∀ r, In (k r) x (flipAt a v x) := by
    intro r i; simp only [flipAt, k]; by_cases e : i = a
    · simp [e, Ne.symm hca]
    · simp [e]
  obtain ⟨y, hy, ey⟩ := h2 (k (true,false)) x (hk _ (by decide)) _ _ _ (i0 _) (i1 _) (i2 _)
  obtain ⟨z, hz, ez⟩ := h2 (k (false,true)) x (hk _ (by decide)) _ _ _ (i0 _) (i1 _) (i2 _)
  have hyz : y = z := injective F h1 y z (ey.trans ez.symm)
  subst hyz
  have rest : ∀ i, i ≠ c → i ≠ a → y i = x i := by
    intro i n1 n2; have p := hy i; have q := hz i; simp only [k, n1, n2, ite_false] at p q; exact apart _ _ p q
  have atc : y c = x c ∨ y c = plus (x c) u := by have p := hy c; simpa [k] using p
  have ata : y a = x a ∨ y a = plus (x a) v := by have p := hy a; simpa [k, Ne.symm hca] using p
  have cancel : ∀ f g h : κ → Bool, f = add (add f g) h → g = h := by
    intro f g h e; funext j; have := congrFun e j; simp only [add] at this; revert this
    cases f j <;> cases g j <;> cases h j <;> simp
  have cancel2 : ∀ f g h : κ → Bool, g = add (add f g) h → f = h := by
    intro f g h e; funext j; have := congrFun e j; simp only [add] at this; revert this
    cases f j <;> cases g j <;> cases h j <;> simp
  have cancel3 : ∀ f g h : κ → Bool, h = add (add f g) h → f = g := by
    intro f g h e; funext j; have := congrFun e j; simp only [add] at this; revert this
    cases f j <;> cases g j <;> cases h j <;> simp
  rcases atc with e1 | e1 <;> rcases ata with e2 | e2
  · have : y = x := by
      funext i; by_cases n1 : i = c
      · rw [n1]; exact e1
      · by_cases n2 : i = a
        · rw [n2]; exact e2
        · exact rest i n1 n2
    rw [this] at ey
    have e := injective F h1 _ _ (cancel _ _ _ ey)
    have := congrFun e c; simp [flipAt, hca] at this; exact absurd this (plus_ne _ _ hu)
  · have : y = flipAt a v x := by
      funext i; by_cases n2 : i = a
      · rw [n2]; simpa [flipAt] using e2
      · simp only [flipAt, n2, ite_false]; by_cases n1 : i = c
        · rw [n1]; exact e1
        · exact rest i n1 n2
    rw [this] at ey
    have e := injective F h1 _ _ (cancel3 _ _ _ ey)
    have := congrFun e c; simp [flipAt] at this; exact absurd this.symm (plus_ne _ _ hu)
  · have : y = flipAt c u x := by
      funext i; by_cases n1 : i = c
      · rw [n1]; simpa [flipAt] using e1
      · simp only [flipAt, n1, ite_false]; by_cases n2 : i = a
        · rw [n2]; exact e2
        · exact rest i n1 n2
    rw [this] at ey
    have e := injective F h1 _ _ (cancel2 _ _ _ ey)
    have := congrFun e a; simp [flipAt] at this; exact absurd this.symm (plus_ne _ _ hv)
  · have : y = flipAt c u (flipAt a v x) := by
      funext i; by_cases n1 : i = c
      · rw [n1]; simpa [flipAt, hca] using e1
      · simp only [flipAt, n1, ite_false]; by_cases n2 : i = a
        · rw [n2]; simpa using e2
        · simp only [n2, ite_false]; exact rest i n1 n2
    rw [← this]; exact ey
end main

/- Three bodies 0 = c, 1 = a, 2 = b. Written out with plain bits. -/
/-- the switch: q_b += q_c q_a, p_a += q_c p_b, p_c += q_a p_b -/
def sw (x : Fin 3 → B) : Fin 6 → Bool := fun j => match j with
  | 0 => (x 0).1 | 1 => (x 0).2 ^^ ((x 1).1 && (x 2).2)
  | 2 => (x 1).1 | 3 => (x 1).2 ^^ ((x 0).1 && (x 2).2)
  | 4 => (x 2).1 ^^ ((x 0).1 && (x 1).1) | 5 => (x 2).2
/-- the plain reading "b reads a": q_b += q_a, p_a += p_b -/
def rd (x : Fin 3 → B) : Fin 6 → Bool := fun j => match j with
  | 0 => (x 0).1 | 1 => (x 0).2 | 2 => (x 1).1 | 3 => (x 1).2 ^^ (x 2).2 | 4 => (x 2).1 ^^ (x 1).1 | 5 => (x 2).2

/-- the switch without loss can't keep half-known matter half-known -/
theorem switch_breaks : ¬ (Definite sw ∧ KeepsHalfKnown sw) := by
  rintro ⟨h1, h2⟩
  have e := congrFun (no_switch_without_loss sw h1 h2 0 1 (by decide) (true,false) (true,false) (fun _ => (false,false))) 4
  revert e; decide

theorem rd_add (a b c : Fin 3 → B) : rd (fun i => plus (plus (a i) (b i)) (c i)) = add (add (rd a) (rd b)) (rd c) := by
  have t : ∀ a b c d e f : Bool, (((a ^^ b) ^^ c) ^^ ((d ^^ e) ^^ f)) = (((a ^^ d) ^^ (b ^^ e)) ^^ (c ^^ f)) := by decide
  funext j; revert j
  intro j; match j with
  | 0 => rfl | 1 => rfl | 2 => rfl | 3 => exact t _ _ _ _ _ _ | 4 => exact t _ _ _ _ _ _ | 5 => rfl
/-- the assumptions can be met: plain reading meets both -/
theorem reading_keeps : Definite rd ∧ KeepsHalfKnown rd := by
  constructor
  · intro k x _ y z _ _ e
    have e0 := congrFun e 0; have e1 := congrFun e 1; have e2 := congrFun e 2
    have e3 := congrFun e 3; have e4 := congrFun e 4; have e5 := congrFun e 5
    simp only [rd] at e0 e1 e2 e3 e4 e5
    rw [e5] at e3; rw [e2] at e4
    have c : ∀ a b c : Bool, (a ^^ c) = (b ^^ c) → a = b := by decide
    funext i; match i with
    | 0 => exact Prod.ext e0 e1 | 1 => exact Prod.ext e2 (c _ _ _ e3) | 2 => exact Prod.ext (c _ _ _ e4) e5
  · intro k x _ a b c ha hb hc
    refine ⟨fun i => plus (plus (a i) (b i)) (c i), fun i => ?_, rd_add a b c⟩
    have t : ∀ x k a b c : B, (a = x ∨ a = plus x k) → (b = x ∨ b = plus x k) → (c = x ∨ c = plus x k) →
        plus (plus a b) c = x ∨ plus (plus a b) c = plus x k := by
      intro x k a b c h1 h2 h3; obtain ⟨x1, x2⟩ := x; obtain ⟨k1, k2⟩ := k
      rcases h1 with rfl | rfl <;> rcases h2 with rfl | rfl <;> rcases h3 with rfl | rfl <;> (revert x1 x2 k1 k2; decide)
    exact t _ _ _ _ _ (ha i) (hb i) (hc i)

/-- **Copy, switch, copy back.** A record q_c moves an arm (place x, partner y); carriers with partners `pe` pass and read
    the place; the gate acts; the record moves the arm back. State: (p_c, x, y). -/
def move (qc : Bool) (s : Bool × Bool × Bool) : Bool × Bool × Bool := (s.1 ^^ s.2.2, s.2.1 ^^ qc, s.2.2)
def seen (s : Bool × Bool × Bool) (pe : Bool) : Bool × Bool × Bool := (s.1, s.2.1, s.2.2 ^^ pe)
def gate (r : Bool) (s : Bool × Bool × Bool) : Bool × Bool × Bool := (s.1, s.2.1, s.2.2 ^^ r)
/-- whatever the arm's partner y was: its place is back, and p_c has taken up exactly the recoil r and the partners of the
    carriers. Without carriers this is the bare switch, and the arm keeps no copy of q_c. -/
theorem copy_switch_copy_back (qc pc x y r : Bool) (l : List Bool) :
    move qc (gate r (l.foldl seen (move qc (pc, x, y)))) = (pc ^^ r ^^ l.foldl (· ^^ ·) false, x, y ^^ r ^^ l.foldl (· ^^ ·) false) := by
  have f : ∀ (l : List Bool) (s : Bool × Bool × Bool), l.foldl seen s = (s.1, s.2.1, s.2.2 ^^ l.foldl (· ^^ ·) false) := by
    intro l; induction l with
    | nil => intro s; simp
    | cons b l ih =>
      intro s
      have g : ∀ (l : List Bool) (t : Bool), l.foldl (· ^^ ·) t = (t ^^ l.foldl (· ^^ ·) false) := by
        intro l; induction l with
        | nil => intro t; simp
        | cons d l i2 => intro t; simp only [List.foldl]; rw [i2, i2 (false ^^ d)]; cases t <;> cases d <;> simp
      simp only [List.foldl]; rw [ih, g l (false ^^ b)]; simp [seen]
  rw [f]; generalize l.foldl (· ^^ ·) false = t
  simp only [move, gate]; revert qc pc x y r t; decide

/-- bracket of two contents (z,k): 0 if they fit -/
def br (a b : Fin 6 → Bool) : Bool :=
  (a 0 && b 3) ^^ (a 1 && b 4) ^^ (a 2 && b 5) ^^ (a 3 && b 0) ^^ (a 4 && b 1) ^^ (a 5 && b 2)
/-- what the switch without loss makes of even u,v,w and known partners, missed by a fixed e -/
def law (e0 e1 e2 : Bool) (z : Fin 8) : Fin 6 → Bool :=
  let u := z.val.testBit 0; let v := z.val.testBit 1; let w := z.val.testBit 2
  fun j => match j with | 0 => u | 1 => v | 2 => w | 3 => (v && w) ^^ e0 | 4 => (u && w) ^^ e1 | 5 => (u && v) ^^ e2
def fits (e0 e1 e2 : Bool) (i j l : Fin 8) : Bool := !br (add (law e0 e1 e2 i) (law e0 e1 e2 j)) (add (law e0 e1 e2 i) (law e0 e1 e2 l))
/-- **At most half.** Of the eight contents that obey the lossless law (with any fixed miss e), no five lie in one half-known
    spread, because the differences inside such a spread fit one another pairwise. -/
theorem at_most_half : ∀ e0 e1 e2 : Bool, ∀ a b c d e : Fin 8, a < b → b < c → c < d → d < e →
    ¬ (fits e0 e1 e2 a b c ∧ fits e0 e1 e2 a b d ∧ fits e0 e1 e2 a b e ∧ fits e0 e1 e2 a c d ∧ fits e0 e1 e2 a c e ∧ fits e0 e1 e2 a d e) := by
  have h : ∀ e0 e1 e2 : Bool, ∀ i j l : Fin 8, fits e0 e1 e2 i j l = fits false false false i j l := by
    intro e0 e1 e2 i j l; unfold fits
    have t : ∀ i j, add (law e0 e1 e2 i) (law e0 e1 e2 j) = add (law false false false i) (law false false false j) := by
      intro i j; funext m
      have q : ∀ a b c : Bool, ((a ^^ c) ^^ (b ^^ c)) = ((a ^^ false) ^^ (b ^^ false)) := by decide
      match m with | 0 => rfl | 1 => rfl | 2 => rfl | 3 => exact q _ _ _ | 4 => exact q _ _ _ | 5 => exact q _ _ _
    rw [t, t]
  intro e0 e1 e2 a b c d e; simp only [h]; revert a b c d e; decide +kernel

#print axioms no_switch_without_loss
#print axioms switch_breaks
#print axioms reading_keeps
#print axioms copy_switch_copy_back
#print axioms at_most_half
