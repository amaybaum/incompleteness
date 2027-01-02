import Shuffle
/-!
The converse: if on every line of three compatible questions two answers fix the third by one constant, and asking again
changes nothing, then NO test tells more than four preparations of two carriers apart, whatever the preparations are, also when each next
question is chosen after seeing the answers so far.
-/
namespace Q
open HD
def mulL (a b : Fin 4) : Fin 4 := if a = 0 then b else if b = 0 then a else if a = b then 0 else ⟨(6 - a.val - b.val) % 4, by omega⟩
def addL (p q : Two) : Two := (mulL p.1 q.1, mulL p.2 q.2)
/-- a test that may choose its next question by the answers so far -/
inductive Test | stop | ask (q : Two) (f g : Test)
variable {V : World Two om2}
def RunT : V.P → Test → List Bool → Prop
  | _, .stop, [] => True
  | s, .ask q f g, a :: as => V.poss s q a ∧ RunT (V.next s q a) (if a then g else f) as
  | _, _, _ => False
abbrev Good (p q : Two) : Prop := p ≠ (0,0) ∧ q ≠ (0,0) ∧ p ≠ q ∧ om2 p q = false
/-- two answers fix the third, on every line -/
def AllLines (V : World Two om2) : Prop := ∀ p q, Good p q → ∃ K, Fixed V p q (addL p q) K
/-- repetition: the empty question changes nothing; asking twice is asking once; once a pair is settled by two compatible questions, a question whose
answer is certain changes nothing.  (In an unsettled preparation a certain question may still open others.) -/
def Still (V : World Two om2) : Prop := (∀ s, V.next s (0,0) false = s) ∧ (∀ s p a, V.poss s p a → V.next (V.next s p a) p a = V.next s p a) ∧
  ∀ s p q a b, Good p q → V.poss s p a → V.poss (V.next s p a) q b → ∀ x c, Sure V (V.next (V.next s p a) q b) x c →
    V.next (V.next (V.next s p a) q b) x c = V.next (V.next s p a) q b
