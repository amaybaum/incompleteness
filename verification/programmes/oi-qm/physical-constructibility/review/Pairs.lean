import Graph

/- A response to R3's unequal-weight challenge.
   Pairs need only a common physical difference. Their base states and
   multiplicities may differ arbitrarily, even between the two requests. -/
namespace PC.Pairs
open PC.Graph PC.Graph.Rails
variable {V : Type}

def shift (y : State V) (b : Bool) (z : Sample V) : Sample V :=
  (add z.1 y, z.2 ^^ b)

def population (l : List (Sample V)) (y : State V) (b : Bool) :=
  l ++ l.map (shift y b)

theorem pair_exists {T : Type} (f : T → Bool) (u : T → T) (l : List T)
    (many : l.length < count f l + count f (l.map u)) :
    ∃ a ∈ l, f a = true ∧ f (u a) = true := by
  induction l with
  | nil => simp [count] at many
  | cons a l ih =>
    simp only [List.length_cons, List.map_cons, count] at many
    by_cases h : f a = true ∧ f (u a) = true
    · exact ⟨a, List.mem_cons_self, h⟩
    · have hl : l.length < count f l + count f (l.map u) := by
        cases e : f a <;> cases d : f (u a) <;>
          simp [e,d] at h many <;> omega
      obtain ⟨z,hz,r⟩ := ih hl
      exact ⟨z,List.mem_cons_of_mem a hz,r⟩

theorem double (l : List (Sample V)) (y : State V) (b : Bool)
    (ok : Sample V → Bool)
    (many : ¬ 2 * count ok (population l y b) ≤ (population l y b).length) :
    ∃ z ∈ population l y b, shift y b z ∈ population l y b ∧
      ok z = true ∧ ok (shift y b z) = true := by
  simp only [population, List.length_append, List.length_map, join] at many
  obtain ⟨z,hz,h⟩ := pair_exists ok (shift y b) l (by omega)
  exact ⟨z,List.mem_append_left _ hz,List.mem_append_right _ (List.mem_map_of_mem hz),h⟩

theorem same_response (h : Sample V → Bool) (e : Effect h)
    (a b : Sample V) (y : State V) :
    (h a ^^ h (shift y false a)) = (h b ^^ h (shift y true b)) := by
  obtain ⟨f,c,hf,rfl⟩ := e
  simp only [shift]
  rw [hf a.1, hf b.1]
  cases f a.1 <;> cases f b.1 <;> cases f y <;> cases c <;> rfl

/-- One question keeps the grading label when the direction is flipped.
    The other changes it. More than half on both would require an effect
    insensitive to that direction at one base and sensitive at another. -/
theorem obstruction (l r : List (Sample V)) (y : State V)
    (ok : Sample V → Bool)
    (ev : Evidence Effect ok Prod.snd (population l y false ++ population r y true)) :
    2 * count ok (population l y false) ≤ (population l y false).length ∨
    2 * count ok (population r y true) ≤ (population r y true).length := by
  apply Classical.byContradiction
  intro contra
  obtain ⟨a,ha,ha',p,p'⟩ := double l y false ok (fun h => contra (Or.inl h))
  obtain ⟨b,hb,hb',q,q'⟩ := double r y true ok (fun h => contra (Or.inr h))
  have aa : (shift y false a).2 = a.2 := by simp [shift]
  have bb : (shift y true b).2 ≠ b.2 := by cases e : b.2 <;> simp [shift,e]
  by_cases eq : a.2 = b.2
  · obtain ⟨f,ef,yes,no⟩ := ev _ (List.mem_append_right _ hb') q'
    have t := same_response f ef a b y
    rw [no _ (List.mem_append_left _ ha) p (by rw [eq]; exact bb.symm),
        no _ (List.mem_append_left _ ha') p' (by rw [aa,eq]; exact bb.symm),
        no _ (List.mem_append_right _ hb) q bb.symm,yes] at t
    contradiction
  · obtain ⟨f,ef,yes,no⟩ := ev _ (List.mem_append_right _ hb) q
    have t := same_response f ef a b y
    rw [no _ (List.mem_append_left _ ha) p eq,
        no _ (List.mem_append_left _ ha') p' (by rw [aa]; exact eq),
        yes,no _ (List.mem_append_right _ hb') q' bb] at t
    contradiction

#print axioms pair_exists
#print axioms double
#print axioms same_response
#print axioms obstruction
end PC.Pairs
