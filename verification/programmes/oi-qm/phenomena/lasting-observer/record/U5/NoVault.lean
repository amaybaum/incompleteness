/-! U5, part 1 for the rounded rule (q = 2, raw rule on ℤ³).
O : a finite set of cells (the observer).  Outside O the values of every slice are arbitrary: nothing is assumed about them.
Statement: a quantity g of the two current slices that no choice of outside values can change from one tick to the next is a constant.
So no finite region holds a record that survives every possible influx. -/
namespace NoVault
open Classical
abbrev Cell := Int × Int × Int
abbrev Slice := Cell → Bool

def six (X : Slice) (r : Cell) : Nat :=
  (X (r.1-1, r.2.1, r.2.2)).toNat + (X (r.1+1, r.2.1, r.2.2)).toNat + (X (r.1, r.2.1-1, r.2.2)).toNat + (X (r.1, r.2.1+1, r.2.2)).toNat
   + (X (r.1, r.2.1, r.2.2-1)).toNat + (X (r.1, r.2.1, r.2.2+1)).toNat
def fire (n : Nat) : Bool := decide (2 ≤ n ∧ n ≤ 4)
/-- one tick of the rule inside O; outside O the new slice w is free -/
def Step (O : List Cell) (u v w : Slice) : Prop := ∀ r ∈ O, w r = xor (u r) (fire (six v r))

noncomputable def tog (u : Slice) (s : Cell) : Slice := fun r => if r = s then !(u r) else u r
def lt (r s : Cell) : Prop := r.1 < s.1 ∨ (r.1 = s.1 ∧ (r.2.1 < s.2.1 ∨ (r.2.1 = s.2.1 ∧ r.2.2 < s.2.2)))

theorem exists_max : ∀ l : List Cell, l ≠ [] → ∃ s ∈ l, ∀ r ∈ l, ¬ lt s r
  | [], h => absurd rfl h
  | [a], _ => ⟨a, by simp, by intro r hr; simp at hr; subst hr; unfold lt; omega⟩
  | a :: b :: l, _ => by
    obtain ⟨s, hs, hm⟩ := exists_max (b :: l) (by simp)
    by_cases c : lt s a
    · refine ⟨a, by simp, fun r hr => ?_⟩
      rcases List.mem_cons.1 hr with h | h
      · subst h; unfold lt; omega
      · have := hm r h; unfold lt at *; omega
    · refine ⟨s, List.mem_cons_of_mem _ hs, fun r hr => ?_⟩
      rcases List.mem_cons.1 hr with h | h
      · subst h; exact c
      · exact hm r h

variable {α : Type} (g : Nat → Slice → Slice → α)
def FreeA (t : Nat) (s : Cell) : Prop := ∀ u v, g t (tog u s) v = g t u v
def FreeB (t : Nat) (s : Cell) : Prop := ∀ u v, g t u (tog v s) = g t u v

/-- finitely many changes on free cells -/
theorem manyA {t} : ∀ (l : List Cell), (∀ s ∈ l, FreeA g t s) → ∀ u u' v, (∀ r, r ∉ l → u r = u' r) → g t u v = g t u' v
  | [], _, u, u', v, h => by rw [show u = u' from funext fun r => h r (by simp)]
  | s :: l, hl, u, u', v, h => by
    have ih := manyA l (fun s' h' => hl s' (List.mem_cons_of_mem _ h'))
    by_cases c : u s = u' s
    · exact ih u u' v fun r hr => by
        by_cases e : r = s
        · subst e; exact c
        · exact h r (by simp [e, hr])
    · rw [← hl s (by simp) u v]
      refine ih _ u' v fun r hr => ?_
      unfold tog; by_cases e : r = s
      · subst e; simp; revert c; cases u r <;> cases u' r <;> simp
      · simp [e]; exact h r (by simp [e, hr])
theorem manyB {t} (l : List Cell) (hl : ∀ s ∈ l, FreeB g t s) (u v v') (h : ∀ r, r ∉ l → v r = v' r) : g t u v = g t u v' :=
  manyA (fun t a b => g t b a) l (fun s hs u v => hl s hs v u) v v' u h

/-- the extreme cell: whatever its three lower neighbours show, two upper ones can be set so that the third decides alone -/
theorem lever : ∀ a b c : Bool, ∃ p q : Bool, ∀ w : Bool,
    fire (a.toNat + (!w).toNat + b.toNat + p.toNat + c.toNat + q.toNat) = !(fire (a.toNat + w.toNat + b.toNat + p.toNat + c.toNat + q.toNat)) := by decide

