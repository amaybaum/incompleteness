/-
LA5_BoundedSwap. An explicit law with a surface-readable energy and finitely many contents: A1's finding F1 (level a, d).
Model: any finite net without self-links. A cell holds matter m : M with a whole number e m, its energy (the theorems
hold for any sign; for energies take e >= 0; the finite example needs one outer cell of opposite charge). A link holds a whole number h. Constraint (Gauss): net outflow of h at a cell = energy of the matter there.
 swap   gate on one link: exchange the matter of its two cells and correct h; if the corrected h leaves [-K, K], do nothing.
 react  gate in one cell: a permutation of the matter values that keeps e (species change, any involution keeping e).
 swap_invol, react_invol      both gates undo themselves: every product of gates is one-to-one
 swap_kept, react_kept        both keep the constraint (at every cell)
 swap_bound                   the bound |h| <= K is kept: with finitely many M the alphabet is finite
 run_kept                     so any sequence of gates keeps constraint and bound together
 works                        a run on three cells in which matter moves and the species changes; the constraint holds
 blocked                      full links stop matter: the same body moves or not, depending on the link contents (K = 1)
 no_correction                nearest failure: a swap that forgets to correct h breaks the constraint
Together with LA1.flux and LA1.link_bound: the energy of any region is the flux through its surface, at one time.
Does NOT say: that OI's law is of this kind, that a start obeys the constraint, that the centre is readable (LA1.centre_not_read
says it need not be), or anything about free motion of matter. The energy is a kept label, not the generator of time evolution.
-/
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
namespace LA5
def S {α : Type} : List α → (α → Int) → Int
  | [], _ => 0
  | a :: l, f => f a + S l f
variable {α β V : Type}
theorem S_congr {l : List α} {f g : α → Int} (h : ∀ a ∈ l, f a = g a) : S l f = S l g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [S]; rw [h a (by simp), ih (fun b hb => h b (by simp [hb]))]
theorem S_zero (l : List α) : S l (fun _ => 0) = 0 := by
  induction l with | nil => rfl | cons a l ih => simp only [S, ih]; rfl
theorem S_add (l : List α) (f g : α → Int) : S l (fun a => f a + g a) = S l f + S l g := by
  induction l with | nil => rfl | cons a l ih => simp only [S, ih]; omega
theorem S_mul (l : List α) (c : Int) (f : α → Int) : S l (fun a => c * f a) = c * S l f := by
  induction l with | nil => simp [S] | cons a l ih => simp only [S, ih, Int.mul_add]
theorem S_swap (l : List α) (m : List β) (f : α → β → Int) :
    S l (fun a => S m (f a)) = S m (fun b => S l (fun a => f a b)) := by
  induction l with
  | nil => simp only [S, S_zero]
  | cons a l ih => simp only [S, ih, S_add]
