import Mathlib
/-! DA2, part 2. Carriers and nothing else: every carrier is linked with exactly one other, by a relation
from a group `G`. One contact: `i` (left) meets `j` (right) with result `v`. The two become linked by `h v`,
their old partners by the composed relation, at any distance. Weights: a class function `q`. -/
open Finset
namespace DA2L
set_option linter.unusedSectionVars false
variable {I G O : Type*} [DecidableEq I] [Group G] [Fintype O]

@[ext] structure St (I G : Type*) where
  p : I → I
  g : I → G

/-- every carrier has one partner, and the relation read from the other end is the inverse -/
def Ok (s : St I G) : Prop := (∀ i, s.p (s.p i) = i) ∧ (∀ i, s.p i ≠ i) ∧ ∀ i, s.g (s.p i) = (s.g i)⁻¹

def put (h : O → G) (i j : I) (v : O) (s : St I G) : St I G where
  p m := if m = i then j else if m = j then i else if m = s.p i then s.p j else if m = s.p j then s.p i else s.p m
  g m := if m = i then h v else if m = j then (h v)⁻¹ else if m = s.p i then s.g (s.p i) * h v * s.g j
    else if m = s.p j then (s.g (s.p i) * h v * s.g j)⁻¹ else s.g m

/-- chance of `v`: `c` if the two are not linked with each other, else read from their relation -/
def ch (q : G → ℚ) (c : ℚ) (h : O → G) (i j : I) (v : O) (s : St I G) : ℚ :=
  if s.p i = j then q ((h v)⁻¹ * s.g i) else c

lemma put_vals (h : O → G) {i j : I} (hij : i ≠ j) (v : O) {s : St I G} (hs : Ok s) :
    (put h i j v s).p i = j ∧ (put h i j v s).p j = i ∧ (put h i j v s).g i = h v ∧
    (put h i j v s).g j = (h v)⁻¹ ∧
    (s.p i ≠ j → (put h i j v s).p (s.p i) = s.p j ∧ (put h i j v s).p (s.p j) = s.p i ∧
      (put h i j v s).g (s.p i) = (s.g i)⁻¹ * h v * s.g j ∧
      (put h i j v s).g (s.p j) = ((s.g i)⁻¹ * h v * s.g j)⁻¹) ∧
    ∀ m, m ≠ i → m ≠ j → m ≠ s.p i → m ≠ s.p j →
      (put h i j v s).p m = s.p m ∧ (put h i j v s).g m = s.g m := by
  obtain ⟨h1, h2, h3⟩ := hs
  have inj : ∀ a b, s.p a = s.p b → a = b := fun a b e => by rw [← h1 a, e, h1]
  refine ⟨by simp [put], by simp [put, hij.symm], by simp [put], by simp [put, hij.symm], fun hn => ?_,
    fun m a b c d => by simp [put, a, b, c, d]⟩
  have e1 : s.p j ≠ i := fun e => hn (by rw [← e, h1])
  have e2 : s.p j ≠ s.p i := fun e => hij (inj _ _ e.symm)
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [put, h2, hn, e1, e2, h3]

