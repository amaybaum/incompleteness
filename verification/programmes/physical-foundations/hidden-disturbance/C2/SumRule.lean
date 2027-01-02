/-! THE SUM RULE FOR LINKED BODIES.  Core Lean.
A preparation v is an unnormalised law of runs; nothing about its nature is assumed (no quantum rule, no single-answer description).
tot v: chance of the runs.  C b v: the runs in which the comparison showed b, as they are afterwards.
f b v: chance that the two single answers, read now, have the product b.  Everything is meant beside whatever else is kept: v may be sorted by any earlier or distant answer. -/
namespace SumRule
variable {V : Type} (tot : V → Rat) (C : Bool → V → V) (f : Bool → V → Rat)
/-- the comparison has the law of the product of the single answers, for this preparation -/
def Rule (v : V) : Prop := ∀ b, tot (C b v) = f b v
/-- a comparison is borne out: the single answers read afterwards have the product it showed, in every run -/
def Confirmed (v : V) : Prop := ∀ b, f (!b) (C b v) = 0
/-- reading the comparison, answer not used, leaves the law of the product of the single answers as it was -/
def Gentle (v : V) : Prop := ∀ b, f b (C true v) + f b (C false v) = f b v
/-- a second comparison shows the same -/
def Repeats (v : V) : Prop := ∀ b, tot (C (!b) (C b v)) = 0
/-- **What a broken sum rule is**: disturbance of the product by the comparison, plus wrong confirmations. No assumption except that two single answers always have a product. -/
theorem defect (all : ∀ v, f true v + f false v = tot v) (v : V) (b : Bool) :
    tot (C b v) - f b v = (f b (C true v) + f b (C false v) - f b v) + (f (!b) (C b v) - f b (C (!b) v)) := by
  have h := all (C b v); cases b <;> simp <;> grind
/-- confirmed + gentle ⇒ rule, preparation by preparation -/
theorem rule_of_confirmed (all : ∀ v, f true v + f false v = tot v) {v : V} (c : Confirmed C f v) (g : Gentle C f v) : Rule tot C f v := by
  intro b; have d := defect tot C f all v b; have h := g b; have k := c b; have l := c (!b)
  cases b <;> simp at * <;> grind
/-- the other way: the rule for every preparation, sorted ones included, and repeatable comparisons ⇒ confirmed and gentle -/
theorem confirmed_of_rule (r : ∀ v, Rule tot C f v) (p : ∀ v, Repeats tot C v) : ∀ v, Confirmed C f v := by
  intro v b; rw [← r (C b v) (!b)]; exact p v b
theorem gentle_of_rule (all : ∀ v, f true v + f false v = tot v) (r : ∀ v, Rule tot C f v) (p : ∀ v, Repeats tot C v) : ∀ v, Gentle C f v := by
  intro v b
  have d := defect tot C f all v b; have c := confirmed_of_rule tot C f r p v; have h := r v b; have k := c b; have l := c (!b)
  cases b <;> simp at * <;> grind
theorem repeats_of_confirmed (r : ∀ v, Rule tot C f v) (c : ∀ v, Confirmed C f v) : ∀ v, Repeats tot C v := by
  intro v b; rw [r (C b v) (!b)]; exact c v b
/-- **Beside a distant answer**: D d sorts by a distant answer read *after* the comparison. If the order of the two separate acts doesn't show, the rule for the sorted preparation gives the rule beside the distant answer. -/
theorem beside (D : Bool → V → V) (ex : ∀ v b d, tot (D d (C b v)) = tot (C b (D d v))) (v : V) (r : ∀ d, Rule tot C f (D d v)) :
    ∀ b d, tot (D d (C b v)) = f b (D d v) := fun b d => by rw [ex]; exact r d b
