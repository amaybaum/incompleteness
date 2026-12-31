import Std
/-!
Two independent Bernoulli counts. The test here is
a rational score in [-1,1]. No assumptions of regularity,
monotonicity, or symmetry on the score as a function of both counts.
The probability model reducing program sequences to these counts is
specified in the accompanying argument.
-/
namespace ProgramCounts

abbrev Score := Nat → Nat → Rat

def step (p : Rat) (f : Score) : Score := fun i j =>
  (1-p)*(1-p)*f i j + p*(1-p)*(f (i+1) j + f i (j+1)) + p*p*f (i+1) (j+1)

def avg (p : Rat) : Nat → Score → Rat
  | 0, f => f 0 0
  | n+1, f => avg p n (step p f)

/-- Difference of the two ways of adding one unpaired Bernoulli trial. -/
def extra (p : Rat) (f : Score) : Score := fun i j =>
  p * (f i (j+1) - f (i+1) j)
def delta : Score := fun i j => (j : Rat) - (i : Rat)
def timesD (f : Score) : Score := fun i j => delta i j * f i j

variable (p : Rat)

private theorem linear (n : Nat) (a b : Rat) (f g : Score) :
    avg p n (fun i j => a*f i j + b*g i j) = a*avg p n f + b*avg p n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih =>
    simp only [avg]
    rw [← ih]
    congr 1
    funext i j
    simp only [step]
    grind

private theorem translate (n : Nat) (a b : Rat) (f : Score) :
    avg p n (fun i j => a*f i j + b) = a*avg p n f + b := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    simp only [avg]
    rw [← ih]
    congr 1
    funext i j
    simp only [step]
    grind

private theorem extra_step (f : Score) :
    step p (extra p f) = extra p (step p f) := by
  funext i j
  simp only [step, extra]
  grind

private theorem delta_step (f : Score) :
    step p (timesD f) =
      fun i j => 1 * timesD (step p f) i j + (1-p) * extra p f i j := by
  funext i j
  simp only [step, timesD, extra, delta]
  grind

/-- Discrete integration by parts for arbitrary scores on the two counts. -/
theorem count_identity (n : Nat) (f : Score) :
    avg p (n+1) (timesD f) = ((n : Rat)+1)*(1-p)*avg p n (extra p f) := by
  induction n generalizing f with
  | zero =>
    change avg p 0 (step p (timesD f)) = _
    rw [delta_step, linear]
    simp [avg, timesD, delta] <;> grind
  | succ n ih =>
    change avg p (n+1) (step p (timesD f)) = _
    rw [delta_step, linear, ih]
    have eq : avg p (n+1) (extra p f) = avg p n (extra p (step p f)) := by
      change avg p n (step p (extra p f)) = _
      rw [extra_step]
    rw [eq]
    grind

theorem second_moment (n : Nat) :
    avg p n (fun i j => delta i j * delta i j) = 2*(n : Rat)*p*(1-p) := by
  induction n with
  | zero => simp [avg, delta] <;> grind
  | succ n ih =>
    let d2 : Score := fun i j => delta i j * delta i j
    have h : step p d2 = fun i j => 1*d2 i j + 2*p*(1-p) := by
      funext i j
      simp only [step, d2, delta]
      grind
    change avg p n (step p d2) = _
    rw [h, translate]
    change avg p n d2 = _ at ih
    rw [ih]
    grind

private theorem monotone (hp : 0 ≤ p) (hp' : p ≤ 1) (n : Nat) (f g : Score)
    (h : ∀ i j, f i j ≤ g i j) : avg p n f ≤ avg p n g := by
  induction n generalizing f g with
  | zero => exact h 0 0
  | succ n ih =>
    simp only [avg]
    apply ih
    intro i j
    have hq : 0 ≤ 1-p := by grind
    have u := Rat.mul_le_mul_of_nonneg_left (h i j) (Rat.mul_nonneg hq hq)
    have v := Rat.mul_le_mul_of_nonneg_left (h (i+1) (j+1)) (Rat.mul_nonneg hp hp)
    have e : f (i+1) j + f i (j+1) ≤ g (i+1) j + g i (j+1) := by
      have := h (i+1) j
      have := h i (j+1)
      grind
    have w := Rat.mul_le_mul_of_nonneg_left e (Rat.mul_nonneg hp hq)
    unfold step
    grind

private theorem sq (a : Rat) : 0 ≤ a*a := by
  rcases Rat.le_total (a := 0) (b := a) with h | h
  · exact Rat.mul_nonneg h h
  · have hm : 0 ≤ -a := by grind
    have := Rat.mul_nonneg hm hm
    grind

private theorem pointwise (d t z : Rat) (hz : -1 ≤ z ∧ z ≤ 1) :
    (2*t)*(d*z) + 0 ≤ 1*(d*d) + t*t := by
  rcases Rat.le_total (a := 0) (b := t*d) with h | h
  · have := Rat.mul_le_mul_of_nonneg_left hz.2 h
    have := sq (d-t)
    grind
  · have hm : 0 ≤ -(t*d) := by grind
    have := Rat.mul_le_mul_of_nonneg_left hz.1 hm
    have := sq (d+t)
    grind

/-- With m=n+1, q=1-p, and a [-1,1] score, (m q times its
    mean gap)^2 is at most 2 m p q. For a [0,1] binary response
    rescale to twice the response minus one, halving the gap back. -/
theorem program_bound (hp : 0 ≤ p) (hp' : p ≤ 1) (n : Nat) (f : Score)
    (hf : ∀ i j, -1 ≤ f i j ∧ f i j ≤ 1) :
    let t := ((n : Rat)+1)*(1-p)*avg p n (extra p f)
    t*t ≤ 2*((n : Rat)+1)*p*(1-p) := by
  intro t
  have h := monotone p hp hp' (n+1)
    (fun i j => (2*t)*timesD f i j + 0)
    (fun i j => 1*(delta i j * delta i j) + t*t)
    (fun i j => pointwise (delta i j) t (f i j) (hf i j))
  rw [translate p (n+1) (2*t) 0 (timesD f),
      translate p (n+1) 1 (t*t) (fun i j => delta i j * delta i j),
      count_identity, second_moment] at h
  change 2*t*t + 0 ≤ 1*(2*((↑(n+1) : Rat))*p*(1-p)) + t*t at h
  grind

#print axioms count_identity
#print axioms second_moment
#print axioms program_bound
end ProgramCounts