theorem put_ok (h : O → G) {i j : I} (hij : i ≠ j) (v : O) {s : St I G} (hs : Ok s) : Ok (put h i j v s) := by
  obtain ⟨p1, p2, p3, p4, p5, p6⟩ := put_vals h hij v hs
  generalize put h i j v s = t at *
  obtain ⟨h1, h2, h3⟩ := hs
  have inj : ∀ a b, s.p a = s.p b → a = b := fun a b e => by rw [← h1 a, e, h1]
  have key : ∀ m, t.p (t.p m) = m ∧ t.p m ≠ m ∧ t.g (t.p m) = (t.g m)⁻¹ := by
    intro m
    by_cases a : m = i
    · subst a; rw [p1, p2, p3, p4]; exact ⟨rfl, hij.symm, rfl⟩
    by_cases b : m = j
    · subst b; rw [p2, p1, p3, p4]; exact ⟨rfl, hij, (inv_inv _).symm⟩
    by_cases c : m = s.p i
    · have x : s.p i ≠ j := fun e => b (c.trans e)
      obtain ⟨r1, r2, r3, r4⟩ := p5 x
      rw [c, r1, r2, r3, r4]; exact ⟨rfl, fun e => hij (inj _ _ e.symm), rfl⟩
    by_cases d : m = s.p j
    · have x : s.p i ≠ j := fun e => a (by rw [d, ← e, h1])
      obtain ⟨r1, r2, r3, r4⟩ := p5 x
      rw [d, r2, r1, r3, r4]; exact ⟨rfl, fun e => hij (inj _ _ e), (inv_inv _).symm⟩
    obtain ⟨r1, r2⟩ := p6 m a b c d
    obtain ⟨r3, r4⟩ := p6 (s.p m) (fun e => c (by rw [← e, h1])) (fun e => d (by rw [← e, h1]))
      (fun e => a (inj _ _ e)) (fun e => b (inj _ _ e))
    rw [r1, r3, r4, r2]; exact ⟨h1 m, h2 m, h3 m⟩
  exact ⟨fun m => (key m).1, fun m => (key m).2.1, fun m => (key m).2.2⟩

/-- a state is known by its values at six carriers and outside -/
lemma st_ext {s t : St I G} (h : ∀ m, s.p m = t.p m ∧ s.g m = t.g m) : s = t :=
  St.ext (funext fun m => (h m).1) (funext fun m => (h m).2)

