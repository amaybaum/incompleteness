/- Equilibrium as a class of joint laws that every contact keeps. Core Lean only.
S: complete states (list L); r: the readable part; K: a contact, K s s' = chance of s → s' (0 or 1 if deterministic);
e: equilibrium weight. Weights aren't normalised. A history is a list of (contact used, readable part found);
since every list is allowed, plans that choose each contact by the records so far are covered. -/
variable {S R : Type} [DecidableEq R]

def tot (L : List S) (f : S → Rat) : Rat := L.foldr (fun s a => f s + a) 0
@[simp] theorem tot_nil (f : S → Rat) : tot [] f = 0 := rfl
@[simp] theorem tot_cons (s : S) (L : List S) (f : S → Rat) : tot (s :: L) f = f s + tot L f := rfl
theorem tot_congr (L : List S) {f g : S → Rat} (h : ∀ s, f s = g s) : tot L f = tot L g := by
  rw [show f = g from funext h]
theorem tot_mul (L : List S) (c : Rat) (f : S → Rat) : tot L (fun s => c * f s) = c * tot L f := by
  induction L with
  | nil => simp
  | cons a L ih => simp only [tot_cons, ih]; grind
theorem tot_nonneg (L : List S) (f : S → Rat) (h : ∀ s, 0 ≤ f s) : 0 ≤ tot L f := by
  induction L with
  | nil => simp
  | cons a L ih => simp only [tot_cons]; have := h a; grind
theorem tot_pos (L : List S) (f : S → Rat) (h : ∀ s, 0 ≤ f s) {a : S} (ha : a ∈ L) (hp : 0 < f a) : 0 < tot L f := by
  induction L with
  | nil => simp at ha
  | cons b L ih =>
    simp only [tot_cons]
    rcases List.mem_cons.1 ha with q | q
    · subst q; have := tot_nonneg L f h; grind
    · have := ih q; have := h b; grind

/-- use contact K, then find the readable part r' -/
def step (L : List S) (r : S → R) (W : S → Rat) (K : S → S → Rat) (r' : R) : S → Rat :=
  fun s' => if r s' = r' then tot L (fun s => W s * K s s') else 0
def run (L : List S) (r : S → R) : (S → Rat) → List ((S → S → Rat) × R) → S → Rat
  | W, [] => W
  | W, (K, r') :: h => run L r (step L r W K r') h
