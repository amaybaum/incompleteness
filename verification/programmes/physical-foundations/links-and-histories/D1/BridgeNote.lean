import Bridge
import Note
/-! DX's world with the note "last partner" (../DX/Note.lean) against the premises of `Bridge.bridge`: it keeps every ordinary rule and the value 17/8, and fails P5 only. -/
open Finset Function
namespace Bridge
open Rigid
variable {n : ℕ}
theorem note_one (c d : ℝ) (i j : Fin n) (h : i ≠ j) (s a) : Note.ch c d [.con i j h] s a = (amp c d [.con i j h] s a)^2 := by
  simp [Note.ch, Note.amp', Note.run', amp, run, Note.T0]
theorem note_rules (c d : ℝ) (n : ℕ) : Rules c d n (Note.ch c d) := by
  obtain ⟨h1, _, h3, h4, h5, _, _⟩ := Note.all_but_cross (n := n) c d
  exact rules_of h1 h3 h4 h5 (fun _ _ => rfl) (note_one c d) fun i j k h g ki s a => (Note.uncopied_same c d i j k h g ki s a).2
theorem note_fails (c d : ℝ) (u : c^2 + d^2 = 1) {i j : Fin n} (h : i ≠ j) : ¬ P5 (Note.ch (n := n) c d) := fun P => by
  have q := all_plans u (world (note_rules c d n) (table_of (note_one c d)) P) [.con i j h, .con i j h] (pair i j (v 1 1) (v 1 0)) (pair i j (v 1 1) (v 1 0))
  have inv : ∀ ψ : Bits n → ℝ, step c d (.con i j h) (step c d (.con i j h) ψ) = ψ := fun ψ => by
    funext x; simp [step, update_of_ne h]
  have flip : Note.sgn i (pr (pair i j (v 1 1) (v 1 0))) = pr (update (pair i j (v 1 1) (v 1 0)) i (v 1 (-1))) := by
    funext x; simp only [Note.sgn]; rw [pr_up, pr_split _ i, pair_i h]; cases x i <;> simp [v]
  have l : Note.ch c d [.con i j h, .con i j h] (pair i j (v 1 1) (v 1 0)) (pair i j (v 1 1) (v 1 0))
      = (amp c d [] (update (pair i j (v 1 1) (v 1 0)) i (v 1 (-1))) (pair i j (v 1 1) (v 1 0)))^2 := by
    simp [Note.ch, Note.amp', Note.run', amp, run, Note.T0, inv, flip]
  have r : amp c d [.con i j h, .con i j h] (pair i j (v 1 1) (v 1 0)) (pair i j (v 1 1) (v 1 0)) = amp c d [] (pair i j (v 1 1) (v 1 0)) (pair i j (v 1 1) (v 1 0)) := by
    simp [amp, run, inv]
  rw [l, r, amp0 h, amp0 h, R_pair] at q
  simp [pair_i h, pair_j, v, update_of_ne h.symm] at q; norm_num at q
/-- **All ordinary rules and 17/8, but not P5** -/
theorem note_all_but_P5 (c d : ℝ) (u : c^2 + d^2 = 1) {i j k : Fin n} (h : i ≠ j) (g : k ≠ j) (ik : i ≠ k) {r : ℝ} (hr : r^2 = 3/4) :
    Rules c d n (Note.ch c d) ∧ uncopied (Note.ch c d) i j k h g r = 17/8 ∧ ¬ P5 (Note.ch (n := n) c d) :=
  ⟨note_rules c d n, by rw [counted (note_rules c d n) (table_of (note_one c d)) h g ik hr, Full.value _ _ _ _ _ _ _ _ hr]; norm_num, note_fails c d u h⟩
end Bridge
#print axioms Bridge.note_all_but_P5
