/- Opponent's general form of the line's `one_bit`. Core Lean. An act is ANY map of all contents with a result.
Condition `Ok`: for every carrier b and every content of the rest, what follows depends on at most one of b's two bits (q or p),
or both bits move on together, unread, to one carrier (perhaps exchanged, perhaps turned over by what the rest holds). -/
namespace SX
abbrev C := Bool × Bool
abbrev St := Nat → C
def upd (s : St) (i : Nat) (c : C) : St := fun n => if n = i then c else s n
theorem upd_same (s : St) (i : Nat) (c : C) : upd s i c i = c := by simp [upd]
theorem upd_ne (s : St) {i k : Nat} (c : C) (h : k ≠ i) : upd s i c k = s k := by simp [upd, h]
def turn (w x y : Bool) (c : C) : C := if w then (c.2 ^^ x, c.1 ^^ y) else (c.1 ^^ x, c.2 ^^ y)
def Ok (T : St → St × Bool) : Prop := ∀ (s : St) (b : Nat),
  (∀ u v v', T (upd s b (u, v)) = T (upd s b (u, v'))) ∨
  (∀ u u' v, T (upd s b (u, v)) = T (upd s b (u', v))) ∨
  (∃ s' b' w x y r, ∀ c, T (upd s b c) = (upd s' b' (turn w x y c), r))
/-- a finite plan; every act may be chosen by all earlier results -/
inductive Plan where
  | stop
  | act (T : St → St × Bool) (next : Bool → Plan)
/-- all results, and at the end anything (F) read off ALL marks q of all carriers together -/
def log (F : (Nat → Bool) → List Bool) : Plan → St → List Bool
  | .stop, s => F fun n => (s n).1
  | .act T n, s => (T s).2 :: log F (n (T s).2) (T s).1
def AllOk : Plan → Prop
  | .stop => True
  | .act T n => Ok T ∧ ∀ r, AllOk (n r)
/-- L depends on at most one bit -/
def One (L : C → List Bool) : Prop := (∀ u v v', L (u, v) = L (u, v')) ∨ (∀ u u' v, L (u, v) = L (u', v))
theorem one_bit (F : (Nat → Bool) → List Bool) : ∀ (P : Plan), AllOk P → ∀ (s : St) (b : Nat), One (fun c => log F P (upd s b c))
  | .stop, _, s, b => .inl fun u v v' => by
    simp only [log]; congr 1; funext n; simp only [upd]; split <;> rfl
  | .act T n, h, s, b => by
    rcases h.1 s b with l | l | ⟨s', b', w, x, y, r, e⟩
    · left; intro u v v'; simp only [log]; rw [l u v v']
    · right; intro u u' v; simp only [log]; rw [l u u' v]
    · have ih := one_bit F (n r) (h.2 r) s' b'
      simp only [log, e]
      rcases ih with l | l <;> cases w <;> simp only [turn, Bool.false_eq_true, ite_true, ite_false]
      · left; intro u v v'; exact congrArg _ (l _ _ _)
      · right; intro u u' v; exact congrArg _ (l _ _ _)
      · right; intro u u' v; exact congrArg _ (l _ _ _)
      · left; intro u v v'; exact congrArg _ (l _ _ _)
/-- A contact of two carriers i ≠ j given by a table f; the result is the new mark of i. -/
def two (f : C → C → C × C) (i j : Nat) (s : St) : St × Bool :=
  (upd (upd s i (f (s i) (s j)).1) j (f (s i) (s j)).2, (f (s i) (s j)).1.1)
def lane (g : C → C × C) : Prop := (∀ u v v', g (u, v) = g (u, v')) ∨ (∀ u u' v, g (u, v) = g (u', v))
theorem two_ok (f : C → C → C × C) (h1 : ∀ m, lane (fun c => f c m)) (h2 : ∀ m, lane (fun c => f m c))
    (i j : Nat) (hij : i ≠ j) : Ok (two f i j) := by
  intro s b
  by_cases hi : b = i
  · subst hi
    have e : ∀ c, two f b j (upd s b c) = (upd (upd s b (f c (s j)).1) j (f c (s j)).2, (f c (s j)).1.1) := by
      intro c; simp only [two, upd_same, upd_ne s c (Ne.symm hij)]
      refine Prod.ext (funext fun k => ?_) rfl
      simp only [upd]; split <;> simp_all
    rcases h1 (s j) with l | l
    · left; intro u v v'; rw [e, e]; have := l u v v'; simp only at this; rw [this]
    · right; left; intro u u' v; rw [e, e]; have := l u u' v; simp only at this; rw [this]
  by_cases hj : b = j
  · subst hj
    have e : ∀ c, two f i b (upd s b c) = (upd (upd s i (f (s i) c).1) b (f (s i) c).2, (f (s i) c).1.1) := by
      intro c; simp only [two, upd_same, upd_ne s c hij]
      refine Prod.ext (funext fun k => ?_) rfl
      simp only [upd]; by_cases a : k = b <;> by_cases d : k = i <;> simp_all
    rcases h2 (s i) with l | l
    · left; intro u v v'; rw [e, e]; have := l u v v'; simp only at this; rw [this]
    · right; left; intro u u' v; rw [e, e]; have := l u u' v; simp only at this; rw [this]
  · right; right
    refine ⟨(two f i j s).1, b, false, false, false, (two f i j s).2, fun c => ?_⟩
    have a : upd s b c i = s i := upd_ne s c (Ne.symm hi)
    have d : upd s b c j = s j := upd_ne s c (Ne.symm hj)
    simp only [two, a, d, turn, Bool.false_eq_true, ite_false, Bool.xor_false]
    refine Prod.ext (funext fun k => ?_) rfl
    simp only [upd]; by_cases a : k = b <;> by_cases d : k = i <;> by_cases g : k = j <;> simp_all
