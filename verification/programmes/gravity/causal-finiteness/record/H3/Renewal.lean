/- Flow and stock.  What a boundary of finite capacity can renew, and what needs no renewal at all.  Needs Mathlib.
   C = contents of a region (finite, any size), I = symbols the boundary admits per tick, S = values of the records. -/
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic
namespace Renewal

def run {C I : Type*} (F : C → I → C) (c : C) (u : ℕ → I) : ℕ → C
  | 0 => c
  | n+1 => F (run F c u n) (u n)

theorem run_congr {C I : Type*} (F : C → I → C) (c : C) {u v : ℕ → I} (n : ℕ) (h : ∀ i < n, u i = v i) :
    run F c u n = run F c v n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [run]; rw [ih fun i hi => h i (by omega), h n (by omega)]

/-- SUPPLY. If every sequence of k fresh symbols occurs, then |S|^k ≤ |C| |I|^k. -/
theorem supply {C I S : Type*} [Fintype C] [Fintype I] [Fintype S] [Nonempty I] (F : C → I → C) (r : C → S) (k : ℕ)
    (h : ∀ s : Fin k → S, ∃ c u, ∀ i : Fin k, r (run F c u (i+1)) = s i) :
    Fintype.card S ^ k ≤ Fintype.card C * Fintype.card I ^ k := by
  classical
  let g : C × (Fin k → I) → (Fin k → S) := fun p i =>
    r (run F p.1 (fun j => if h : j < k then p.2 ⟨j, h⟩ else Classical.arbitrary I) (i+1))
  have sur : Function.Surjective g := by
    intro s
    obtain ⟨c, u, hu⟩ := h s
    refine ⟨(c, fun j => u j), funext fun i => ?_⟩
    rw [← hu i]
    exact congrArg r (run_congr F c _ fun j hj => by rw [dif_pos (by omega)])
  simpa using Fintype.card_le_of_surjective g sur

/-- FLOW LAW. No finite content, however large, replaces the boundary: fresh symbols for ever need |S| ≤ |I|. -/
theorem fresh_forever {C I S : Type*} [Fintype C] [Fintype I] [Fintype S] [Nonempty I] (F : C → I → C) (r : C → S)
    (h : ∀ k, ∀ s : Fin k → S, ∃ c u, ∀ i : Fin k, r (run F c u (i+1)) = s i) :
    Fintype.card S ≤ Fintype.card I := by
  by_contra hc
  push Not at hc
  have pos : 0 < Fintype.card I := Fintype.card_pos
  obtain ⟨a, ha⟩ : ∃ a, Fintype.card I = a + 1 := ⟨Fintype.card I - 1, by omega⟩
  have key := supply F r (Fintype.card C * (a+1)) (h _)
  rw [ha] at key hc
  have b1 : (a+1+1) ^ (Fintype.card C * (a+1)) ≤ Fintype.card S ^ (Fintype.card C * (a+1)) := Nat.pow_le_pow_left hc _
  have b2 : ∀ n x : ℕ, x^(n+1) + (n+1) * x^n ≤ (x+1)^(n+1) := by
    intro n x
    induction n with
    | zero => simp
    | succ n ih =>
      calc x^(n+1+1) + (n+1+1) * x^(n+1) ≤ (x^(n+1) + (n+1)*x^n) * (x+1) := by ring_nf; nlinarith [Nat.zero_le (x^n), Nat.zero_le (n*x^n)]
        _ ≤ (x+1)^(n+1) * (x+1) := Nat.mul_le_mul_right _ ih
        _ = _ := by ring
  rcases Nat.eq_zero_or_pos (Fintype.card C) with h0 | h0
  · rw [h0] at key; simp at key
  · obtain ⟨n, hn⟩ : ∃ n, Fintype.card C * (a+1) = n+1 := ⟨Fintype.card C * (a+1) - 1, by
      have : 0 < Fintype.card C * (a+1) := Nat.mul_pos h0 (Nat.succ_pos a)
      exact (Nat.sub_add_cancel this).symm⟩
    have b3 := b2 n (a+1)
    rw [← hn] at b3
    have b4 : Fintype.card C * (a+1) * (a+1)^n = Fintype.card C * (a+1)^(Fintype.card C * (a+1)) := by
      have : (a+1)^(Fintype.card C * (a+1)) = (a+1)^n * (a+1) := by rw [hn, pow_succ]
      rw [this]; ring
    rw [b4] at b3
    have := Nat.pow_pos (n := Fintype.card C * (a+1)) (show 0 < a+1 by omega)
    omega