noncomputable def put (v : Slice) (s : Cell) (p : Bool) : Slice := fun r => if r = s then p else v r

/-- setting for the lever at s in the slice v: v1 differs from v at s+e_y, s+e_z only; v2 moreover at s+e_x -/
theorem levers (v : Slice) (s : Cell) : ∃ v1 v2 : Slice,
    (∀ r, r ∉ [(s.1, s.2.1+1, s.2.2), (s.1, s.2.1, s.2.2+1)] → v r = v1 r) ∧ (∀ r, r ∉ [(s.1+1, s.2.1, s.2.2)] → v1 r = v2 r) ∧
    fire (six v2 s) = !(fire (six v1 s)) ∧
    (∀ r, r ∉ s :: [(s.1+2, s.2.1, s.2.2), (s.1+1, s.2.1+1, s.2.2), (s.1+1, s.2.1-1, s.2.2), (s.1+1, s.2.1, s.2.2+1), (s.1+1, s.2.1, s.2.2-1)] →
      fire (six v2 r) = fire (six v1 r)) := by
  obtain ⟨x, y, z⟩ := s
  obtain ⟨p, q, hpq⟩ := lever (v (x-1, y, z)) (v (x, y-1, z)) (v (x, y, z-1))
  refine ⟨put (put v (x, y+1, z) p) (x, y, z+1) q, tog (put (put v (x, y+1, z) p) (x, y, z+1) q) (x+1, y, z), ?_, ?_, ?_, ?_⟩
  · intro r hr; simp at hr; unfold put; simp [hr]
  · intro r hr; simp at hr; unfold tog; simp [hr]
  · have k := hpq (v (x+1, y, z))
    unfold six tog put
    have e1 : ¬ (x - 1 = x) := by omega
    have e2 : ¬ (x + 1 = x) := by omega
    have e3 : ¬ (y - 1 = y + 1) := by omega
    have e4 : ¬ (z - 1 = z + 1) := by omega
    have e5 : ¬ (y - 1 = y) := by omega
    have e6 : ¬ (x = x + 1) := by omega
    have e7 : ¬ (z - 1 = z) := by omega
    have e8 : ¬ (x - 1 = x + 1) := by omega
    have e9 : ¬ (y = y + 1) := by omega
    have e10 : ¬ (y + 1 = y) := by omega
    have e11 : ¬ (z = z + 1) := by omega
    simp only [Prod.mk.injEq, e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11, false_and, and_false, true_and, and_true, ite_false, ite_true]
    simpa using k
  · rintro ⟨a, b, c⟩ hr
    simp only [List.mem_cons, Prod.mk.injEq, List.mem_nil_iff, or_false, not_or] at hr
    have far : ∀ r' : Cell, r' ≠ (x+1, y, z) → tog (put (put v (x, y+1, z) p) (x, y, z+1) q) (x+1, y, z) r' = put (put v (x, y+1, z) p) (x, y, z+1) q r' := by
      intro r' h; unfold tog; simp [h]
    unfold six; dsimp only
    rw [far, far, far, far, far, far] <;> intro h <;> simp only [Prod.mk.injEq] at h <;> omega

