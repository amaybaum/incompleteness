import Std

/-! A dichotomy for exact binary linear descriptions of the target and
observation. The index types can be infinite. No counting measure is used. -/
namespace Visibility

variable {I A B : Type}

def plus (s t : I → Bool) : I → Bool := fun i => s i ^^ t i
def zero (I : Type) : I → Bool := fun _ => false

def Linear (F : (I → Bool) → A → Bool) : Prop :=
  ∀ s t, F (plus s t) = plus (F s) (F t)

theorem cancel (s t : I → Bool) : plus s (plus s t) = t := by
  funext i
  unfold plus
  cases s i <;> cases t i <;> rfl

theorem triple (x y z : A → Bool) :
    plus (plus x y) (plus y z) = plus x z := by
  funext i
  unfold plus
  cases x i <;> cases y i <;> cases z i <;> rfl

theorem same (s : I → Bool) : plus s s = zero I := by
  funext i
  unfold plus zero
  cases s i <;> rfl

variable {T : (I → Bool) → A → Bool} {O : (I → Bool) → B → Bool}

def Hidden (T : (I → Bool) → A → Bool) (O : (I → Bool) → B → Bool)
    (x y : A → Bool) : Prop :=
  ∃ u, T u = plus x y ∧ O u = zero B

theorem move (ht : Linear T) (ho : Linear O) {x y : A → Bool}
    (h : Hidden T O x y) :
    ∃ u, (∀ s, plus u (plus u s) = s) ∧
      (∀ s, O (plus u s) = O s) ∧
      (∀ s, T s = x → T (plus u s) = y) ∧
      (∀ s, T s = y → T (plus u s) = x) := by
  obtain ⟨u,tu,ou⟩ := h
  refine ⟨u,cancel u,?_,?_,?_⟩
  · intro s
    rw [ho,ou]
    funext i
    simp [plus,zero]
  · intro s hs
    rw [ht,tu,hs]
    funext i
    unfold plus
    cases x i <;> cases y i <;> rfl
  · intro s hs
    rw [ht,tu,hs]
    funext i
    unfold plus
    cases x i <;> cases y i <;> rfl

theorem separate (ht : Linear T) (ho : Linear O) {x y : A → Bool}
    (h : ¬ Hidden T O x y) {s t : I → Bool} (a : T s = x) (b : T t = y) :
    O s ≠ O t := by
  intro e
  apply h
  refine ⟨plus s t,?_,?_⟩
  · rw [ht,a,b]
  · rw [ho,e,same]

theorem chain (ht : Linear T) (ho : Linear O) (w : Nat → A → Bool)
    {n : Nat} (bad : ¬ Hidden T O (w 0) (w n)) :
    ∃ i, i < n ∧ ∀ s t, T s = w i → T t = w (i+1) → O s ≠ O t := by
  have lin {X : Type} (f : (I → Bool) → X → Bool) (hf : Linear f) :
      f (zero I) = zero X := by
    have h := hf (zero I) (zero I)
    rwa [same,same] at h
  suffices ex : ∃ i, i < n ∧ ¬ Hidden T O (w i) (w (i+1)) by
    obtain ⟨i,lt,h⟩ := ex
    exact ⟨i,lt,fun _ _ => separate ht ho h⟩
  induction n with
  | zero =>
    apply False.elim
    apply bad
    exact ⟨zero I, by rw [same,lin T ht], lin O ho⟩
  | succ n ih =>
    by_cases p : Hidden T O (w n) (w (n+1))
    · have prev : ¬ Hidden T O (w 0) (w n) := by
        rintro ⟨u,tu,ou⟩
        obtain ⟨v,tv,ov⟩ := p
        exact bad ⟨plus u v, by rw [ht,tu,tv,triple], by rw [ho,ou,ov,same]⟩
      obtain ⟨i,l,h⟩ := ih prev
      exact ⟨i,by omega,h⟩
    · exact ⟨n,by omega,p⟩

#print axioms move
#print axioms separate
#print axioms chain

end Visibility