/-- the empty question always says "no" -/
def Empty (V : World Two om2) : Prop := ∀ s, Sure V s (0,0) false
theorem sy2 : ∀ a b, om2 a b = om2 b a := by decide
theorem good_add : ∀ p q, Good p q → om2 (addL p q) p = false ∧ om2 (addL p q) q = false := by decide +kernel
def split3 (p q x : Two) : Bool := (om2 p x && !om2 q x) || (!om2 p x && om2 q x) || (om2 p x && om2 q x && !om2 (addL p q) x && decide (addL p q ≠ (0,0)))
theorem compat_third' : ∀ p q : Two, Good p q → ∀ x : Two, (x = (0,0) ∨ x = p ∨ x = q ∨ x = addL p q) ∨ split3 p q x = true := by decide +kernel
theorem compat_third (p q x) (g : Good p q) (h0 : x ≠ (0,0)) (h1 : x ≠ p) (h2 : x ≠ q) (h3 : x ≠ addL p q) :
    (om2 p x = true ∧ om2 q x = false) ∨ (om2 p x = false ∧ om2 q x = true) ∨
      (om2 p x = true ∧ om2 q x = true ∧ om2 (addL p q) x = false ∧ addL p q ≠ (0,0)) := by
  have := (compat_third' p q g x).resolve_left (by simp [h0, h1, h2, h3])
  simp only [split3, Bool.or_eq_true, Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at this
  tauto
variable (L : AllLines V) (S : Still V) (E : Empty V)
include L S E
theorem C2 (T : Test) : ∀ p q a b, Good p q → ∃ r, ∀ s, V.poss s p a → V.poss (V.next s p a) q b → RunT (V.next (V.next s p a) q b) T r := by
  induction T with
  | stop => exact fun _ _ _ _ _ => ⟨[], fun _ _ _ => trivial⟩
  | ask x f g hf hg =>
    intro p q a b gd
    have rec2 : ∀ c : Bool, ∀ p q a b, Good p q → ∃ r, ∀ s, V.poss s p a → V.poss (V.next s p a) q b → RunT (V.next (V.next s p a) q b) (if c then g else f) r := by
      intro c; cases c; exacts [hf, hg]
    have sa : ∀ s, V.poss s p a → V.poss (V.next s p a) q b → Sure V (V.next (V.next s p a) q b) p a := fun s h1 h2 => gentle (by rw [sy2]; exact gd.2.2.2) h2 (sure_next h1)
    have sb : ∀ s, V.poss s p a → V.poss (V.next s p a) q b → Sure V (V.next (V.next s p a) q b) q b := fun s _ h2 => sure_next h2
    obtain ⟨K, hK⟩ := L p q gd
    have sc : ∀ s, V.poss s p a → V.poss (V.next s p a) q b → Sure V (V.next (V.next s p a) q b) (addL p q) (a ^^ b ^^ K) :=
      fun s h1 h2 => third_sure hK (good_add p q gd).1 (good_add p q gd).2 (sa s h1 h2) (sb s h1 h2)
    -- a question whose answer is certain
    have certain : ∀ c, (∀ s, V.poss s p a → V.poss (V.next s p a) q b → Sure V (V.next (V.next s p a) q b) x c) →
        ∃ r, ∀ s, V.poss s p a → V.poss (V.next s p a) q b → RunT (V.next (V.next s p a) q b) (.ask x f g) r := by
      intro c hc
      obtain ⟨r, hr⟩ := rec2 c p q a b gd
      refine ⟨c :: r, fun s h1 h2 => ⟨(hc s h1 h2).poss, ?_⟩⟩
      rw [S.2.2 s p q a b gd h1 h2 _ _ (hc s h1 h2)]; exact hr s h1 h2
    by_cases x0 : x = (0,0)
    · exact certain false fun s _ _ => x0 ▸ E _
    by_cases xp : x = p
    · exact certain a fun s h1 h2 => xp ▸ sa s h1 h2
    by_cases xq : x = q
    · exact certain b fun s h1 h2 => xq ▸ sb s h1 h2
    by_cases xr : x = addL p q
    · exact certain _ fun s h1 h2 => xr ▸ sc s h1 h2
    -- an open question; one of the three known answers survives it
    have opened : ∀ y e, Good x y → (∀ s, V.poss s p a → V.poss (V.next s p a) q b → Sure V (V.next (V.next s p a) q b) y e) →
        (∀ s, V.poss s p a → V.poss (V.next s p a) q b → V.poss (V.next (V.next s p a) q b) x false) →
        ∃ r, ∀ s, V.poss s p a → V.poss (V.next s p a) q b → RunT (V.next (V.next s p a) q b) (.ask x f g) r := by
      intro y e gy hy hx
      obtain ⟨r, hr⟩ := rec2 false x y false e gy
      refine ⟨false :: r, fun s h1 h2 => ⟨hx s h1 h2, ?_⟩⟩
      have c := V.comm (V.next (V.next s p a) q b) y x e false (by rw [sy2]; exact gy.2.2.2) (hy s h1 h2).poss (by rw [S.2.2 s p q a b gd h1 h2 _ _ (hy s h1 h2)]; exact hx s h1 h2)
      have e3 := c.2.2; rw [S.2.2 s p q a b gd h1 h2 _ _ (hy s h1 h2)] at e3
      rw [e3]; exact hr _ c.1 c.2.1
    have opq : om2 q x = true → ∀ s, V.poss s p a → V.poss (V.next s p a) q b → V.poss (V.next (V.next s p a) q b) x false :=
      fun o s _ h2 => V.opn _ _ _ _ _ o h2
    have opp : om2 p x = true → ∀ s, V.poss s p a → V.poss (V.next s p a) q b → V.poss (V.next (V.next s p a) q b) x false := by
      intro o s h1 h2; have c := V.comm s p q a b gd.2.2.2 h1 h2; rw [c.2.2]; exact V.opn _ _ _ _ _ o c.2.1
    rcases compat_third p q x gd x0 xp xq xr with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2, h3, h4⟩
    · exact opened q b ⟨x0, gd.2.1, xq, by rw [sy2]; exact h2⟩ sb (opp h1)
    · exact opened p a ⟨x0, gd.1, xp, by rw [sy2]; exact h1⟩ sa (opq h2)
    · exact opened _ _ ⟨x0, h4, xr, by rw [sy2]; exact h3⟩ sc (opq h2)
theorem C1 (T : Test) : ∀ p a, p ≠ (0,0) → ∃ r : Bool → List Bool, ∀ s, V.poss s p a → ∃ i, RunT (V.next s p a) T (r i) := by
  induction T with
  | stop => exact fun _ _ _ => ⟨fun _ => [], fun _ _ => ⟨false, trivial⟩⟩
  | ask x f g hf hg =>
    intro p a p0
    have rec1 : ∀ c : Bool, ∀ p a, p ≠ (0,0) → ∃ r : Bool → List Bool, ∀ s, V.poss s p a → ∃ i, RunT (V.next s p a) (if c then g else f) (r i) := by
      intro c; cases c; exacts [hf, hg]
    have certain : ∀ c, (∀ s, V.poss s p a → Sure V (V.next s p a) x c) → (∀ s, V.poss s p a → V.next (V.next s p a) x c = V.next s p a) →
        ∃ r : Bool → List Bool, ∀ s, V.poss s p a → ∃ i, RunT (V.next s p a) (.ask x f g) (r i) := by
      intro c hc hn
      obtain ⟨r, hr⟩ := rec1 c p a p0
      refine ⟨fun i => c :: r i, fun s h => ?_⟩
      obtain ⟨i, hi⟩ := hr s h
      exact ⟨i, (hc s h).poss, by rw [hn s h]; exact hi⟩
    by_cases x0 : x = (0,0)
    · exact certain false (fun s _ => x0 ▸ E _) fun s _ => by rw [x0]; exact S.1 _
    by_cases xp : x = p
    · exact certain a (fun s h => by rw [xp]; exact sure_next h) fun s h => by rw [xp]; exact S.2.1 s p a h
    cases o : om2 p x with
    | true =>
      obtain ⟨r, hr⟩ := rec1 false x false x0
      refine ⟨fun i => false :: r i, fun s h => ?_⟩
      have k := V.opn s p x a false o h
      obtain ⟨i, hi⟩ := hr _ k
      exact ⟨i, k, hi⟩
    | false =>
      choose r hr using fun c : Bool => C2 L S E (if c then g else f) p x a c ⟨p0, x0, fun h => xp h.symm, o⟩
      refine ⟨fun c => c :: r c, fun s h => ?_⟩
      obtain ⟨c, hc⟩ := V.ans (V.next s p a) x
      exact ⟨c, hc, hr c s h hc⟩
theorem C0 (T : Test) : ∃ r : Bool × Bool → List Bool, ∀ s : V.P, ∃ i, RunT s T (r i) := by
  induction T with
  | stop => exact ⟨fun _ => [], fun _ => ⟨(false, false), trivial⟩⟩
  | ask x f g hf hg =>
    by_cases x0 : x = (0,0)
    · obtain ⟨r, hr⟩ := hf
      refine ⟨fun i => false :: r i, fun s => ?_⟩
      obtain ⟨i, hi⟩ := hr s
      have k : Sure V s x false := x0 ▸ E s
      exact ⟨i, k.poss, by rw [show V.next s x false = s by rw [x0]; exact S.1 s]; exact hi⟩
    · choose r hr using fun c : Bool => C1 L S E (if c then g else f) x c x0
      refine ⟨fun i => i.1 :: r i.1 i.2, fun s => ?_⟩
      obtain ⟨c, hc⟩ := V.ans s x
      obtain ⟨i, hi⟩ := hr c s hc
      exact ⟨(c, i), hc, hi⟩
/-- **Adaptive capacity.**  A test that chooses its questions by the answers so far tells at most four preparations apart. -/
theorem adaptive (T : Test) (I : Type) [Fintype I] (F : I → V.P) (told : ∀ i j r, RunT (F i) T r → RunT (F j) T r → i = j) : Fintype.card I ≤ 4 := by
  obtain ⟨r, hr⟩ := C0 L S E T
  choose k hk using fun i => hr (F i)
  have : Function.Injective k := fun i j e => told i j _ (hk i) (e ▸ hk j)
  simpa using Fintype.card_le_of_injective k this
/-- the converse for fixed lists of questions: HD's capacity -/
theorem cap_of_lines : Cap V 4 := by
  intro qs I _ F told
  let T : List Two → Test := fun l => l.foldr (fun q t => .ask q t t) .stop
  have run : ∀ (l : List Two) (s : V.P) r, RunT s (T l) r → Run V s l r := by
    intro l; induction l with
    | nil => intro s r h; cases r <;> simp_all [T, RunT, Run]
    | cons q l ih =>
      intro s r h
      cases r with
      | nil => exact h.elim
      | cons a r => exact ⟨h.1, ih _ _ (by have := h.2; rwa [ite_self] at this)⟩
  exact adaptive L S E (T qs) I F fun i j r h1 h2 => told i j r (run _ _ _ h1) (run _ _ _ h2)
#print axioms adaptive
#print axioms cap_of_lines
end Q
