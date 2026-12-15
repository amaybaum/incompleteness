import Std

/-!
# A shared binary decision followed by a common read

An arm includes all fixed disturbances and any designated intervention. Every
arm has its own view at the one variable decision. The same rule applies to
all of them. A trace is the entire response to a command, including failure.
Samples index the required reads. Give independent readers distinct tags
in the observation type. Omit a time tag when the same reader lacks a clock.

For a fixed rule the sample clause specializes the record criterion
MeasRec.holdsRecord_iff_pairs. The proof below uses only Std. The graph
argument implements the two-literal implication criterion of Aspvall,
Plass and Tarjan (1979). The last two theorems test whether a *particular*
pair can still be distinguished without changing the required service.
-/

namespace RecordUse

abbrev Lit (V : Type) := V × Bool

variable {H V T I O L : Type}

def opp (x : Lit V) : Lit V := (x.1, !x.2)

@[simp] theorem opp_opp (x : Lit V) : opp (opp x) = x := by
  simp [opp]

def Picks (p : V → Bool) (x : Lit V) : Prop := p x.1 = x.2

theorem picks_opp (p : V → Bool) (x : Lit V) :
    Picks p (opp x) ↔ ¬ Picks p x := by
  change p x.1 = (!x.2) ↔ ¬ p x.1 = x.2
  cases p x.1 <;> cases x.2 <;> decide

/-- All fields are fixed before selecting a rule. Even an unavailable
    command has a trace, but its availability check fails. -/
structure Service (H V T I O L : Type) where
  view : H → V
  run : H → Bool → T
  available : H → Bool → Prop
  good : H → T → Prop
  contrast : H → H → T → T → Prop
  arm : I → H
  observe : I → T → O
  want : I → L

namespace Service

variable (s : Service H V T I O L)

/-- A sample may be taken on any named arm at any specified cut. -/
def sample (i : I) (a : Bool) := s.observe i (s.run (s.arm i) a)

def outcome (p : V → Bool) (h : H) := s.run h (p (s.view h))

def Works (p : V → Bool) : Prop :=
  (∀ h, s.available h (p (s.view h)) ∧ s.good h (s.outcome p h)) ∧
  (∀ h k, s.contrast h k (s.outcome p h) (s.outcome p k)) ∧
  ∃ d : O → L, ∀ i, d (s.observe i (s.outcome p (s.arm i))) = s.want i

/-- The indices retain the actual arms or samples that forbid each choice. -/
inductive Clash : Lit V → Lit V → Prop where
  | failed (h : H) (a : Bool)
      (bad : ¬ (s.available h a ∧ s.good h (s.run h a))) :
      Clash (s.view h, a) (s.view h, a)
  | mismatch (h k : H) (a b : Bool)
      (bad : ¬ s.contrast h k (s.run h a) (s.run k b)) :
      Clash (s.view h, a) (s.view k, b)
  | collision (i j : I) (a b : Bool)
      (same : s.sample i a = s.sample j b) (diff : s.want i ≠ s.want j) :
      Clash (s.view (s.arm i), a) (s.view (s.arm j), b)

def Avoids (p : V → Bool) : Prop :=
  ∀ x y, s.Clash x y → Picks p x → Picks p y → False

theorem avoids_of_works {p : V → Bool} (w : s.Works p) : s.Avoids p := by
  obtain ⟨one, two, d, hd⟩ := w
  intro x y c
  cases c with
  | failed h a bad =>
    intro ha _
    change p (s.view h) = a at ha
    subst a
    exact bad (one h)
  | mismatch h k a b bad =>
    intro ha hb
    change p (s.view h) = a at ha
    change p (s.view k) = b at hb
    subst a b
    exact bad (two h k)
  | collision i j a b same diff =>
    intro ha hb
    change p (s.view (s.arm i)) = a at ha
    change p (s.view (s.arm j)) = b at hb
    subst a b
    exact diff (((hd i).symm.trans (congrArg d same)).trans (hd j))

theorem works_of_avoids [Nonempty L] {p : V → Bool} (safe : s.Avoids p) :
    s.Works p := by
  classical
  refine ⟨?_, ?_, ?_⟩
  · intro h
    exact Classical.byContradiction fun bad =>
      safe _ _ (.failed h (p (s.view h)) bad) rfl rfl
  · intro h k
    exact Classical.byContradiction fun bad =>
      safe _ _ (.mismatch h k (p (s.view h)) (p (s.view k)) bad) rfl rfl
  · let obs := fun i => s.observe i (s.outcome p (s.arm i))
    have unique : ∀ i j, obs i = obs j → s.want i = s.want j := by
      intro i j same
      exact Classical.byContradiction fun diff =>
        safe _ _ (.collision i j (p (s.view (s.arm i))) (p (s.view (s.arm j)))
          same diff) rfl rfl
    refine ⟨fun o => if h : ∃ i, obs i = o then s.want h.choose
                      else Classical.choice (inferInstance : Nonempty L), ?_⟩
    intro i
    have hit : ∃ j, obs j = obs i := ⟨i, rfl⟩
    change (if h : ∃ j, obs j = obs i then s.want h.choose
            else Classical.choice (inferInstance : Nonempty L)) = s.want i
    rw [dif_pos hit]
    exact unique _ _ hit.choose_spec

