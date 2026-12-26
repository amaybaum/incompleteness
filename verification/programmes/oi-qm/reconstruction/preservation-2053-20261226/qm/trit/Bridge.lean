import Compile
/-! Exact correspondence to the inherited record propositions. No converse
to unrestricted split measurements is asserted. -/
open Lean.Grind Std Join Distill Records SplitCompare Maximal T9 T9Mask T9Circuit T9Compile
namespace T9Bridge
variable {R : Type}

theorem plan_min (t : Plan R) : 2 ≤ t.supply.labels.length := by
  induction t with
  | pair _ => exact Nat.le_refl _
  | triple _ => exact Nat.le_succ 2
  | step _ _ l r ih jh =>
    change 2 ≤ (l.supply.labels ++ r.supply.labels).length
    rw [List.length_append]; omega

theorem finish_min (f : Finish R) : 2 ≤ f.supply.labels.length := by
  cases f with
  | x _ t | y _ t => exact plan_min t
  | cmp _ _ t v =>
    change 2 ≤ (t.supply.labels ++ [v]).length
    rw [List.length_append]
    have := plan_min t
    omega

variable [Field R] {S : Fam R}

theorem read_plan {u : Grid R} {a} (h : RawTree S u a) :
    ∃ t : Plan R, t.grid = u ∧ t.supply.labels = a ∧ ∀ w ∈ a, S w := by
  induction h with
  | pair w hw => exact ⟨.pair w,rfl,rfl,by simp [hw]⟩
  | triple w hw => exact ⟨.triple w,rfl,rfl,by simp [hw]⟩
  | step b s _ _ ih jh =>
    obtain ⟨l,rfl,rfl,hl⟩ := ih
    obtain ⟨r,rfl,rfl,hr⟩ := jh
    exact ⟨.step b s l r,rfl,rfl,fun w hw => (List.mem_append.mp hw).elim (hl w) (hr w)⟩

theorem read_finish {p : R} {a} (h : Raw S p a) :
    ∃ f : Finish R, f.scalar = p ∧ f.supply.labels = a ∧ ∀ w ∈ a, S w := by
  cases h with
  | x i tree =>
    obtain ⟨t,rfl,rfl,h⟩ := read_plan tree
    exact ⟨.x i t,rfl,rfl,h⟩
  | y j tree =>
    obtain ⟨t,rfl,rfl,h⟩ := read_plan tree
    exact ⟨.y j t,rfl,rfl,h⟩
  | @cmp _ _ v i j tree hv =>
    obtain ⟨t,rfl,rfl,h⟩ := read_plan tree
    refine ⟨.cmp i j t v,rfl,rfl,?_⟩
    intro w hw
    rcases List.mem_append.mp hw with g|g
    · exact h w g
    · rw [List.mem_singleton.mp g]; exact hv

theorem write_plan (t : Plan R) (h : ∀ w ∈ t.supply.labels, S w) :
    RawTree S t.grid t.supply.labels := by
  induction t with
  | pair w => exact .pair w (h w (by simp [Plan.supply,Supply.labels]))
  | triple w => exact .triple w (h w (by simp [Plan.supply,Supply.labels]))
  | step b s l r ih jh =>
    exact .step b s (ih (fun w hw => h w (List.mem_append.mpr (.inl hw))))
      (jh (fun w hw => h w (List.mem_append.mpr (.inr hw))))

theorem write_finish (f : Finish R) (h : ∀ w ∈ f.supply.labels, S w) :
    Raw S f.scalar f.supply.labels := by
  cases f with
  | x i t => exact .x i (write_plan t h)
  | y j t => exact .y j (write_plan t h)
  | cmp i j t v =>
    exact .cmp i j (write_plan t (fun w hw => h w (List.mem_append.mpr (.inl hw))))
      (h v (List.mem_append.mpr (.inr (List.mem_singleton.mpr rfl))))

theorem tree_global {u : Grid R} {a} (h : RawTree S u a) :
    ∃ t : Plan R, t.supply.labels = a ∧ (∀ w ∈ a, S w) ∧
      InverseTranspose t.supply.layout (.fork .single t.code.aux) t.code.p.G t.code.p.H ∧
      (∀ k : Tab R, moment t.supply t.code k = sigma (fun x y => cell u x y * k x y)) ∧
      (∀ i j, projected t.supply t.code i j = cell u i j) := by
  obtain ⟨t,rfl,rfl,h⟩ := read_plan h
  exact ⟨t,rfl,h,t.global⟩

theorem raw_global {p : R} {a} (h : Raw S p a) :
    ∃ f : Finish R, f.supply.labels = a ∧ (∀ w ∈ a, S w) ∧
      InverseTranspose f.supply.layout f.code.out f.code.p.G f.code.p.H ∧
      fibre f.supply f.code.out f.code.p.G f.code.p.H f.code.tests = p := by
  obtain ⟨f,rfl,rfl,h⟩ := read_finish h
  exact ⟨f,rfl,h,f.global⟩

theorem compiled {p : R} {a} (h : Branches.Record S p a) :
    ∃ f : Finish R, f.supply.labels = a ∧ (∀ w ∈ a, S w) ∧
      InverseTranspose f.supply.layout f.code.out f.code.p.G f.code.p.H ∧
      fibre f.supply f.code.out f.code.p.G f.code.p.H f.code.tests = p :=
  raw_global (Records.compile h)

theorem no_unary {p : R} (w : Tab R) : ¬Raw S p [w] := by
  intro h
  obtain ⟨f,_,a,_⟩ := read_finish h
  have small := finish_min f
  rw [a] at small
  exact Nat.not_succ_le_self 1 small

variable [LE R]

theorem pure_iff (w : Tab R) : PureTest w ↔
    ∀ f : Finish R, (∀ v ∈ f.supply.labels, v = w) → 0 ≤ f.weight := by
  constructor
  · intro h f hf
    rw [f.correct]
    exact h _ _ (write_finish f hf)
  · intro h p a ha
    obtain ⟨f,rfl,rfl,hf⟩ := read_finish ha
    rw [← f.correct]
    exact h f hf

inductive Expanded (S : Fam R) : R → Prop where
 | leaf (f : Finish R) : (∀ w ∈ f.supply.labels, S w) → Expanded S f.weight
 | add {p q} : Expanded S p → Expanded S q → Expanded S (p+q)
 | mul {p} (k : R) : 0 ≤ k → Expanded S p → Expanded S (k*p)

variable [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem expansion {p : R} (h : Generated.Result S p) : Expanded S p := by
  have e := Records.expansion h
  clear h
  induction e with
  | leaf r _ _ =>
    obtain ⟨f,rfl,rfl,hf⟩ := read_finish r
    rw [← f.correct]
    exact .leaf f hf
  | add _ _ ih jh => exact .add ih jh
  | mul k hk _ ih => exact .mul k hk ih

theorem extract {p : R} (h : Generated.Result S p) (neg : p < 0) :
    ∃ f : Finish R, (∀ w ∈ f.supply.labels, S w) ∧
      InverseTranspose f.supply.layout f.code.out f.code.p.G f.code.p.H ∧
      fibre f.supply f.code.out f.code.p.G f.code.p.H f.code.tests < 0 := by
  obtain ⟨q,a,r,_,_,hq⟩ := Records.extract h neg
  obtain ⟨f,rfl,hf,valid,e⟩ := raw_global r
  exact ⟨f,hf,valid,e.symm ▸ hq⟩

end T9Bridge