variable (q : G → ℚ) (c : ℚ) (h : O → G)
set_option linter.unusedSimpArgs false in
set_option maxHeartbeats 4000000 in
/-- two contacts without a common carrier may be exchanged: same final state -/
theorem put_comm {i j k l : I} (hij : i ≠ j) (hkl : k ≠ l) (hik : i ≠ k) (hil : i ≠ l) (hjk : j ≠ k)
    (hjl : j ≠ l) (v w : O) {s : St I G} (hs : Ok s) :
    put h k l w (put h i j v s) = put h i j v (put h k l w s) := by
  obtain ⟨h1, h2, h3⟩ := hs
  have inj : ∀ a b, s.p a = s.p b → a = b := fun a b e => by rw [← h1 a, e, h1]
  have np : ∀ a b, a ≠ b → s.p a ≠ s.p b := fun a b e e' => e (inj _ _ e')
  have sw : ∀ a b, s.p a = b → s.p b = a := fun a b e => by rw [← e, h1]
  have sn : ∀ a b, s.p a ≠ b → s.p b ≠ a ∧ a ≠ s.p b ∧ b ≠ s.p a :=
    fun a b e => ⟨fun e' => e (sw _ _ e'), fun e' => e (sw _ _ e'.symm), fun e' => e e'.symm⟩
  have n1 := np _ _ hij; have n2 := np _ _ hkl; have n3 := np _ _ hik; have n4 := np _ _ hil
  have n5 := np _ _ hjk; have n6 := np _ _ hjl
  have o5 := (h2 i).symm; have o6 := (h2 j).symm; have o7 := (h2 k).symm; have o8 := (h2 l).symm
  have o1 := h2 i; have o2 := h2 j; have o3 := h2 k; have o4 := h2 l
  have g1 := h3 i; have g2 := h3 j; have g3 := h3 k; have g4 := h3 l
  have l1 := h1 i; have l2 := h1 j; have l3 := h1 k; have l4 := h1 l
  have s1 := sw i j; have s2 := sw k l; have s3 := sw i k; have s4 := sw i l; have s5 := sw j k; have s6 := sw j l
  have t1 := sn i j; have t2 := sn k l; have t3 := sn i k; have t4 := sn i l; have t5 := sn j k; have t6 := sn j l
  have m1 := hij.symm; have m2 := hkl.symm; have m3 := hik.symm; have m4 := hil.symm
  have m5 := hjk.symm; have m6 := hjl.symm
  have r1 := n1.symm; have r2 := n2.symm; have r3 := n3.symm; have r4 := n4.symm
  have r5 := n5.symm; have r6 := n6.symm
  have gs : ∀ a b, s.p a = b → s.g b = (s.g a)⁻¹ := fun a b e => by rw [← e, h3]
  have u1 := gs i j; have u2 := gs k l; have u3 := gs i k; have u4 := gs i l; have u5 := gs j k; have u6 := gs j l
  clear inj np sw sn gs h1 h2 h3
  apply st_ext
  intro m
  by_cases ij : s.p i = j <;> by_cases kl : s.p k = l <;> by_cases ik : s.p i = k <;>
    by_cases il : s.p i = l <;> by_cases jk : s.p j = k <;> by_cases jl : s.p j = l <;>
    first
    | exact absurd (ij.symm.trans ik) hjk | exact absurd (ij.symm.trans il) hjl
    | exact absurd (ik.symm.trans il) hkl | exact absurd (jk.symm.trans jl) hkl
    | exact absurd ((s1 ij).symm.trans jk) hik | exact absurd ((s1 ij).symm.trans jl) hil
    | exact absurd ((s3 ik).symm.trans kl) hil | exact absurd ((s4 il).symm.trans (s2 kl)) hik
    | exact absurd ((s5 jk).symm.trans kl) hjl | exact absurd ((s6 jl).symm.trans (s2 kl)) hjk
    | exact absurd (ik.trans jk.symm) n1 | exact absurd (il.trans jl.symm) n1
    | skip
  all_goals
    simp only [ij, kl, ik, il, jk, jl, true_implies, ne_eq, not_true_eq_false, not_false_eq_true, false_implies] at s1 s2 s3 s4 s5 s6 u1 u2 u3 u4 u5 u6 t1 t2 t3 t4 t5 t6
    by_cases mi : m = i
    · first | (constructor <;> simp [put, mul_assoc, *]; done) | (exfalso; simp_all; done)
    by_cases mj : m = j
    · first | (constructor <;> simp [put, mul_assoc, *]; done) | (exfalso; simp_all; done)
    by_cases mk : m = k
    · first | (constructor <;> simp [put, mul_assoc, *]; done) | (exfalso; simp_all; done)
    by_cases ml : m = l
    · first | (constructor <;> simp [put, mul_assoc, *]; done) | (exfalso; simp_all; done)
    by_cases pi : m = s.p i
    · first | (constructor <;> simp [put, mul_assoc, *]; done) | (exfalso; simp_all; done)
    by_cases pj : m = s.p j
    · first | (constructor <;> simp [put, mul_assoc, *]; done) | (exfalso; simp_all; done)
    by_cases pk : m = s.p k
    · first | (constructor <;> simp [put, mul_assoc, *]; done) | (exfalso; simp_all; done)
    by_cases pl : m = s.p l
    · first | (constructor <;> simp [put, mul_assoc, *]; done) | (exfalso; simp_all; done)
    first | (constructor <;> simp [put, mul_assoc, *]; done) | (exfalso; simp_all; done)

