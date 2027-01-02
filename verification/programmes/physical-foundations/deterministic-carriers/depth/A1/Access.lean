import Mathlib
/-! Rooms, equipment, attainable quantities. `S` = contents of a room, `A` = equipment that can be sent in (known, definite),
`next a s` = content left behind, `out a s` = what leaves and is read. An experiment that runs once is a map `S → X`. -/
open Finset
namespace Access
variable {S A O X Y : Type*}

/-! ### 1. One device, or a different device for each pair -/
/-- one device, not told the case: its record determines `f` -/
def Attainable (E : Set (S → X)) (f : S → Y) : Prop := ∃ e ∈ E, ∃ g : X → Y, ∀ s, g (e s) = f s
/-- for every two starts with different `f` some device answers differently -/
def Separable (E : Set (S → X)) (f : S → Y) : Prop := ∀ s t, f s ≠ f t → ∃ e ∈ E, e s ≠ e t
/-- same answers to all experiments of the class -/
def Same (E : Set (S → X)) (s t : S) : Prop := ∀ e ∈ E, e s = e t

theorem attainable_separable {E : Set (S → X)} {f : S → Y} (h : Attainable E f) : Separable E f := by
  obtain ⟨e, he, g, hg⟩ := h
  exact fun s t n => ⟨e, he, fun k => n (by rw [← hg, ← hg, k])⟩
/-- a quantity is separable exactly when it is constant on the classes of `Same` -/
theorem separable_iff_constant {E : Set (S → X)} {f : S → Y} : Separable E f ↔ ∀ s t, Same E s t → f s = f t := by
  constructor
  · intro h s t k; by_contra n; obtain ⟨e, he, q⟩ := h s t n; exact q (k e he)
  · intro h s t n; by_contra k; push Not at k; exact n (h s t k)
