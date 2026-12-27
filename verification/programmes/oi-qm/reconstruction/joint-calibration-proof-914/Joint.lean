import Witnesses
import Clearing
import Feedback

/-!
# Separate feasibility and joint exclusion

The inputs to the two existence claims are different fixed calibrations.
The last quantifier ranges over all initial calibrations of the installation.
The stronger exclusion at tick seven has no premise about readability at H
during the intervening cuts.
-/

namespace A3

theorem no_final_read (c : Cal) (u : U c) : ¬ R c .H 7 X :=
  t7 c (t6 c u)

theorem t8 (c : Cal) : ¬ J c :=
  fun j => no_final_read c j.2 (j.1.2 7 (by decide) (by decide))

theorem t9 :
    (∃ c : Cal, H c) ∧ (∃ c : Cal, U c) ∧ ¬ (∃ c : Cal, H c ∧ U c) :=
  ⟨⟨cH, t3⟩, ⟨cU, t4⟩, fun joint => by
    obtain ⟨c, h, u⟩ := joint
    exact t8 c ⟨h, u⟩⟩

#check t1
#check t2
#check t3
#check t4
#check t5
#check t6
#check clearing
#check feedback
#check t7
#check no_final_read
#check t8
#check t9
#print axioms no_final_read
#print axioms t8
#print axioms t9

end A3
