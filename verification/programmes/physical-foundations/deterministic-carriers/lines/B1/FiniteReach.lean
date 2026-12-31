import Mathlib
/-!
Four laboratories A, D, B, C under one local law. B and C are outside each other's reach when both
ask early. If nothing A or D does can be seen by the others together (up to η), a certain sum of
averages, each involving only A, D, B or only A, D, C, is at most 7 + 16 η.
An explicit four-qubit state gives more than 7.43.
-/
namespace FiniteReach
open Finset

/-! ## 1. Reach of a law with bounded neighbourhoods -/
section Cone
variable {V Q : Type*}
/-- cells that can influence the cells of `R` within `k` ticks -/
def reach (N : V → Set V) (R : Set V) : ℕ → Set V
  | 0 => R
  | k+1 => {u | ∃ v ∈ reach N R k, u ∈ N v}
/-- the next value of a cell depends only on the cells of its neighbourhood -/
def IsLocal (N : V → Set V) (F : (V → Q) → V → Q) : Prop :=
  ∀ v s s', (∀ u ∈ N v, s u = s' u) → F s v = F s' v
/-- A run with free choices. `W t v = some q`: at tick `t` a laboratory writes `q` into cell `v`.
Everywhere else the law `F` acts. -/
def run (F : (V → Q) → V → Q) (W : ℕ → V → Option Q) (s : V → Q) : ℕ → V → Q
  | 0 => fun v => (W 0 v).getD (s v)
  | t+1 => fun v => (W (t+1) v).getD (F (run F W s t) v)
