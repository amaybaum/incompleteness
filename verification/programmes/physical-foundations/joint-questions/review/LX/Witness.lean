/-! A COPY OUT OF REACH MAKES THE REST ORDINARY, for every finite plan.  Core Lean.
Hidden state s.  A near contact q shows b with chance c s q b and leaves n s q b.  One contact m with the far carrier K ("read the copy") shows a with chance w s a and leaves t s a. -/
namespace Ordinary
structure Law (S N : Type) where
  c : S → N → Bool → Rat
  n : S → N → Bool → S
  w : S → Bool → Rat
  t : S → Bool → S
  one : ∀ s, w s false + w s true = 1
  /-- no order between separate contacts that shows in the chances -/
  ex : ∀ s q a b, w s a * c (t s a) q b = c s q b * w (n s q b) a
  st : ∀ s q a b, w s a * c (t s a) q b ≠ 0 → n (t s a) q b = t (n s q b) a
variable {S N : Type} (L : Law S N)
/-- a near plan: every next contact is chosen by the record so far -/
inductive Plan (X : Type) | stop | go (q : X) (f : Bool → Plan X)
def law : S → Plan N → List Bool → Rat
  | _, .stop, [] => 1
  | s, .go q f, b :: r => L.c s q b * law (L.n s q b) (f b) r
  | _, _, _ => 0
/-- **As if settled.**  If K isn't touched, every near plan has exactly the law of a world in which the copy has been read and the value noted nowhere. -/
theorem as_if_settled (B : Plan N) : ∀ (s : S) (r : List Bool),
    law L s B r = L.w s false * law L (L.t s false) B r + L.w s true * law L (L.t s true) B r := by
  induction B with
  | stop => intro s r; cases r with
    | nil => show (1:Rat) = L.w s false * 1 + L.w s true * 1; have := L.one s; grind
    | cons b r => show (0:Rat) = L.w s false * 0 + L.w s true * 0; grind
  | go q f ih => intro s r; cases r with
    | nil => show (0:Rat) = L.w s false * 0 + L.w s true * 0; grind
    | cons b r =>
      have key : ∀ a, L.w s a * (L.c (L.t s a) q b * law L (L.n (L.t s a) q b) (f b) r) =
          L.c s q b * (L.w (L.n s q b) a * law L (L.t (L.n s q b) a) (f b) r) := by
        intro a; have e := L.ex s q a b
        by_cases z : L.w s a * L.c (L.t s a) q b = 0
        · rw [z] at e
          have e1 : L.w s a * (L.c (L.t s a) q b * law L (L.n (L.t s a) q b) (f b) r) = (L.w s a * L.c (L.t s a) q b) * law L (L.n (L.t s a) q b) (f b) r := by grind
          have e2 : L.c s q b * (L.w (L.n s q b) a * law L (L.t (L.n s q b) a) (f b) r) = (L.c s q b * L.w (L.n s q b) a) * law L (L.t (L.n s q b) a) (f b) r := by grind
          rw [e1, e2, z, ← e, Rat.zero_mul, Rat.zero_mul]
        · rw [L.st s q a b z]
          have e1 : L.w s a * (L.c (L.t s a) q b * law L (L.t (L.n s q b) a) (f b) r) = (L.w s a * L.c (L.t s a) q b) * law L (L.t (L.n s q b) a) (f b) r := by grind
          rw [e1, e]; grind
      show L.c s q b * law L (L.n s q b) (f b) r = L.w s false * (L.c (L.t s false) q b * law L (L.n (L.t s false) q b) (f b) r) + L.w s true * (L.c (L.t s true) q b * law L (L.n (L.t s true) q b) (f b) r)
      rw [key, key, ih b (L.n s q b) r]; grind
/-- a near question whose answer is certain in the state -/
def Sharp (s : S) (q : N) (b : Bool) : Prop := L.c s q b = 1
/-- **Ordinary.**  If K is a copy of the near fact Z, the near side can't be told from a world where Z has a definite value v (chance w v), by any plan, even one that asks every other question. -/
theorem ordinary (z : N) (s : S) (copy : ∀ a, L.w s a ≠ 0 → Sharp L (L.t s a) z a) :
    ∃ (u : Bool → Rat) (σ : Bool → S), u false + u true = 1 ∧ (∀ a, u a ≠ 0 → Sharp L (σ a) z a) ∧
      ∀ B r, law L s B r = u false * law L (σ false) B r + u true * law L (σ true) B r :=
  ⟨L.w s, L.t s, L.one s, copy, fun B r => as_if_settled L B s r⟩
