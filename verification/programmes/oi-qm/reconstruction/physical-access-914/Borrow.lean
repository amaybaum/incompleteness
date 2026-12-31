import Access

/-!
# A sharp obstruction and a reversible loan

Use the nine-letter shear of Register.Nine. The upper bound is uniform
over all the gates of the rig. The lower controls give the gates themselves.
A seven-read is not copied into the load at eight.
-/

namespace Flight
namespace Loan
open Register Count Contact Shear Nine
local notation "G" => plane ternary
local notation "F" => up ternary sq
local notation "Y" => letters 3

variable {I X P : Type} {V : I → Type}
variable (u : Rig X P A V) (h : Nat → A × Mask V → Option X)
  (d : A × Mask V → Option A) (key : X × P → Mask V)

def gated (a : X × P) (y : A) :=
  u.keeps h a ∧ d (u.z a y, key a) = some y

noncomputable def countAt (rows : List (X × P)) :=
  tot rows fun a => num Y (gated u h d key a)

variable (rows : List (X × P)) (nr : rows.Nodup)
  (shear : ∀ a y, u.z a y = (G).act F (u.k a) (u.off a) y)
  (constKey : ∀ a b, u.w a = u.w b → key a = key b)

/- At fixed W, inject *only* the rows with a live archive into the
nine residuals. Supply arbitrary completions on unused residuals. The
comparison uses G's physical score theorem once for this block. -/
include nr shear constKey in
theorem block_bound (w : Bank V) :
    tot rows (fun a => num Y (fun y => u.w a = w ∧ gated u h d key a y)) ≤ 54 := by
  classical
  let active (k : A) := ∃ a, u.w a = w ∧ u.keeps h a ∧ u.k a = k
  let amount (k : A) := if e : active k then u.off e.choose else (G).o
  let port := if e : ∃ a, u.w a = w then key e.choose else fun _ => none
  let prog : Program A A Unit Unit := ⟨id,fun _ => (),fun _ => (),amount⟩
  let read (_ : Unit) (z : A) := d (z,port)
  have funded (k y : A) : Contact.keeps G F id () () prog readH k y := by
    intro t
    cases t <;> simp [history,run,State.hr,State.rl,ready,Law.left,Law.redo,readH,prog]
  refine Nat.le_trans ?_ (Nine.original_bound prog readH read)
  unfold actual num
  simp only [terminal]
  rw [reorder, reorder Y Y]
  apply mono
  intro y _
  let ok (k : A) := Contact.keeps G F id () () prog readH k y ∧
    d ((G).act F k (amount k) y,port) = some y
  change num rows (fun a => u.w a = w ∧ gated u h d key a y) ≤ num Y ok
  rw [← size_filter Y ok]
  refine charged rows nr _ _ u.k ?_ ?_
  · rintro a ⟨ew,ha,hit⟩
    have existsRow : ∃ b, u.w b = w := ⟨a,ew⟩
    have eq : key a = port := by
      simp only [port,dif_pos existsRow]
      exact constKey a _ (ew.trans existsRow.choose_spec.symm)
    have act : active (u.k a) := ⟨a,ew,ha,rfl⟩
    have eq' : amount (u.k a) = u.off a := by
      simp only [amount,dif_pos act]
      obtain ⟨ew',hb,ek⟩ := act.choose_spec
      exact congrArg u.off (u.live_load h hb ha (Prod.ext ek (ew'.trans ew.symm)))
    apply List.mem_filter.mpr
    refine ⟨Nine.covers _ _, decide_eq_true (show ok (u.k a) from ⟨funded _ _,?_⟩)⟩
    rw [eq',← shear,← eq]
    exact hit
  · rintro a b ⟨ea,ha,_⟩ ⟨eb,hb,_⟩ ek
    exact u.live_load h ha hb (Prod.ext ek (ea.trans eb.symm))

/- Any list of physical mixing payloads covering all starts will do.
This includes a fixed-W key even if it is not observed at either port. -/
include nr shear constKey in
theorem keyed_bound (ws : List (Bank V)) (cover : ∀ a, u.w a ∈ ws) :
    countAt u h d key rows ≤ ws.length * 54 := by
  let part (a : X × P) (w : Bank V) :=
    num Y (fun y => u.w a = w ∧ gated u h d key a y)
  have single (a : X × P) (l : List (Bank V)) (e : u.w a ∈ l) :
      num Y (gated u h d key a) ≤ tot l (part a) := by
    induction l with
    | nil => cases e
    | cons w l ih =>
      rw [cons]
      rcases List.mem_cons.mp e with rfl|m
      · apply Nat.le_add_right_of_le
        simp only [part,true_and,Nat.le_refl]
      · exact Nat.le_add_left_of_le (ih m)
  refine Nat.le_trans (mono (xs := rows) (fun a _ => single a ws (cover a))) ?_
  rw [reorder]
  exact ceiling (fun w _ => block_bound u h d key rows nr shear constKey w)

include nr shear in
theorem deadline_bound (no : ∀ i, ¬ u.recent i)
    (ws : List (Bank V)) (cover : ∀ a, u.w a ∈ ws) :
    u.score h d rows Y ≤ ws.length * 54 :=
  keyed_bound u h d u.tag rows nr shear (fun _ _ => u.no_return no) ws cover

include nr shear in
theorem use_bound (absent : ∀ i, ¬Dock u.route 8 i)
    (ws : List (Bank V)) (cover : ∀ a, u.w a ∈ ws) (act : A × Mask V → A) :
    tot rows (fun a => num Y (fun y => u.keeps h a ∧ u.action act a y = y)) ≤
      ws.length * 54 := by
  let e (a : X × P) := look u.route 8 (u.toR 8) (u.bank a 8)
  have fixed : ∀ a b, u.w a = u.w b → e a = e b :=
    fun a b _ => look_eq _ (fun i h => False.elim (absent i h))
  have bound := keyed_bound u h (fun v => some (act v)) e rows nr shear fixed ws cover
  unfold countAt gated at bound
  simp only [Rig.action,Law.left]
  simp only [Option.some.injEq] at bound
  exact bound

/- Separate services in the same fixed equipment. Only the loaded
policies change. The controlled subtraction needs no prepared payload. -/

variable {B : Type}

def minus (s : Route I) (V : I → Type) (g : Law B) (b : B) : Layer s V 1 B where
  step p := (g.sub p.1 b,p.2)
  back p := (g.add p.1 b,p.2)
  rev _ := Prod.ext (g.redo _ _) rfl
  onto _ := Prod.ext (g.undo _ _) rfl
  idle _ _ _ := rfl
  near _ _ eq w := ⟨congrArg (fun x => g.sub x b) eq,w⟩

def common (m : Rig X P B V) : Rig X P B V :=
  { m with
    pre1 := fun _ => Layer.skip _ _ _ _
    pre2 := fun _ => Layer.skip _ _ _ _
    mix := Layer.skip _ _ _ _
    four := Layer.skip _ _ _ _
    five := Layer.skip _ _ _ _
    six := Layer.skip _ _ _ _
    seven := Layer.skip _ _ _ _
    offset := fun _ => m.law.o }

def cleared (m : Rig X P B V) : Rig X P B V :=
  { common m with pre1 := minus m.route V m.law }

theorem separate_modes [Nonempty X] (m : Rig X P B V) :
    (∃ hr, (common m).retain hr) ∧ (∃ rd, (cleared m).due rd) ∧
    (∀ a, (common m).restored a ∧ (cleared m).restored a) := by
  obtain ⟨r,ok⟩ := read_of_one m.separate
  refine ⟨⟨fun _ v => some (r v.1),?_⟩,⟨fun v => some (m.inv v.1),?_⟩,
    fun _ => ⟨rfl,rfl⟩⟩
  · intro a t _
    have held : (common m).H a t = m.code a.1 := by unfold Rig.H; split <;> rfl
    exact congrArg some ((congrArg r held).trans (ok _))
  · intro a y
    change some (m.inv (m.law.add (m.f (m.law.add y
      (m.law.add (m.code a.1) (m.law.neg (m.code a.1))))) m.law.o)) = some y
    rw [m.law.inv, m.law.zero, m.law.zero, m.left]

/- A signalled stationary policy for the lower bound on every guide. -/

def hold (s : Route I) (start : P → Bank V) (inj : One start)
    (toR : Nat → I → Bool) : Rig A P A V where
  law := G
  code := id
  separate := fun _ _ e => e
  init := start
  distinct := inj
  route := s
  pre1 := fun _ => Layer.skip _ _ _ _
  pre2 := fun _ => Layer.skip _ _ _ _
  mix := Layer.skip _ _ _ _
  four := Layer.skip _ _ _ _
  five := Layer.skip _ _ _ _
  six := Layer.skip _ _ _ _
  seven := Layer.skip _ _ _ _
  f := F
  inv := down ternary sq
  left := down_up ternary sq
  right := up_down ternary sq
  offset := (G).neg
  toR := toR

def keepA (_ : Nat) (v : A × Mask V) := some v.1
def guess (v : A × Mask V) : A := (v.1.1,ternary.sub v.1.2 1)

variable (s : Route I) (start : P → Bank V) (inj : One start) (toR : Nat → I → Bool)

local notation "station" => hold s start inj toR

theorem always_held : (station).retain keepA ∧ (∀ a, (station).restored a) := by
  refine ⟨?_,fun _ => rfl⟩
  intro a t _
  change some ((station).H a t) = some a.1
  unfold Rig.H
  split <;> rfl

theorem same_guess (a : A × P) (y : A) :
    (station).hit (fun v => some (guess v)) a y ↔ (station).action guess a y = y := by
  unfold Rig.action
  rw [Law.left]
  exact Option.some.injEq _ _ |>.to_iff

theorem attainable (p : P) :
    tot Y (fun x => num Y (fun y =>
      (station).keeps keepA (x,p) ∧ (station).hit (fun v => some (guess v)) (x,p) y)) = 54 := by
  have e := Nine.original_witness
  refine Eq.trans ?_ e.1
  unfold actual
  simp only [terminal]
  apply congrArg (tot Y)
  funext x
  apply congrArg (num Y)
  funext y
  exact propext (and_congr
    (iff_of_true ((always_held s start inj toR).1 (x,p)) (e.2 x y)) Iff.rfl)

/- Same ternary cell, placed one tick later on the same guide. -/
abbrev Cell := fun _ : Unit => K
abbrev Device := Rig A K A Cell

def early : Route Unit := ⟨fun _ => 3,fun _ => 1,fun _ => by decide⟩
def late : Route Unit := ⟨fun _ => 3,fun _ => 2,fun _ => by decide⟩
def initial (p : K) : Bank Cell := fun _ => p
theorem initial_inj : One initial := fun _ _ e => congrFun e ()
def wire (_ : Nat) (_ : Unit) := true

def flip (p : A × Bank Cell) : A × Bank Cell := ((p.2 (),p.1.2),initial p.1.1)

theorem twice (p : A × Bank Cell) : flip (flip p) = p :=
  Prod.ext rfl (funext (fun _ => rfl))

def exchange (r : Route Unit) (t : Nat) (atJ : Dock r t ()) : Layer r Cell t A where
  step := flip
  back := flip
  rev := twice
  onto := twice
  idle _ _ notHere := (notHere atJ).elim
  near a b eq w := by
    have e : a = b := Prod.ext eq (funext (fun _ => w () atJ))
    subst b
    exact ⟨rfl, fun _ _ => rfl⟩

def trim (x : A) : A := (ternary.o,ternary.neg x.2)

def loan1 : Device :=
  { hold early initial initial_inj wire with
    pre1 := fun _ => exchange early 1 (by rfl)
    four := exchange early 4 (by rfl)
    offset := trim }

def loan2 : Device :=
  { hold late initial initial_inj wire with
    pre2 := fun _ => exchange late 2 (by rfl)
    five := exchange late 5 (by rfl)
    offset := trim }

def unlock (v : A × Mask Cell) : A :=
  (ternary.sub v.1.1 ((v.2 ()).getD 0), ternary.sub v.1.2 (sq v.1.1))

def via (a : A × K) (y : A) := (G).act F (a.2,a.1.2) (trim a.1) y

theorem word (a : A × K) (y : A) :
    via a y = F (ternary.add y.1 a.2,y.2) := by
  let t := ternary.add y.1 a.2
  refine Prod.ext (ternary.zero _) ?_
  change ternary.sub (ternary.add (ternary.add y.2 a.1.2) (sq t)) a.1.2 =
    ternary.add y.2 (sq t)
  rw [ternary.assoc,ternary.comm a.1.2,← ternary.assoc,ternary.undo]

def delivered (p : K) : Mask Cell := fun _ => some p
def missing : Mask Cell := fun _ => none

theorem both_loans (a : A × K) (y : A) :
    loan1.w a () = a.1.1 ∧ loan2.w a () = a.1.1 ∧
    loan1.k a = (a.2,a.1.2) ∧ loan2.k a = (a.2,a.1.2) ∧
    loan1.j a = a.1 ∧ loan2.j a = a.1 ∧
    loan1.restored a ∧ loan2.restored a ∧
    loan1.keeps keepA a ∧ loan2.keeps keepA a ∧
    loan1.vr a y 7 = (via a y,delivered a.2) ∧
    loan1.vr a y 8 = (via a y,missing) ∧
    loan2.vr a y 7 = (via a y,missing) ∧
    loan2.vr a y 8 = (via a y,delivered a.2) := by
  refine ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,?_,?_,?_,?_,?_,?_⟩
  · intro t _
    change some (loan1.H a t) = some a.1
    unfold Rig.H
    split <;> rfl
  · intro t _
    change some (loan2.H a t) = some a.1
    unfold Rig.H
    split <;> rfl
  all_goals
    refine Prod.ext rfl (funext (fun i => ?_))
    cases i
    simp only [Rig.vr,look]
    split
    · first | rfl | next h => exfalso; revert h; decide
    · first | rfl | next h => exfalso; revert h; decide

theorem opened (p c : K) (y : A) :
    unlock (F (ternary.add y.1 p,y.2),delivered c) = y ↔ p = c := by
  change (ternary.sub (ternary.add y.1 p) c,
    ternary.sub (ternary.add y.2 (sq (ternary.add y.1 p))) (sq (ternary.add y.1 p))) = y ↔ _
  rw [ternary.undo]
  constructor
  · intro e
    have first : ternary.sub (ternary.add y.1 p) c = y.1 := congrArg Prod.fst e
    have eq := ternary.redo (ternary.add y.1 p) c
    rw [first,ternary.comm y.1 c,ternary.comm y.1 p] at eq
    exact ternary.cancel _ _ _ eq.symm
  · intro e
    rw [e,ternary.undo]

/-- Even with the same key rule at both cuts, the *action* uses the
moving bank at eight. No previous view is carried for free. -/
theorem timed (a : A × K) (y : A) :
    loan1.hit (fun v => some (unlock v)) a y ∧
    (loan1.action unlock a y = y ↔ a.2 = 0) ∧
    (loan2.hit (fun v => some (unlock v)) a y ↔ a.2 = 0) ∧
    loan2.action unlock a y = y := by
  obtain ⟨_,_,_,_,_,_,_,_,_,_,v,w,e,f⟩ := both_loans a y
  have ok := (opened a.2 a.2 y).mpr rfl
  have missed : unlock (F (ternary.add y.1 a.2,y.2),missing) = y ↔ a.2 = 0 := opened _ 0 y
  simp only [Rig.hit,Rig.action,Law.left,v,w,e,f,word,Option.some.injEq,ok,missed,
    and_true,iff_self]

theorem phase1_lacks (m : Device) (e : m.route = early) :
    ∀ i, ¬Dock m.route 8 i := by
  intro i
  rw [e]
  exact (by change ¬ (8 % 3 = 1); decide)

theorem phase2_lacks (m : Device) (e : m.route = late) :
    ∀ i, ¬ m.recent i := by
  intro i h
  have bad := h.1
  rw [e] at bad
  exact absurd (show 7 % 3 = 2 from bad) (by decide)

/- Connect the bounds and witnesses on the complete support. -/

def attempts : List (A × K) :=
  (List.finRange 3).flatMap fun p => (Y).map fun x => (x,p)

theorem complete (a : A × K) : a ∈ attempts :=
  List.mem_flatMap.mpr ⟨a.2,List.mem_finRange _,List.mem_map.mpr ⟨a.1,Nine.covers _ _,rfl⟩⟩

theorem distinct_attempts : attempts.Nodup := by
  apply List.pairwise_flatMap.mpr
  constructor
  · intro p _
    exact List.Pairwise.map _ (fun _ _ h eq => h (Prod.mk.inj eq).1) (distinct 3)
  · refine List.Pairwise.imp ?_ (List.nodup_finRange 3)
    intro i j h x hx y hy eq
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp hx
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp hy
    exact h (Prod.mk.inj eq).2

theorem by_start (pay : A × K → Nat) :
    tot attempts pay = tot (List.finRange 3) (fun p => tot Y (fun x => pay (x,p))) := by
  unfold attempts
  generalize List.finRange 3 = ps
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    rw [List.flatMap_cons, cons, ← ih]
    simp only [tot,List.map_append,List.sum_append,List.map_map,Function.comp_def]

theorem all_pairs : attempts.length * (Y).length = 243 := by
  have e := by_start (fun _ => 1)
  simp only [Count.const,Nat.mul_one,List.length_finRange,Nine.size] at e
  rw [Nine.size,e]

def pool := (List.finRange 3).map initial

theorem pool_covers (w : Bank Cell) : w ∈ pool :=
  List.mem_map.mpr ⟨w (),List.mem_finRange _,funext (fun _ => rfl)⟩

variable (m : Device)

def usesShear := ∀ a y, m.z a y = (G).act F (m.k a) (m.off a) y

variable (hr : Nat → A × Mask Cell → Option A) (rd : A × Mask Cell → Option A)
  (act : A × Mask Cell → A)

noncomputable def loadScore :=
  tot attempts fun a => num Y fun y => m.keeps hr a ∧ m.action act a y = y

noncomputable def together :=
  tot attempts fun a => num Y fun y =>
    (m.keeps hr a ∧ m.hit rd a y) ∧ m.action act a y = y ∧ m.restored a

theorem late_ceiling (law : usesShear m) (e : m.route = late) :
    m.score hr rd attempts Y ≤ 162 :=
  deadline_bound m hr rd attempts distinct_attempts law (phase2_lacks m e)
    pool (fun _ => pool_covers _)

theorem early_ceiling (law : usesShear m) (e : m.route = early) :
    loadScore m hr act ≤ 162 :=
  use_bound m hr attempts distinct_attempts law (phase1_lacks m e)
    pool (fun _ => pool_covers _) act

theorem common_ceiling (law : usesShear m) (e : m.route = early ∨ m.route = late) :
    together m hr rd act ≤ 162 := by
  rcases e with e|e
  · refine Nat.le_trans ?_ (early_ceiling m hr act law e)
    apply mono
    intro a _
    apply mono
    intro y _
    by_cases g : m.keeps hr a ∧ m.action act a y = y
    · rw [yes g]
      exact bit_le _
    · rw [no g,no (show ¬ ((m.keeps hr a ∧ m.hit rd a y) ∧ m.action act a y = y ∧
          m.restored a) from fun r => g ⟨r.1.1,r.2.1⟩)]
      exact Nat.le_refl _
  · refine Nat.le_trans ?_ (late_ceiling m hr rd law e)
    exact m.stronger hr rd attempts Y _ (fun _ _ e => e.1)

theorem sharp (r : Route Unit) :
    let fixed := hold r initial initial_inj wire
    usesShear fixed ∧ fixed.route = r ∧
    fixed.retain keepA ∧ (∀ a, fixed.restored a) ∧
    together fixed keepA (fun v => some (guess v)) guess = 162 := by
  let b := hold r initial initial_inj wire
  have a := always_held r initial initial_inj wire
  refine ⟨fun _ _ => rfl,rfl,a.1,a.2,?_⟩
  unfold together
  rw [by_start]
  have each (p : K) :
      tot Y (fun x => num Y (fun y => (b.keeps keepA (x,p) ∧
        b.hit (fun v => some (guess v)) (x,p) y) ∧ b.action guess (x,p) y = y ∧
        b.restored (x,p))) = 54 := by
    refine Eq.trans ?_ (attainable r initial initial_inj wire p)
    apply congrArg (tot Y)
    funext x
    apply congrArg (num Y)
    funext y
    exact propext ⟨fun h => h.1,fun h => ⟨h,
      (same_guess r initial initial_inj wire (x,p) y).mp h.2,a.2 _⟩⟩
  change tot (List.finRange 3) (fun p => tot Y (fun x => num Y (fun y =>
    (b.keeps keepA (x,p) ∧ b.hit (fun v => some (guess v)) (x,p) y) ∧
    b.action guess (x,p) y = y ∧ b.restored (x,p)))) = 162
  rw [funext each,Count.const,List.length_finRange]

/- Perfect service with a key tightens the ceiling without the key.
The proof needs no assumption that the cell was restored. -/

theorem full {T : Type} (l : List T) (ex : ∀ x, x ∈ l) (nd : l.Nodup)
    (f : T → T) (inj : One f) (t : T) : ∃ x, f x = t := by
  apply Classical.byContradiction
  intro miss
  have no : t ∉ l.map f := by
    intro e
    obtain ⟨x,_,h⟩ := List.mem_map.mp e
    exact miss ⟨x,h⟩
  have nd' : (t :: l.map f).Nodup :=
    List.nodup_cons.mpr ⟨no,List.Pairwise.map _ (fun _ _ ne eq => ne (inj eq)) nd⟩
  have bad := nd'.length_le_of_subset (show t :: l.map f ⊆ l from fun _ _ => ex _)
  simp only [List.length_cons,List.length_map] at bad
  omega

def lastCell (a : A × K) := m.bank7 (m.load a) ()

def fixedAtKey := ∀ a b, lastCell m a = lastCell m b → m.z a = m.z b

theorem by_read (success : m.due rd) : fixedAtKey m := by
  intro a b eq
  apply m.exact_receive.mp ⟨rd,success⟩
  exact look_eq _ (fun _ _ => eq)

theorem by_action (success : ∀ a y, m.action act a y = y) : fixedAtKey m := by
  intro a b eq
  funext y
  let t := m.law.need m.inv (m.k a) (m.off a) (m.z b y)
  have k : m.z a t = m.z b y := m.law.forward m.f m.inv m.right _ _ _
  have views : m.vr a t 8 = m.vr b y 8 := Prod.ext k (look_eq _ (fun _ _ => eq))
  have e : t = y := (success a t).symm.trans
    ((congrArg (fun v => m.law.add m.law.o (act v)) views).trans (success b y))
  exact e ▸ k

theorem archive_only (ok : m.retain hr) (empty : ¬ Dock m.route 6 ()) :
    ∀ a b : A × K, a.1 = b.1 → m.j a = m.j b := by
  have read (a b : A × K) (e : m.j a = m.j b) : a.1 = b.1 := by
    have v : m.vh a 6 = m.vh b 6 :=
      Prod.ext e (look_eq _ (fun _ late => False.elim (empty late)))
    have p := ok a 6 (by decide)
    rw [v,ok b 6 (by decide)] at p
    exact (Option.some.inj p).symm
  intro a b same
  obtain ⟨x,hx⟩ := full Y (Nine.covers _) (distinct _)
    (fun t => m.j (t,b.2)) (fun _ _ e => read _ _ e) (m.j a)
  have xb : x = b.1 := (show x = a.1 from read _ _ hx).trans same
  rw [← hx,xb]

theorem class_for_cell (law : usesShear m) (paid : fixedAtKey m) (a b : A × K)
    (e : lastCell m a = lastCell m b) : (m.k a).1 = (m.k b).1 := by
  have eq : ∀ y, (G).act F (m.k a) (m.off a) y = (G).act F (m.k b) (m.off b) y :=
    fun y => (law a y).symm.trans ((congrFun (paid a b e) y).trans (law b y))
  have step := only_vertical ternary sq shifts ⟨1,by change (1 : Fin 3) ≠ 0; omega⟩
    ((G).period_of_match F eq)
  change ternary.sub (m.k a).1 (m.k b).1 = ternary.o at step
  rw [← ternary.redo (m.k a).1 (m.k b).1,step,ternary.left]

theorem cell_for_class (ok : m.retain hr) (law : usesShear m) (paid : fixedAtKey m) :
    ∀ a b, (m.k a).1 = (m.k b).1 → lastCell m a = lastCell m b := by
  let put (a : A × K) := (m.k a,m.w a ())
  have inj : One put := by
    intro a b eq
    exact m.live_load hr (ok a) (ok b)
      (Prod.ext (Prod.mk.inj eq).1 (funext (fun _ => (Prod.mk.inj eq).2)))
  have take (i : K) := full attempts complete distinct_attempts put inj ((i,0),0)
  let pick (i : K) := (take i).choose
  have first (i : K) : (m.k (pick i)).1 = i :=
    (Prod.mk.inj (Prod.mk.inj (take i).choose_spec).1).1
  let phi (i : K) := lastCell m (pick i)
  have distinctKey : One phi := by
    intro i j eq
    exact (first i).symm.trans ((class_for_cell m law paid _ _ eq).trans (first j))
  have inv (a : A × K) : lastCell m a = phi (m.k a).1 := by
    obtain ⟨i,ei⟩ := full _ List.mem_finRange (List.nodup_finRange 3) phi distinctKey
      (lastCell m a)
    have eq := class_for_cell m law paid (pick i) a ei
    rw [first] at eq
    rw [← eq]
    exact ei.symm
  intro a b e
  rw [inv a,inv b,e]

theorem column_inj (ok : m.retain hr) (law : usesShear m) (paid : fixedAtKey m)
    (empty : ¬ Dock m.route 6 ()) (a b : A × K) (y : A)
    (old : a.1 = b.1) (z : m.z a y = m.z b y) : a = b := by
  have off : m.off a = m.off b := congrArg (fun x => m.offset (m.code x)) old
  unfold Rig.z Law.act at z
  rw [off] at z
  have eq := congrArg m.inv (m.law.cancel _ _ _ z)
  rw [m.left,m.left,m.law.comm y,m.law.comm y] at eq
  have ek : m.k a = m.k b := m.law.cancel _ _ _ eq
  have ec := cell_for_class m hr ok law paid a b (congrArg Prod.fst ek)
  have eb : m.bank7 (m.load a) = m.bank7 (m.load b) := funext (fun _ => ec)
  have out : m.post (m.load a) = m.post (m.load b) :=
    Prod.ext (archive_only m hr ok empty a b old) (m.six.aux_inj (m.seven.aux_inj eb))
  exact m.load_fibre old (m.four.inj (m.five.inj out))

/-- At fixed old label the same offered value cannot yield the same
correct answer on two distinct starts. Grant even the old label for
the counting step. The decoder here takes only the delivered word. -/
theorem unassisted (ok : m.retain hr) (law : usesShear m) (paid : fixedAtKey m)
    (empty : ¬ Dock m.route 6 ()) (read : A → Option A) :
    tot attempts (fun a => num Y (fun y => read (m.z a y) = some y)) ≤ 81 := by
  let back (a : A × K) := m.law.need m.inv (m.k a) (m.off a)
  have row (a : A × K) :
      num Y (fun y => read (m.z a y) = some y) =
      num Y (fun z => read z = some (back a z)) :=
    m.same_attempts Y (distinct 3) (Nine.covers 3) a (fun y z => bit (read z = some y))
  rw [funext row]
  unfold num
  rw [reorder]
  have one (z : A) :
      num attempts (fun a => read z = some (back a z)) ≤ (Y).length := by
    refine charged _ distinct_attempts _ _ Prod.fst (fun _ _ => Nine.covers _ _) ?_
    intro a b ea eb ex
    have ey : back a z = back b z := Option.some.inj (ea.symm.trans eb)
    apply column_inj m hr ok law paid empty a b (back a z) ex
    have undo (a : A × K) : m.z a (back a z) = z := m.law.forward _ _ m.right _ _ _
    rw [undo a,ey,undo b]
  have h := ceiling (xs := Y) (f := fun z => num attempts
    (fun a => read z = some (back a z))) (fun z _ => one z)
  rw [Nine.size] at h
  exact h

theorem early_price (e : m.route = early) (ok : m.retain hr) (law : usesShear m)
    (success : m.due rd) :
    tot attempts (fun a => num Y (fun y => m.action act a y = y)) ≤ 81 := by
  have no6 : ¬ Dock m.route 6 () := by rw [e]; change ¬ (6 % 3 = 1); decide
  have absent (a : A × K) (y : A) : m.vr a y 8 = (m.z a y,missing) := by
    refine Prod.ext rfl (funext fun i => ?_)
    simp only [Rig.vr,look]
    exact if_neg (fun w => phase1_lacks m e i w.1)
  have b := unassisted m hr ok law (by_read m rd success) no6
    (fun z => some (act (z,missing)))
  simp only [Rig.action,Law.left,absent]
  simp only [Option.some.injEq] at b
  exact b

theorem late_price (e : m.route = late) (ok : m.retain hr) (law : usesShear m)
    (success : ∀ a y, m.action act a y = y) :
    tot attempts (fun a => num Y (fun y => m.hit rd a y)) ≤ 81 := by
  have no6 : ¬ Dock m.route 6 () := by rw [e]; change ¬ (6 % 3 = 2); decide
  have no7 : ∀ i, ¬ Dock m.route 7 i := by
    intro i
    rw [e]
    change ¬ (7 % 3 = 2)
    decide
  have absent (a : A × K) (y : A) : m.vr a y 7 = (m.z a y,missing) := by
    refine Prod.ext rfl (funext fun i => ?_)
    simp only [Rig.vr,look]
    exact if_neg (fun w => no7 i w.1)
  simp only [Rig.hit,absent]
  exact unassisted m hr ok law (by_action m act success) no6 (fun z => rd (z,missing))

/- Exact necessity for full unknown stock. Freeze the slow visitors at
one value. The entire freedom of the recent visitors is charged. This
gives divisibility, even when the plain capacity inequality has slack. -/

namespace Slice
variable {T R : Type}

theorem nd_grid (bs : List B) (ts : List T) (rs : List R)
    (nb : bs.Nodup) (nt : ts.Nodup) (nr : rs.Nodup) : (grid bs ts rs).Nodup := by
  apply List.pairwise_flatMap.mpr
  constructor
  · intro b _
    apply List.pairwise_flatMap.mpr
    constructor
    · intro t _
      exact List.Pairwise.map _ (fun _ _ h e => h (Prod.mk.inj (Prod.mk.inj e).2).2) nr
    · refine List.Pairwise.imp ?_ nt
      intro i j h a ha c hc eq
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp ha
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp hc
      exact h (Prod.mk.inj (Prod.mk.inj eq).2).1
  · refine List.Pairwise.imp ?_ nb
    intro i j h a ha c hc eq
    obtain ⟨_,_,ea⟩ := List.mem_flatMap.mp ha
    obtain ⟨_,_,ec⟩ := List.mem_flatMap.mp hc
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp ea
    obtain ⟨_,_,rfl⟩ := List.mem_map.mp ec
    exact h (Prod.mk.inj eq).1

theorem sum_grid (bs : List B) (ts : List T) (rs : List R) (fn : B × T × R → Nat) :
    tot (grid bs ts rs) fn =
      tot bs (fun b => tot ts (fun t => tot rs (fun r => fn (b,t,r)))) := by
  have part (b : B) : tot (ts.flatMap fun t => rs.map fun r => (b,t,r)) fn =
      tot ts (fun t => tot rs (fun r => fn (b,t,r))) := by
    induction ts with
    | nil => rfl
    | cons t l ih =>
      rw [List.flatMap_cons, cons, ← ih]
      simp only [tot,List.map_append,List.sum_append,List.map_map,Function.comp_def]
  unfold grid
  induction bs with
  | nil => rfl
  | cons b l ih =>
    rw [List.flatMap_cons,cons,← ih,← part]
    simp only [tot,List.map_append,List.sum_append]

/-- Slice a permutation into equal-sized groups at input and output. -/
theorem balance (bs : List B) (ts : List T) (rs : List R)
    (nb : bs.Nodup) (nt : ts.Nodup) (nr : rs.Nodup)
    (cb : ∀ b, b ∈ bs) (ct : ∀ t, t ∈ ts) (cr : ∀ r, r ∈ rs) (nz : 0 < rs.length)
    (move : B × T × R → B × T × R) (inj : One move) (p : B → Prop) (q : T → Prop)
    (align : ∀ a, p a.1 ↔ q (move a).2.1) :
    bs.length ∣ num bs p * ts.length := by
  let l := grid bs ts rs
  have nd : l.Nodup := nd_grid _ _ _ nb nt nr
  have ex : ∀ a, a ∈ l := fun _ => mem_grid (cb _) (ct _) (cr _)
  have nd' : (l.map move).Nodup :=
    List.Pairwise.map _ (fun _ _ ne e => ne (inj e)) nd
  have perm := (List.perm_ext_iff_of_nodup nd' nd).mpr (fun a => by
    obtain ⟨x,hx⟩ := full l ex nd move inj a
    exact ⟨fun _ => ex _,fun _ => List.mem_map.mpr ⟨x,ex _,hx⟩⟩)
  have eq : tot l (fun a => bit (p a.1)) = tot l (fun a => bit (q a.2.1)) := by
    have shift := (perm.map (fun a => bit (q a.2.1))).sum_nat
    rw [List.map_map] at shift
    refine Eq.trans ?_ shift
    apply congrArg (tot l)
    exact funext (fun a => congrArg bit (propext (align a)))
  unfold l at eq
  rw [sum_grid,sum_grid] at eq
  simp only [Count.const,scale] at eq
  refine ⟨num ts q, Nat.eq_of_mul_eq_mul_right nz ?_⟩
  unfold num
  exact Eq.trans (by ac_rfl) (eq.trans (by ac_rfl))

variable (r : Rig B (Bank V) B V)
abbrev Quick := (i : {i // r.recent i}) → V i.val
abbrev Other := (i : {i // ¬ Dock r.route 7 i}) → V i.val

def firstGroup (w : Bank V) : Quick r := fun i => w i.val
def elsewhere (w : Bank V) : Other r := fun i => w i.val

variable (w₀ : Bank V)
open Classical in
noncomputable def fill (q : Quick r) (e : Other r) : Bank V :=
  fun i => if h : r.recent i then q ⟨i,h⟩ else
    if n : ¬Dock r.route 7 i then e ⟨i,n⟩ else w₀ i

theorem parts (q : Quick r) (e : Other r) :
    firstGroup r (fill r w₀ q e) = q ∧ elsewhere r (fill r w₀ q e) = e := by
  constructor
  · funext i
    simp only [firstGroup,fill,dif_pos i.property]
  · funext i
    have slow : ¬r.recent i.val := fun h => i.property h.1
    simp only [elsewhere,fill,dif_neg slow,dif_pos i.property]

noncomputable def sourceAt (a : B × Quick r × Other r) := (a.1, fill r w₀ a.2.1 a.2.2)
noncomputable def passed (a : B × Quick r × Other r) :=
  let l := sourceAt r w₀ a
  ((r.post l).1, firstGroup r (r.bank6 l), elsewhere r (r.bank6 l))

theorem slow_at (a : B × Quick r × Other r) (i : I) (d : Dock r.route 7 i)
    (h : ¬ r.recent i) : r.bank6 (sourceAt r w₀ a) i = w₀ i := by
  have h4 : ¬ Dock r.route 4 i := fun e => h ⟨d,Or.inl e⟩
  have h5 : ¬ Dock r.route 5 i := fun e => h ⟨d,Or.inr (Or.inl e)⟩
  have h6 : ¬ Dock r.route 6 i := fun e => h ⟨d,Or.inr (Or.inr e)⟩
  unfold Rig.bank6 Layer.aux Rig.post
  rw [r.six.idle _ _ h6,r.five.idle _ _ h5,r.four.idle _ _ h4]
  simp only [sourceAt,fill,dif_neg h,dif_neg (show ¬¬Dock r.route 7 i from fun e => e d)]

theorem port (a b : B × Quick r × Other r)
    (same : (passed r w₀ a).2.1 = (passed r w₀ b).2.1)
    (i : I) (d : Dock r.route 7 i) :
    r.bank6 (sourceAt r w₀ a) i = r.bank6 (sourceAt r w₀ b) i := by
  by_cases h : r.recent i
  · exact congrFun same ⟨i,h⟩
  rw [slow_at r w₀ a i d h,slow_at r w₀ b i d h]

theorem passes : One (passed r w₀) := by
  intro a b e
  obtain ⟨eq,tail⟩ := Prod.mk.inj e
  obtain ⟨fast,rest⟩ := Prod.mk.inj tail
  have bank : r.bank6 (sourceAt r w₀ a) = r.bank6 (sourceAt r w₀ b) := by
    funext i
    by_cases d : Dock r.route 7 i
    · exact port r w₀ a b fast i d
    · exact congrFun rest ⟨i,d⟩
  have same : r.post (sourceAt r w₀ a) = r.post (sourceAt r w₀ b) :=
    Prod.ext eq (r.six.aux_inj bank)
  have z : sourceAt r w₀ a = sourceAt r w₀ b := r.four.inj (r.five.inj same)
  obtain ⟨head,cell⟩ := Prod.mk.inj z
  have ta := congrArg (firstGroup r) cell
  have tb := congrArg (elsewhere r) cell
  rw [(parts _ _ _ _).1,(parts _ _ _ _).1] at ta
  rw [(parts _ _ _ _).2,(parts _ _ _ _).2] at tb
  exact Prod.ext head (Prod.ext ta tb)

/-- On full product support, perfect service forces the full group
size to divide the period count times the recent visitor capacity.
The finite presentations are arbitrary complete lists without repeats.
The conclusion does not assume restoration or an assigned split. -/
theorem divides (defaultBank : Bank V) (bs : List B) (ts : List (Quick r)) (rs : List (Other r))
    (nb : bs.Nodup) (nt : ts.Nodup) (nr : rs.Nodup)
    (cb : ∀ b, b ∈ bs) (ct : ∀ t, t ∈ ts) (cr : ∀ z, z ∈ rs)
    (allRows : List (B × Bank V)) (ex : ∀ a, a ∈ allRows) (nd : allRows.Nodup)
    (old : ∃ hr, r.retain hr) (new : ∃ rd, r.due rd) :
    bs.length ∣ num bs (r.law.Period r.f) * ts.length := by
  obtain ⟨hr,ok⟩ := old
  have covers (a : B × Quick r × Other r) :=
    full allRows ex nd r.load (fun i j e => r.live_load hr (ok i) (ok j) e)
      (sourceAt r defaultBank a)
  let pos := passed r defaultBank
  have same (a b : B × Quick r × Other r) (key : (pos a).2.1 = (pos b).2.1) :
      r.law.shape r.f a.1 = r.law.shape r.f b.1 := by
    obtain ⟨i,hi⟩ := covers a
    obtain ⟨j,hj⟩ := covers b
    have view : r.tag i = r.tag j := by
      unfold Rig.tag Rig.bank7
      rw [hi,hj]
      exact look_eq _ (r.seven.near ((),r.bank6 (sourceAt r defaultBank a))
        ((),r.bank6 (sourceAt r defaultBank b)) rfl (port r defaultBank a b key)).2
    have eq := r.exact_receive.mp new i j view
    have p := r.law.shape_of_diff r.f (r.law.period_of_match r.f
      (k := r.k i) (l := r.k j) (u := r.off i) (v := r.off j) (congrFun eq))
    exact (congrArg (r.law.shape r.f) (show r.k i = a.1 from congrArg Prod.fst hi)).symm.trans
      (p.trans (congrArg (r.law.shape r.f) (show r.k j = b.1 from congrArg Prod.fst hj)))
  have period (x : B) : r.law.Period r.f x ↔
      r.law.shape r.f x = r.law.shape r.f r.law.o := by
    have e := r.law.inv r.law.o
    rw [r.law.left] at e
    have sub : r.law.sub x r.law.o = x := by rw [Law.sub,e,r.law.zero]
    constructor
    · intro h
      apply r.law.shape_of_diff
      rw [sub]
      exact h
    · intro h
      have p := r.law.diff_of_shape r.f h
      rw [sub] at p
      exact p
  let okTag (t : Quick r) := ∃ a, (pos a).2.1 = t ∧ r.law.Period r.f a.1
  have nz := List.length_pos_of_mem (cr (elsewhere r defaultBank))
  refine balance bs ts rs nb nt nr cb ct cr nz pos (passes _ _) _ okTag ?_
  intro a
  refine ⟨fun h => ⟨a,rfl,h⟩,?_⟩
  rintro ⟨b,kb,hb⟩
  exact (period _).mpr ((same b a kb).symm.trans ((period _).mp hb))

end Slice
end Loan
end Flight

#print axioms Flight.Loan.block_bound
#print axioms Flight.Loan.keyed_bound
#print axioms Flight.Loan.deadline_bound
#print axioms Flight.Loan.use_bound
#print axioms Flight.Loan.separate_modes
#print axioms Flight.Loan.always_held
#print axioms Flight.Loan.same_guess
#print axioms Flight.Loan.attainable
#print axioms Flight.Loan.initial_inj
#print axioms Flight.Loan.twice
#print axioms Flight.Loan.word
#print axioms Flight.Loan.both_loans
#print axioms Flight.Loan.opened
#print axioms Flight.Loan.timed
#print axioms Flight.Loan.phase1_lacks
#print axioms Flight.Loan.phase2_lacks
#print axioms Flight.Loan.complete
#print axioms Flight.Loan.distinct_attempts
#print axioms Flight.Loan.by_start
#print axioms Flight.Loan.all_pairs
#print axioms Flight.Loan.pool_covers
#print axioms Flight.Loan.late_ceiling
#print axioms Flight.Loan.early_ceiling
#print axioms Flight.Loan.common_ceiling
#print axioms Flight.Loan.sharp
#print axioms Flight.Loan.full
#print axioms Flight.Loan.by_read
#print axioms Flight.Loan.by_action
#print axioms Flight.Loan.archive_only
#print axioms Flight.Loan.class_for_cell
#print axioms Flight.Loan.cell_for_class
#print axioms Flight.Loan.column_inj
#print axioms Flight.Loan.unassisted
#print axioms Flight.Loan.early_price
#print axioms Flight.Loan.late_price
#print axioms Flight.Loan.Slice.nd_grid
#print axioms Flight.Loan.Slice.sum_grid
#print axioms Flight.Loan.Slice.balance
#print axioms Flight.Loan.Slice.parts
#print axioms Flight.Loan.Slice.slow_at
#print axioms Flight.Loan.Slice.port
#print axioms Flight.Loan.Slice.passes
#print axioms Flight.Loan.Slice.divides