/-- EXPORT. Reversible renewal: every pattern E of errors that is removed while the region stays among its |C| contents
    leaves through the boundary. -/
theorem export_bound {C E O : Type*} [Fintype C] [Nonempty C] [Fintype E] [Fintype O] (f : C × E → C × O)
    (inj : Function.Injective f) : Fintype.card E ≤ Fintype.card O := by
  have := Fintype.card_le_of_injective f inj
  rw [Fintype.card_prod, Fintype.card_prod] at this
  exact Nat.le_of_mul_le_mul_left this Fintype.card_pos

/-- "Renewable within T": from every content every record value can be set within T ticks. -/
def Renewable (I S : Type) (T : ℕ) : Prop :=
  ∃ (C : Type) (_ : Fintype C) (_ : Nonempty C) (F : C → I → C) (r : C → S), ∀ c s, ∃ u, r (run F c u T) = s

/-- STOCK LAW, exact: records renewable within T exist iff |S| ≤ |I|^T. -/
theorem renewable_iff (I S : Type) [Fintype I] [Fintype S] [Nonempty I] [Nonempty S] (T : ℕ) :
    Renewable I S T ↔ Fintype.card S ≤ Fintype.card I ^ T := by
  classical
  constructor
  · rintro ⟨C, _, ⟨c⟩, F, r, h⟩
    let g : (Fin T → I) → S := fun p => r (run F c (fun j => if h : j < T then p ⟨j, h⟩ else Classical.arbitrary I) T)
    have sur : Function.Surjective g := by
      intro s
      obtain ⟨u, hu⟩ := h c s
      refine ⟨fun j => u j, ?_⟩
      rw [← hu]
      exact congrArg r (run_congr F c T fun j hj => by rw [dif_pos hj])
    simpa using Fintype.card_le_of_surjective g sur
  · intro h
    obtain ⟨r, hr⟩ : ∃ r : (Fin T → I) → S, Function.Surjective r := by
      obtain ⟨e⟩ : Nonempty (S ↪ (Fin T → I)) := Function.Embedding.nonempty_of_card_le (by simpa using h)
      exact ⟨Function.invFun e, Function.invFun_surjective e.injective⟩
    -- delay line of T places
    let F : (Fin T → I) → I → (Fin T → I) := fun c i j => if h : j.1 + 1 < T then c ⟨j.1+1, h⟩ else i
    refine ⟨Fin T → I, inferInstance, inferInstance, F, r, fun c s => ?_⟩
    obtain ⟨v, hv⟩ := hr s
    refine ⟨fun j => if h : j < T then v ⟨j, h⟩ else Classical.arbitrary I, ?_⟩
    have key : ∀ n, ∀ _ : n ≤ T, ∀ j : Fin T, ∀ _ : T ≤ j.1 + n,
        run F c (fun j => if h : j < T then v ⟨j, h⟩ else Classical.arbitrary I) n j = v ⟨j.1 + n - T, by omega⟩ := by
      intro n
      induction n with
      | zero => intro _ j hj; omega
      | succ n ih =>
        intro hn j hj
        simp only [run, F]
        split
        · rw [ih (by omega) _ (show T ≤ j.1 + 1 + n by omega)]
          exact congrArg v (Fin.ext (show j.1 + 1 + n - T = j.1 + (n+1) - T by omega))
        · rw [dif_pos (by omega)]; exact congrArg v (Fin.ext (show n = j.1 + (n+1) - T by omega))
    rw [← hv]; congr 1; funext j
    rw [key T le_rfl j (by omega)]; exact congrArg v (Fin.ext (show j.1 + T - T = j.1 by omega))