/-- **Flat laws.**  Contents are vectors (chance carried along), every near contact acts additively.  A far act that only SORTS the runs (splits the content into two parts with the same sum) is silent for every plan. -/
theorem flat {V N : Type} (add : V → V → V) (K : N → Bool → V → V) (tot : V → Rat)
    (hK : ∀ q b u v, K q b (add u v) = add (K q b u) (K q b v)) (ht : ∀ u v, tot (add u v) = tot u + tot v)
    (pl : V → Plan N → List Bool → Rat) (p0 : ∀ v, pl v .stop [] = tot v) (p1 : ∀ v q f b r, pl v (.go q f) (b :: r) = pl (K q b v) (f b) r)
    (p2 : ∀ v q f, pl v (.go q f) [] = 0) (p3 : ∀ v b r, pl v .stop (b :: r) = 0) :
    ∀ (B : Plan N) (u v : V) (r : List Bool), pl (add u v) B r = pl u B r + pl v B r := by
  intro B
  induction B with
  | stop => intro u v r; cases r <;> simp [p0, p3, ht] <;> grind
  | go q f ih => intro u v r; cases r with
    | nil => simp [p2]; grind
    | cons b r => rw [p1, p1, p1, hK, ih]



end Ordinary
/-! LX, checks made for the audit (everything above is B2/Ordinary.lean, unchanged).  Core Lean. -/
namespace LX
/-- near half: open (linked with K), or settled in Z or in X at b; m: what K holds (nothing read yet, or a) -/
inductive St | op | z (b : Bool) (m : Option Bool) | x (b : Bool) (m : Option Bool) deriving DecidableEq
open St
def i (p : Prop) [Decidable p] : Rat := if p then 1 else 0
def w : St → Bool → Rat | op, _ => 1/2 | z _ none, _ => 1/2 | x _ none, _ => 1/2 | z _ (some a), v => i (a = v) | x _ (some a), v => i (a = v)
def t : St → Bool → St | op, a => z a (some a) | z b none, a => z b (some a) | x b none, a => x b (some a) | s, _ => s
/-- question true = Z, false = X.  A settled half repeats its answer; the other question gives a fresh fair answer and overwrites -/
def c : St → Bool → Bool → Rat | op, _, _ => 1/2 | z b _, true, v => i (b = v) | z _ _, false, _ => 1/2 | x b _, false, v => i (b = v) | x _ _, true, _ => 1/2
def n : St → Bool → Bool → St | op, true, v => z v (some v) | op, false, v => x v none | z _ m, true, v => z v m | z _ m, false, v => x v m | x _ m, true, v => z v m | x _ m, false, v => x v m
/-- **The hypotheses of `ordinary` are met by a law in which X and Z exclude each other.** -/
def ledger : Ordinary.Law St Bool where
  c := c
  n := n
  w := w
  t := t
  one := by intro s; rcases s with _ | ⟨_, _ | a⟩ | ⟨_, _ | a⟩ <;> (try cases a) <;> simp [w, i] <;> grind
  ex := by
    intro s q a b
    rcases s with _ | ⟨u, _ | k⟩ | ⟨u, _ | k⟩ <;> cases q <;> cases a <;> cases b <;> (try cases u) <;> (try cases k) <;> simp [w, t, c, n, i]
  st := by
    intro s q a b
    rcases s with _ | ⟨u, _ | k⟩ | ⟨u, _ | k⟩ <;> cases q <;> cases a <;> cases b <;> (try cases u) <;> (try cases k) <;> simp [w, t, c, n, i]
theorem copy_ok : ∀ a, ledger.w op a ≠ 0 → Ordinary.Sharp ledger (ledger.t op a) true a := by
  intro a _; cases a <;> simp [Ordinary.Sharp, ledger, t, c, i]
/-- **A2 `pair_signs`, AX `three_signs`:** the line XX·, X·X, ·XX enters with the sign +.  With the sign r for it the product is that of `pair_signs` times r. -/
theorem same_letter_line : ∀ a b c d e f s12 s13 s23 r : Bool, d = (r ^^ (a ^^ b)) → e = (s13 ^^ (b ^^ c)) → f = (s23 ^^ (d ^^ c)) → f = ((!s12) ^^ (a ^^ e)) →
    (s12 ^^ s13 ^^ s23) = !r := by decide
/-- **A1 `two_pass` / `two_need`:** c(X,·) = (3/5, 0), c(Z,·) = (1, 1), times 5, products times 25.  The inequality of `two_need` holds for all far choices, but no e serves `two_pass`. -/
def cX (b : Bool) : Int := if b then 0 else 3
def cZ (_ : Bool) : Int := 5
theorem gap : (∀ b1 b2 b3 b4, (cX b1 * cX b2 + cZ b1 * cZ b2) + (cX b3 * cX b4 - cZ b3 * cZ b4) ≤ 50) ∧
    ¬ ∃ e : Int, ∀ b b', (cX b * cX b' + cZ b * cZ b' ≤ 25 + e) ∧ -(cX b * cX b' - cZ b * cZ b') ≤ 25 - e := by
  refine ⟨by decide, ?_⟩
  rintro ⟨e, h⟩; have p := (h false false).1; have q := (h true true).2; simp [cX, cZ] at p q; omega
#print axioms ledger
#print axioms copy_ok
#print axioms same_letter_line
#print axioms gap
end LX
