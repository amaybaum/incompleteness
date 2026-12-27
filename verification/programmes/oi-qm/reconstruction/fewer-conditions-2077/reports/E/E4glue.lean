import E2
import E4
/- Glue: a pair map in first-order normal form (E4) IS the map `act` of E2 for the entries read off from it. No further numbers here. -/
open Ent
variable {I : Type} [DecidableEq I]
theorem S_add (l : List I) (f g : I → Rat) : S l (fun a => f a + g a) = S l f + S l g := by
  induction l with
  | nil => simp only [S, List.foldr]; grind
  | cons a l ih => simp only [S, List.foldr] at *; rw [ih]; grind
/-- Z applied to a pair state -/
def app (li : List I) (Z : PairMap I) (u : St I Empty) (p q : Option I) : Rat :=
  Z p q none none * u.n + S li (fun j => Z p q (some j) none * u.x j) + S li (fun l => Z p q none (some l) * u.y l)
    + S li (fun j => S li fun l => Z p q (some j) (some l) * u.M j l)
/-- entries read off -/
def entries (Z : PairMap I) : Gen I Empty
  | A i j => Z (some i) none (some j) none
  | C k l => Z none (some k) none (some l)
  | P i j k l => if i = j ∨ k = l then 0 else Z (some i) (some k) (some j) (some l)
  | Q i j m => Z (some i) none (some j) (some m)
  | R p k l => Z none (some k) (some p) (some l)
  | _ => 0
theorem glue (κ : Rat × Rat × Rat) (li : List I) (hn : li.Nodup) (hc : ∀ i, i ∈ li)
    (Z : PairMap I) (two : ∀ i : I, ∃ j, i ≠ j) (h1 : Excl Z) (h2 : Excl (swap Z)) (norm : ∀ r s, Z none none r s = 0)
    (u : St I Empty) :
    (act κ li [] (entries Z) u).n = app li Z u none none ∧
    (∀ i, (act κ li [] (entries Z) u).x i = app li Z u (some i) none) ∧
    (∀ k, (act κ li [] (entries Z) u).y k = app li Z u none (some k)) ∧
    (∀ i k, (act κ li [] (entries Z) u).M i k = app li Z u (some i) (some k)) := by
  obtain ⟨c0, x0, q1, _, r1, _, a1, a2, d1, d2, _, _⟩ := normal_form Z two h1 h2 norm
  have z1 : S li (fun _ => (0:Rat)) = 0 := S_zero _ _ (by simp)
  have e0 : ∀ F : Empty → Rat, S [] F = 0 := fun _ => rfl
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp only [act, app, norm, Rat.zero_mul, z1]; grind
  · intro i
    simp only [act, app, entries, c0, (x0 i _).1, Rat.zero_mul, z1, e0]; grind
  · intro k
    simp only [act, app, entries, c0, (x0 _ k).2, Rat.zero_mul, z1, e0]; grind
  · intro i k
    have aii : Z (some i) none (some i) none = 0 := by have := a1 i i; grind
    have ckk : Z none (some k) none (some k) = 0 := by have := a2 k k; grind
    have split : ∀ j l, Z (some i) (some k) (some j) (some l) * u.M j l =
        ((Z (some i) none (some j) none * u.M j l) * dl k l + (Z none (some k) none (some l) * u.M j l) * dl i j)
          + (if i = j ∨ k = l then 0 else Z (some i) (some k) (some j) (some l)) * u.M j l := by
      intro j l
      by_cases e1 : i = j
      · subst e1
        by_cases e2 : k = l
        · subst e2; rw [d2]; simp only [dl, aii, ckk]; grind
        · rw [d2, aii]; simp only [dl]; grind
      · by_cases e2 : k = l
        · subst e2; rw [d1]; simp only [dl]; grind
        · simp only [dl]; grind
    have s1 : ∀ j, S li (fun l => (Z (some i) none (some j) none * u.M j l) * dl k l) = Z (some i) none (some j) none * u.M j k :=
      fun j => S_delta li hn (fun l => Z (some i) none (some j) none * u.M j l) k (hc k)
    have s2 : S li (fun j => S li fun l => (Z none (some k) none (some l) * u.M j l) * dl i j)
        = S li fun l => Z none (some k) none (some l) * u.M i l := by
      have pull : ∀ j, S li (fun l => (Z none (some k) none (some l) * u.M j l) * dl i j)
          = S li (fun l => Z none (some k) none (some l) * u.M j l) * dl i j := by
        intro j
        by_cases e : j = i
        · simp only [dl, e, if_true, Rat.mul_one]
        · simp only [dl, e, if_false, Rat.mul_zero, z1]
      simp only [pull]
      exact S_delta li hn (fun j => S li fun l => Z none (some k) none (some l) * u.M j l) i (hc i)
    simp only [act, app, entries, c0, split, S_add, s1, s2, q1, r1, e0]
    grind
#print axioms glue
