import Flank

namespace OE.Native

private theorem future {u : Field} (w : Wave u) (t i : Int) :
    u (t+1) i = (u (t-1) i ^^ (u t (i+1) ^^ u t (i-1))) :=
  (by decide : ∀ a b d : Bool, (a ^^ b) = d → a = (b ^^ d)) _ _ _ (w t i)

/-- Response to R2. At tick three, preset q8 to k and leave the previous
    slice and all other currents intact. Only need equality of the odd
    sublattice and one further current at 10. The continuation from 3
    on is v. The right sides refer to the actual original inputs. -/
theorem adjacent_preset {u v : Field} (a : Wave u) (b : Wave v)
    (period : ∀ t j, u t (j+12) = u t j)
    (p : ∀ j, v 2 j = u 2 j)
    (q : ∀ j : Int, j % 2 = 1 → v 3 j = u 3 j)
    (ten : v 3 10 = u 3 10)
    (k : Bool) (set : v 3 8 = k)
    (e1 : u 0 1 = false) (e6 : u 0 6 = false) :
    (v 3 9 ^^ v 9 9) = u 0 0 ∧ (v 4 9 ^^ k) = u (-1) 0 := by
  have same (n : Nat) (j : Int) (h : (n + j) % 2 = 0) :
      v (2+n) j = u (2+n) j := by
    induction n using Nat.strongRecOn generalizing j with
    | ind n ih =>
      match n with
      | 0 => exact p j
      | 1 => exact q j (by omega)
      | m+2 =>
        have h1 := ih (m+1) (by omega) (j+1) (by omega)
        have h2 := ih (m+1) (by omega) (j-1) (by omega)
        have h3 := ih m (by omega) j (by omega)
        let t : Int := 2+((m+1:Nat):Int)
        rw [show 2+((m+2:Nat):Int) = t+1 by unfold t; omega,
            future b t, future a t, show t-1 = 2+(m:Int) by unfold t; omega]
        unfold t
        rw [h1,h2,h3]
  have id := one_more_sample a period e1 e6
  constructor
  · rw [q 9 (by decide), show v 9 9 = u 9 9 from same 7 9 (by decide)]
    exact id.1
  · have r : (v 4 9 ^^ v 2 9) = (v 3 10 ^^ v 3 8) := b 3 9
    have s : (u 4 9 ^^ u 2 9) = (u 3 10 ^^ u 3 8) := a 3 9
    rw [p, ten, set] at r
    apply Eq.trans _ id.2
    exact (by decide : ∀ e f g h i j : Bool, (e ^^ f) = (g ^^ h) →
      (i ^^ f) = (g ^^ j) → (e ^^ h) = (i ^^ j)) _ _ _ _ _ _ r s
end OE.Native
#print axioms OE.Native.adjacent_preset
