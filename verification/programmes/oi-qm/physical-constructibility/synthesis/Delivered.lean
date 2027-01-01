import Reachable

/- Cut 6, command j supplied, cut 7. A menu L is fixed by the wiring.
   A reply includes C (comparison) and H (requested output). Stopping
   reads the pair of physical records. D describes the untested fibres.
   Equality of preparations does not require equality of D. -/
namespace PC.Delivered
open Joint
abbrev Word := Bool × Bool

def words : Alphabet Word where
  items := [(false,false),(false,true),(true,false),(true,true)]
  distinct := by decide
  complete := by rintro ⟨a,b⟩; cases a <;> cases b <;> decide

structure Prep (D : Type) where
  used : Bool
  w : Word → Rat
  fibre : Word → D

variable {D : Type}

def reply (L : Word → Bool) (j : Bool) (z : Word) : Word :=
  (z.1 ^^ z.2, L z ^^ j)

def sum (p : Prep D) := total words.items p.w
def ok (p : Prep D) := sum p = 1 ∧ ∀ z, 0 ≤ p.w z
def keep (p : Prep D) : Option Word → Rat
  | none => if p.used then sum p else 0
  | some z => p.w z

def restrict (L : Word → Bool) (p : Prep D) (j : Bool) (b : Word) : Prep D :=
  ⟨true,fun z => if reply L j z = b then p.w z else 0,p.fibre⟩
def unitMass (p : Prep D) : Prep D :=
  ⟨p.used,fun z => p.w z / sum p,p.fibre⟩
def ending : Tree Bool Word Unit → Prop
  | .stop _ => True
  | .step _ _ => False

def legal (L : Word → Bool) (p : Prep D) : Tree Bool Word Unit → Prop
  | .stop _ => True
  | .step j more => p.used = false ∧ ∀ b, 0 < sum (restrict L p j b) → ending (more b)

def model (D : Type) (L : Word → Bool) :
    Model (Prep D) (Option Word) Bool Word Unit Word where
  reports := words
  replies := words
  reachable := ok
  mass := sum
  weight := keep
  action p _ := p.used = false
  terminal _ _ := True
  legal := legal L
  update := restrict L
  posterior p _ := unitMass p
  read p _ := p.w

variable (L : Word → Bool)

theorem norm (p : Prep D) (h : 0 < sum p) : sum (unitMass p) = 1 := by
  have scale (l : List Word) :
      total l (unitMass p).w = total l p.w * (sum p)⁻¹ := by
    induction l with
    | nil => exact (Rat.zero_mul _).symm
    | cons a l ih =>
      rw [total,total,ih,Rat.add_mul]
      exact congrArg (fun t => t + _) (Rat.div_def (p.w a) (sum p))
  exact (scale words.items).trans (Rat.mul_inv_cancel _ (Rat.ne_of_gt h))

theorem nn (p : Prep D) (hp : ok p) (j : Bool) (b z : Word) :
    0 ≤ (restrict L p j b).w z := by
  simp only [restrict]
  split
  · exact hp.2 z
  · exact Rat.le_refl

theorem closed : Closed (model D L) := by
  intro p hp j _ b h
  let r := restrict L p j b
  change 0 < sum r at h
  refine ⟨⟨norm r h,?_⟩, norm r h, ?_⟩
  · intro z
    change 0 ≤ r.w z / sum r
    rw [Rat.div_def]
    exact Rat.mul_nonneg (nn L p hp j b z) (Rat.le_of_lt (Rat.inv_pos.mpr h))
  · funext z
    change keep (unitMass r) z = keep r z / sum r
    cases z with
    | some => rfl
    | none =>
      change sum (unitMass r) = sum r / sum r
      rw [norm r h,Rat.div_def,Rat.mul_inv_cancel _ (Rat.ne_of_gt h)]

theorem same {p q : Prep D} (h : Matched (model D L) p q) :
    p.w = q.w ∧ p.used = q.used := by
  have e : keep p = keep q := h.2.2.2
  refine ⟨funext fun z => congrFun e (some z),?_⟩
  have a := congrFun e none
  have hp : ok p := h.1
  have hq : ok q := h.2.1
  simp only [keep,hp.1,hq.1] at a
  cases u : p.used <;> cases v : q.used <;> simp [u,v] at a ⊢

theorem menus : Menu (model D L) := by
  intro p q h
  exact ⟨fun _ => iff_of_eq (congrArg (· = false) (same L h).2),fun _ => Iff.rfl⟩

theorem branch : Branch (model D L) := by
  intro p q h j _ _ b
  have e := (same L h).1
  constructor
  · simp only [model,sum,restrict,e]
  · funext k
    cases k <;> simp only [model,keep,sum,restrict,e]

theorem covered : Coverage (model D L) := by
  intro p q h _ _ _ z
  exact congrFun (same L h).1 z

theorem composed : Composition (model D L) := by
  constructor
  · intro p hp v
    exact Iff.rfl
  · intro p hp u next
    apply and_congr_right
    intro _
    apply forall_congr'
    intro b
    apply forall_congr'
    intro _
    cases next b <;> simp [ending,model,legal,unitMass,restrict]

