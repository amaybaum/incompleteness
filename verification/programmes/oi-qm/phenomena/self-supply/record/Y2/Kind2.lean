/-! Y2. What "a limit by kind implies disturbance" needs, and where a limit between the two slots of one cell can come from. Core Lean. -/
namespace Kind2
/-- same model as S3's `Kind.Dev`: material prepared in `ready`, one complete use -/
structure Dev (S : Type) where
  A : Type
  ready : A → Prop
  act : S × A → S × A
variable {S X Y : Type}
def Dev.reads (d : Dev S) (f : S → X) : Prop := ∃ r : d.A → X, ∀ s a, d.ready a → r (d.act (s, a)).2 = f s
def Dev.keeps (d : Dev S) (g : S → Y) : Prop := ∀ s a, d.ready a → g (d.act (s, a)).1 = g s
/-- COPY = the material shows f and the source still shows f: two holders -/
def Dev.copies (d : Dev S) (f : S → X) : Prop := d.reads f ∧ d.keeps f
def Dev.andThen (d e : Dev S) : Dev S where
  A := d.A × e.A
  ready a := d.ready a.1 ∧ e.ready a.2
  act w := ((e.act ((d.act (w.1, w.2.1)).1, w.2.2)).1, ((d.act (w.1, w.2.1)).2, (e.act ((d.act (w.1, w.2.1)).1, w.2.2)).2))
/-- **Version for copying.** In a class closed under working one after the other: if the pair (f,g) is never COPIED, then not both questions have a
copier that leaves the other question alone. -/
theorem copy_limit {C : Dev S → Prop} (closed : ∀ d e, C d → C e → C (d.andThen e)) {f : S → X} {g : S → Y}
    (never : ∀ d, C d → ¬ d.copies fun s => (f s, g s)) {d e : Dev S} (hd : C d) (he : C e) (df : d.copies f) (eg : e.copies g) :
    ¬ (d.keeps g ∧ e.keeps f) := by
  rintro ⟨dg, ef⟩
  obtain ⟨⟨r, hr⟩, kf⟩ := df; obtain ⟨⟨t, ht⟩, kg⟩ := eg
  refine never _ (closed d e hd he) ⟨⟨fun a => (r a.1, t a.2), fun s a ha => Prod.ext (hr s a.1 ha.1) ((ht _ a.2 ha.2).trans (dg s a.1 ha.1))⟩, fun s a ha => ?_⟩
  exact Prod.ext ((ef _ a.2 ha.2).trans (kf s a.1 ha.1)) ((kg _ a.2 ha.2).trans (dg s a.1 ha.1))
/-- the class "one two-state memory that can be made ready", defined without mentioning any question -/
def Small (d : Dev (Bool × Bool)) : Prop := (∃ a, d.ready a) ∧ ∃ h : d.A → Bool, ∀ a b, h a = h b → a = b
def rd (f : Bool × Bool → Bool) : Dev (Bool × Bool) := ⟨Bool, fun a => a = false, fun w => (w.1, xor w.2 (f w.1))⟩
/-- **Without closure the statement is false.** Every yes/no question is copied by a member that changes nothing at all, the pair by none. This is a limit of amount. -/
theorem amount_only : (∀ f, Small (rd f) ∧ (rd f).copies f ∧ (rd f).keeps id) ∧ ∀ d, Small d → ¬ d.reads id := by
  refine ⟨fun f => ⟨⟨⟨false, rfl⟩, id, fun _ _ h => h⟩, ⟨⟨id, fun s a h => by cases h; simp [rd]⟩, fun _ _ _ => rfl⟩, fun _ _ _ => rfl⟩, ?_⟩
  rintro d ⟨⟨a, ha⟩, h, inj⟩ ⟨r, hr⟩
  have sep : ∀ s s', h (d.act (s, a)).2 = h (d.act (s', a)).2 → s = s' := fun s s' q => by
    have := inj _ _ q; have x := hr s a ha; have y := hr s' a ha; rw [this] at x; exact x.symm.trans y
  have h1 := sep (false,false) (false,true); have h2 := sep (false,false) (true,false); have h3 := sep (false,true) (true,false)
  revert h1 h2 h3
  generalize h (d.act ((false,false), a)).2 = p; generalize h (d.act ((false,true), a)).2 = q; generalize h (d.act ((true,false), a)).2 = r
  revert p q r; decide
/-- **A hole in the model.** A device that can never be made ready "reads" and "keeps" everything. So S3's `limit_disturbs`, `no_limit` need "ready is not empty". -/
theorem empty_reads (S : Type) : ∃ d : Dev S, d.reads (id : S → S) ∧ d.keeps (id : S → S) :=
  ⟨⟨S, fun _ => False, id⟩, ⟨id, fun _ _ h => h.elim⟩, fun _ _ h => h.elim⟩
theorem ready_andThen {d e : Dev S} (hd : ∃ a, d.ready a) (he : ∃ a, e.ready a) : ∃ a, (d.andThen e).ready a := by
  obtain ⟨a, ha⟩ := hd; obtain ⟨b, hb⟩ := he; exact ⟨(a, b), ha, hb⟩

/-! ### the two half-worlds. c lives in half-world 1 (contents U), p in half-world 2 (contents V); at the reading tick part i sees `α i u c` and `β i v p`. -/
section tie
variable {U V C P A B D : Type}
/-- both parts determine f(c,p), any decoder, when half-world 1 is in some state of K and half-world 2 in some state of L, independently -/
def Both (α : Bool → U → C → A) (β : Bool → V → P → B) (K : U → Prop) (L : V → Prop) (f : C → P → D) : Prop :=
  ∀ i, ∃ dec : A → B → D, ∀ u v, K u → L v → ∀ c p, dec (α i u c) (β i v p) = f c p
/-- **No tie, no limit between the slots.** Class = set of untied preparations (K,L) in which half-world 1 of one member may be combined with half-world 2 of
another. If one member copies c and one copies p, by the same two parts at the same tick, then one member copies the complete state. -/
theorem no_tie {α : Bool → U → C → A} {β : Bool → V → P → B} {Cl : (U → Prop) → (V → Prop) → Prop}
    (mix : ∀ K L K' L', Cl K L → Cl K' L' → Cl K L') {K K' : U → Prop} {L L' : V → Prop} (h : Cl K L) (h' : Cl K' L')
    (nL : ∃ v, L v) (nK : ∃ u, K' u) (c0 : C) (p0 : P)
    (hc : Both α β K L fun c _ => c) (hp : Both α β K' L' fun _ p => p) :
    ∃ K L, Cl K L ∧ Both α β K L fun c p => (c, p) := by
  obtain ⟨v0, hv⟩ := nL; obtain ⟨u0, hu⟩ := nK
  refine ⟨K, L', mix _ _ _ _ h h', fun i => ?_⟩
  obtain ⟨d, hd⟩ := hc i; obtain ⟨e, he⟩ := hp i
  exact ⟨fun a b => (d a (β i v0 p0), e (α i u0 c0) b), fun u v ku lv c p => Prod.ext (hd u v0 ku hv c p0) (he u0 v hu lv c0 p)⟩
end tie
end Kind2
#print axioms Kind2.copy_limit
#print axioms Kind2.amount_only
#print axioms Kind2.empty_reads
#print axioms Kind2.no_tie
