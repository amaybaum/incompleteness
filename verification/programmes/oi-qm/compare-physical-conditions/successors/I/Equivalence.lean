import Ranks
namespace Four
open Lean.Grind
variable {R S E C : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

theorem cancel {x y : R} (h : x*y = 0) (hn : y ≠ 0) : x = 0 := by
  apply Classical.byContradiction
  intro hx
  have sx : 0 < x ∨ 0 < -x := by grind
  have sy : 0 < y ∨ 0 < -y := by grind
  rcases sx with s|s <;> rcases sy with t|t <;>
    have ht := OrderedRing.mul_pos s t <;> grind

variable (M : Model R S E C)
/-- Orthogonal axes for a given recorder. The coordinates are centered
    direct probabilities. The contact response is affine in these. -/
structure Axes (o : S) (c : C) (b d : S) : Prop where
  sb : M.sharp b
  sd : M.sharp d
  ab : p M c b = p M c o
  ad : p M c d = p M c o
  ba : M.read (M.ask b) (M.a c) = M.read (M.ask b) o
  bd : M.read (M.ask b) d = M.read (M.ask b) o
  da : M.read (M.ask d) (M.a c) = M.read (M.ask d) o
  db : M.read (M.ask d) b = M.read (M.ask d) o
  linear : ∀ t, ∃ k l n : R, ∀ x, M.j c t x - M.j c t o =
    k*(p M c x - p M c o) + l*(M.read (M.ask b) x - M.read (M.ask b) o) +
    n*(M.read (M.ask d) x - M.read (M.ask d) o)

/-- Explicit upstream obligations, with no assumption about separation
    of joint states. The classification is invoked only after a strong link. -/
structure Upstream (o : S) extends Center M o where
  shape : R4 M → (∃ u v, Plane M u v) ∨ ∀ c, ∃ b d, Axes M o c b d

theorem from_axes {o b d : S} {c : C} (h : Center M o) (A : Axes M o c b d) : R5 M := by
  have mid {a x : S} (ha : M.sharp a)
      (e : M.read (M.ask a) x = M.read (M.ask a) o) : Bias (M.read (M.ask a) x) := by
    have := h.half a ha
    unfold Bias
    grind
  exact ⟨M.a c,b,d,M.exposed c,A.sb,A.sd,mid (M.exposed c) A.ab,
    mid (M.exposed c) A.ad,mid A.sb A.ba,mid A.sb A.bd,mid A.sd A.da,mid A.sd A.db⟩

theorem to_facts {o : S} (h : Upstream M o) (input : Two M ∨ Small M) : R4 M ∧ R5 M := by
  have link : R4 M := by
    rcases input with ⟨c,t,w,l,n,_,h₂⟩ | ⟨c,t,w,l,h₃⟩
    · exact link_of_rank M h₂
    · exact link_of_rank M (pair_of_triple h₃)
  have one := link
  obtain ⟨c,_,_,_⟩ := one
  refine ⟨link,?_⟩
  rcases h.shape link with ⟨u,v,hp⟩|axes
  · rcases input with ⟨k,t,w,l,n,h₃,_⟩ | ⟨k,t,w,l,h₃⟩
    · exact False.elim (dep2 w (hp.direct (M.ask (M.a k))) (hp.direct l) (hp.direct n) h₃)
    · exact False.elim (dep2 w (hp.direct (M.ask (M.a k))) (hp.direct l) (hp.joint k t) h₃)
  · obtain ⟨b,d,A⟩ := axes c
    exact from_axes M h.toCenter A

omit [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem through {f : S → R} {c : C} {k : R} {o : S}
    (hh : ∀ x, f x - f o = k*(p M c x-p M c o)) (s : S) :
    f s = f (M.a c)*p M c s + f (M.b c)*(1-p M c s) := by
  have ha := hh (M.a c)
  have hb := hh (M.b c)
  have hp : p M c (M.a c) = 1 := M.pOne c
  have hn : p M c (M.b c) = 0 := M.pZero c
  rw [hp] at ha
  rw [hn] at hb
  have t := hh s
  grind

theorem off_axis {o b d : S} {c : C} (h : Center M o) (A : Axes M o c b d)
    {s : S} (bad : ¬ Match M c s) :
    ∃ t, M.j c t b ≠ M.j c t o ∨ M.j c t d ≠ M.j c t o := by
  apply Classical.byContradiction
  intro nh
  apply bad
  apply (product_iff M c s).mpr
  intro t
  obtain ⟨k,l,n,lin⟩ := A.linear t
  have jb : M.j c t b = M.j c t o := Classical.byContradiction (fun e => nh ⟨t,.inl e⟩)
  have jd : M.j c t d = M.j c t o := Classical.byContradiction (fun e => nh ⟨t,.inr e⟩)
  have lb := lin b
  have ld := lin d
  rw [jb,A.ab,A.db,h.top b A.sb] at lb
  rw [jd,A.ad,A.bd,h.top d A.sd] at ld
  have hb := h.half b A.sb
  have hd := h.half d A.sd
  have el : l=0 := cancel (y:=1-M.read (M.ask b) o) (by grind) (by grind)
  have en : n=0 := cancel (y:=1-M.read (M.ask d) o) (by grind) (by grind)
  apply through M (k:=k) (o:=o)
  intro x
  have ll := lin x
  rw [el,en] at ll
  grind

theorem independent {f g j : S → R} {o a b d : S}
    (fa : f a ≠ f o) (fb : f b = f o) (fd : f d = f o)
    (gb : g b ≠ g o) (gd : g d = g o) (jd : j d ≠ j o) :
    Rank3 ⟨o,a,b,d⟩ f g j := by
  intro x y z h
  obtain ⟨ha,hb,hd⟩ := h
  dsimp at ha hb hd
  rw [fd,gd] at hd
  have ez : z=0 := cancel (y:=j d-j o) (by grind) (by grind)
  rw [fb,ez] at hb
  have ey : y=0 := cancel (y:=g b-g o) (by grind) (by grind)
  rw [ey,ez] at ha
  exact ⟨cancel (y:=f a-f o) (by grind) (by grind),ey,ez⟩

/-- Both certificates with identical probes, contact, extra setting and
    first direct reading. The reference is the midpoint. -/
def Together :=
  ∃ (c : C) (t : E × E) (w : Probes S) (l n : E),
    Rank3 w (p M c) (M.read l) (M.read n) ∧ Rank3 w (p M c) (M.read l) (M.j c t)

theorem construct {o : S} (h : Upstream M o) (facts : R4 M ∧ R5 M) : Together M := by
  rcases h.shape facts.1 with ⟨u,v,hp⟩|axes
  · obtain ⟨w,f,g,i,r⟩ := rank_balanced M h.toCenter facts.2
    exact False.elim (dep2 w (hp.direct f) (hp.direct g) (hp.direct i) r)
  obtain ⟨c,s,_,bad⟩ := facts.1
  obtain ⟨b,d,A⟩ := axes c
  obtain ⟨t,alter⟩ := off_axis M h.toCenter A bad
  have diff (a : S) (ha : M.sharp a) : M.read (M.ask a) a ≠ M.read (M.ask a) o := by
    have := h.half a ha
    rw [h.top a ha]
    grind
  have f : p M c (M.a c) ≠ p M c o := diff _ (M.exposed c)
  have g := diff _ A.sb
  have i := diff _ A.sd
  rcases alter with e|e
  · exact ⟨c,t,⟨o,M.a c,d,b⟩,M.ask d,M.ask b,
      independent f A.ad A.ab i A.db g, independent f A.ad A.ab i A.db e⟩
  · exact ⟨c,t,⟨o,M.a c,b,d⟩,M.ask b,M.ask d,
      independent f A.ab A.ad g A.bd i, independent f A.ab A.ad g A.bd e⟩

theorem four_preparations {o : S} (h : Upstream M o) : Two M ↔ R4 M ∧ R5 M := by
  refine ⟨fun witness => to_facts M h (.inl witness),?_⟩
  intro facts
  obtain ⟨c,t,w,l,n,hd,hj⟩ := construct M h facts
  exact ⟨c,t,w,l,n,hd,pair_of_triple hj⟩

theorem single_table {o : S} (h : Upstream M o) : Small M ↔ R4 M ∧ R5 M := by
  refine ⟨fun witness => to_facts M h (.inr witness),?_⟩
  intro facts
  obtain ⟨c,t,w,l,_,_,hj⟩ := construct M h facts
  exact ⟨c,t,w,l,hj⟩
end Four
#print axioms Four.construct
#print axioms Four.four_preparations
#print axioms Four.single_table