/-- A forbidden pair gives both implications. Repeating one literal handles
    a single failure. -/
def Edge (x y : Lit V) : Prop := s.Clash x (opp y) ∨ s.Clash (opp y) x

inductive Path : Lit V → Lit V → Prop where
  | stay (x) : Path x x
  | step {x y z} : Path x y → s.Edge y z → Path x z

variable {s} {x y z : Lit V}

theorem Path.follow (h : s.Path x y) (k : s.Path y z) : s.Path x z := by
  induction k with
  | stay => exact h
  | step _ e ih => exact .step ih e

theorem Edge.reverse (e : s.Edge x y) : s.Edge (opp y) (opp x) := by
  rw [Edge, opp_opp]
  exact Or.symm e

theorem Path.reverse (h : s.Path x y) : s.Path (opp y) (opp x) := by
  induction h with
  | stay => exact .stay _
  | step _ e ih => exact (Path.step (.stay _) e.reverse).follow ih

variable (s)

def Closed (P : Lit V → Prop) : Prop :=
  ∀ x y, P x → s.Path x y → P y

theorem closed_of_works {p : V → Bool} (w : s.Works p) :
    s.Closed (Picks p) := by
  have avoid := s.avoids_of_works w
  intro u v hu path
  induction path with
  | stay => exact hu
  | step _ e ih =>
    apply Classical.byContradiction
    intro hn
    have rev := (picks_opp p _).mpr hn
    exact e.elim (fun bad => avoid _ _ bad ih rev) (fun bad => avoid _ _ bad rev ih)

theorem works_of_closed [Nonempty L] {p : V → Bool} (c : s.Closed (Picks p)) :
    s.Works p := by
  apply s.works_of_avoids
  intro u v bad hu hv
  have e : s.Edge u (opp v) := Or.inl (by rw [opp_opp]; exact bad)
  exact (picks_opp p v).mp (c u _ hu (.step (.stay u) e)) hv

/-- A rule cannot select both ends of a forbidden implication. -/
theorem blocks {p : V → Bool} (w : s.Works p) (hx : Picks p x)
    (hy : Picks p y) : ¬ s.Path x (opp y) :=
  fun h => (picks_opp p y).mp (s.closed_of_works w x _ hx h) hy

def Clear : Prop := ∀ x, s.Path x (opp x) → s.Path (opp x) x → False

theorem necessary (ok : ∃ p, s.Works p) : s.Clear := by
  obtain ⟨p, hp⟩ := ok
  intro u forward back
  by_cases hu : Picks p u
  · exact s.blocks hp hu hu forward
  · exact hu (s.closed_of_works hp _ _ ((picks_opp p u).mpr hu) back)

/-- Consistency of a partial set of selected literals. -/
def Consistent (P : Lit V → Prop) : Prop := ∀ u, P u → ¬ P (opp u)

/-- If a side cannot force its opposite and the opposite has not yet
    been chosen, all consequences of this side can safely be added. -/
theorem grow {P : Lit V → Prop} (c : s.Closed P) (k : Consistent P)
    (new : ¬ P (opp x)) (safe : ¬ s.Path x (opp x)) :
    s.Closed (fun u => P u ∨ s.Path x u) ∧
    Consistent (fun u => P u ∨ s.Path x u) := by
  constructor
  · intro u v pu h
    exact pu.elim (fun p => Or.inl (c u v p h)) (fun q => Or.inr (q.follow h))
  · intro u pu pv
    rcases pu with old | path <;> rcases pv with prev | back
    · exact k u old prev
    · have step := back.reverse
      rw [opp_opp] at step
      exact new (c _ _ old step)
    · exact new (c _ _ prev path.reverse)
    · have step := back.reverse
      rw [opp_opp] at step
      exact safe (path.follow step)

/-- Walk the given list once. No enumeration of starts is assumed. -/
theorem complete (ok : s.Clear) (vs : List V) {P : Lit V → Prop}
    (c : s.Closed P) (k : Consistent P) :
    ∃ Q, s.Closed Q ∧ Consistent Q ∧ (∀ u, P u → Q u) ∧
      ∀ v ∈ vs, ∃ a, Q (v, a) := by
  induction vs with
  | nil => exact ⟨P, c, k, fun _ h => h, by simp⟩
  | cons v vs ih =>
    obtain ⟨Q, cq, kq, includes, covers⟩ := ih
    have side : ∃ b, ¬ s.Path (v, b) (opp (v, b)) := by
      by_cases h : s.Path (v, false) (opp (v, false))
      · exact ⟨true, ok (v, false) h⟩
      · exact ⟨false, h⟩
    obtain ⟨b, safe⟩ := side
    by_cases already : Q (opp (v, b))
    · refine ⟨Q, cq, kq, includes, ?_⟩
      intro u hu
      rcases List.mem_cons.mp hu with eq | tail
      · subst u
        exact ⟨!b, already⟩
      · exact covers u tail
    · obtain ⟨cn, kn⟩ := s.grow cq kq already safe
      refine ⟨_, cn, kn, fun u hu => Or.inl (includes u hu), ?_⟩
      intro u hu
      rcases List.mem_cons.mp hu with eq | tail
      · subst u
        exact ⟨b, Or.inr (.stay _)⟩
      · obtain ⟨a, ha⟩ := covers u tail
        exact ⟨a, Or.inl ha⟩