/-- given the readable part r0, the hidden part has exactly the equilibrium spread -/
def Equi (r : S → R) (e W : S → Rat) (r0 : R) : Prop := ∃ c : Rat, ∀ s, W s = if r s = r0 then c * e s else 0
/-- CLOSURE: starting from any readable part in equilibrium, the contact leaves equilibrium for each readable part found -/
def Closed (L : List S) (r : S → R) (e : S → Rat) (K : S → S → Rat) : Prop :=
  ∀ r0 r', ∃ c, ∀ s', r s' = r' → tot L (fun s => (if r s = r0 then e s else 0) * K s s') = c * e s'

theorem step_keeps (L : List S) (r : S → R) (e W : S → Rat) (K) (r0 r' : R) (hK : Closed L r e K)
    (hW : Equi r e W r0) : Equi r e (step L r W K r') r' := by
  obtain ⟨c, hc⟩ := hW
  obtain ⟨d, hd⟩ := hK r0 r'
  refine ⟨c * d, fun s' => ?_⟩
  unfold step
  by_cases q : r s' = r'
  · simp only [q, ite_true]
    have : ∀ s, W s * K s s' = c * ((if r s = r0 then e s else 0) * K s s') := fun s => by
      rw [hc]; split <;> grind
    rw [tot_congr L this, tot_mul, hd s' q]; grind
  · simp [q]

/-- PRESERVATION: after every history of closed contacts, chosen in any way, the hidden part has exactly
the equilibrium spread belonging to the LAST readable part. Nobody ever knows it better. -/
theorem never_sharper (L : List S) (r : S → R) (e : S → Rat) :
    ∀ (h : List ((S → S → Rat) × R)) (W : S → Rat) (r0 : R), (∀ k ∈ h, Closed L r e k.1) → Equi r e W r0 →
      ∃ r1, Equi r e (run L r W h) r1
  | [], _, r0, _, hW => ⟨r0, hW⟩
  | (K, r') :: h, W, r0, hk, hW =>
    never_sharper L r e h _ r' (fun k m => hk k (List.mem_cons_of_mem _ m))
      (step_keeps L r e W K r0 r' (hk _ List.mem_cons_self) hW)

/-- NEEDED: if one contact leads from equilibrium out of it for every prepared r0, closure is what fails. -/
theorem closure_needed (L : List S) (r : S → R) (e : S → Rat) (K)
    (h : ∀ r0 r', Equi r e (step L r (fun s => if r s = r0 then e s else 0) K r') r') : Closed L r e K := by
  intro r0 r'
  obtain ⟨c, hc⟩ := h r0 r'
  refine ⟨c, fun s' q => ?_⟩
  have := hc s'
  simpa [step, q] using this

/-- And out of equilibrium somebody knows something better: of two different spreads with equal total, each exceeds the other somewhere. -/
theorem sharper_somewhere (p q : S → Rat) : ∀ L : List S, tot L p = tot L q → (∀ s ∈ L, p s ≤ q s) → ∀ s ∈ L, p s = q s
  | [], _, _ => by simp
  | a :: L, h, le => by
    have le' : ∀ s ∈ L, p s ≤ q s := fun s m => le s (List.mem_cons_of_mem _ m)
    have sum_le : ∀ L : List S, (∀ s ∈ L, p s ≤ q s) → tot L p ≤ tot L q := by
      intro L; induction L with
      | nil => intro _; simp
      | cons b L ih =>
        intro H; have := ih (fun s m => H s (List.mem_cons_of_mem _ m)); have := H b List.mem_cons_self
        simp only [tot_cons]; grind
    have a1 := le a List.mem_cons_self
    have a2 := sum_le L le'
    simp only [tot_cons] at h
    intro s m
    rcases List.mem_cons.1 m with e | e
    · subst e; grind
    · exact sharper_somewhere p q L (by grind) le' s e

/-- PRICE: a deterministic one-to-one contact g that keeps equilibrium (all weights > 0): two states that look alike
afterwards looked alike before. Nothing new ever becomes readable. -/
theorem no_news [DecidableEq S] (L : List S) (all : ∀ s, s ∈ L) (r : S → R) (e : S → Rat) (pos : ∀ s, 0 < e s) (g : S → S)
    (inj : ∀ s t, g s = g t → s = t) (h : Closed L r e (fun s s' => if g s = s' then 1 else 0))
    (s t : S) (same : r (g s) = r (g t)) : r s = r t := by
  obtain ⟨c, hc⟩ := h (r s) (r (g t))
  have nn : ∀ v u, (0:Rat) ≤ (if r u = r s then e u else 0) * (if g u = v then 1 else 0) := fun v u => by
    have := pos u; split <;> split <;> grind
  have p1 : 0 < c * e (g s) := by
    rw [← hc (g s) same]
    refine tot_pos L _ (nn _) (all s) ?_
    have := pos s; simp; exact this
  have p2 : 0 < c * e (g t) := by
    have cp : 0 < c := by
      rcases (Rat.le_total : c ≤ 0 ∨ 0 ≤ c) with q | q
      · exfalso
        have := Rat.mul_nonneg (show 0 ≤ -c by grind) (Rat.le_of_lt (pos (g s))); grind
      · rcases Rat.le_iff_lt_or_eq.1 q with q | q
        · exact q
        · rw [← q] at p1; simp at p1
    exact Rat.mul_pos cp (pos _)
  rw [← hc (g t) rfl] at p2
  apply Classical.byContradiction
  intro ne
  have z : ∀ u, (if r u = r s then e u else 0) * (if g u = g t then (1:Rat) else 0) = 0 := fun u => by
    by_cases q : g u = g t
    · have := inj _ _ q; subst this; simp [Ne.symm ne]
    · simp [q]
  rw [tot_congr L z] at p2
  have z0 : tot L (fun _ => (0:Rat)) = 0 := by
    clear p2 z hc nn all h
    induction L with
    | nil => rfl
    | cons a L ih => simp only [tot_cons, ih]; grind
  rw [z0] at p2; exact absurd p2 (by decide)

/-- TWINS: a relation between hidden laws that means equal total chance and is kept by every contact and every find
makes them indistinguishable for all plans. (For an unread mark: X±, Y± and Z± mixtures are twins.) -/
theorem twins (L : List S) (r : S → R) (T : (S → Rat) → (S → Rat) → Prop) (C : (S → S → Rat) → Prop)
    (t0 : ∀ W V, T W V → tot L W = tot L V) (t1 : ∀ K, C K → ∀ r' W V, T W V → T (step L r W K r') (step L r V K r')) :
    ∀ (h : List ((S → S → Rat) × R)) (W V), (∀ k ∈ h, C k.1) → T W V → tot L (run L r W h) = tot L (run L r V h)
  | [], W, V, _, q => t0 W V q
  | (K, r') :: h, W, V, hk, q =>
    twins L r T C t0 t1 h _ _ (fun k m => hk k (List.mem_cons_of_mem _ m)) (t1 K (hk _ List.mem_cons_self) r' W V q)
#print axioms never_sharper
#print axioms closure_needed
#print axioms sharper_somewhere
#print axioms no_news
#print axioms twins
