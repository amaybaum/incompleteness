import Parted
/-! Opponent's addition to `Parted.silent`: the far side may know EVERYTHING that has happened so far on both sides, and what the near side is
told later may depend on everything up to one moment (the departure). -/
namespace Parted
variable {S N F : Type} (L : Law S N F)
/-- As `both`, but the far move is chosen from all outcomes so far, near ones included; `none` = the far side waits. -/
def told : List Bool → S → (List Bool → Option F) → Plan N → List Bool → ℚ
  | [], s, _, B, r => alone L s B r
  | true :: l, s, A, B, r => match A [] with
    | none => told l s (fun h => A (false :: h)) B r
    | some m => L.w m s false * told l (L.t m s false) (fun h => A (false :: h)) B r + L.w m s true * told l (L.t m s true) (fun h => A (true :: h)) B r
  | false :: l, s, A, B, r => match B, r with
    | .stop, [] => 1
    | .go q f, b :: r => L.c s q b * told l (L.n s q b) (fun h => A (b :: h)) (f b) r
    | _, _ => 0
/-- news from the near side to the far side changes nothing -/
theorem silent_told (l : List Bool) : ∀ (s : S) (A : List Bool → Option F) (B : Plan N) (r : List Bool), told L l s A B r = alone L s B r := by
  induction l with
  | nil => intros; rfl
  | cons z l ih =>
    intro s A B r
    cases z with
    | true => cases e : A [] with
      | none => simp only [told, e]; exact ih _ _ _ _
      | some m => simp only [told, e, ih]; exact one_move L m B s r
    | false => cases B with
      | stop => cases r <;> rfl
      | go q f => cases r with
        | nil => rfl
        | cons b r => simp only [told, alone, ih]
/-- **Messengers.**  i = everything that happened up to one moment (chance p i, state s i); the messages already on the way are part of i, so the near plan
B i may use them.  What the far side does after that moment doesn't change the joint law of i and the later near record. -/
theorem messengers (l l' : List Bool) {I : Type} (p : I → ℚ) (s : I → S) (A A' : I → List Bool → Option F) (B : I → Plan N) (i : I) (r : List Bool) :
    p i * told L l (s i) (A i) (B i) r = p i * told L l' (s i) (A' i) (B i) r := by rw [silent_told, silent_told]
#print axioms messengers
end Parted