/-- induction over the cells that are not yet free -/
theorem spread (O : List Cell) (keep : ∀ t u v w, Step O u v w → g (t+1) v w = g t u v) :
    ∀ (n : Nat) (Q : List Cell) (k : Nat), Q.length ≤ n → (∀ t ≥ k, ∀ r, r ∉ Q → FreeA g t r ∧ FreeB g t r) →
      ∃ k', ∀ t ≥ k', ∀ r, FreeA g t r ∧ FreeB g t r := by
  intro n; induction n with
  | zero => intro Q k hQ h; have : Q = [] := List.length_eq_zero_iff.1 (by omega); subst this; exact ⟨k, fun t ht r => h t ht r (by simp)⟩
  | succ n ih =>
    intro Q k hQ h
    by_cases hne : Q = []
    · subst hne; exact ⟨k, fun t ht r => h t ht r (by simp)⟩
    obtain ⟨s, hs, hm⟩ := exists_max Q hne
    have up : ∀ t ≥ k, ∀ r, lt s r → FreeA g t r ∧ FreeB g t r := fun t ht r hr => h t ht r fun c => hm r c hr
    -- all cells touched besides s are above s
    have l1 : ∀ r ∈ [(s.1, s.2.1+1, s.2.2), (s.1, s.2.1, s.2.2+1)], lt s r := by
      intro r hr; simp at hr; rcases hr with h | h <;> subst h <;> simp [lt] <;> try omega
    have l2 : ∀ r ∈ [(s.1+1, s.2.1, s.2.2)], lt s r := by intro r hr; simp at hr; subst hr; simp [lt]; omega
    have l3 : ∀ r ∈ [(s.1+2, s.2.1, s.2.2), (s.1+1, s.2.1+1, s.2.2), (s.1+1, s.2.1-1, s.2.2), (s.1+1, s.2.1, s.2.2+1), (s.1+1, s.2.1, s.2.2-1)], lt s r := by
      intro r hr; simp at hr; rcases hr with h | h | h | h | h <;> subst h <;> simp [lt] <;> try omega
    have A : ∀ t ≥ k, FreeA g t s := by
      intro t ht u v
      obtain ⟨v1, v2, d1, d2, f1, f2⟩ := levers v s
      have B0 : ∀ u, g t u v = g t u v1 := fun u => manyB g _ (fun r hr => (up t ht r (l1 r hr)).2) u v v1 d1
      have B1 : ∀ u, g t u v1 = g t u v2 := fun u => manyB g _ (fun r hr => (up t ht r (l2 r hr)).2) u v1 v2 d2
      let y : Slice := fun r => xor (u r) (fire (six v1 r))
      let u' : Slice := fun r => xor (y r) (fire (six v2 r))
      have s1 : g (t+1) v1 y = g t u v1 := keep t u v1 y fun r _ => rfl
      have s2 : g (t+1) v2 y = g t u' v2 := keep t u' v2 y fun r _ => by
        show y r = xor (xor (y r) (fire (six v2 r))) (fire (six v2 r)); cases y r <;> cases fire (six v2 r) <;> rfl
      have s3 : g (t+1) v1 y = g (t+1) v2 y := manyA g _ (fun r hr => (up (t+1) (by omega) r (l2 r hr)).1) v1 v2 y d2
      have s4 : g t (tog u s) v1 = g t u' v1 := by
        refine manyA g _ (fun r hr => (up t ht r (l3 r hr)).1) _ _ v1 fun r hr => ?_
        show tog u s r = xor (xor (u r) (fire (six v1 r))) (fire (six v2 r))
        by_cases e : r = s
        · subst e; rw [f1]; unfold tog; simp
        · rw [f2 r (by simp only [List.mem_cons, not_or]; exact ⟨e, by simpa using hr⟩)]; unfold tog; simp [e]
      rw [B0, B0, s4, ← s1, s3, s2, ← B1]
    have B : ∀ t ≥ k+1, FreeB g t s := by
      intro t' ht' u v
      obtain ⟨t, rfl⟩ : ∃ t, t' = t+1 := ⟨t'-1, by omega⟩
      have ht : t ≥ k := by omega
      obtain ⟨u1, u2, d1, d2, f1, f2⟩ := levers u s
      have A0 : ∀ v, g (t+1) u v = g (t+1) u1 v := fun v => manyA g _ (fun r hr => (up (t+1) (by omega) r (l1 r hr)).1) u u1 v d1
      have A1 : ∀ v, g (t+1) u1 v = g (t+1) u2 v := fun v => manyA g _ (fun r hr => (up (t+1) (by omega) r (l2 r hr)).1) u1 u2 v d2
      let p : Slice := fun r => xor (v r) (fire (six u1 r))
      let v' : Slice := fun r => xor (p r) (fire (six u2 r))
      have s1 : g (t+1) u1 v = g t p u1 := keep t p u1 v fun r _ => by
        show v r = xor (xor (v r) (fire (six u1 r))) (fire (six u1 r)); cases v r <;> cases fire (six u1 r) <;> rfl
      have s2 : g (t+1) u2 v' = g t p u2 := keep t p u2 v' fun r _ => rfl
      have s3 : g t p u1 = g t p u2 := manyB g _ (fun r hr => (up t ht r (l2 r hr)).2) p u1 u2 d2
      have s4 : g (t+1) u1 (tog v s) = g (t+1) u1 v' := by
        refine manyB g _ (fun r hr => (up (t+1) (by omega) r (l3 r hr)).2) u1 _ _ fun r hr => ?_
        show tog v s r = xor (xor (v r) (fire (six u1 r))) (fire (six u2 r))
        by_cases e : r = s
        · subst e; rw [f1]; unfold tog; simp
        · rw [f2 r (by simp only [List.mem_cons, not_or]; exact ⟨e, by simpa using hr⟩)]; unfold tog; simp [e]
      rw [A0, A0, s4, A1, s2, ← s3, ← s1]
    have hlen : (Q.filter (fun r => decide (r ≠ s))).length ≤ n := by
      have : (Q.filter (fun r => decide (r ≠ s))).length < Q.length := List.length_filter_lt_length_iff_exists.2 ⟨s, hs, by simp⟩
      omega
    refine ih _ (k+1) hlen fun t ht r hr => ?_
    by_cases e : r = s
    · subst e; exact ⟨A t (by omega), B t ht⟩
    · exact h t (by omega) r fun c => hr (List.mem_filter.2 ⟨c, by simp [e]⟩)

