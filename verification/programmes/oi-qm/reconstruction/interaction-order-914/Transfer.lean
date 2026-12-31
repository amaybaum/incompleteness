import Borrow

/-!
# A junction serving ordinary measurement and remote delivery

An ordinary trial and all delivery alternatives share the prefix and
the prospective program. The final launch head is enabled only after
that prefix. Its token, the settled H value and the report each have
the size of the cargo alphabet. The local path assumptions matter.
-/

namespace Junction
open Register Flight Loan Count Shear Nine

/- Two consecutive finite cuts. The first encoder can depend on the
committed word. The response to its output can depend on the earlier
history. Only the last decoder must be common. -/
section Cuts

variable {I B J : Type} (alphabet : List B)
  (covers : ∀ x, x ∈ alphabet) (distinct : alphabet.Nodup)

def Delivers (send : B → B) (read : B → Option B) (respond : B → B) :=
  ∀ c, read (respond (send c)) = some c

theorem recipient [Nonempty B] (view : I × B → B) :
    (∃ r : B → B, ∀ i, r (view i) = i.2) ↔ Fits view Prod.snd :=
  ⟨fun ⟨r,h⟩ => fits_of_read r h, read_of_fits⟩

include covers distinct in
theorem saturation {send : B → B} {read : B → Option B} {respond : B → B}
    (ok : Delivers send read respond) :
    (∀ w, ∃ c, send c = w) ∧ (∀ h, ∃ c, respond (send c) = h) := by
  have inj : One (fun c => respond (send c)) := by
    intro c d h
    exact Option.some.inj ((ok c).symm.trans ((congrArg read h).trans (ok d)))
  exact ⟨full alphabet covers distinct send (fun _ _ e => inj (congrArg respond e)),
    full alphabet covers distinct _ inj⟩

include covers distinct in
theorem same_response {send : B → B} {read : B → Option B} {a b : B → B}
    (ha : Delivers send read a) (hb : Delivers send read b) :
    a = b := by
  obtain ⟨sa,sb⟩ := saturation alphabet covers distinct ha
  funext w
  obtain ⟨c,rfl⟩ := sa w
  exact equal_saturated (a := fun t => a (send t)) (b := fun t => b (send t))
    (fun h => (read h).getD c) (fun t => by rw [ha t]; rfl)
    (fun t => by rw [hb t]; rfl) sb c

