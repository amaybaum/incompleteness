/-! L5. Generic versions: values in ANY commutative ring R (whole numbers, residues mod q, reals), any coefficient α. -/
universe u
open Lean.Grind
section
variable {R : Type u} [CommRing R]
abbrev G (R : Type u) := Int → Int → Int → R
structure W (R : Type u) where
  a : G R
  b : G R
  c : G R
def cf (w : W R) : W R := ⟨fun x y z => (w.c x (y+1) z - w.c x y z) - (w.b x y (z+1) - w.b x y z),
  fun x y z => (w.a x y (z+1) - w.a x y z) - (w.c (x+1) y z - w.c x y z),
  fun x y z => (w.b (x+1) y z - w.b x y z) - (w.a x (y+1) z - w.a x y z)⟩
def cb (w : W R) : W R := ⟨fun x y z => (w.c x y z - w.c x (y-1) z) - (w.b x y z - w.b x y (z-1)),
  fun x y z => (w.a x y z - w.a x y (z-1)) - (w.c x y z - w.c (x-1) y z),
  fun x y z => (w.b x y z - w.b (x-1) y z) - (w.a x y z - w.a x (y-1) z)⟩
def df (w : W R) : G R := fun x y z => (w.a (x+1) y z - w.a x y z) + (w.b x (y+1) z - w.b x y z) + (w.c x y (z+1) - w.c x y z)
def db (w : W R) : G R := fun x y z => (w.a x y z - w.a (x-1) y z) + (w.b x y z - w.b x (y-1) z) + (w.c x y z - w.c x y (z-1))
def nb (f : G R) : G R := fun x y z => f (x+1) y z + f (x-1) y z + f x (y+1) z + f x (y-1) z + f x y (z+1) + f x y (z-1)
def E (c n : W R) : W R := ⟨fun x y z => (cb c).a x y z - (cb n).a x y z,
  fun x y z => (cb c).b x y z - (cb n).b x y z, fun x y z => (cb c).c x y z - (cb n).c x y z⟩
def B (c : W R) : W R := cf (cb c)
/-- the selected second-order form (xiii) for three numbers per cell, coefficient α -/
def Law (α : R) (w : Nat → W R) : Prop := ∀ t x y z,
  (w (t+2)).a x y z = α * nb (w (t+1)).a x y z - (w t).a x y z ∧
  (w (t+2)).b x y z = α * nb (w (t+1)).b x y z - (w t).b x y z ∧
  (w (t+2)).c x y z = α * nb (w (t+1)).c x y z - (w t).c x y z

theorem gen_divE (c n : W R) (x y z : Int) : db (E c n) x y z = 0 := by simp only [db, E, cb]; grind
theorem gen_divB (c : W R) (x y z : Int) : df (B c) x y z = 0 := by simp only [df, B, cf, cb]; grind
theorem gen_faraday (c n : W R) (x y z : Int) :
    (B n).a x y z - (B c).a x y z = -(cf (E c n)).a x y z ∧ (B n).b x y z - (B c).b x y z = -(cf (E c n)).b x y z ∧
    (B n).c x y z - (B c).c x y z = -(cf (E c n)).c x y z := by
  simp only [B, E, cf]; refine ⟨?_, ?_, ?_⟩ <;> grind
/-- fourth equation for every coefficient: E(t+1) − E(t) = α curl B − (6α − 2) curl w -/
theorem gen_fourth (α : R) (w : Nat → W R) (h : Law α w) (t : Nat) (x y z : Int) :
    (E (w (t+1)) (w (t+2))).a x y z - (E (w t) (w (t+1))).a x y z
      = α * (cb (B (w (t+1)))).a x y z - (6*α - 2) * (cb (w (t+1))).a x y z ∧
    (E (w (t+1)) (w (t+2))).b x y z - (E (w t) (w (t+1))).b x y z
      = α * (cb (B (w (t+1)))).b x y z - (6*α - 2) * (cb (w (t+1))).b x y z ∧
    (E (w (t+1)) (w (t+2))).c x y z - (E (w t) (w (t+1))).c x y z
      = α * (cb (B (w (t+1)))).c x y z - (6*α - 2) * (cb (w (t+1))).c x y z := by
  have h0 := h t
  simp only [E, B, cf, cb, h0, nb, Int.add_sub_cancel, Int.sub_add_cancel]
  refine ⟨?_, ?_, ?_⟩ <;> grind
/-- with 3α = 1 the extra term is absent -/
theorem gen_fourth_third (α : R) (third : 3 * α = 1) (w : Nat → W R) (h : Law α w) (t : Nat) (x y z : Int) :
    (E (w (t+1)) (w (t+2))).a x y z - (E (w t) (w (t+1))).a x y z = α * (cb (B (w (t+1)))).a x y z ∧
    (E (w (t+1)) (w (t+2))).b x y z - (E (w t) (w (t+1))).b x y z = α * (cb (B (w (t+1)))).b x y z ∧
    (E (w (t+1)) (w (t+2))).c x y z - (E (w t) (w (t+1))).c x y z = α * (cb (B (w (t+1)))).c x y z := by
  have := gen_fourth α w h t x y z
  have k : 6*α - 2 = 0 := by grind
  rw [k] at this; grind

