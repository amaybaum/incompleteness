/-! A2, joint question.  The common core of `partners` (A2), `reach` (B2) and the emptied contents (C2).  Core Lean.  true = −, products are xor. -/
namespace Joint
def par : List Bool → Bool := List.foldr (· ^^ ·) false
/-- no list of settled answers gives all runs their required product -/
def NoList {Q ι : Type _} (run : ι → List Q) (want : ι → Bool) : Prop := ∀ v : Q → Bool, ∃ c, par ((run c).map v) ≠ want c
/-- **Common core.**  In one single case, `shown c` is what run c shows and v is any list of answers.  In at least one run the answers depart from the list, or the product is wrong. -/
theorem core {Q ι : Type _} {run : ι → List Q} {want : ι → Bool} (n : NoList run want) (v : Q → Bool) (shown : ι → List Bool) :
    ∃ c, shown c ≠ (run c).map v ∨ par (shown c) ≠ want c := by
  obtain ⟨c, h⟩ := n v
  refine ⟨c, ?_⟩
  by_cases e : shown c = (run c).map v
  · exact .inr (by rw [e]; exact h)
  · exact .inl e
/-- three bodies, questions X1 X2 X3 Y1 Y2 Y3 (0…5): XXX = +, XYY = YXY = YYX = − (family of `reach`) -/
theorem three_bodies : NoList (fun c : Fin 4 => [[0,1,2],[0,4,5],[3,1,5],[3,4,2]][c]) (fun c => [false,true,true,true][c] : Fin 4 → Bool) (Q := Fin 6) := by
  intro v; apply Classical.byContradiction; intro n
  have h : ∀ c : Fin 4, _ = _ := fun c => Classical.byContradiction fun k => n ⟨c, k⟩
  have a : (v 0 ^^ (v 1 ^^ (v 2 ^^ false))) = false := h 0
  have b : (v 0 ^^ (v 4 ^^ (v 5 ^^ false))) = true := h 1
  have c : (v 3 ^^ (v 1 ^^ (v 5 ^^ false))) = true := h 2
  have d : (v 3 ^^ (v 4 ^^ (v 2 ^^ false))) = true := h 3
  have z : ∀ x0 x1 x2 x3 x4 x5 : Bool, (x0 ^^ (x1 ^^ (x2 ^^ false))) = false → (x0 ^^ (x4 ^^ (x5 ^^ false))) = true →
    (x3 ^^ (x1 ^^ (x5 ^^ false))) = true → (x3 ^^ (x4 ^^ (x2 ^^ false))) = true → False := by decide
  exact z _ _ _ _ _ _ a b c d
/-- partners: 0 1 2 and 3 4 5 the answers X Y Z of bodies 2 and 4; 6 7 8 the straight and 9 10 11 the turned full comparison, product s both times; six tests (the fifth with reversed sign) -/
theorem partners (s : Bool) : NoList (fun c : Fin 8 => [[6,7,8],[9,10,11],[0,3,6],[1,4,7],[2,5,8],[1,3,9],[0,4,10],[2,5,11]][c])
    (fun c => [s,s,false,false,false,false,true,false][c] : Fin 8 → Bool) (Q := Fin 12) := by
  intro v; apply Classical.byContradiction; intro n
  have h : ∀ c : Fin 8, _ = _ := fun c => Classical.byContradiction fun k => n ⟨c, k⟩
  have a : (v 6 ^^ (v 7 ^^ (v 8 ^^ false))) = s := h 0
  have b : (v 9 ^^ (v 10 ^^ (v 11 ^^ false))) = s := h 1
  have c : (v 0 ^^ (v 3 ^^ (v 6 ^^ false))) = false := h 2
  have d : (v 1 ^^ (v 4 ^^ (v 7 ^^ false))) = false := h 3
  have e : (v 2 ^^ (v 5 ^^ (v 8 ^^ false))) = false := h 4
  have f : (v 1 ^^ (v 3 ^^ (v 9 ^^ false))) = false := h 5
  have g : (v 0 ^^ (v 4 ^^ (v 10 ^^ false))) = true := h 6
  have i : (v 2 ^^ (v 5 ^^ (v 11 ^^ false))) = false := h 7
  rw [Bool.xor_false] at a b c d e f g i
  have z : ∀ x0 x1 x2 x3 x4 x5 : Bool, ((x0 ^^ x3) ^^ ((x1 ^^ x4) ^^ (x2 ^^ x5))) ≠ ((x1 ^^ x3) ^^ ((!(x0 ^^ x4)) ^^ (x2 ^^ x5))) := by decide
  have t : ∀ x y w : Bool, (x ^^ (y ^^ w)) = false → w = (x ^^ y) := by decide
  have t' : ∀ x y w : Bool, (x ^^ (y ^^ w)) = true → w = !(x ^^ y) := by decide
  refine z (v 0) (v 1) (v 2) (v 3) (v 4) (v 5) ?_
  rw [← t _ _ _ c, ← t _ _ _ d, ← t _ _ _ e, ← t _ _ _ f, ← t' _ _ _ g]
  have i' := t _ _ _ i; have e' := t _ _ _ e
  rw [show v 8 = v 11 from e'.trans i'.symm] at a ⊢; exact a.trans b.symm
end Joint
#print axioms Joint.core
#print axioms Joint.three_bodies
#print axioms Joint.partners
