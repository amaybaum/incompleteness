import Std

/- Natural masses permit a common denominator at each history.
   The history tree records the branches available along the chosen policy. -/
namespace HorizonSupply

structure Table where
  pp : Nat
  pm : Nat
  mp : Nat
  mm : Nat

def mass (x : Table) := x.pp + x.pm + x.mp + x.mm
def left (x : Table) := x.pp + x.pm
def right (x : Table) := x.pp + x.mp
def diff (x : Table) := x.pm + x.mp
def same (x : Table) := x.pp + x.mm

def Three (x : Table) : Prop :=
  (0 < x.pp ∧ 0 < x.pm ∧ 0 < x.mp) ∨
  (0 < x.pp ∧ 0 < x.pm ∧ 0 < x.mm) ∨
  (0 < x.pp ∧ 0 < x.mp ∧ 0 < x.mm) ∨
  (0 < x.pm ∧ 0 < x.mp ∧ 0 < x.mm)

def losses (a b c d : Table) := diff a + diff b + diff c + same d

structure Silent (a b c d : Table) (n : Nat) : Prop where
  ma : mass a = n
  mb : mass b = n
  mc : mass c = n
  md : mass d = n
  u : left a = left b
  v : left c = left d
  w : right a = right c
  z : right b = right d

def Margin (x : Table) (n L : Nat) : Prop :=
  n ≤ L + 2 * left x ∧ 2 * left x ≤ n + L ∧
  n ≤ L + 2 * right x ∧ 2 * right x ≤ n + L

/-- A lower bound on both probabilities for both wings, for all settings. -/
theorem margins (a b c d : Table) (n : Nat) (h : Silent a b c d n) :
    let L := losses a b c d
    Margin a n L ∧ Margin b n L ∧ Margin c n L ∧ Margin d n L := by
  obtain ⟨ma, mb, mc, md, u, v, w, z⟩ := h
  simp only [Margin, losses, mass, diff, same, left, right] at *
  omega

theorem branch (x : Table) (n L : Nat) (h : Margin x n L)
    (hn : L < n) (hm : mass x = n) (u : 0 < diff x) (v : 0 < same x) : Three x := by
  simp only [Three, Margin, mass, diff, same, left, right] at *
  omega

/-- 2 < S < 4 means the sum of losing masses is strictly between 0 and n. -/
theorem third_answer (a b c d : Table) (n : Nat) (h : Silent a b c d n)
    (lo : 0 < losses a b c d) (hi : losses a b c d < n) :
    Three a ∨ Three b ∨ Three c ∨ Three d := by
  obtain ⟨ha, hb, hc, hd⟩ := margins a b c d n h
  have e (x : Table) : diff x + same x = mass x := by
    unfold diff same mass
    omega
  have ea := (e a).trans h.ma
  have eb := (e b).trans h.mb
  have ec := (e c).trans h.mc
  have ed := (e d).trans h.md
  unfold losses at lo hi
  by_cases t : 0 < diff a
  · exact Or.inl (branch a _ _ ha hi h.ma t (by omega))
  by_cases r : 0 < diff b
  · exact Or.inr (Or.inl (branch b _ _ hb hi h.mb r (by omega)))
  by_cases s : 0 < diff c
  · exact Or.inr (Or.inr (Or.inl (branch c _ _ hc hi h.mc s (by omega))))
  exact Or.inr (Or.inr (Or.inr (branch d _ _ hd hi h.md (by omega) (by omega))))

/-- A pruned tree has exactly three choices at each internal node.
    Each leaf is charged at least one distinct source word. -/
inductive Fits : Nat → Nat → Prop
  | leaf {k} (h : 1 ≤ k) : Fits 0 k
  | step {t i j l k} (a : Fits t i) (b : Fits t j) (c : Fits t l)
      (h : i+j+l ≤ k) : Fits (t+1) k

theorem lifetime {t k : Nat} (x : Fits t k) : 3^t ≤ k := by
  induction x with
  | leaf h => simpa using h
  | step a b c h ha hb hc =>
    rw [Nat.pow_succ]
    omega

#print axioms margins
#print axioms third_answer
#print axioms lifetime
end HorizonSupply

namespace HorizonSupply

def advance (k : Nat) : Nat := 2*k + (k+3)/4

/-- Sum the lower bounds 2 + 2 + 2 + 3 over the prefix nodes. -/
theorem fixed_step (k a b c d : Nat) (h : 9*k ≤ a+b+c+d) :
    advance k ≤ a ∨ advance k ≤ b ∨ advance k ≤ c ∨ advance k ≤ d := by
  unfold advance
  omega

/-- Grouping histories cyclically in four bins attains the bound. -/
theorem balance (k : Nat) :
    (k+3)/4 + (k+2)/4 + (k+1)/4 + k/4 = k ∧
    2*k + (k+3)/4 = advance k ∧ 2*k + (k+2)/4 ≤ advance k ∧
    2*k + (k+1)/4 ≤ advance k ∧ 2*k + k/4 ≤ advance k := by
  unfold advance
  omega

#print axioms fixed_step
#print axioms balance
end HorizonSupply
