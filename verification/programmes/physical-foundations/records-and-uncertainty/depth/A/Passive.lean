import Std

/-!
Necessity direction for passive observations on three four-letter carriers.
An abstract relation R relates two complete triples indistinguishable by
every continuation. We require closure under contacts and wire renaming,
and, for each triple, ambiguity of its first hidden bit within R.
The proof does not enumerate permutations. Lean 4.33.0, Std only.
-/
namespace Passive

abbrev BitPair := Bool × Bool
abbrev Cell := Bool × Bool
abbrev Box := Cell × Cell
abbrev Triple := Box × Cell
abbrev Gate := Box → Box
abbrev Family := Gate → Prop
abbrev Rel := Triple → Triple → Prop

def vis (x : Box) : BitPair := (x.1.1,x.2.1)
def hid (x : Box) : BitPair := (x.1.2,x.2.2)
def box (q u : BitPair) : Box := ((q.1,u.1),(q.2,u.2))
def neg (x : Cell) : Cell := (x.1,!x.2)
def flip (x : Box) : Box := (neg x.1, neg x.2)
def Split (G : Family) (q : BitPair) : Prop :=
  ∃ g, G g ∧ ∃ u v, vis (g (box q u)) ≠ vis (g (box q v))

def Inverses (G : Family) : Prop :=
  ∀ g, G g → ∃ h, G h ∧ (∀ x, h (g x) = x) ∧ (∀ x, g (h x) = x)

structure Sound (G : Family) (R : Rel) : Prop where
  obs : ∀ {x y z w}, R (x,z) (y,w) → vis x = vis y
  turn : ∀ {a b c d e f}, R ((a,b),c) ((d,e),f) → R ((b,a),c) ((e,d),f)
  side : ∀ {a b c d e f}, R ((a,b),c) ((d,e),f) → R ((a,c),b) ((d,f),e)
  step : ∀ {x y z w g}, G g → R (x,z) (y,w) → R (g x,z) (g y,w)

def Hidden (R : Rel) : Prop :=
  ∀ x z, ∃ y w, R (x,z) (y,w) ∧ x.1 ≠ y.1

def Linked (R : Rel) (x y : Box) : Prop := ∃ z w, R (x,z) (y,w)
def Sharp (R : Rel) (x : Box) : Prop :=
  ∃ z, ∀ y w, R (x,z) (y,w) → (x.1 = y.1 ↔ x.2 = y.2)

theorem bit_either (a b : Bool) : b = a ∨ b = !a := by
  cases a <;> cases b <;> decide

theorem cell_either (x y : Cell) (h : x.1 = y.1) : y = x ∨ y = neg x := by
  rcases bit_either x.2 y.2 with j|j
  · exact .inl (Prod.ext h.symm j)
  · exact .inr (Prod.ext h.symm j)

theorem neg_ne (x : Cell) : x ≠ neg x := by
  intro h
  have hf := congrArg Prod.snd h
  simp [neg] at hf

theorem bit_covered (a b c : Bool) (h : a ≠ b) : c = a ∨ c = b := by
  cases a <;> cases b <;> cases c <;> simp_all

/-- A bijective gate cannot split just one of the four input profiles. -/
private theorem onto4 (k : BitPair → BitPair) (hi : Function.Injective k) (v : BitPair) :
    ∃ u, k u = v := by
  apply Classical.byContradiction
  intro hn
  have hneq : ∀ u, v ≠ k u := fun u eq => hn ⟨u,eq.symm⟩
  have heq : ∀ x y, k x = k y ↔ x = y := fun _ _ => ⟨fun a => hi a, congrArg k⟩
  let r : List BitPair := [v,k (false,false),k (false,true),k (true,false),k (true,true)]
  let s : List BitPair := [(false,false),(false,true),(true,false),(true,true)]
  have nd : r.Nodup := by simp [r,hneq,heq]
  have sub : r ⊆ s := by
    intro t _
    rcases t with ⟨a,b⟩
    cases a <;> cases b <;> simp [s]
  have bad := nd.length_le_of_subset sub
  exact (by decide : ¬ 5 ≤ 4) bad

