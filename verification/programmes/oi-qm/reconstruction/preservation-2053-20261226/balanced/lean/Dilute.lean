import Fluctuation
open Lean.Grind Std Lean.Grind.OrderedRing Forecast Five
namespace Batch
variable {R I J K : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- sample is the picker of the slot. a and b are the two conditional
-- means with its sign set, all other signs forgotten.
def tagSum (sample : FiniteAvg K R) (r : R) (t : K → J → R) (j : J) :=
  r * sample.E (fun k => t k j)

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem hidden (q : Avg J R) (sample : FiniteAvg K R) (r : R)
    (f : J → R) (t : K → J → R) (a b : K → R)
    (bridge : ∀ k, 2 * q.E (fun j => f j * t k j) = a k - b k) :
    2 * q.E (fun j => f j * tagSum sample r t j) = r * (sample.E a - sample.E b) := by
  have e : (fun j => f j * tagSum sample r t j) =
      (fun j => r * sample.E (fun k => f j * t k j)) := by
    funext j
    rw [sample.mul]
    unfold tagSum
    grind
  rw [e,q.mul,exchange sample q (fun k j => f j * t k j)]
  have h := congrArg sample.E (show (fun k => 2*q.E (fun j => f j * t k j)) =
       (fun k => a k - b k) from funext bridge)
  rw [sample.mul,sample.toAvg.sub] at h
  grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem second (q : Avg J R) (sample : FiniteAvg K R) (r : R) (t : K → J → R)
    (orth : ∀ k, (r*r)*sample.E (fun l => q.E (fun j => t k j * t l j)) = 1) :
    q.E (fun j => tagSum sample r t j * tagSum sample r t j) = 1 := by
  have e : (fun j => tagSum sample r t j * tagSum sample r t j) =
      (fun j => (r*r)*sample.E (fun k => sample.E (fun l => t k j * t l j))) := by
    funext j
    simp only [sample.mul]
    rw [show (fun k => t k j * sample.E (fun l => t l j)) =
        (fun k => sample.E (fun l => t l j) * t k j) by funext; grind]
    rw [sample.mul]
    unfold tagSum
    grind
  rw [e,q.mul,exchange sample q (fun k j => sample.E (fun l => t k j * t l j))]
  have h : ∀ k, (r*r) * q.E (fun j => sample.E (fun l => t k j * t l j)) = 1 := by
    intro k
    rw [exchange sample q (fun l j => t k j * t l j),orth]
  have a := congrArg sample.E (funext h)
  rw [sample.mul,sample.cst] at a
  exact a

-- No distribution over unperformed remote settings. Each j has its own
-- experiment and tags. The same centered score functions are used throughout.
theorem calibrated (p : Avg I R) (q : Ix → Avg J R)
    (sample : FiniteAvg K R) (r : R) (tag : Ix → K → J → R)
    (x : I → Ix → R) (readout : Ix → J → I)
    (a b : Ix → Ix → K → R) (t ε δ : R)
    (blank : ∀ i, p.E (fun s => x s i * x s i) ≤ 1+δ)
    (same : ∀ j (g : I → R), (q j).E (fun s => g (readout j s)) = p.E g)
    (orth : ∀ j k, (r*r)*sample.E (fun l => (q j).E (fun s => tag j k s * tag j l s)) = 1)
    (responseAt : ∀ j i k, 2*(q j).E (fun s => x (readout j s) i * tag j k s) =
        a j i k - b j i k)
    (diag : ∀ j, r * (sample.E (a j j) - sample.E (b j j)) ≤ -2*(t-ε))
    (off : ∀ j i, i ≠ j → 2*(t-ε) ≤ r * (sample.E (a j i) - sample.E (b j i))) :
    22*t ≤ 10 + 5*δ + 22*ε := by
  apply obstruction p q x (fun j s => x (readout j s)) (fun j => tagSum sample r (tag j)) t ε δ blank
  · intro j
    exact le_of_eq (same j (fun s => W (x s) j * W (x s) j))
  · intro j
    exact le_of_eq (second (q j) sample r (tag j) (orth j))
  · intro j
    have h := hidden (q j) sample r (fun s => x (readout j s) j) (tag j)
                  (a j j) (b j j) (responseAt j j)
    have h' := diag j
    grind
  · intro j i h
    have k := hidden (q j) sample r (fun s => x (readout j s) i) (tag j)
                  (a j i) (b j i) (responseAt j i)
    have l := off j i h
    grind
end Batch