/-- B T1, algebraic core, values in any commutative ring (so also real numbers). -/
theorem gen_kept_charge {Z : Type u} (sub : Z → Z → Z) (ip : Z → Z → R) (F X : Z → Z) (b : Z)
    (subl : ∀ p q r, ip (sub p q) r = ip p r - ip q r) (sym : ∀ p q, ip p q = ip q p)
    (anti : ∀ p q, ip p (X q) = - ip (X p) q)
    (inv : ∀ z, ip (F z) (X z) + ip b (F z) - 2 * ip b z = 0) (z z' : Z) :
    ip (sub (F z') z) (X z') + ip b (sub (sub (F z') z) z') = ip z' (X z) + ip b (sub z' z) := by
  have s : ∀ p q, ip b (sub p q) = ip b p - ip b q := fun p q => by rw [sym, subl, sym p, sym q]
  have a := anti z' z; have c := sym (X z') z; have i := inv z'; have d := anti z z'; have g := sym z' (X z)
  rw [subl, s, s, s]; grind

/-- interacting law: an additional term N which reads w only through its curls (now and one tick earlier) -/
def LawN (α : R) (N : W R → W R → W R) (w : Nat → W R) : Prop := ∀ t x y z,
  (w (t+2)).a x y z = α * nb (w (t+1)).a x y z - (w t).a x y z + (N (cb (w (t+1))) (cb (w t))).a x y z ∧
  (w (t+2)).b x y z = α * nb (w (t+1)).b x y z - (w t).b x y z + (N (cb (w (t+1))) (cb (w t))).b x y z ∧
  (w (t+2)).c x y z = α * nb (w (t+1)).c x y z - (w t).c x y z + (N (cb (w (t+1))) (cb (w t))).c x y z
/-- the curl obeys a law of its own -/
theorem curl_law (α : R) (N : W R → W R → W R) (w : Nat → W R) (h : LawN α N w) (t : Nat) :
    cb (w (t+2)) = ⟨fun x y z => α * nb (cb (w (t+1))).a x y z - (cb (w t)).a x y z + (cb (N (cb (w (t+1))) (cb (w t)))).a x y z,
      fun x y z => α * nb (cb (w (t+1))).b x y z - (cb (w t)).b x y z + (cb (N (cb (w (t+1))) (cb (w t)))).b x y z,
      fun x y z => α * nb (cb (w (t+1))).c x y z - (cb (w t)).c x y z + (cb (N (cb (w (t+1))) (cb (w t)))).c x y z⟩ := by
  have h0 := h t
  generalize N (cb (w (t+1))) (cb (w t)) = n at *
  simp only [cb, h0, nb, W.mk.injEq]
  have e1 : ∀ x : Int, x + 1 - 1 = x := by omega
  have e2 : ∀ x : Int, x - 1 + 1 = x := by omega
  refine ⟨?_, ?_, ?_⟩ <;> (funext x y z; simp only [e1, e2]; grind)
/-- so two histories with equal curls at the first two ticks have equal curls for ever: what is hidden stays hidden -/
theorem hidden_stays_hidden (α : R) (N : W R → W R → W R) (w v : Nat → W R) (hw : LawN α N w) (hv : LawN α N v)
    (h0 : cb (w 0) = cb (v 0)) (h1 : cb (w 1) = cb (v 1)) (t : Nat) : cb (w t) = cb (v t) := by
  have : cb (w t) = cb (v t) ∧ cb (w (t+1)) = cb (v (t+1)) := by
    induction t with
    | zero => exact ⟨h0, h1⟩
    | succ t ih => exact ⟨ih.2, by rw [curl_law α N w hw t, curl_law α N v hv t, ih.1, ih.2]⟩
  exact this.1
end
#print axioms hidden_stays_hidden
#print axioms gen_divE
#print axioms gen_divB
#print axioms gen_faraday
#print axioms gen_fourth
#print axioms gen_fourth_third
#print axioms gen_kept_charge

/-- CONTROL: a full whole-number history of 3(n+p) = six neighbours in which E and B are both not zero; so the hypotheses aren't empty
(stated for the integer rule of L1; here the b-component only, the others are 0) -/
theorem history_exists : ∃ g : Nat → Int → Int, (∀ t x, 3 * (g (t+2) x + g t x) = g (t+1) (x+1) + g (t+1) (x-1) + 4 * g (t+1) x) ∧
    (g 1 0 - g 1 (-1)) - (g 2 0 - g 2 (-1)) ≠ 0 ∧ (g 1 1 - g 1 0) - (g 1 0 - g 1 (-1)) ≠ 0 := by
  refine ⟨fun t x => 9 * (t * (x*x)) + t*(t*t) - t, ?_, by decide, by decide⟩
  intro t x; push_cast; grind
#print axioms history_exists
/-- instance for gen_kept_charge: one cell with two numbers, F = id, X = quarter turn, b = 0; the kept charge is not always 0 -/
theorem charge_instance : ∃ (F X : Int × Int → Int × Int) (ip : Int × Int → Int × Int → Int),
    (∀ p q, ip p q = ip q p) ∧ (∀ p q, ip p (X q) = - ip (X p) q) ∧ (∀ z, ip (F z) (X z) = 0) ∧ ip (0,1) (X (1,0)) ≠ 0 :=
  ⟨id, fun p => (-p.2, p.1), fun p q => p.1*q.1 + p.2*q.2, by intro p q; grind, by intro p q; grind, by intro z; simp only [id]; grind, by decide⟩
#print axioms charge_instance