/-- more equipment: finer classes, nothing attainable gets lost -/
theorem more_equipment {E E' : Set (S → X)} (h : E ⊆ E') :
    (∀ s t, Same E' s t → Same E s t) ∧ ∀ f : S → Y, Attainable E f → Attainable E' f :=
  ⟨fun _ _ k e he => k e (h he), fun _ ⟨e, he, g⟩ => ⟨e, h he, g⟩⟩

/-! ### 2. Equipment in turn: operational equivalence is the largest preserved relation -/
def outs (next : A → S → S) (out : A → S → O) : List A → S → List O
  | [], _ => []
  | a :: w, s => out a s :: outs next out w (next a s)
def last (next : A → S → S) : List A → S → S
  | [], s => s
  | a :: w, s => last next w (next a s)
variable (next : A → S → S) (out : A → S → O)
/-- no equipment, however long, tells s and t apart -/
def Twin (s t : S) : Prop := ∀ w, outs next out w s = outs next out w t
/-- a relation that every piece of equipment preserves without showing a difference -/
def Preserved (R : S → S → Prop) : Prop := ∀ s t, R s t → ∀ a, out a s = out a t ∧ R (next a s) (next a t)

theorem twin_preserved : Preserved next out (Twin next out) := fun s t h a =>
  ⟨by simpa [outs] using h [a], fun w => by have := h (a :: w); simp only [outs, List.cons.injEq] at this; exact this.2⟩
theorem twin_largest (R : S → S → Prop) (h : Preserved next out R) : ∀ s t, R s t → Twin next out s t := by
  intro s t r w
  induction w generalizing s t with
  | nil => rfl
  | cons a w ih => simp only [outs, List.cons.injEq]; exact ⟨(h s t r a).1, ih _ _ (h s t r a).2⟩
/-- the quantities out of reach of all equipment are exactly those not constant on the classes; nothing is out of reach
iff equality is the only preserved relation inside itself -/
theorem nothing_hidden_iff : (∀ s t, Twin next out s t → s = t) ↔
    ∀ R : S → S → Prop, Preserved next out R → ∀ s t, R s t → s = t :=
  ⟨fun h R k s t r => h s t (twin_largest next out R k s t r), fun h => h _ (twin_preserved next out)⟩

/-! ### 3. Full access: reversible contact and known equipment give one experiment that tells all -/
lemma outs_append (w v : List A) (s : S) :
    outs next out (w ++ v) s = outs next out w s ++ outs next out v (last next w s) := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih => simp [outs, last, ih]
lemma outs_length (w : List A) (s : S) : (outs next out w s).length = w.length := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih => simp [outs, ih]
lemma twin_equiv : Equivalence (Twin next out) :=
  ⟨fun _ _ => rfl, fun h w => (h w).symm, fun h k w => (h w).trans (k w)⟩
def cls : Setoid S := ⟨Twin next out, twin_equiv next out⟩

/-- **Reversible contact does not merge what equipment can tell apart, not even into a silent part.** Counting: the law on
classes × packets is onto, hence one to one. -/
lemma visible_not_lost [Finite S] [Finite A] (next : A → S → S) (out : A → S → A)
    (rev : Function.Surjective fun q : S × A => (next q.2 q.1, out q.2 q.1)) (a : A) (s t : S)
    (h : Twin next out (next a s) (next a t)) (k : out a s = out a t) : Twin next out s t := by
  classical
  let Q := Quotient (cls next out)
  let F : Q × A → Q × A := fun q => Quotient.lift (s := cls next out)
    (fun s => ((⟦next q.2 s⟧ : Q), out q.2 s))
    (fun s t (r : Twin next out s t) => Prod.ext (Quotient.sound (twin_preserved next out s t r q.2).2) (twin_preserved next out s t r q.2).1) q.1
  have hs : Function.Surjective F := by
    rintro ⟨q, b⟩
    induction q using Quotient.ind with | _ u =>
    obtain ⟨⟨v, c⟩, e⟩ := rev (u, b)
    simp only [Prod.mk.injEq] at e
    exact ⟨(⟦v⟧, c), Prod.ext (by change (⟦next c v⟧ : Q) = _; rw [e.1]) e.2⟩
  have hi := Finite.injective_iff_surjective.2 hs
  have : ((⟦s⟧ : Q), a) = (⟦t⟧, a) := hi (Prod.ext (Quotient.sound h) k)
  exact Quotient.exact (Prod.ext_iff.1 this).1

lemma not_lost_word [Finite S] [Finite A] (next : A → S → S) (out : A → S → A)
    (rev : Function.Surjective fun q : S × A => (next q.2 q.1, out q.2 q.1)) (w : List A) :
    ∀ s t, Twin next out (last next w s) (last next w t) → outs next out w s = outs next out w t → Twin next out s t := by
  induction w with
  | nil => intro s t h _; exact h
  | cons a w ih =>
    intro s t h k
    simp only [outs, List.cons.injEq] at k
    exact visible_not_lost next out rev a s t (ih _ _ h k.2) k.1

/-- **Full access.** Finite room, packets of finitely many kinds, contact one to one on (content, packet), known packets sent
in turn, everything that leaves is read. Then one experiment tells apart all contents that any experiment tells apart. -/
theorem full_access [Finite S] [Finite A] (next : A → S → S) (out : A → S → A)
    (rev : Function.Surjective fun q : S × A => (next q.2 q.1, out q.2 q.1)) :
    ∃ w, ∀ s t, outs next out w s = outs next out w t → Twin next out s t := by
  classical
  have := Fintype.ofFinite S
  let bad : List A → Finset (S × S) := fun w =>
    univ.filter fun q => ¬ Twin next out q.1 q.2 ∧ outs next out w q.1 = outs next out w q.2
  suffices h : ∀ n w, (bad w).card ≤ n → ∃ w, ∀ s t, outs next out w s = outs next out w t → Twin next out s t from h _ [] le_rfl
  intro n
  induction n with
  | zero =>
    intro w hw
    refine ⟨w, fun s t e => ?_⟩
    by_contra ne
    have : (s, t) ∈ bad w := by simp [bad, ne, e]
    rw [card_eq_zero.1 (Nat.le_zero.1 hw)] at this
    simp at this
  | succ n ih =>
    intro w hw
    by_cases inj : ∀ s t, outs next out w s = outs next out w t → Twin next out s t
    · exact ⟨w, inj⟩
    · push Not at inj
      obtain ⟨s, t, e, ne⟩ := inj
      have h1 : ¬ Twin next out (last next w s) (last next w t) := fun h => ne (not_lost_word next out rev w s t h e)
      obtain ⟨v, hv⟩ := not_forall.1 h1
      refine ih (w ++ v) (Nat.le_of_lt_succ (lt_of_lt_of_le (card_lt_card ?_) hw))
      refine ⟨fun q hq => ?_, fun hsub => ?_⟩
      · simp only [bad, mem_filter, mem_univ, true_and, outs_append] at hq ⊢
        exact ⟨hq.1, (List.append_inj hq.2 (by simp [outs_length])).1⟩
      · have h1 : (s, t) ∈ bad w := by simp [bad, ne, e]
        have h2 := hsub h1
        simp only [bad, mem_filter, mem_univ, true_and, outs_append] at h2
        exact hv (List.append_inj h2.2 (by simp [outs_length])).2

/-- Loss-free for each packet separately (content and packet determine, and are determined up to what leaves) is not enough:
contents 0,1,2 and three silent copies of a dead state 3,4,5. Question `true` singles out 0, question `false` singles out 2; the two
others go to silent copies. More kinds of packets leave than enter. -/
def sNext : Bool → Fin 6 → Fin 6
  | true, 0 => 3 | true, 1 => 3 | true, 2 => 4 | true, 3 => 3 | true, 4 => 4 | true, 5 => 5
  | false, 2 => 3 | false, 0 => 3 | false, 1 => 4 | false, 3 => 3 | false, 4 => 4 | false, 5 => 5
def sOut : Bool → Fin 6 → Fin 3
  | true, 0 => 0 | true, 1 => 1 | true, 2 => 1 | false, 2 => 0 | false, 0 => 1 | false, 1 => 1 | _, _ => 2
lemma s_dead : ∀ w : List Bool, ∀ s t : Fin 6, 3 ≤ s → 3 ≤ t → outs sNext sOut w s = outs sNext sOut w t := by
  intro w
  induction w with
  | nil => intros; rfl
  | cons a w ih =>
    intro s t hs ht
    have h1 : ∀ a, ∀ s : Fin 6, 3 ≤ s → sOut a s = 2 ∧ 3 ≤ sNext a s := by decide
    simp only [outs, List.cons.injEq]
    exact ⟨by rw [(h1 a s hs).1, (h1 a t ht).1], ih _ _ (h1 a s hs).2 (h1 a t ht).2⟩
theorem silent_loss_excludes :
    (∀ a, Function.Injective fun s => (sNext a s, sOut a s)) ∧
    (∀ s t : Fin 6, s < 3 → t < 3 → s ≠ t → ¬ Twin sNext sOut s t) ∧
    ∀ w, ∃ s t, ¬ Twin sNext sOut s t ∧ outs sNext sOut w s = outs sNext sOut w t := by
  have h2 : ∀ s t : Fin 6, s < 3 → t < 3 → s ≠ t → ¬ Twin sNext sOut s t := by
    intro s t hs ht n h
    have h1 := h [true]; have h2 := h [false]
    simp only [outs, List.cons.injEq, and_true] at h1 h2
    have : ∀ s t : Fin 6, s < 3 → t < 3 → sOut true s = sOut true t → sOut false s = sOut false t → s = t := by decide
    exact n (this s t hs ht h1 h2)
  refine ⟨by decide, h2, ?_⟩
  rintro (_ | ⟨a, w⟩)
  · exact ⟨0, 1, h2 _ _ (by decide) (by decide) (by decide), rfl⟩
  · cases a
    · exact ⟨0, 1, h2 _ _ (by decide) (by decide) (by decide), by
        simp only [outs, List.cons.injEq]; exact ⟨by decide, s_dead w _ _ (by decide) (by decide)⟩⟩
    · exact ⟨1, 2, h2 _ _ (by decide) (by decide) (by decide), by
        simp only [outs, List.cons.injEq]; exact ⟨by decide, s_dead w _ _ (by decide) (by decide)⟩⟩

/-! ### 4. The table of answers does not show the reason -/
/-- a law whose contact keeps the content: only the number of probes limits the reader -/
def kNext (_ : A) (s : S) : S := s
/-- a law whose contact destroys the content (`none`) -/
def dNext (_ : A) (_ : Option S) : Option S := none
def dOut (e : A → S → X) (a : A) (s : Option S) : Option X := s.map (e a)
/-- under the destroying law every experiment, however long, is a function of its first question; under the keeping law one
long experiment contains all questions. The tables with one probe are the same. -/
theorem same_table_two_reasons (e : A → S → X) :
    (∀ (a : A) (w : List A), ∃ g : X → List (Option X), ∀ s, outs dNext (dOut e) (a :: w) (some s) = g (e a s)) ∧
    (∀ (w : List A) (s : S), outs kNext e w s = w.map fun a => e a s) ∧
    ∀ (a : A) (s : S), outs dNext (dOut e) [a] (some s) = (outs kNext e [a] s).map some := by
  refine ⟨fun a w => ⟨fun x => some x :: outs dNext (dOut e) w none, fun s => rfl⟩, fun w s => ?_, fun _ _ => rfl⟩
  induction w with
  | nil => rfl
  | cons a w ih => simp [outs, kNext, ih]

/-! ### 5. A criterion on the law: outward influence that is always readable -/
section line
variable {V : Type*} (f : V → V → V → V)
def step (c : ℤ → V) : ℤ → V := fun x => f (c (x-1)) (c x) (c (x+1))
/-- If the left neighbour's value can always be read off (for any two other values), the rightmost difference walks right one
cell per tick. -/
theorem difference_walks (inj : ∀ b d, Function.Injective fun a => f a b d) (c c' : ℤ → V) (k : ℤ) (h : c k ≠ c' k)
    (r : ∀ x, k < x → c x = c' x) (T : ℕ) :
    (step f)^[T] c (k+T) ≠ (step f)^[T] c' (k+T) ∧ ∀ x, k + T < x → (step f)^[T] c x = (step f)^[T] c' x := by
  induction T with
  | zero => simpa using ⟨h, r⟩
  | succ T ih =>
    simp only [Function.iterate_succ_apply']
    push_cast
    constructor
    · intro e
      simp only [step] at e
      rw [show k + (T+1:ℤ) - 1 = k + T by ring, ih.2 (k+(T+1)) (by linarith), ih.2 (k+(T+1)+1) (by linarith)] at e
      exact ih.1 (inj _ _ e)
    · intro x hx
      simp only [step]
      rw [ih.2 (x-1) (by linarith), ih.2 x (by linarith), ih.2 (x+1) (by linarith)]
/-- **Nothing is hidden, and waiting is enough.** Two worlds that differ only in a room of cells 1..n are different outside
the room at tick n (and at every later tick), whatever the known surroundings. -/
theorem nothing_hidden (inj : ∀ b d, Function.Injective fun a => f a b d) (n T : ℕ) (hT : n ≤ T) (c c' : ℤ → V)
    (room : ∀ x, x < 1 ∨ (n:ℤ) < x → c x = c' x)
    (outside : ∀ x, (n:ℤ) < x → (step f)^[T] c x = (step f)^[T] c' x) : c = c' := by
  by_contra ne
  have : ∃ k : ℤ, c k ≠ c' k ∧ ∀ x, k < x → c x = c' x := by
    obtain ⟨x, hx⟩ := Function.ne_iff.1 ne
    obtain ⟨k, hk, m⟩ := Int.exists_greatest_of_bdd (P := fun x => c x ≠ c' x)
      ⟨n, fun z hz => by by_contra q; exact hz (room z (Or.inr (by linarith)))⟩ ⟨x, hx⟩
    exact ⟨k, hk, fun x hx => by by_contra q; exact absurd (m x q) (by linarith)⟩
  obtain ⟨k, hk, r⟩ := this
  have h1 : 1 ≤ k := by by_contra q; exact hk (room k (Or.inl (by linarith)))
  have h2 : (n:ℤ) ≤ T := by exact_mod_cast hT
  exact (difference_walks f inj c c' k hk r T).1 (outside _ (by linarith))
end line

/-! ### 6. An observer and its own state -/
/-- the observer's state is (record, rest). On a set `D` of states that can occur, the record determines the state iff it
is one to one on `D`; if all states can occur, only an observer without a rest knows itself -/
theorem no_complete_self_record {R Q : Type*} [Nonempty R] (h : ∃ g : R → R × Q, ∀ d : R × Q, g d.1 = d) : Subsingleton Q := by
  obtain ⟨g, hg⟩ := h
  obtain ⟨r⟩ := ‹Nonempty R›
  exact ⟨fun a b => by have := (hg (r, a)).symm.trans (hg (r, b)); simpa using this⟩
/-- the restriction to states that can occur matters: here the record tells everything -/
theorem self_record_possible : ∃ D : Set (Bool × Bool), D.Nontrivial ∧ ∃ g : Bool → Bool × Bool, ∀ d ∈ D, g d.1 = d :=
  ⟨{d | d.1 = d.2}, ⟨(true, true), rfl, (false, false), rfl, by decide⟩, fun r => (r, r), by rintro ⟨a, b⟩ h; cases h; rfl⟩
/-- two observers cannot both hold the complete state of the other if each state of each can occur and one has any rest -/
theorem no_mutual_record {R₁ Q₁ R₂ Q₂ : Type*} [Finite R₁] [Finite Q₁] [Finite R₂] [Finite Q₂] [Nonempty R₁] [Nonempty R₂]
    (W : Set ((R₁ × Q₁) × (R₂ × Q₂))) (all₁ : ∀ d, ∃ e, (d, e) ∈ W) (all₂ : ∀ e, ∃ d, (d, e) ∈ W)
    (g₁ : R₁ → R₂ × Q₂) (h₁ : ∀ q ∈ W, g₁ q.1.1 = q.2) (g₂ : R₂ → R₁ × Q₁) (h₂ : ∀ q ∈ W, g₂ q.2.1 = q.1) :
    Nat.card Q₁ ≤ 1 ∧ Nat.card Q₂ ≤ 1 := by
  have s₁ : Function.Surjective g₁ := fun e => by obtain ⟨d, hd⟩ := all₂ e; exact ⟨_, h₁ _ hd⟩
  have s₂ : Function.Surjective g₂ := fun d => by obtain ⟨e, he⟩ := all₁ d; exact ⟨_, h₂ _ he⟩
  have c₁ := Nat.card_le_card_of_surjective _ s₁
  have c₂ := Nat.card_le_card_of_surjective _ s₂
  rw [Nat.card_prod] at c₁ c₂
  have p₁ : 0 < Nat.card R₁ := Nat.card_pos
  have p₂ : 0 < Nat.card R₂ := Nat.card_pos
  constructor
  · by_contra h; push Not at h
    have q₂ : 0 < Nat.card Q₂ := by rcases Nat.eq_zero_or_pos (Nat.card Q₂) with z | z
                                    · obtain ⟨r⟩ := ‹Nonempty R₁›; have : Nonempty Q₂ := ⟨(g₁ r).2⟩; exact Nat.card_pos
                                    · exact z
    nlinarith [Nat.mul_le_mul_left (Nat.card R₁) h, Nat.mul_le_mul_left (Nat.card R₂) q₂]
  · by_contra h; push Not at h
    have q₁ : 0 < Nat.card Q₁ := by rcases Nat.eq_zero_or_pos (Nat.card Q₁) with z | z
                                    · obtain ⟨r⟩ := ‹Nonempty R₂›; have : Nonempty Q₁ := ⟨(g₂ r).2⟩; exact Nat.card_pos
                                    · exact z
    nlinarith [Nat.mul_le_mul_left (Nat.card R₂) h, Nat.mul_le_mul_left (Nat.card R₁) q₁]
end Access
#print axioms Access.nothing_hidden_iff
#print axioms Access.full_access
#print axioms Access.silent_loss_excludes
#print axioms Access.same_table_two_reasons
#print axioms Access.nothing_hidden
#print axioms Access.no_complete_self_record
#print axioms Access.no_mutual_record
