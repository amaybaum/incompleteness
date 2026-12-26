import Std

/-!
Five-setting signed cuts.  The finite check has two independent parts.
Compress a cut to the two multiplicities of Alice signs and minimize Bob's
columns.  Separately exhibit a pair of cuts attaining each claimed bound.
The second half lifts the inequality to arbitrary integer marginal sums.
-/

namespace SignCut

inductive Label where | a | b | c | d | e deriving DecidableEq
open Label

abbrev Five (α : Type) := Label → α

def vec {α : Type} (x y z u v : α) : Five α
  | a => x
  | b => y
  | c => z
  | d => u
  | e => v

def total (f : Five Int) : Int := f a + f b + f c + f d + f e

theorem total_add (f g : Five Int) :
    total (fun i => f i + g i) = total f + total g := by
  simp only [total]
  omega

theorem total_sub (f g : Five Int) :
    total (fun i => f i - g i) = total f - total g := by
  simp only [total]
  omega

theorem total_const (q : Int) : total (fun _ => q) = 5*q := by
  simp only [total]
  omega

theorem total_mul (q : Int) (f : Five Int) :
    total (fun i => q * f i) = q * total f := by
  simp only [total, Int.mul_add]

theorem total_mono {f g : Five Int} (h : ∀ i, f i ≤ g i) : total f ≤ total g := by
  simp only [total]
  exact Int.add_le_add (Int.add_le_add (Int.add_le_add (Int.add_le_add
    (h a) (h b)) (h c)) (h d)) (h e)

theorem replace_one (f g : Five Int) (j : Label) :
    total (fun i => if i = j then g i else f i) = total f + g j - f j := by
  cases j <;> simp [total] <;> omega

def mag (x : Int) := if 0 ≤ x then x else -x

def dist (x y : Int) := mag (x-y)

def bias (x : Five Int) := total (fun i => mag (x i))

def entry (i j : Label) (x y : Int) :=
  if i = j then 8 * dist x (-y) else 5 * dist x y

def cost (x y : Five Int) := total fun j => total fun i => entry i j (x i) (y j)

inductive Tri where | pos | neg | zero
open Tri

def code : Tri → Int
  | pos => 1
  | neg => -1
  | zero => 0

def hitP : Tri → Int
  | pos => 1
  | _ => 0

def hitN : Tri → Int
  | neg => 1
  | _ => 0

def positives (x : Five Tri) := total (fun i => hitP (x i))
def negatives (x : Five Tri) := total (fun i => hitN (x i))
def encode (x : Five Tri) := fun i => code (x i)

def byCount (p n : Int) (f : Tri → Int) := p*f pos + n*f neg + (5-p-n)*f zero

theorem count_identity (f : Tri → Int) (t : Tri) :
    f t = hitP t * f pos + hitN t * f neg + (1-hitP t-hitN t)*f zero := by
  cases t <;> simp [hitP, hitN]

theorem count_total (x : Five Tri) (f : Tri → Int) :
    total (fun i => f (x i)) = byCount (positives x) (negatives x) f := by
  have he : (fun i => f (x i)) =
      (fun i => hitP (x i) * f pos + hitN (x i) * f neg +
        (1-hitP (x i)-hitN (x i))*f zero) := funext fun i => count_identity f (x i)
  rw [he]
  simp only [byCount, positives, negatives, total, Int.add_mul, Int.sub_mul,
    Int.one_mul, show (5 : Int) = 1+1+1+1+1 by decide]
  omega

theorem valid_counts (x : Five Tri) :
    0 ≤ positives x ∧ 0 ≤ negatives x ∧ positives x + negatives x ≤ 5 := by
  have z (t : Tri) : 0 ≤ hitP t ∧ 0 ≤ hitN t ∧ hitP t + hitN t ≤ 1 := by
    cases t <;> decide
  have ha := z (x a)
  have hb := z (x b)
  have hc := z (x c)
  have hd := z (x d)
  have he := z (x e)
  simp only [positives, negatives, total]
  omega