theorem partition (p : Prep D) (j : Bool) (l : List Word) :
    total words.items (fun b => total l (restrict L p j b).w) = total l p.w := by
  induction l with
  | nil => simp [words,total,Rat.zero_add]
  | cons z zs ih =>
    have splitSum (m : List Word) :
        total m (fun b => total (z::zs) (restrict L p j b).w) =
        total m (fun b => (restrict L p j b).w z) +
        total m (fun b => total zs (restrict L p j b).w) := by
      induction m with
      | nil => simp [total,Rat.zero_add]
      | cons a m im => rw [total, im, total, total, total]; ac_rfl
    rw [splitSum, ih, total]
    congr 1
    simp only [restrict,words,total]
    obtain ⟨a,b⟩ := reply L j z
    cases a <;> cases b <;> simp [Rat.zero_add,Rat.add_zero]

theorem balanced : Balance (model D L) := by
  constructor
  · intro p hp
    change 0 ≤ sum p ∧ sum p ≤ 1
    rw [(show ok p from hp).1]; decide
  · intro p hp _ _
    exact ⟨rfl,(show ok p from hp).2⟩
  · intro p hp j _
    refine ⟨partition L p j words.items,?_⟩
    intro b
    change 0 ≤ total words.items (restrict L p j b).w
    generalize words.items = l
    induction l with
    | nil => exact Rat.le_refl
    | cons z l ih => exact Rat.add_nonneg (nn L p hp j b z) ih

/-- Exact recorded laws and normalized conditional branches, even with
    different compatible hidden fibres. Only the specified one-use menu. -/
theorem substitute (p q : Prep D) (hp : ok p) (hq : ok q) (t : Tree Bool Word Unit)
    (eq : p.w = q.w) (phase : p.used = q.used) :
    (legal L p t ↔ legal L q t) ∧ (legal L p t →
      records (model D L) t p = records (model D L) t q ∧
      Valid (records (model D L) t p) (sum p) ∧ Valid (records (model D L) t q) (sum q)) := by
  apply reachable_joint_records _ (menus L) (branch L) (closed L) (composed L)
    (covered L) (balanced L)
  refine ⟨hp,hq,?_⟩
  have a : sum p = sum q := hp.1.trans hq.1.symm
  exact ⟨a,funext fun k => by cases k <;> simp [model,keep,a,eq,phase]⟩

theorem necessary (p q : Prep D)
    (h : records (model D L) (.stop ()) p = records (model D L) (.stop ()) q) :
    p.w = q.w := by
  funext z
  have h' := List.map_inj_left.mp h z (words.complete z)
  exact congrArg Prod.snd h'

/-- Local path equations on the six edges exercised before the use.
    No statement about graph construction, guard switching or sorting. -/
structure Arm where
  q : Nat → Nat → Bool
  p : Nat → Nat → Bool
  advance : ∀ d t, 2 ≤ d → d+t = 7 →
    q d (t+1) = (q (d-1) t ^^ q (d+1) t ^^ p d t)
  delay : ∀ d t, 1 ≤ d → d+t = 6 → p d (t+1) = q d t
  tail : (q 8 0 ^^ p 7 0) = false

theorem incoming (a : Arm) (d t : Nat) (lo : 2 ≤ d) (ht : d+t = 8) :
    (a.q d t ^^ a.p (d-1) t) = false := by
  induction t generalizing d with
  | zero =>
    have hd : d = 8 := by omega
    subst d
    exact a.tail
  | succ t ih =>
    rw [a.advance d t lo (by omega),a.delay (d-1) t (by omega) (by omega)]
    have k := ih (d+1) (by omega) (by omega)
    simp only [Nat.add_sub_cancel] at k
    have rot (x y z : Bool) : (x ^^ y ^^ z ^^ x) = (y ^^ z) := by decide +revert
    exact (rot _ _ _).trans k

theorem perform (c r : Arm) (z : Word) (j : Bool)
    (hc : c.q 1 7 = (z.1 ^^ z.2 ^^ c.q 2 6 ^^ c.p 1 6))
    (hr : r.q 1 7 = (L z ^^ j ^^ r.q 2 6 ^^ r.p 1 6)) :
    (c.q 1 7,r.q 1 7) = reply L j z := by
  have red (a : Arm) (x : Bool) : (x ^^ a.q 2 6 ^^ a.p 1 6) = x := by
    rw [Bool.xor_assoc,show (a.q 2 6 ^^ a.p 1 6) = false from incoming a 2 6 (by decide) rfl]
    simp
  rw [hc,hr,red,red]
  rfl

theorem select_identity (x y j : Bool) :
    (if j then y else x) = (x ^^ (j && (x ^^ y))) := by decide +revert

/-- Mixed difference of the selector is one. -/
theorem no_switch (f : Bool → Bool → Bool → Bool)
    (sameCommand : ∀ x y, (f x y false ^^ f x y true) = (f false false false ^^ f false false true))
    (ideal : ∀ x y j, f x y j = if j then y else x) : False := by
  have h := sameCommand true false
  simp [ideal] at h

#print axioms necessary
#print axioms perform
#print axioms select_identity
#print axioms no_switch
#print axioms substitute
end PC.Delivered
