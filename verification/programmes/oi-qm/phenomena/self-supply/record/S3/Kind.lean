import Mathlib
/-! S3. (1) exact criterion for copying with known linear relations (additive rule); (2) limits by kind and disturbance. -/
namespace Kind
section criterion
variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]
/-- V: linear questions about the world, written at the reading tick. p: keep only the slots of part 1 (so x - p x lives on part 2). J: the known
relations.  "Part 1 determines f" is f ∈ range p ⊔ J, "part 2 determines f" is f ∈ ker p ⊔ J (COPY-1, `mem_of_determined`).  Both hold exactly when
f consists of the part-1 half of one known relation and the part-2 half of another. -/
theorem copied_iff (p : V →ₗ[K] V) (pp : ∀ x, p (p x) = p x) (J : Submodule K V) (f : V) :
    (f ∈ LinearMap.range p ⊔ J ∧ f ∈ LinearMap.ker p ⊔ J) ↔ ∃ j ∈ J, ∃ j' ∈ J, f = p j + (j' - p j') := by
  constructor
  · rintro ⟨a, b⟩
    obtain ⟨_, ⟨s, rfl⟩, j', hj', e'⟩ := Submodule.mem_sup.1 a
    obtain ⟨t, ht, j, hj, e⟩ := Submodule.mem_sup.1 b
    refine ⟨j, hj, j', hj', ?_⟩
    have e1 : p f = p j := by rw [← e, map_add, LinearMap.mem_ker.1 ht, zero_add]
    have e2 : p f = p s + p j' := by rw [← e', map_add, pp]
    rw [← e1, e2]; nth_rw 1 [← e']; abel
  · rintro ⟨j, hj, j', hj', rfl⟩
    refine ⟨Submodule.mem_sup.2 ⟨p (j - j'), ⟨_, rfl⟩, j', hj', by rw [map_sub]; abel⟩, Submodule.mem_sup.2 ⟨(j' - j) - p (j' - j), ?_, j, hj, by rw [map_sub]; abel⟩⟩
    rw [LinearMap.mem_ker, map_sub, pp, sub_self]
end criterion

section disturbance
/-- A device for sources with states S: fresh material A, prepared somewhere in `ready`, and one complete use. No reversibility, no locality. -/
structure Dev (S : Type) where
  A : Type
  ready : A → Prop
  act : S × A → S × A
variable {S X Y : Type}
/-- afterwards the material alone determines f of the original state -/
def Dev.reads (d : Dev S) (f : S → X) : Prop := ∃ r : d.A → X, ∀ s a, d.ready a → r (d.act (s, a)).2 = f s
/-- afterwards the source still has the value g it had before -/
def Dev.keeps (d : Dev S) (g : S → Y) : Prop := ∀ s a, d.ready a → g (d.act (s, a)).1 = g s
/-- first d, then e with its own independent material, the record of d left alone -/
def Dev.andThen (d e : Dev S) : Dev S where
  A := d.A × e.A
  ready a := d.ready a.1 ∧ e.ready a.2
  act w := ((e.act ((d.act (w.1, w.2.1)).1, w.2.2)).1, ((d.act (w.1, w.2.1)).2, (e.act ((d.act (w.1, w.2.1)).1, w.2.2)).2))
theorem reads_both {d e : Dev S} {f : S → X} {g : S → Y} (df : d.reads f) (dg : d.keeps g) (eg : e.reads g) :
    (d.andThen e).reads fun s => (f s, g s) := by
  obtain ⟨r, hr⟩ := df; obtain ⟨t, ht⟩ := eg
  exact ⟨fun a => (r a.1, t a.2), fun s a ha => Prod.ext (hr s a.1 ha.1) ((ht _ a.2 ha.2).trans (dg s a.1 ha.1))⟩
theorem keeps_both {d e : Dev S} {h : S → Y} (dh : d.keeps h) (eh : e.keeps h) : (d.andThen e).keeps h :=
  fun s a ha => (eh _ a.2 ha.2).trans (dh s a.1 ha.1)
/-- **A limit by kind is a disturbance limit.** Let a class of devices be closed under working one after the other. If its members can read g but never
the pair (f,g), then EVERY member that reads f changes g. -/
theorem limit_disturbs {C : Dev S → Prop} (closed : ∀ d e, C d → C e → C (d.andThen e)) {f : S → X} {g : S → Y}
    (cg : ∃ e, C e ∧ e.reads g) (never : ∀ d, C d → ¬ d.reads fun s => (f s, g s)) : ∀ d, C d → d.reads f → ¬ d.keeps g :=
  fun d hd hf hg => by obtain ⟨e, he, r⟩ := cg; exact never _ (closed d e hd he) (reads_both hf hg r)
/-- **No limit by kind for undisturbing observers.** If each question of a list that together fixes the state can be read by a member that leaves the
source state as it was, then one member reads the complete state and leaves it in place (and so
reads it again as often as fresh material allows). -/
theorem no_limit {C : Dev S → Prop} (closed : ∀ d e, C d → C e → C (d.andThen e)) (n : ℕ) (q : Fin (n+1) → S → X)
    (fix : Function.Injective fun s i => q i s) [Nonempty S]
    (each : ∀ i, ∃ d, C d ∧ d.reads (q i) ∧ d.keeps id) : ∃ d, C d ∧ d.reads id ∧ d.keeps id := by
  have : ∀ m (hm : m < n+1), ∃ d, C d ∧ d.keeps id ∧ d.reads fun s (i : Fin (m+1)) => q ⟨i, by omega⟩ s := by
    intro m
    induction m with
    | zero => intro hm; obtain ⟨d, a, ⟨r, hr⟩, c⟩ := each 0
              exact ⟨d, a, c, fun a _ => r a, fun s a ha => by
                funext i; have : (⟨i, by omega⟩ : Fin (n+1)) = 0 := by ext; simp
                show r (d.act (s, a)).2 = q ⟨i, _⟩ s; rw [this]; exact hr s a ha⟩
    | succ m ih =>
      intro hm; obtain ⟨d, a, k, r, hr⟩ := ih (by omega); obtain ⟨e, b, ⟨t, ht⟩, l⟩ := each ⟨m+1, hm⟩
      refine ⟨d.andThen e, closed d e a b, keeps_both k l, fun x i => if h : i.1 < m+1 then r x.1 ⟨i, h⟩ else t x.2, fun s x hx => ?_⟩
      funext i; dsimp only
      split
      · exact congrFun (hr s x.1 hx.1) _
      · have e1 : (⟨i, by omega⟩ : Fin (n+1)) = ⟨m+1, hm⟩ := by ext; simp; omega
        rw [e1]; have := ht (d.act (s, x.1)).1 x.2 hx.2
        rw [show (d.act (s, x.1)).1 = s from k s x.1 hx.1] at this
        have k' : (d.act (s, x.1)).1 = s := k s x.1 hx.1
        simpa [Dev.andThen, k'] using this
  obtain ⟨d, a, k, r, hr⟩ := this n (by omega)
  refine ⟨d, a, ⟨fun x => Function.invFun (fun s i => q i s) (r x), fun s x hx => ?_⟩, k⟩
  have e : r (d.act (s, x)).2 = fun i => q i s := hr s x hx
  show Function.invFun (fun s i => q i s) (r (d.act (s, x)).2) = s
  rw [e]; exact Function.leftInverse_invFun fix s
end disturbance
end Kind
#print axioms Kind.copied_iff
#print axioms Kind.limit_disturbs
#print axioms Kind.no_limit