/-- **Mixing**: if the rule holds for two preparations, it holds for their mixture (the device can't tell which was taken). -/
theorem mixing (add : V → V → V) (ht : ∀ b u v, tot (C b (add u v)) = tot (C b u) + tot (C b v)) (hf : ∀ b u v, f b (add u v) = f b u + f b v)
    {u v : V} (ru : Rule tot C f u) (rv : Rule tot C f v) : Rule tot C f (add u v) := fun b => by rw [ht, hf, ru, rv]

/-! ### Certainties spread to every part, averages don't -/
/-- What can be got from a start e by contacts K q b (contact q, answer b, runs sorted by it) -/
inductive Got {Q : Type} (K : Q → Bool → V → V) (e : V) : V → Prop
  | start : Got K e e
  | act (q b v) : Got K e v → Got K e (K q b v)
/-- e is kept by every contact if its answer isn't used. Then whatever is got from e by any plan is a part of e, and an event that never happens in e never happens there. -/
theorem certainty_spreads {Q : Type} (add : V → V → V) (K : Q → Bool → V → V) (hK : ∀ q b u v, K q b (add u v) = add (K q b u) (K q b v))
    (comm : ∀ u v, add u v = add v u) (assoc : ∀ u v w, add (add u v) w = add u (add v w)) (e : V) (keep : ∀ q, add (K q true e) (K q false e) = e)
    (n : V → Rat) (nn : ∀ v, 0 ≤ n v) (na : ∀ u v, n (add u v) = n u + n v) (z : n e = 0) : ∀ v, Got K e v → n v = 0 := by
  intro v h
  have part : v = e ∨ ∃ w, add v w = e := by
    induction h with
    | start => exact .inl rfl
    | act q b v _ ih =>
      have self : ∀ b, add (K q b e) (K q (!b) e) = e := by intro b; cases b <;> simp [keep, comm (K q false e)]
      rcases ih with rfl | ⟨w, hw⟩
      · exact .inr ⟨_, self b⟩
      · refine .inr ⟨add (K q b w) (K q (!b) e), ?_⟩
        rw [← assoc, ← hK, hw]; exact self b
  rcases part with rfl | ⟨w, hw⟩
  · exact z
  · have a := na v w; rw [hw, z] at a; have b := nn v; have c := nn w; grind

/-! ### Counter-models, exact -/
/-- 1. *Labels*, smallest form.  Runs are counted by contents (x₁, x₂, label): label 0 none, 1 "+", 2 "-". Counts are functions. Reading the comparison of unlabelled bodies shows x₁x₂, redraws both bits fairly and writes the label; labelled ones show the label. -/
abbrev R := Bool × Bool × Fin 3
def bits : List Bool := [false, true]
def conts : List R := bits.flatMap fun a => bits.flatMap fun b => [0, 1, 2].map fun l => (a, b, l)
def P := R → Rat
def total (v : P) : Rat := (conts.map v).sum
def shows : R → Bool | (a, b, l) => if l = 0 then !(a ^^ b) else l == 1
def label (b : Bool) : Fin 3 := if b then 1 else 2
/-- comparison: answer b; new contents fair bits with label b -/
def cmp (b : Bool) (v : P) : P := fun r => if r.2.2 = label b then ((conts.filter fun s => shows s == b).map v).sum / 4 else 0
def prod (b : Bool) (v : P) : Rat := ((conts.filter fun r => (!(r.1 ^^ r.2.1)) == b).map v).sum
/-- independent bodies with averages x and y (no label) -/
def ind (x y : Rat) : P := fun (a, b, l) => if l = 0 then ((1 + (if a then -x else x)) / 2) * ((1 + (if b then -y else y)) / 2) else 0
theorem labels_independent : ∀ x ∈ [(0:Rat), 1, -1, 1/2], ∀ y ∈ [(0:Rat), 1, -1, 1/3], ∀ b ∈ bits, total (cmp b (ind x y)) = prod b (ind x y) := by decide +kernel
theorem labels_linked_fails : total (cmp true (cmp true (ind 0 0))) = 1/2 ∧ prod true (cmp true (ind 0 0)) = 1/4 := by decide +kernel
theorem labels_repeat_gentle_single : total (cmp false (cmp true (ind 0 0))) = 0 ∧ prod true (ind 0 0) = prod true (cmp true (ind 0 0)) + prod true (cmp false (ind 0 0)) := by decide +kernel
/-- 2. *Both confirmations, no gentleness.* Three kinds of contents: A (both show +), B (both show −), E undecided: a comparison shows + in 1/2 of the runs, the product of single readings is + in 3/5; each settles the kind shown. -/
def cA (k : Fin 3) : Rat := if k = 0 then 1 else if k = 1 then 0 else 1/2
def fA (k : Fin 3) : Rat := if k = 0 then 1 else if k = 1 then 0 else 3/5
/-- chance that the second reading differs from the first, in both orders and on repeating = 0, though the rule fails for E -/
theorem undecided : ∀ k : Fin 3, (cA k * (1 - fA 0) + (1 - cA k) * fA 1 = 0) ∧ (fA k * (1 - cA 0) + (1 - fA k) * cA 1 = 0) ∧ (cA k * (1 - cA 0) + (1 - cA k) * cA 1 = 0) ∧ cA 2 ≠ fA 2 := by decide +kernel
/-- 3. *Two bodies right, beside a third wrong.* a, b fair and free, far answer d = ab; the comparison shows a fresh fair digit c. Averages over a, b, c: the comparison and the product agree for the couple, but beside d they don't. -/
def s (x : Bool) : Int := if x then -1 else 1
def av (g : Bool → Bool → Bool → Int) : Int := (bits.flatMap fun a => bits.flatMap fun b => bits.map fun c => g a b c).sum
theorem third_body : av (fun _ _ c => s c) = av (fun a b _ => s a * s b) ∧ av (fun a b c => s c * s (a ^^ b)) = 0 ∧ av (fun a b _ => s a * s b * s (a ^^ b)) = 8 := by decide
/-- 4. *Everything certain, a fair start that every contact keeps, and still no rule.*  Law of runs: (weight, comparison "+", product "+"), a parallelogram of states with corners (1,1,1), (1,0,0), (1,1/2,3/5), (1,1/2,2/5).
q = 0: comparison, 1: two single readings, 2: a contact that sorts the fair start into the two undecided corners. -/
abbrev Law3 := Rat × Rat × Rat
def act (q : Fin 3) (b : Bool) (v : Law3) : Law3 :=
  if q = 2 then let k := v.1 / 2 + (if b then 5 else -5) * (v.2.2 - v.2.1); (k, k / 2, k * (if b then 3/5 else 2/5))
  else let k := if q = 0 then v.2.1 else v.2.2; if b then (k, k, k) else (v.1 - k, 0, 0)
def pr (q : Fin 2) (b : Bool) (v : Law3) : Rat := let k := if q = 0 then v.2.1 else v.2.2; if b then k else v.1 - k
def fair : Law3 := (1, 1/2, 1/2)
def corners : List Law3 := [(1, 1, 1), (1, 0, 0), (1, 1/2, 3/5), (1, 1/2, 2/5)]
theorem certain_but_wrong :
    (∀ q : Fin 3, ((act q true fair).1 + (act q false fair).1, (act q true fair).2.1 + (act q false fair).2.1, (act q true fair).2.2 + (act q false fair).2.2) = fair) ∧
    (∀ v ∈ corners, ∀ b ∈ bits, 0 ≤ (act 2 b v).1 ∧ ∀ q q' : Fin 2, pr q' (!b) (act (if q = 0 then 0 else 1) b v) = 0) ∧
    pr 0 true (act 2 true fair) = 1/4 ∧ pr 1 true (act 2 true fair) = 3/10 := by decide +kernel
#print axioms certain_but_wrong
#print axioms defect
#print axioms rule_of_confirmed
#print axioms confirmed_of_rule
#print axioms gentle_of_rule
#print axioms repeats_of_confirmed
#print axioms beside
#print axioms mixing
#print axioms certainty_spreads
#print axioms labels_independent
#print axioms labels_linked_fails
#print axioms labels_repeat_gentle_single
#print axioms undecided
#print axioms third_body
end SumRule
