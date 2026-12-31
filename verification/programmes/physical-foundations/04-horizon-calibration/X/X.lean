/-! X: load-bearing finite statements. Integers/naturals only; units c = G = 1. -/

/-- S1. Fixed Lambda (ll = L^2 fixed), 2 L^2 M = r (L^2 - r^2). Exact change of M when r -> r+d. -/
theorem sds_exact (ll r d M M1 : Int) (h : 2*ll*M = r*(ll - r*r))
    (h1 : 2*ll*M1 = (r+d)*(ll - (r+d)*(r+d))) :
    2*ll*(M1 - M) = -(3*r*r - ll)*d - 3*r*d*d - d*d*d := by grind

/-- S1b. The surface gravity K = r/L^2 - M/r^2 cleared of denominators: k := r^2 L^2 K. -/
theorem sds_kappa (ll r M k : Int) (h : 2*ll*M = r*(ll - r*r)) (hk : k = r*r*r - M*ll) :
    2*k = r*(3*r*r - ll) := by grind

/-- S1c. Together: 2L^2 r (M1-M) = -2k d + O(d^2), i.e. dM = -K r dr = -K dA/(8 pi). Sign is minus. -/
theorem sds_first_law (ll r d M M1 k : Int) (h : 2*ll*M = r*(ll - r*r))
    (h1 : 2*ll*M1 = (r+d)*(ll - (r+d)*(r+d))) (hk : k = r*r*r - M*ll) :
    2*ll*r*(M1 - M) = -(2*k*d) - 3*r*r*d*d - r*d*d*d := by grind

/-- S2. Finite model on one shell. Right b : visible excited, m hidden words (n-1 modes).
    Left a : visible ground, q*m hidden words (n modes). -/
def step (q : Nat) : Sum Nat Nat → Sum Nat Nat
  | .inl a => if a % q = 0 then .inr (a / q) else .inl a
  | .inr b => .inl (q*b)
def ok (q m : Nat) : Sum Nat Nat → Prop
  | .inl a => a < q*m
  | .inr b => b < m
theorem step_ok (q m : Nat) (hq : 0 < q) (x) (h : ok q m x) : ok q m (step q x) := by
  cases x with
  | inl a =>
    simp only [step]; split
    · simp only [ok] at *; exact Nat.div_lt_of_lt_mul h
    · exact h
  | inr b => simp only [step, ok] at *; exact Nat.mul_lt_mul_of_pos_left h hq
theorem step_invol (q : Nat) (hq : 0 < q) (x) : step q (step q x) = x := by
  cases x with
  | inl a =>
    by_cases h : a % q = 0
    · simp only [step, h, if_true]; congr 1; exact Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero h)
    · simp [step, h]
  | inr b => simp [step, Nat.mul_div_cancel_left _ hq]
/-- every excited state goes down; ground goes up exactly from the m multiples of q. -/
theorem up_iff (q a : Nat) : (∃ b, step q (.inl a) = .inr b) ↔ a % q = 0 := by
  by_cases h : a % q = 0 <;> simp [step, h]

/-- S3. A cut that is the same set in all states: any count that reads only the cut is constant. -/
theorem fixed_cut {S C : Type} (cut : S → C) (links : C → Nat) (h : ∀ x y, cut x = cut y) (x y : S) :
    links (cut x) = links (cut y) := by rw [h x y]

/-- S4. Moving cut: area gains dN modes, hidden side loses at least k sites per mode, f >= 0 per site. -/
theorem moving_cut (sig f k dN dV ds : Int) (hN : 0 < dN) (hf : 0 ≤ f) (hV : k*dN ≤ dV)
    (hs : ds = sig*dN - f*dV) (hbig : sig < f*k) : ds < 0 := by
  have a : f*(k*dN) ≤ f*dV := Int.mul_le_mul_of_nonneg_left hV hf
  have b : sig*dN < (f*k)*dN := Int.mul_lt_mul_of_pos_right hbig hN
  have c : (f*k)*dN = f*(k*dN) := Int.mul_assoc _ _ _
  omega

/-- S5. If the hidden count reads the energy only through whole modes of price p,
    an exchange smaller than the remainder leaves the count unchanged. -/
theorem below_one_mode (W : Nat → Nat) (E e p : Nat) (h : e ≤ E % p) :
    W ((E - e) / p) = W (E / p) := by
  have hle := Nat.mod_le E p
  by_cases hp : p = 0
  · subst hp; simp
  have hp : 0 < p := Nat.pos_of_ne_zero hp
  have hd := Nat.div_add_mod E p
  have hr := Nat.mod_lt E hp
  congr 1
  have : E - e = p * (E / p) + (E % p - e) := by omega
  rw [this, Nat.mul_add_div hp, Nat.div_eq_of_lt (Nat.lt_of_le_of_lt (Nat.sub_le _ _) hr)]; simp

/-- S6. Joint register: hidden energy F(n) strictly increasing, visible level e_i = F N - F (N-i).
    On the shell of total F N the active count is forced: n = N - i. So the hidden count is q^(N-i) (words of length n). -/
theorem shell_forces (F : Nat → Int) (hF : ∀ n, F n < F (n+1)) (N i n : Nat)
    (h : (F N - F (N - i)) + F n = F N) : n = N - i := by
  have mono : ∀ d a : Nat, F a < F (a+d+1) := by
    intro d; induction d with
    | zero => intro a; exact hF a
    | succ d ih => intro a; exact Int.lt_trans (ih a) (hF _)
  have he : F n = F (N - i) := by omega
  rcases Nat.lt_trichotomy n (N-i) with h1 | h1 | h1
  · have := mono (N - i - n - 1) n
    rw [show n + (N - i - n - 1) + 1 = N - i by omega] at this; omega
  · exact h1
  · have := mono (n - (N - i) - 1) (N-i)
    rw [show N - i + (n - (N - i) - 1) + 1 = n by omega] at this; omega

/-- S7. Same energy: along a chain of accessible states, two energies whose increments agree on every
    step differ by one constant (and conversely). -/
theorem same_iff (EA EB : Nat → Int) :
    (∀ n, EA (n+1) - EA n = EB (n+1) - EB n) ↔ ∀ n, EA n = EB n + (EA 0 - EB 0) := by
  constructor
  · intro h n; induction n with
    | zero => omega
    | succ n ih => have := h n; omega
  · intro h n; have a := h n; have b := h (n+1); omega

#print axioms sds_exact
#print axioms sds_kappa
#print axioms sds_first_law
#print axioms step_ok
#print axioms step_invol
#print axioms up_iff
#print axioms fixed_cut
#print axioms moving_cut
#print axioms below_one_mode
#print axioms shell_forces
#print axioms same_iff