theorem weight_identity (x : Five Tri) :
    bias (encode x) = positives x + negatives x := by
  have h (t : Tri) : mag (code t) = hitP t + hitN t := by cases t <;> decide
  simp only [bias, encode, h, total_add, positives, negatives]

def column (p n : Int) (s t : Tri) :=
  byCount p n (fun r => 5 * dist (code r) (code t)) +
    8 * dist (code s) (-code t) - 5 * dist (code s) (code t)

theorem column_exact (x : Five Tri) (j : Label) (t : Tri) :
    total (fun i => entry i j (encode x i) (code t)) =
      column (positives x) (negatives x) (x j) t := by
  unfold column
  rw [← count_total]
  exact replace_one (fun i => 5 * dist (encode x i) (code t))
    (fun i => 8 * dist (encode x i) (-code t)) j

def cheapest (p n : Int) (s : Tri) :=
  min (column p n s pos) (min (column p n s neg) (column p n s zero))

theorem cheapest_le (p n : Int) (s t : Tri) : cheapest p n s ≤ column p n s t := by
  cases t <;> unfold cheapest <;> omega

def leastCost (k : Int) : Int :=
  if k = 0 then 0 else if k = 1 then 28 else if k = 2 then 56
  else if k = 3 then 76 else 80

def compressed (p n : Int) := byCount p n (cheapest p n)

theorem compressed_check :
    ∀ u v : Fin 6, u.val + v.val ≤ 5 →
      let p : Int := u.val
      let n : Int := v.val
      16 * (p+n) ≤ leastCost (p+n) ∧ leastCost (p+n) ≤ compressed p n := by
  decide

theorem compressed_bound (p n : Int) (hp : 0 ≤ p) (hn : 0 ≤ n) (hs : p+n ≤ 5) :
    16*(p+n) ≤ leastCost (p+n) ∧ leastCost (p+n) ≤ compressed p n := by
  have h := compressed_check ⟨p.toNat, by omega⟩ ⟨n.toNat, by omega⟩ (by simp; omega)
  simpa only [Int.toNat_of_nonneg hp, Int.toNat_of_nonneg hn] using h

theorem cut_bound (x y : Five Tri) :
    16 * bias (encode x) ≤ leastCost (bias (encode x)) ∧
    leastCost (bias (encode x)) ≤ cost (encode x) (encode y) := by
  rw [weight_identity]
  obtain ⟨hp, hn, hs⟩ := valid_counts x
  obtain ⟨hl, hu⟩ := compressed_bound _ _ hp hn hs
  refine ⟨hl, Int.le_trans hu ?_⟩
  unfold compressed
  rw [← count_total]
  apply total_mono
  intro j
  rw [show encode y j = code (y j) from rfl, column_exact]
  exact cheapest_le _ _ _ _

def witnessAlice (k : Fin 6) : Five Tri :=
  match k.val with
  | 0 => vec zero zero zero zero zero
  | 1 => vec pos zero zero zero zero
  | 2 => vec pos pos zero zero zero
  | 3 => vec pos pos neg zero zero
  | 4 => vec pos pos neg neg zero
  | _ => vec pos pos pos pos pos

def witnessBob (k : Fin 6) : Five Tri :=
  match k.val with
  | 3 => vec zero zero pos zero zero
  | 4 => vec neg neg pos pos zero
  | 5 => vec pos pos pos pos pos
  | _ => vec zero zero zero zero zero

theorem attain :
    ∀ k : Fin 6, bias (encode (witnessAlice k)) = k.val ∧
      cost (encode (witnessAlice k)) (encode (witnessBob k)) = leastCost k.val := by
  decide

/-!
Subtract the first signed unit from every coordinate. Both the original
distance and its signed version split additively, including at zero.
This proves the cut lift without having to count an a priori number of levels.
-/