/-- records: N cells with b values; boundary: A cells passing Q values each per tick -/
theorem records_iff (N b A Q T : ℕ) [NeZero b] [NeZero Q] :
    Renewable (Fin A → Fin Q) (Fin N → Fin b) T ↔ b ^ N ≤ Q ^ (A*T) := by
  have : Nonempty (Fin b) := ⟨⟨0, Nat.pos_of_ne_zero (NeZero.ne b)⟩⟩
  have : Nonempty (Fin Q) := ⟨⟨0, Nat.pos_of_ne_zero (NeZero.ne Q)⟩⟩
  rw [renewable_iff]; simp [pow_mul]

/-- same alphabet: the largest renewable stock is area × renewal time -/
theorem stock (N A Q T : ℕ) (hQ : 2 ≤ Q) [NeZero Q] :
    Renewable (Fin A → Fin Q) (Fin N → Fin Q) T ↔ N ≤ A * T := by
  rw [records_iff]; exact Nat.pow_le_pow_iff_right (by omega)

/-- UNIVERSALITY. Two observers with renewal times T and T' behind the same boundary have the same stock per area
    iff T = T'. -/
theorem universal_iff (A Q T T' : ℕ) (hQ : 2 ≤ Q) (hA : 1 ≤ A) [NeZero Q] :
    (∀ N, Renewable (Fin A → Fin Q) (Fin N → Fin Q) T ↔ Renewable (Fin A → Fin Q) (Fin N → Fin Q) T') ↔ T = T' := by
  constructor
  · intro h
    simp only [stock _ _ _ _ hQ] at h
    have a := (h (A*T)).1 le_rfl; have b := (h (A*T')).2 le_rfl
    exact le_antisymm (Nat.le_of_mul_le_mul_left a hA) (Nat.le_of_mul_le_mul_left b hA)
  · rintro rfl _; rfl

/-! Records that need no renewal: the rounded rule on Z^3 -/
abbrev Site := ℤ × ℤ × ℤ
def R (m : ℤ) : ℤ := (m + 1) / 3
def nn (x : Site → ℤ) : Site → ℤ := fun (a, b, c) =>
  x (a+1, b, c) + x (a-1, b, c) + x (a, b+1, c) + x (a, b-1, c) + x (a, b, c+1) + x (a, b, c-1)
/-- raw values, both slices -/
def step (q : ℤ) (s : (Site → ℤ) × (Site → ℤ)) : (Site → ℤ) × (Site → ℤ) :=
  (s.2, fun p => (R (nn s.2 p) - s.1 p) % q)
/-- cells of a store: density 1/7, every cell has at most one of them as a neighbour -/
def Mark (p : Site) : Prop := (p.1 + 2 * p.2.1 + 3 * p.2.2) % 7 = 0
def Store (a : Site → ℤ) : Prop := ∀ p, (Mark p → -1 ≤ a p ∧ a p ≤ 1) ∧ (¬ Mark p → a p = 0)

theorem store_quiet {a : Site → ℤ} (h : Store a) (p : Site) : -1 ≤ nn a p ∧ nn a p ≤ 1 := by
  obtain ⟨x, y, z⟩ := p
  have h1 := h (x+1, y, z); have h2 := h (x-1, y, z); have h3 := h (x, y+1, z)
  have h4 := h (x, y-1, z); have h5 := h (x, y, z+1); have h6 := h (x, y, z-1)
  simp only [Mark] at h1 h2 h3 h4 h5 h6
  simp only [nn]
  generalize a (x+1, y, z) = a1 at *; generalize a (x-1, y, z) = a2 at *; generalize a (x, y+1, z) = a3 at *
  generalize a (x, y-1, z) = a4 at *; generalize a (x, y, z+1) = a5 at *; generalize a (x, y, z-1) = a6 at *
  have key : ∀ (m k b : ℤ), ((k % 7 = 0 → -1 ≤ b ∧ b ≤ 1) ∧ (¬ k % 7 = 0 → b = 0)) → (k % 7 = 0 ∧ -1 ≤ b ∧ b ≤ 1) ∨ (k % 7 ≠ 0 ∧ b = 0) := by
    intro m k b h; by_cases hk : k % 7 = 0
    · exact .inl ⟨hk, h.1 hk⟩
    · exact .inr ⟨hk, h.2 hk⟩
  rcases key 0 _ _ h1 with ⟨g1, k1⟩ | ⟨g1, k1⟩ <;> rcases key 0 _ _ h2 with ⟨g2, k2⟩ | ⟨g2, k2⟩ <;>
  rcases key 0 _ _ h3 with ⟨g3, k3⟩ | ⟨g3, k3⟩ <;> rcases key 0 _ _ h4 with ⟨g4, k4⟩ | ⟨g4, k4⟩ <;>
  rcases key 0 _ _ h5 with ⟨g5, k5⟩ | ⟨g5, k5⟩ <;> rcases key 0 _ _ h6 with ⟨g6, k6⟩ | ⟨g6, k6⟩ <;> omega

theorem quiet_step {q v : ℤ} (hv : 1 ≤ v) (hq : v + 2 ≤ q) {a b : Site → ℤ} (ha : Store a) (hb : Store b) :
    step q (fun p => v + a p, fun p => v + b p) = (fun p => v + b p, fun p => v + -a p) := by
  refine Prod.ext rfl (funext fun p => ?_)
  have h := store_quiet hb p
  have e : nn (fun p => v + b p) p = 6*v + nn b p := by obtain ⟨x, y, z⟩ := p; simp only [nn]; ring
  have r : R (6*v + nn b p) = 2*v := by simp only [R]; omega
  have hp : -1 ≤ a p ∧ a p ≤ 1 := by
    by_cases m : Mark p
    · exact (ha p).1 m
    · rw [(ha p).2 m]; omega
  show (R (nn (fun p => v + b p) p) - (v + a p)) % q = v + -a p
  rw [e, r, show 2*v - (v + a p) = v + -a p by ring]
  exact Int.emod_eq_of_lt (by omega) (by omega)

theorem store_neg {a : Site → ℤ} (h : Store a) : Store fun p => -a p := fun p =>
  ⟨fun m => by have := (h p).1 m; show -1 ≤ -a p ∧ -a p ≤ 1; omega, fun m => by have := (h p).2 m; show -a p = 0; omega⟩

/-- STOCK WITHOUT FLOW. Any values -1,0,1 on both slices of the store cells come back every 4 ticks, for ever,
    whatever they are, with no exchange with anything: q ≥ 3, all of Z^3. -/
theorem store_for_ever {q v : ℤ} (hv : 1 ≤ v) (hq : v + 2 ≤ q) {a b : Site → ℤ} (ha : Store a) (hb : Store b) (n : ℕ) :
    (step q)^[4*n] (fun p => v + a p, fun p => v + b p) = (fun p => v + a p, fun p => v + b p) := by
  have four : (step q)^[4] (fun p => v + a p, fun p => v + b p) = (fun p => v + a p, fun p => v + b p) := by
    simp only [Function.iterate_succ, Function.iterate_zero, Function.comp, id]
    rw [quiet_step hv hq ha hb, quiet_step hv hq hb (store_neg ha), quiet_step hv hq (store_neg ha) (store_neg hb),
      quiet_step hv hq (store_neg hb) (store_neg (store_neg ha))]
    simp
  rw [Function.iterate_mul]
  exact Function.iterate_fixed four n

#print axioms supply
#print axioms fresh_forever
#print axioms export_bound
#print axioms renewable_iff
#print axioms records_iff
#print axioms stock
#print axioms universal_iff
#print axioms store_for_ever
end Renewal