/-- A record in the cells `R` at tick `k` does not notice choices written outside its past cone. -/
theorem cone {N : V → Set V} {F : (V → Q) → V → Q} (h : IsLocal N F) (R : Set V) (k : ℕ)
    (W W' : ℕ → V → Option Q) (s : V → Q)
    (hW : ∀ t ≤ k, ∀ v ∈ reach N R (k - t), W t v = W' t v) :
    ∀ v ∈ R, run F W s k v = run F W' s k v := by
  have main : ∀ t ≤ k, ∀ v ∈ reach N R (k - t), run F W s t v = run F W' s t v := by
    intro t
    induction t with
    | zero => intro ht v hv; simp only [run]; rw [hW 0 ht v hv]
    | succ t ih =>
      intro ht v hv
      simp only [run]
      rw [hW (t+1) ht v hv, h v _ _ (fun u hu => ih (by omega) u ?_)]
      have : k - t = (k - (t+1)) + 1 := by omega
      rw [this]; exact ⟨v, hv, hu⟩
  intro v hv
  exact main k le_rfl v (by simpa [reach] using hv)
end Cone

/-! ## 2. The bound for answers with restricted dependence -/
abbrev sg (b : Bool) : ℝ := if b then 1 else -1

variable {Λ : Type*} [Fintype Λ]
/-- average over the start -/
def av (p : Λ → ℝ) (f : Λ → ℝ) : ℝ := ∑ l, p l * f l

/-- The sum. `TB x w y f` is the average of `f(a,d,b)` when A, D, B ask x, w, y;
`TC x w z f` is the average of `f(a,d,c)`. (`false` is question 0, `true` is question 1.) -/
def Sval (TB TC : Bool → Bool → Bool → (Bool → Bool → Bool → ℝ) → ℝ) : ℝ :=
    TB true false false (fun a d b => (1 + sg d) * sg a * sg b)
  + TB true false true (fun a d b => (1 + sg d) * sg a * sg b)
  + TC true false false (fun a d c => 2 * (1 + sg d) * sg a * sg c)
  + TB false true false (fun a d b => (1 + sg a) * sg d * sg b)
  - TB false true true (fun a d b => (1 + sg a) * sg d * sg b)
  + TC false true true (fun a d c => 2 * (1 + sg a) * sg d * sg c)
  + TB false false false (fun a d b => -3 * sg a - 3 * sg d + sg a * sg d - sg b + sg a * sg d * sg b)
  + TB false false true (fun a d b => sg d * sg b - sg a * sg b)

/-- Chance tables that differ by at most η: every event-like quantity in [0,1] differs by at most η. -/
def Near (p : Λ → ℝ) (η : ℝ) (u v : Λ → Bool × Bool × Bool) : Prop :=
  ∀ f : Bool × Bool × Bool → ℝ, (∀ t, 0 ≤ f t ∧ f t ≤ 1) →
    |av p (fun l => f (u l)) - av p (fun l => f (v l))| ≤ η

theorem near4 {p : Λ → ℝ} {η : ℝ} {u v} (h : Near p η u v) (f : Bool × Bool × Bool → ℝ)
    (hf : ∀ t, 0 ≤ f t ∧ f t ≤ 4) :
    av p (fun l => f (u l)) ≤ av p (fun l => f (v l)) + 4 * η := by
  have := h (fun t => f t / 4) (fun t => ⟨by have := (hf t).1; positivity, by have := (hf t).2; linarith⟩)
  have e : ∀ w : Λ → Bool × Bool × Bool, av p (fun l => f (w l) / 4) = av p (fun l => f (w l)) / 4 := by
    intro w; unfold av; rw [Finset.sum_div]; exact Finset.sum_congr rfl (fun _ _ => by ring)
  rw [e, e] at this
  have := (abs_le.mp this).2
  linarith

/-- **Bound.** Answers of A and D depend on x, w; those of B on x, w, y; those of C on x, w, z. -/
theorem bound (p : Λ → ℝ) (hp : ∀ l, 0 ≤ p l) (h1 : ∑ l, p l = 1) (η : ℝ)
    (a d : Bool → Bool → Λ → Bool) (b c : Bool → Bool → Bool → Λ → Bool)
    (silA : ∀ y z, Near p η (fun l => (d true false l, b true false y l, c true false z l))
                            (fun l => (d false false l, b false false y l, c false false z l)))
    (silD : ∀ y z, Near p η (fun l => (a false true l, b false true y l, c false true z l))
                            (fun l => (a false false l, b false false y l, c false false z l))) :
    Sval (fun x w y f => av p (fun l => f (a x w l) (d x w l) (b x w y l)))
         (fun x w z f => av p (fun l => f (a x w l) (d x w l) (c x w z l))) ≤ 7 + 16 * η := by
  have mono : ∀ f g : Λ → ℝ, (∀ l, f l ≤ g l) → av p f ≤ av p g := fun f g h =>
    Finset.sum_le_sum (fun l _ => mul_le_mul_of_nonneg_left (h l) (hp l))
  have add : ∀ f g : Λ → ℝ, av p (fun l => f l + g l) = av p f + av p g := by
    intro f g; simp [av, mul_add, Finset.sum_add_distrib]
  have sub : ∀ f g : Λ → ℝ, av p (fun l => f l - g l) = av p f - av p g := by
    intro f g; simp [av, mul_sub, Finset.sum_sub_distrib]
  let G : Bool → Bool × Bool × Bool → ℝ := fun s t => (1 + sg t.1) * (1 + sg s * sg t.2.1 * sg t.2.2)
  have hG : ∀ s t, 0 ≤ G s t ∧ G s t ≤ 4 := by
    rintro s ⟨t1, t2, t3⟩; cases s <;> cases t1 <;> cases t2 <;> cases t3 <;> norm_num [G, sg]
  have a1 := near4 (silA false false) (G true) (hG true)
  have a2 := near4 (silA true false) (G true) (hG true)
  have d1 := near4 (silD false true) (G true) (hG true)
  have d2 := near4 (silD true true) (G false) (hG false)
  -- run with x = 1, w = 0
  have r10 := mono (fun l => (1 + sg (d true false l)) * sg (a true false l) * sg (b true false false l)
      + (1 + sg (d true false l)) * sg (a true false l) * sg (b true false true l)
      + 2 * (1 + sg (d true false l)) * sg (a true false l) * sg (c true false false l))
    (fun l => G true (d true false l, b true false false l, c true false false l)
      + G true (d true false l, b true false true l, c true false false l)) (by
      intro l; cases a true false l <;> cases d true false l <;> cases b true false false l <;>
        cases b true false true l <;> cases c true false false l <;> norm_num [G, sg])
  have r01 := mono (fun l => (1 + sg (a false true l)) * sg (d false true l) * sg (b false true false l)
      - (1 + sg (a false true l)) * sg (d false true l) * sg (b false true true l)
      + 2 * (1 + sg (a false true l)) * sg (d false true l) * sg (c false true true l))
    (fun l => G true (a false true l, b false true false l, c false true true l)
      + G false (a false true l, b false true true l, c false true true l)) (by
      intro l; cases a false true l <;> cases d false true l <;> cases b false true false l <;>
        cases b false true true l <;> cases c false true true l <;> norm_num [G, sg])
  -- the common run x = 0, w = 0: here the limit of Bell's experiment for B and C enters
  have r00 := mono (fun l => G true (d false false l, b false false false l, c false false false l)
      + G true (d false false l, b false false true l, c false false false l)
      + (G true (a false false l, b false false false l, c false false true l)
      + G false (a false false l, b false false true l, c false false true l))
      + ((-3 * sg (a false false l) - 3 * sg (d false false l) + sg (a false false l) * sg (d false false l)
          - sg (b false false false l) + sg (a false false l) * sg (d false false l) * sg (b false false false l))
        + (sg (d false false l) * sg (b false false true l) - sg (a false false l) * sg (b false false true l))))
    (fun _ => 7) (by
      intro l; cases a false false l <;> cases d false false l <;> cases b false false false l <;>
        cases b false false true l <;> cases c false false false l <;> cases c false false true l <;>
        norm_num [G, sg])
  have c7 : av p (fun _ => (7:ℝ)) = 7 := by simp [av, ← Finset.sum_mul, h1]
  simp only [add, sub, c7] at r10 r01 r00
  simp only [Sval, add, sub]
  linarith

/-! ## 3. An explicit quantum table with a larger value -/
section Quantum
/-- state on qubits A, D, B, C (`false` = 0), not normalised: squared length 245 -/
def psi (R : Type*) [Ring R] : Bool → Bool → Bool → Bool → R
  | false, false, false, false => 6 | false, false, true, true => 7
  | false, true, false, true => 4 | false, true, true, false => 8
  | true, false, false, false => 6 | true, false, false, true => 2
  | true, false, true, false => -2 | true, false, true, true => -6
  | _, _, _, _ => 0
def one2 (R : Type*) [Ring R] (i j : Bool) : R := if i = j then 1 else 0
/-- question 0 is Z, question 1 is X -/
def zx (R : Type*) [Ring R] : Bool → Bool → Bool → R
  | false, i, j => if i = j then (if i then -1 else 1) else 0
  | true, i, j => if i = j then 0 else 1
def sr (R : Type*) [Ring R] (o : Bool) : R := if o then 1 else -1
/-- twice the projector for A, D, C -/
def pr (R : Type*) [Ring R] (x o i j : Bool) : R := one2 R i j + sr R o * zx R x i j
/-- four times the projector for B: (Z + X)/√2 for question 0, (Z - X)/√2 for question 1; `s` is √2 -/
def pB (R : Type*) [Ring R] (s : R) (y o i j : Bool) : R :=
  2 * one2 R i j + sr R o * s * (zx R false i j + (if y then -1 else 1) * zx R true i j)
/-- 3920 times the chance of a, d, b -/
def numB (R : Type*) [Ring R] (s : R) (x w y a d b : Bool) : R :=
  ∑ i, ∑ i', pr R x a i i' * ∑ j, ∑ j', pr R w d j j' * ∑ k, ∑ k', pB R s y b k k' *
    ∑ l, psi R i j k l * psi R i' j' k' l
/-- 1960 times the chance of a, d, c -/
def numC (R : Type*) [Ring R] (x w z a d c : Bool) : R :=
  ∑ i, ∑ i', pr R x a i i' * ∑ j, ∑ j', pr R w d j j' * ∑ l, ∑ l', pr R z c l l' *
    ∑ k, psi R i j k l * psi R i' j' k l'
theorem norm_psi : ∑ i, ∑ j, ∑ k, ∑ l, psi ℤ i j k l ^ 2 = 245 := by decide
/-- the halves of `pr` are symmetric projectors that add up to the identity -/
theorem pr_projector (x o i j : Bool) : (∑ k, pr ℝ x o i k / 2 * (pr ℝ x o k j / 2) = pr ℝ x o i j / 2) ∧
    pr ℝ x o i j = pr ℝ x o j i ∧ pr ℝ x true i j / 2 + pr ℝ x false i j / 2 = one2 ℝ i j := by
  cases x <;> cases o <;> cases i <;> cases j <;> norm_num [pr, one2, zx, sr]
theorem pB_projector (y o i j : Bool) :
    (∑ k, pB ℝ (√2) y o i k / 4 * (pB ℝ (√2) y o k j / 4) = pB ℝ (√2) y o i j / 4) ∧
    pB ℝ (√2) y o i j = pB ℝ (√2) y o j i ∧
    pB ℝ (√2) y true i j / 4 + pB ℝ (√2) y false i j / 4 = one2 ℝ i j := by
  have h : (√2:ℝ) * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  refine ⟨?_, ?_, ?_⟩ <;> cases y <;> cases o <;> cases i <;> cases j <;>
    simp [pB, one2, zx, sr] <;> first | (ring_nf; done) | nlinarith [h]
/-- quantum averages -/
noncomputable def qB (x w y : Bool) (f : Bool → Bool → Bool → ℝ) : ℝ :=
  ∑ a, ∑ d, ∑ b, numB ℝ (√2) x w y a d b / 3920 * f a d b
noncomputable def qC (x w z : Bool) (f : Bool → Bool → Bool → ℝ) : ℝ :=
  ∑ a, ∑ d, ∑ c, numC ℝ x w z a d c / 1960 * f a d c

/-- the same sum, multiplied by 3920, over any ring that contains a root `s` of 2 -/
def bigS (R : Type*) [Ring R] (s : R) : R :=
  ∑ a, ∑ d, ∑ b,
    (numB R s true false false a d b * ((1 + sr R d) * sr R a * sr R b)
    + numB R s true false true a d b * ((1 + sr R d) * sr R a * sr R b)
    + 2 * numC R true false false a d b * (2 * (1 + sr R d) * sr R a * sr R b)
    + numB R s false true false a d b * ((1 + sr R a) * sr R d * sr R b)
    - numB R s false true true a d b * ((1 + sr R a) * sr R d * sr R b)
    + 2 * numC R false true true a d b * (2 * (1 + sr R a) * sr R d * sr R b)
    + numB R s false false false a d b *
        (-3 * sr R a - 3 * sr R d + sr R a * sr R d - sr R b + sr R a * sr R d * sr R b)
    + numB R s false false true a d b * (sr R d * sr R b - sr R a * sr R b))
theorem bigS_exact : bigS (ℤ√2) ⟨0, 1⟩ = ⟨10864, 12928⟩ := by decide +kernel
noncomputable def toR : ℤ√2 →+* ℝ :=
  Zsqrtd.lift ⟨√2, by rw [Real.mul_self_sqrt (by norm_num)]; norm_num⟩
theorem toR_root : toR ⟨0, 1⟩ = √2 := by simp [toR, Zsqrtd.lift]
theorem toR_bigS : toR (bigS (ℤ√2) ⟨0, 1⟩) = bigS ℝ (√2) := by
  have h1 : ∀ i j, toR (one2 _ i j) = one2 ℝ i j := by intro i j; cases i <;> cases j <;> simp [one2]
  have h2 : ∀ x i j, toR (zx _ x i j) = zx ℝ x i j := by
    intro x i j; cases x <;> cases i <;> cases j <;> simp [zx]
  have h3 : ∀ o, toR (sr _ o) = sr ℝ o := by intro o; cases o <;> simp [sr]
  have h4 : ∀ i j k l, toR (psi _ i j k l) = psi ℝ i j k l := by
    intro i j k l; cases i <;> cases j <;> cases k <;> cases l <;> simp [psi] <;> exact map_ofNat toR _
  have h5 : ∀ y : Bool, toR (if y then -1 else 1) = if y then -1 else 1 := by intro y; cases y <;> simp
  have h6 : ∀ x o i j, toR (pr _ x o i j) = pr ℝ x o i j := by intros; simp [pr, h1, h2, h3]
  have h7 : ∀ y o i j, toR (pB _ ⟨0,1⟩ y o i j) = pB ℝ (√2) y o i j := by
    intros; simp only [pB, map_add, map_mul, map_ofNat, h1, h2, h3, h5, toR_root]
  have h8 : ∀ x w y a d b, toR (numB _ ⟨0,1⟩ x w y a d b) = numB ℝ (√2) x w y a d b := by
    intros; simp only [numB, map_sum, map_mul, h4, h6, h7]
  have h9 : ∀ x w y a d b, toR (numC _ x w y a d b) = numC ℝ x w y a d b := by
    intros; simp only [numC, map_sum, map_mul, h4, h6]
  simp only [bigS, map_sum, map_add, map_sub, map_mul, map_neg, map_one, map_ofNat, h3, h8, h9]
/-- **The quantum value** of the sum for this state and these questions -/
theorem quantum_value : Sval qB qC = (10864 + 12928 * √2) / 3920 := by
  have e : bigS ℝ (√2) = 10864 + 12928 * √2 := by
    rw [← toR_bigS, bigS_exact]; simp [toR, Zsqrtd.lift]
  have k : Sval qB qC = bigS ℝ (√2) / 3920 := by
    simp only [Sval, qB, qC, bigS, Fintype.sum_bool, sr, sg]
    norm_num
    ring
  rw [k, e]
theorem quantum_large : 7 + 16 * (1/40 : ℝ) < Sval qB qC := by
  rw [quantum_value]
  have : (1.414:ℝ) < √2 := by rw [Real.lt_sqrt] <;> norm_num
  linarith
end Quantum

/-! ## 4. A cellular law -/
section Law
variable {V Q : Type*} (N : V → Set V) (F : (V → Q) → V → Q)
/-- A laboratory owns a set `E` of events (tick, cell); there it writes its choice, never elsewhere. -/
structure Lab (V Q I : Type*) where
  E : Set (ℕ × V)
  pat : I → ℕ → V → Q
variable {IB IC : Type*} (A D : Lab V Q Bool) (B : Lab V Q IB) (C : Lab V Q IC)
open Classical in
/-- all writes of one run -/
noncomputable def writes (x w : Bool) (β : IB) (γ : IC) (t : ℕ) (v : V) : Option Q :=
  if (t, v) ∈ A.E then some (A.pat x t v) else if (t, v) ∈ D.E then some (D.pat w t v)
  else if (t, v) ∈ B.E then some (B.pat β t v) else if (t, v) ∈ C.E then some (C.pat γ t v) else none
/-- a yes/no record that reads only the cells of `O` -/
def ReadsOnly (O : Set V) (r : (V → Q) → Bool) : Prop := ∀ s s', (∀ v ∈ O, s v = s' v) → r s = r s'
/-- the record made in the cells `O` at tick `k` lies outside the influence of the events `E` -/
def Outside (O : Set V) (k : ℕ) (E : Set (ℕ × V)) : Prop :=
  ∀ t ≤ k, ∀ v ∈ reach N O (k - t), (t, v) ∉ E

variable {N F} in
theorem blind_C (hF : IsLocal N F) {O : Set V} {r : (V → Q) → Bool} (hr : ReadsOnly O r) {k : ℕ}
    (hC : Outside N O k C.E) (x w : Bool) (β : IB) (γ γ' : IC) (s : V → Q) :
    r (run F (writes A D B C x w β γ) s k) = r (run F (writes A D B C x w β γ') s k) :=
  hr _ _ (cone hF O k _ _ s (fun t ht v hv => by simp [writes, hC t ht v hv]))
variable {N F} in
theorem blind_B (hF : IsLocal N F) {O : Set V} {r : (V → Q) → Bool} (hr : ReadsOnly O r) {k : ℕ}
    (hB : Outside N O k B.E) (x w : Bool) (β β' : IB) (γ : IC) (s : V → Q) :
    r (run F (writes A D B C x w β γ) s k) = r (run F (writes A D B C x w β' γ) s k) :=
  hr _ _ (cone hF O k _ _ s (fun t ht v hv => by simp [writes, hB t ht v hv]))

/-- **A law of finite reach that shows the quantum table must signal.**
`eB y`, `eC z`: "ask y (z) early". `lB`, `lC`: any other instruction, for instance "ask late".
Suppose A, D, B see the quantum table when C waits, and A, D, C see it when B waits.
Then in the runs where both ask early, A's or D's question is visible to the other three labs
together with an advantage above 1/40. Nothing is assumed about the table when both ask early. -/
theorem must_signal (hF : IsLocal N F) (s0 : Λ → V → Q)
    (p : Λ → ℝ) (hp : ∀ l, 0 ≤ p l) (h1 : ∑ l, p l = 1)
    (OA OD OB OC : Set V) (kA kD kB kC : ℕ) (rA rD rB rC : (V → Q) → Bool)
    (hrA : ReadsOnly OA rA) (hrD : ReadsOnly OD rD) (hrB : ReadsOnly OB rB) (hrC : ReadsOnly OC rC)
    (hAB : Outside N OA kA B.E) (hAC : Outside N OA kA C.E)
    (hDB : Outside N OD kD B.E) (hDC : Outside N OD kD C.E)
    (hBC : Outside N OB kB C.E) (hCB : Outside N OC kC B.E)
    (eB : Bool → IB) (eC : Bool → IC) (lB : IB) (lC : IC) (η : ℝ) :
    let a := fun x w β γ l => rA (run F (writes A D B C x w β γ) (s0 l) kA)
    let d := fun x w β γ l => rD (run F (writes A D B C x w β γ) (s0 l) kD)
    let b := fun x w β γ l => rB (run F (writes A D B C x w β γ) (s0 l) kB)
    let c := fun x w β γ l => rC (run F (writes A D B C x w β γ) (s0 l) kC)
    (∀ x w y f, av p (fun l => f (a x w (eB y) lC l) (d x w (eB y) lC l) (b x w (eB y) lC l)) = qB x w y f) →
    (∀ x w z f, av p (fun l => f (a x w lB (eC z) l) (d x w lB (eC z) l) (c x w lB (eC z) l)) = qC x w z f) →
    (∀ y z, Near p η
      (fun l => (d true false (eB y) (eC z) l, b true false (eB y) (eC z) l, c true false (eB y) (eC z) l))
      (fun l => (d false false (eB y) (eC z) l, b false false (eB y) (eC z) l, c false false (eB y) (eC z) l))) →
    (∀ y z, Near p η
      (fun l => (a false true (eB y) (eC z) l, b false true (eB y) (eC z) l, c false true (eB y) (eC z) l))
      (fun l => (a false false (eB y) (eC z) l, b false false (eB y) (eC z) l, c false false (eB y) (eC z) l))) →
    1/40 < η := by
  intro a d b c hqB hqC hsA hsD
  have ea : ∀ x w β γ l, a x w β γ l = a x w lB lC l := fun x w β γ l =>
    (blind_C A D B C hF hrA hAC x w β γ lC _).trans (blind_B A D B C hF hrA hAB x w β lB lC _)
  have ed : ∀ x w β γ l, d x w β γ l = d x w lB lC l := fun x w β γ l =>
    (blind_C A D B C hF hrD hDC x w β γ lC _).trans (blind_B A D B C hF hrD hDB x w β lB lC _)
  have eb : ∀ x w β γ l, b x w β γ l = b x w β lC l := fun x w β γ l =>
    blind_C A D B C hF hrB hBC x w β γ lC _
  have ec : ∀ x w β γ l, c x w β γ l = c x w lB γ l := fun x w β γ l =>
    blind_B A D B C hF hrC hCB x w β lB γ _
  simp only [ea, ed, eb _ _ _ (eC _), ec _ _ (eB _) _] at hqB hqC hsA hsD
  have key := bound p hp h1 η (fun x w l => a x w lB lC l) (fun x w l => d x w lB lC l)
    (fun x w y l => b x w (eB y) lC l) (fun x w z l => c x w lB (eC z) l) hsA hsD
  simp only [hqB, hqC] at key
  have := quantum_large
  linarith
end Law
end FiniteReach
#print axioms FiniteReach.bound
#print axioms FiniteReach.quantum_value
#print axioms FiniteReach.must_signal
