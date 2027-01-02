import Std

namespace IV

open Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]
variable {X : Type}

-- An array of classical masses and a conditional rejection probability.
def loss (xs : List X) (p f : X → R) : R :=
  (xs.map (fun i => p i * f i)).sum

theorem dominated (xs : List X) (p q f : X → R) (c : R)
    (hf : ∀ i ∈ xs, 0 ≤ f i)
    (hq : ∀ i ∈ xs, q i ≤ c * p i) :
    loss xs q f ≤ c * loss xs p f := by
  induction xs with
  | nil => simp [loss] <;> grind
  | cons i is ih =>
    have h := ih (by grind) (by grind)
    have hi := OrderedRing.mul_le_mul_of_nonneg_right (hq i (by simp)) (hf i (by simp))
    simp [loss] at h ⊢
    grind

theorem zero_transfer (xs : List X) (p q f : X → R)
    (hp : ∀ i ∈ xs, 0 ≤ p i)
    (hf : ∀ i ∈ xs, 0 ≤ f i)
    (hs : ∀ i ∈ xs, p i = 0 → q i = 0)
    (h : loss xs p f = 0) :
    loss xs q f = 0 := by
  have nn (ys : List X) (a : ∀ i ∈ ys, 0 ≤ p i) (b : ∀ i ∈ ys, 0 ≤ f i) :
      0 ≤ loss ys p f := by
    induction ys with
    | nil => simp [loss] <;> grind
    | cons i is ih =>
      have hn := ih (by grind) (by grind)
      have hi := OrderedRing.mul_nonneg (a i (by simp)) (b i (by simp))
      simp [loss] at hn ⊢
      grind
  induction xs with
  | nil => simp [loss] <;> grind
  | cons i is ih =>
    have htail := nn is (by grind) (by grind)
    have hi := OrderedRing.mul_nonneg (hp i (by simp)) (hf i (by simp))
    have split : p i * f i = 0 ∧ loss is p f = 0 := by
      simp [loss] at htail h ⊢
      grind
    have hq := ih (by grind) (by grind) (by grind) split.2
    have qi : q i * f i = 0 := by
      by_cases k : p i = 0
      · have := hs i (by simp) k; grind
      · have u : 0 < p i := by have := hp i (by simp); grind
        have v : f i = 0 := by
          by_cases hf0 : f i = 0
          · exact hf0
          have w : 0 < f i := by have := hf i (by simp); grind
          have := OrderedRing.mul_pos u w
          grind
        grind
    simp [loss] at hq ⊢
    grind

theorem antichain {A : Type} (xs : List X) (p f : A → X → R)
    (hp : ∀ a i, 0 ≤ p a i) (hf : ∀ a i, 0 ≤ f a i)
    (sharp : ∀ a b, loss xs (p b) (f a) = 0 ↔ b = a)
    (a b : A) (ne : b ≠ a) :
    ¬ (∀ i ∈ xs, p a i = 0 → p b i = 0) := by
  intro hs
  exact ne ((sharp a b).mp (zero_transfer xs _ _ _ (fun i _ => hp a i)
    (fun i _ => hf a i) hs ((sharp a a).mpr rfl)))

#print axioms IV.dominated
#print axioms IV.antichain
end IV

namespace IV

open Lean.Grind
variable {R : Type} [CommRing R]

-- Arbitrary unconditional binary-port tests, with preparations indexed by a free type.
def bin {A : Type} (t : A → R) (f : Bool → R) (a : A) : R :=
  (1-t a)*f false + t a*f true

theorem noMinor {A : Type} (t : A → R) (p j : Bool → R) (a b c : A) :
    (bin t p b - bin t p a)*(bin t j c - bin t j a) -
    (bin t p c - bin t p a)*(bin t j b - bin t j a) = 0 := by
  unfold bin
  grind
#print axioms IV.noMinor
end IV

namespace IV
open Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

-- n designates a finite patch. The chosen witness for each sharp point a
-- is some observable partial rejection, not necessarily the whole test.
private theorem encoded_witnesses {A X : Type}
    (patch : Nat → List X) (p : Nat → A → X → R)
    (index : A → Nat) (reject : A → X → R) (encode : A → Nat)
    (hp : ∀ n a i, 0 ≤ p n a i)
    (hf : ∀ a i, 0 ≤ reject a i)
    (code : ∀ a b, encode a = encode b →
      index a = index b ∧
      ∀ i ∈ patch (index a), reject b i = 0 → reject a i = 0)
    (strict : ∀ a b,
      loss (patch (index a)) (p (index a) b) (reject a) = 0 ↔ b = a) :
    ∀ a b, encode a = encode b → a = b := by
  intro a b eq
  obtain ⟨hi, hz⟩ := code a b eq
  have hb := (strict b b).mpr rfl
  rw [← hi] at hb
  have hcomm (f g : X → R) : loss (patch (index a)) f g = loss (patch (index a)) g f := by
    have e : (fun i => f i * g i) = (fun i => g i * f i) := by funext i; grind
    unfold loss
    rw [e]
  rw [hcomm] at hb
  have h := zero_transfer (patch (index a)) (reject b) (reject a) (p (index a) b)
    (fun i _ => hf b i) (fun i _ => hp (index a) b i) hz hb
  rw [hcomm] at h
  exact ((strict a b).mp h).symm