/-- A preassigned family of command choices extends to a working rule
    provided no one of them forces the opposite of another (or itself). -/
theorem extend [Nonempty L] (vs : List V) (all : ∀ v, v ∈ vs) (ok : s.Clear)
    (R : Lit V → Prop) (compatible : ∀ a b, R a → R b → ¬ s.Path a (opp b)) :
    ∃ p, s.Works p ∧ ∀ a, R a → Picks p a := by
  let P := fun u => ∃ a, R a ∧ s.Path a u
  have c : s.Closed P := by
    rintro _ _ ⟨a, ha, h⟩ step
    exact ⟨a, ha, h.follow step⟩
  have k : Consistent P := by
    rintro u ⟨a, ha, h⟩ ⟨b, hb, back⟩
    exact compatible b a hb ha (back.follow h.reverse)
  obtain ⟨Q, cq, kq, incl, cover⟩ := s.complete ok vs c k
  have total : ∀ v, ∃ a, Q (v, a) := fun v => cover v (all v)
  let p := fun v => (total v).choose
  have selected : ∀ a, Q a → Picks p a := by
    intro a ha
    apply Classical.byContradiction
    intro hn
    have eq : p a.1 = (!a.2) := (picks_opp p a).mpr hn
    apply kq a ha
    change Q (a.1, !a.2)
    rw [← eq]
    exact (total a.1).choose_spec
  refine ⟨p, s.works_of_closed ?_, fun a ha => selected a (incl a ⟨a, ha, .stay a⟩)⟩
  rintro ⟨v, b⟩ y hb path
  change p v = b at hb
  subst b
  exact selected y (cq _ _ (total v).choose_spec path)

theorem sufficient [Nonempty L] (vs : List V) (all : ∀ v, v ∈ vs) (ok : s.Clear) :
    ∃ p, s.Works p := by
  obtain ⟨p, w, _⟩ := s.extend vs all ok (fun _ => False) (fun _ _ h => h.elim)
  exact ⟨p, w⟩

/-- The two proposed choices are not individually or jointly excluded.
    Path reversal covers the other ordering. -/
def Fit (u v : Lit V) : Prop :=
  (¬ s.Path u (opp u)) ∧ (¬ s.Path v (opp v)) ∧ (¬ s.Path u (opp v))

variable {R : Type}

/-- Test a single extra separation on two named arms with fixed readouts.
    The service already includes the required action and all its controls. -/
def Candidate (h k : H) (left right : T → R) : Prop :=
  ∃ a b, left (s.run h a) ≠ right (s.run k b) ∧ s.Fit (s.view h, a) (s.view k, b)

theorem pair_necessary (h k : H) (left right : T → R)
    (keep : ∃ p, s.Works p ∧ left (s.outcome p h) ≠ right (s.outcome p k)) :
    s.Candidate h k left right := by
  obtain ⟨p, w, diff⟩ := keep
  have u : Picks p (s.view h, p (s.view h)) := rfl
  have v : Picks p (s.view k, p (s.view k)) := rfl
  exact ⟨_, _, diff, s.blocks w u u, s.blocks w v v, s.blocks w u v⟩

theorem pair_sufficient [Nonempty L] (vs : List V) (all : ∀ v, v ∈ vs)
    (base : ∃ p, s.Works p) (h k : H) (left right : T → R)
    (candidate : s.Candidate h k left right) :
    ∃ p, s.Works p ∧ left (s.outcome p h) ≠ right (s.outcome p k) := by
  obtain ⟨a, b, diff, aa, bb, ab⟩ := candidate
  let u := (s.view h, a)
  let v := (s.view k, b)
  have ba : ¬ s.Path v (opp u) := by
    intro bad
    have undo := bad.reverse
    rw [opp_opp] at undo
    exact ab undo
  have compat : ∀ x y, (x = u ∨ x = v) → (y = u ∨ y = v) → ¬ s.Path x (opp y) := by
    rintro _ _ (rfl | rfl) (rfl | rfl)
    · exact aa
    · exact ab
    · exact ba
    · exact bb
  obtain ⟨p, w, chosen⟩ := s.extend vs all (s.necessary base) _ compat
  have hp : p (s.view h) = a := chosen u (Or.inl rfl)
  have kp : p (s.view k) = b := chosen v (Or.inr rfl)
  refine ⟨p, w, ?_⟩
  unfold outcome
  rw [hp, kp]
  exact diff

end Service
end RecordUse

#print axioms RecordUse.Service.necessary
#print axioms RecordUse.Service.sufficient
#print axioms RecordUse.Service.pair_necessary
#print axioms RecordUse.Service.pair_sufficient
