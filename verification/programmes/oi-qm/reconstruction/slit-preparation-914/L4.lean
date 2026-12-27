import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

namespace Preparation

/- L2 packed expression on the same fixed eight-step cone.
   Two centred inputs. Only the initial current changes. -/
def bit (i : Nat) := (1 : Nat) <<< (40*i)
def stripe (n s : Nat) := (bit (n*s)-1) / (bit s-1)
def ones := stripe (19*17*19) 1
def origin := 9 + 8*19 + 8*323
def surface := bit (origin-4-4*19) * stripe 9 1 * stripe 9 19

def six (u : Nat) :=
  (u <<< 40) + (u >>> 40) + (u <<< (40*19)) + (u >>> (40*19)) +
  (u <<< (40*323)) + (u >>> (40*323))

def contact (p u : Nat) :=
  let q := (((six u + ones) * 349526) >>> 20) &&& (131071*ones)
  (q + 65536*ones - p) &&& (65535*ones)

def digit (u i : Nat) : Int := Int.ofNat ((u >>> (40*i)) &&& 65535) - 32768

def screen (u : Nat) :=
  let x := origin + 2*323
  (digit u (x-1), digit u x, digit u (x+1))

def reads (sheet a b : Nat) :=
  let p := 32768*ones + sheet
  let u := p + a*bit (origin-323) + b*bit (origin-3*323)
  let v := contact p u
  let w := contact u v
  let r := contact v w
  let s := contact w r
  let t := contact r s
  let h := contact s t
  let k := contact t h
  let m := contact h k
  [screen u, screen v, screen w, screen r, screen s, screen t, screen h, screen k, screen m]

def B := surface - bit (origin-1) - bit (origin+1)
abbrev Row := Int × Int × Int
def zero : Row := (0,0,0)
def mid : Row := (0,1,0)
def flanks : Row := (1,0,1)

theorem bare :
    reads 0 0 29 = [zero,zero,zero,zero,zero,zero,zero,zero,zero] ∧
    reads 0 29 29 = [zero,zero,zero,mid,flanks,mid,flanks,mid,zero] :=
  ⟨rfl, rfl⟩

theorem both :
    reads B 0 29 = [zero,zero,zero,zero,zero,zero,zero,zero,flanks] ∧
    reads B 29 29 = [zero,zero,zero,mid,flanks,zero,flanks,(0,2,0),zero] :=
  ⟨rfl, rfl⟩

/- A common continuation, including all in-flight effects assigned to it.
   G is the initial gap, D the later local charge and R the later return load.
   The common load A and local charges Q are settled before scoring. -/
section

variable {I T : Type} {κ : ℝ} {G : I → ℝ} {D : I → T → ℝ} {R : T → ℝ}
  {A A' : ℝ} {Q Q' : I → ℝ} {i j : I}

def writes (κ : ℝ) (G : I → ℝ) (D : I → T → ℝ) (R : T → ℝ)
    (A : ℝ) (Q : I → ℝ) (i : I) : Prop :=
  ∃ t, G i ≤ Q i + D i t - κ * (A + R t)

/-- If the first preparation alone can produce this site, its net
    precharge there must be strictly larger. -/
theorem gain_required (first : writes κ G D R A Q i)
    (second : ¬writes κ G D R A' Q' i) : Q' i - κ*A' < Q i - κ*A := by
  obtain ⟨t, ht⟩ := first
  have miss : Q' i + D i t - κ * (A' + R t) < G i :=
    lt_of_not_ge (fun h => second ⟨t,h⟩)
  linarith only [ht, miss]

/-- Even a nonuniform precharge is enough if its net advantage at
    the two sites cannot reverse. One actual predecessor admits both. -/
theorem joint (first : writes κ G D R A Q i) (second : writes κ G D R A' Q' j)
    (order : Q' i - κ*A' < Q i - κ*A → Q' j - κ*A' ≤ Q j - κ*A) :
    writes κ G D R A Q j ∨ writes κ G D R A' Q' i := by
  by_cases hi : writes κ G D R A' Q' i
  · exact Or.inr hi
  left
  by_contra hj
  exact (not_lt_of_ge (order (gain_required first hi))) (gain_required second hj)

/-- The actual scalar image requires no comparison of the two supply loads. -/
theorem uniform (a b : ℝ) (first : writes κ G D R A (fun _ => a) i)
    (second : writes κ G D R A' (fun _ => b) j) :
    writes κ G D R A (fun _ => a) j ∨ writes κ G D R A' (fun _ => b) i :=
  joint first second (fun h => le_of_lt h)

/-- At a fixed total, any joint predecessor with nonnegative charge
    elsewhere must pay for the two crossings, even at different times. -/
theorem budget (first : writes κ G D R A Q i) (second : writes κ G D R A Q j)
    (paid : Q i + Q j ≤ A) :
    ∃ s t, G i + G j ≤ A - 2*(κ*A) + (D i s - κ*R s) + (D j t - κ*R t) := by
  obtain ⟨s, hs⟩ := first
  obtain ⟨t, ht⟩ := second
  exact ⟨s,t,by linarith only [hs, ht, paid]⟩

end

#print axioms bare
#print axioms both
#print axioms gain_required
#print axioms joint
#print axioms uniform
#print axioms budget
end Preparation
