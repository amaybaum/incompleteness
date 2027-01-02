import Law
import Line2
/-! Every word is covered; a device that keeps a value in a bounded place and uses it, for endless words; the field in space. -/
namespace Count
open Classical

/-! ### every word with distances ≥ 4 -/
/-- p k = position (distance from the origin) of the k-th signal; `al k` = it exists.  Slot of signal k -/
def nxt (al : Nat → Bool) (a : Nat → Int) (n c : Nat) : Nat := if al c = true ∧ a c = (n:Int)+1 then c+1 else c
def cntN (al : Nat → Bool) (a : Nat → Int) : Nat → Nat
  | 0 => 0
  | n+1 => nxt al a n (cntN al a n)
def cnt (al : Nat → Bool) (a : Nat → Int) (n : Int) : Int := cntN al a n.toNat

variable {al : Nat → Bool} {a : Nat → Int}
theorem cntN_inv (h0 : 2 ≤ a 0) (up : ∀ k, a k + 1 ≤ a (k+1)) : ∀ n, a (cntN al a n) ≥ (n:Int)+1 ∨ al (cntN al a n) = false := by
  have pos : ∀ k, 2 ≤ a k := by intro k; induction k with
    | zero => exact h0
    | succ k ih => have := up k; omega
  intro n
  induction n with
  | zero => have := pos (cntN al a 0); left; omega
  | succ n ih =>
    show a (nxt al a n (cntN al a n)) ≥ _ ∨ al (nxt al a n (cntN al a n)) = false
    unfold nxt
    by_cases c : al (cntN al a n) = true ∧ a (cntN al a n) = (n:Int)+1
    · rw [ite_eq_left c]; have := up (cntN al a n); left; have := c.2; omega
    · rw [ite_eq_right c]
      rcases ih with ih | ih
      · cases e : al (cntN al a n) with
        | false => exact .inr rfl
        | true => left; have : a (cntN al a n) ≠ (n:Int)+1 := fun h => c ⟨e, h⟩; omega
      · exact .inr ih
theorem cnt_ok (h0 : 2 ≤ a 0) (up : ∀ k, a k + 1 ≤ a (k+1)) : Cnt (cnt al a) := by
  have pos : ∀ k, 2 ≤ a k := by intro k; induction k with
    | zero => exact h0
    | succ k ih => have := up k; omega
  constructor
  · intro n h
    unfold cnt
    rcases (show n.toNat = 0 ∨ n.toNat = 1 by omega) with e | e <;> rw [e]
    · rfl
    · show ((nxt al a 0 0 : Nat) : Int) = 0
      unfold nxt; rw [ite_eq_right (by have := pos 0; omega)]; rfl
  · intro n
    unfold cnt
    by_cases h : 0 ≤ n
    · rw [show (n+1).toNat = n.toNat + 1 by omega]
      show _ ≤ ((nxt al a n.toNat (cntN al a n.toNat) : Nat):Int) ∧ ((nxt al a n.toNat (cntN al a n.toNat) : Nat):Int) ≤ _
      unfold nxt; split <;> omega
    · rw [show (n+1).toNat = n.toNat by omega]; omega
