/- Y: independent finite checks for C (own statements). -/
def it {n} (f : Fin n → Fin n) : Nat → Fin n → Fin n
  | 0, x => x
  | k+1, x => f (it f k x)
/-- number of t-tick ancestors -/
def anc {n} (f : Fin n → Fin n) (t : Nat) (y : Fin n) : Nat := (List.finRange n).countP (fun x => it f t x = y)

/-- W1 core: once f is one-to-one on what is left after t ticks, weights just travel with the law. -/
theorem weight_travels {n} (f : Fin n → Fin n) (t : Nat)
    (inj : ∀ x y, f (it f t x) = f (it f t y) → it f t x = it f t y)
    (y : Fin n) (hy : ∃ z, it f t z = y) : anc f (t+1) (f y) = anc f t y := by
  obtain ⟨z, rfl⟩ := hy
  unfold anc
  apply List.countP_congr
  intro x _
  constructor
  · intro h; exact decide_eq_true (inj x z (of_decide_eq_true h))
  · intro h
    have h' : it f t x = it f t z := of_decide_eq_true h
    have h2 : f (it f t x) = f (it f t z) := congrArg f h'
    exact decide_eq_true h2

/-- hence: uniform at tick t => uniform at t+1 on recurring states; and any inequality persists. -/
theorem uneven_persists {n} (f : Fin n → Fin n) (t : Nat)
    (inj : ∀ x y, f (it f t x) = f (it f t y) → it f t x = it f t y)
    (y y' : Fin n) (hy : ∃ z, it f t z = y) (hy' : ∃ z, it f t z = y') (h : anc f t y ≠ anc f t y') :
    anc f (t+1) (f y) ≠ anc f (t+1) (f y') := by
  rw [weight_travels f t inj y hy, weight_travels f t inj y' hy']; exact h

/-- three states 0->0, 1->1, 2->1 : weights 1 and 2 (of 3) -/
def three : Fin 3 → Fin 3 := fun x => if x = 2 then 1 else x
theorem three_uneven : anc three 1 0 = 1 ∧ anc three 1 1 = 2 ∧ anc three 1 2 = 0 := by decide

/- D4: 0,1,2 = (v,+); 3,4,5 = (v,-); 6 = extra. -/
def d4 : Fin 7 → Fin 7 := fun x => if x=0 then 1 else if x=1 then 2 else if x=2 then 0
  else if x=3 then 5 else if x=4 then 3 else if x=5 then 4 else 1
def vis : Fin 7 → Nat := fun x => x.val % 3
/-- three-tick (one full turn) totals of weighted steps i→j; extra state 6 is gone after one tick -/
def flow (i j : Nat) : Nat := ((List.range 3).map fun k =>
  (List.finRange 7).countP fun x => vis (it d4 (k+1) x) = i ∧ vis (it d4 (k+2) x) = j).sum
def wt (i : Nat) : Nat := ((List.range 3).map fun k => (List.finRange 7).countP fun x => vis (it d4 (k+1) x) = i).sum
def Θ : Fin 7 → Fin 7 := fun x => if x=0 then 3 else if x=1 then 4 else if x=2 then 5 else if x=3 then 0 else if x=4 then 1 else if x=5 then 2 else 6
theorem d4_ratio : flow 0 1 = 4 ∧ flow 1 0 = 3 ∧ wt 0 = 7 ∧ wt 1 = 7 ∧ wt 2 = 7 := by decide
theorem d4_reversal : ∀ x : Fin 7, x ≠ 6 → d4 (Θ (d4 x)) = Θ x ∧ vis (Θ x) = vis x := by decide

/- B3: own statement of the repair rule and its potential. Places Int (ring = periodic). -/
section
variable (B Q : Int) (q E φ : Int → Int)
def Rv (n : Int) : Int := E n - E (n-1) - q n
def ma (n : Int) : Int := if 0 < Rv q E n ∧ -B < E n then 1 else 0
def mb (n : Int) : Int := if 0 < Rv q E n ∧ E n ≤ -B ∧ -Q < q (n+1) then 1 else 0
def E1 (n : Int) : Int := E n - ma B q E n
def q1 (n : Int) : Int := q n + mb B Q q E n - mb B Q q E (n-1)
def φ1 (n : Int) : Int := φ n - ma B q E n - mb B Q q E n

/-- the nonnegative potential stays one, never rises, falls wherever a violation moves -/
theorem potential_step (h0 : ∀ n, 0 ≤ φ n) (hφ : ∀ n, φ n - φ (n-1) = Rv q E n) (n : Int) :
    0 ≤ φ1 B Q q E φ n ∧
    φ1 B Q q E φ n - φ1 B Q q E φ (n-1) = Rv (q1 B Q q E) (E1 B q E) n ∧
    φ1 B Q q E φ n ≤ φ n ∧
    (0 < Rv q E n → (-B < E n ∨ -Q < q (n+1)) → φ1 B Q q E φ n < φ n) := by
  have a := h0 n; have b := h0 (n-1); have c := hφ n
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold φ1 ma mb; split <;> split <;> omega
  · have e : Rv (q1 B Q q E) (E1 B q E) n = Rv q E n - ma B q E n - mb B Q q E n + ma B q E (n-1) + mb B Q q E (n-1) := by
      simp only [Rv, E1, q1]; omega
    rw [e, ← c]; unfold φ1; omega
  · unfold φ1 ma mb; split <;> split <;> omega
  · intro h k; unfold φ1 ma mb
    by_cases c1 : -B < E n
    · simp [h, c1]; split <;> omega
    · have : -Q < q (n+1) := by omega
      have c2 : E n ≤ -B := by omega
      simp [h, c1, c2, this]; omega

/-- if every violation waits, then from one violation on every charge is -Q: so never neutral on a ring -/
theorem all_wait_full (hQ : 0 < Q) (hE : ∀ n, -B ≤ E n)
    (w : ∀ n, 0 < Rv q E n → E n = -B ∧ q (n+1) = -Q) (n : Int) (h : 0 < Rv q E n) :
    ∀ k : Nat, 0 < Rv q E (n + k) ∧ q (n + k + 1) = -Q := by
  intro k
  induction k with
  | zero => simpa using ⟨h, (w n h).2⟩
  | succ k ih =>
    obtain ⟨h1, h2⟩ := ih
    have e1 := (w _ h1).1
    have hr : 0 < Rv q E (n + k + 1) := by
      simp only [Rv]; rw [show n + k + 1 - 1 = n + (k:Int) by omega]
      have := hE (n+k+1); omega
    have := (w _ hr).2
    have cst : n + ((k+1 : Nat):Int) = n + k + 1 := by omega
    rw [cst]; exact ⟨hr, this⟩
end
/-- a whole-number total that is >= 0 and falls by at least 1 each tick until `done` reaches `done` within its start value -/
theorem descent {X : Type} (F : X → X) (P : X → Prop) (S : X → Nat) (Ok : X → Prop)
    (ok : ∀ x, Ok x → Ok (F x)) (drop : ∀ x, Ok x → ¬ P x → S (F x) < S x) :
    ∀ m x, Ok x → S x ≤ m → ∃ k, k ≤ m ∧ P (Nat.rec x (fun _ y => F y) k) := by
  intro m
  induction m with
  | zero =>
    intro x h s
    by_cases p : P x
    · exact ⟨0, Nat.le_refl _, p⟩
    · have := drop x h p; omega
  | succ m ih =>
    intro x h s
    by_cases p : P x
    · exact ⟨0, by omega, p⟩
    · obtain ⟨k, hk, r⟩ := ih (F x) (ok x h) (by have := drop x h p; omega)
      refine ⟨k+1, by omega, ?_⟩
      have e : ∀ k, (Nat.rec (motive := fun _ => X) (F x) (fun _ y => F y) k) = Nat.rec (motive := fun _ => X) x (fun _ y => F y) (k+1) := by
        intro k; induction k with
        | zero => rfl
        | succ k i => simp only [i]
      rw [← e]; exact r
/- energy gate: own inverse, keeps both violations (e = left link, l = link before, r = link after) -/
theorem gate_ok (l e r a b : Int) : let e' := e + b - a
    (e' - l - b = e - l - a) ∧ (r - e' - a = r - e - b) ∧ (e' + a - b = e) := by
  simp only; omega
/- D3(a),(c),(d) for D: any lift changes outflow only by multiples of q; crossing moves the count between ends -/
theorem lift_outflow (q a b c d e f a' b' c' d' e' f' : Int)
    (h : q ∣ (a+b+c-d-e-f)) (ha : q ∣ a'-a) (hb : q ∣ b'-b) (hc : q ∣ c'-c) (hd : q ∣ d'-d) (he : q ∣ e'-e) (hf : q ∣ f'-f) :
    q ∣ (a'+b'+c'-d'-e'-f') := by
  obtain ⟨x,h⟩ := h; obtain ⟨x1,h1⟩ := ha; obtain ⟨x2,h2⟩ := hb; obtain ⟨x3,h3⟩ := hc
  obtain ⟨x4,h4⟩ := hd; obtain ⟨x5,h5⟩ := he; obtain ⟨x6,h6⟩ := hf
  refine ⟨x+x1+x2+x3-x4-x5-x6, ?_⟩
  simp only [Int.mul_add, Int.mul_sub]; omega
#print axioms weight_travels
#print axioms uneven_persists
#print axioms three_uneven
#print axioms d4_ratio
#print axioms d4_reversal
#print axioms potential_step
#print axioms all_wait_full
#print axioms descent
#print axioms gate_ok
#print axioms lift_outflow
