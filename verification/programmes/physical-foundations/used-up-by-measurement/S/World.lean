/- World Z. One kind of carrier with two bits (q,p). One contact K: afterwards both carriers hold the mark q of
the first and the hidden bit p of the second. One act H on a carrier: q and p change places.
Theorem: whatever a finite plan does (it may decide by every result so far, use any carriers again, in any
order), its complete list of results depends on at most one of the two bits of any given carrier b. -/
namespace Z
abbrev St := Nat → Bool × Bool
def upd (s : St) (i : Nat) (c : Bool × Bool) : St := fun n => if n = i then c else s n
inductive Plan where
  | stop
  | H (i : Nat) (next : Plan)
  | K (i j : Nat) (next : Bool → Plan)   -- the copied mark is the result; the plan may go on according to it
def H (i : Nat) (s : St) : St := upd s i ((s i).2, (s i).1)
def K (i j : Nat) (s : St) : St := upd (upd s i ((s i).1, (s j).2)) j ((s i).1, (s j).2)
/-- the complete list of results -/
def log : Plan → St → List Bool
  | .stop, _ => []
  | .H i n, s => log n (H i s)
  | .K i j n, s => if i = j then log (n false) s else (s i).1 :: log (n (s i).1) (K i j s)
theorem one_bit : ∀ (P : Plan) (s : St) (b : Nat),
    (∀ u v v', log P (upd s b (u, v)) = log P (upd s b (u, v'))) ∨
    (∀ u u' v, log P (upd s b (u, v)) = log P (upd s b (u', v)))
  | .stop, _, _ => .inl fun _ _ _ => rfl
  | .H i n, s, b => by
    by_cases h : i = b
    · subst h
      have e : ∀ u v, H i (upd s i (u, v)) = upd s i (v, u) := by
        intro u v; funext k; simp only [H, upd]; split <;> simp
      rcases one_bit n s i with l | r
      · right; intro u u' v; simp only [log, e]; exact l v u u'
      · left; intro u v v'; simp only [log, e]; exact r v v' u
    · have e : ∀ c, H i (upd s b c) = upd (H i s) b c := by
        intro c; funext k; simp only [H, upd]
        by_cases h1 : k = i <;> by_cases h2 : k = b <;> simp_all
      rcases one_bit n (H i s) b with l | r
      · left; intro u v v'; simp only [log, e]; exact l u v v'
      · right; intro u u' v; simp only [log, e]; exact r u u' v
  | .K i j n, s, b => by
    by_cases hij : i = j
    · rcases one_bit (n false) s b with l | r
      · left; intro u v v'; simp only [log, hij, ite_true]; exact l u v v'
      · right; intro u u' v; simp only [log, hij, ite_true]; exact r u u' v
    by_cases hi : i = b
    · subst hi
      have hj : ¬ j = i := fun h => hij h.symm
      have e : ∀ u v, K i j (upd s i (u, v)) = K i j (upd s i (u, false)) := by
        intro u v; funext k; simp only [K, upd]
        by_cases h1 : k = j <;> by_cases h2 : k = i <;> simp_all
      left; intro u v v'
      have a : ∀ v, (upd s i (u, v) i).1 = u := by intro v; simp [upd]
      simp only [log, hij, ite_false, a]
      rw [e u v, e u v']
    by_cases hj : j = b
    · subst hj
      have e : ∀ u v, K i j (upd s j (u, v)) = K i j (upd s j (false, v)) := by
        intro u v; funext k; simp only [K, upd]
        by_cases h1 : k = j <;> by_cases h2 : k = i <;> simp_all
      right; intro u u' v
      have a : ∀ c, (upd s j c i).1 = (s i).1 := by intro c; simp [upd, hij]
      simp only [log, hij, ite_false, a]
      rw [e u v, e u' v]
    · have e : ∀ c, K i j (upd s b c) = upd (K i j s) b c := by
        intro c; funext k; simp only [K, upd, hi, hj, ite_false]
        by_cases h1 : k = i <;> by_cases h2 : k = b <;> by_cases h3 : k = j <;> simp_all
      have a : ∀ c, (upd s b c i).1 = (s i).1 := by intro c; simp [upd, hi]
      rcases one_bit (n (s i).1) (K i j s) b with l | r
      · left; intro u v v'; simp only [log, hij, ite_false, a, e]; rw [l u v v']
      · right; intro u u' v; simp only [log, hij, ite_false, a, e]; rw [r u u' v]
/-- Silence. The far half holds (r, r) if A asked her first question and (r, r+1) if the second, r fair.
The two equally likely lists of results are the same two lists in both cases. -/
theorem silent (P : Plan) (s : St) (b : Nat) :
    (log P (upd s b (false, false)) = log P (upd s b (false, true)) ∧
     log P (upd s b (true, true)) = log P (upd s b (true, false))) ∨
    (log P (upd s b (false, false)) = log P (upd s b (true, false)) ∧
     log P (upd s b (true, true)) = log P (upd s b (false, true))) := by
  rcases one_bit P s b with l | r
  · exact .inl ⟨l _ _ _, l _ _ _⟩
  · exact .inr ⟨r _ _ _, r _ _ _⟩
end Z
#print axioms Z.one_bit
#print axioms Z.silent
