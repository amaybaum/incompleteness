/-! A PART x THAT STAYS IN EQUILIBRIUM GIVEN THE REST w.  Core Lean.  CX.
W: the rest (waves included); X: the hidden part; D: digits of fresh devices; C: contacts; A: answers, any number.
Averages are arbitrary operations `(type → R) → R`: nothing finite, no density, no property of averages is assumed. -/
namespace Escapes
variable {W X D C A R : Type}
/-- a plan: the next contact may depend on all answers so far; a toss of a coin is a contact like any other -/
inductive Plan (C A : Type) | stop | go (c : C) (f : A → Plan C A)
variable (step : C → W → X → D → A × W × X) (avD : (D → R) → R) (avX : W → (X → R) → R) (K : C → W → (A × W → R) → R)
/-- average of g(record, final w, final x) over a plan in the full world, starting from contents (w, x) -/
def full : Plan C A → (List A → W → X → R) → W → X → R
  | .stop, g, w, x => g [] w x
  | .go c f, g, w, x => avD fun d => full (f (step c w x d).1) (fun r => g ((step c w x d).1 :: r)) (step c w x d).2.1 (step c w x d).2.2
/-- the same plan in the law of chances K on w alone -/
def law : Plan C A → (List A → W → R) → W → R
  | .stop, g, w => g [] w
  | .go c f, g, w => K c w fun p => law (f p.1) (fun r => g (p.1 :: r)) p.2
/-- KEPT GIVEN THE REST AND THE ANSWER: start at w with x spread as avX w. After any contact the pair (answer, new w) has the chances K, and x is spread as avX (new w), whatever the answer. -/
def KeptGiven : Prop := ∀ c w (h : A → W → X → R),
  avX w (fun x => avD fun d => h (step c w x d).1 (step c w x d).2.1 (step c w x d).2.2) = K c w fun p => avX p.2 (h p.1 p.2)
/-- **x only plays dice, and stays unknown.** For every plan, every record and every function of the final contents: the full world has the averages of the chance law on w,
and at the end x is still spread as avX(w): no record says more about x than w does. -/
theorem dice (k : KeptGiven step avD avX K) : ∀ (p : Plan C A) (g : List A → W → X → R) (w : W),
    avX w (full step avD p g w) = law K p (fun r w' => avX w' (g r w')) w := by
  intro p; induction p with
  | stop => intro g w; rfl
  | go c f ih =>
    intro g w
    have e := k c w fun a w' x' => full step avD (f a) (fun r => g (a :: r)) w' x'
    show avX w (fun x => avD fun d => _) = _
    rw [e]; show _ = K c w _
    congr 1; funext q; exact ih q.1 (fun r => g (q.1 :: r)) q.2
/-- for everything that depends on the record alone (constants average to themselves) -/
theorem dice_records (k : KeptGiven step avD avX K) (one : ∀ w (a : R), avX w (fun _ => a) = a) (p : Plan C A) (g : List A → R) (w : W) :
    avX w (full step avD p (fun r _ _ => g r) w) = law K p (fun r _ => g r) w := by
  rw [dice step avD avX K k]; congr 1; funext r w'; exact one w' _
/-- **Converse.** Every chance law on w, given by a rule k that uses one fresh digit u, comes from a law without any chance: x = an endless row of digits; a contact uses up the first.
`row`: averaging over a row = averaging over its first digit and then over the rest. -/
theorem converse {U : Type} (k : C → W → U → A × W) (avU : (U → R) → R) (avS : ((Nat → U) → R) → R)
    (row : ∀ h : U → (Nat → U) → R, avS (fun s => h (s 0) fun n => s (n + 1)) = avU fun u => avS (h u)) :
    KeptGiven (fun c w (s : Nat → U) (_ : Unit) => ((k c w (s 0)).1, (k c w (s 0)).2, fun n => s (n + 1))) (fun h => h ()) (fun _ => avS)
      (fun c w f => avU fun u => f (k c w u)) := by
  intro c w h; exact row fun u s => h (k c w u).1 (k c w u).2 s
/-- **"Given the answer" can't be dropped.** An ordinary bit x, w trivial: reading shows x and leaves it. The even spread is kept (answers not used), but two readings always agree and each is fair:
no chance law p on a single w does that. -/
theorem needs_answer : (∀ y : Bool, ([false, true].filter fun x => x == y).length = 1) ∧ ∀ p : Rat, ¬ (p = 1/2 ∧ p * p + (1 - p) * (1 - p) = 1) := by
  refine ⟨by decide, fun p ⟨h, k⟩ => ?_⟩
  subst h; revert k; decide +kernel
/-- **Each direction needs its own set of w.** ν n: the contents that can occur after answer + to n. Each w there is sure for n (repeatable). If all of ν n lie in ν m, then m is sure after n.
So where m isn't sure after n, ν n isn't contained in ν m: endless directions need endlessly many w. -/
theorem own_set {Dir : Type} (ν : Dir → W → Prop) (chance : Dir → W → R) (sure : R) (rep : ∀ n w, ν n w → chance n w = sure) {n m : Dir}
    (open' : ∃ w, ν n w ∧ chance m w ≠ sure) : ∃ w, ν n w ∧ ¬ ν m w := by
  obtain ⟨w, h, k⟩ := open'; exact ⟨w, h, fun q => k (rep m w q)⟩
/-- **Steady under contacts in turn says nothing about one contact.** One contact sets a bit to 1, the other to 0. Taken at random they keep the even spread; each alone destroys it, for everybody to see. -/
theorem busy : (∀ y : Bool, (([false, true].flatMap fun _ => [true, false]).filter fun x => x == y).length = 2) ∧ ([false, true].map fun _ => true) = [true, true] := by decide
#print axioms dice
#print axioms dice_records
#print axioms converse
#print axioms needs_answer
#print axioms own_set
#print axioms busy
end Escapes
