/- World Z with the controlled turn T. K(i,j): both carriers get (q_i, p_j). H(i): q and p change places.
T(c,i): if the mark of c is 1, q and p of carrier i change places; c's hidden bit is set to 0.
Every finite plan, with decisions by all results: the list of results depends on at most one bit of carrier b. -/
namespace Z2
abbrev St := Nat → Bool × Bool
def upd (s : St) (i : Nat) (c : Bool × Bool) : St := fun n => if n = i then c else s n
inductive Plan where
  | stop
  | H (i : Nat) (next : Plan)
  | K (i j : Nat) (next : Bool → Plan)
  | T (c i : Nat) (next : Plan)
def turn (x : Bool) (c : Bool × Bool) : Bool × Bool := if x then (c.2, c.1) else c
def H (i : Nat) (s : St) : St := upd s i (turn true (s i))
def K (i j : Nat) (s : St) : St := upd (upd s i ((s i).1, (s j).2)) j ((s i).1, (s j).2)
def T (c i : Nat) (s : St) : St := upd (upd s i (turn (s c).1 (s i))) c ((s c).1, false)
def log : Plan → St → List Bool
  | .stop, _ => []
  | .H i n, s => log n (H i s)
  | .K i j n, s => if i = j then log (n false) s else (s i).1 :: log (n (s i).1) (K i j s)
  | .T c i n, s => if c = i then log n s else log n (T c i s)
def One (f : Bool → Bool → List Bool) : Prop := (∀ u v v', f u v = f u v') ∨ (∀ u u' v, f u v = f u' v)
theorem One.swap {f : Bool → Bool → List Bool} (h : One f) : One (fun u v => f v u) :=
  h.elim (fun l => .inr fun u u' v => l v u u') (fun r => .inl fun u v v' => r v v' u)
theorem H_self (s : St) (b : Nat) (u v : Bool) : H b (upd s b (u, v)) = upd s b (v, u) := by
  funext k; simp only [H, upd, turn]; split <;> simp
theorem H_other (s : St) (i b : Nat) (h : ¬ i = b) (c) : H i (upd s b c) = upd (H i s) b c := by
  funext k; simp only [H, upd]; by_cases h1 : k = i <;> by_cases h2 : k = b <;> simp_all
theorem one_bit : ∀ (P : Plan) (s : St) (b : Nat), One (fun u v => log P (upd s b (u, v)))
  | .stop, _, _ => .inl fun _ _ _ => rfl
  | .H i n, s, b => by
    by_cases h : i = b
    · subst h; simp only [log, H_self]; exact (one_bit n s i).swap
    · simp only [log, H_other s i b h]; exact one_bit n (H i s) b
  | .T c i n, s, b => by
    by_cases hci : c = i
    · simp only [log, hci, ite_true]; exact one_bit n s b
    by_cases hc : c = b
    · subst hc
      have e : ∀ u v, T c i (upd s c (u, v)) = T c i (upd s c (u, false)) := by
        intro u v; funext k; simp only [T, upd]
        by_cases h1 : k = c <;> by_cases h2 : k = i <;> simp_all [Ne.symm]
      left; intro u v v'; simp only [log, hci, ite_false]; rw [e u v, e u v']
    by_cases hi : i = b
    · subst hi
      have m : ∀ x, (upd s i x c).1 = (s c).1 := by intro x; simp [upd, hci]
      have e : ∀ u v, T c i (upd s i (u, v)) = upd (T c i s) i (turn (s c).1 (u, v)) := by
        intro u v; funext k; simp only [T, m]; simp only [upd]
        by_cases h1 : k = c <;> by_cases h2 : k = i <;> simp_all
      simp only [log, hci, ite_false, e]
      cases (s c).1
      · simpa [turn] using one_bit n (T c i s) i
      · simpa [turn] using (one_bit n (T c i s) i).swap
    · have e : ∀ x, T c i (upd s b x) = upd (T c i s) b x := by
        intro x; funext k; simp only [T, upd, hc, hi, ite_false]
        by_cases h1 : k = c <;> by_cases h2 : k = b <;> by_cases h3 : k = i <;> simp_all
      simp only [log, hci, ite_false, e]; exact one_bit n (T c i s) b
  | .K i j n, s, b => by
    by_cases hij : i = j
    · simp only [log, hij, ite_true]; exact one_bit (n false) s b
    by_cases hi : i = b
    · subst hi
      have e : ∀ u v, K i j (upd s i (u, v)) = K i j (upd s i (u, false)) := by
        intro u v; funext k; simp only [K, upd]
        by_cases h1 : k = j <;> by_cases h2 : k = i <;> simp_all [Ne.symm]
      have a : ∀ u v, (upd s i (u, v) i).1 = u := by intro u v; simp [upd]
      left; intro u v v'; simp only [log, hij, ite_false, a]; rw [e u v, e u v']
    have a : ∀ c, (upd s b c i).1 = (s i).1 := by intro c; simp [upd, hi]
    by_cases hj : j = b
    · subst hj
      have e : ∀ u v, K i j (upd s j (u, v)) = K i j (upd s j (false, v)) := by
        intro u v; funext k; simp only [K, upd]
        by_cases h1 : k = j <;> by_cases h2 : k = i <;> simp_all
      right; intro u u' v; simp only [log, hij, ite_false, a]; rw [e u v, e u' v]
    · have e : ∀ c, K i j (upd s b c) = upd (K i j s) b c := by
        intro c; funext k; simp only [K, upd, hi, hj, ite_false]
        by_cases h1 : k = i <;> by_cases h2 : k = b <;> by_cases h3 : k = j <;> simp_all
      simp only [log, hij, ite_false, a, e]
      rcases one_bit (n (s i).1) (K i j s) b with l | r
      · left; intro u v v'; exact congrArg _ (l u v v')
      · right; intro u u' v; exact congrArg _ (r u u' v)
end Z2
#print axioms Z2.one_bit