include covers distinct in
theorem factor [Nonempty B] (j : I → J) (send : J → B → B)
    (ordinary : J → B) (respond : I → B → B) (read : B → Option B) :
    ∃ p : J → B, ∀ r, Delivers (send (j r)) read (respond r) →
      p (j r) = respond r (ordinary (j r)) := by
  let S := {r // Delivers (send (j r)) read (respond r)}
  have fit : Fits (fun r : S => j r.val)
      (fun r => respond r.val (ordinary (j r.val))) := by
    intro a b e
    change j a.val = j b.val at e
    have ha := a.property
    rw [e] at ha
    dsimp only
    rw [same_response alphabet covers distinct ha b.property,e]
  obtain ⟨p,hp⟩ := read_of_fits fit
  exact ⟨p,fun r good => hp ⟨r,good⟩⟩

end Cuts

local notation "G" => plane ternary
local notation "F" => up ternary sq
local notation "D" => down ternary sq
local notation "Y" => letters 3

abbrev Row := A × K
abbrev Port := A × Mask Cell

/-- k and u are bookkeeping for the shifts applied to the isolated
carrier. They supply no inputs to gates. -/
structure Frame where
  h : A
  r : A
  v : Bank Cell
  k : A
  u : A
  spent : Bool

/-- Base stores the ordinary gates. We override its compulsory contact,
taking no value from its H or R transition at 6. -/
structure Device2 where
  base : Device
  phase : base.route = early
  shear : usesShear base
  fire : Nat → A → Bool
  gate : Nat → A → A → A × A
  ordinary : A → A
  cargo : A → A → A
  send : A → A
  decode : A → Option A
  hr : Nat → Port → Option A
  rd : Port → Option A
  act : Port → A

namespace Device2
variable (d : Device2)

def replaceR (s : Frame) (v : A × Bank Cell) : Frame :=
  { s with r := v.1, v := v.2 }

def standard (t : Nat) (s : Frame) : Frame :=
  match t with
  | 1 => replaceR s ((d.base.pre1 s.h).step (s.r,s.v))
  | 2 => replaceR s ((d.base.pre2 s.h).step (s.r,s.v))
  | 3 => { s with k := s.r, v := d.base.mix.aux s.v }
  | 4 => replaceR s (d.base.four.step (s.r,s.v))
  | 5 =>
    let r := replaceR s (d.base.five.step (s.r,s.v))
    { r with u := d.base.offset s.h }
  | _ => s

/-- On early use replace exactly the contacts involving H or R.
The separate payload-only layer at 3 still acts. -/
def stage (t : Nat) (s : Frame) : Frame :=
  if d.fire t s.h = true ∧ s.spent = false then
    let q := d.gate t s.h s.r
    { s with h := q.1, r := q.2, spent := true,
             v := if t = 3 then d.base.mix.aux s.v else s.v }
  else d.standard t s

def path (a : Row) : Nat → Frame
  | 0 => ⟨d.base.code a.1, d.base.code a.1, d.base.init a.2, (G).o, (G).o, false⟩
  | t+1 => d.stage (t+1) (path a t)

def pre (a : Row) := d.path a 5

/-- Free choice of a local function, including identity, at the
occupied junction. No new side input accompanying w. -/
def pair (a : Row) (w : A) :=
  let s := d.pre a
  if s.spent = false ∧ d.fire 6 s.h = true then d.gate 6 s.h w else (s.h,w)

def outH (a : Row) (w : A) := (d.pair a w).1
def outR (a : Row) (w : A) := (d.pair a w).2
def incoming (a : Row) (c : A) := d.cargo (d.pre a).r c
def remote (h : A) := d.decode (d.send h)
def good (a : Row) := Delivers (d.incoming a) d.remote (d.outH a)
def h6 (a : Row) := d.outH a (d.ordinary (d.pre a).r)

def bank (a : Row) (t : Nat) :=
  if t < 6 then (d.path a t).v else
  let v := d.base.six.aux (d.pre a).v
  if t = 6 then v else d.base.seven.aux v

def hv (a : Row) (t : Nat) : Port :=
  (if t < 6 then (d.path a t).h else d.h6 a,
   look d.base.route t (fun i => !(d.base.toR t i)) (d.bank a t))

/-- At 7 turnover takes the isolated word as the new R, regardless
of the discarded previous R. The shear at 4 always acts. -/
def word (a : Row) (y : A) := (G).act F (d.pre a).k (d.pre a).u y
def rv (a : Row) (y : A) (t : Nat) : Port :=
  (d.word a y, look d.base.route t (d.base.toR t) (d.bank a t))

def keep (a : Row) := ∀ t, t ≤ 7 → d.hr t (d.hv a t) = some a.1
def receipt (a : Row) (y : A) := d.rd (d.rv a y 7) = some y
def load (a : Row) (y : A) := (G).add (G).o (d.act (d.rv a y 8))
def returned (a : Row) := d.bank a 7 = d.base.init a.2
def joint (a : Row) (y : A) :=
  (d.keep a ∧ d.receipt a y) ∧ d.load a y = y ∧ d.returned a

noncomputable def score (a : Row) := num Y (d.joint a)
noncomputable def total := tot attempts d.score
noncomputable def errors (a : Row) :=
  num Y fun c => d.remote (d.outH a (d.incoming a c)) ≠ some c
noncomputable def misses := tot attempts d.errors

/-- Even one complete cargo row requires a live late gate. -/
theorem late_gate (a : Row) (ok : d.good a) :
    (d.pre a).spent = false ∧ d.fire 6 (d.pre a).h = true := by
  apply Classical.byContradiction
  intro bad
  have e (c : A) : d.remote (d.pre a).h = some c := by
    simpa only [outH,pair,if_neg bad] using ok c
  have z := congrArg (fun u => (u : A).1)
    (Option.some.inj ((e (0,0)).symm.trans (e (1,0))))
  exact absurd (show (0 : K) = 1 from z) (by decide)

theorem factors :
    ∃ p : A → A, ∀ a, d.good a → p (d.pre a).r = d.h6 a :=
  factor Y (covers 3) (distinct 3) (fun a => (d.pre a).r)
    d.cargo d.ordinary d.outH d.remote

/-- Compare every unspent history to the same ordinary program. -/
def quiet := { d with fire := fun _ _ => false }

theorem follows (a : Row) (n : Nat) (h : (d.path a n).spent = false) :
    ∀ t, t ≤ n → d.path a t = d.quiet.path a t := by
  induction n with
  | zero =>
    intro t ht
    have eq : t = 0 := by omega
    subst t
    rfl
  | succ n ih =>
    rw [path,stage] at h
    split at h
    next => contradiction
    next skipped =>
      have prior : (d.path a n).spent = false := by
        unfold standard at h
        split at h <;> exact h
      intro t ht
      by_cases same : t = n + 1
      · subst t
        rw [path,path,stage,if_neg skipped,ih prior n (Nat.le_refl _)]
        rfl
      exact ih prior t (by omega)

theorem aligned (a : Row) (ok : d.good a) :
    d.pre a = d.quiet.pre a :=
  d.follows a 5 (d.late_gate a ok).1 5 (Nat.le_refl _)

theorem unspent_word (a : Row) (ok : d.good a) (y : A) :
    d.word a y = d.base.z a y := by
  rw [word,d.aligned a ok,d.shear]
  rfl

theorem unspent_bank (a : Row) (ok : d.good a) (t : Nat) :
    d.bank a t = d.base.bank a t := by
  unfold bank
  split
  next h =>
    rw [d.follows a 5 (d.late_gate a ok).1 t (by omega)]
    have : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 ∨ t = 4 ∨ t = 5 := by omega
    rcases this with rfl|rfl|rfl|rfl|rfl|rfl <;> rfl
  next h =>
    rw [d.aligned a ok]
    by_cases six : t = 6
    · subst t
      rfl
    · obtain ⟨n,rfl⟩ : ∃ n, t = n + 7 := ⟨t-7, by omega⟩
      rfl

/-- Correct the archive reader only on the two cuts after the gate. -/
def archive (p : A → A) (t : Nat) (v : Port) :=
  d.hr t (if t < 6 then v else (p v.1,v.2))

def agrees (p : A → A) := ∀ a, d.good a → p (d.pre a).r = d.h6 a

theorem old_views {p : A → A} (hp : d.agrees p) (a : Row)
    (ok : d.good a) (t : Nat) :
    d.archive p t (d.base.vh a t) = d.hr t (d.hv a t) := by
  unfold archive hv Rig.vh Rig.H
  rw [d.unspent_bank a ok t]
  by_cases h : t < 6
  · rw [if_pos h,if_pos h,if_pos h,d.follows a 5 (d.late_gate a ok).1 t (by omega)]
    have : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 ∨ t = 4 ∨ t = 5 := by omega
    rcases this with rfl|rfl|rfl|rfl|rfl|rfl <;> rfl
  · simp only [if_neg h]
    rw [← hp a ok,d.aligned a ok]
    rfl

theorem read_views (a : Row) (ok : d.good a) (y : A) (t : Nat) (ht : 7 ≤ t) :
    d.rv a y t = d.base.vr a y t := by
  unfold rv Rig.vr
  rw [d.unspent_bank a ok t,d.unspent_word a ok]
  obtain ⟨n,rfl⟩ : ∃ n, t = n + 7 := ⟨t-7, by omega⟩
  rfl

theorem shadow {p : A → A} (hp : d.agrees p) (a : Row) (ok : d.good a) (y : A) :
    d.joint a y ↔ (d.base.keeps (d.archive p) a ∧ d.base.hit d.rd a y) ∧
      d.base.action d.act a y = y ∧ d.base.restored a := by
  simp only [joint,keep,receipt,load,returned,Rig.keeps,Rig.hit,Rig.action,Rig.restored,
    d.old_views hp a ok,d.read_views a ok y 7 (by decide),d.read_views a ok y 8 (by decide),
    d.unspent_bank a ok 7,Law.left]
  rfl

/-- A single original rig and archive rule cover the complete
ordinary score when every cargo is delivered. -/
theorem transfer_exact (ok : ∀ a, d.good a) :
    ∃ hr, d.total = together d.base hr d.rd d.act ∧ d.total ≤ 162 := by
  obtain ⟨p,hp⟩ := d.factors
  have same : d.total = together d.base (d.archive p) d.rd d.act := by
    unfold total score together
    apply congrArg (tot attempts)
    funext a
    apply congrArg (num Y)
    funext y
    exact propext (d.shadow hp a (ok a) y)
  exact ⟨d.archive p,same,Nat.le_trans (Nat.le_of_eq same)
    (common_ceiling d.base _ _ _ d.shear (Or.inl d.phase))⟩

def lane (a : Row) := (d.pre a).k.1
def seated (i : K) (a : Row) :=
  d.lane a = i ∧ d.keep a ∧ d.good a

/-- Every retained row serving all reports in one shear class
must have a distinct second shift and mixing cell pair. -/
def mark (a : Row) : A := ((d.base.k a).2,d.base.w a ())

theorem intact {a : Row} (ok : (d.pre a).spent = false) :
    d.pre a = d.quiet.pre a :=
  d.follows a 5 ok 5 (Nat.le_refl _)

theorem unspent_lane {a : Row} (ok : (d.pre a).spent = false) :
    d.lane a = (d.base.k a).1 := by
  rw [lane,d.intact ok]
  rfl

theorem same_load {a b : Row} (e : d.mark a = d.mark b)
    (side : (d.base.k a).1 = (d.base.k b).1) : d.base.load a = d.base.load b := by
  obtain ⟨left,right⟩ := Prod.mk.inj e
  exact Prod.ext (Prod.ext side left) (funext fun _ => right)

theorem unique_mark {i : K} (a b : Row) (ha : d.seated i a)
    (hb : d.seated i b) (eq : d.mark a = d.mark b) : a = b := by
  obtain ⟨p,hp⟩ := d.factors
  have live (x : Row) (h : d.seated i x) : d.base.keeps (d.archive p) x := by
    intro t ht
    rw [d.old_views hp x h.2.2]
    exact h.2.1 t ht
  apply d.base.live_load (d.archive p) (live a ha) (live b hb)
  apply d.same_load eq
  rw [← d.unspent_lane (d.late_gate a ha.2.2).1,
      ← d.unspent_lane (d.late_gate b hb.2.2).1,ha.1,hb.1]

theorem capacity (i : K) : num attempts (d.seated i) ≤ 9 := by
  have bound : num attempts (d.seated i) ≤ (Y).length :=
    charged attempts distinct_attempts _ Y d.mark (fun _ _ => covers 3 _) d.unique_mark
  rw [Nine.size] at bound
  exact bound

theorem full_marks {i : K} (maxed : num attempts (d.seated i) = 9) (v : A) :
    ∃ a, d.seated i a ∧ d.mark a = v := by
  apply Classical.byContradiction
  intro missing
  have bound : num attempts (d.seated i) ≤ ((Y).erase v).length :=
    charged attempts distinct_attempts _ _ d.mark
      (fun a h => (List.mem_erase_of_ne (show d.mark a ≠ v from
        fun e => missing ⟨a,h,e⟩)).mpr (covers 3 _)) d.unique_mark
  rw [List.length_erase_of_mem (covers 3 _),Nine.size] at bound
  omega

/-- The physical load has no dock at 8, even on a displaced path. -/
def answer (z : A) := d.act (z,fun _ => none)

theorem no_dock (a : Row) (y : A) :
    d.load a y = d.answer (d.word a y) := by
  unfold load answer rv
  rw [Law.left]
  apply congrArg d.act
  refine Prod.ext rfl (funext fun i => ?_)
  simp [look,d.phase,early]

def want (a : Row) := (G).need D (d.pre a).k (d.pre a).u

noncomputable def correct (a : Row) :=
  num Y (fun z => d.answer z = d.want a z)

theorem score_le (a : Row) : d.score a ≤ d.correct a := by
  have eq : num Y (fun y => d.answer (d.word a y) = y) = d.correct a :=
    reindex Y (distinct 3) (covers 3) (d.word a) (d.want a)
      ((G).roundtrip F D (down_up ternary sq) _ _)
      ((G).forward F D (up_down ternary sq) _ _)
      (fun y z => bit (d.answer z = y))
  rw [← eq]
  apply mono
  intro y _
  by_cases h : d.joint a y
  · have x := h.2.1
    rw [d.no_dock] at x
    rw [yes h,yes x]
    exact Nat.le_refl _
  · rw [no h]
    exact Nat.zero_le _

/-- The same load rule sees all nine terminal words in each row.
Rows in different lanes agree on at most three correct answers. -/
theorem pair_bound (a b : Row) (ne : d.lane a ≠ d.lane b) :
    d.score a + d.score b ≤ 12 := by
  have different :
      (G).shape F (d.pre a).k ≠ (G).shape F (d.pre b).k := by
    intro h
    have vert := only_vertical ternary sq shifts ⟨1,by change (1 : K) ≠ 0; decide⟩
      ((G).diff_of_shape F h)
    change ternary.sub (d.lane a) (d.lane b) = ternary.o at vert
    apply ne
    rw [← ternary.redo (d.lane a) (d.lane b),vert,ternary.left]
  have sep : num Y (fun z => d.want a z = d.want b z) ≤ 3 := by
    have s := sparse ternary sq shifts Y (distinct _) (List.finRange 3) List.mem_finRange
    rw [List.length_finRange] at s
    exact (G).spread F D (up_down ternary sq) Y (distinct _) (covers _) s _ _ _ _ different
  have both : tot Y (fun z => bit (d.answer z = d.want a z) + bit (d.answer z = d.want b z))
      ≤ tot Y (fun z => 1 + bit (d.want a z = d.want b z)) := by
    apply mono
    intro z _
    by_cases h : d.answer z = d.want a z
    · by_cases g : d.answer z = d.want b z
      · rw [yes h,yes g,yes (h.symm.trans g)]; exact Nat.le_refl _
      · rw [yes h,no g]; omega
    · rw [no h]
      have := bit_le (d.answer z = d.want b z)
      omega
  rw [plus,plus,Count.const,Nine.size] at both
  change d.correct a + d.correct b ≤ _ + num Y (fun z => d.want a z = d.want b z) at both
  have := d.score_le a
  have := d.score_le b
  omega

theorem lost {a : Row} (h : ¬ d.good a) : 1 ≤ d.errors a := by
  have ex : ∃ c, d.remote (d.outH a (d.incoming a c)) ≠ some c := by
    apply Classical.byContradiction
    exact fun no => h fun c => Classical.byContradiction fun e => no ⟨c,e⟩
  obtain ⟨c,hc⟩ := ex
  let fail := fun t => d.remote (d.outH a (d.incoming a t)) ≠ some t
  have pos (l : List A) (mem : c ∈ l) : 1 ≤ num l fail := by
    unfold num
    induction l with
    | nil => simp at mem
    | cons v vs ih =>
      rw [cons]
      rcases List.mem_cons.mp mem with rfl|m
      · rw [yes (show fail c from hc)]
        omega
      have := ih m
      omega
  exact pos Y (covers _ c)

theorem no_keep (a : Row) (h : ¬ d.keep a) : d.score a = 0 := by
  have e : ∀ y, bit (d.joint a y) = 0 := fun y => no (fun ok => h ok.1.1)
  simp only [score,num,e,Count.const,Nat.mul_zero]

theorem row_bound (a : Row) : d.score a ≤ 9 := by
  have h := atMost Y (d.joint a)
  rw [Nine.size] at h
  exact h

theorem rows : attempts.length = 27 := by
  have h := all_pairs
  rw [Nine.size] at h
  omega

theorem total_bound : d.total ≤ 243 := by
  have h := ceiling (xs := attempts) (f := d.score) fun a _ => d.row_bound a
  rw [rows] at h
  exact h

/-- Count every delivery attempt, including variations of y. -/
noncomputable def delivery :=
  tot attempts fun a => tot Y fun _ =>
    num Y fun c => d.remote (d.outH a (d.incoming a c)) = some c

theorem accounting : d.delivery + 9 * d.misses = 2187 := by
  have row (a : Row) :
      (tot Y fun _ => num Y fun c => d.remote (d.outH a (d.incoming a c)) = some c) +
        9 * d.errors a = 81 := by
    rw [Count.const,Nine.size]
    unfold errors num
    change 9 * _ + 9 * _ = _
    rw [← Nat.mul_add, ← plus]
    have eq (c : A) : bit (d.remote (d.outH a (d.incoming a c)) = some c) +
        bit (d.remote (d.outH a (d.incoming a c)) ≠ some c) = 1 := by
      by_cases h : d.remote (d.outH a (d.incoming a c)) = some c
      · rw [yes h,no (not_not_intro h)]
      · rw [no h,yes h]
    rw [funext eq, Count.const,Nine.size]
  unfold delivery misses
  rw [← scale,← plus,funext row,Count.const,rows]

theorem error_free (ok : ∀ a, d.good a) : d.misses = 0 := by
  have h (a : Row) (c : A) :
      bit (d.remote (d.outH a (d.incoming a c)) ≠ some c) = 0 :=
    no (not_not_intro (ok a c))
  have z (a : Row) : d.errors a = 0 := by
    simp only [errors,num,h,Count.const,Nat.mul_zero]
  rw [misses,funext z,Count.const,Nat.mul_zero]

/-- If two rows together beat nine, an output letter works for both.
Its first coordinate pins the sum of the two first-coordinate shifts. -/
theorem same_shift (a b : Row) (h : 9 < d.score a + d.score b) :
    d.lane a = d.lane b ↔ (d.pre a).u.1 = (d.pre b).u.1 := by
  have someZ : ∃ z, d.want a z = d.want b z := by
    apply Classical.byContradiction
    intro noZ
    have sum : tot Y (fun z => bit (d.answer z = d.want a z) + bit (d.answer z = d.want b z))
        ≤ (Y).length * 1 := by
      apply ceiling
      intro z _
      by_cases hit : d.answer z = d.want a z
      · rw [yes hit,no (show d.answer z ≠ d.want b z from
          fun e => noZ ⟨z,hit.symm.trans e⟩)]
        exact Nat.le_refl _
      · rw [no hit,Nat.zero_add]
        exact bit_le _
    rw [plus,Nine.size] at sum
    change d.correct a + d.correct b ≤ 9 at sum
    have := d.score_le a
    have := d.score_le b
    omega
  obtain ⟨z,e⟩ := someZ
  have fwd (r : Row) : d.word r (d.want r z) = z :=
    (G).forward F D (up_down ternary sq) _ _ z
  -- Express both forwards on the same inverse input.
  have first : d.word a (d.want b z) = d.word b (d.want b z) :=
    (congrArg (d.word a) e.symm).trans ((fwd a).trans (fwd b).symm)
  have law := congrArg Prod.fst first
  change ternary.add (ternary.add (d.want b z).1 (d.lane a)) (d.pre a).u.1 =
    ternary.add (ternary.add (d.want b z).1 (d.lane b)) (d.pre b).u.1 at law
  rw [ternary.assoc,ternary.assoc,ternary.comm (d.want b z).1,
    ternary.comm (d.want b z).1] at law
  have eq := ternary.cancel _ _ _ law
  constructor
  · intro k
    rw [k,ternary.comm,ternary.comm (d.lane b)] at eq
    exact ternary.cancel _ _ _ eq
  · intro u
    rw [u] at eq
    exact ternary.cancel _ _ _ eq

def spent (b : Row) := (d.pre b).spent = true

theorem spend_cost (b : Row) (e : d.spent b) : 8 ≤ d.errors b := by
  let win (c : A) := d.remote (d.outH b (d.incoming b c)) = some c
  have one : num Y win ≤ [()].length := by
    refine charged _ (distinct 3) _ _ (fun _ => ()) (fun _ _ => by simp) ?_
    intro i j hi hj _
    have eq : d.outH b (d.incoming b i) = d.outH b (d.incoming b j) := by
      unfold spent at e
      simp [outH,pair,e]
    exact Option.some.inj (hi.symm.trans ((congrArg d.remote eq).trans hj))
  have all : num Y win + d.errors b = 9 := by
    unfold errors num
    rw [← plus]
    have eq (c : A) : bit (win c) + bit (¬win c) = 1 := by
      by_cases h : win c
      · rw [yes h,no (not_not_intro h)]
      · rw [no h,yes h]
    change tot Y (fun c => bit (win c) + bit (¬win c)) = 9
    rw [funext eq,Count.const,Nine.size]
  change num Y win ≤ 1 at one
  omega

/-- The ordinary shift uses H alone. Count all three hidden starts
of each matching old label, even when some contacts were displaced. -/
def side (a : Row) (x : A) :=
  (d.base.offset (d.base.code x)).1 = (d.pre a).u.1

def chosen (a b : Row) := d.side a b.1 ∧ d.lane b = d.lane a ∧ d.keep b ∧ ¬ d.spent b

theorem grouping (a : Row) :
    num attempts (fun b => d.side a b.1) = 3 * num Y (d.side a) := by
  unfold num
  rw [by_start]
  dsimp only
  rw [Count.const,List.length_finRange]

theorem row_cost (a b : Row) :
    bit (d.chosen a b) + 8 * bit (d.spent b) ≤
    bit (d.seated (d.lane a) b) + d.errors b := by
  by_cases early : d.spent b
  · have := d.spend_cost b early
    rw [yes early,no (show ¬d.chosen a b from fun x => x.2.2.2 early)]
    omega
  rw [no early]
  by_cases pick : d.chosen a b
  · rw [yes pick]
    by_cases served : d.good b
    · rw [yes (show d.seated (d.lane a) b from ⟨pick.2.1,pick.2.2.1,served⟩)]
      omega
    · have := d.lost served
      omega
  · rw [no pick]
    omega

theorem cost (a : Row) :
    num attempts (d.chosen a) + 8 * num attempts d.spent ≤ 9 + d.misses := by
  have bound := mono (xs := attempts)
    (f := fun b => bit (d.chosen a b) + 8 * bit (d.spent b))
    (g := fun b => bit (d.seated (d.lane a) b) + d.errors b)
    (fun b _ => d.row_cost a b)
  rw [plus,scale,plus] at bound
  exact Nat.le_trans bound (Nat.add_le_add_right (d.capacity _) _)

theorem equality_on_support {I : Type} (l : List I) (f g : I → Nat)
    (le : ∀ i, f i ≤ g i) (tight : tot l f = tot l g) :
    ∀ i ∈ l, f i = g i := by
  induction l with
  | nil => intro i ih; cases ih
  | cons b l ih =>
    rw [cons,cons] at tight
    have := mono (xs := l) (f := f) (g := g) (fun i _ => le i)
    have := le b
    intro i mem
    rcases List.mem_cons.mp mem with rfl|m
    · omega
    · exact ih (by omega) i m

/-- A map covering all cargo labels cannot miss just one.
Count two distinct failures without enumerating any table. -/
theorem two_errors (b : Row) (h : ¬d.good b)
    (onto : ∀ t, ∃ j, d.remote (d.outH b (d.incoming b j)) = some t) :
    2 ≤ d.errors b := by
  classical
  let bad := fun c => d.remote (d.outH b (d.incoming b c)) ≠ some c
  have ex : ∃ i, bad i := Classical.byContradiction fun n =>
    h fun c => Classical.byContradiction fun e => n ⟨c,e⟩
  obtain ⟨i,hi⟩ := ex
  obtain ⟨j,hj⟩ := onto i
  have ne : i ≠ j := fun e => hi (e ▸ hj)
  have miss : bad j := fun won => ne (Option.some.inj (hj.symm.trans won))
  have nd : [i,j].Nodup := by simp [ne]
  change [i,j].length ≤ num Y bad
  rw [← size_filter]
  apply nd.length_le_of_subset
  intro t ht
  refine List.mem_filter.mpr ⟨covers _ _,decide_eq_true ?_⟩
  simp at ht
  rcases ht with rfl|rfl
  · exact hi
  · exact miss

/-- When every mark is occupied by a served row, its launch code
covers the last edge. At an old label with a served start, every
unspent response at that label also covers the recipient. -/
theorem cannot_miss_one {i : K} (maxed : num attempts (d.seated i) = 9)
    (b c : Row) (same : b.1 = c.1) (witness : d.good c)
    (slot : d.lane b = i) (fresh : ¬d.spent b) (bad : ¬d.good b) :
    2 ≤ d.errors b := by
  have live : (d.pre b).spent = false := Bool.eq_false_iff.mpr fresh
  obtain ⟨a,ha,key⟩ := d.full_marks maxed (d.mark b)
  have equal : d.base.load a = d.base.load b := by
    apply d.same_load key
    rw [← d.unspent_lane (d.late_gate a ha.2.2).1,← d.unspent_lane live,ha.1,slot]
  have word : (d.pre a).r = (d.pre b).r := by
    rw [d.aligned a ha.2.2,d.intact live]
    exact congrArg (fun v => (d.base.post v).1) equal
  have enc : d.incoming a = d.incoming b := congrArg d.cargo word
  have resp : d.outH b = d.outH c := by
    funext w
    unfold outH pair
    rw [d.intact live,d.aligned c witness]
    change (if false = false ∧ d.fire 6 (d.base.code b.1) = true then
        d.gate 6 (d.base.code b.1) w else (d.base.code b.1,w)).1 = _
    rw [same]
    rfl
  obtain ⟨onto,_⟩ := saturation Y (covers 3) (distinct 3) ha.2.2
  apply d.two_errors b bad
  intro t
  obtain ⟨j,hj⟩ := onto (d.incoming c t)
  rw [enc] at hj
  exact ⟨j,by rw [hj,resp]; exact witness t⟩

/-- Tight use of the nine live marks and the error allowance requires
all errors to come in complete triples of hidden starts. -/
theorem grouped_errors (a : Row) (tight : num attempts (d.chosen a) = 9 + d.misses) :
    ∃ n, d.misses = 3 * n := by
  let live := d.seated (d.lane a)
  have le (b : Row) : bit (d.chosen a b) ≤ bit (live b) + d.errors b :=
    Nat.le_trans (Nat.le_add_right _ _) (d.row_cost a b)
  have u := mono (xs := attempts) (f := fun b => bit (d.chosen a b))
    (g := fun b => bit (live b) + d.errors b) (fun b _ => le b)
  rw [plus] at u
  change num attempts (d.chosen a) ≤ num attempts live + d.misses at u
  have cap : num attempts live ≤ 9 := d.capacity _
  have eq : num attempts live = 9 := by omega
  have all (b : Row) : bit (d.chosen a b) = bit (live b) + d.errors b :=
    equality_on_support attempts _ _ le (by
      rw [plus]
      exact tight.trans (congrArg (fun n => n + d.misses) eq.symm)) b (complete b)
  have flat (b c : Row) (same : b.1 = c.1) : d.errors b ≤ d.errors c := by
    have info := all b
    have bound := bit_le (d.chosen a b)
    by_cases ok : d.good c
    · by_cases serves : d.good b
      · by_cases pick : d.chosen a b
        · have paid : live b := ⟨pick.2.1,pick.2.2.1,serves⟩
          rw [yes paid] at info
          omega
        · rw [no pick] at info
          omega
      · by_cases pick : d.chosen a b
        · have := d.cannot_miss_one eq b c same ok pick.2.1 pick.2.2.2 serves
          omega
        · rw [no pick] at info
          omega
    · have := d.lost ok
      omega
  have groups (p : K) (x : A) : d.errors (x,p) = d.errors (x,0) :=
    Nat.le_antisymm (flat _ _ rfl) (flat _ _ rfl)
  refine ⟨tot Y (fun x => d.errors (x,0)),?_⟩
  rw [misses,by_start]
  have fixed (p : K) : tot Y (fun x => d.errors (x,p)) = tot Y (fun x => d.errors (x,0)) :=
    congrArg (tot Y) (funext (groups p))
  rw [funext fixed, Count.const,List.length_finRange]

theorem point (a b : Row) (hi : 6 < d.score a) (top : d.score b ≤ d.score a) :
    d.score b + 3 * bit (d.side a b.1) ≤
      (12 - d.score a) + (2 * d.score a - 9) *
        (bit (d.chosen a b) + bit (d.spent b)) := by
  have lim := d.row_bound a
  have charge (p : 1 ≤ bit (d.chosen a b) + bit (d.spent b)) :
      d.score b + 3 * bit (d.side a b.1) ≤ (12 - d.score a) +
        (2 * d.score a - 9) * (bit (d.chosen a b) + bit (d.spent b)) := by
    have gain := Nat.mul_le_mul_left (2 * d.score a - 9) p
    rw [Nat.mul_one] at gain
    have := bit_le (d.side a b.1)
    omega
  by_cases early : d.spent b
  · exact charge (by rw [yes early]; omega)
  by_cases pick : d.chosen a b
  · exact charge (by rw [yes pick]; omega)
  by_cases low : d.score b + d.score a ≤ 9
  · have := bit_le (d.side a b.1)
    omega
  have unspent : (d.pre b).spent = false := Bool.eq_false_iff.mpr early
  have related : d.lane b = d.lane a ↔ d.side a b.1 := by
    rw [d.same_shift b a (Nat.lt_of_not_ge low)]
    have intact := d.follows b 5 unspent 5 (Nat.le_refl _)
    change d.pre b = d.quiet.pre b at intact
    rw [intact]
    exact Iff.rfl
  have ne : d.lane b ≠ d.lane a := by
    intro yes
    have held : d.keep b := by
      apply Classical.byContradiction
      intro h
      have := d.no_keep b h
      omega
    exact pick ⟨related.mp yes,yes,held,early⟩
  have pair := d.pair_bound b a ne
  rw [no (mt related.mpr ne)]
  omega

theorem ceiling_by_rows :
    d.total ≤ 162 ∨ d.total ≤ 135 + 18 * (d.misses / 3) := by
  obtain ⟨a,_,top⟩ := best (fun _ : Row => True) d.score 9
    ⟨((0,0),0),trivial⟩ (fun b _ => d.row_bound b)
  by_cases small : d.score a ≤ 6
  · left
    have h := ceiling (xs := attempts) (f := d.score)
      fun b _ => Nat.le_trans (top b trivial) small
    rw [rows] at h
    exact h
  have large := d.row_bound a
  have count : num attempts (d.chosen a) ≤ 3 * num Y (d.side a) := by
    rw [← d.grouping]
    apply mono
    intro b _
    by_cases h : d.chosen a b
    · rw [yes h,yes h.1]
      exact Nat.le_refl _
    · rw [no h]
      exact Nat.zero_le _
  have sum := mono (xs := attempts)
    (f := fun b => d.score b + 3 * bit (d.side a b.1))
    (g := fun b => (12 - d.score a) + (2 * d.score a - 9) *
      (bit (d.chosen a b) + bit (d.spent b)))
    (fun b _ => d.point a b (Nat.lt_of_not_ge small) (top b trivial))
  rw [plus,scale,plus,Count.const,rows,scale,plus] at sum
  change d.total + 3 * num attempts (fun b => d.side a b.1) ≤
    27 * (12 - d.score a) + (2 * d.score a - 9) *
    (num attempts (d.chosen a) + num attempts d.spent) at sum
  rw [d.grouping] at sum
  have price := d.cost a
  have : d.score a = 7 ∨ d.score a = 8 ∨ d.score a = 9 := by omega
  let v := num attempts (d.chosen a) + num attempts d.spent
  have rnd : v ≤ num Y (d.side a) + 6 + 2 * (d.misses / 3) := by
    unfold v
    by_cases tight : num attempts (d.chosen a) = 9 + d.misses
    · obtain ⟨n,hn⟩ := d.grouped_errors a tight
      omega
    · omega
  unfold v at rnd
  rcases this with val|val|val <;> rw [val] at sum <;> omega

/-- The additive target uses the number of missed physical deliveries,
with all nine continuations counted. -/
theorem charge : d.total + d.delivery ≤ 162 + 2187 := by
  have := d.accounting
  rcases d.ceiling_by_rows with h|h <;> omega

/-- Sharp endpoints and a bound with equal weights on the two jobs. -/
theorem endpoints :
    (d.delivery = 2187 → d.total ≤ 162) ∧
    (d.total = 243 → d.delivery ≤ 2025) ∧
    9 * d.total + d.delivery ≤ 4212 := by
  have norm := d.accounting
  have ub := d.total_bound
  rcases d.ceiling_by_rows with h|h <;> omega

end Device2

/-! ## Endpoint controls with full common support -/

/-- Ordinary gates of the sharp reference. -/
def station : Device := hold early initial initial_inj wire

/-- At the contact either exchange both operands or write H while
leaving R unchanged. Both give the same performance. -/
def prompt (swap : Bool) : Device2 where
  base := station
  phase := rfl
  shear := fun _ _ => rfl
  fire t _ := t == 6
  gate _ x w := (w,if swap then x else w)
  ordinary := id
  cargo _ c := c
  send := id
  decode := some
  hr := keepA
  rd v := some (guess v)
  act := guess

theorem delivery_endpoint (swap : Bool) :
    (prompt swap).total = 162 ∧ (prompt swap).delivery = 2187 := by
  have ok (a : Row) : (prompt swap).good a := fun _ => rfl
  have same : (prompt swap).agrees id := fun _ _ => rfl
  have reader : (prompt swap).archive id = keepA := by
    funext t v
    unfold Device2.archive
    split <;> rfl
  have ordinary :
      (prompt swap).total = together station keepA (fun v => some (guess v)) guess := by
    unfold Device2.total Device2.score together
    apply congrArg (tot attempts)
    funext a
    apply congrArg (num Y)
    funext y
    have h := (prompt swap).shadow same a (ok a) y
    rw [reader] at h
    exact propext h
  have tally := (prompt swap).accounting
  rw [(prompt swap).error_free ok] at tally
  exact ⟨ordinary.trans (sharp early).2.2.2.2,by omega⟩

/- Reliable load rows can be bought at a price in remote reports.
The program marks a fixed subset of old labels whose first coordinate
will be suppressed at tick 2. -/

def clip (x : A) : A := (ternary.o,x.2)
abbrev Offer := A → Bool

def code (b : Offer) (x : A) := if b x then clip x else x

def shift (b : Offer) (x : A) : Layer early Cell 2 A where
  step v := ((G).add ((G).sub v.1 x) (code b x),v.2)
  back v := ((G).add ((G).sub v.1 (code b x)) x,v.2)
  rev v := Prod.ext (by rw [(G).undo,(G).redo]) rfl
  onto v := Prod.ext (by rw [(G).undo,(G).redo]) rfl
  idle _ _ _ := rfl
  near _ _ e h := ⟨congrArg (fun t => (G).add ((G).sub t x) (code b x)) e,h⟩

inductive Mode
| skip
| first
| wait

def armed (m : Mode) (t : Nat) : Bool :=
  match m with
  | .skip => false
  | .first => t == 1
  | .wait => t == 6

def partialGate (b : Offer) (x w : A) := if w = code b x then x else w

/-- The credit to H is selective. The gate has no job input. -/
def selectGate (b : Offer) (m : Mode) : Device2 where
  base := { station with pre2 := shift b, offset := fun x => (G).neg (code b x) }
  phase := rfl
  shear := fun _ _ => rfl
  fire t _ := armed m t
  gate t x w := if t = 1 then (w,x) else (partialGate b x w,w)
  ordinary := id
  cargo _ c := c
  send := id
  decode := some
  hr := keepA
  rd v := some ((D) v.1)
  act v := (D) v.1

variable (b : Offer)

theorem at_five (m : Mode) (a : Row) :
    (selectGate b m).pre a = ⟨a.1,code b a.1,initial a.2,code b a.1,
      (G).neg (code b a.1),armed m 1⟩ := by
  have eq : (G).add ((G).sub a.1 a.1) (code b a.1) = code b a.1 := by
    rw [Law.sub,Law.inv,Law.left]
  have mk (s : Bool) : (⟨a.1,(G).add ((G).sub a.1 a.1) (code b a.1),initial a.2,
      (G).add ((G).sub a.1 a.1) (code b a.1),(G).neg (code b a.1),s⟩ : Frame) =
      ⟨a.1,code b a.1,initial a.2,code b a.1,(G).neg (code b a.1),s⟩ := by rw [eq]
  cases m <;> exact mk _

theorem at_six (m : Mode) (a : Row) : (selectGate b m).h6 a = a.1 := by
  unfold Device2.h6 Device2.outH Device2.pair
  rw [at_five]
  cases m
  · rfl
  · rfl
  · change partialGate b a.1 (code b a.1) = a.1
    exact if_pos rfl

theorem holds (m : Mode) (a : Row) : (selectGate b m).keep a := by
  intro t ht
  change some ((selectGate b m).hv a t).1 = some a.1
  unfold Device2.hv
  rw [at_six]
  by_cases h : t < 6
  · rw [if_pos h]
    have : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 ∨ t = 4 ∨ t = 5 := by omega
    rcases this with rfl|rfl|rfl|rfl|rfl|rfl <;> cases m <;> rfl
  · rw [if_neg h]

theorem restores (m : Mode) (a : Row) : (selectGate b m).returned a := by
  unfold Device2.returned Device2.bank
  rw [at_five]
  rfl

theorem shift_hit (k y : A) :
    (D) ((G).act F k ((G).neg k) y) = y ↔
    k.1 = ternary.o ∨ y.1 = k.1 := by
  have form : (G).act F k ((G).neg k) y =
      (y.1,ternary.add y.2 (sq (ternary.add y.1 k.1))) := by
    refine Prod.ext (ternary.undo _ _) ?_
    change ternary.sub (ternary.add (ternary.add y.2 k.2)
      (sq (ternary.add y.1 k.1))) k.2 = _
    rw [ternary.assoc,ternary.comm k.2,← ternary.assoc,ternary.undo]
  rw [form]
  have eq : sq (ternary.add y.1 k.1) = sq y.1 ↔ k.1 = ternary.o ∨ y.1 = k.1 := by
    have step : (y.1.val + k.1.val) % 3 =
        if y.1.val + k.1.val < 3 then y.1.val + k.1.val else y.1.val + k.1.val - 3 := by
      split <;> omega
    simp only [Fin.ext_iff,sq,ternary,step]
    split <;> omega
  rw [← eq]
  constructor
  · intro h
    have t := congrArg Prod.snd h
    change ternary.sub (ternary.add y.2 (sq (ternary.add y.1 k.1))) (sq y.1) = y.2 at t
    have f := congrArg (fun z => ternary.add z (sq y.1)) t
    rw [ternary.redo,ternary.comm y.2,ternary.comm y.2] at f
    exact ternary.cancel _ _ _ f
  · intro h
    rw [h]
    exact down_up ternary sq y

theorem serves (m : Mode) (a : Row) (y : A) :
    (selectGate b m).joint a y ↔ (code b a.1).1 = ternary.o ∨ y.1 = (code b a.1).1 := by
  have output : (D) ((selectGate b m).word a y) = y ↔
      (code b a.1).1 = ternary.o ∨ y.1 = (code b a.1).1 := by
    rw [Device2.word,at_five]
    exact shift_hit _ _
  constructor
  · intro ok
    have hit := ok.2.1
    rw [Device2.no_dock] at hit
    exact output.mp hit
  · intro ok
    refine ⟨⟨holds b m a,congrArg some (output.mpr ok)⟩,?_,restores b m a⟩
    rw [Device2.no_dock]
    exact output.mpr ok

def altered (x : A) := code b x ≠ x
noncomputable def count := num Y (altered b)

/-- The selective gate loses exactly the cargo sharing the substituted
input, and only on the altered labels. -/
theorem collision (a : Row) (c : A) :
    let d := selectGate b .wait
    d.remote (d.outH a (d.incoming a c)) ≠ some c ↔
      c = code b a.1 ∧ altered b a.1 := by
  change some (partialGate b a.1 c) ≠ some c ↔ _
  by_cases e : c = code b a.1
  · simp [partialGate,e,altered,ne_comm]
  · simp [partialGate,e]

theorem collision_cost (a : Row) :
    (selectGate b .wait).errors a = bit (altered b a.1) := by
  let d := selectGate b .wait
  by_cases h : altered b a.1
  · rw [yes h]
    have fail : ¬ d.good a := fun ok =>
      (collision b a (code b a.1)).mpr ⟨rfl,h⟩ (ok _)
    refine Nat.le_antisymm ?_ (d.lost fail)
    change d.errors a ≤ [code b a.1].length
    refine charged Y (distinct 3) _ _ id ?_ ?_
    · intro c hc
      exact List.mem_singleton.mpr ((collision b a c).mp hc).1
    · exact fun _ _ _ _ eq => eq
  · rw [no h]
    have ok (c : A) : bit (d.remote (d.outH a (d.incoming a c)) ≠ some c) = 0 :=
      no (fun miss => h ((collision b a c).mp miss).2)
    change d.errors a = _
    simp only [Device2.errors,num,ok,Count.const,Nat.mul_zero]

theorem triples : (selectGate b .wait).misses = 3 * count b := by
  rw [Device2.misses,by_start]
  have each (p : K) : tot Y (fun x => (selectGate b .wait).errors (x,p)) = count b :=
    congrArg (tot Y) (funext fun x => collision_cost b (x,p))
  rw [funext each,Count.const,List.length_finRange]

theorem first_coord (i : K) : num Y (fun y => y.1 = i) = 3 := by
  let xs := List.finRange 3
  have low := transfer xs (List.nodup_finRange 3) (fun _ => True)
    Y (fun y => y.1 = i) (fun j => (i,j)) (fun _ _ h => (Prod.mk.inj h).2)
    (covers 3) (fun _ _ => rfl)
  simp only [xs,num,yes trivial,Count.const,List.length_finRange,Nat.mul_one] at low
  refine Nat.le_antisymm ?_ low
  change num Y (fun y => y.1 = i) ≤ xs.length
  refine charged Y (distinct 3) _ _ Prod.snd (fun _ _ => List.mem_finRange _) ?_
  exact fun _ _ u v eq => Prod.ext (u.trans v.symm) eq

theorem row_hits (m : Mode) (a : Row) :
    (selectGate b m).score a = 3 +
    6 * (bit (a.1.1 = ternary.o) + bit (altered b a.1)) := by
  have eq : (selectGate b m).score a =
      num Y (fun y => (code b a.1).1 = ternary.o ∨ y.1 = (code b a.1).1) :=
    congrArg (num Y) (funext fun y => propext (serves b m a y))
  rw [eq]
  by_cases h : altered b a.1
  · have changed : code b a.1 = clip a.1 := by
      unfold code
      split
      · rfl
      · next z => exact False.elim (h (if_neg z))
    have non : a.1.1 ≠ ternary.o := fun e => h (changed.trans (Prod.ext e.symm rfl))
    rw [yes h,no non,changed]
    simp [clip,num,yes trivial,Count.const,Nine.size]
  · have same : code b a.1 = a.1 := Classical.byContradiction h
    rw [no h,same]
    by_cases z : a.1.1 = ternary.o
    · rw [yes z]
      simp [z,num,yes trivial,Count.const,Nine.size]
    · rw [no z]
      simp only [z,false_or,first_coord]

theorem construction (m : Mode) :
    (selectGate b m).total = 135 + 18 * count b := by
  rw [Device2.total,by_start]
  have each (p : K) :
      tot Y (fun x => (selectGate b m).score (x,p)) = 45 + 6 * count b := by
    rw [funext (fun x => row_hits b m (x,p)),plus,Count.const,scale,plus,Nine.size]
    change 9 * 3 + 6 * (num Y (fun x => x.1 = ternary.o) + count b) = _
    rw [first_coord]
    omega
  rw [funext each,Count.const,List.length_finRange]
  omega

theorem available (n : Nat) (le : n ≤ 6) : ∃ p, count p = n := by
  classical
  let slots := (Y).filter (fun x => decide (x.1 ≠ ternary.o))
  have six : slots.length = 6 := by
    have sum : num Y (fun x => x.1 = ternary.o) +
        num Y (fun x => x.1 ≠ ternary.o) = 9 := by
      unfold num
      rw [← plus]
      have eq (x : A) : bit (x.1 = ternary.o) + bit (x.1 ≠ ternary.o) = 1 := by
        by_cases h : x.1 = ternary.o
        · rw [yes h,no (not_not_intro h)]
        · rw [no h,yes h]
      rw [funext eq,Count.const,Nine.size]
    have len : slots.length = num Y (fun x => x.1 ≠ ternary.o) := size_filter _ _
    rw [first_coord] at sum
    omega
  let s := slots.take n
  let p : Offer := fun x => decide (x ∈ s)
  have ag (x : A) : altered p x ↔ x ∈ s := by
    by_cases h : x ∈ s
    · have slot : x ∈ slots := List.take_subset _ _ h
      have ne := of_decide_eq_true (List.mem_filter.mp slot).2
      have yes : code p x = clip x := if_pos (decide_eq_true h)
      exact ⟨fun _ => h,fun _ eq => ne ((congrArg Prod.fst eq.symm).trans
        (congrArg Prod.fst yes))⟩
    · have no : code p x = x := if_neg (by simp [p,h])
      exact ⟨fun e => False.elim (e no),fun a => False.elim (h a)⟩
  refine ⟨p,?_⟩
  rw [count,← size_filter]
  have sn : slots.Nodup := List.Pairwise.sublist List.filter_sublist (distinct 3)
  have nd : s.Nodup := List.Pairwise.sublist (List.take_sublist n slots) sn
  have nd' : ((Y).filter (fun x => decide (altered p x))).Nodup :=
    List.Pairwise.sublist List.filter_sublist (distinct 3)
  have perm := (List.perm_ext_iff_of_nodup nd' nd).mpr
    (fun x => by simp [ag,covers])
  rw [perm.length_eq]
  simp only [s,List.length_take,six,Nat.min_eq_left le]

/-- Every point needed for the integer upper envelope has a controller. -/
theorem points (n : Nat) (le : n ≤ 6) :
    ∃ d : Device2, d.misses = 3 * n ∧ d.total = 135 + 18 * n := by
  obtain ⟨p,e⟩ := available n le
  exact ⟨selectGate p .wait,by rw [triples,e],by rw [construction,e]⟩

theorem no_gate (m : Mode) (h : m = .skip ∨ m = .first) (a : Row) (c : A) :
    let d := selectGate b m
    d.remote (d.outH a (d.incoming a c)) = some c ↔ a.1 = c := by
  rcases h with rfl|rfl <;> exact Option.some.injEq _ _ |>.to_iff

def every : Offer := fun _ => true

/-- Alternate wiring at the receiving junction. Only the socket
feeding the outgoing head changes. -/
theorem move_head (m : Mode) (a : Row) (y c : A) :
    let d := selectGate every m
    d.joint a y ∧ d.remote (d.outR a (d.incoming a c)) = some c := by
  exact ⟨(serves every m a y).mpr (Or.inl rfl),by cases m <;> rfl⟩

def frontier (e : Nat) := min 243 (max 162 (135 + 18 * (e / 3)))

/-- Complete deterministic boundary. E is the allowed number of
misses on the 243 old/start/cargo combinations. Each combination
recurs for all nine fresh labels in delivery accounting. -/
theorem optimum (e : Nat) :
    (∀ d : Device2, d.misses ≤ e → d.total ≤ frontier e) ∧
    (∃ d : Device2, d.misses ≤ e ∧ d.total = frontier e) := by
  unfold frontier
  constructor
  · intro d h
    have := d.total_bound
    rcases d.ceiling_by_rows with x|x <;> omega
  by_cases lo : e < 6
  · have exactT := delivery_endpoint true
    have := (prompt true).accounting
    exact ⟨prompt true,by omega,by omega⟩
  by_cases hi : 18 ≤ e
  · obtain ⟨d,ok,score⟩ := points 6 (by decide)
    exact ⟨d,by omega,by omega⟩
  obtain ⟨d,ok,score⟩ := points (e / 3) (by omega)
  exact ⟨d,by omega,by omega⟩

theorem other_endpoint :
    ∃ d : Device2, d.total = 243 ∧ d.delivery = 2025 ∧ 9 * d.total + d.delivery = 4212 := by
  obtain ⟨d,t,s⟩ := points 6 (by decide)
  have := d.accounting
  exact ⟨d,by omega,by omega,by omega⟩

end Junction

#print axioms Junction.recipient
#print axioms Junction.saturation
#print axioms Junction.same_response
#print axioms Junction.factor
#print axioms Junction.Device2.late_gate
#print axioms Junction.Device2.factors
#print axioms Junction.Device2.follows
#print axioms Junction.Device2.aligned
#print axioms Junction.Device2.unspent_word
#print axioms Junction.Device2.unspent_bank
#print axioms Junction.Device2.old_views
#print axioms Junction.Device2.read_views
#print axioms Junction.Device2.shadow
#print axioms Junction.Device2.transfer_exact
#print axioms Junction.Device2.intact
#print axioms Junction.Device2.unspent_lane
#print axioms Junction.Device2.same_load
#print axioms Junction.Device2.unique_mark
#print axioms Junction.Device2.capacity
#print axioms Junction.Device2.full_marks
#print axioms Junction.Device2.no_dock
#print axioms Junction.Device2.score_le
#print axioms Junction.Device2.pair_bound
#print axioms Junction.Device2.lost
#print axioms Junction.Device2.no_keep
#print axioms Junction.Device2.row_bound
#print axioms Junction.Device2.rows
#print axioms Junction.Device2.total_bound
#print axioms Junction.Device2.accounting
#print axioms Junction.Device2.error_free
#print axioms Junction.Device2.same_shift
#print axioms Junction.Device2.spend_cost
#print axioms Junction.Device2.grouping
#print axioms Junction.Device2.row_cost
#print axioms Junction.Device2.cost
#print axioms Junction.Device2.equality_on_support
#print axioms Junction.Device2.two_errors
#print axioms Junction.Device2.cannot_miss_one
#print axioms Junction.Device2.grouped_errors
#print axioms Junction.Device2.point
#print axioms Junction.Device2.ceiling_by_rows
#print axioms Junction.Device2.charge
#print axioms Junction.Device2.endpoints
#print axioms Junction.delivery_endpoint
#print axioms Junction.at_five
#print axioms Junction.at_six
#print axioms Junction.holds
#print axioms Junction.restores
#print axioms Junction.shift_hit
#print axioms Junction.serves
#print axioms Junction.collision
#print axioms Junction.collision_cost
#print axioms Junction.triples
#print axioms Junction.first_coord
#print axioms Junction.row_hits
#print axioms Junction.construction
#print axioms Junction.available
#print axioms Junction.points
#print axioms Junction.no_gate
#print axioms Junction.move_head
#print axioms Junction.optimum
#print axioms Junction.other_endpoint
