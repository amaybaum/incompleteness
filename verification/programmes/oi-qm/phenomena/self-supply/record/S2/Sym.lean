import Mathlib
/-! S2. ALL relabellings of single cell values that commute with the rounded rule (they may differ from cell to cell and tick to tick), every q ≥ 2.
    Integers 0..q-1.  R s = (s+1)/3 (integer division).  Local law:  new = (R(sum of six) - old) mod q. -/
namespace Sym
def R (s : ℤ) : ℤ := (s+1)/3

/-- three consecutive sums decide a shift: if R(u+d) ≡ R(u) mod q for u, u+1, u+2 and |d| ≤ 2(q-1), then d = 0 -/
theorem no_shift (q d u : ℤ) (hq : 2 ≤ q) (h1 : -(2*(q-1)) ≤ d) (h2 : d ≤ 2*(q-1))
    (a : q ∣ R (u+d) - R u) (b : q ∣ R (u+1+d) - R (u+1)) (c : q ∣ R (u+2+d) - R (u+2)) : d = 0 := by
  have key : ∀ v, q ∣ R (v+d) - R v → R (v+d) = R v := by
    intro v h
    have : R (v+d) - R v = 0 := by
      apply Int.eq_zero_of_abs_lt_dvd h
      unfold R; rw [abs_lt]; constructor <;> omega
    omega
  have a := key _ a; have b := key _ b; have c := key _ c
  unfold R at a b c; omega

/-- The relabelled law: slots are renamed by maps `a i` (six neighbours), the output depends on the old inputs only through their sum. -/
def Good (q : ℤ) (a : Fin 6 → ℤ → ℤ) (F : ℤ → ℤ) : Prop :=
  ∀ n : Fin 6 → ℤ, (∀ i, 0 ≤ n i ∧ n i < q) → q ∣ R (∑ i, a i (n i)) - F (∑ i, n i)

/-- `a` is a permutation of 0..q-1 -/
def Perm (q : ℤ) (a : ℤ → ℤ) : Prop :=
  (∀ n, 0 ≤ n → n < q → 0 ≤ a n ∧ a n < q) ∧ ∀ m, 0 ≤ m → m < q → ∃ n, 0 ≤ n ∧ n < q ∧ a n = m

/-- raising neighbour i by one and lowering neighbour j by one: the two increments agree. Two further neighbours k, l supply three consecutive sums. -/
theorem slopes {q : ℤ} (hq : 2 ≤ q) {a : Fin 6 → ℤ → ℤ} {F : ℤ → ℤ} (g : Good q a F) (pm : ∀ i, Perm q (a i))
    (n m : ℤ) (hn : 0 ≤ n) (hn' : n+1 < q) (hm : 0 ≤ m) (hm' : m+1 < q) :
    a 0 (n+1) - a 0 n = a 1 (m+1) - a 1 m := by
  obtain ⟨z2, _, _, e2⟩ := (pm 2).2 0 (by omega) (by omega)
  obtain ⟨o2, _, _, f2⟩ := (pm 2).2 1 (by omega) (by omega)
  obtain ⟨z3, _, _, e3⟩ := (pm 3).2 0 (by omega) (by omega)
  obtain ⟨o3, _, _, f3⟩ := (pm 3).2 1 (by omega) (by omega)
  have b0 := (pm 0).1 n hn (by omega); have b0' := (pm 0).1 (n+1) (by omega) hn'
  have b1 := (pm 1).1 m hm (by omega); have b1' := (pm 1).1 (m+1) (by omega) hm'
  have two : ∀ k l, 0 ≤ k → k < q → 0 ≤ l → l < q →
      q ∣ R (a 0 (n+1) + a 1 m + a 2 k + a 3 l + a 4 0 + a 5 0) - R (a 0 n + a 1 (m+1) + a 2 k + a 3 l + a 4 0 + a 5 0) := by
    intro k l h1 h2 h3 h4
    have A := g ![n+1, m, k, l, 0, 0] (by intro i; fin_cases i <;> simp <;> omega)
    have B := g ![n, m+1, k, l, 0, 0] (by intro i; fin_cases i <;> simp <;> omega)
    simp only [Fin.sum_univ_six] at A B
    simp at A B
    have e : n + 1 + m + k + l = n + (m + 1) + k + l := by ring
    rw [e] at A
    have := dvd_sub A B
    simpa using this
  have p := two z2 z3 (by assumption) (by assumption) (by assumption) (by assumption)
  have r := two o2 z3 (by assumption) (by assumption) (by assumption) (by assumption)
  have s := two o2 o3 (by assumption) (by assumption) (by assumption) (by assumption)
  rw [e2, e3] at p; rw [f2, e3] at r; rw [f2, f3] at s
  have := no_shift q ((a 0 (n+1) - a 0 n) - (a 1 (m+1) - a 1 m)) (a 0 n + a 1 (m+1) + a 4 0 + a 5 0) hq (by omega) (by omega)
    (by convert p using 2 <;> congr 1 <;> ring) (by convert r using 2 <;> congr 1 <;> ring) (by convert s using 2 <;> congr 1 <;> ring)
  omega