set_option linter.unusedSimpArgs false in
/-- ... and the same joint chances. Needed of `q`: inverse and order inside do not matter. -/
theorem ch_comm (q1 : ∀ g, q g⁻¹ = q g) (q2 : ∀ a b, q (a * b) = q (b * a)) {i j k l : I} (hij : i ≠ j)
    (hkl : k ≠ l) (hik : i ≠ k) (hil : i ≠ l) (hjk : j ≠ k)
    (hjl : j ≠ l) (v w : O) {s : St I G} (hs : Ok s) :
    ch q c h i j v s * ch q c h k l w (put h i j v s) = ch q c h k l w s * ch q c h i j v (put h k l w s) := by
  obtain ⟨h1, h2, h3⟩ := hs
  have inj : ∀ a b, s.p a = s.p b → a = b := fun a b e => by rw [← h1 a, e, h1]
  have sw : ∀ a b, s.p a = b → s.p b = a := fun a b e => by rw [← e, h1]
  have gs : ∀ a b, s.p a = b → s.g b = (s.g a)⁻¹ := fun a b e => by rw [← e, h3]
  -- whether k, l are linked after the first contact
  have P : ∀ {i j k l : I} (v : O), i ≠ j → k ≠ l → i ≠ k → i ≠ l → j ≠ k → j ≠ l →
      ((put h i j v s).p k = l ↔ s.p k = l ∨ (s.p k = i ∧ s.p l = j) ∨ (s.p k = j ∧ s.p l = i)) := by
    intro i j k l v hij hkl hik hil hjk hjl
    have e1 : k = s.p i ↔ s.p k = i := ⟨fun e => by rw [e, h1], fun e => by rw [← e, h1]⟩
    have e2 : k = s.p j ↔ s.p k = j := ⟨fun e => by rw [e, h1], fun e => by rw [← e, h1]⟩
    have e3 : s.p j = l ↔ s.p l = j := ⟨sw _ _, sw _ _⟩
    have e4 : s.p i = l ↔ s.p l = i := ⟨sw _ _, sw _ _⟩
    simp only [put, hik.symm, hjk.symm, if_false, e1, e2]
    by_cases a : s.p k = i
    · simp [a, hij, hil, e3]
    · by_cases b : s.p k = j
      · simp [b, hij.symm, hjl, e4]
      · simp [a, b]
  have P1 := P v hij hkl hik hil hjk hjl
  have P2 := P w hkl hij hik.symm hjk.symm hil.symm hjl.symm
  have e1 : k = s.p i ↔ s.p k = i := ⟨fun e => by rw [e, h1], fun e => by rw [← e, h1]⟩
  have e2 : k = s.p j ↔ s.p k = j := ⟨fun e => by rw [e, h1], fun e => by rw [← e, h1]⟩
  have e3 : i = s.p k ↔ s.p k = i := ⟨fun e => e.symm, fun e => e.symm⟩
  have e4 : i = s.p l ↔ s.p l = i := ⟨fun e => e.symm, fun e => e.symm⟩
  by_cases la : s.p k = i ∧ s.p l = j
  · obtain ⟨a, b⟩ := la
    have x1 : s.p i = k := sw _ _ a
    have x2 : s.p j = l := sw _ _ b
    have y1 := gs _ _ a; have y2 := gs _ _ b
    have z1 : (put h i j v s).g k = s.g k * h v * s.g j := by
      simp [put, hik.symm, hjk.symm, x1]
    have z2 : (put h k l w s).g i = s.g i * h w * s.g l := by
      simp [put, hik, hil, a]
    have z3 : s.p i ≠ j := by rw [x1]; exact hjk.symm
    have z4 : s.p k ≠ l := by rw [a]; exact hil
    rw [ch, if_neg z3, ch, if_pos (P1.2 (by simp [a, b])), ch, if_neg z4, ch, if_pos (P2.2 (by simp [x1, x2])),
      z1, z2, y1, y2]
    congr 1
    rw [← q1 ((h v)⁻¹ * _)]
    have : ((h v)⁻¹ * ((s.g k)⁻¹ * h w * s.g l))⁻¹ = ((s.g l)⁻¹ * (h w)⁻¹) * (s.g k * h v) := by group
    rw [this, q2]
    have : s.g k * h v * ((s.g l)⁻¹ * (h w)⁻¹) = (s.g k * h v * (s.g l)⁻¹) * (h w)⁻¹ := by group
    rw [← this, q2]
  by_cases lb : s.p k = j ∧ s.p l = i
  · obtain ⟨a, b⟩ := lb
    have x1 : s.p i = l := sw _ _ b
    have x2 : s.p j = k := sw _ _ a
    have z1 : (put h i j v s).g k = (s.g l * h v * s.g j)⁻¹ := by
      simp [put, hik.symm, hjk.symm, x1, x2, hkl]
    have z2 : (put h k l w s).g i = (s.g j * h w * s.g l)⁻¹ := by
      simp [put, hik, hil, a, b, hij]
    have z3 : s.p i ≠ j := by rw [x1]; exact hjl.symm
    have z4 : s.p k ≠ l := by rw [a]; exact hjl
    rw [ch, if_neg z3, ch, if_pos (P1.2 (by simp [a, b])), ch, if_neg z4, ch, if_pos (P2.2 (by simp [x1, x2])),
      z1, z2]
    congr 1
    rw [← mul_inv_rev, ← mul_inv_rev, q1, q1]
    have : s.g l * h v * s.g j * h w = (s.g l * h v) * (s.g j * h w) := by group
    rw [this, q2]
    congr 1; group
  · have lb' : ¬(s.p i = l ∧ s.p j = k) := fun e => lb ⟨sw _ _ e.2, sw _ _ e.1⟩
    have la' : ¬(s.p i = k ∧ s.p j = l) := fun e => la ⟨sw _ _ e.1, sw _ _ e.2⟩
    have w1 : (put h i j v s).p k = l ↔ s.p k = l := 
      P1.trans ⟨fun e => e.resolve_right fun x => x.elim la lb, Or.inl⟩
    have w2 : (put h k l w s).p i = j ↔ s.p i = j := 
      P2.trans ⟨fun e => e.resolve_right fun x => x.elim la' lb', Or.inl⟩
    have w3 : s.p k = l → (put h i j v s).g k = s.g k := fun e => by
      have a1 : k ≠ s.p i := fun x => hil ((e1.1 x).symm.trans e)
      have a2 : k ≠ s.p j := fun x => hjl ((e2.1 x).symm.trans e)
      simp [put, hik.symm, hjk.symm, a1, a2]
    have w4 : s.p i = j → (put h k l w s).g i = s.g i := fun e => by
      have a1 : i ≠ s.p k := fun x => hjk (e.symm.trans (sw _ _ x.symm))
      have a2 : i ≠ s.p l := fun x => hjl (e.symm.trans (sw _ _ x.symm))
      simp [put, hik, hil, a1, a2]
    unfold ch
    by_cases a : s.p i = j <;> by_cases b : s.p k = l
    · rw [if_pos a, if_pos (w1.2 b), if_pos b, if_pos (w2.2 a), w3 b, w4 a, mul_comm]
    · rw [if_pos a, if_neg (fun x => b (w1.1 x)), if_neg b, if_pos (w2.2 a), w4 a, mul_comm]
    · rw [if_neg a, if_pos (w1.2 b), if_pos b, if_neg (fun x => a (w2.1 x)), w3 b, mul_comm]
    · rw [if_neg a, if_neg (fun x => b (w1.1 x)), if_neg b, if_neg (fun x => a (w2.1 x))]

