import Lossless
import Product
import Switch
/- LX: weakened and dropped hypotheses, core Lean. -/
namespace LX
/-! SW. 1. `Fires` follows from the other premises as soon as anything at all can occur. -/
theorem fires_free {p : Table} (d : Decides p) (l : Lossless p) (s : Silent p) (h : Protected p)
    (some_run : ∃ s1 s2 s3 a1 a2 a3, p s1 s2 s3 a1 a2 a3)
    (mid : ∀ s1 s2 s3 a1 a2 a3 t, p s1 s2 s3 a1 a2 a3 → ∃ b, p s1 t s3 a1 b a3) : Fires p := by
  obtain ⟨s1, s2, s3, a1, a2, a3, r⟩ := some_run
  obtain ⟨b1, r⟩ := s.1 _ _ _ _ _ _ true r
  obtain ⟨b2, r⟩ := mid _ _ _ _ _ _ false r
  obtain ⟨b3, r⟩ := s.2 _ _ _ _ _ _ false r
  -- X1 is sure given Z2, Z3, so Z1 is open
  obtain ⟨z, q⟩ := s.1 _ _ _ _ _ _ false r
  have o1 : p false false false true b2 b3 := by
    apply Classical.byContradiction; intro n
    refine h.1 _ _ _ _ ⟨_, q⟩ ⟨false, fun a ha => ?_⟩ ⟨_, fun a ha => l a _ _ ha⟩
    cases a; rfl; exact absurd ha n
  -- X2 is sure given Z1, Z3, so Z2 is open
  refine ⟨b3, ?_⟩
  apply Classical.byContradiction; intro n
  refine h.2 _ _ _ _ ⟨_, o1⟩ ⟨false, fun a ha => ?_⟩ ⟨_, fun a ha => d.1 _ a _ ha⟩
  cases a; rfl; exact absurd ha n
/-- own contents, lossless switch, protection: no world in which anything happens at all -/
theorem one_must_go' {p : Table} (d : Decides p) (l : Lossless p) (h : Protected p) (r : ∃ s1 s2 s3 a1 a2 a3, p s1 s2 s3 a1 a2 a3) :
    ¬ OwnContents p := by
  intro o
  refine one_must_go d l (fires_free d l (own_silent o) h r ?_) h o
  obtain ⟨L, h1, h2⟩ := o
  intro s1 s2 s3 a1 a2 a3 t q; obtain ⟨x1, z1, x2, z2, x3, z3, hl, rfl, rfl, rfl⟩ := h2 _ _ _ _ _ _ q
  exact ⟨_, h1 _ _ _ _ _ _ hl s1 t s3⟩
/-- 2. half of `Lossless` is enough: "both Z minus ⇒ X1 minus" -/
theorem one_way {p : Table} (d : Decides p) (l : ∀ a, p true false false a true true → a = true) (f : Fires p) (h : Protected p) : ¬ OwnContents p := by
  intro o
  have c := forced_case d f (own_silent o) h
  obtain ⟨L, h1, h2⟩ := o
  obtain ⟨x1, z1, x2, z2, x3, z3, hl, e1, e2, e3⟩ := h2 _ _ _ _ _ _ c
  simp only [pick, ite_true] at e1 e2 e3; subst e1; subst e2; subst e3
  have r2 := d.1 _ _ _ (h1 _ _ _ _ _ _ hl false true false); have r3 := d.2 _ _ _ (h1 _ _ _ _ _ _ hl false false true)
  simp only [pick, ite_true] at r2 r3
  have q := h1 _ _ _ _ _ _ hl true false false
  cases z1 <;> cases z2 <;> cases z3 <;> simp at r2 r3
  exact absurd (l _ (by simpa [pick] using q)) (by decide)
/-- 3. with own contents, protection of ONE body (the decider) is enough -/
theorem one_body_enough {p : Table} (d : Decides p) (l : Lossless p) (f : Fires p)
    (h : ∀ s2 s3 a2 a3, (∃ a, p false s2 s3 a a2 a3) → (∃ z, ∀ a, p false s2 s3 a a2 a3 → a = z) → ¬ ∃ x, ∀ a, p true s2 s3 a a2 a3 → a = x) : ¬ OwnContents p := by
  rintro ⟨L, h1, h2⟩
  obtain ⟨c, hc⟩ := f
  obtain ⟨x1, z1, x2, z2, x3, z3, hl, e1, e2, e3⟩ := h2 _ _ _ _ _ _ hc
  simp only [pick] at e1 e2 e3
  have key : ∀ {x1 z1 x2 z2 x3 z3}, L x1 z1 x2 z2 x3 z3 → x3 = true → z1 = true ∧ x1 = x2 := fun hl m => by
    have := how_exposed d l h1 hl m; exact ⟨this.1, this.2.2⟩
  have r := own_even d l h1 hl
  have m : x3 = true := by rw [r.2.2]; simp at e1 e2; simp [e1, e2]
  refine h true true x2 x3 ⟨_, h1 _ _ _ _ _ _ hl false true true⟩ ⟨true, fun a ha => ?_⟩ ⟨x2, fun a ha => ?_⟩
  · obtain ⟨y1, w1, y2, w2, y3, w3, kl, k1, k2, k3⟩ := h2 _ _ _ _ _ _ ha
    simp only [pick, ite_true] at k1 k2 k3; exact (by simpa using k1 : w1 = a) ▸ (key kl (k3.trans m)).1
  · obtain ⟨y1, w1, y2, w2, y3, w3, kl, k1, k2, k3⟩ := h2 _ _ _ _ _ _ ha
    simp only [pick, ite_true] at k1 k2 k3; exact k1.symm.trans ((key kl (k3.trans m)).2.trans k2)
