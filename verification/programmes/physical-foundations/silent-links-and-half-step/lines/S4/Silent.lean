import Mathlib
/-! S4. (1) Exact three-and-more-party tables need answers that read many settings.
(2) Exchangeable acts are silent for every plan with decisions. (3) small facts. -/
open Finset
namespace S4

/-! ### 1. Delay -/
section Delay
variable {n : ℕ}
abbrev Q (n : ℕ) := Fin n → Bool
def pt (s : Finset (Fin n)) : Q n := fun i => decide (i ∈ s)

/-- one answer, three places i j k: if it never reads two of them, its four values cancel -/
lemma four_cancel (o : Q n → ZMod 2) (R : Q n → Finset (Fin n))
    (hR : ∀ x y, (∀ i ∈ R x, x i = y i) → o x = o y) (i j k : Fin n)
    (hg : ∀ a ∈ ({i,j,k} : Finset (Fin n)), ∀ b ∈ ({i,j,k} : Finset (Fin n)), a ≠ b →
        a ∈ R (pt ∅) → b ∉ R (pt ∅) ∧ b ∉ R (pt {a}))
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    o (pt ∅) + o (pt {i,j}) + o (pt {i,k}) + o (pt {j,k}) = 0 := by
  have z : ∀ a : ZMod 2, a + a = 0 := by decide
  have key : ∀ a b c : Fin n, a ∈ ({i,j,k} : Finset (Fin n)) → b ∈ ({i,j,k} : Finset (Fin n)) →
      c ∈ ({i,j,k} : Finset (Fin n)) → a ≠ b → a ≠ c → b ≠ c → a ∈ R (pt ∅) →
      o (pt {b,c}) = o (pt ∅) ∧ o (pt {a,b}) = o (pt {a}) ∧ o (pt {a,c}) = o (pt {a}) := by
    intro a b c ha hb hc hab hac hbc hm
    obtain ⟨b0, b1⟩ := hg a ha b hb hab hm
    obtain ⟨c0, c1⟩ := hg a ha c hc hac hm
    refine ⟨(hR _ _ ?_).symm, (hR _ _ ?_).symm, (hR _ _ ?_).symm⟩
    · intro t ht
      have h1 : t ≠ b := fun h => b0 (h ▸ ht)
      have h2 : t ≠ c := fun h => c0 (h ▸ ht)
      simp [pt, h1, h2]
    · intro t ht
      have h1 : t ≠ b := fun h => b1 (h ▸ ht)
      simp [pt, h1]
    · intro t ht
      have h1 : t ≠ c := fun h => c1 (h ▸ ht)
      simp [pt, h1]
  by_cases hi : i ∈ R (pt ∅)
  · obtain ⟨h1, h2, h3⟩ := key i j k (by simp) (by simp) (by simp) hij hik hjk hi
    rw [h1, h2, h3]; generalize o (pt ∅) = a; generalize o (pt {i}) = b; revert a b; decide
  by_cases hj : j ∈ R (pt ∅)
  · obtain ⟨h1, h2, h3⟩ := key j i k (by simp) (by simp) (by simp) hij.symm hjk hik hj
    rw [Finset.pair_comm i j, h1, h2, h3]
    generalize o (pt ∅) = a; generalize o (pt {j}) = b; revert a b; decide
  by_cases hk : k ∈ R (pt ∅)
  · obtain ⟨h1, h2, h3⟩ := key k i j (by simp) (by simp) (by simp) hik.symm hjk.symm hij hk
    rw [Finset.pair_comm i k, Finset.pair_comm j k, h1, h2, h3]
    generalize o (pt ∅) = a; generalize o (pt {k}) = b; revert a b; decide
  have c : ∀ s : Finset (Fin n), s ⊆ {i,j,k} → o (pt s) = o (pt ∅) := by
    intro s hs
    refine (hR _ _ ?_).symm
    intro t ht
    have : t ∉ s := by
      intro h; have := hs h; simp at this
      rcases this with h | h | h <;> subst h <;> contradiction
    simp [pt, this]
  rw [c {i,j} (by intro t; simp; tauto), c {i,k} (by intro t; simp; tauto),
      c {j,k} (by intro t; simp; tauto)]
  generalize o (pt ∅) = a; revert a; decide

