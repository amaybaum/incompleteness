import Arrays
open Lean.Grind Std T9 T9Mask Join Maximal Assembly
namespace RecordDistribution
variable {R : Type} [Field R]

-- Each selected wire records all three possible values. A skipped wire
-- contributes a single path, with weight unchanged.
def mass : (a : Layout) → Mask a → (Mask a → R) → R
| .empty, _, f => f ()
| .single, m, f =>
   match (m : Mark) with
   | .skip => f Mark.skip
   | .x _ => sum3 fun i => f (Mark.x i)
   | .y _ => sum3 fun i => f (Mark.y i)
| .fork a b, m, f => mass a m.1 fun i => mass b m.2 fun j => f (i,j)

theorem fixed (a : Layout) (d : Mask a) (x y : Vec a) (w : R) :
    mass a d (fun m => keep (meets a m x y) w) = w := by
  induction a generalizing w with
  | empty => rfl
  | single =>
    have e : ∀ u : Z, u=0 ∨ u=1 ∨ u=2 := by decide
    change Mark at d
    change Z at x y
    cases d with
    | skip => rfl
    | x j => rcases e x with rfl|rfl|rfl <;> simp [mass,sum3,meets,Mark.pass,keep] <;> grind
    | y j => rcases e y with rfl|rfl|rfl <;> simp [mass,sum3,meets,Mark.pass,keep] <;> grind
  | fork a b ih jh =>
    simp only [mass,meets,keep_and]
    have aux (i : Mask a) :
        mass b d.2 (fun j => keep (meets a i x.1 y.1) (keep (meets b j x.2 y.2) w)) =
          keep (meets a i x.1 y.1) w := by
      simp only [keep_move (meets a i x.1 y.1)]
      apply jh
    rw [funext aux]
    apply ih

theorem distribute (s : Supply R) (f g : Vec s.layout → Vec s.layout → R) :
    s.total (fun x y => f x y + g x y) = s.total f + s.total g := by
  induction s with
  | leaf w => simp only [Supply.total,sigma,sum3]; grind
  | pair s t ih jh => simp only [Supply.total,jh,ih]

theorem exchange (s : Supply R) (a : Layout) (d : Mask a)
    (f : Mask a → Vec s.layout → Vec s.layout → R) :
    mass a d (fun i => s.total (f i)) =
      s.total (fun x y => mass a d (fun i => f i x y)) := by
  induction a with
  | empty => rfl
  | single =>
    change Mark at d
    cases d <;> simp only [mass,sum3,distribute]
  | fork a b ih jh =>
    simp only [mass]
    have aux (i : Mask a) := jh d.2 (fun j => f (i,j))
    rw [funext aux]
    exact ih d.1 (fun i x y => mass b d.2 fun j => f (i,j) x y)

theorem normalized (s : Supply R) (hs : ∀ w ∈ s.labels, sigma w=1)
    {a : Layout} (p : Split s.layout a) (d : Mask a) :
    mass a d (fibre s a p.G p.H) = 1 := by
  let f := fun m x y => keep (meets a m (p.g x) (p.h y)) (1:R)
  have e : fibre s a p.G p.H = fun m => s.total (f m) := funext (fibre_total s p)
  rw [e,exchange]
  simp only [f,fixed]
  exact s.total_one hs
end RecordDistribution