/-- and the one-body form can't do without `Fires`: Z2 = Z3 = + always, Z1 open -/
def lone : Table := fun s1 s2 s3 a1 a2 a3 => ∃ z1 : Bool, a1 = pick s1 false z1 ∧ a2 = false ∧ a3 = false
instance : ∀ a b c d e f, Decidable (lone a b c d e f) := fun _ _ _ _ _ _ => inferInstanceAs (Decidable (∃ _, _))
theorem lone_ok : Decides lone ∧ Lossless lone ∧ ¬ Fires lone ∧ ¬ Protected lone ∧
   ∀ s2 s3 a2 a3, (∃ a, lone false s2 s3 a a2 a3) → (∃ z, ∀ a, lone false s2 s3 a a2 a3 → a = z) → ¬ ∃ x, ∀ a, lone true s2 s3 a a2 a3 → a = x := by decide +kernel
/-! C1. `constant` and `constant_of_four` without `Free`: two kinds +++ and −−− -/
def twoKinds (t : Product.Res) : Bool := t.x == t.y && t.y == t.z
theorem free_needed : Product.PairsAlike twoKinds ∧ (Product.all.filter twoKinds).length ≤ 4 ∧ ¬ ∃ s, ∀ t, twoKinds t = true → Product.odd t = s := by
  refine ⟨?_, by decide, ?_⟩
  · intro m m' z ⟨e1, e2, _, _⟩ s
    have k (a b c) := z ⟨a, b, c⟩
    have k1 := k false false true; have k2 := k false true false; have k3 := k false true true
    have k4 := k true false false; have k5 := k true false true; have k6 := k true true false
    simp [twoKinds] at k1 k2 k3 k4 k5 k6
    simp [Product.sum, Product.all, Product.sg, k1, k2, k3, k4, k5, k6] at e1 e2
    rcases s with ⟨_ | _, _ | _, _ | _⟩ <;> omega
  · rintro ⟨s, h⟩
    have a := h ⟨false, false, false⟩ rfl; have b := h ⟨true, true, true⟩ rfl
    rw [← a] at b; exact absurd b (by decide)
/-! B3. without "one-to-one" the theorem fails: one accessible bit q_c·q_a -/
def andBit (x : Fin 2 → B) : Unit → Bool := fun _ => (x 0).1 && (x 1).1
theorem loss_lets_switch : KeepsHalfKnown andBit ∧ ¬ Definite andBit ∧
    andBit (flipAt 0 (true,false) (flipAt 1 (true,false) fun _ => (false,false))) ≠ add (add (andBit fun _ => (false,false)) (andBit (flipAt 0 (true,false) fun _ => (false,false)))) (andBit (flipAt 1 (true,false) fun _ => (false,false))) := by
  refine ⟨fun k x _ a b c ha hb hc => ?_, fun h => ?_, fun h => absurd (congrFun h ()) (by decide)⟩
  · have t : ∀ p q r : Bool, ((p ^^ q) ^^ r) = p ∨ ((p ^^ q) ^^ r) = q ∨ ((p ^^ q) ^^ r) = r := by decide
    rcases t (andBit a ()) (andBit b ()) (andBit c ()) with e | e | e
    · exact ⟨a, ha, funext fun _ => e.symm⟩
    · exact ⟨b, hb, funext fun _ => e.symm⟩
    · exact ⟨c, hc, funext fun _ => e.symm⟩
  · have := h (fun _ => (false,true)) (fun _ => (false,false)) (fun _ => (by decide : ((false,true) : B) ≠ (false,false))) (fun _ => (false,false)) (fun i => if i = 0 then (false,true) else (false,false))
      (fun _ => Or.inl rfl) (fun i => by by_cases e : i = 0 <;> simp [e, plus]) (by funext _; rfl)
    exact absurd (congrFun this 0) (by decide)
end LX
#print axioms LX.fires_free
#print axioms LX.one_must_go'
#print axioms LX.one_way
#print axioms LX.one_body_enough
#print axioms LX.lone_ok
#print axioms LX.free_needed
#print axioms LX.loss_lets_switch