/-- a permutation of 0..q-1 with constant increments is the identity or the reflection -/
theorem line {q : ℤ} (hq : 2 ≤ q) {a : ℤ → ℤ} (p : Perm q a) (d : ℤ) (h : ∀ n, 0 ≤ n → n+1 < q → a (n+1) - a n = d) :
    (d = 1 ∧ ∀ n, 0 ≤ n → n < q → a n = n) ∨ (d = -1 ∧ ∀ n, 0 ≤ n → n < q → a n = q-1-n) := by
  have lin : ∀ k : ℕ, (k:ℤ) < q → a k = a 0 + d*k := by
    intro k; induction k with
    | zero => intro _; simp
    | succ k ih => intro hk; push_cast at hk ⊢; have := h k (by omega) hk; have := ih (by omega); linarith [mul_add d (k:ℤ) 1]
  have lin' : ∀ n, 0 ≤ n → n < q → a n = a 0 + d*n := by
    intro n h0 h1; have := lin n.toNat (by omega); rwa [Int.toNat_of_nonneg h0] at this
  have b0 := p.1 0 le_rfl (by omega)
  have bl := p.1 (q-1) (by omega) (by omega)
  rw [lin' (q-1) (by omega) (by omega)] at bl
  obtain ⟨n0, x0, y0, z0⟩ := p.2 0 le_rfl (by omega)
  obtain ⟨n1, x1, y1, z1⟩ := p.2 1 (by omega) (by omega)
  rw [lin' _ x0 y0] at z0; rw [lin' _ x1 y1] at z1
  have u : d * (n1 - n0) = 1 := by linarith [mul_sub d n1 n0]
  rcases Int.isUnit_iff.mp (IsUnit.of_mul_eq_one _ u) with rfl | rfl
  · left; refine ⟨rfl, fun n h0 h1 => ?_⟩; rw [lin' n h0 h1]; omega
  · right; refine ⟨rfl, fun n h0 h1 => ?_⟩; rw [lin' n h0 h1]; omega

def IsId (q : ℤ) (a : ℤ → ℤ) : Prop := ∀ n, 0 ≤ n → n < q → a n = n
def IsRef (q : ℤ) (a : ℤ → ℤ) : Prop := ∀ n, 0 ≤ n → n < q → a n = q-1-n

theorem slopes' {q : ℤ} (hq : 2 ≤ q) {a : Fin 6 → ℤ → ℤ} {F : ℤ → ℤ} (g : Good q a F) (pm : ∀ i, Perm q (a i)) (i j : Fin 6) (ij : i ≠ j)
    (n m : ℤ) (hn : 0 ≤ n) (hn' : n+1 < q) (hm : 0 ≤ m) (hm' : m+1 < q) : a i (n+1) - a i n = a j (m+1) - a j m := by
  obtain ⟨σ, s0, s1⟩ : ∃ σ : Equiv.Perm (Fin 6), σ 0 = i ∧ σ 1 = j := by
    revert i j; decide +kernel
  have g' : Good q (fun k => a (σ k)) F := by
    intro v hv
    have := g (fun k => v (σ.symm k)) (fun k => hv _)
    rwa [← Equiv.sum_comp σ, ← Equiv.sum_comp σ (fun k => v (σ.symm k)), show (fun k => a (σ k) (v (σ.symm (σ k)))) = fun k => a (σ k) (v k) by simp,
      show (∑ k, v (σ.symm (σ k))) = ∑ k, v k by simp] at this
  have := slopes hq g' (fun k => pm (σ k)) n m hn hn' hm hm'
  simpa [s0, s1] using this

/-- the six neighbours of a cell are either all left alone or all reflected -/
theorem same {q : ℤ} (hq : 2 ≤ q) {a : Fin 6 → ℤ → ℤ} {F : ℤ → ℤ} (g : Good q a F) (pm : ∀ i, Perm q (a i)) :
    (∀ i, IsId q (a i)) ∨ (∀ i, IsRef q (a i)) := by
  have c : ∀ i n, 0 ≤ n → n+1 < q → a i (n+1) - a i n = a 0 (0+1) - a 0 0 := by
    intro i n h0 h1
    by_cases h : i = 0
    · subst h; rw [slopes' hq g pm 0 1 (by decide) n 0 h0 h1 le_rfl (by omega), slopes' hq g pm 0 1 (by decide) 0 0 le_rfl (by omega) le_rfl (by omega)]
    · exact slopes' hq g pm i 0 h n 0 h0 h1 le_rfl (by omega)
  rcases line hq (pm 0) _ (c 0) with ⟨e, _⟩ | ⟨e, _⟩
  · left; intro i; rcases line hq (pm i) _ (c i) with ⟨_, f⟩ | ⟨f, _⟩
    · exact f
    · omega
  · right; intro i; rcases line hq (pm i) _ (c i) with ⟨f, _⟩ | ⟨_, f⟩
    · omega
    · exact f

abbrev Site := ℤ × ℤ × ℤ
def e : Fin 6 → Site := ![(1,0,0), (-1,0,0), (0,1,0), (0,-1,0), (0,0,1), (0,0,-1)]
/-- the renaming `π t r` (any permutation of the values, different for each cell and tick) turns solutions of the rounded rule into solutions -/
def Commutes (q : ℤ) (π : ℤ → Site → ℤ → ℤ) : Prop :=
  ∀ t r, ∀ n : Fin 6 → ℤ, (∀ i, 0 ≤ n i ∧ n i < q) → ∀ o, 0 ≤ o → o < q →
    π (t+1) r ((R (∑ i, n i) - o) % q) = (R (∑ i, π t (r + e i) (n i)) - π (t-1) r o) % q

/-- **Complete list of value symmetries, every q ≥ 2.**  Around each cell and tick the six neighbours are all unchanged or all reflected
(x ↦ q-1-x).  For q ≥ 3 the older and the newer value of the cell are then of the same kind as its neighbours; for q = 2 they agree with each other. -/
theorem classification {q : ℤ} (hq : 2 ≤ q) {π : ℤ → Site → ℤ → ℤ} (pm : ∀ t r, Perm q (π t r)) (h : Commutes q π) (t : ℤ) (r : Site) :
    ((∀ i, IsId q (π t (r + e i))) ∨ (∀ i, IsRef q (π t (r + e i)))) ∧
    ((IsId q (π (t-1) r) ∧ IsId q (π (t+1) r)) ∨ (IsRef q (π (t-1) r) ∧ IsRef q (π (t+1) r))) ∧
    (3 ≤ q → ((∀ i, IsId q (π t (r + e i))) ↔ IsId q (π (t-1) r))) := by
  have good : ∀ t r, Good q (fun i => π t (r + e i)) (fun s => π (t+1) r (R s % q) + π (t-1) r 0) := by
    intro t r n hn
    have := h t r n hn 0 le_rfl (by omega)
    rw [sub_zero] at this
    have d := Int.dvd_self_sub_emod (x := R (∑ i, π t (r + e i) (n i)) - π (t-1) r 0) (m := q)
    rw [← this] at d
    have : R (∑ i, π t (r + e i) (n i)) - (π (t+1) r (R (∑ i, n i) % q) + π (t-1) r 0)
      = R (∑ i, π t (r + e i) (n i)) - π (t-1) r 0 - π (t+1) r (R (∑ i, n i) % q) := by ring
    rw [this]; exact d
  have S := fun t r => same hq (good t r) (fun i => pm t (r + e i))
  have one : ∀ t r, IsId q (π t r) ∨ IsRef q (π t r) := by
    intro t r
    have w : r - e 0 + e 0 = r := by simp
    rcases S t (r - e 0) with f | f
    · left; have := f 0; rwa [w] at this
    · right; have := f 0; rwa [w] at this
  -- all neighbours 0: sum 0; and old value 0 or q-1
  have R0 : R 0 = 0 := by unfold R; decide
  have z := h t r (fun _ => 0) (fun _ => ⟨le_rfl, by omega⟩)
  simp only [Finset.sum_const_zero, R0] at z
  have m1 : (0 - 0 : ℤ) % q = 0 := by simp
  have m2 : (0 - 1 : ℤ) % q = q - 1 := by
    rw [show (0-1:ℤ) = (q-1) + q * (-1) by ring, Int.add_mul_emod_self_left]; exact Int.emod_eq_of_lt (by omega) (by omega)
  have mid : (∀ i, IsId q (π t (r + e i))) → R (∑ i, π t (r + e i) 0) = 0 := by
    intro f; rw [Finset.sum_congr rfl fun i _ => f i 0 le_rfl (by omega)]; simp [R0]
  have mir : (∀ i, IsRef q (π t (r + e i))) → R (∑ i, π t (r + e i) 0) = 2*(q-1) := by
    intro f; rw [Finset.sum_congr rfl fun i _ => f i 0 le_rfl (by omega)]; simp [R]; omega
  have z0 := z 0 le_rfl (by omega); rw [m1] at z0
  have z1 := z 1 (by omega) (by omega); rw [m2] at z1
  have r2 : (2*(q-1) - (q-1)) % q = q-1 := by rw [show 2*(q-1)-(q-1) = q-1 by ring]; exact Int.emod_eq_of_lt (by omega) (by omega)
  have r3 : (2*(q-1) - 0) % q = q-2 := by
    rw [show 2*(q-1)-0 = (q-2) + q*1 by ring, Int.add_mul_emod_self_left]; exact Int.emod_eq_of_lt (by omega) (by omega)
  have r4 : (0 - (q-1)) % q = 1 := by
    rw [show 0-(q-1) = 1 + q*(-1) by ring, Int.add_mul_emod_self_left]; exact Int.emod_eq_of_lt (by omega) (by omega)
  refine ⟨S t r, ?_, ?_⟩
  · rcases one (t-1) r with a | a <;> rcases one (t+1) r with b | b
    · exact Or.inl ⟨a, b⟩
    · exfalso; rw [b 0 le_rfl (by omega), a 0 le_rfl (by omega)] at z0
      rw [b (q-1) (by omega) (by omega), a 1 (by omega) (by omega)] at z1
      rcases S t r with f | f
      · rw [mid f] at z0; simp at z0; omega
      · rw [mir f, r3] at z0; omega
    · exfalso; rw [b 0 le_rfl (by omega), a 0 le_rfl (by omega)] at z0
      rcases S t r with f | f
      · rw [mid f, show q-1-0 = q-1 by ring, r4] at z0; omega
      · rw [mir f, show q-1-0 = q-1 by ring, r2] at z0; omega
    · exact Or.inr ⟨a, b⟩
  · intro h3
    have both : IsId q (π (t-1) r) → IsRef q (π (t-1) r) → False := by
      intro a b; have := a 0 le_rfl (by omega); have := b 0 le_rfl (by omega); omega
    have pair : (IsId q (π (t-1) r) ∧ IsId q (π (t+1) r)) ∨ (IsRef q (π (t-1) r) ∧ IsRef q (π (t+1) r)) ∨
        (IsId q (π (t-1) r) ∧ IsRef q (π (t+1) r)) ∨ (IsRef q (π (t-1) r) ∧ IsId q (π (t+1) r)) := by
      rcases one (t-1) r with a | a <;> rcases one (t+1) r with b | b <;> simp [a, b]
    constructor
    · intro f
      rcases one (t-1) r with a | a
      · exact a
      · exfalso; rw [mid f, a 0 le_rfl (by omega), show q-1-0 = q-1 by ring, r4] at z0
        rcases one (t+1) r with b | b
        · rw [b 0 le_rfl (by omega)] at z0; omega
        · rw [b 0 le_rfl (by omega)] at z0; omega
    · intro a
      rcases S t r with f | f
      · exact f
      · exfalso; rw [mir f, a 0 le_rfl (by omega), r3] at z0
        rcases one (t+1) r with b | b
        · rw [b 0 le_rfl (by omega)] at z0; omega
        · rw [b 0 le_rfl (by omega)] at z0; omega

/-- converse: reflecting neighbours, old and new value together is a symmetry of the law, every q ≥ 1 -/
theorem reflect (q s o : ℤ) (hq : 1 ≤ q) : (R (6*(q-1) - s) - (q-1-o)) % q = q - 1 - (R s - o) % q := by
  have : R (6*(q-1) - s) = 2*(q-1) - R s := by unfold R; omega
  rw [this]
  have b := Int.emod_nonneg (R s - o) (show q ≠ 0 by omega); have c := Int.emod_lt_of_pos (R s - o) (show 0 < q by omega)
  have k := Int.emod_add_mul_ediv (R s - o) q
  rw [show 2*(q-1) - R s - (q-1-o) = (q-1-(R s - o) % q) + q * (-((R s - o)/q)) by linarith [mul_neg q ((R s - o)/q)], Int.add_mul_emod_self_left]
  exact Int.emod_eq_of_lt (by omega) (by omega)
end Sym
#print axioms Sym.classification
#print axioms Sym.reflect
