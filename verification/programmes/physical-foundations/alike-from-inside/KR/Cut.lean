/- KR.  From the corner property (`exchange_of_parts`, Parts.lean) and the sameness of the cut beside every partner (`exchange_full`, AX/Exchange.lean)
to the exchange of parts itself.  Core Lean, any contents.  u, v: what the first and the second body hold after the contact. -/
namespace Cut
variable {X Y U V : Type} (u : X → Y → U) (v : X → Y → V)
/-- corner property, premises `cu`, `cv`; contact one-to-one and onto, `inj`, `onto`.  Then: (1) two contents of X that agree in both parts are equal;
(2) each U-part of X occurs together with each V-part of X; (3) what the first body gets is one-to-one in the pair (U-part of x, U-part of y). -/
theorem parts
    (cu : ∀ x y x' y', u x y = u x' y' → u x' y = u x y) (cv : ∀ x y x' y', v x y = v x' y' → v x' y = v x y)
    (fx : ∀ x x' y y', u x y = u x' y → u x y' = u x' y') (fy : ∀ x x' y y', u x y = u x y' → u x' y = u x' y')
    (inj : ∀ x y x' y', u x y = u x' y' → v x y = v x' y' → x = x' ∧ y = y') (onto : ∀ a b, ∃ x y, u x y = a ∧ v x y = b) :
    (∀ x x', (∃ y, u x y = u x' y) → (∀ y, v x y = v x' y) → x = x') ∧
    (∀ x x' y, ∃ z, u z y = u x' y ∧ v z y = v x y) ∧
    (∀ x y x' y', u x y = u x' y' ↔ (∀ w, u x w = u x' w) ∧ (∀ w, u w y = u w y')) := by
  refine ⟨fun x x' ⟨y, h⟩ k => (inj x y x' y h (k y)).1, fun x x' y => ?_, fun x y x' y' => ⟨fun h => ?_, fun h => ?_⟩⟩
  · obtain ⟨z, w, a, b⟩ := onto (u x' y) (v x y)
    exact ⟨z, cu x' y z w a.symm, cv x y z w b.symm⟩
  · have c := cu x y x' y' h
    exact ⟨fun w => fx x x' y w c.symm, fun w => fy x' w y y' (c.trans h)⟩
  · rw [h.1 y, h.2 x']
/-- `fx` can't be left out: AX's contact with two bits each, x = (a, b), y = (c, d), u = (b + a·d, d), v = (a, c) has the corner property and is one-to-one. -/
def cu2 (x y : Bool × Bool) : Bool × Bool := (xor x.2 (x.1 && y.2), y.2)
def cv2 (x y : Bool × Bool) : Bool × Bool := (x.1, y.1)
def pts : List (Bool × Bool) := [(false,false),(false,true),(true,false),(true,true)]
theorem corner_not_enough :
    (pts.all fun x => pts.all fun y => pts.all fun x' => pts.all fun y' =>
      (cu2 x y != cu2 x' y' || cu2 x' y == cu2 x y) && (cv2 x y != cv2 x' y' || cv2 x' y == cv2 x y) &&
      (cu2 x y != cu2 x' y' || cv2 x y != cv2 x' y' || (x == x' && y == y'))) = true ∧
    (pts.any fun x => pts.any fun x' => pts.any fun y => pts.any fun y' => cu2 x y == cu2 x' y && cu2 x y' != cu2 x' y') = true := by decide
end Cut
#print axioms Cut.parts
#print axioms Cut.corner_not_enough
