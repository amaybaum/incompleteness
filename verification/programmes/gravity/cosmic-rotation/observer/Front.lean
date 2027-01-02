/- Nested upper bounds for a signed displacement, scaled plane position.
   Use once per sign before modular reduction. -/
namespace Front
def R (s : Int) := (s+1)/3
def v (m : Int) : Int := if m ≥ 5 then 1 else 0
def w (m : Int) := R (m+4*v m)

structure Bound (m L r x : Int) : Prop where
  cap : x ≤ m
  outer : 0 < r → x ≤ w m
  thin : L < r → x ≤ v m
  blank : 2*L < r → x ≤ 0

theorem table (m : Int) (hm : 0 ≤ m) (top : m ≤ 9) :
    w m ≤ m ∧ R (w m) ≤ v m ∧ R (v m) = 0 := by
  unfold w v R
  split <;> omega

/-- u is the inward major neighbour, o the outward one, s the other four.
    r denotes position relative to the innermost old plane. -/
theorem barrier (m A B r u o s : Int) (hm : 0 ≤ m) (top : m ≤ 9)
    (order : B ≤ A) (pos : 0 ≤ B) (beyond : A+B < r)
    (major : Bound m (A-B) (r-2*A) u)
    (outward : Bound m (A-B) (r+2*A) o)
    (side : s ≤ 4*v m) (gone : 2*A < r → s ≤ 0) :
    Bound m (A-B) (r-(A+B)) (R (u+o+s)) := by
  obtain ⟨h1,h2,h3⟩ := table m hm top
  have ho := outward.blank (by omega)
  have hu := major.cap
  have wide : R (u+o+s) ≤ w m := by
    unfold w R
    omega
  refine ⟨by omega, fun _ => wide, ?_, ?_⟩
  · intro h
    have := major.outer (by omega)
    have := gone (by omega)
    unfold R at *
    omega
  · intro h
    have := major.thin (by omega)
    have := gone (by omega)
    unfold R at *
    omega

theorem sideBound (m A B r δ x : Int) (dist : -(2*B) ≤ δ)
    (beyond : A+B < r) (h : Bound m (A-B) (r+δ) x) :
    x ≤ v m ∧ (2*A < r → x ≤ 0) := by
  exact ⟨h.thin (by omega), fun _ => h.blank (by omega)⟩

/-- The old center is already blank. Applying both signed caps
    prevents any wrap in the candidate next value. -/
theorem noWrap (b q S : Int) (upper : R S ≤ q-1-b) (lower : R (-S) ≤ b) :
    (R (6*b+S)-b)%q - b = R S := by
  unfold R at *
  rw [Int.emod_eq_of_lt (by omega) (by omega)]
  omega

theorem pinned (x s : Int) (low : 6*x-1 ≤ s) (high : s ≤ 6*x+1) :
    R s - x = x := by unfold R; omega

theorem hit (s : Int) : R (3*s-7) = s-2 := by unfold R; omega

#print axioms barrier
#print axioms sideBound
#print axioms noWrap
#print axioms pinned
#print axioms hit
variable {S : Type}

structure Fan (S : Type) where
  down : S → S
  up : S → S
  p : S → S
  q : S → S
  r : S → S
  s : S → S

def total (f : Fan S) (x : S → Int) (z : S) :=
  x (f.down z) + x (f.up z) + (x (f.p z) + x (f.q z) + x (f.r z) + x (f.s z))

structure Geometry (f : Fan S) (h : S → Int) (A B : Int) : Prop where
  order : B ≤ A
  pos : 0 ≤ B
  down : ∀ z, h (f.down z) = h z - 2*A
  up : ∀ z, h (f.up z) = h z + 2*A
  p : ∀ z, h z - 2*B ≤ h (f.p z)
  q : ∀ z, h z - 2*B ≤ h (f.q z)
  r : ∀ z, h z - 2*B ≤ h (f.r z)
  s : ∀ z, h z - 2*B ≤ h (f.s z)

