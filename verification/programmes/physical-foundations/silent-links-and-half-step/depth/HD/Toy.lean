import Mathlib
/-!
Additive capacity as a consequence of a local law (Mathlib).  World T: each carrier holds two digits x, z; y = x + z.
A question reads one sum of digits and, by an unknown even push digit, turns the partner digits.  For any number n of carriers and ANY starting
contents, at most 2^n preparations can be told apart with certainty by one test.
-/
namespace Toy
variable {V : Type} [AddCommGroup V] [Fintype V] [DecidableEq V]
/-- mean of φ(record) when the questions us are asked at contents w: the answer to u is ω u w, then w is shifted by u with chance 1/2 -/
def mean (ω : V → V → ZMod 2) : List V → (List (ZMod 2) → ℚ) → V → ℚ
  | [], φ, _ => φ []
  | u :: us, φ, w => (mean ω us (fun r => φ (ω u w :: r)) w + mean ω us (fun r => φ (ω u w :: r)) (w + u)) / 2
/-- the record r can come -/
def Can (ω : V → V → ZMod 2) : List V → V → List (ZMod 2) → Prop
  | [], _, r => r = []
  | u :: us, w, r => ∃ r', r = ω u w :: r' ∧ (Can ω us w r' ∨ Can ω us (w + u) r')
variable {ω : V → V → ZMod 2}
theorem mean_one : ∀ (us : List V) (φ : List (ZMod 2) → ℚ) (w : V), (∀ r, Can ω us w r → φ r = 1) → mean ω us φ w = 1
  | [], φ, w, h => h _ rfl
  | u :: us, φ, w, h => by
    simp only [mean]
    rw [mean_one us _ w (fun r hr => h _ ⟨r, rfl, .inl hr⟩), mean_one us _ (w + u) (fun r hr => h _ ⟨r, rfl, .inr hr⟩)]; norm_num
theorem mean_nonneg : ∀ (us : List V) (φ : List (ZMod 2) → ℚ) (w : V), (∀ r, 0 ≤ φ r) → 0 ≤ mean ω us φ w
  | [], φ, w, h => h _
  | u :: us, φ, w, h => by
    have a := mean_nonneg us (fun r => φ (ω u w :: r)) w (fun r => h _)
    have b := mean_nonneg us (fun r => φ (ω u w :: r)) (w + u) (fun r => h _)
    simp only [mean]; linarith
theorem mean_le : ∀ (us : List V) (φ : List (ZMod 2) → ℚ) (w : V), (∀ r, φ r ≤ 1) → mean ω us φ w ≤ 1
  | [], φ, w, h => h _
  | u :: us, φ, w, h => by
    have a := mean_le us (fun r => φ (ω u w :: r)) w (fun r => h _)
    have b := mean_le us (fun r => φ (ω u w :: r)) (w + u) (fun r => h _)
    simp only [mean]; linarith
theorem mean_sum {I : Type} (s : Finset I) : ∀ (us : List V) (φ : I → List (ZMod 2) → ℚ) (w : V),
    mean ω us (fun r => ∑ i ∈ s, φ i r) w = ∑ i ∈ s, mean ω us (φ i) w
  | [], φ, w => rfl
  | u :: us, φ, w => by
    simp only [mean]
    rw [mean_sum s us (fun i r => φ i (ω u w :: r)) w, mean_sum s us (fun i r => φ i (ω u w :: r)) (w + u), ← Finset.sum_add_distrib, Finset.sum_div]