/-- the used slots are exactly the a k of the signals that exist, and the count there is k+1 -/
theorem cnt_used (h0 : 2 ≤ a 0) (up : ∀ k, a k + 1 ≤ a (k+1)) (dc : ∀ k, al (k+1) = true → al k = true) (n : Int) (c : Int) :
    (cnt al a n = cnt al a (n-1) + 1 ∧ c = cnt al a n) ↔ ∃ k : Nat, al k = true ∧ a k = n ∧ c = (k:Int)+1 := by
  have pos : ∀ k, 2 ≤ a k := by intro k; induction k with
    | zero => exact h0
    | succ k ih => have := up k; omega
  have mono : ∀ k d, a k + d ≤ a (k+d) := by intro k d; induction d with
    | zero => simp
    | succ d ih => have := up (k+d); rw [show k+(d+1) = k+d+1 by omega]; omega
  have alm : ∀ k d, al (k+d) = true → al k = true := by intro k d; induction d with
    | zero => simp
    | succ d ih => intro h; exact ih (dc _ (by rw [show k+d+1 = k+(d+1) by omega]; exact h))
  have low : ∀ n k, k < cntN al a n → a k ≤ n := by
    intro n; induction n with
    | zero => intro k h; exact absurd h (Nat.not_lt_zero _)
    | succ n ih =>
      intro k h
      change k < nxt al a n (cntN al a n) at h
      unfold nxt at h
      by_cases c : al (cntN al a n) = true ∧ a (cntN al a n) = (n:Int)+1
      · rw [ite_eq_left c] at h
        by_cases e : k = cntN al a n
        · rw [e, c.2]; omega
        · have := ih k (by omega); omega
      · rw [ite_eq_right c] at h; have := ih k h; omega
  by_cases hn : 1 ≤ n
  · obtain ⟨m, rfl⟩ : ∃ m : Nat, n = (m:Int)+1 := ⟨(n-1).toNat, by omega⟩
    unfold cnt
    rw [show ((m:Int)+1-1).toNat = m by omega, show ((m:Int)+1).toNat = m+1 by omega]
    show (((nxt al a m (cntN al a m) : Nat):Int) = _ ∧ c = ((nxt al a m (cntN al a m) : Nat):Int)) ↔ _
    unfold nxt
    constructor
    · intro h
      by_cases c' : al (cntN al a m) = true ∧ a (cntN al a m) = (m:Int)+1
      · rw [ite_eq_left c'] at h; exact ⟨_, c'.1, c'.2, by omega⟩
      · rw [ite_eq_right c'] at h; omega
    · rintro ⟨k, k1, k2, k3⟩
      have ke : k = cntN al a m := by
        have q := cntN_inv (al := al) h0 up m
        rcases Nat.lt_trichotomy k (cntN al a m) with l | l | l
        · have := low m k l; omega
        · exact l
        · obtain ⟨d, hd⟩ : ∃ d, k = cntN al a m + (d+1) := ⟨k - cntN al a m - 1, by omega⟩
          rcases q with q | q
          · have := mono (cntN al a m) (d+1); rw [← hd] at this; omega
          · rw [alm _ (d+1) (by rw [← hd]; exact k1)] at q; exact Bool.noConfusion q
      rw [← ke, ite_eq_left ⟨k1, k2⟩]; omega
  · have z1 : cnt al a n = 0 := (cnt_ok h0 up).lo n (by omega)
    have z2 : cnt al a (n-1) = 0 := (cnt_ok h0 up).lo (n-1) (by omega)
    constructor
    · intro h; omega
    · rintro ⟨k, k1, k2, k3⟩; have := pos k; omega

/-- up words: any finite or endless sequence of odd positions p 0 ≥ 5 with distances ≥ 4 -/
theorem any_up (p : Nat → Int) (al : Nat → Bool) (dc : ∀ k, al (k+1) = true → al k = true)
    (odd : ∀ k, p k % 2 = 1) (h0 : 5 ≤ p 0) (sp : ∀ k, p k + 4 ≤ p (k+1)) :
    ∃ F, Cnt F ∧ ∀ w, Up F w ↔ ∃ k, al k = true ∧ w = p k := by
  let a : Nat → Int := fun k => (p k - 1)/2 - k
  have e : ∀ k, a k = (p k - 1)/2 - k := fun _ => rfl
  have a0 : 2 ≤ a 0 := by rw [e]; omega
  have au : ∀ k, a k + 1 ≤ a (k+1) := by intro k; rw [e, e]; have := sp k; omega
  refine ⟨cnt al a, cnt_ok a0 au, fun w => ⟨?_, ?_⟩⟩
  · rintro ⟨n, h1, h2⟩
    obtain ⟨k, k1, k2, k3⟩ := (cnt_used a0 au dc n _).mp ⟨h1, rfl⟩
    rw [e] at k2; have := odd k
    exact ⟨k, k1, by omega⟩
  · rintro ⟨k, k1, rfl⟩
    have := (cnt_used a0 au dc (a k) ((k:Int)+1)).mpr ⟨k, k1, rfl, rfl⟩
    refine ⟨a k, this.1, ?_⟩
    have o := odd k; have ek := e k; omega
/-- down words: even positions q 0 ≥ 4 with distances ≥ 4 -/
theorem any_down (p : Nat → Int) (al : Nat → Bool) (dc : ∀ k, al (k+1) = true → al k = true)
    (even : ∀ k, p k % 2 = 0) (h0 : 4 ≤ p 0) (sp : ∀ k, p k + 4 ≤ p (k+1)) :
    ∃ G, Cnt G ∧ ∀ w, Dn G w ↔ ∃ k, al k = true ∧ w = p k := by
  let a : Nat → Int := fun k => p k/2 - k
  have e : ∀ k, a k = p k/2 - k := fun _ => rfl
  have a0 : 2 ≤ a 0 := by rw [e]; omega
  have au : ∀ k, a k + 1 ≤ a (k+1) := by intro k; rw [e, e]; have := sp k; omega
  refine ⟨cnt al a, cnt_ok a0 au, fun w => ⟨?_, ?_⟩⟩
  · rintro ⟨n, h1, h2⟩
    obtain ⟨k, k1, k2, k3⟩ := (cnt_used a0 au dc n _).mp ⟨h1, rfl⟩
    rw [e] at k2; have := even k
    exact ⟨k, k1, by omega⟩
  · rintro ⟨k, k1, rfl⟩
    have := (cnt_used a0 au dc (a k) ((k:Int)+1)).mpr ⟨k, k1, rfl, rfl⟩
    refine ⟨a k, this.1, ?_⟩
    have o := even k; have ek := e k; omega

/-! ### keep and use -/
/-- number of ones before bit m -/
def ones (x : Nat → Bool) : Nat → Nat
  | 0 => 0
  | m+1 => ones x m + (x m).toNat
theorem ones_le (x : Nat → Bool) : ∀ m, ones x m ≤ m := by
  intro m; induction m with
  | zero => exact Nat.le_refl _
  | succ m ih => have : (x m).toNat ≤ 1 := by cases x m <;> decide
                 simp only [ones]; omega
/-- counting function of the word x with its bit m in slot e + Q m - ones x m -/
def track (x : Nat → Bool) (e Q : Int) (F : Int → Int) : Prop :=
  Cnt F ∧ (∀ n, n < e → F n = 0) ∧ ∀ (m : Nat) (n : Int), e + Q*m - ones x m ≤ n → n < e + Q*(m+1) - ones x (m+1) → F n = ones x (m+1)

theorem mulS (Q : Int) (m : Nat) : Q * ((m+1 : Nat) : Int) = Q*m + Q := by rw [Int.natCast_succ, Int.mul_add, Int.mul_one]

/-- **Keep and use, for ever.**  The word x comes from above, the same word comes from below one step later (it takes the old bit back out).
At tick 3Qj+10 the cell at height 3 is wrong iff bit j AND bit j-1 are 1: the source stands at height x (j-1) + x j, never outside 0..2. -/
theorem keep_and (x : Nat → Bool) (Q : Int) (hQ : 4 ≤ Q) (F G : Int → Int) (hG : track x 2 Q G) (hF : track x (Q+3) Q F)
    (j : Nat) (hj : 1 ≤ j) (t : Nat) (ht : (t:Int) = 3*(Q*j)+10) : light F G t 3 = (x j && x (j-1)) := by
  obtain ⟨cG, -, gG⟩ := hG
  obtain ⟨cF, f0, fF⟩ := hF
  obtain ⟨k, rfl⟩ : ∃ k, j = k+1 := ⟨j-1, by omega⟩
  have q0 : 0 ≤ Q*(k:Int) := Int.mul_nonneg (by omega) (by omega)
  have q4 : 4*((k+1 : Nat):Int) ≤ Q*((k+1 : Nat):Int) := Int.mul_le_mul_of_nonneg_right hQ (by omega)
  have u1 := ones_le x (k+1+1)
  have m1 := mulS Q k
  have m2 := mulS Q (k+1)
  have o1 : ones x (k+1) = ones x k + (x k).toNat := rfl
  have o2 : ones x (k+1+1) = ones x (k+1) + (x (k+1)).toNat := rfl
  have b1 : (x k).toNat ≤ 1 := by cases x k <;> decide
  have b2 : (x (k+1)).toNat ≤ 1 := by cases x (k+1) <;> decide
  -- downs arrived: bits 0..k+1
  have gg : ∀ n, 2 + Q*((k+1 : Nat):Int) - ones x (k+1) ≤ n → n < 2 + Q*((k+1 : Nat):Int) + Q - ones x (k+1+1) → G n = ones x (k+1+1) := by
    intro n h1 h2; exact gG (k+1) n h1 (by have := m2; simp only [Int.mul_add, Int.mul_one] at *; omega)
  -- ups arrived: bits 0..k-1
  have ff : ∀ n, n < 3 + Q*((k+1 : Nat):Int) - ones x (k+1) → Q*((k+1 : Nat):Int) - Q + 4 - ones x k ≤ n → F n = ones x k := by
    intro n h1 h2
    cases k with
    | zero => rw [f0 n (by simp only [ones] at *; simp at *; omega)]; rfl
    | succ i =>
      have m0 := mulS Q i
      have : Q * ((i:Int)+1) = Q*i + Q := by rw [Int.mul_add, Int.mul_one]
      have oi : ones x (i+1) = ones x i + (x i).toNat := rfl
      have bi : (x i).toNat ≤ 1 := by cases x i <;> decide
      exact fF i n (by omega) (by omega)
  have key : ∀ s : Int, s = ones x (k+1+1) - ones x k → light F G t 3 = decide (s = 2) := by
    intro s hs
    have s0 : 0 ≤ s ∧ s ≤ 2 := by omega
    have hf : F (Q*((k+1 : Nat):Int)+2 - ones x (k+1+1)) = ones x k := ff _ (by omega) (by omega)
    have hg : G (Q*((k+1 : Nat):Int)+2+(3-s) - ones x k) = ones x (k+1+1) := gg _ (by omega) (by omega)
    by_cases e : s = 2
    · rw [decide_eq_true e]
      exact light_of cF cG (by omega) (mk0T (h := 3-s) (n := Q*((k+1 : Nat):Int)+2) (d := s) (i := ones x k) (j := ones x (k+1+1)) _ _ hf hg (by omega))
    · rw [decide_eq_false e]
      exact light_of cF cG (by omega) (mk0N (h := 3-s) (n := Q*((k+1 : Nat):Int)+2) (d := s) (i := ones x k) (j := ones x (k+1+1)) _ _ hf hg (by omega))
  rw [key _ rfl]
  show _ = (x (k+1) && x (k+1-1))
  rw [show k+1-1 = k by omega]
  rw [decide_eq_decide.mpr (show ((ones x (k+1+1) : Int) - ones x k = 2) ↔ ((x k).toNat + (x (k+1)).toNat = 2) by omega)]
  exact (by decide : ∀ a b : Bool, decide (a.toNat + b.toNat = 2) = (b && a)) _ _

/-- such counting functions exist -/
def mu (x : Nat → Bool) (e Q : Int) : Nat → Nat
  | 0 => 0
  | n+1 => if e + Q*(mu x e Q n : Nat) - ones x (mu x e Q n) ≤ (n:Int)+1 then mu x e Q n + 1 else mu x e Q n
theorem track_exists (x : Nat → Bool) (e Q : Int) (he : 2 ≤ e) (hQ : 2 ≤ Q) : ∃ F, track x e Q F := by
  let s : Nat → Int := fun m => e + Q*m - ones x m
  have sd : ∀ m, s m = e + Q*m - ones x m := fun _ => rfl
  have bt : ∀ m, (x m).toNat ≤ 1 := by intro m; cases x m <;> decide
  have on : ∀ m, ones x (m+1) = ones x m + (x m).toNat := fun _ => rfl
  have su : ∀ m, s m + 1 ≤ s (m+1) := by intro m; rw [sd, sd]; have := mulS Q m; have := bt m; have := on m; omega
  have s0 : s 0 = e := by rw [sd]; simp [ones]
  have sg : ∀ m, 2 ≤ s m := by intro m; induction m with
    | zero => omega
    | succ m ih => have := su m; omega
  have smono : ∀ m d, s m + d ≤ s (m+d) := by intro m d; induction d with
    | zero => simp
    | succ d ih => have := su (m+d); rw [show m+(d+1) = m+d+1 by omega]; omega
  -- mu n = number of bits whose slot is ≤ n
  have inv : ∀ n : Nat, (n:Int) < s (mu x e Q n) ∧ ∀ k, k < mu x e Q n → s k ≤ n := by
    intro n; induction n with
    | zero => exact ⟨by have := sg (mu x e Q 0); omega, fun k h => absurd h (Nat.not_lt_zero _)⟩
    | succ n ih =>
      have st : mu x e Q (n+1) = if s (mu x e Q n) ≤ (n:Int)+1 then mu x e Q n + 1 else mu x e Q n := rfl
      by_cases c : s (mu x e Q n) ≤ (n:Int)+1
      · rw [st, ite_eq_left c]
        refine ⟨by have := su (mu x e Q n); omega, fun k h => ?_⟩
        by_cases ek : k = mu x e Q n
        · rw [ek]; omega
        · have := ih.2 k (by omega); omega
      · rw [st, ite_eq_right c]
        exact ⟨by omega, fun k h => by have := ih.2 k h; omega⟩
  have pin : ∀ (n : Nat) (m : Nat), s m ≤ n → (n:Int) < s (m+1) → mu x e Q n = m+1 := by
    intro n m h1 h2
    have := inv n
    rcases Nat.lt_trichotomy (mu x e Q n) (m+1) with l | l | l
    · obtain ⟨d, hd⟩ : ∃ d, m = mu x e Q n + d := ⟨m - mu x e Q n, by omega⟩
      have := smono (mu x e Q n) d; rw [← hd] at this; omega
    · exact l
    · have := this.2 (m+1) l; omega
  have zero : ∀ n : Nat, (n:Int) < e → mu x e Q n = 0 := by
    intro n h
    rcases Nat.eq_zero_or_pos (mu x e Q n) with l | l
    · exact l
    · have := (inv n).2 0 l; omega
  refine ⟨fun n => ones x (mu x e Q n.toNat), ⟨⟨?_, ?_⟩, ?_, ?_⟩⟩
  · intro n h
    show ((ones x (mu x e Q n.toNat) : Nat) : Int) = 0
    rw [zero _ (by omega)]; rfl
  · intro n
    show ((ones x (mu x e Q n.toNat) : Nat) : Int) ≤ ((ones x (mu x e Q (n+1).toNat) : Nat) : Int) ∧ _ ≤ _ + 1
    by_cases h : 0 ≤ n
    · rw [show (n+1).toNat = n.toNat+1 by omega]
      have st : mu x e Q (n.toNat+1) = if s (mu x e Q n.toNat) ≤ (n.toNat:Int)+1 then mu x e Q n.toNat + 1 else mu x e Q n.toNat := rfl
      by_cases c : s (mu x e Q n.toNat) ≤ (n.toNat:Int)+1
      · rw [st, ite_eq_left c]; have := on (mu x e Q n.toNat); have := bt (mu x e Q n.toNat); omega
      · rw [st, ite_eq_right c]; omega
    · rw [show (n+1).toNat = n.toNat by omega]; omega
  · intro n h
    show ((ones x (mu x e Q n.toNat) : Nat) : Int) = 0
    rw [zero _ (by omega)]; rfl
  · intro m n h1 h2
    show ((ones x (mu x e Q n.toNat) : Nat) : Int) = _
    have a1 := sd m; have a2 := sd (m+1); have a3 := sg m; have a4 := mulS Q m
    have a5 : Q*((m:Int)+1) = Q*m + Q := by rw [Int.mul_add, Int.mul_one]
    rw [pin n.toNat m (by omega) (by omega)]
/-- where the counting function of a track steps: exactly at the bits 1 -/
theorem track_used {x : Nat → Bool} {e Q : Int} {F : Int → Int} (hQ : 2 ≤ Q) (h : track x e Q F) (n c : Int) :
    (F n = F (n-1) + 1 ∧ c = F n) ↔ ∃ m : Nat, x m = true ∧ n = e + Q*m - ones x m ∧ c = ones x m + 1 := by
  obtain ⟨cF, z, f⟩ := h
  have a5 : ∀ m : Nat, Q*((m:Int)+1) = Q*m + Q := by intro m; rw [Int.mul_add, Int.mul_one]
  have a4 := mulS Q
  have bt : ∀ m, (x m).toNat ≤ 1 := by intro m; cases x m <;> decide
  have on : ∀ m, ones x (m+1) = ones x m + (x m).toNat := fun _ => rfl
  have z0 : e + Q*((0:Nat):Int) - ones x 0 = e := by simp [ones]
  have prev : ∀ m : Nat, F (e+Q*m-ones x m - 1) = ones x m := by
    intro m
    cases m with
    | zero => rw [z0, z _ (by omega)]; rfl
    | succ i =>
      have := a4 i; have := a5 i; have := bt i; have := on i
      exact f i _ (by omega) (by omega)
  have here : ∀ m : Nat, F (e+Q*m-ones x m) = ones x (m+1) := by
    intro m; have := a5 m; have := bt m; have := on m
    exact f m _ (by omega) (by omega)
  constructor
  · rintro ⟨h1, h2⟩
    have ge : e ≤ n := by
      apply Classical.byContradiction; intro h
      have := z n (by omega); have := z (n-1) (by omega); omega
    have seg : ∀ k : Nat, ∃ m : Nat, e + Q*m - ones x m ≤ e + k ∧ e + k < e + Q*(m+1) - ones x (m+1) := by
      intro k; induction k with
      | zero => exact ⟨0, by omega, by have := a5 0; have := bt 0; have := on 0; omega⟩
      | succ k ih =>
        obtain ⟨m, m1, m2⟩ := ih
        by_cases c' : e + ((k+1 : Nat):Int) < e + Q*(m+1) - ones x (m+1)
        · exact ⟨m, by omega, c'⟩
        · have := a5 (m+1); have := a4 m; have := a5 m; have := bt (m+1); have := on (m+1)
          exact ⟨m+1, by omega, by omega⟩
    obtain ⟨m, m1, m2⟩ := seg (n-e).toNat
    rw [show e + (((n-e).toNat : Nat) : Int) = n by omega] at m1 m2
    by_cases eq : n = e + Q*m - ones x m
    · have p := prev m; have q := here m
      rw [← eq] at p q
      have := on m
      refine ⟨m, ?_, eq, by omega⟩
      cases hx : x m with
      | true => rfl
      | false => rw [hx] at this; simp at this; omega
    · have := f m n m1 m2; have := f m (n-1) (by omega) (by omega); omega
  · rintro ⟨m, hm, rfl, rfl⟩
    have := on m; rw [hm] at this
    rw [here m, prev m]; simp at this; omega
/-- bit m of an up track stands at depth 2e+1+2Qm -/
theorem track_up {x : Nat → Bool} {e Q : Int} {F : Int → Int} (hQ : 2 ≤ Q) (h : track x e Q F) (w : Int) :
    Up F w ↔ ∃ m : Nat, x m = true ∧ w = 2*e+1+2*(Q*m) := by
  constructor
  · rintro ⟨n, h1, h2⟩
    obtain ⟨m, m1, m2, m3⟩ := (track_used hQ h n _).mp ⟨h1, rfl⟩
    exact ⟨m, m1, by omega⟩
  · rintro ⟨m, m1, rfl⟩
    have := (track_used hQ h _ _).mpr ⟨m, m1, rfl, rfl⟩
    exact ⟨_, this.1, by omega⟩
/-- bit m of a down track stands at height 2e+2Qm -/
theorem track_dn {x : Nat → Bool} {e Q : Int} {F : Int → Int} (hQ : 2 ≤ Q) (h : track x e Q F) (w : Int) :
    Dn F w ↔ ∃ m : Nat, x m = true ∧ w = 2*e+2*(Q*m) := by
  constructor
  · rintro ⟨n, h1, h2⟩
    obtain ⟨m, m1, m2, m3⟩ := (track_used hQ h n _).mp ⟨h1, rfl⟩
    exact ⟨m, m1, by omega⟩
  · rintro ⟨m, m1, rfl⟩
    have := (track_used hQ h _ _).mpr ⟨m, m1, rfl, rfl⟩
    exact ⟨_, this.1, by omega⟩

/-! ### space -/
theorem lineLaw {F G : Int → Int} (cF : Cnt F) (cG : Cnt G) : Line2.LineLaw (light F G) := fun t z => line_law cF cG t z
theorem space {F G : Int → Int} (cF : Cnt F) (cG : Cnt G) : ∀ t x y z, Copies.RuleAt (Copies.field (Line2.marks (light F G))) t x y z :=
  Line2.two_columns _ (lineLaw cF cG)
end Count
#print axioms Count.any_up
#print axioms Count.any_down
#print axioms Count.keep_and
#print axioms Count.space
#print axioms Count.track_exists
#print axioms Count.track_used