variable {f : Fan S} {h : S → Int} {A B : Int}
theorem advance (G : Geometry f h A B) (x : S → Int) (m c : Int)
    (hm : 0 ≤ m) (top : m ≤ 9)
    (env : ∀ y, Bound m (A-B) (h y-c) (x y)) (z : S) (far : A+B < h z-c) :
    Bound m (A-B) (h z-c-(A+B)) (R (total f x z)) := by
  have side : ∀ y, h z - 2*B ≤ h y → x y ≤ v m ∧ (2*A < h z-c → x y ≤ 0) := by
    intro y hy
    apply sideBound m A B (h z-c) (h y-h z) (x y) (by omega) far
    rw [show h z-c+(h y-h z) = h y-c by omega]
    exact env y
  have a := side _ (G.p z)
  have b := side _ (G.q z)
  have d := side _ (G.r z)
  have e := side _ (G.s z)
  have i := env (f.down z)
  have o := env (f.up z)
  rw [G.down, show h z-2*A-c = h z-c-2*A by omega] at i
  rw [G.up, show h z+2*A-c = h z-c+2*A by omega] at o
  unfold total
  apply barrier m A B (h z-c) _ _ _ hm top G.order G.pos far i o
  · omega
  · intro hh
    have := a.2 hh
    have := b.2 hh
    have := d.2 hh
    have := e.2 hh
    omega

/-- Arrays at indices 0,1 are the two starts at physical ticks -1,0.
    The position h is twice the projected distance. -/
theorem envelope (G : Geometry f h A B) (x : Nat → S → Int) (q b : Int)
    (lo : 0 ≤ b) (hi : b < q) (smallL : b ≤ 9) (smallH : q-1-b ≤ 9)
    (rng : ∀ n z, -b ≤ x n z ∧ x n z ≤ q-1-b)
    (start : ∀ z, 0 < h z → x 0 z = 0 ∧ x 1 z = 0)
    (step : ∀ n z, x (n+2) z =
      (R (6*b+total f (x (n+1)) z)-(b+x n z))%q-b) :
    ∀ n : Nat, ∀ z, (n:Int)*(A+B)+2*(A-B) < h z → x (n+1) z = 0 := by
  have ord := G.order
  have pos := G.pos
  have aux : ∀ n : Nat, ∀ z,
      (A+B < h z-(n:Int)*(A+B) → x n z = 0) ∧
      Bound (q-1-b) (A-B) (h z-(n:Int)*(A+B)) (x (n+1) z) ∧
      Bound b (A-B) (h z-(n:Int)*(A+B)) (-x (n+1) z) := by
    intro n
    induction n with
    | zero =>
      intro z
      have r := rng 1 z
      have i := start z
      simp only [Nat.zero_add, Int.natCast_zero, Int.zero_mul, Int.sub_zero]
      refine ⟨fun hh => (i (by omega)).1, ⟨r.2, ?_, ?_, ?_⟩, ⟨by omega, ?_, ?_, ?_⟩⟩ <;>
        intro hh <;> rw [(i (by omega)).2] <;> (try simp only [w,v,R]) <;> first | omega | split <;> omega
    | succ n ih =>
      intro z
      let c := (n:Int)*(A+B)
      have eq : h z - ((n.succ:Int))*(A+B) = h z-c-(A+B) := by
        dsimp [c]
        rw [Int.add_mul, Int.one_mul]
        omega
      rw [eq]
      by_cases far : A+B < h z-c
      · have a := advance G (x (n+1)) (q-1-b) c (by omega) smallH
            (fun y => (ih y).2.1) z far
        have d := advance G (fun y => -x (n+1) y) b c lo smallL
            (fun y => (ih y).2.2) z far
        have rev : R (total f (fun y => -x (n+1) y) z) = -R (total f (x (n+1)) z) := by
          simp only [R,total]
          omega
        rw [rev] at d
        have dc : R (-total f (x (n+1)) z) ≤ b := by
          have := d.cap
          unfold R at *
          omega
        have old := (ih z).1 far
        rw [step n z, old, Int.add_zero, noWrap _ _ _ a.cap dc]
        refine ⟨?_, a, d⟩
        intro hfar
        have a0 := (ih z).2.1.blank (by change 2*(A-B) < h z-c; omega)
        have d0 := (ih z).2.2.blank (by change 2*(A-B) < h z-c; omega)
        omega
      · have r := rng (n+1+1) z
        refine ⟨?_, ⟨r.2, ?_, ?_, ?_⟩, ⟨by omega, ?_, ?_, ?_⟩⟩ <;> intro hh <;> omega
  intro n z hz
  have r := (aux n z).2.1.blank (by omega)
  have s := (aux n z).2.2.blank (by omega)
  omega

#print axioms envelope
end Front
