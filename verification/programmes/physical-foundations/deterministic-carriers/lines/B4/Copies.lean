import Mathlib
/-! Several copies of an observer under a local deterministic law with finitely many values.
No quantum theory is assumed. -/
set_option exponentiation.threshold 100000
namespace Copies

/-! ## 1. How many copies are needed for n rounds -/

/-- Settings of `n` rounds: a pair (x,y) for each round. -/
def Inp : ℕ → Type
  | 0 => Unit
  | n+1 => (Bool × Bool) × Inp n
instance : (n : ℕ) → Fintype (Inp n)
  | 0 => inferInstanceAs (Fintype Unit)
  | n+1 => letI := instFintypeInp n; inferInstanceAs (Fintype ((Bool × Bool) × Inp n))

theorem card_inp : ∀ n, Fintype.card (Inp n) = 4^n
  | 0 => rfl
  | n+1 => by
      have h : Fintype.card (Inp (n+1)) = Fintype.card (Bool × Bool) * Fintype.card (Inp n) :=
        Fintype.card_prod (Bool × Bool) (Inp n)
      rw [h, card_inp n]; simp [pow_succ]; ring

/-- One copy: its answer in a round may use ALL settings of BOTH sides of earlier rounds, and its own
present setting; not the far present setting. -/
abbrev Copy := List (Bool × Bool) → Bool → Bool
def Copy.after (A : Copy) (s : Bool × Bool) : Copy := fun h => A (s :: h)
def won (a b x y : Bool) : Bool := (xor a b) == (x && y)

/-- Rounds in which two notebooks, laid side by side, show the winning relation. -/
def wins : (n : ℕ) → Copy → Copy → Inp n → ℕ
  | 0, _, _, _ => 0
  | n+1, A, B, (s, r) => (if won (A [] s.1) (B [] s.2) s.1 s.2 then 1 else 0) + wins n (A.after s) (B.after s) r

theorem wins_le : ∀ n A B s, wins n A B s ≤ n
  | 0, _, _, _ => le_rfl
  | n+1, A, B, (s, r) => by
      have := wins_le n (A.after s) (B.after s) r
      show (if won (A [] s.1) (B [] s.2) s.1 s.2 then 1 else 0) + wins n (A.after s) (B.after s) r ≤ n+1
      split <;> omega

/-- For one round at most three of the four setting pairs are won. -/
theorem one_round (p q : ℕ) (h : q ≤ p) (f g : Bool → Bool) :
    ∑ s : Bool × Bool, (if won (f s.1) (g s.2) s.1 s.2 then p else q) ≤ 3*p+q := by
  rw [Fintype.sum_prod_type]
  simp only [Fintype.sum_bool]
  cases f true <;> cases f false <;> cases g true <;> cases g false <;> simp [won] <;> omega

