import MenuBounds

/- One choice of encoders works for every gain pair passing the criterion.
   The choice coin and any subsequent attenuation belong to the reader. -/
namespace GainMenu
open Lean.Grind BinaryRows GainBounds MenuBounds
variable {R : Type} [Field R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

def independent (x y : R) : Row R := ⟨x,y,x*y⟩

theorem independent_valid {x y : R} (hx : Within x 1) (hy : Within y 1) :
    (independent x y).Valid := by
  unfold Within at *
  have h₁ : 0 ≤ 1+x := by grind
  have h₂ : 0 ≤ 1-x := by grind
  have h₃ : 0 ≤ 1+y := by grind
  have h₄ : 0 ≤ 1-y := by grind
  have e₁ := OrderedRing.mul_nonneg h₁ h₃
  have e₂ := OrderedRing.mul_nonneg h₁ h₄
  have e₃ := OrderedRing.mul_nonneg h₂ h₃
  have e₄ := OrderedRing.mul_nonneg h₂ h₄
  simp only [independent, Row.Valid]
  grind

def mix (t : R) (p q : Row R) : Row R :=
  ⟨t*p.fst+(1-t)*q.fst,t*p.snd+(1-t)*q.snd,t*p.pair+(1-t)*q.pair⟩

theorem mix_valid {t : R} {p q : Row R} (ht : InUnit t) (hp : p.Valid) (hq : q.Valid) :
    (mix t p q).Valid := by
  have hpos : 0 ≤ 1-t := by have := ht.2; grind
  have h₁ := OrderedRing.mul_nonneg ht.1 hp.1
  have h₂ := OrderedRing.mul_nonneg ht.1 hp.2.1
  have h₃ := OrderedRing.mul_nonneg ht.1 hp.2.2.1
  have h₄ := OrderedRing.mul_nonneg ht.1 hp.2.2.2
  have e₁ := OrderedRing.mul_nonneg hpos hq.1
  have e₂ := OrderedRing.mul_nonneg hpos hq.2.1
  have e₃ := OrderedRing.mul_nonneg hpos hq.2.2.1
  have e₄ := OrderedRing.mul_nonneg hpos hq.2.2.2
  simp only [mix, Row.Valid]
  grind

theorem coin {x y : R} (hx : 0 ≤ x) (hy : 0 ≤ y) (h : x+y ≤ 1) (s t : Bool) :
    Within (x*sign s + y*sign t) 1 := by
  cases s <;> cases t <;> simp [Within, sign] <;> grind

/-- Given inputs s,t, independently draw binary X with mean a s + rx b t,
    and binary Y with mean ry a s + b t. -/
def encode (rx ry a b : R) : Table R :=
  ⟨⟨0,a,rx*b,0⟩, ⟨0,ry*a,b,0⟩, ⟨a*(ry*a)+rx*b*b,0,0,a*b+rx*b*(ry*a)⟩⟩

theorem encode_valid {rx ry a b : R} (hx : InUnit rx) (hy : InUnit ry) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (h₁ : a+rx*b ≤ 1) (h₂ : b+ry*a ≤ 1) : (encode rx ry a b).Valid := by
  intro s t
  have e : (encode rx ry a b).eval s t =
      independent (a*sign s + rx*b*sign t) (b*sign t + ry*a*sign s) := by
    cases s <;> cases t <;> simp [encode, Table.eval, Column.eval, sign, independent] <;> grind
  rw [e]
  exact independent_valid (coin ha (OrderedRing.mul_nonneg hx.1 hb) h₁ s t)
    (coin hb (OrderedRing.mul_nonneg hy.1 ha) h₂ t s)

/-- Choose X with probability t, Y otherwise. Apply two independent
    binary attenuations with gains c and d to that one selected sign. -/
def reader (t c d : R) : Table R :=
  ⟨⟨0,c*t,c*(1-t),0⟩, ⟨0,d*t,d*(1-t),0⟩, ⟨c*d,0,0,0⟩⟩

theorem signed_unit {c : R} (hc : InUnit c) (x : Bool) : Within (c*sign x) 1 := by
  unfold InUnit at hc
  cases x <;> simp [Within, sign] <;> grind

theorem reader_valid {t c d : R} (ht : InUnit t) (hc : InUnit c) (hd : InUnit d) :
    (reader t c d).Valid := by
  intro x y
  have e : (reader t c d).eval x y = mix t
      (independent (c*sign x) (d*sign x)) (independent (c*sign y) (d*sign y)) := by
    cases x <;> cases y <;> simp [reader, Table.eval, Column.eval, sign, independent, mix] <;> grind
  rw [e]
  exact mix_valid ht (independent_valid (signed_unit hc x) (signed_unit hd x))
    (independent_valid (signed_unit hc y) (signed_unit hd y))

theorem at_score {rx ry a b t c d u v : R}
    (hx : InUnit rx) (hy : InUnit ry) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (h₁ : a+rx*b ≤ 1) (h₂ : b+ry*a ≤ 1)
    (hu : u = c*(t+(1-t)*ry)) (hv : v = d*(1-t+t*rx)) :
    AtScore (encode rx ry a b) (reader t c d) a b u v := by
  refine ⟨encode_valid hx hy ha hb h₁ h₂, ⟨rfl,rfl⟩, rfl, rfl, ?_, ?_, ?_⟩
  all_goals subst u v <;> simp only [encode, reader, through, Column.after, Table.Hidden] <;> grind

/-- Same encoder for all gains. Only t,c,d are chosen after u,v. -/
theorem fixed_encoders {P : R → R → Prop} {rx ry u v : R}
    (hrx : Allows (Swap P) rx) (hry : Allows P ry) (hu : InUnit u) (hv : InUnit v)
    (hP : ∀ a b, P a b → 0 ≤ a ∧ 0 ≤ b) (h : Criterion rx ry u v) :
    ∃ k : Table R, k.Valid ∧ ∀ a b, P a b → AtScore (encode rx ry a b) k a b u v := by
  obtain ⟨t,ht,lt,gt⟩ := h
  obtain ⟨c,hc,ec⟩ := proportion hu.1 lt
  obtain ⟨d,hd,ed⟩ := proportion hv.1 gt
  refine ⟨reader t c d, reader_valid ht hc hd, ?_⟩
  intro a b hab
  exact at_score hrx.1 hry.1 (hP a b hab).1 (hP a b hab).2
    (hrx.2 b a hab) (hry.2 a b hab) ec ed

theorem menu_iff {P : R → R → Prop} {rx ry u v : R}
    (hrx : Greatest (Swap P) rx) (hry : Greatest P ry) (hu : InUnit u) (hv : InUnit v)
    (hP : ∀ a b, P a b → 0 ≤ a ∧ 0 ≤ b) (adv : ∃ a b, P a b ∧ 1 < a+b) :
    Fits P u v ↔ Criterion rx ry u v := by
  refine ⟨necessary hrx hry hu hv hP adv, ?_⟩
  intro h
  obtain ⟨k,hk,H⟩ := fixed_encoders hrx.1 hry.1 hu hv hP h
  exact ⟨k,hk,fun a b hab => ⟨_, H a b hab⟩⟩

end GainMenu