def first (t : Int) := if 0 < t then pos else if t < 0 then neg else zero
def rest (t : Int) := t - code (first t)

theorem first_cases (t : Int) :
    (t < 0 ∧ code (first t) = -1) ∨ (t = 0 ∧ code (first t) = 0) ∨
    (0 < t ∧ code (first t) = 1) := by
  unfold first
  split
  · exact Or.inr (Or.inr ⟨by assumption, rfl⟩)
  · split
    · exact Or.inl ⟨by assumption, rfl⟩
    · exact Or.inr (Or.inl ⟨by omega, rfl⟩)

theorem mag_cases (t : Int) : (0 ≤ t ∧ mag t = t) ∨ (t < 0 ∧ mag t = -t) := by
  unfold mag
  split <;> omega

theorem first_neg (t : Int) : code (first (-t)) = - code (first t) := by
  have hp := first_cases t
  have hn := first_cases (-t)
  omega

theorem rest_neg (t : Int) : rest (-t) = - rest t := by
  simp only [rest, first_neg]
  omega

theorem distance_split (x y : Int) :
    dist x y = dist (code (first x)) (code (first y)) + dist (rest x) (rest y) := by
  have hx := first_cases x
  have hy := first_cases y
  have hd := mag_cases (x-y)
  have hf := mag_cases (code (first x) - code (first y))
  have hr := mag_cases (rest x - rest y)
  simp only [dist, rest] at hr ⊢
  omega

theorem step_cost (x y : Five Int) :
    cost x y = cost (encode (first ∘ x)) (encode (first ∘ y)) +
      cost (rest ∘ x) (rest ∘ y) := by
  have he (i j : Label) : entry i j (x i) (y j) =
      entry i j (code (first (x i))) (code (first (y j))) +
      entry i j (rest (x i)) (rest (y j)) := by
    simp only [entry]
    split
    · rw [distance_split (x i) (-(y j)), first_neg, rest_neg, Int.mul_add]
    · rw [distance_split (x i) (y j), Int.mul_add]
  simp only [cost, he, total_add, encode, Function.comp_apply]

theorem step_bias (x : Five Int) :
    bias x = bias (encode (first ∘ x)) + bias (rest ∘ x) := by
  have hm (z : Int) : mag z = mag (code (first z)) + mag (rest z) := by
    have hz := distance_split z 0
    have hf : code (first 0) = 0 := rfl
    have hr : rest 0 = 0 := rfl
    simpa only [hf, hr, dist, Int.sub_zero] using hz
  unfold bias
  rw [← total_add]
  exact congrArg total (funext fun i => hm (x i))

theorem step_bound (z : Int) (n : Nat) (h : mag z ≤ (n: Int)+1) :
    mag (rest z) ≤ n := by
  have hf := first_cases z
  have hz := mag_cases z
  have hr := mag_cases (rest z)
  simp only [rest] at hr ⊢
  omega

theorem integer_bound (x y : Five Int) (n : Nat) (hx : ∀ i, mag (x i) ≤ n)
    (hy : ∀ j, mag (y j) ≤ n) : 16 * bias x ≤ cost x y := by
  induction n generalizing x y with
  | zero =>
    have zeroes (u : Five Int) (h : ∀ i, mag (u i) ≤ (↑(0:Nat) : Int)) :
        u = (fun _ => 0) := by
      funext i
      have hi := h i
      unfold mag at hi
      split at hi <;> omega
    rw [zeroes x hx, zeroes y hy]
    decide
  | succ n ih =>
    have h := cut_bound (first ∘ x) (first ∘ y)
    have hr := ih (rest ∘ x) (rest ∘ y)
      (fun i => step_bound (x i) n (hx i)) (fun j => step_bound (y j) n (hy j))
    rw [step_cost, step_bias]
    omega

#check cut_bound
#check attain
#check integer_bound
#print axioms cut_bound
#print axioms attain
#print axioms integer_bound
end SignCut