variable {G : Family} {R : Rel}

private theorem same_vis (q : BitPair) (no : ¬ Split G q) {g : Gate} (hg : G g)
    (x y : Box) (hx : vis x = q) (hy : vis y = q) : vis (g x) = vis (g y) := by
  apply Classical.byContradiction
  intro h
  apply no
  refine ⟨g,hg,hid x,hid y,?_⟩
  have e₁ : box q (hid x) = x := by rw [← hx]; rfl
  have e₂ : box q (hid y) = y := by rw [← hy]; rfl
  rwa [e₁,e₂]

private theorem back_split (inv : Inverses G) {g : Gate} (hg : G g)
    (x y : Box) (same : vis x = vis y) (diff : vis (g x) ≠ vis (g y)) :
    Split G (vis (g x)) := by
  apply Classical.byContradiction
  intro no
  obtain ⟨h,hh,hg',gh'⟩ := inv g hg
  let q := vis (g x)
  have profile (u : BitPair) : vis (h (box q u)) = vis x := by
    rw [← hg' x]
    exact same_vis q no hh (box q u) (g x) rfl rfl
  let k := fun u => hid (h (box q u))
  have eq (u) : box (vis x) (k u) = h (box q u) := by rw [← profile u]; rfl
  have hi : Function.Injective k := by
    intro a b e
    have he := congrArg (box (vis x)) e
    rw [eq,eq] at he
    have z := congrArg g he
    rw [gh',gh'] at z
    exact congrArg hid z
  obtain ⟨u,hu⟩ := onto4 k hi (hid y)
  have he := eq u
  rw [hu,same] at he
  change y = _ at he
  apply diff
  rw [he,gh']
  rfl

theorem other_split (inv : Inverses G) (q : BitPair) (sq : Split G q) :
    ∃ v, Split G v ∧ v ≠ q := by
  obtain ⟨g,hg,u,v,diff⟩ := sq
  by_cases e : vis (g (box q u)) = q
  · refine ⟨_,back_split inv hg (box q v) (box q u) rfl (Ne.symm diff),?_⟩
    exact fun k => diff (e.trans k.symm)
  · exact ⟨_,back_split inv hg (box q u) (box q v) rfl diff,e⟩

/-- If each output can be reproduced with the first input bit toggled,
    a constant row already forces the entire table to be constant. -/
private theorem no_row (f : Bool → Bool → BitPair)
    (adjust : ∀ a b, ∃ d, f a b = f (!a) d)
    (split : ∃ a b c d, f a b ≠ f c d)
    (u v w : Bool) (same : f u v = f u w) : v = w := by
  apply Classical.byContradiction
  intro h
  have row (b : Bool) : f u b = f u v := by
    rcases bit_covered v w b h with hb|hb
    · rw [hb]
    · rw [hb,same]
  have all (a b : Bool) : f a b = f u v := by
    rcases bit_either u a with ha|ha
    · rw [ha]; exact row b
    · obtain ⟨d,hd⟩ := adjust a b
      rw [ha,Bool.not_not] at hd
      rw [ha]
      exact hd.trans (row d)
  obtain ⟨a,b,c,d,hd⟩ := split
  exact hd ((all a b).trans (all c d).symm)

theorem Hidden.right (sec : Hidden R) (s : Sound G R) (x : Box) (z : Cell) :
    ∃ y w, R (x,z) (y,w) ∧ x.2 ≠ y.2 := by
  obtain ⟨y,w,h,d⟩ := sec (x.2,x.1) z
  exact ⟨(y.2,y.1),w,s.turn h,d⟩

private theorem compares (s : Sound G R) (sec : Hidden R)
    {x y : Box} (active : Split G (vis x)) (link : Linked R x y) :
    x.1 = y.1 ↔ x.2 = y.2 := by
  obtain ⟨g,hg,u,v,d⟩ := active
  let f := fun a b => vis (g (box (vis x) (a,b)))
  have f_split : ∃ a b c e, f a b ≠ f c e := ⟨u.1,u.2,v.1,v.2,d⟩
  have left (a b) : ∃ e, f a b = f (!a) e := by
    let p := box (vis x) (a,b)
    obtain ⟨t,w,h,ne⟩ := sec p (false,false)
    have o := s.obs h
    have e := congrArg Prod.fst o
    have h₁ := (cell_either p.1 t.1 e).resolve_left (Ne.symm ne)
    have h₂ : p.2.1 = t.2.1 := congrArg Prod.snd o
    have eq : t = box (vis x) (!a,t.2.2) := Prod.ext h₁ (Prod.ext h₂.symm rfl)
    refine ⟨t.2.2,?_⟩
    have hr := s.obs (s.step hg h)
    rw [eq] at hr
    exact hr
  have right (a b) : ∃ e, f b a = f e (!a) := by
    let p := box (vis x) (b,a)
    obtain ⟨t,w,h,ne⟩ := Hidden.right sec s p (false,false)
    have o := s.obs h
    have e := congrArg Prod.snd o
    have h₂ := (cell_either p.2 t.2 e).resolve_left (Ne.symm ne)
    have h₁ := congrArg Prod.fst o
    have eq : t = box (vis x) (t.1.2,!a) := Prod.ext (Prod.ext h₁.symm rfl) h₂
    refine ⟨t.1.2,?_⟩
    have hr := s.obs (s.step hg h)
    rw [eq] at hr
    exact hr
  obtain ⟨z,w,h⟩ := link
  have o := s.obs h
  have ey : box (vis x) (hid y) = y := by rw [o]; rfl
  have he : f x.1.2 x.2.2 = f y.1.2 y.2.2 := by
    change vis (g x) = vis (g (box (vis x) (hid y)))
    rw [ey]
    exact s.obs (s.step hg h)
  constructor
  · intro e
    rw [e] at he
    exact Prod.ext (congrArg Prod.snd o) (no_row f left f_split _ _ _ he)
  · intro e
    rw [e] at he
    let ff := fun a b => f b a
    have sd : ∃ a b c e, ff a b ≠ ff c e := ⟨u.2,u.1,v.2,v.1,d⟩
    have hfst := congrArg Prod.fst o
    exact Prod.ext hfst (no_row ff right sd _ _ _ he)

private theorem change_on_sharp (s : Sound G R) {x y : Box} {z w : Cell}
    (sharp : ∀ y' w', R (x,z) (y',w') → (x.1 = y'.1 ↔ x.2 = y'.2))
    (h : R (x,z) (y,w)) (ne : x ≠ y) : y = flip x := by
  have o := s.obs h
  have hf := congrArg Prod.fst o
  have hl := congrArg Prod.snd o
  have eq := sharp y w h
  have n₁ : x.1 ≠ y.1 := fun h₁ => ne (Prod.ext h₁ (eq.mp h₁))
  have n₂ : x.2 ≠ y.2 := fun h₂ => ne (Prod.ext (eq.mpr h₂) h₂)
  exact Prod.ext ((cell_either x.1 y.1 hf).resolve_left (Ne.symm n₁))
    ((cell_either x.2 y.2 hl).resolve_left (Ne.symm n₂))

/-- A single auxiliary that enforces a comparison suffices at this input.
    Ambiguity is used at the *output*. The inverse transports it back. -/
theorem commutes_on_sharp (s : Sound G R) (sec : Hidden R) (inv : Inverses G)
    {x : Box} (sx : Sharp R x) {g : Gate} (hg : G g) :
    g (flip x) = flip (g x) := by
  obtain ⟨z,sharp⟩ := sx
  obtain ⟨k,hk,kg,gk⟩ := inv g hg
  have force (y w) (h : R (g x,z) (y,w)) (ne : g x ≠ y) : y = g (flip x) := by
    have h' := s.step hk h
    rw [kg] at h'
    have d : x ≠ k y := fun e => ne ((congrArg g e).trans (gk y))
    have he := change_on_sharp s sharp h' d
    exact (gk y).symm.trans (congrArg g he)
  obtain ⟨y,w,h,hd⟩ := sec (g x) z
  obtain ⟨y',w',h',hd'⟩ := Hidden.right sec s (g x) z
  have vis1 := congrArg Prod.fst (s.obs h)
  have vis2 := congrArg Prod.snd (s.obs h')
  have e1 := (cell_either (g x).1 y.1 vis1).resolve_left (Ne.symm hd)
  have e2 := (cell_either (g x).2 y'.2 vis2).resolve_left (Ne.symm hd')
  rw [force y w h (fun e => hd (congrArg Prod.fst e))] at e1
  rw [force y' w' h' (fun e => hd' (congrArg Prod.snd e))] at e2
  exact Prod.ext e1 e2

private theorem direct (s : Sound G R) (sec : Hidden R) {x : Box}
    (active : Split G (vis x)) : Sharp R x :=
  ⟨(false,false),fun _ _ h => compares s sec active ⟨_,_,h⟩⟩

private theorem mixed_observe (s : Sound G R) (sec : Hidden R)
    (active : Split G (false,true) ∨ Split G (true,false))
    {x y : Box} {z w : Cell} (h : R (x,z) (y,w)) (d : x.1.1 ≠ x.2.1) :
    x.1 = y.1 ↔ x.2 = y.2 := by
  have cases' : vis x = (false,true) ∨ vis x = (true,false) := by
    unfold vis
    cases h₁ : x.1.1 <;> cases h₂ : x.2.1 <;> simp_all
  have h₁ (sp : Split G (vis x)) := compares s sec sp (show Linked R x y from ⟨z,w,h⟩)
  have h₂ (sp : Split G (x.2.1,x.1.1)) :=
    (compares s sec (x := (x.2,x.1)) (y := (y.2,y.1)) sp ⟨z,w,s.turn h⟩).symm
  rcases cases' with e|e <;> rcases active with b|b
  · exact h₁ (by rw [e]; exact b)
  · apply h₂
    change Split G ((vis x).2,(vis x).1)
    rw [e]; exact b
  · apply h₂
    change Split G ((vis x).2,(vis x).1)
    rw [e]; exact b
  · exact h₁ (by rw [e]; exact b)

private theorem sharp_mixed (s : Sound G R) (sec : Hidden R)
    (active : Split G (false,true) ∨ Split G (true,false)) (x : Box) : Sharp R x := by
  let z : Cell := (!x.1.1,false)
  refine ⟨z,?_⟩
  intro y w h
  by_cases d : x.1.1 = x.2.1
  · have ne : x.1.1 ≠ z.1 := by simp [z]
    have e₁ := mixed_observe s sec active (s.side h) ne
    have e₂ := mixed_observe s sec active (s.side (s.turn h)) (d ▸ ne)
    exact e₁.trans e₂.symm
  · exact mixed_observe s sec active h d

private theorem hom_split (inv : Inverses G) (q : BitPair) (sq : Split G q)
    (none : ¬ (Split G (false,true) ∨ Split G (true,false))) :
    ∀ b, Split G (b,b) := by
  have diag : ∀ r : BitPair, Split G r → r.1 = r.2 := by
    rintro ⟨a,b⟩ h
    cases a <;> cases b
    · rfl
    · exact False.elim (none (.inl h))
    · exact False.elim (none (.inr h))
    · rfl
  obtain ⟨v,sv,d⟩ := other_split inv q sq
  have e₁ := diag q sq
  have e₂ := diag v sv
  have ne : v.1 ≠ q.1 := by
    intro h
    exact d (Prod.ext h (e₂.symm.trans (h.trans e₁)))
  intro b
  rcases bit_covered v.1 q.1 b ne with e|e
  · have eq : (b,b) = v := Prod.ext e (e.trans e₂)
    rwa [eq]
  · have eq : (b,b) = q := Prod.ext e (e.trans e₁)
    rwa [eq]

/-- Choose just one auxiliary in the same visible class as the first site.
    For a suitable hidden input it crosses to the other visible class. -/
private theorem cross (s : Sound G R) (sec : Hidden R) (inv : Inverses G)
    (a : Cell) (aa : Split G (a.1,a.1)) :
    ∃ z g, G g ∧ z.1 = a.1 ∧ vis (g (a,z)) ≠ (a.1,a.1) := by
  let q := (a.1,a.1)
  obtain ⟨g,hg,w,t,diff⟩ := aa
  have choose : ∃ u, vis (g (box q u)) ≠ q := by
    by_cases e : vis (g (box q w)) = q
    · exact ⟨t,fun f => diff (e.trans f.symm)⟩
    · exact ⟨w,e⟩
  obtain ⟨u,hu⟩ := choose
  let p := box q u
  have active : Split G (vis p) := ⟨g,hg,w,t,diff⟩
  rcases cell_either p.1 a rfl with h|h
  · refine ⟨p.2,g,hg,rfl,?_⟩
    have e : (a,p.2) = p := Prod.ext h rfl
    rw [e]; exact hu
  · refine ⟨neg p.2,g,hg,rfl,?_⟩
    have e : (a,neg p.2) = flip p := Prod.ext h rfl
    rw [e,commutes_on_sharp s sec inv (direct s sec active) hg]
    exact hu

private theorem relate_output (s : Sound G R) (sec : Hidden R) (inv : Inverses G)
    {g : Gate} (hg : G g) {p r : Box} {z w : Cell} (hr : R (p,z) (r,w))
    (sp : Split G (vis p)) :
    (p.1 = r.1 ↔ (g p).1 = (g r).1) ∧ (p.1 = r.1 ↔ (g p).2 = (g r).2) := by
  have sc : ∀ y w', R (p,z) (y,w') → (p.1 = y.1 ↔ p.2 = y.2) :=
    fun _ _ h => compares s sec sp ⟨_,_,h⟩
  by_cases eq : p = r
  · rw [eq]; simp
  have e := change_on_sharp s sc hr eq
  rw [e,commutes_on_sharp s sec inv ⟨z,sc⟩ hg]
  exact ⟨iff_of_false (neg_ne p.1) (neg_ne (g p).1),
         iff_of_false (neg_ne p.1) (neg_ne (g p).2)⟩

private theorem sharp_hom (s : Sound G R) (sec : Hidden R) (inv : Inverses G)
    (hom : ∀ b, Split G (b,b)) (x : Box) : Sharp R x := by
  by_cases d : x.1.1 = x.2.1
  · apply direct s sec
    unfold vis
    rw [d]; exact hom _
  obtain ⟨z,g,hg,hz,hu⟩ := cross s sec inv x.1 (hom x.1.1)
  refine ⟨z,?_⟩
  intro y w h
  have hr := s.side h
  have sp : Split G (vis (x.1,z)) := by
    change Split G (x.1.1,z.1)
    rw [hz]; exact hom _
  have out := relate_output s sec inv hg hr sp
  have link := s.step hg hr
  let p := g (x.1,z)
  by_cases e : p.1.1 = x.1.1
  · have h₂ : p.2.1 = x.2.1 :=
      (bit_covered _ _ _ d).resolve_left (fun e₂ => hu (Prod.ext e e₂))
    have active : Split G (p.2.1,x.2.1) := by rw [h₂]; exact hom _
    exact out.2.trans (compares s sec (x := (p.2,x.2)) (y := ((g (y.1,w)).2,y.2)) active ⟨_,_,s.side (s.turn link)⟩)
  · have h₁ : p.1.1 = x.2.1 := (bit_covered _ _ _ d).resolve_left e
    have active : Split G (p.1.1,x.2.1) := by rw [h₁]; exact hom _
    exact out.1.trans (compares s sec (x := (p.1,x.2)) (y := ((g (y.1,w)).1,y.2)) active ⟨_,_,s.side link⟩)

/-- In an inverse-closed family with passive ambiguity on three carriers,
    any visible split forces all contacts to commute with the common flip. -/
theorem active_forces_flip (s : Sound G R) (sec : Hidden R) (inv : Inverses G)
    (active : ∃ q, Split G q) : ∀ g, G g → ∀ x, g (flip x) = flip (g x) := by
  obtain ⟨q,sq⟩ := active
  intro g hg x
  apply commutes_on_sharp s sec inv _ hg
  by_cases mixed : Split G (false,true) ∨ Split G (true,false)
  · exact sharp_mixed s sec mixed x
  · exact sharp_hom s sec inv (hom_split inv q sq mixed) x

/-! Discharge the relation hypotheses for complete passive histories. -/

inductive Step (G : Family) where
  | turn
  | side
  | gate (g : Gate) (hg : G g)

def applyStep : Step G → Triple → Triple
  | .turn, ((a,b),c) => ((b,a),c)
  | .side, ((a,b),c) => ((a,c),b)
  | .gate g _, (p,c) => (g p,c)

abbrev Word (G : Family) := List (Step G)

def run : Word G → Triple → Triple
  | [], x => x
  | e :: es, x => run es (applyStep e x)

def publicView (x : Triple) : BitPair × Bool := (vis x.1,x.2.1)

/-- The entire log includes the initial observation and every later one. -/
def Same : Word G → Triple → Triple → Prop
  | [], x,y => publicView x = publicView y
  | e :: es, x,y => publicView x = publicView y ∧ Same es (applyStep e x) (applyStep e y)

def Ident (G : Family) (x y : Triple) : Prop := ∀ es : Word G, Same es x y

/-- No terminal first carrier can be known from a complete passive transcript.
    Wire renaming allows any terminal carrier to be designated first. -/
def NoKnown (G : Family) : Prop :=
  ∀ (es : Word G) (x : Triple), ∃ y, Same es x y ∧ (run es x).1.1 ≠ (run es y).1.1

private theorem run_append (u v : Word G) (x : Triple) :
    run (u ++ v) x = run v (run u x) := by
  induction u generalizing x with
  | nil => rfl
  | cons e es ih => simp [run,ih]

private theorem segment {u v : Word G} {x y : Triple} (h : Same (u ++ v) x y) :
    Same u x y ∧ Same v (run u x) (run u y) := by
  induction u generalizing x y with
  | nil =>
    change Same v x y at h
    refine ⟨?_,h⟩
    cases v with
    | nil => exact h
    | cons e es => exact h.1
  | cons e es ih =>
    simp only [List.cons_append,Same] at h
    obtain ⟨h₁,h₂⟩ := ih h.2
    exact ⟨⟨h.1,h₁⟩,h₂⟩

private theorem step_undo (inv : Inverses G) (e : Step G) :
    ∃ d : Step G, (∀ x, applyStep d (applyStep e x) = x) ∧
      (∀ x, applyStep e (applyStep d x) = x) := by
  cases e with
  | turn => exact ⟨.turn,fun _ => rfl,fun _ => rfl⟩
  | side => exact ⟨.side,fun _ => rfl,fun _ => rfl⟩
  | gate g hg =>
    obtain ⟨k,hk,kg,gk⟩ := inv g hg
    exact ⟨.gate k hk,fun x => Prod.ext (kg x.1) rfl,fun x => Prod.ext (gk x.1) rfl⟩

theorem undo (inv : Inverses G) (u : Word G) :
    ∃ v : Word G, (∀ x, run v (run u x) = x) ∧ (∀ x, run u (run v x) = x) := by
  induction u with
  | nil => exact ⟨[],fun _ => rfl,fun _ => rfl⟩
  | cons e es ih =>
    obtain ⟨d,de,ed⟩ := step_undo inv e
    obtain ⟨v,vu,uv⟩ := ih
    refine ⟨v ++ [d],?_,?_⟩
    · intro x
      simp [run_append,run,vu,de]
    · intro x
      simp [run_append,run,ed,uv]

private theorem ident_sound (G : Family) : Sound G (Ident G) where
  obs h := congrArg Prod.fst (show publicView _ = publicView _ from h [])
  turn h := fun es => (h (.turn :: es)).2
  side h := fun es => (h (.side :: es)).2
  step hg h := fun es => (h (.gate _ hg :: es)).2

/-- A single finite word separates a fixed start from every distinguishable
    candidate on a finite list. Each test is undone before the next. -/
theorem collect (inv : Inverses G) (x : Triple) (ys : List Triple) :
    ∃ u : Word G, ∀ y ∈ ys, Same u x y → Ident G x y := by
  induction ys with
  | nil => exact ⟨[],by simp⟩
  | cons y rest ih =>
    obtain ⟨v,hv⟩ := ih
    by_cases e : Ident G x y
    · refine ⟨v,?_⟩
      intro z hz same
      rcases List.mem_cons.mp hz with eq|hr
      · exact eq.symm ▸ e
      · exact hv z hr same
    · obtain ⟨u,hu⟩ : ∃ u : Word G, ¬ Same u x y := by
        apply Classical.byContradiction
        intro hn
        apply e
        intro r
        exact Classical.byContradiction (fun k => hn ⟨r,k⟩)
      obtain ⟨t,tu,_⟩ := undo inv u
      refine ⟨u ++ (t ++ v),?_⟩
      intro z hz same
      obtain ⟨first,tail⟩ := segment same
      rcases List.mem_cons.mp hz with eq|hr
      · subst z; exact False.elim (hu first)
      · have last := (segment tail).2
        rw [tu,tu] at last
        exact hv z hr last

private def digits : List Bool := [false,true]
private def alternatives (x : Triple) : List Triple :=
  digits.flatMap fun u => digits.flatMap fun v => digits.map fun w =>
    (((x.1.1.1,u),(x.1.2.1,v)),(x.2.1,w))

private theorem alt_mem (x y : Triple) (h : publicView x = publicView y) :
    y ∈ alternatives x := by
  have b : ∀ u : Bool, u ∈ digits := by intro u; cases u <;> simp [digits]
  have h₁ := congrArg Prod.fst (congrArg Prod.fst h)
  have h₂ := congrArg Prod.snd (congrArg Prod.fst h)
  have h₃ := congrArg Prod.snd h
  refine List.mem_flatMap.mpr ⟨_, b y.1.1.2, List.mem_flatMap.mpr
    ⟨_, b y.1.2.2,List.mem_map.mpr ⟨_, b y.2.2,?_⟩⟩⟩
  exact Prod.ext (Prod.ext (Prod.ext h₁ rfl) (Prod.ext h₂ rfl)) (Prod.ext h₃ rfl)

theorem hidden_of_noKnown (inv : Inverses G) (no : NoKnown G) : Hidden (Ident G) := by
  intro x z
  obtain ⟨u,hu⟩ := collect inv (x,z) (alternatives (x,z))
  obtain ⟨t,tu,_⟩ := undo inv u
  obtain ⟨y,hy,hd⟩ := no (u ++ t) (x,z)
  rw [run_append,run_append,tu,tu] at hd
  have init : publicView (x,z) = publicView y := by
    have h := (segment hy).1
    cases u with
    | nil => exact h
    | cons e es => exact h.1
  exact ⟨y.1,y.2,hu y (alt_mem _ _ init) (segment hy).1,hd⟩

def Autonomous (G : Family) : Prop := ∀ q, ¬ Split G q
def Equivariant (G : Family) : Prop := ∀ g, G g → ∀ x, g (flip x) = flip (g x)

private theorem view_step (aut : Autonomous G) (e : Step G) {x y : Triple}
    (h : publicView x = publicView y) :
    publicView (applyStep e x) = publicView (applyStep e y) := by
  have p := congrArg Prod.fst h
  have a := congrArg Prod.fst p
  have b := congrArg Prod.snd p
  have c := congrArg Prod.snd h
  cases e with
  | turn => exact Prod.ext (Prod.ext b a) c
  | side => exact Prod.ext (Prod.ext a c) b
  | gate g hg =>
    exact Prod.ext (same_vis (vis x.1) (aut _) hg x.1 y.1 rfl p.symm) c

private theorem view_word (aut : Autonomous G) (u : Word G) {x y : Triple}
    (h : publicView x = publicView y) :
    Same u x y ∧ publicView (run u x) = publicView (run u y) := by
  induction u generalizing x y with
  | nil => exact ⟨h,h⟩
  | cons e es ih =>
    obtain ⟨a,b⟩ := ih (view_step aut e h)
    exact ⟨⟨h,a⟩,b⟩

def flipAll (x : Triple) : Triple := (flip x.1,neg x.2)

private theorem flip_step (eq : Equivariant G) (e : Step G) (x : Triple) :
    applyStep e (flipAll x) = flipAll (applyStep e x) := by
  cases e with
  | turn => rfl
  | side => rfl
  | gate g hg => exact Prod.ext (eq g hg x.1) rfl

private theorem flip_word (eq : Equivariant G) (u : Word G) (x : Triple) :
    Same u x (flipAll x) ∧ run u (flipAll x) = flipAll (run u x) := by
  induction u generalizing x with
  | nil => exact ⟨rfl,rfl⟩
  | cons e es ih =>
    simp only [Same,run,flip_step eq]
    exact ⟨⟨rfl,(ih _).1⟩,(ih _).2⟩

private theorem aut_noKnown (inv : Inverses G) (aut : Autonomous G) : NoKnown G := by
  intro u x
  obtain ⟨v,vu,uv⟩ := undo inv u
  refine ⟨run v (flipAll (run u x)),?_,?_⟩
  · have hh := (view_word aut v
      (show publicView (run u x) = publicView (flipAll (run u x)) from rfl)).2
    rw [vu] at hh
    exact (view_word aut u hh).1
  · rw [uv]; exact neg_ne _

private theorem equiv_noKnown (eq : Equivariant G) : NoKnown G := by
  intro u x
  obtain ⟨h₁,h₂⟩ := flip_word eq u x
  refine ⟨flipAll x,h₁,?_⟩
  rw [h₂]
  exact neg_ne _

/-- Exact three-site classification of word-by-word impossibility of a
    known terminal carrier from a complete, freely retained visible history.
    Probabilities and counts of tables are outside this statement. -/
theorem classification (inv : Inverses G) :
    NoKnown G ↔ Autonomous G ∨ Equivariant G := by
  constructor
  · intro no
    by_cases h : ∃ q, Split G q
    · exact .inr (active_forces_flip (ident_sound G) (hidden_of_noKnown inv no) inv h)
    · exact .inl (fun q hq => h ⟨q,hq⟩)
  · rintro (aut|eq)
    · exact aut_noKnown inv aut
    · exact equiv_noKnown eq

#print axioms other_split
#print axioms commutes_on_sharp
#print axioms active_forces_flip
#print axioms undo
#print axioms collect
#print axioms hidden_of_noKnown
#print axioms classification
end Passive