theorem weight_sum (p q : ℕ) (h : q ≤ p) : ∀ n A B,
    ∑ s : Inp n, p^(wins n A B s) * q^(n - wins n A B s) ≤ (3*p+q)^n
  | 0, A, B => by
      have e : ∀ s : Inp 0, p^(wins 0 A B s) * q^(0 - wins 0 A B s) = 1 := fun s => by
        show p^0 * q^(0-0) = 1; simp
      rw [Finset.sum_congr rfl fun s _ => e s, Finset.sum_const, Finset.card_univ, card_inp]; simp
  | n+1, A, B => by
      have e : ∑ s : Inp (n+1), p^(wins (n+1) A B s) * q^(n+1 - wins (n+1) A B s)
          = ∑ s : Bool × Bool, ∑ r : Inp n,
             (if won (A [] s.1) (B [] s.2) s.1 s.2 then p else q) *
             (p^(wins n (A.after s) (B.after s) r) * q^(n - wins n (A.after s) (B.after s) r)) := by
        refine (Fintype.sum_prod_type (α₁ := Bool × Bool) (α₂ := Inp n) _).trans ?_
        refine Finset.sum_congr rfl fun s _ => Finset.sum_congr rfl fun r _ => ?_
        have hw := wins_le n (A.after s) (B.after s) r
        show p^((if won (A [] s.1) (B [] s.2) s.1 s.2 then 1 else 0) + wins n (A.after s) (B.after s) r)
          * q^(n+1 - ((if won (A [] s.1) (B [] s.2) s.1 s.2 then 1 else 0) + wins n (A.after s) (B.after s) r)) = _
        split
        · rw [show n+1-(1+wins n (A.after s) (B.after s) r) = n - wins n (A.after s) (B.after s) r by omega,
            pow_add]; ring
        · rw [show n+1-(0+wins n (A.after s) (B.after s) r) = (n - wins n (A.after s) (B.after s) r)+1 by omega,
            pow_succ, zero_add]; ring
      rw [e]
      calc _ ≤ ∑ s : Bool × Bool, (if won (A [] s.1) (B [] s.2) s.1 s.2 then p else q) * (3*p+q)^n := by
              refine Finset.sum_le_sum fun s _ => ?_
              rw [← Finset.mul_sum]; exact Nat.mul_le_mul_left _ (weight_sum p q h n _ _)
        _ = (∑ s : Bool × Bool, (if won (A [] s.1) (B [] s.2) s.1 s.2 then p else q)) * (3*p+q)^n := by
              rw [Finset.sum_mul]
        _ ≤ (3*p+q) * (3*p+q)^n := Nat.mul_le_mul_right _ (one_round p q h _ _)
        _ = _ := by rw [pow_succ]; ring

/-- For two fixed copies few setting lists give many wins. -/
theorem tail (p q : ℕ) (h : q ≤ p) (n k : ℕ) (hk : k ≤ n) (A B : Copy) :
    (Finset.univ.filter fun s : Inp n => k ≤ wins n A B s).card * (p^k * q^(n-k)) ≤ (3*p+q)^n := by
  refine le_trans ?_ (weight_sum p q h n A B)
  rw [← smul_eq_mul, ← Finset.sum_const]
  refine (Finset.sum_le_sum fun s hs => ?_).trans
    (Finset.sum_le_sum_of_subset (Finset.filter_subset (fun s : Inp n => k ≤ wins n A B s) Finset.univ))
  have hk' : k ≤ wins n A B s := by simpa using hs
  have hw := wins_le n A B s
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hk'
  rw [hd, pow_add, show n - k = (n-(k+d)) + d by omega, pow_add]
  calc p^k * (q^(n-(k+d)) * q^d) ≤ p^k * (q^(n-(k+d)) * p^d) := by gcongr
    _ = _ := by ring

/-- PRICE OF COPIES. `LA`, `LB` copies on the two sides; after `n` rounds copy `i` meets copy `m s i`, where the
matching may depend on everything. If for every list of settings at least `g` copies find `k` wins when the
two notebooks are laid side by side, then `g * 4^n * p^k * q^(n-k) ≤ LA * LB * (3p+q)^n` for all `q ≤ p`. -/
theorem price (LA LB n k g p q : ℕ) (h : q ≤ p) (hk : k ≤ n) (A : Fin LA → Copy) (B : Fin LB → Copy)
    (m : Inp n → Fin LA → Fin LB)
    (hg : ∀ s, g ≤ (Finset.univ.filter fun i => k ≤ wins n (A i) (B (m s i)) s).card) :
    g * 4^n * (p^k * q^(n-k)) ≤ LA * LB * (3*p+q)^n := by
  have h1 : g * 4^n ≤ ∑ i : Fin LA, ∑ j : Fin LB,
      (Finset.univ.filter fun s : Inp n => k ≤ wins n (A i) (B j) s).card := by
    calc g * 4^n = ∑ _s : Inp n, g := by simp [card_inp, mul_comm]
      _ ≤ ∑ s : Inp n, (Finset.univ.filter fun i => k ≤ wins n (A i) (B (m s i)) s).card :=
          Finset.sum_le_sum fun s _ => hg s
      _ ≤ ∑ s : Inp n, ∑ i : Fin LA, ∑ j : Fin LB, (if k ≤ wins n (A i) (B j) s then 1 else 0) := by
          refine Finset.sum_le_sum fun s _ => ?_
          rw [Finset.card_filter]
          refine Finset.sum_le_sum fun i _ => ?_
          exact Finset.single_le_sum (f := fun j => if k ≤ wins n (A i) (B j) s then 1 else 0)
            (fun _ _ => Nat.zero_le _) (Finset.mem_univ (m s i))
      _ = _ := by
          rw [Finset.sum_comm]; refine Finset.sum_congr rfl fun i _ => ?_
          rw [Finset.sum_comm]; refine Finset.sum_congr rfl fun j _ => ?_
          rw [Finset.card_filter]
  calc _ ≤ (∑ i : Fin LA, ∑ j : Fin LB,
        (Finset.univ.filter fun s : Inp n => k ≤ wins n (A i) (B j) s).card) * (p^k * q^(n-k)) :=
          Nat.mul_le_mul_right _ h1
    _ = ∑ i : Fin LA, ∑ j : Fin LB,
        (Finset.univ.filter fun s : Inp n => k ≤ wins n (A i) (B j) s).card * (p^k * q^(n-k)) := by
          rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun i _ => ?_; rw [Finset.sum_mul]
    _ ≤ ∑ _i : Fin LA, ∑ _j : Fin LB, (3*p+q)^n :=
          Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => tail p q h n k hk _ _
    _ = _ := by simp; ring