/-- **Delay theorem.** n places each ask X (false) or Y (true). In a fixed run (all hidden digits
fixed) the answer at m is settled by the settings in a set `R m x` of at most D places, which may
depend on the settings (links depending on the state). If for every even number of Y the answers
have the sum demanded by the quantum n-party table, then n <= 12 D^2 + 3. -/
theorem delay (D : ℕ) (o : Fin n → Q n → ZMod 2) (R : Fin n → Q n → Finset (Fin n))
    (hD : ∀ m x, (R m x).card ≤ D)
    (hR : ∀ m x y, (∀ i ∈ R m x, x i = y i) → o m x = o m y)
    (c : ZMod 2)
    (h0 : ∑ m, o m (pt ∅) = c)
    (h2 : ∀ i j, i ≠ j → ∑ m, o m (pt {i,j}) = c + 1) :
    n ≤ 12 * D^2 + 3 := by
  classical
  by_contra hn
  push Not at hn
  let P : Finset (Fin n × Fin n) := univ.biUnion fun m => (R m (pt ∅)).biUnion fun i =>
    (R m (pt ∅) ∪ R m (pt {i})).image fun j => (i, j)
  have hP : P.card ≤ n * (D * (2 * D)) := by
    have := card_biUnion_le_card_mul (univ : Finset (Fin n))
      (fun m => (R m (pt ∅)).biUnion fun i => (R m (pt ∅) ∪ R m (pt {i})).image fun j => (i, j))
      (D * (2 * D)) (by
        intro m _
        refine (card_biUnion_le_card_mul _ _ (2 * D) ?_).trans (Nat.mul_le_mul_right _ (hD m _))
        intro i _
        refine card_image_le.trans ((card_union_le _ _).trans ?_)
        have := hD m (pt ∅); have := hD m (pt {i}); omega)
    simpa using this
  let P' := P ∪ P.image Prod.swap ∪ univ.image fun i : Fin n => (i, i)
  have hP' : P'.card ≤ 4 * n * D^2 + n := by
    have a1 := card_union_le (P ∪ P.image Prod.swap) (univ.image fun i : Fin n => (i, i))
    have a2 := card_union_le P (P.image Prod.swap)
    have a3 : (P.image Prod.swap).card ≤ P.card := card_image_le
    have a4 : (univ.image fun i : Fin n => (i, i)).card ≤ n := by
      simpa using (card_image_le (s := (univ : Finset (Fin n))) (f := fun i => (i, i)))
    have : n * (D * (2 * D)) = 2 * (n * D^2) := by ring
    have : 4 * n * D^2 = 4 * (n * D^2) := by ring
    show ((P ∪ P.image Prod.swap) ∪ univ.image fun i : Fin n => (i, i)).card ≤ _
    omega
  let B : Finset (Fin n × Fin n × Fin n) :=
    (P' ×ˢ univ).image (fun t => (t.1.1, t.1.2, t.2)) ∪
    (P' ×ˢ univ).image (fun t => (t.1.1, t.2, t.1.2)) ∪
    (P' ×ˢ univ).image (fun t => (t.2, t.1.1, t.1.2))
  have hB : B.card ≤ 3 * ((4 * n * D^2 + n) * n) := by
    have e : (P' ×ˢ (univ : Finset (Fin n))).card ≤ (4 * n * D^2 + n) * n := by
      rw [card_product]; simpa using Nat.mul_le_mul_right n hP'
    refine (card_union_le _ _).trans ?_
    have := (card_union_le ((P' ×ˢ univ).image (fun t : (Fin n × Fin n) × Fin n => (t.1.1, t.1.2, t.2)))
      ((P' ×ˢ univ).image (fun t : (Fin n × Fin n) × Fin n => (t.1.1, t.2, t.1.2))))
    have b1 := card_image_le (s := P' ×ˢ (univ : Finset (Fin n))) (f := fun t => (t.1.1, t.1.2, t.2))
    have b2 := card_image_le (s := P' ×ˢ (univ : Finset (Fin n))) (f := fun t => (t.1.1, t.2, t.1.2))
    have b3 := card_image_le (s := P' ×ˢ (univ : Finset (Fin n))) (f := fun t => (t.2, t.1.1, t.1.2))
    omega
  have hlt : B.card < (univ : Finset (Fin n × Fin n × Fin n)).card := by
    have : (univ : Finset (Fin n × Fin n × Fin n)).card = n * (n * n) := by simp
    rw [this]
    refine hB.trans_lt ?_
    have hpos : 0 < n := by omega
    have : 3 * ((4 * n * D^2 + n) * n) = (12 * D^2 + 3) * (n * n) := by ring
    rw [this]
    exact Nat.mul_lt_mul_of_pos_right hn (Nat.mul_pos hpos hpos)
  obtain ⟨⟨i, j, k⟩, -, ht⟩ := exists_mem_notMem_of_card_lt_card hlt
  have ex : ∀ a b, ((a, b) ∈ P' ) ∨ (a ≠ b ∧ (∀ m, a ∈ R m (pt ∅) → b ∉ R m (pt ∅) ∧ b ∉ R m (pt {a}))
      ∧ (∀ m, b ∈ R m (pt ∅) → a ∉ R m (pt ∅) ∧ a ∉ R m (pt {b}))) := by
    intro a b
    by_cases h : (a, b) ∈ P'
    · exact Or.inl h
    right
    simp only [P', P, mem_union, mem_image, mem_biUnion, mem_univ, true_and, Prod.mk.injEq,
      Prod.exists, Prod.swap_prod_mk, not_or, not_exists, not_and] at h
    obtain ⟨⟨h1, h2'⟩, h3⟩ := h
    refine ⟨fun e => h3 a rfl e, fun m hm => ⟨fun hb => ?_, fun hb => ?_⟩,
      fun m hm => ⟨fun hb => ?_, fun hb => ?_⟩⟩
    · exact h1 m a hm b (Or.inl hb) rfl rfl
    · exact h1 m a hm b (Or.inr hb) rfl rfl
    · exact h2' b a ⟨m, b, hm, a, Or.inl hb, rfl, rfl⟩ rfl rfl
    · exact h2' b a ⟨m, b, hm, a, Or.inr hb, rfl, rfl⟩ rfl rfl
  have nij : (i, j) ∉ P' := fun h => ht (by
    simp only [B, mem_union, mem_image, mem_product, mem_univ, and_true]
    exact Or.inl (Or.inl ⟨((i, j), k), h, rfl⟩))
  have nik : (i, k) ∉ P' := fun h => ht (by
    simp only [B, mem_union, mem_image, mem_product, mem_univ, and_true]
    exact Or.inl (Or.inr ⟨((i, k), j), h, rfl⟩))
  have njk : (j, k) ∉ P' := fun h => ht (by
    simp only [B, mem_union, mem_image, mem_product, mem_univ, and_true]
    exact Or.inr ⟨((j, k), i), h, rfl⟩)
  obtain ⟨eij, a1, a2⟩ := (ex i j).resolve_left nij
  obtain ⟨eik, b1, b2⟩ := (ex i k).resolve_left nik
  obtain ⟨ejk, c1, c2⟩ := (ex j k).resolve_left njk
  have hz : ∀ m, o m (pt ∅) + o m (pt {i,j}) + o m (pt {i,k}) + o m (pt {j,k}) = 0 := by
    intro m
    refine four_cancel (o m) (R m) (hR m) i j k ?_ eij eik ejk
    intro a ha b hb hab hm
    simp only [mem_insert, mem_singleton] at ha hb
    rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl
    · exact absurd rfl hab
    · exact a1 m hm
    · exact b1 m hm
    · exact a2 m hm
    · exact absurd rfl hab
    · exact c1 m hm
    · exact b2 m hm
    · exact c2 m hm
    · exact absurd rfl hab
  have hs := Finset.sum_congr rfl (fun m (_ : m ∈ (univ : Finset (Fin n))) => hz m)
  rw [sum_add_distrib, sum_add_distrib, sum_add_distrib, h0, h2 i j eij, h2 i k eik, h2 j k ejk] at hs
  simp only [sum_const_zero] at hs
  have fin : ∀ c : ZMod 2, c + (c + 1) + (c + 1) + (c + 1) ≠ 0 := by decide
  exact fin c hs
end Delay

/-! ### 2. Exchangeable acts are silent, for all plans with decisions -/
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

/-! ### 3. Small facts -/
/-- a contact without fresh digit: its record is 0 or 1 according to the content. If the far act turns
"linked" into a direction d or its opposite, each half the time, silence makes it blind. -/
theorem digit_free_contact {L : Type*} (neg : L → L) (dir : L → ℚ) (linked : ℚ)
    (h1 : ∀ d, dir d = 0 ∨ dir d = 1) (h2 : linked = 0 ∨ linked = 1)
    (silent : ∀ d, (dir d + dir (neg d)) / 2 = linked) : ∀ d, dir d = linked := by
  intro d; have := silent d
  rcases h1 d with a | a <;> rcases h1 (neg d) with b | b <;> rcases h2 with c | c <;>
    rw [a, b, c] at this <;> norm_num at this <;> rw [a, c]

/-- n exactly fair independent digits need 2^n starts -/
theorem fresh_needs_starts {W : Type*} [Fintype W] (n : ℕ) (rec : W → Fin n → Bool)
    (all : Function.Surjective rec) : 2 ^ n ≤ Fintype.card W := by
  simpa using Fintype.card_le_of_surjective rec all

/-- contents of one carrier under tilted question + parity test: finitely many values never suffice -/
theorem no_finite_content {C : Type*} [Finite C] (chance : C → ℚ)
    (h : ∀ k : ℕ, ∃ c, chance c = 4^k / (4^k + 1)) : False := by
  choose f hf using h
  have inj : Function.Injective f := by
    intro a b hab
    have e : (4:ℚ)^a / (4^a + 1) = 4^b / (4^b + 1) := by rw [← hf a, ← hf b, hab]
    have pa : (4:ℚ)^a + 1 ≠ 0 := by positivity
    have pb : (4:ℚ)^b + 1 ≠ 0 := by positivity
    rw [div_eq_div_iff pa pb] at e
    have : (4:ℚ)^a = 4^b := by linarith
    exact pow_right_injective₀ (by norm_num) (by norm_num) this
  exact not_injective_infinite_finite f inj

/-- and no digit with q equally likely values serves all these chances, however many are read -/
theorem no_digit_alphabet (q : ℕ) (hq : 0 < q)
    (h : ∀ k : ℕ, ∃ m r : ℕ, (4:ℚ)^k / (4^k + 1) = m / q^r) : False := by
  have dvd : ∀ k : ℕ, ∃ r, 4^k + 1 ∣ q^r := by
    intro k
    obtain ⟨m, r, e⟩ := h k
    refine ⟨r, ?_⟩
    have p1 : (4:ℚ)^k + 1 ≠ 0 := by positivity
    have p2 : (q:ℚ)^r ≠ 0 := by positivity
    rw [div_eq_div_iff p1 p2] at e
    have e' : 4^k * q^r = m * (4^k + 1) := by exact_mod_cast e
    have cop : Nat.Coprime (4^k + 1) (4^k) := by simp
    exact cop.dvd_of_dvd_mul_left (Dvd.intro_left m e'.symm)
  let g : ℕ → ℕ := fun m => (Nat.fermatNumber (m+1)).minFac
  have ne1 : ∀ m, Nat.fermatNumber (m+1) ≠ 1 := fun m => by
    have := Nat.three_le_fermatNumber (m+1); omega
  have mem : ∀ m, g m ∈ q.primeFactors := by
    intro m
    have hp := Nat.minFac_prime (ne1 m)
    obtain ⟨r, hr⟩ := dvd (2^m)
    have eq : Nat.fermatNumber (m+1) = 4^(2^m) + 1 := by
      unfold Nat.fermatNumber; rw [show (4:ℕ) = 2^2 by norm_num, ← pow_mul, pow_succ]; ring_nf
    have : g m ∣ q^r := (Nat.minFac_dvd _).trans (eq ▸ hr)
    exact Nat.mem_primeFactors.2 ⟨hp, hp.dvd_of_dvd_pow this, hq.ne'⟩
  have inj : Function.Injective g := by
    intro a b hab
    by_contra hne
    have cop := Nat.pairwise_coprime_fermatNumber (fun e => hne (Nat.succ_injective e) : a+1 ≠ b+1)
    have hp := Nat.minFac_prime (ne1 a)
    have d2 : g a ∣ Nat.fermatNumber (b+1) := hab ▸ Nat.minFac_dvd _
    exact Nat.Prime.one_lt hp |>.ne' (Nat.eq_one_of_dvd_coprimes cop (Nat.minFac_dvd _) d2)
  exact (Set.infinite_of_injective_forall_mem inj mem) (q.primeFactors.finite_toSet)

#print axioms delay
#print axioms silent
#print axioms digit_free_contact
#print axioms fresh_needs_starts
#print axioms no_finite_content
#print axioms no_digit_alphabet
end S4
