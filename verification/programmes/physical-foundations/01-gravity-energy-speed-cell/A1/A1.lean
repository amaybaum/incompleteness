/- A1: readable energy. Lean core only. -/

/-- One tick of control law 1 keeps the constraint `K(x+1)+K(x-1)-K(y+2)-K(y-2) = energy`.
`Ap Am Bp Bm`: contents before contact (A moves by ±1 in x, B by ±2 in y); `j`: number of contacts
A A → B B in the cell, negative for the reverse, any integer function (it may depend on `K`).
`h0`: constraint now; `h1`: constraint one tick ago; conclusion: constraint one tick later. -/
theorem constraint_kept (K K' K2 Ap Am Bp Bm j : Int → Int → Int)
    (h0 : ∀ x y, K (x+1) y + K (x-1) y - K x (y+2) - K x (y-2)
        = Ap x y + Am x y + Bp x y + Bm x y)
    (h1 : ∀ x y, K' (x+1) y + K' (x-1) y - K' x (y+2) - K' x (y-2)
        = Ap (x+1) y + Am (x-1) y + Bp x (y+2) + Bm x (y-2))
    (step : ∀ x y, K2 x y = K (x+1) y + K (x-1) y - K' x y - (Bp x y + Bm x y + j x y))
    (x y : Int) :
    K2 (x+1) y + K2 (x-1) y - K2 x (y+2) - K2 x (y-2)
      = (Ap (x-1) y - j (x-1) y) + (Am (x+1) y - j (x+1) y)
        + (Bp x (y-2) + j x (y-2)) + (Bm x (y+2) + j x (y+2)) := by
  have a := h0 (x+1) y
  have b := h0 (x-1) y
  have c := h1 x y
  rw [step, step, step, step]
  omega

def iter {α : Type} (f : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => iter f n (f x)

/-- A class kept by a law of finite order (every one-to-one law on finitely many states has one)
is never entered from outside. -/
theorem never_entered {α : Type} (f : α → α) (C : α → Prop) (n : Nat)
    (order : ∀ x, iter f (n+1) x = x) (kept : ∀ x, C x → C (f x)) (x : α) (h : C (f x)) : C x := by
  have go : ∀ m y, C y → C (iter f m y) := by
    intro m; induction m with
    | zero => intro y hy; exact hy
    | succ m ih => intro y hy; exact ih (f y) (kept y hy)
  have := go n (f x) h
  have e : iter f n (f x) = x := order x
  rw [e] at this; exact this

/-- If the centre of energy is a function of the shell, a shell that looks the same at two ticks
means that the centre has not moved. So a moving body needs a register that moves at every
enclosing surface. -/
theorem static_shell_static_centre {S Sh : Type} (shell : S → Sh) (D : S → Int) (F : Sh → Int)
    (read : ∀ s, D s = F (shell s)) (f : S → S) (s : S) (h : shell (f s) = shell s) :
    D (f s) = D s := by rw [read, read, h]

/-- Free contents: if the shell after T ticks is the same for two starts and the energies differ,
no reading function exists, whatever law (one-to-one or not) is used. -/
theorem no_reading {S Sh : Type} (shell : S → Sh) (E : S → Int) (f : S → S) (T : Nat) (s s' : S)
    (same : shell (iter f T s) = shell (iter f T s')) (diff : E (iter f T s) ≠ E (iter f T s')) :
    ¬ ∃ F : Sh → Int, ∀ u, E (iter f T u) = F (shell (iter f T u)) := by
  rintro ⟨F, hF⟩; exact diff (by rw [hF, hF, same])

/-- The mutant that forgets the contact term breaks the constraint: hypotheses are not vacuous. -/
example : ¬ ∀ (K K' K2 Ap Am Bp Bm j : Int → Int → Int)
    (_ : ∀ x y, K2 x y = K (x+1) y + K (x-1) y - K' x y - (Bp x y + Bm x y)), 
    (∀ x y, K (x+1) y + K (x-1) y - K x (y+2) - K x (y-2) = Ap x y + Am x y + Bp x y + Bm x y) →
    (∀ x y, K' (x+1) y + K' (x-1) y - K' x (y+2) - K' x (y-2)
        = Ap (x+1) y + Am (x-1) y + Bp x (y+2) + Bm x (y-2)) →
    ∀ x y, K2 (x+1) y + K2 (x-1) y - K2 x (y+2) - K2 x (y-2)
      = (Ap (x-1) y - j (x-1) y) + (Am (x+1) y - j (x+1) y)
        + (Bp x (y-2) + j x (y-2)) + (Bm x (y+2) + j x (y+2)) := by
  intro h
  have := h (fun _ _ => 0) (fun _ _ => 0) (fun _ _ => 0) (fun _ _ => 0) (fun _ _ => 0) (fun _ _ => 0)
    (fun _ _ => 0) (fun x y => if x = 0 ∧ y = 0 then 1 else 0) (by simp) (by simp) (by simp) 1 0
  simp at this

#print axioms constraint_kept
#print axioms never_entered
#print axioms static_shell_static_centre
#print axioms no_reading
