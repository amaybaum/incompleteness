import Std
open Lean.Grind
namespace Groups

variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

def bound (m x : R) := -m ≤ x ∧ x ≤ m

theorem neg {m x : R} (h : bound m x) : bound m (-x) := by
  unfold bound at *
  grind

theorem combine {m x y u v : R} (hx : bound m x) (hy : bound m y)
    (hu : bound 1 u) (hv : bound 1 v) :
    x*(u+v) + y*(u-v) ≤ 2*m := by
  unfold bound at *
  have hm : 0 ≤ m := by grind
  have ma := OrderedRing.mul_nonneg hm (show 0 ≤ 1-u by grind)
  have mb := OrderedRing.mul_nonneg hm (show 0 ≤ 1+u by grind)
  have mc := OrderedRing.mul_nonneg hm (show 0 ≤ 1-v by grind)
  have md := OrderedRing.mul_nonneg hm (show 0 ≤ 1+v by grind)
  have ix : x*(u+v) ≤ m*(u+v) ∨ x*(u+v) ≤ m*(-(u+v)) := by
    by_cases h : 0 ≤ u+v
    · have := OrderedRing.mul_nonneg (show 0 ≤ m-x by grind) h
      grind
    · have := OrderedRing.mul_nonneg (show 0 ≤ m+x by grind) (show 0 ≤ -(u+v) by grind)
      grind
  have iy : y*(u-v) ≤ m*(u-v) ∨ y*(u-v) ≤ m*(-(u-v)) := by
    by_cases h : 0 ≤ u-v
    · have := OrderedRing.mul_nonneg (show 0 ≤ m-y by grind) h
      grind
    · have := OrderedRing.mul_nonneg (show 0 ≤ m+y by grind) (show 0 ≤ -(u-v) by grind)
      grind
  grind

theorem both {m x y u v : R} (hx : bound m x) (hy : bound m y)
    (hu : bound 1 u) (hv : bound 1 v) :
    bound (2*m) (x*(u+v) + y*(u-v)) := by
  have a := combine hx hy hu hv
  have b := combine (neg hx) (neg hy) hu hv
  unfold bound
  grind

def box (m : R) (p : R × R) := bound m p.1 ∧ bound m p.2
def step (p t : R × R) : R × R :=
  (p.1*t.1-p.2*t.2,p.1*t.2+p.2*t.1)

theorem pair {m : R} {p t s : R × R} (hp : box m p) (ht : box 1 t) (hs : box 1 s) :
    box (2*m) (step (step p t) s) := by
  let a := step p t
  have f : bound (2*m) (a.1+a.2) := by
    have := both hp.1 hp.2 ht.1 ht.2
    simp only [a,step,bound] at *
    grind
  have g : bound (2*m) (a.1-a.2) := by
    have := both (neg hp.2) hp.1 ht.1 ht.2
    simp only [a,step,bound] at *
    grind
  have j := both g f hs.1 hs.2
  have k := both f (neg g) hs.1 hs.2
  change box _ (step a s)
  simp only [box,bound,step] at *
  grind

def cap (R : Type) [CommRing R] : Nat → R
  | 0 => 1
  | 1 => 2
  | n+2 => 2*cap R n

def score : List (R × R) → R × R
  | [] => (1,-1)
  | t :: ts => step (score ts) t

theorem limit : ∀ ts : List (R × R), (∀ t ∈ ts, box 1 t) → box (cap R ts.length) (score ts)
  | [], _ => by simp only [score, cap, List.length_nil, box, bound]; grind
  | [t], h => by
    have b := h t (by simp)
    simp only [score, step, cap, List.length_cons, List.length_nil, box, bound] at *
    grind
  | s :: t :: ts, h => by
    simp only [List.length_cons, cap, score]
    exact pair (limit ts (by intros; apply h; simp_all)) (h t (by simp)) (h s (by simp))

omit [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R] in
theorem sharp : ∀ n : Nat, ∃ ts : List (R × R), ts.length = n ∧
    (∀ t ∈ ts, (t.1 = 1 ∨ t.1 = -1) ∧ (t.2 = 1 ∨ t.2 = -1)) ∧
    (score ts).1 = cap R n
  | 0 => by
    refine ⟨[],rfl,by simp,rfl⟩
  | 1 => by
    refine ⟨[(1,1)],rfl,by simp,?_⟩
    simp only [score,step,cap]
    grind
  | n+2 => by
    obtain ⟨ts,hl,sg,sc⟩ := sharp n
    refine ⟨(1,1)::(1,-1)::ts,by simp [hl],?_,?_⟩
    · simp
      exact fun a b h => sg (a,b) h
    · simp only [score,step,cap]
      grind

#print axioms Groups.combine
#print axioms Groups.pair
#print axioms Groups.limit
#print axioms Groups.sharp
end Groups

#print axioms Groups.neg
#print axioms Groups.both
