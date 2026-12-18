import Flight

/-!
# Charging a common decoder to physical contacts

A row has two coordinates. Keeping it asks for the old label and never
asks for the unknown starting payload. The second coordinate is charged
by injectivity of loading at a fixed old label.
-/

namespace Flight
namespace Rig
open Register Count

variable {I X P A T : Type} {V : I → Type} (u : Rig X P A V)

def tab (h : Nat → A × Mask V → Option X) (d : A × Mask V → Option A) :
    Trial (X × P) A A (Mask V) (A → A) where
  tag := u.tag
  cls a := u.law.shape u.f (u.k a)
  want a := u.law.need u.inv (u.k a) (u.off a)
  answer e z := d (z,e)
  keep a _ := u.keeps h a

variable (h : Nat → A × Mask V → Option X) (d : A × Mask V → Option A)

theorem trial_map (a : X × P) (y : A) :
    (u.tab h d).hit a (u.z a y) = u.hit d a y ∧
    (u.tab h d).keep a (u.z a y) = u.keeps h a := by
  change (d (u.z a y,u.tag a) = some (u.law.need u.inv (u.k a) (u.off a) (u.z a y))) =
    (d (u.z a y,u.tag a) = some y) ∧ _
  rw [z,u.law.roundtrip u.f u.inv u.left]
  exact ⟨rfl,rfl⟩

theorem same_attempts (ys : List A) (nd : ys.Nodup) (all : ∀ y, y ∈ ys)
    (a : X × P) (pay : A → A → Nat) :
    tot ys (fun y => pay y (u.z a y)) =
    tot ys (fun z => pay (u.law.need u.inv (u.k a) (u.off a) z) z) :=
  reindex ys nd all _ _ (u.law.roundtrip u.f u.inv u.left _ _)
    (u.law.forward u.f u.inv u.right _ _) pay

noncomputable def score (rows : List (X × P)) (ys : List A) :=
  tot rows fun a => num ys fun y => u.keeps h a ∧ u.hit d a y
noncomputable def missedH (rows : List (X × P)) (ys : List A) :=
  tot rows fun a => num ys fun _ => ¬ u.keeps h a
noncomputable def missedU (rows : List (X × P)) (ys : List A) :=
  tot rows fun a => num ys fun y => ¬ u.hit d a y

theorem scores (rows : List (X × P)) (ys : List A) (nd : ys.Nodup) (all : ∀ y, y ∈ ys) :
    u.score h d rows ys = (u.tab h d).wins rows ys ∧
    u.missedH h rows ys = (u.tab h d).lossH rows ys ∧
    u.missedU d rows ys = (u.tab h d).lossU rows ys := by
  refine ⟨?_,rfl,?_⟩
  · apply congrArg (tot rows)
    funext a
    exact u.same_attempts ys nd all a (fun y z => bit (u.keeps h a ∧ d (z,u.tag a) = some y))
  · apply congrArg (tot rows)
    funext a
    exact u.same_attempts ys nd all a (fun y z => bit (¬ d (z,u.tag a) = some y))

/-- Only a success that includes the two required port tests is charged
against their joint ceiling. A correct late action alone need not qualify. -/
theorem stronger (rows : List (X × P)) (ys : List A) (event : X × P → A → Prop)
    (inc : ∀ a y, event a y → u.keeps h a ∧ u.hit d a y) :
    tot rows (fun a => num ys (event a)) ≤ u.score h d rows ys := by
  apply mono
  intro a _
  apply mono
  intro y _
  by_cases e : event a y
  · rw [yes e, yes (inc a y e)]
    exact Nat.le_refl _
  · rw [no e]
    exact Nat.zero_le _

theorem spread (ys : List A) (nd : ys.Nodup) (all : ∀ y, y ∈ ys)
    {r : Nat} (s : u.law.Sparse u.f ys r) :
    (u.tab h d).separated ys r :=
  fun _ _ _ ne => u.law.spread u.f u.inv u.right ys nd all s _ _ _ _ ne

theorem live_load {a b : X × P}
    (ha : u.keeps h a) (hb : u.keeps h b) (e : u.load a = u.load b) : a = b := by
  have ja := ha 7 (Nat.le_refl _)
  have jb := hb 7 (Nat.le_refl _)
  rw [u.archive_factor e] at ja
  exact u.load_fibre (Option.some.inj (ja.symm.trans jb)) e

theorem live_read (a : X × P) (ha : (u.tab h d).live a) : u.keeps h a :=
  ha.elim (fun _ h => h)

/-- A transcript can be any fixed encoding of the residual influences.
The actual reader need not have either coordinate of this upper relaxation. -/
def covers (v : X × P → T) :=
  ∀ a b, u.w a = u.w b → v a = v b → u.tag a = u.tag b