def H (i : Nat) (s : St) : St × Bool := (upd s i ((s i).2, (s i).1), false)
theorem H_ok (i : Nat) : Ok (H i) := by
  intro s b; right; right
  by_cases h : b = i
  · subst h; refine ⟨s, b, true, false, false, false, fun c => ?_⟩
    simp only [H, upd_same, turn, ite_true, Bool.xor_false]
    refine Prod.ext (funext fun k => ?_) rfl
    simp only [upd]; split <;> simp_all
  · refine ⟨(H i s).1, b, false, false, false, false, fun c => ?_⟩
    simp only [H, upd_ne s c (Ne.symm h), turn, Bool.false_eq_true, ite_false, Bool.xor_false]
    refine Prod.ext (funext fun k => ?_) rfl
    simp only [upd]; by_cases a : k = b <;> by_cases d : k = i <;> simp_all
/- Instances. World Z's contact; logic on marks that wipes the hidden bits; a contact in which a MARK m chooses the question. -/
def fK (a b : C) : C × C := ((a.1, b.2), (a.1, b.2))
def fNand (a b : C) : C × C := ((!(a.1 && b.1), false), (!(a.1 && b.1), false))
def ans (m h : C) : Bool := if m.1 then h.2 else h.1
def fAsk (h m : C) : C × C := ((ans m h, false), (m.1, false))   -- half first, setting second; the setting stays as a record
theorem K_ok (i j : Nat) (h : i ≠ j) : Ok (two fK i j) :=
  two_ok _ (fun _ => .inl fun _ _ _ => rfl) (fun _ => .inr fun _ _ _ => rfl) i j h
theorem nand_ok (i j : Nat) (h : i ≠ j) : Ok (two fNand i j) :=
  two_ok _ (fun _ => .inl fun _ _ _ => rfl) (fun _ => .inl fun _ _ _ => rfl) i j h
theorem ask_ok (i j : Nat) (h : i ≠ j) : Ok (two fAsk i j) := by
  refine two_ok _ (fun m => ?_) (fun _ => .inl fun _ _ _ => rfl) i j h
  rcases m with ⟨a, b⟩; cases a
  · left; intro u v v'; rfl
  · right; intro u u' v; rfl
/- The one-to-one form: k sends p of the source into a sink cell e and takes the sink's old content, whatever it is. -/
def k (s : C × C × Bool) : C × C × Bool :=
  let ((q, p), (q', p'), e) := s
  ((q, e), (q' ^^ q, p'), p)
def kback (s : C × C × Bool) : C × C × Bool :=
  let ((q, e), (q', p'), p) := s
  ((q, p), (q' ^^ q, p'), e)
theorem k_one_to_one (s : C × C × Bool) : kback (k s) = s ∧ k (kback s) = s := by
  rcases s with ⟨⟨a, b⟩, ⟨c, d⟩, e⟩; cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> exact ⟨rfl, rfl⟩
/-- without the sink, and for any given content e of it, k is an `Ok` contact: the source loses p, the target moves on whole -/
def sinkAct (e : Bool) (i j : Nat) (s : St) : St × Bool :=
  (upd (upd s i ((s i).1, e)) j ((s j).1 ^^ (s i).1, (s j).2), false)
theorem sink_ok (e : Bool) (i j : Nat) (hij : i ≠ j) : Ok (sinkAct e i j) := by
  intro s b
  by_cases hi : b = i
  · subst hi; left; intro u v v'
    simp only [sinkAct, upd_same, upd_ne s _ (Ne.symm hij)]
    refine Prod.ext (funext fun k => ?_) rfl
    simp only [upd]; split <;> simp_all
  · right; right
    by_cases hj : b = j
    · subst hj
      refine ⟨upd s i ((s i).1, e), b, false, (s i).1, false, false, fun c => ?_⟩
      simp only [sinkAct, upd_same, upd_ne s c hij, turn, Bool.false_eq_true, ite_false, Bool.xor_false]
      refine Prod.ext (funext fun k => ?_) rfl
      simp only [upd]; by_cases a : k = b <;> by_cases d : k = i <;> simp_all
    · refine ⟨(sinkAct e i j s).1, b, false, false, false, false, fun c => ?_⟩
      simp only [sinkAct, upd_ne s c (Ne.symm hi), upd_ne s c (Ne.symm hj), turn, Bool.false_eq_true, ite_false, Bool.xor_false]
      refine Prod.ext (funext fun k => ?_) rfl
      simp only [upd]; by_cases a : k = b <;> by_cases d : k = i <;> by_cases g : k = j <;> simp_all
/-- who reads source mark and sink knows both would-be answers of one half: with (r, r+x) he has A's setting x -/
theorem sink_tells (r x a b e : Bool) : (k ((r, r ^^ x), (a, b), e)).1.1 ^^ (k ((r, r ^^ x), (a, b), e)).2.2 = x := by
  cases r <;> cases x <;> rfl
end SX
#print axioms SX.one_bit
#print axioms SX.two_ok
#print axioms SX.H_ok
#print axioms SX.K_ok
#print axioms SX.nand_ok
#print axioms SX.ask_ok
#print axioms SX.k_one_to_one
#print axioms SX.sink_ok
#print axioms SX.sink_tells
