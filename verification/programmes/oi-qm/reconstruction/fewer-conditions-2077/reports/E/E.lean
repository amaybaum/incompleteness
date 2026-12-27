/- c i j k = k-th component of the reading phi(E_ij); E_ij v = v_j e_i - v_i e_j.
   `cons`: component of A phi(A)=0 for A = E_ij alone; `two`: i-th component for A = E_ij + E_kl. -/
theorem no_linear_energy {I : Type} (c : I → I → I → Int)
    (cons1 : ∀ i j, i ≠ j → c i j j = 0)
    (cons2 : ∀ i j, i ≠ j → c i j i = 0)
    (two : ∀ i j k l, i ≠ j → k ≠ l → i ≠ k → i ≠ l → j ≠ k → j ≠ l → c i j j + c k l j = 0)
    (fourth : ∀ k l j : I, ∃ i, i ≠ k ∧ i ≠ l ∧ i ≠ j) :
    ∀ k l j, k ≠ l → c k l j = 0 := by
  intro k l j hkl
  by_cases h1 : j = k
  · subst h1; exact cons2 _ _ hkl
  by_cases h2 : j = l
  · subst h2; exact cons1 _ _ hkl
  obtain ⟨i, a, b, d⟩ := fourth k l j
  have := two i j k l d hkl a b h1 h2
  have := cons1 i j d
  omega

/- two coordinates only: cons1, cons2 already kill everything -/
theorem disc_no_energy (c : Bool → Bool → Bool → Int)
    (cons1 : ∀ i j, i ≠ j → c i j j = 0) (cons2 : ∀ i j, i ≠ j → c i j i = 0) :
    ∀ i j k, i ≠ j → c i j k = 0 := by
  intro i j k h
  by_cases hk : k = j
  · subst hk; exact cons1 _ _ h
  · have : k = i := by revert h hk; cases i <;> cases j <;> cases k <;> decide
    subst this; exact cons2 _ _ h

/- three coordinates: the cross product passes -/
theorem ball_energy (a b c : Int) :
    b*c - c*b = 0 ∧ c*a - a*c = 0 ∧ a*b - b*a = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [Int.mul_comm, Int.sub_self]

/- Heart of "energy readable jointly => no further numbers".
   g laws, readings = functions I -> Int, `act` first-order change, K the turns. -/
theorem turns_cannot_see_defect {g I : Type} (act : g → (I → Int) → (I → Int)) (br : g → g → g)
    (phi : g → I → Int) (K : g → Prop)
    (neg : ∀ X (u : I → Int), act X (fun i => - u i) = fun i => - act X u i)
    (rep : ∀ X Y u i, act (br X Y) u i = act X (act Y u) i - act Y (act X u) i)
    (cons : ∀ X Y i, act X (phi Y) i + act Y (phi X) i = 0)
    (turn : ∀ Z Y, K Z → act Z (phi Y) = phi (br Z Y)) :
    ∀ Z X Y i, K Z → act Z (act X (phi Y)) i = act Z (phi (br X Y)) i := by
  intro Z X Y i hZ
  have flip : ∀ W, phi (br Z W) = fun i => - act W (phi Z) i := by
    intro W; rw [← turn Z W hZ]; funext i; have := cons Z W i; omega
  have r1 := rep Z X (phi Y) i
  have r2 := cons (br Z X) Y i
  rw [flip X, neg] at r2
  rw [turn Z Y hZ, flip Y, neg] at r1
  have r3 := rep X Y (phi Z) i
  have r4 := cons (br X Y) Z i
  simp only at r1 r2
  omega

/- a law without energy moves no energy reading -/
theorem zero_energy_silent {g I : Type} (act : g → (I → Int) → (I → Int)) (phi : g → I → Int)
    (zero : ∀ X, act X (fun _ => 0) = fun _ => 0)
    (cons : ∀ X Y i, act X (phi Y) i + act Y (phi X) i = 0)
    (N : g) (hN : phi N = fun _ => 0) : ∀ X i, act N (phi X) i = 0 := by
  intro X i; have := cons N X i; rw [hN, zero] at this; simpa using this

#print axioms no_linear_energy
#print axioms disc_no_energy
#print axioms ball_energy
#print axioms turns_cannot_see_defect
#print axioms zero_energy_silent
