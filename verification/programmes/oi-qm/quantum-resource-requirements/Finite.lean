import Std

/- Adaptive decoding in a finite message alphabet.
   Lists of inputs may have multiplicities. No division or real approximation. -/
namespace FinitePrice

variable {X M : Type}

def total (xs : List X) (f : X → Nat) := (xs.map f).sum

@[simp] theorem empty (f : X → Nat) : total [] f = 0 := by simp [total]
@[simp] theorem next (x : X) (xs : List X) (f : X → Nat) :
    total (x :: xs) f = f x + total xs f := by simp [total]

theorem square (a b : Nat) : 2*a*b ≤ a*a + b*b := by
  rcases Nat.le_total a b with h | h
  · obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le h
    grind
  · obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le h
    grind

theorem center (xs : List X) (f : X → Nat) (u : Nat) :
    2*u*total xs f ≤ total xs (fun x => f x*f x) + xs.length*(u*u) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [next, List.length_cons, Nat.add_mul, Nat.mul_add, Nat.one_mul]
    have v := square u (f x)
    omega

theorem double (xs : List X) (f : X → Nat) (u : Nat)
    (hv : xs.length*u ≤ total xs f) :
    xs.length*(u*u) ≤ total xs (fun x => f x*f x) := by
  have a := Nat.le_trans (Nat.mul_le_mul_left (2*u) hv) (center xs f u)
  rw [show 2*u*(xs.length*u) = 2*(xs.length*(u*u)) by ac_rfl] at a
  omega

theorem power (xs : List X) (f : X → Nat) (u k : Nat)
    (hv : xs.length*u ≤ total xs f) :
    xs.length * u^(2^k) ≤ total xs (fun x => f x^(2^k)) := by
  induction k with
  | zero => simpa using hv
  | succ k ih =>
    simpa only [Nat.pow_succ 2 k, Nat.pow_mul, Nat.pow_two] using
      double xs (fun x => f x^(2^k)) (u^(2^k)) ih

theorem atMost (xs : List X) (f : X → Nat) (x : X) (hx : x ∈ xs) :
    f x ≤ total xs f := by
  induction xs with
  | nil => simp at hx
  | cons a xs ih =>
    rw [next]
    rcases List.mem_cons.mp hx with rfl|h
    · omega
    · exact Nat.le_trans (ih h) (Nat.le_add_left _ _)

theorem monotone (xs : List X) (f g : X → Nat) (h : ∀ x ∈ xs, f x ≤ g x) :
    total xs f ≤ total xs g := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [next,next]
    exact Nat.add_le_add (h _ (by simp)) (ih fun x hx => h _ (List.mem_cons_of_mem _ hx))

theorem plus (xs : List X) (f g : X → Nat) :
    total xs (fun x => f x + g x) = total xs f + total xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [next,ih]; ac_rfl

theorem exchange (xs : List X) (ms : List M) (w : M → X → Nat) :
    total xs (fun x => total ms (fun m => w m x)) =
    total ms (fun m => total xs (w m)) := by
  induction ms with
  | nil => induction xs <;> simp_all
  | cons m ms ih => simp only [next, plus, ih]

theorem capped (ms : List M) (f : M → Nat) (b : Nat) (h : ∀ m ∈ ms, f m ≤ b) :
    total ms f ≤ ms.length*b := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    rw [next, List.length_cons, Nat.add_mul, Nat.one_mul, Nat.add_comm _ b]
    exact Nat.add_le_add (h _ (by simp)) (ih fun j hj => h _ (List.mem_cons_of_mem _ hj))

/-- Per-message score moments constrain even a preparation-dependent choice
    of message. u can include any common positive shift and scaling. -/
theorem limit (xs : List X) (ms : List M) (send : X → M) (w : M → X → Nat)
    (k u b : Nat) (ok : ∀ x ∈ xs, send x ∈ ms)
    (score : xs.length*u ≤ total xs (fun x => w (send x) x))
    (test : ∀ m ∈ ms, total xs (fun x => w m x^(2^k)) ≤ b) :
    xs.length * u^(2^k) ≤ ms.length*b := by
  apply Nat.le_trans (power xs _ _ k score)
  let v := fun m x => w m x^(2^k)
  have h := monotone xs (fun x => v (send x) x)
    (fun x => total ms (fun m => v m x))
    (fun x hx => atMost ms (fun m => v m x) _ (ok x hx))
  rw [exchange xs ms v] at h
  exact Nat.le_trans h (capped ms _ b test)

#print axioms FinitePrice.power
#print axioms FinitePrice.limit

def signed (xs : List X) (f : X → Int) := (xs.map f).sum
def diff (xs ys : List X) (f : X → Int) := signed xs f - signed ys f

theorem lin (xs : List X) (f g : X → Int) :
    signed xs (fun x => f x + g x) = signed xs f + signed xs g := by
  induction xs <;> simp_all [signed] <;> omega

