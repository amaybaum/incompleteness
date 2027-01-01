import Capacity

/- A finite weight form of the preparation-to-reading estimate.
   Each element of good is one successful (label, ready state) pair.
   A different fixed error can be tested by composing the decoder with
   its inverse offset. There is no restriction on the decoder here. -/
namespace PC.Paid
open PC.Capacity

variable {A I V : Type}

def mass (wt : I × V → Nat) (l : List (I × V)) := (l.map wt).sum

theorem weight (wt : I × V → Nat) (l : List (I × V)) (peak : Nat)
    (h : ∀ x ∈ l, wt x ≤ peak) :
    mass wt l ≤ l.length * peak := by
  induction l with
  | nil => simp [mass]
  | cons x l ih =>
    have a := h x (by simp)
    have b := ih (fun y hy => h y (by simp [hy]))
    unfold mass at b ⊢
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem decode (out : I → V → A) (read : A → I)
    (good : List (I × V)) (allOut : List A)
    (nd : good.Nodup)
    (hit : ∀ x ∈ good, read (out x.1 x.2) = x.1)
    (distinct : ∀ x ∈ good, ∀ y ∈ good, x.1 = y.1 →
        out x.1 x.2 = out y.1 y.2 → x.2 = y.2)
    (cover : ∀ x ∈ good, out x.1 x.2 ∈ allOut) :
    good.length ≤ allOut.length := by
  let obs (x : I × V) := out x.1 x.2
  have d : (good.map obs).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ nd
    intro a b ha hb ne eq
    have h : a.1 = b.1 := (hit a ha).symm.trans ((congrArg read eq).trans (hit b hb))
    exact ne (Prod.ext h (distinct a ha b hb h eq))
  have sub : good.map obs ⊆ allOut := by
    intro a ha
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
    exact cover x hx
  simpa using d.length_le_of_subset sub

/-- The first inequality is a nonuniform error-mass bound.
    The second prices the number of labels by the orthogonal rectangle.
    The lists i, v and rad are source representatives, ready vectors and
    radical vectors. The caller supplies the actual enumerations. -/
theorem paid (i : List I) (v rad : List V) (out : I → V → A)
    (tail : List A) (s : A → A → Int) (ready : V → V → Int) (source : I → I → Int)
    (nz : ∀ a b, source a b ≠ 0)
    (pres : ∀ a ∈ i, ∀ b ∈ i, ∀ u ∈ v, ∀ w ∈ rad,
      source a b * s (out a u) (out b w) = source a b * ready u w)
    (nulls : ∀ u ∈ v, ∀ w ∈ rad, ready u w = 1)
    (n : (bank i rad out).Nodup)
    (diag : ∀ a ∈ bank i rad out, total (bank i v out ++ tail)
      (fun z => s z a * s z a) = (bank i v out ++ tail).length)
    (cross : ∀ a ∈ bank i rad out, ∀ b ∈ bank i rad out, a ≠ b →
      total (bank i v out ++ tail) (fun z => s z a * s z b) = 0)
    (read : A → I) (good : List (I × V)) (wt : I × V → Nat) (peak : Nat)
    (nd : good.Nodup) (hit : ∀ x ∈ good, read (out x.1 x.2) = x.1)
    (distinct : ∀ x ∈ good, ∀ y ∈ good, x.1 = y.1 →
        out x.1 x.2 = out y.1 y.2 → x.2 = y.2)
    (cover : ∀ x ∈ good, out x.1 x.2 ∈ bank i v out)
    (limit : ∀ x ∈ good, wt x ≤ peak) :
    mass wt good ≤ i.length * v.length * peak ∧
    ((i.length : Int) * v.length) * (i.length * (rad.length : Int))
      ≤ (bank i v out ++ tail).length := by
  have d := decode out read good _ nd hit distinct cover
  rw [size] at d
  exact ⟨Nat.le_trans (weight wt good peak limit) (Nat.mul_le_mul_right peak d),
    transparent i v rad out tail s ready source nz pres nulls n diag cross⟩

/-- Exact projection of a four-cell cap into the marginal plane.
    Denominators, cap, A hits, B hits, and the free both-hit count. -/
theorem projection (d m a b : Nat) :
    (∃ j : Nat, j ≤ a ∧ j ≤ b ∧ a+b ≤ d+j ∧ j ≤ m ∧ a ≤ j+m ∧ b ≤ j+m ∧
       d+j ≤ a+b+m) ↔
    (a ≤ d ∧ b ≤ d ∧ a ≤ 2*m ∧ b ≤ 2*m ∧ d ≤ a+2*m ∧ d ≤ b+2*m ∧
     a+b ≤ d+m ∧ d ≤ a+b+m ∧ a ≤ b+m ∧ b ≤ a+m) := by
  constructor
  · intro h
    obtain ⟨j,h⟩ := h
    omega
  · intro h
    exact ⟨max (a+b-d) (max (a-m) (b-m)), by omega⟩

#print axioms weight
#print axioms decode
#print axioms paid
#print axioms projection
end PC.Paid
