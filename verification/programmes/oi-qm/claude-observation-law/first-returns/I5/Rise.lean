import Mathlib.Data.Int.Order.Basic
import Mathlib.Logic.Function.Basic
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
/-! Sites `ι → ℤ` (any dimension); second-order centre-free nearest-neighbour law `x' = F(neighbours) - before`. -/
variable {ι A : Type*} [DecidableEq ι] [AddGroup A] [DecidableEq A]
def nb (c : (ι → ℤ) → A) (x : ι → ℤ) : ι × Bool → A :=
  fun k => c (Function.update x k.1 (x k.1 + if k.2 then 1 else -1))
def nxt (F : (ι × Bool → A) → A) (p c : (ι → ℤ) → A) : (ι → ℤ) → A := fun x => F (nb c x) - p x
/-- slices `n`, `n+1` -/
def orb (F : (ι × Bool → A) → A) (p c : (ι → ℤ) → A) : ℕ → ((ι → ℤ) → A) × ((ι → ℤ) → A)
  | 0 => (p, c)
  | n+1 => ((orb F p c n).2, nxt F (orb F p c n).1 (orb F p c n).2)
def Below (e : ι) (T : ℤ) (c : (ι → ℤ) → A) : Prop := ∀ x, T < x e → c x = 0
def TopAt (e : ι) (T : ℤ) (c : (ι → ℤ) → A) : Prop := Below e T c ∧ ∃ x, x e = T ∧ c x ≠ 0

theorem rise_step (F : (ι × Bool → A) → A) (h0 : F (fun _ => 0) = 0) (e : ι)
    (h1 : ∀ v : A, v ≠ 0 → F (fun k => if k = (e, false) then v else 0) ≠ 0)
    {T : ℤ} {p c : (ι → ℤ) → A} (hp : Below e T p) (hc : TopAt e T c) : TopAt e (T+1) (nxt F p c) := by
  obtain ⟨hb, y, hy, hne⟩ := hc
  have far : ∀ (x : ι → ℤ) (i : ι) (z : ℤ), i ≠ e → (Function.update x i z) e = x e := by
    intro x i z hi; exact Function.update_of_ne (Ne.symm hi) _ _
  refine ⟨?_, Function.update y e (T+1), by simp, ?_⟩
  · intro x hx
    have : nb c x = fun _ => 0 := by
      funext k; obtain ⟨i, b⟩ := k
      apply hb
      by_cases hi : i = e
      · subst hi; cases b <;> simp <;> linarith
      · simp only []; rw [far x i _ hi]; linarith
    simp [nxt, this, h0, hp x (by linarith)]
  · have hz : p (Function.update y e (T+1)) = 0 := hp _ (by simp)
    have : nb c (Function.update y e (T+1)) = fun k => if k = (e, false) then c y else 0 := by
      funext k; obtain ⟨i, b⟩ := k
      by_cases hi : i = e
      · subst hi
        cases b
        · simp [nb, ← hy]
        · simp only [nb]; rw [hb _ (by simp; linarith)]; simp
      · have : (i, b) ≠ (e, false) := fun h => hi (congrArg Prod.fst h)
        rw [if_neg this]; apply hb; simp only []; rw [far _ i _ hi]; simp
    simp only [nxt, this, hz, sub_zero]; exact h1 _ hne

/-- once the present slice reaches at least as high as the previous one, the pattern grows one layer per step for ever -/
theorem rise_forever (F : (ι × Bool → A) → A) (h0 : F (fun _ => 0) = 0) (e : ι)
    (h1 : ∀ v : A, v ≠ 0 → F (fun k => if k = (e, false) then v else 0) ≠ 0)
    {T : ℤ} {p c : (ι → ℤ) → A} (hp : Below e T p) (hc : TopAt e T c) (n : ℕ) :
    Below e (T+n) (orb F p c n).1 ∧ TopAt e (T+n) (orb F p c n).2 := by
  induction n with
  | zero => simpa [orb] using ⟨hp, hc⟩
  | succ n ih =>
    have h := rise_step F h0 e h1 ih.1 ih.2
    refine ⟨fun x hx => ih.2.1 x (by push_cast at hx; linarith), ?_⟩
    have e1 : T + ((n+1 : ℕ) : ℤ) = T + n + 1 := by push_cast; ring
    rw [e1]; exact h
#print axioms rise_forever
