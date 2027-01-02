/-! A SPREAD OF CONTENTS KEPT BY READINGS: one body is enough.  Core Lean.  Written from scratch by CX.
xs contents, w how often each occurs, ds equally likely fresh digits. `Keeps`: every count over contents is the same after an unused reading.
Only back-to-back repeats are assumed, and only for contents that occur. -/
namespace OneBody
def S {α : Type} (l : List α) (f : α → Nat) : Nat := (l.map f).sum
theorem S_congr {α} {l : List α} {f g : α → Nat} (h : ∀ a ∈ l, f a = g a) : S l f = S l g := by
  unfold S; rw [List.map_congr_left h]
theorem S_cons {α} (a : α) (l : List α) (f : α → Nat) : S (a :: l) f = f a + S l f := by simp [S]
theorem S_le {α} {l : List α} {f g : α → Nat} (h : ∀ a ∈ l, f a ≤ g a) : S l f ≤ S l g := by
  induction l with
  | nil => simp [S]
  | cons a l ih => rw [S_cons, S_cons]; have := h a (by simp); have := ih (fun b m => h b (by simp [m])); omega
theorem S_add {α} (l : List α) (f g : α → Nat) : S l (fun a => f a + g a) = S l f + S l g := by
  induction l with
  | nil => simp [S]
  | cons a l ih => simp only [S_cons, ih]; omega
theorem S_mul {α} (l : List α) (c : Nat) (f : α → Nat) : S l (fun a => c * f a) = c * S l f := by
  induction l with
  | nil => simp [S]
  | cons a l ih => simp only [S_cons, ih, Nat.mul_add]
theorem S_const {α} (l : List α) (c : Nat) : S l (fun _ => c) = l.length * c := by
  induction l with
  | nil => simp [S]
  | cons a l ih => simp only [S_cons, ih, List.length_cons, Nat.add_mul]; omega
theorem S_zero {α} {l : List α} {f : α → Nat} (h : S l f = 0) : ∀ a ∈ l, f a = 0 := by
  induction l with
  | nil => simp
  | cons a l ih => rw [S_cons] at h; intro b m; rcases List.mem_cons.1 m with rfl | m
                   · omega
                   · exact ih (by omega) b m
variable {X D Q : Type} (ans : Q → D → X → Bool) (nx : Q → D → X → X) (xs : List X) (ds : List D) (w : X → Nat)
def Keeps (q : Q) : Prop := ∀ h : X → Nat, S xs (fun x => S ds fun d => w x * h (nx q d x)) = ds.length * S xs (fun x => w x * h x)
def Repeats (q : Q) : Prop := ∀ x ∈ xs, 0 < w x → ∀ d ∈ ds, ∀ e ∈ ds, ans q e (nx q d x) = ans q d x
def b2 (b : Bool) : Nat := if b then 1 else 0
/-- **Kept + repeatable = read off.** For contents that occur, no fresh digit has any influence on the answer: it is not made by the contact. -/
theorem read_off {q : Q} (k : Keeps nx xs ds w q) (r : Repeats ans nx xs ds w q) (ne : 0 < ds.length) :
    ∀ x ∈ xs, 0 < w x → ∀ d ∈ ds, ∀ e ∈ ds, ans q d x = ans q e x := by
  classical
  intro x mx px
  have z := k fun y => if ∀ d ∈ ds, ∀ e ∈ ds, ans q d y = ans q e y then 0 else 1
  have l0 : S xs (fun x => S ds fun d => w x * (if ∀ d' ∈ ds, ∀ e ∈ ds, ans q d' (nx q d x) = ans q e (nx q d x) then 0 else 1)) = 0 := by
    rw [S_congr (g := fun _ => 0)]
    · rw [S_const]; simp
    · intro x mx; rw [S_congr (g := fun _ => 0)]
      · rw [S_const]; simp
      · intro d md; by_cases p : 0 < w x
        · rw [ite_eq_left (fun d' m' e me => by rw [r x mx p d md d' m', r x mx p d md e me])]; simp
        · have : w x = 0 := by omega
          simp [this]
  rw [l0] at z
  have z' := (Nat.mul_eq_zero.1 z.symm).resolve_left (by omega)
  have t := S_zero z' x mx
  apply Classical.byContradiction; intro c
  rw [if_neg c] at t; omega
/-- runs in which q, then m, show different answers; start: the kept spread -/
def dif (q m : Q) : Nat := S xs fun x => S ds fun d => S ds fun e => w x * b2 (ans q d x ^^ ans m e (nx q d x))
theorem dif_eq {q m : Q} (kq : Keeps nx xs ds w q) (rq : Repeats ans nx xs ds w q) (km : Keeps nx xs ds w m) (rm : Repeats ans nx xs ds w m)
    {δ : D} (hδ : δ ∈ ds) : dif ans nx xs ds w q m = ds.length * (ds.length * S xs fun x => w x * b2 (ans q δ x ^^ ans m δ x)) := by
  have ne : 0 < ds.length := List.length_pos_of_mem hδ
  have a : dif ans nx xs ds w q m = S xs (fun x => S ds fun d => w x * (fun y => S ds fun e => b2 (ans q δ y ^^ ans m e y)) (nx q d x)) := by
    apply S_congr; intro x mx; apply S_congr; intro d md
    by_cases p : 0 < w x
    · simp only [← S_mul]; apply S_congr; intro e _; rw [rq x mx p d md δ hδ]
    · have : w x = 0 := by omega
      simp [this, S_const]
  rw [a, kq fun y => S ds fun e => b2 (ans q δ y ^^ ans m e y)]; congr 1; rw [← S_mul]; apply S_congr; intro x mx
  by_cases p : 0 < w x
  · have : S ds (fun e => b2 (ans q δ x ^^ ans m e x)) = ds.length * b2 (ans q δ x ^^ ans m δ x) := by
      rw [← S_const]; apply S_congr; intro e me; rw [read_off ans nx xs ds w km rm ne x mx p e me δ hδ]
    simp only [this]; exact Nat.mul_left_comm _ _ _
  · have : w x = 0 := by omega
    simp [this]
/-- **Triangle rule.** If three readings q, m, k keep one spread and repeat back to back, then P(q≠k) ≤ P(q≠m) + P(m≠k) for the three two-step runs. Quantum bodies break it at 0°, 45°, 90°: 1/2 > 0.293. -/
theorem triangle {q m k : Q} (K : ∀ a, a = q ∨ a = m ∨ a = k → Keeps nx xs ds w a) (R : ∀ a, a = q ∨ a = m ∨ a = k → Repeats ans nx xs ds w a) {δ : D} (hδ : δ ∈ ds) :
    dif ans nx xs ds w q k ≤ dif ans nx xs ds w q m + dif ans nx xs ds w m k := by
  have hq := K q (by simp); have hm := K m (by simp); have hk := K k (by simp)
  have sq := R q (by simp); have sm := R m (by simp); have sk := R k (by simp)
  rw [dif_eq ans nx xs ds w hq sq hk sk hδ, dif_eq ans nx xs ds w hq sq hm sm hδ, dif_eq ans nx xs ds w hm sm hk sk hδ, ← Nat.mul_add, ← Nat.mul_add, ← S_add]
  apply Nat.mul_le_mul_left; apply Nat.mul_le_mul_left; apply S_le; intro x _
  rw [← Nat.mul_add]; apply Nat.mul_le_mul_left
  cases ans q δ x <;> cases ans m δ x <;> cases ans k δ x <;> decide
#print axioms read_off
#print axioms dif_eq
#print axioms triangle
end OneBody