/-! ### Silence for all plans with decisions (abstract step copied from line S4, theorem `silent`) -/
section Silence
variable {M : Type*} [AddCommGroup M] [Module ℚ M] {X Y : Type*} {O U : Type*} [Fintype O]
/-- a plan with decisions: ask, then go on according to the record -/
inductive Plan (X O : Type*) | stop | ask (x : X) (k : O → Plan X O)
/-- weight operator of B's records `s` when only B acts -/
def alone (B : Y → U → Module.End ℚ M) : Plan Y U → List U → Module.End ℚ M
  | .stop, _ => 1
  | .ask _ _, [] => 1
  | .ask y k, u :: s => alone B (k u) s * B y u
/-- the same with A acting in between in any order (`true` = A's turn), summed over A's records -/
def mixed (A : X → O → Module.End ℚ M) (B : Y → U → Module.End ℚ M) :
    List Bool → Plan X O → Plan Y U → List U → Module.End ℚ M
  | [], _, q, s => alone B q s
  | true :: l, .stop, q, s => mixed A B l .stop q s
  | true :: l, .ask x k, q, s => ∑ r, mixed A B l (k r) q s * A x r
  | false :: l, p, .stop, s => mixed A B l p .stop s
  | false :: l, p, .ask _ _, [] => mixed A B l p .stop []
  | false :: l, p, .ask y k, u :: s => mixed A B l p (k u) s * B y u

lemma alone_comm {B : Y → U → Module.End ℚ M} {T : Module.End ℚ M} (h : ∀ y u, Commute T (B y u)) :
    ∀ q s, Commute T (alone B q s)
  | .stop, _ => Commute.one_right _
  | .ask _ _, [] => Commute.one_right _
  | .ask y k, u :: s => (alone_comm h (k u) s).mul_right (h y u)

/-- **Silence.** `tot` = total weight. If each act of A exchanges with each act of B and A's acts
lose no weight, B's records have the same chances whatever A does, in any order, with decisions. -/
theorem silent (tot : M →ₗ[ℚ] ℚ) (A : X → O → Module.End ℚ M) (B : Y → U → Module.End ℚ M)
    (hc : ∀ x r y u, Commute (A x r) (B y u)) (hA : ∀ x, tot ∘ₗ (∑ r, A x r) = tot) :
    ∀ l p q s, tot ∘ₗ mixed A B l p q s = tot ∘ₗ alone B q s := by
  intro l
  induction l with
  | nil => intro p q s; rfl
  | cons b l ih =>
    intro p q s
    cases b with
    | true =>
      cases p with
      | stop => simpa [mixed] using ih .stop q s
      | ask x k =>
        have e : ∀ r, tot ∘ₗ (mixed A B l (k r) q s * A x r) = (tot ∘ₗ A x r) ∘ₗ alone B q s := by
          intro r
          have := ih (k r) q s
          calc tot ∘ₗ (mixed A B l (k r) q s * A x r)
              = (tot ∘ₗ mixed A B l (k r) q s) ∘ₗ A x r := rfl
            _ = (tot ∘ₗ alone B q s) ∘ₗ A x r := by rw [this]
            _ = tot ∘ₗ (alone B q s * A x r) := rfl
            _ = tot ∘ₗ (A x r * alone B q s) := by rw [(alone_comm (hc x r) q s).eq]
            _ = _ := rfl
        have h := hA x
        ext v
        have h' := congrArg (fun f => f (alone B q s v)) h
        have e' : ∀ r, tot (mixed A B l (k r) q s (A x r v)) = tot (A x r (alone B q s v)) :=
          fun r => congrArg (fun f => f v) (e r)
        simp only [mixed, LinearMap.comp_apply, LinearMap.sum_apply, map_sum, Module.End.mul_apply]
        simp only [LinearMap.comp_apply, LinearMap.sum_apply, map_sum] at h'
        rw [Finset.sum_congr rfl fun r _ => e' r, h']
    | false =>
      cases q with
      | stop => simpa [mixed, alone] using ih p .stop s
      | ask y k =>
        cases s with
        | nil => simpa [mixed, alone] using ih p .stop []
        | cons u s =>
          have := ih p (k u) s
          show (tot ∘ₗ mixed A B l p (k u) s) ∘ₗ B y u = (tot ∘ₗ alone B (k u) s) ∘ₗ B y u
          rw [this]
end Silence

/-- contact as an operator on weighted lists of coarse states -/
noncomputable def op (i j : I) (hij : i ≠ j) (v : O) : Module.End ℚ ({s : St I G // Ok s} →₀ ℚ) :=
  Finsupp.linearCombination ℚ fun s => Finsupp.single ⟨put h i j v s.1, put_ok h hij v s.2⟩ (ch q c h i j v s.1)
noncomputable def tot : ({s : St I G // Ok s} →₀ ℚ) →ₗ[ℚ] ℚ := Finsupp.linearCombination ℚ fun _ => (1:ℚ)

/-- contacts inside a set of carriers -/
abbrev Inside (A : Set I) := {e : I × I // e.1 ≠ e.2 ∧ e.1 ∈ A ∧ e.2 ∈ A}

/-- **No message.** Any group `G`, any outcomes, any `q` with the three properties. `A`, `B`: sets of carriers without
a common member. Whatever contacts `A`'s side makes, by whatever plan, in whatever order `l` with `B`'s, the
chances of `B`'s notes `r` are those without any act of `A`; for every start list `x` of links. -/
theorem no_message (q1 : ∀ g, q g⁻¹ = q g) (q2 : ∀ a b, q (a * b) = q (b * a))
    (q3 : ∀ g, ∑ v, q ((h v)⁻¹ * g) = 1) (q4 : ∑ _v : O, c = 1) (A B : Set I) (hAB : Disjoint A B)
    (l : List Bool) (p : Plan (Inside A) O) (p' : Plan (Inside B) O) (r : List O) (x : {s : St I G // Ok s} →₀ ℚ) :
    tot (mixed (fun e v => op q c h e.1.1 e.1.2 e.2.1 v) (fun e v => op q c h e.1.1 e.1.2 e.2.1 v) l p p' r x) =
      tot (alone (fun e v => op q c h e.1.1 e.1.2 e.2.1 v) p' r x) := by
  have := silent (tot (I := I) (G := G)) (fun (e : Inside A) v => op q c h e.1.1 e.1.2 e.2.1 v)
    (fun (e : Inside B) v => op q c h e.1.1 e.1.2 e.2.1 v) ?_ ?_ l p p' r
  · exact congrArg (fun f => f x) this
  · rintro ⟨⟨i, j⟩, hij, hi, hj⟩ v ⟨⟨k, m⟩, hkm, hk, hm⟩ w
    have ne : ∀ a b, a ∈ A → b ∈ B → a ≠ b := fun a b ha hb e => Set.disjoint_left.1 hAB ha (e ▸ hb)
    refine Finsupp.lhom_ext fun s b => ?_
    have e1 := put_comm h hij hkm (ne _ _ hi hk) (ne _ _ hi hm) (ne _ _ hj hk) (ne _ _ hj hm) v w s.2
    have e2 := ch_comm q c h q1 q2 hij hkm (ne _ _ hi hk) (ne _ _ hi hm) (ne _ _ hj hk) (ne _ _ hj hm) v w s.2
    simp only [op, Module.End.mul_apply, Finsupp.linearCombination_single, Finsupp.smul_single, smul_eq_mul, e1]
    congr 1
    rw [mul_assoc, mul_assoc, e2]
  · rintro ⟨⟨i, j⟩, hij, hi, hj⟩
    refine Finsupp.lhom_ext fun s b => ?_
    simp only [op, tot, LinearMap.comp_apply, LinearMap.sum_apply, map_sum, Finsupp.linearCombination_single,
      Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [← Finset.mul_sum]
    have : ∑ v, ch q c h i j v s.1 = 1 := by
      unfold ch
      by_cases e : s.1.p i = j
      · simp only [e, if_true]; exact q3 _
      · simp only [e, if_false]; exact q4
    rw [this, mul_one]

/-! ### The world: relations = the twelve symmetries of a regular hexagon, four results -/
abbrev D6 := DihedralGroup 6
/-- a turn by 60 k degrees shown against itself: weight 4, x, 4-x, 0, 4-x, x (of 4); flips 0. `x = 3` is the quantum
number cos², `x = 4` a twin world. -/
def qx (x : ℕ) : D6 → ℚ
  | .r k => ([4, (x:ℚ), 4 - x, 0, 4 - x, x].getD k.val 0) / 4
  | .sr _ => 0
/-- the relation written by the result -/
def hv : Fin 4 → D6 := ![.r 1, .r 4, .sr 1, .sr 4]

theorem world_ok (x : Fin 5) : (∀ g, qx x g⁻¹ = qx x g) ∧ (∀ a b, qx x (a * b) = qx x (b * a)) ∧
    (∀ g, ∑ v, qx x ((hv v)⁻¹ * g) = 1) ∧ (∑ _v : Fin 4, (1/4 : ℚ) = 1) ∧ ∀ g, 0 ≤ qx x g := by
  revert x; decide +kernel

/-- 0, 2 lie with A, 1, 3 with B; 0 is linked with 1 by a turn of 60 degrees, 2 with 3 by none -/
def start : St (Fin 4) D6 := ⟨![1, 0, 3, 2], ![.r 1, .r 5, .r 0, .r 0]⟩
theorem start_ok : Ok start := by unfold Ok; decide +kernel
/-- setting = which of the own two carriers stands left -/
def L (a b : Fin 4) (X : Bool) : Fin 4 × Fin 4 := if X then (b, a) else (a, b)
def scA : Bool → Fin 4 → ℚ | false => ![1, -1, 1, 1] | true => ![-1, 1, 1, 1]
def scB : Fin 4 → ℚ := ![1, -1, 1, 1]
def corr (x : ℕ) (X Y : Bool) : ℚ := ∑ v, ∑ w, scA X v * scB w *
  (ch (qx x) (1/4) hv (L 0 2 X).1 (L 0 2 X).2 v start *
   ch (qx x) (1/4) hv (L 1 3 Y).1 (L 1 3 Y).2 w (put hv (L 0 2 X).1 (L 0 2 X).2 v start))
def S (x : ℕ) : ℚ := corr x false false + corr x false true + corr x true false - corr x true true
theorem S_quantum : S 3 = 9/4 := by decide +kernel
theorem S_twin : S 4 = 3 := by decide +kernel
theorem S_two : S 2 ≤ 2 := by decide +kernel

/-- **One known digit is a message.** B's two halves stand under links with relation 1. `pr d`: law of the digit that
decides B's contact, given all B's notes. If A does nothing, the result is the digit. If A has let hers meet,
each result `v` has chance `sum_u 1/4 * sum_d pr d * [table (relation) d = v]`. The first is `pr v`, the second is 1/4,
so B sees A's act exactly as far as `pr` is off the even law. -/
def tab (x : ℕ) (g : D6) (d : Fin 4) : Fin 4 :=   -- the results fill the four digit values in order
  if (d.val : ℚ) < 4 * qx x ((hv 0)⁻¹ * g) then 0
  else if (d.val : ℚ) < 4 * (qx x ((hv 0)⁻¹ * g) + qx x ((hv 1)⁻¹ * g)) then 1
  else if (d.val : ℚ) < 4 * (qx x ((hv 0)⁻¹ * g) + qx x ((hv 1)⁻¹ * g) + qx x ((hv 2)⁻¹ * g)) then 2 else 3
theorem tab_right (x : Fin 5) (g : D6) (v : Fin 4) :
    ((univ.filter fun d => tab x g d = v).card : ℚ) / 4 = qx x ((hv v)⁻¹ * g) := by
  revert x g v; decide +kernel
theorem acted_even (x : Fin 5) (d v : Fin 4) : (univ.filter fun u => tab x (hv u) d = v).card = 1 := by
  revert x d v; decide +kernel
theorem known_digit_signals (x : Fin 5) (pr : Fin 4 → ℚ) (hp : ∑ d, pr d = 1) (v : Fin 4) :
    ∑ u : Fin 4, (1/4) * ∑ d, (if tab x (hv u) d = v then pr d else 0) = 1/4 := by
  rw [← Finset.mul_sum, Finset.sum_comm]
  have : ∀ d, ∑ u : Fin 4, (if tab x (hv u) d = v then pr d else 0) = pr d := by
    intro d; rw [← Finset.sum_filter, Finset.sum_const, acted_even x d v, one_smul]
  simp [this, hp]

/-- the world is silent for all plans, whatever `x` -/
theorem world_silent {I : Type*} [DecidableEq I] (x : Fin 5) (A B : Set I) (hAB : Disjoint A B)
    (l : List Bool) (p : Plan (Inside A) (Fin 4)) (p' : Plan (Inside B) (Fin 4)) (r : List (Fin 4))
    (s : {s : St I D6 // Ok s} →₀ ℚ) :
    tot (mixed (fun e v => op (qx x) (1/4) hv e.1.1 e.1.2 e.2.1 v)
      (fun e v => op (qx x) (1/4) hv e.1.1 e.1.2 e.2.1 v) l p p' r s) =
      tot (alone (fun e v => op (qx x) (1/4) hv e.1.1 e.1.2 e.2.1 v) p' r s) :=
  no_message _ _ _ (world_ok x).1 (world_ok x).2.1 (world_ok x).2.2.1 (world_ok x).2.2.2.1 A B hAB l p p' r s
#print axioms no_message
#print axioms world_silent
#print axioms S_quantum
#print axioms S_twin
#print axioms known_digit_signals
end DA2L