/-- **No vault.**  O any finite set of cells, g t any quantity of the two slices t, t+1.  If no outside values can change it, it is a constant. -/
theorem no_vault (O : List Cell) (keep : ∀ t u v w, Step O u v w → g (t+1) v w = g t u v) (t : Nat) (u v u' v' : Slice) : g t u v = g t u' v' := by
  -- outside O: any number of changes at once
  have oA : ∀ t u u' v, (∀ r ∈ O, u r = u' r) → g t u v = g t u' v := by
    intro t u u' v h
    rw [← keep t u v (fun r => xor (u r) (fire (six v r))) (fun r _ => rfl), ← keep t u' v (fun r => xor (u r) (fire (six v r))) (fun r hr => by show xor (u r) _ = _; rw [h r hr])]
  have oB : ∀ t u v v', (∀ r ∈ O, v r = v' r) → g (t+1) u v = g (t+1) u v' := by
    intro t u v v' h
    let p : Slice := fun r => xor (v r) (fire (six u r))
    rw [keep t p u v (fun r _ => by show v r = xor (xor (v r) (fire (six u r))) (fire (six u r)); cases v r <;> cases fire (six u r) <;> rfl),
      keep t p u v' (fun r hr => by show v' r = xor (xor (v r) (fire (six u r))) (fire (six u r)); rw [← h r hr]; cases v r <;> cases fire (six u r) <;> rfl)]
  obtain ⟨k, hk⟩ := spread g O keep O.length O 1 (Nat.le_refl _) (by
    intro t ht r hr
    obtain ⟨t, rfl⟩ : ∃ t', t = t'+1 := ⟨t-1, by omega⟩
    have : ∀ (u : Slice), ∀ r' ∈ O, tog u r r' = u r' := by
      intro u r' h'; unfold tog; have : r' ≠ r := fun e => hr (e ▸ h'); simp [this]
    exact ⟨fun u v => oA _ _ _ _ (this u), fun u v => oB _ _ _ _ (this v)⟩)
  have late : ∀ t, ∀ u v u' v', g (t+k+1) u v = g (t+k+1) u' v' := by
    intro t u v u' v'
    have mix : ∀ x x' : Slice, ∃ m : Slice, (∀ r ∈ O, x' r = m r) ∧ ∀ r, r ∉ O → x r = m r := fun x x' =>
      ⟨fun r => if r ∈ O then x' r else x r, fun r h => by simp [h], fun r h => by simp [h]⟩
    obtain ⟨m, m1, m2⟩ := mix u u'
    obtain ⟨n, n1, n2⟩ := mix v v'
    rw [manyA g O (fun s _ => (hk _ (by omega) s).1) u m v m2, manyB g O (fun s _ => (hk _ (by omega) s).2) m v n n2,
      ← oA _ u' m n m1, ← oB _ u' v' n n1]
  have back : ∀ j t, (∀ u v u' v', g (t+j) u v = g (t+j) u' v') → ∀ u v u' v', g t u v = g t u' v' := by
    intro j; induction j with
    | zero => exact fun t h => h
    | succ j ihj =>
      intro t h u v u' v'
      rw [← keep t u v _ (fun r _ => rfl), ← keep t u' v' _ (fun r _ => rfl)]
      exact ihj (t+1) (by rw [show t+1+j = t+(j+1) by omega]; exact h) _ _ _ _
  exact back (k+1) t (by rw [show t+(k+1) = t+k+1 by omega]; exact late t) u v u' v'
end NoVault
#print axioms NoVault.no_vault