theorem coe (xs : List X) (f : X → Nat) :
    signed xs (fun x => ↑(f x)) = ↑(total xs f) := by
  induction xs <;> simp_all [signed, total]

/-- A sum of s atoms with coefficient +1. Use repeated entries for
    integer coefficients and signed atoms for negative signs. -/
inductive Additive (atom : (X → Int) → Prop) : Nat → (X → Int) → Prop where
  | one (f : X → Int) (h : atom f) : Additive atom 1 f
  | plus {a b : Nat} {f g : X → Int}
    (u : Additive atom a f) (v : Additive atom b g) :
    Additive atom (a+b) (fun x => f x + g x)

theorem addBound (xs ys : List X) (atom : (X → Int) → Prop)
    (d : Int) (u : X → Int)
    (bound : ∀ f, atom f → diff xs ys (fun x => f x * u x) ≤ d)
    {s : Nat} {w : X → Int} (hw : Additive atom s w) :
    diff xs ys (fun x => w x * u x) ≤ s*d := by
  induction hw with
  | one f h => simpa using bound f h
  | plus h i f g =>
    simp only [Int.add_mul, diff, lin, Int.natCast_add]
    simp only [diff] at f g
    omega

/-- The source need only pass parity tests. All powers, including those
    far above the number of seed bits, have bounded excess moments. -/
theorem transfer (xs ys : List X) (atom : (X → Int) → Prop)
    (closed : ∀ f g, atom f → atom g → atom (fun x => f x*g x))
    (δ s : Nat) (bias : ∀ f, atom f → diff xs ys f ≤ δ)
    (w : X → Nat) (hw : Additive atom s (fun x => ↑(w x)))
    (p : Nat) (g : X → Int) (hg : atom g) :
    diff xs ys (fun x => g x * (w x : Int)^p) ≤ (s : Int)^p * δ := by
  induction p generalizing g with
  | zero => simpa using bias g hg
  | succ p ih =>
    have h := addBound xs ys atom ((s : Int)^p * δ)
      (fun x => g x * (w x : Int)^p)
      (by
        intro f hf
        simpa only [Int.mul_assoc] using ih _ (closed f g hf hg)) hw
    have e : (fun x => g x * (w x : Int)^(p+1)) =
        (fun x => (w x : Int) * (g x * (w x : Int)^p)) := by
      funext x
      rw [Int.pow_succ]
      ac_rfl
    rw [e, Int.pow_succ,
      show (s : Int)^p * s * δ = (s : Int) * ((s : Int)^p * δ) by ac_rfl]
    exact h

theorem moment (xs ys : List X) (atom : (X → Int) → Prop)
    (unit : atom (fun _ => 1))
    (closed : ∀ f g, atom f → atom g → atom (fun x => f x*g x))
    (δ s : Nat) (bias : ∀ f, atom f → diff xs ys f ≤ δ)
    (w : X → Nat) (hw : Additive atom s (fun x => ↑(w x)))
    (p : Nat) :
    total xs (fun x => w x ^ p) ≤ total ys (fun x => w x ^ p) + s^p*δ := by
  have h := transfer xs ys atom closed δ s bias w hw p _ unit
  simp only [diff, Int.one_mul, ← Int.natCast_pow, ← Int.natCast_mul] at h
  rw [coe xs (fun x => w x ^ p), coe ys (fun x => w x ^ p)] at h
  omega

theorem capacity (xs ys : List X) (ms : List M) (send : X → M)
    (atom : (X → Int) → Prop) (unit : atom (fun _ => 1))
    (closed : ∀ f g, atom f → atom g → atom (fun x => f x*g x))
    (δ s k u b : Nat) (bias : ∀ f, atom f → diff xs ys f ≤ δ)
    (w : M → X → Nat)
    (hw : ∀ m ∈ ms, Additive atom s (fun x => ↑(w m x)))
    (ok : ∀ x ∈ xs, send x ∈ ms)
    (score : xs.length*u ≤ total xs (fun x => w (send x) x))
    (uniform : ∀ m ∈ ms, total ys (fun x => w m x^(2^k)) ≤ b) :
    xs.length * u^(2^k) ≤ ms.length*(b+s^(2^k)*δ) := by
  apply limit xs ms send w k u _ ok score
  intro m hm
  exact Nat.le_trans (moment xs ys atom unit closed δ s bias _ (hw m hm) _)
    (Nat.add_le_add_right (uniform m hm) _)

#print axioms FinitePrice.transfer
#print axioms FinitePrice.moment
#print axioms FinitePrice.capacity
end FinitePrice

#print axioms FinitePrice.empty
#print axioms FinitePrice.next
#print axioms FinitePrice.square
#print axioms FinitePrice.center
#print axioms FinitePrice.double
#print axioms FinitePrice.atMost
#print axioms FinitePrice.monotone
#print axioms FinitePrice.plus
#print axioms FinitePrice.exchange
#print axioms FinitePrice.capped
#print axioms FinitePrice.lin
#print axioms FinitePrice.coe
#print axioms FinitePrice.addBound