variable [DecidableEq V]
/-- 1 inside the region, 0 outside -/
def ind (Q : List V) (v : V) : Int := if v ∈ Q then 1 else 0
theorem pick {Q : List V} (hQ : Q.Nodup) (F : V → Int) (w : V) :
    S Q (fun v => F v * (if v = w then 1 else 0)) = F w * ind Q w := by
  induction Q with
  | nil => simp [S, ind]
  | cons a l ih =>
    have ⟨ha, hl⟩ := List.nodup_cons.1 hQ
    simp only [S]; rw [ih hl]
    by_cases h : a = w
    · subst h; simp [ind, ha]
    · have h' : ¬ w = a := fun e => h e.symm
      simp [ind, h, h']
/-- a finite linear constraint: energy at v = sum over registers u of A v u * K u -/
def en (U : List β) (A : V → β → Int) (K : β → Int) (v : V) : Int := S U (fun u => A v u * K u)
structure Net (V : Type) (β : Type) where
  L : List β
  src : β → V
  tgt : β → V
def Net.A (N : Net V β) (v : V) (l : β) : Int := (if v = N.src l then 1 else 0) - (if v = N.tgt l then 1 else 0)
/-- energy of a site: contents leaving minus contents arriving -/
def Net.energy (N : Net V β) (K : β → Int) (v : V) : Int := en N.L N.A K v

variable [DecidableEq β] {M : Type}
abbrev State (V β M : Type) := (V → M) × (β → Int)
def Gauss (N : Net V β) (e : M → Int) (s : State V β M) : Prop := ∀ v, N.energy s.2 v = e (s.1 v)
def Bounded (K : Nat) (s : State V β M) : Prop := ∀ l, (s.2 l).natAbs ≤ K
def swap (N : Net V β) (e : M → Int) (K : Nat) (l : β) (s : State V β M) : State V β M :=
  let h' := s.2 l + e (s.1 (N.tgt l)) - e (s.1 (N.src l))
  if h'.natAbs ≤ K then
    (fun v => if v = N.src l then s.1 (N.tgt l) else if v = N.tgt l then s.1 (N.src l) else s.1 v,
     fun k => if k = l then h' else s.2 k)
  else s
def react (R : M → M) (v0 : V) (s : State V β M) : State V β M := (fun v => if v = v0 then R (s.1 v) else s.1 v, s.2)
theorem swap_bound (N : Net V β) (e : M → Int) (K : Nat) (l : β) (s : State V β M) (hs : Bounded K s) :
    Bounded K (swap N e K l s) := by
  intro k; simp only [swap]; split
  · rename_i h; simp only; split
    · exact h
    · exact hs k
  · exact hs k
theorem swap_kept (N : Net V β) (e : M → Int) (K : Nat) (l : β) (hl : l ∈ N.L) (hn : N.L.Nodup)
    (hne : N.src l ≠ N.tgt l) (s : State V β M) (hs : Gauss N e s) : Gauss N e (swap N e K l s) := by
  intro v; simp only [swap]; split
  · simp only
    have a := hs v
    have p := pick hn (fun k => N.A v k * (e (s.1 (N.tgt l)) - e (s.1 (N.src l)))) l
    simp only [ind, hl, ite_true, Int.mul_one] at p
    have q : N.energy (fun k => if k = l then s.2 l + e (s.1 (N.tgt l)) - e (s.1 (N.src l)) else s.2 k) v
        = N.energy s.2 v + N.A v l * (e (s.1 (N.tgt l)) - e (s.1 (N.src l))) := by
      rw [← p]; simp only [Net.energy, en, ← S_add]
      refine S_congr fun k _ => ?_
      by_cases h : k = l
      · subst h; simp; grind
      · simp [h]
    rw [q, a]
    by_cases h1 : v = N.src l
    · subst h1; simp [Net.A, hne]; omega
    · by_cases h2 : v = N.tgt l
      · subst h2; simp [Net.A, h1]; omega
      · simp [Net.A, h1, h2]
  · exact hs v
theorem swap_invol (N : Net V β) (e : M → Int) (K : Nat) (l : β) (hne : N.src l ≠ N.tgt l)
    (s : State V β M) (hs : Bounded K s) : swap N e K l (swap N e K l s) = s := by
  by_cases h : (s.2 l + e (s.1 (N.tgt l)) - e (s.1 (N.src l))).natAbs ≤ K
  · have b := hs l
    have n' : ¬ N.tgt l = N.src l := fun e => hne e.symm
    have back : s.2 l + e (s.1 (N.tgt l)) - e (s.1 (N.src l)) + e (s.1 (N.src l)) - e (s.1 (N.tgt l)) = s.2 l := by omega
    simp only [swap, h, ite_true, n', ite_false, back, b]
    refine Prod.ext ?_ ?_
    · funext v; simp only
      by_cases h1 : v = N.src l
      · simp [h1]
      · by_cases h2 : v = N.tgt l
        · simp [h1, h2, n']
        · simp [h1, h2]
    · funext k; simp only
      by_cases h1 : k = l
      · simp [h1]
      · simp [h1]
  · have r : swap N e K l s = s := by simp only [swap, h, ite_false]
    rw [r, r]
theorem react_kept (N : Net V β) (e : M → Int) (R : M → M) (he : ∀ m, e (R m) = e m) (v0 : V)
    (s : State V β M) (hs : Gauss N e s) : Gauss N e (react R v0 s) := by
  intro v; simp only [react]; split
  · rw [he]; exact hs v
  · exact hs v
theorem react_invol (R : M → M) (hR : ∀ m, R (R m) = m) (v0 : V) (s : State V β M) :
    react R v0 (react R v0 s) = s := by
  refine Prod.ext ?_ rfl
  funext v; simp only [react]; by_cases h : v = v0 <;> simp [h, hR]
/-- a gate: a swap on a link or a reaction in a cell -/
def gate (N : Net V β) (e : M → Int) (K : Nat) (R : M → M) : β ⊕ V → State V β M → State V β M
  | .inl l => swap N e K l
  | .inr v => react R v
theorem run_kept (N : Net V β) (hn : N.L.Nodup) (hA : ∀ l, l ∈ N.L) (hne : ∀ l, N.src l ≠ N.tgt l) (e : M → Int)
    (K : Nat) (R : M → M) (he : ∀ m, e (R m) = e m) (w : List (β ⊕ V)) (s : State V β M)
    (h1 : Gauss N e s) (h2 : Bounded K s) :
    Gauss N e (w.foldl (fun s a => gate N e K R a s) s) ∧ Bounded K (w.foldl (fun s a => gate N e K R a s) s) := by
  induction w generalizing s with
  | nil => exact ⟨h1, h2⟩
  | cons a w ih =>
    cases a with
    | inl l => exact ih _ (swap_kept N e K l (hA l) hn (hne l) s h1) (swap_bound N e K l s h2)
    | inr v => exact ih _ (react_kept N e R he v s h1) h2
/-! Example: cells 0, 1, 2 and an outer cell 3; links 0->1, 1->2, 2->3.
Matter: 0 = empty (energy 0), 1 = two A (energy 2), 2 = one B (energy 2), 3 = one A (energy 1), 4 = opposite charge -2.
The outer cell carries the opposite total, as for electric flux on a closed net; it is not part of any region. -/
def net : Net (Fin 4) (Fin 3) := ⟨[0,1,2], fun l => l.castSucc, fun l => l.succ⟩
def en5 : Fin 5 → Int := fun m => if m = 0 then 0 else if m = 1 then 2 else if m = 2 then 2 else if m = 3 then 1 else -2
def R5 : Fin 5 → Fin 5 := fun m => if m = 1 then 2 else if m = 2 then 1 else m
def start : State (Fin 4) (Fin 3) (Fin 5) := (fun v => if v = 0 then 1 else if v = 3 then 4 else 0, fun _ => 2)
theorem works : Gauss net en5 start ∧ Bounded 2 start ∧ (∀ m, en5 (R5 m) = en5 m) ∧ (∀ m, R5 (R5 m) = m) ∧
    -- move from cell 0 to cell 1, react there, move to cell 2: matter 1 at cell 0 has become matter 2 at cell 2
    (∀ v, (react R5 1 (swap net en5 2 0 start)).1 v = if v = 1 then 2 else if v = 3 then 4 else 0) ∧
    (∀ v, (swap net en5 2 1 (react R5 1 (swap net en5 2 0 start))).1 v = if v = 2 then 2 else if v = 3 then 4 else 0) := by
  simp only [Gauss, Bounded]; decide
/-- cells 0..3, links 0->2, 0->3, 0->1, 1->2. One A (matter 3) at cell 0, opposite charge (matter 5) at cell 3. -/
def net2 : Net (Fin 4) (Fin 4) := ⟨[0,1,2,3], fun l => if l = 3 then 1 else 0, fun l => if l = 0 then 2 else if l = 1 then 3 else if l = 2 then 1 else 2⟩
def en6 : Fin 6 → Int := fun m => if m = 0 then 0 else if m = 1 then 2 else if m = 2 then 2 else if m = 3 then 1 else if m = 4 then -2 else -1
/-- contents (1, 1, -1, -1) obey the constraint, and so do (0, 1, 0, 0): same matter, other link contents -/
def full : State (Fin 4) (Fin 4) (Fin 6) := (fun v => if v = 0 then 3 else if v = 3 then 5 else 0, fun l => if l = 0 ∨ l = 1 then 1 else -1)
def calm : State (Fin 4) (Fin 4) (Fin 6) := (full.1, fun l => if l = 1 then 1 else 0)
/-- with K = 1 the move 0 <-> 1 is blocked in `full`, not in `calm`; with K = 2 it isn't blocked in `full` either -/
theorem blocked : Bounded 1 full ∧ Gauss net2 en6 full ∧ Bounded 1 calm ∧ Gauss net2 en6 calm ∧
    (swap net2 en6 1 2 full).1 0 = 3 ∧ (swap net2 en6 1 2 calm).1 1 = 3 ∧ (swap net2 en6 2 2 full).1 1 = 3 := by
  simp only [Bounded, Gauss]; decide
/-- the mutant without the correction of h loses the constraint at once -/
theorem no_correction : ∃ v, net.energy start.2 v ≠ en5 ((swap net en5 2 0 start).1 v) := by decide
end LA5
#print axioms LA5.swap_kept
#print axioms LA5.swap_bound
#print axioms LA5.swap_invol
#print axioms LA5.react_kept
#print axioms LA5.react_invol
#print axioms LA5.run_kept
#print axioms LA5.works
#print axioms LA5.blocked
#print axioms LA5.no_correction