/-- All copies satisfied, equal numbers, p=2, q=1: `4^n * 2^k ≤ L * 7^n`. -/
theorem price_all (L n k : ℕ) (hL : 0 < L) (hk : k ≤ n) (A B : Fin L → Copy) (m : Inp n → Fin L → Fin L)
    (hg : ∀ s i, k ≤ wins n (A i) (B (m s i)) s) : 4^n * 2^k ≤ L * 7^n := by
  have := price L L n k L 2 1 (by norm_num) hk A B m (fun s => by simp [hg s])
  simp only [one_pow, mul_one] at this
  have h2 : L * (4^n * 2^k) ≤ L * (L * 7^n) := by simpa [mul_assoc] using this
  exact Nat.le_of_mul_le_mul_left h2 hL

/-- Numbers: with at most 2^617 copies (about 10^185) 15000 rounds with 12750 wins (S = 2.8) cannot be seen by
all copies for all settings. -/
theorem example_size (L : ℕ) (hL : 0 < L) (hsize : L ≤ 2^617) (A B : Fin L → Copy)
    (m : Inp 15000 → Fin L → Fin L) : ¬ ∀ s i, 12750 ≤ wins 15000 (A i) (B (m s i)) s := by
  intro hg
  have h := price_all L 15000 12750 hL (by norm_num) A B m hg
  have h' : 4^15000 * 2^12750 ≤ 2^617 * 7^15000 := h.trans (Nat.mul_le_mul_right _ hsize)
  norm_num at h'

/-! ## 2. Matching: silence is automatic, a fixed partner gives nothing, every table is possible -/

/-- Whatever permutation decides who meets whom, the counts on each side do not change. -/
theorem silent {L : ℕ} (b : Fin L → Bool) (m : Equiv.Perm (Fin L)) (v : Bool) :
    (Finset.univ.filter fun i => b (m i) = v).card = (Finset.univ.filter fun j => b j = v).card := by
  refine Finset.card_bij (fun i _ => m i) (by simp) (fun _ _ _ _ h => m.injective h) ?_
  intro j hj; exact ⟨m.symm j, by simpa using hj, by simp⟩

/-- With eight layers: partner of `i`, when `k` of the four pairs of layers are crossed. -/
def partner (k : ℕ) (i : Fin 8) : Fin 8 :=
  if i.val / 2 < k then (if i.val % 2 = 0 then ⟨(i.val+1) % 8, by omega⟩ else ⟨i.val-1, by omega⟩) else i