/-- **What a test cannot see.** For each test there are at least c shifts of the contents that change the chance of no record. -/
theorem unseen (two : ∀ v : V, v + v = 0) (add : ∀ u v w, ω u (v + w) = ω u v + ω u w) (sym : ∀ u v, ω u v = ω v u) (self : ∀ u, ω u u = 0)
    (L0 : Finset V) (cl0 : ∀ a ∈ L0, ∀ b ∈ L0, a + b ∈ L0) (is0 : ∀ a ∈ L0, ∀ b ∈ L0, ω a b = 0) :
    ∀ us : List V, ∃ L : Finset V, L0.card ≤ L.card ∧ (∀ a ∈ L, ∀ b ∈ L, a + b ∈ L) ∧ (∀ a ∈ L, ∀ b ∈ L, ω a b = 0) ∧
      ∀ φ w, ∀ l ∈ L, mean ω us φ (w + l) = mean ω us φ w
  | [] => ⟨L0, le_rfl, cl0, is0, fun _ _ _ _ => rfl⟩
  | u :: us => by
    obtain ⟨L, hc, cl, is, inv⟩ := unseen two add sym self L0 cl0 is0 us
    have swp : ∀ a b c : V, a + b + (c + b) = a + c := fun a b c => by
      rw [add_add_add_comm, two, add_zero]
    let L' : Finset V := Finset.univ.filter fun v => (v ∈ L ∧ ω u v = 0) ∨ (v + u ∈ L ∧ ω u v = 0)
    have mem : ∀ v, v ∈ L' ↔ (v ∈ L ∧ ω u v = 0) ∨ (v + u ∈ L ∧ ω u v = 0) := fun v => by simp [L']
    have ou : ∀ v, ω u v = 0 → ω u (v + u) = 0 := fun v h => by rw [add, h, self, add_zero]
    refine ⟨L', ?_, ?_, ?_, ?_⟩
    · refine hc.trans ?_
      by_cases hu : u ∈ L
      · exact Finset.card_le_card fun l hl => (mem l).2 (.inl ⟨hl, is u hu l hl⟩)
      by_cases h0 : ∃ l0 ∈ L, ω u l0 ≠ 0
      · obtain ⟨l0, m0, n0⟩ := h0
        have one : ∀ x : ZMod 2, x ≠ 0 → x = 1 := by decide
        refine Finset.card_le_card_of_injOn (fun l => if ω u l = 0 then l else l + l0 + u) ?_ ?_
        · intro l hl
          rw [Finset.mem_coe] at hl ⊢
          dsimp only
          split
          · rename_i h; exact (mem l).2 (.inl ⟨hl, h⟩)
          · rename_i h
            have z : ω u (l + l0) = 0 := by rw [add, one _ h, one _ n0]; decide
            exact (mem _).2 (.inr ⟨by rw [add_assoc, two, add_zero]; exact cl _ hl _ m0, ou _ z⟩)
        · intro a ha b hb e
          rw [Finset.mem_coe] at ha hb
          have bad : ∀ a b, a ∈ L → b ∈ L → a ≠ b + l0 + u := by
            intro a b ha hb e; apply hu
            have : u = a + (b + l0) := by rw [e, add_comm (b + l0) u, add_assoc, two, add_zero]
            rw [this]; exact cl _ ha _ (cl _ hb _ m0)
          dsimp only at e
          split at e <;> split at e
          · exact e
          · exact absurd e (bad _ _ ha hb)
          · exact absurd e.symm (bad _ _ hb ha)
          · exact add_right_cancel (add_right_cancel e)
      · push Not at h0
        exact Finset.card_le_card fun l hl => (mem l).2 (.inl ⟨hl, h0 l hl⟩)
    · intro a ha b hb
      have z : ω u (a + b) = 0 := by
        rw [add]; rcases (mem a).1 ha with h | h <;> rcases (mem b).1 hb with k | k <;> rw [h.2, k.2, add_zero]
      rcases (mem a).1 ha with h | h <;> rcases (mem b).1 hb with k | k
      · exact (mem _).2 (.inl ⟨cl _ h.1 _ k.1, z⟩)
      · exact (mem _).2 (.inr ⟨by rw [add_assoc]; exact cl _ h.1 _ k.1, z⟩)
      · exact (mem _).2 (.inr ⟨by rw [add_right_comm]; exact cl _ h.1 _ k.1, z⟩)
      · refine (mem _).2 (.inl ⟨?_, z⟩); rw [← swp a u b]; exact cl _ h.1 _ k.1
    · -- isotropy
      have red : ∀ a ∈ L', ∃ a' ∈ L, ω u a' = 0 ∧ (a = a' ∨ a = a' + u) := by
        intro a ha; rcases (mem a).1 ha with h | h
        · exact ⟨a, h.1, h.2, .inl rfl⟩
        · exact ⟨a + u, h.1, ou _ h.2, .inr (by rw [add_assoc, two, add_zero])⟩
      intro a ha b hb
      obtain ⟨a', a1, a2, a3⟩ := red a ha; obtain ⟨b', b1, b2, b3⟩ := red b hb
      have base := is _ a1 _ b1
      have au : ω a' u = 0 := by rw [sym]; exact a2
      have g : ω a b' = 0 := by
        rcases a3 with rfl | rfl
        · exact base
        · rw [sym, add, sym b' a', base, sym b' u, b2, add_zero]
      have g' : ω a u = 0 := by
        rcases a3 with rfl | rfl
        · exact au
        · rw [sym, add, a2, self, add_zero]
      rcases b3 with rfl | rfl
      · exact g
      · rw [add, g, g', add_zero]
    · intro φ w l hl
      have oz : ω u l = 0 := by rcases (mem l).1 hl with h | h <;> exact h.2
      have e : ω u (w + l) = ω u w := by rw [add, oz, add_zero]
      simp only [mean, e]
      rcases (mem l).1 hl with h | h
      · rw [inv _ w l h.1, add_right_comm, inv _ (w + u) l h.1]
      · have e1 : w + l = (w + u) + (l + u) := by rw [swp]
        have e2 : w + l + u = w + (l + u) := add_assoc _ _ _
        rw [e2, inv _ w _ h.1, e1, inv _ (w + u) _ h.1, add_comm]
/-- preparations F i (contents) told apart by one test: |I| times c is at most the number of contents -/
theorem capacity (two : ∀ v : V, v + v = 0) (add : ∀ u v w, ω u (v + w) = ω u v + ω u w) (sym : ∀ u v, ω u v = ω v u) (self : ∀ u, ω u u = 0)
    (L0 : Finset V) (cl0 : ∀ a ∈ L0, ∀ b ∈ L0, a + b ∈ L0) (is0 : ∀ a ∈ L0, ∀ b ∈ L0, ω a b = 0)
    (us : List V) {I : Type} [Fintype I] (F : I → V) (told : ∀ i j r, Can ω us (F i) r → Can ω us (F j) r → i = j) :
    Fintype.card I * L0.card ≤ Fintype.card V := by
  classical
  obtain ⟨L, hc, _, _, inv⟩ := unseen two add sym self L0 cl0 is0 us
  let φ : I → List (ZMod 2) → ℚ := fun i r => if Can ω us (F i) r then 1 else 0
  have p0 : ∀ i r, 0 ≤ φ i r := fun i r => by simp only [φ]; split <;> norm_num
  have one : ∀ i, mean ω us (φ i) (F i) = 1 := fun i => mean_one us _ _ fun r hr => by simp [φ, hr]
  have big : ∀ i, (L.card : ℚ) ≤ ∑ w, mean ω us (φ i) w := by
    intro i
    calc (L.card : ℚ) = ∑ l ∈ L, mean ω us (φ i) (F i + l) := by
            rw [Finset.sum_congr rfl (fun l hl => (inv (φ i) (F i) l hl).trans (one i))]; simp
      _ = ∑ w ∈ L.map (addLeftEmbedding (F i)), mean ω us (φ i) w := by rw [Finset.sum_map]; rfl
      _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun w _ _ => mean_nonneg us _ w (p0 i)
  have small : ∀ w, ∑ i, mean ω us (φ i) w ≤ 1 := by
    intro w; rw [← mean_sum]
    refine mean_le us _ w fun r => ?_
    by_cases h : ∃ i, Can ω us (F i) r
    · obtain ⟨i, hi⟩ := h
      rw [Finset.sum_eq_single i (fun j _ hj => by simp only [φ]; rw [if_neg]; exact fun k => hj (told _ _ _ k hi)) (by simp)]
      simp [φ, hi]
    · push Not at h; simp [φ, h]
  have t : (Fintype.card I * L.card : ℚ) ≤ Fintype.card V := by
    calc (Fintype.card I * L.card : ℚ) = ∑ _i : I, (L.card : ℚ) := by simp
      _ ≤ ∑ i, ∑ w, mean ω us (φ i) w := Finset.sum_le_sum fun i _ => big i
      _ = ∑ w, ∑ i, mean ω us (φ i) w := Finset.sum_comm
      _ ≤ ∑ _w : V, (1 : ℚ) := Finset.sum_le_sum fun w _ => small w
      _ = _ := by simp
  have : Fintype.card I * L.card ≤ Fintype.card V := by exact_mod_cast t
  exact (Nat.mul_le_mul_left _ hc).trans this
/-- contents of n toy carriers: digits (x, z) on each; the question u reads the sum of u.2 x + u.1 z, so X = (0,1), Z = (1,0), Y = (1,1);
its push turns x by u.1 and z by u.2: exactly the digits it does not read -/
def form {n : ℕ} (u w : Fin n → ZMod 2 × ZMod 2) : ZMod 2 := ∑ i, ((u i).2 * (w i).1 + (u i).1 * (w i).2)
/-- **Additive capacity from the law of the toy world, every n, every start.** -/
theorem toy_capacity (n : ℕ) (us : List (Fin n → ZMod 2 × ZMod 2)) {I : Type} [Fintype I] (F : I → Fin n → ZMod 2 × ZMod 2)
    (told : ∀ i j r, Can form us (F i) r → Can form us (F j) r → i = j) : Fintype.card I ≤ 2 ^ n := by
  classical
  have h := capacity (ω := form) (fun v => by ext i <;> simp [CharTwo.add_self_eq_zero])
    (fun u v w => by simp only [form, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun i _ => by simp only [Pi.add_apply, Prod.fst_add, Prod.snd_add]; ring)
    (fun u v => Finset.sum_congr rfl fun i _ => by ring)
    (fun u => Finset.sum_eq_zero fun i _ => by rw [mul_comm, CharTwo.add_self_eq_zero])
    (Finset.univ.image fun f : Fin n → ZMod 2 => fun i => (f i, 0))
    (by simp only [Finset.mem_image, Finset.mem_univ, true_and]; rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩; exact ⟨f + g, by ext i <;> simp⟩)
    (by simp only [Finset.mem_image, Finset.mem_univ, true_and]; rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩; simp [form]) us F told
  rw [Finset.card_image_of_injective _ (fun f g e => funext fun i => congrArg Prod.fst (congrFun e i))] at h
  have c1 : (Finset.univ : Finset (Fin n → ZMod 2)).card = 2 ^ n := by simp [ZMod.card]
  have c2 : Fintype.card (Fin n → ZMod 2 × ZMod 2) = 2 ^ n * 2 ^ n := by simp [ZMod.card, ← mul_pow]
  rw [c1, c2] at h
  exact Nat.le_of_mul_le_mul_right h (by positivity)
#print axioms toy_capacity
end Toy