private def pack : Nat → Nat → Nat
  | 0, k => 2*k
  | n+1, k => 2 * pack n k + 1

private theorem unpack {m n i j : Nat} (h : pack m i = pack n j) :
    m = n ∧ i = j := by
  induction m generalizing n with
  | zero => cases n <;> simp only [pack] at h <;> omega
  | succ m ih =>
    cases n with
    | zero => simp only [pack] at h; omega
    | succ n =>
      simp only [pack] at h
      have e := ih (n := n) (by omega)
      omega

private def bits : List Bool → Nat
  | [] => 1
  | b::bs => 2 * bits bs + b.toNat

private theorem unbits {l r : List Bool} (h : bits l = bits r) : l = r := by
  have pos (s : List Bool) : 1 ≤ bits s := by
    induction s with
    | nil => decide
    | cons b s ih => simp only [bits]; omega
  induction l generalizing r with
  | nil =>
    cases r with
    | nil => rfl
    | cons b s => have := pos s; simp only [bits] at h; omega
  | cons a t ih =>
    cases r with
    | nil => have := pos t; simp only [bits] at h; omega
    | cons b s =>
      cases a <;> cases b <;> simp [bits] at h <;> try omega
      all_goals rw [ih (r := s) (by omega)]

theorem countable_witnesses {A X : Type}
    (patch : Nat → List X) (p : Nat → A → X → R)
    (index : A → Nat) (reject : A → X → R)
    (hp : ∀ n a i, 0 ≤ p n a i)
    (hf : ∀ a i, 0 ≤ reject a i)
    (strict : ∀ a b,
      loss (patch (index a)) (p (index a) b) (reject a) = 0 ↔ b = a) :
    ∃ enc : A → Nat, ∀ a b, enc a = enc b → a = b := by
  classical
  let raw (a : A) := (patch (index a)).map (fun i => decide (reject a i = 0))
  let enc (a : A) := pack (index a) (bits (raw a))
  refine ⟨enc, encoded_witnesses patch p index reject enc hp hf ?_ strict⟩
  intro a b eq
  have pair := unpack (show pack (index a) (bits (raw a)) = pack (index b) (bits (raw b)) from eq)
  refine ⟨pair.1, ?_⟩
  have h := unbits pair.2
  unfold raw at h
  rw [← pair.1] at h
  intro i hi zero
  have e := List.map_inj_left.mp h i hi
  simpa [zero] using e
#print axioms IV.countable_witnesses

-- Index a subfamily of sharp states by infinite Boolean streams.
-- Its opposites can be arbitrary other states, not necessarily in that subfamily.
abbrev StreamBit := Nat → Bool

private theorem noEmbedding (enc : StreamBit → Nat)
    (inj : ∀ a b, enc a = enc b → a = b) : False := by
  classical
  let dec (n : Nat) : StreamBit :=
    if h : ∃ a, enc a = n then Classical.choose h else fun _ => false
  have inv (a : StreamBit) : dec (enc a) = a := by
    have h : ∃ b, enc b = enc a := ⟨a,rfl⟩
    unfold dec
    rw [dif_pos h]
    exact inj _ _ (Classical.choose_spec h)
  let d : StreamBit := fun n => !(dec n n)
  have hd : d (enc d) = !(dec (enc d) (enc d)) := rfl
  rw [inv] at hd
  cases h : d (enc d) <;> simp [h] at hd

-- In the midpoint identity below, w is twice the strictly positive
-- weight of the opposite and v the nonnegative remaining contribution.
theorem noStreamFamily {X : Type}
    (patch : Nat → List X) (p : Nat → StreamBit → X → R)
    (idx : StreamBit → Nat) (f : StreamBit → X → R) (opposite : StreamBit → R)
    (hp : ∀ n a i, 0 ≤ p n a i)
    (hf : ∀ a i, 0 ≤ f a i)
    (self : ∀ a, loss (patch (idx a)) (p (idx a) a) (f a) = 0)
    (pos : ∀ a, 0 < opposite a)
    (mid : ∀ a b, b ≠ a → ∃ w v : R, 0 < w ∧ 0 ≤ v ∧
      loss (patch (idx a)) (p (idx a) a) (f a) +
      loss (patch (idx a)) (p (idx a) b) (f a) = w * opposite a + v) :
    False := by
  suffices strict : ∀ a b, loss (patch (idx a)) (p (idx a) b) (f a) = 0 ↔ b = a by
    obtain ⟨enc,inj⟩ := countable_witnesses patch p idx f hp hf strict
    exact noEmbedding enc inj
  intro a b
  by_cases e : b = a
  · subst b; simp [self]
  · obtain ⟨w,v,hw,hv,h⟩ := mid a b e
    have hprod := OrderedRing.mul_pos hw (pos a)
    rw [self] at h
    grind
#print axioms IV.noStreamFamily
end IV