def trace (a : X × P) := fun i : {i // u.recent i} => u.bank6 (u.load a) i.val

theorem trace_covers : u.covers u.trace :=
  fun _ _ e v => u.view_factor e (fun i hi => congrFun v ⟨i,hi⟩)

theorem constant_covers (nc : ∀ i, ¬ u.recent i) : u.covers (fun _ => ()) :=
  fun _ _ e _ => u.no_return nc e

theorem long_covers (len : ∀ i, 4 ≤ u.route.len i) : u.covers (fun _ => ()) :=
  u.constant_covers (u.long len)

variable (rows : List (X × P)) (nr : rows.Nodup)
  (ws : List (Bank V)) (vs : List T) (ds : List A)
  (v : X × P → T) (cut : u.covers v)
  (cw : ∀ a, u.w a ∈ ws) (cv : ∀ a, v a ∈ vs)
  (cd : ∀ b, u.law.Period u.f b → b ∈ ds)

include nr cut cw cv cd in
theorem band_charge :
    (u.tab h d).cap rows (ws.length * (vs.length * ds.length)) := by
  classical
  intro p allow
  let key (e : Mask V) := ∃ a, p a ∧ u.tag a = e
  let ref (e : Mask V) := if i : key e then u.k i.choose else u.law.o
  let charge (a : X × P) := (u.w a,v a,u.law.sub (u.k a) (ref (u.tag a)))
  rw [← grid_size]
  refine charged rows nr p _ charge ?_ ?_
  · intro a ha
    apply mem_grid (cw a) (cv a)
    have i : key (u.tag a) := ⟨a,ha,rfl⟩
    simp only [ref,dif_pos i]
    exact cd _ (u.law.diff_of_shape u.f (allow.2 _ _ ha i.choose_spec.1 i.choose_spec.2.symm))
  · intro a b ha hb e
    obtain ⟨ew,ep⟩ := Prod.mk.inj e
    obtain ⟨ev,ed⟩ := Prod.mk.inj ep
    change u.law.sub (u.k a) (ref (u.tag a)) = u.law.sub (u.k b) (ref (u.tag b)) at ed
    rw [cut _ _ ew ev] at ed
    have ek : u.k a = u.k b := u.law.cancel _ _ _ ed
    exact u.live_load h (u.live_read h d a (allow.1 a ha))
      (u.live_read h d b (allow.1 b hb)) (Prod.ext ek ew)

include nr cut cw cv cd in
theorem access_loss (ys : List A) (nd : ys.Nodup) (all : ∀ y, y ∈ ys)
    {r gap : Nat} (s : u.law.Sparse u.f ys r) (size : r + gap = ys.length) :
    let c := min (ws.length * (vs.length * ds.length)) rows.length
    u.score h d rows ys * u.score h d rows ys ≤
      rows.length * ys.length * (r * rows.length + gap * c) ∧
    gap * (rows.length - c) * ys.length ≤
      gap * u.missedH h rows ys + 2 * ys.length * u.missedU d rows ys := by
  have cap := u.band_charge h d rows nr ws vs ds v cut cw cv cd
  have sep := u.spread h d ys nd all s
  obtain ⟨a,b,e⟩ := u.scores h d rows ys nd all
  dsimp only
  rw [a,b,e]
  exact ⟨(u.tab h d).joint size sep cap, (u.tab h d).marginal size sep cap⟩

include nr cut cw cv cd in
theorem exact_cost (ret : u.retain h) (rec : u.due d) :
    rows.length ≤ ws.length * (vs.length * ds.length) := by
  have same := (u.exact_receive.mp ⟨d,rec⟩)
  have good : (u.tab h d).band (fun _ => True) := by
    refine ⟨fun a _ => ⟨u.law.o,ret a⟩,?_⟩
    intro a b _ _ eq
    have matchAll : ∀ y, u.law.act u.f (u.k a) (u.off a) y =
        u.law.act u.f (u.k b) (u.off b) y := congrFun (same a b eq)
    exact u.law.shape_of_diff u.f (u.law.period_of_match u.f matchAll)
  have e := u.band_charge h d rows nr ws vs ds v cut cw cv cd _ good
  simpa only [num,yes True.intro,Count.const,Nat.mul_one] using e

end Rig
end Flight

#print axioms Flight.Rig.trial_map
#print axioms Flight.Rig.same_attempts
#print axioms Flight.Rig.scores
#print axioms Flight.Rig.stronger
#print axioms Flight.Rig.spread
#print axioms Flight.Rig.live_load
#print axioms Flight.Rig.live_read
#print axioms Flight.Rig.trace_covers
#print axioms Flight.Rig.constant_covers
#print axioms Flight.Rig.long_covers
#print axioms Flight.Rig.band_charge
#print axioms Flight.Rig.access_loss
#print axioms Flight.Rig.exact_cost
