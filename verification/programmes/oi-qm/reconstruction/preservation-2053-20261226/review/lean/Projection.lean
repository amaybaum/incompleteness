import Contacts
/- A real cosine kernel suffices to reconstruct every finite table from
   scalar projections. Addition and separation are the only phase hypotheses. -/
open Lean.Grind Std Exclusion
namespace Projection
open AddCommGroup AddCommMonoid OrderedRing
variable {G B R : Type} [AddCommGroup G] [AddCommGroup B] [CommRing R]
variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

structure Phases (p : G → G → B) (c : B → R) : Prop where
  lin : ∀ k a b, p k (a-b) = p k a - p k b
  unit : ∀ k, c (p k 0) = 1
  pair : ∀ k l x, c (p (k+l) x) + c (p (k-l) x) = 2 * c (p k x) * c (p l x)
  sep : ∀ x, x ≠ 0 → ∃ l, c (p l x) ≠ 1

variable {p : G → G → B} {c : B → R} (s : Space G)
theorem off_origin (h : Phases p c) {x : G} (hx : x ≠ 0) :
    tot s.pts (fun k => c (p k x)) = 0 := by
  obtain ⟨l,hl⟩ := h.sep x hx
  let f := fun k => c (p k x)
  have e : tot s.pts (fun k => f (k+l) + f (k+ -l)) =
      tot s.pts (fun k => (2*f l)*f k) := by
    apply congrArg (tot s.pts); funext k
    unfold f
    rw [← sub_eq_add_neg, h.pair]
    grind
  rw [split,shift,shift,scale] at e
  change tot s.pts f = 0
  change f l ≠ 1 at hl
  have z : (f l-1)*(tot s.pts f)=0 := by grind
  have hn : f l-1 ≠ 0 := fun t => hl (sub_eq_zero_iff.mp t)
  apply Classical.byContradiction
  intro ne
  have h1 := sq_pos hn
  have h2 := sq_pos ne
  have h3 := mul_pos h1 h2
  rw [Semiring.pow_two,Semiring.pow_two] at h3
  have v (a b : R) : a*a*(b*b)=a*b*(a*b) := by grind
  rw [v,z,Semiring.zero_mul] at h3
  exact Std.lt_irrefl h3

omit [AddCommGroup G] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem hit {l : List G} {z : G} (nd : l.Nodup) (mem : z ∈ l)
    (f : G → R) (h : ∀ x, x ≠ z → f x = 0) : tot l f = f z := by
  have miss (k : List G) (m : z ∉ k) : tot k f = 0 := by
    induction k with
    | nil => rfl
    | cons a k ih =>
      simp only [List.mem_cons, _root_.not_or] at m
      rw [tot,h a (Ne.symm m.1),ih m.2,zero_add]
  induction l with
  | nil => simp at mem
  | cons a l ih =>
    obtain ⟨na,nn⟩ := List.nodup_cons.mp nd
    rcases List.mem_cons.mp mem with he|he
    · subst a; rw [tot,miss l na,add_zero]
    · have ne : a ≠ z := fun e => na (e ▸ he)
      rw [tot,h a ne,zero_add,ih nn he]

theorem at_origin (h : Phases p c) (u : G → R) (z : G) :
    tot s.pts (fun k => tot s.pts (fun x => u x * c (p k x - p k z))) =
    u z * tot s.pts (fun _ => (1:R)) := by
  simp only [← h.lin]
  rw [swap]
  simp only [scale]
  rw [hit s.nd (s.full z)]
  · simp only [sub_self,h.unit]
  · intro x ne
    rw [off_origin s h (fun a => ne (sub_eq_zero_iff.mp a)), Semiring.mul_zero]

theorem reconstruct (h : Phases p c) (u v : G → R)
    (eq : ∀ k (a : B → R), tot s.pts (fun x => u x * a (p k x)) =
      tot s.pts (fun x => v x * a (p k x))) : u = v := by
  funext z
  have e : u z * tot s.pts (fun _ => (1:R)) = v z * tot s.pts (fun _ => (1:R)) := by
    rw [← at_origin s h,← at_origin s h]
    apply congrArg (tot s.pts); funext k
    exact eq k (fun b => c (b - p k z))
  have pos : 0 < tot s.pts (fun _ => (1:R)) := by
    have nn (l : List G) : 0 ≤ tot l (fun _ => (1:R)) := by
      induction l <;> simp only [tot] <;> grind
    have hh := s.full z
    cases he : s.pts with
    | nil => rw [he] at hh; simp at hh
    | cons a t => have := nn t; rw [tot]; grind
  by_cases lt : u z < v z
  · have := mul_lt_mul_of_pos_right lt pos; grind
  by_cases gt : v z < u z
  · have := mul_lt_mul_of_pos_right gt pos; grind
  grind

def image [DecidableEq B] (p : G → G → B) (u : G → R) (k : G) (y : B) :=
  tot s.pts (fun x => if p k x=y then u x else 0)

variable [DecidableEq B] (t : Space B)
omit [AddCommGroup B] [AddCommGroup G] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem change (p : G → G → B) (u : G → R) (k : G) (a : B → R) :
    tot t.pts (fun y => image s p u k y * a y) = tot s.pts (fun x => u x * a (p k x)) := by
  have g (l : List G) :
      tot t.pts (fun y => tot l (fun x => if p k x=y then u x else 0) * a y) =
      tot l (fun x => u x * a (p k x)) := by
    induction l with
    | nil => simp only [tot,Semiring.zero_mul,ztot]
    | cons x l ih =>
      have dist (a b d : R) : (a+b)*d=a*d+b*d := by grind
      simp only [tot,dist,split,ih]
      rw [hit t.nd (t.full (p k x))]
      · simp
      · intro y ne
        simp only [if_neg (Ne.symm ne), Semiring.zero_mul]
  exact g _

/-- Each setting needs the same fixed companion under both hypotheses.
    The frequency can vary between settings. -/
theorem one_companion (h : Phases p c) (u v : G → R)
    (left : ∀ k, conv t (image s p u k) (image s p u k) =
      conv t (image s p u k) (image s p v k))
    (right : ∀ k, conv t (image s p v k) (image s p u k) =
      conv t (image s p v k) (image s p v k)) : u = v := by
  apply reconstruct s h
  intro k a
  rw [← change s t,← change s t,Contacts.one t _ _ (left k) (right k)]
#print axioms reconstruct
#print axioms one_companion
end Projection