def bit (i : Fin 8) : Bool := i.val % 2 == 1
def agree (k : ℕ) : ℕ := (Finset.univ.filter fun i => bit i = bit (partner k i)).card
/-- Agreeing layers out of 8. k=0: E=1; k=1: E=1/2; k=4: E=-1. So (1,1,1,4) gives E=(1/2,1/2,1/2,-1) (quantum),
(0,0,0,1) gives (1,1,1,1/2) (not quantum), (0,0,0,4) gives the value 4. -/
theorem twin : agree 0 = 8 ∧ agree 1 = 6 ∧ agree 4 = 0 ∧ ∀ k ≤ 4, Function.Bijective (partner k) := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  intro k hk; rw [← Finite.injective_iff_bijective]; interval_cases k <;> decide

/-! ## 3. What a region must contain -/
abbrev Pairs (n : ℕ) := {e : Fin n × Fin n // e.1 < e.2}
abbrev Net (n : ℕ) := Pairs n → Bool
def linked {n} (G : Net n) (u v : Fin n) : Bool :=
  if h : u < v then G ⟨(u,v), h⟩ else if h : v < u then G ⟨(v,u), h⟩ else false

/-- CONTENT. For every pattern `G` of links between `n` carriers there is a preparation; the carriers fill
`c` cells of `q` values. The frequency seen in test (u,N) is a function of that content, and it exceeds 3/4 exactly when N
is the set of partners of u (exact quantum values: 1 and 1/2). Then the number of link patterns is at most the number of contents. -/
theorem content (n c q : ℕ) (cells : Net n → (Fin c → Fin q)) (freq : (Fin c → Fin q) → Fin n → (Fin n → Bool) → ℚ)
    (h : ∀ G u N, 3/4 < freq (cells G) u N ↔ N = linked G u) : 2^(Fintype.card (Pairs n)) ≤ q^c := by
  have inj : Function.Injective cells := by
    intro G G' e
    have hl : ∀ u, linked G u = linked G' u := fun u => by
      have := (h G u (linked G u)).2 rfl
      rw [e] at this; exact (h G' u _).1 this
    funext ⟨⟨u,v⟩,huv⟩
    have := congrFun (hl u) v
    simpa [linked, show u < v from huv] using this
  have := Fintype.card_le_of_injective cells inj
  simpa using this

theorem card_pairs (n : ℕ) : 2 * Fintype.card (Pairs n) + n = n * n := by
  have h1 : Fintype.card (Pairs n) = (Finset.univ.filter fun e : Fin n × Fin n => e.1 < e.2).card :=
    Fintype.card_subtype _
  have h2 : (Finset.univ.filter fun e : Fin n × Fin n => e.1 < e.2).card
      = (Finset.univ.filter fun e : Fin n × Fin n => e.2 < e.1).card :=
    Finset.card_bij (fun e _ => (e.2, e.1)) (by simp) (by rintro ⟨a,b⟩ _ ⟨c,d⟩ _ h; simp_all)
      (by rintro ⟨a,b⟩ h; exact ⟨(b,a), by simpa using h, rfl⟩)
  have h3 : (Finset.univ.filter fun e : Fin n × Fin n => e.1 = e.2).card = n := by
    have : (Finset.univ.filter fun e : Fin n × Fin n => e.1 = e.2) = Finset.univ.image fun i => (i,i) := by
      ext ⟨a,b⟩; simp [eq_comm]
    rw [this, Finset.card_image_of_injective _ (fun a b h => by simpa using h)]; simp
  have h4 : (Finset.univ : Finset (Fin n × Fin n)) =
      (Finset.univ.filter fun e : Fin n × Fin n => e.1 < e.2) ∪
      ((Finset.univ.filter fun e : Fin n × Fin n => e.2 < e.1) ∪
       (Finset.univ.filter fun e : Fin n × Fin n => e.1 = e.2)) := by
    ext ⟨a,b⟩; simp; rcases lt_trichotomy a b with h|h|h <;> simp [h]
  have h5 := congrArg Finset.card h4
  rw [Finset.card_union_of_disjoint, Finset.card_union_of_disjoint] at h5
  · rw [Finset.card_univ, Fintype.card_prod, Fintype.card_fin] at h5; omega
  · rw [Finset.disjoint_filter]; rintro ⟨a,b⟩ _ h h'; simp at *; omega
  · rw [Finset.disjoint_union_right]
    constructor <;> rw [Finset.disjoint_filter] <;> rintro ⟨a,b⟩ _ h h' <;> simp at * <;> omega

/-- Carriers of `v` cells with 2^b values each: at most `2 v b + 1` of them can be linked freely. -/
theorem bounded_carriers (n v b : ℕ) (cells : Net n → (Fin (n*v) → Fin (2^b)))
    (freq : (Fin (n*v) → Fin (2^b)) → Fin n → (Fin n → Bool) → ℚ)
    (h : ∀ G u N, 3/4 < freq (cells G) u N ↔ N = linked G u) : n ≤ 2*v*b+1 := by
  have h1 := content n (n*v) (2^b) cells freq h
  rw [← pow_mul] at h1
  have h2 := (Nat.pow_le_pow_iff_right (by norm_num : 1 < 2)).1 h1
  have h3 := card_pairs n
  rcases Nat.eq_zero_or_pos n with h0 | h0
  · omega
  · have : n * n ≤ n * (2*v*b+1) := by nlinarith
    exact Nat.le_of_mul_le_mul_left this h0

/-! ## 4. Linear laws over a finite field -/

/-- In a linear law the effect of the setting pattern on any record is the same for every carrier. -/
theorem no_question {V W : Type*} [AddCommGroup V] [AddCommGroup W] (F : V →+ W) (s s' c c' : V) :
    F (s + c) - F (s' + c) = F (s + c') - F (s' + c') := by simp

/-- A weight for outcomes that multiplies over independent carriers is 1 on every non-zero amplitude. -/
theorem weight_trivial {G : Type*} [Group G] [Finite G] (w : G →* ℝ) (hw : ∀ g, 0 ≤ w g) (g : G) : w g = 1 := by
  have h : (w g)^(Nat.card G) = 1 := by rw [← map_pow, pow_card_eq_one', map_one]
  exact (pow_eq_one_iff_of_nonneg (hw g) Nat.card_pos.ne').1 h

/-- Two-valued field: for the antisymmetric pair "u here, v there" is impossible exactly when u = v. -/
theorem pair_F2 : ∀ u v : ZMod 2 × ZMod 2, u ≠ 0 → v ≠ 0 → (u.1*v.2 - u.2*v.1 = 0 ↔ u = v) := by decide

/-- Name the three non-zero vectors 0,1,2; question i has the two answers other than i. Any probabilities without
signals that vanish on impossible pairs also vanish on the possible pair (1,0) of questions (0,1). -/
theorem no_full_probability (P : Fin 3 → Fin 3 → Fin 3 → Fin 3 → ℝ) (α β : Fin 3 → Fin 3 → ℝ)
    (h0 : ∀ i j u v, 0 ≤ P i j u v) (hu : ∀ i j v, P i j i v = 0) (hv : ∀ i j u, P i j u j = 0)
    (hs : ∀ i j u, P i j u u = 0) (hA : ∀ i j u, ∑ v, P i j u v = α i u) (hB : ∀ i j v, ∑ u, P i j u v = β j v)
    (h1 : ∀ i, ∑ u, α i u = 1) : P 0 1 1 0 = 0 ∧ ∀ i u, u ≠ i → α i u = 1/2 := by
  simp only [Fin.sum_univ_three] at hA hB h1
  have l01 : α 0 2 ≤ α 1 2 := by
    linarith [hA 0 1 2, hs 0 1 2, hv 0 1 2, hB 0 1 0, h0 0 1 0 0, h0 0 1 1 0, h0 0 1 2 0,
      hB 1 1 0, hs 1 1 0, hu 1 1 0, hA 1 1 2, hs 1 1 2, hv 1 1 2]
  have l02 : α 0 1 ≤ α 2 1 := by
    linarith [hA 0 2 1, hs 0 2 1, hv 0 2 1, hB 0 2 0, h0 0 2 0 0, h0 0 2 1 0, h0 0 2 2 0,
      hB 2 2 0, hs 2 2 0, hu 2 2 0, hA 2 2 1, hs 2 2 1, hv 2 2 1]
  have l10 : α 1 2 ≤ α 0 2 := by
    linarith [hA 1 0 2, hs 1 0 2, hv 1 0 2, hB 1 0 1, h0 1 0 0 1, h0 1 0 1 1, h0 1 0 2 1,
      hB 0 0 1, hs 0 0 1, hu 0 0 1, hA 0 0 2, hs 0 0 2, hv 0 0 2]
  have l12 : α 1 0 ≤ α 2 0 := by
    linarith [hA 1 2 0, hs 1 2 0, hv 1 2 0, hB 1 2 1, h0 1 2 0 1, h0 1 2 1 1, h0 1 2 2 1,
      hB 2 2 1, hs 2 2 1, hu 2 2 1, hA 2 2 0, hs 2 2 0, hv 2 2 0]
  have l20 : α 2 1 ≤ α 0 1 := by
    linarith [hA 2 0 1, hs 2 0 1, hv 2 0 1, hB 2 0 2, h0 2 0 0 2, h0 2 0 1 2, h0 2 0 2 2,
      hB 0 0 2, hs 0 0 2, hu 0 0 2, hA 0 0 1, hs 0 0 1, hv 0 0 1]
  have l21 : α 2 0 ≤ α 1 0 := by
    linarith [hA 2 1 0, hs 2 1 0, hv 2 1 0, hB 2 1 2, h0 2 1 0 2, h0 2 1 1 2, h0 2 1 2 2,
      hB 1 1 2, hs 1 1 2, hu 1 1 2, hA 1 1 0, hs 1 1 0, hv 1 1 0]
  have z : ∀ i, α i i = 0 := fun i => by linarith [hA i i i, hu i i 0, hu i i 1, hu i i 2]
  have z0 := z 0; have z1 := z 1; have z2 := z 2
  have n0 := h1 0; have n1 := h1 1; have n2 := h1 2
  have a01 : α 0 1 = 1/2 := by linarith
  have a02 : α 0 2 = 1/2 := by linarith
  have a10 : α 1 0 = 1/2 := by linarith
  have a12 : α 1 2 = 1/2 := by linarith
  have a20 : α 2 0 = 1/2 := by linarith
  have a21 : α 2 1 = 1/2 := by linarith
  refine ⟨?_, ?_⟩
  · linarith [hA 0 1 1, hs 0 1 1, hB 0 1 2, hu 0 1 2, hs 0 1 2, hB 1 1 2, hs 1 1 2, hu 1 1 2, hA 1 1 0,
      hs 1 1 0, hv 1 1 0]
  · intro i u hne
    fin_cases i <;> fin_cases u <;> first | exact absurd rfl hne | assumption

/-- The pattern "one impossible pair for each choice of questions" found over fields of 3, 7 and 9 elements with
perpendicular questions: again some possible pair gets probability 0. -/
theorem four_zeros (P : Bool → Bool → Bool → Bool → ℝ) (α β : Bool → ℝ) (h0 : ∀ x y a b, 0 ≤ P x y a b)
    (hA : ∀ x y, P x y false false + P x y false true = α x) (hA' : ∀ x y, P x y true false + P x y true true = 1 - α x)
    (hB : ∀ x y, P x y false false + P x y true false = β y)
    (z1 : P false false false false = 0) (z2 : P false true true false = 0) (z3 : P true false false true = 0)
    (z4 : P true true true true = 0) : P false true false true = 0 := by
  have := h0 false false true true; have := h0 false true false true; have := h0 true false true false
  have := h0 true true false false
  have := hA false false; have := hA false true; have := hA true false; have := hA true true
  have := hA' false false; have := hA' false true; have := hA' true false; have := hA' true true
  have := hB false false; have := hB false true; have := hB true false; have := hB true true
  linarith
end Copies
#print axioms Copies.price
#print axioms Copies.price_all
#print axioms Copies.example_size
#print axioms Copies.silent
#print axioms Copies.twin
#print axioms Copies.bounded_carriers
#print axioms Copies.no_question
#print axioms Copies.weight_trivial
#print axioms Copies.pair_F2
#print axioms Copies.no_full_probability
#print axioms Copies.four_zeros
