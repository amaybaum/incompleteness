import Capacity

/- All differences come from joint starts, including correlated ones.
   There is no premise about combinations of separate marginal supports. -/
namespace PC.Correlation
open PC.Capacity
variable {B I : Type}

theorem splitFold (s e : List B) (u : Field B) :
    foldX (s ++ e) u = (foldX s u ^^ foldX e u) := by
  induction s with
  | nil => simp [foldX]
  | cons a t ih => simp [foldX,ih]

theorem splitPair (s e : List B) (x y : Slice B) :
    bil (s ++ e) x y = (bil s x y ^^ bil e x y) := by
  simp only [bil,dot,splitFold]
  exact mix _ _ _ _

theorem equalFold (s : List B) (u v : Field B)
    (he : ∀ x ∈ s, u x = v x) : foldX s u = foldX s v := by
  induction s with
  | nil => rfl
  | cons x t ih =>
    rw [foldX,foldX,he x List.mem_cons_self,ih (fun y hy => he y (List.mem_cons_of_mem x hy))]

def gram (e : List B) (a : I → Slice B) := fun i j => bil e (a i) (a j)

/-- Equal pulled-back Gram matrices for all exterior generators before
    and after an arbitrary number of reciprocal ticks. The source part
    must agree with its free evolution on the chosen differences only. -/
theorem exportGram (s e : List B) (g p : B → Field B)
    (sg : ∀ x y, g x y = g y x) (sp : ∀ x y, p x y = p y x)
    (a : I → Slice B) (t : Nat)
    (passive : ∀ i, ∀ v ∈ s, (run (s ++ e) g t (a i)).1 v = (run s p t (a i)).1 v ∧
      (run (s ++ e) g t (a i)).2 v = (run s p t (a i)).2 v) :
    gram e (fun i => run (s ++ e) g t (a i)) = gram e a := by
  funext i j
  have h := conserves (s ++ e) g sg (a i) (a j) t
  rw [splitPair,splitPair] at h
  have k : bil s (run (s ++ e) g t (a i)) (run (s ++ e) g t (a j)) =
      bil s (a i) (a j) := by
    rw [← conserves s p sp (a i) (a j) t]
    unfold bil dot
    congr 1
    · apply equalFold
      intro v hv
      rw [(passive i v hv).1,(passive j v hv).2]
    · apply equalFold
      intro v hv
      rw [(passive i v hv).2,(passive j v hv).1]
  rw [k] at h
  unfold gram
  cases q : bil s (a i) (a j) <;> simpa [q] using h

#print axioms splitFold
#print axioms splitPair
#print axioms equalFold
#print axioms exportGram
end PC.Correlation
