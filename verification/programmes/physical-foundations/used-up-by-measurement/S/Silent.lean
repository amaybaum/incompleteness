/- Line S. Core Lean, no Mathlib. Signs are integers 1 and -1; runs are counted in lists. -/
namespace S

/-! ### 1. The agreement inequality (an outside, mathematical statement).
`l0`, `l1` list the equally likely runs (a, b0, b1) when A uses setting 0 or 1:
a = A's answer, b0 and b1 = what B's half would answer to his two questions after A's act.
Assumed: in each run all three values exist at once; A acts first; the same number N of runs, in which
B's choice of question plays no part (independent settings). Nothing is assumed about the influence of A. -/
structure Run where
  a : Int
  b0 : Int
  b1 : Int
def Sgn (z : Int) : Prop := z = 1 ∨ z = -1
def Good (r : Run) : Prop := Sgn r.a ∧ Sgn r.b0 ∧ Sgn r.b1
def sum (f : Run → Int) : List Run → Int
  | [] => 0
  | r :: l => f r + sum f l
def agree (l : List Run) : Int := sum (fun r => r.b0 * r.b1) l
/-- number of runs in which the two would-be answers are equal -/
def equal (l : List Run) : Int := sum (fun r => if r.b0 = r.b1 then 1 else 0) l
/-- S times the number of runs: E00 + E01 + E10 - E11 -/
def chsh (l0 l1 : List Run) : Int :=
  sum (fun r => r.a * r.b0) l0 + sum (fun r => r.a * r.b1) l0
  + sum (fun r => r.a * r.b0) l1 - sum (fun r => r.a * r.b1) l1

theorem half0 : ∀ l : List Run, (∀ r ∈ l, Good r) →
    sum (fun r => r.a * r.b0) l + sum (fun r => r.a * r.b1) l ≤ l.length + agree l
  | [], _ => by simp [sum, agree]
  | r :: l, h => by
    have ih := half0 l (fun s hs => h s (List.mem_cons_of_mem _ hs))
    have hr := h r List.mem_cons_self
    have : r.a * r.b0 + r.a * r.b1 ≤ 1 + r.b0 * r.b1 := by
      obtain ⟨h1, h2, h3⟩ := hr
      rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> rcases h3 with h3 | h3 <;> simp [h1, h2, h3]
    simp only [sum, agree, List.length_cons] at *
    omega
theorem half1 : ∀ l : List Run, (∀ r ∈ l, Good r) →
    sum (fun r => r.a * r.b0) l - sum (fun r => r.a * r.b1) l ≤ l.length - agree l
  | [], _ => by simp [sum, agree]
  | r :: l, h => by
    have ih := half1 l (fun s hs => h s (List.mem_cons_of_mem _ hs))
    have hr := h r List.mem_cons_self
    have : r.a * r.b0 - r.a * r.b1 ≤ 1 - r.b0 * r.b1 := by
      obtain ⟨h1, h2, h3⟩ := hr
      rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> rcases h3 with h3 | h3 <;> simp [h1, h2, h3]
    simp only [sum, agree, List.length_cons] at *
    omega
theorem S_le (l0 l1 : List Run) (N : Nat) (h0 : ∀ r ∈ l0, Good r) (h1 : ∀ r ∈ l1, Good r)
    (n0 : l0.length = N) (n1 : l1.length = N) :
    chsh l0 l1 ≤ 2 * N + (agree l0 - agree l1) := by
  have a := half0 l0 h0; have b := half1 l1 h1
  simp only [chsh]; omega
theorem agree_equal : ∀ l : List Run, (∀ r ∈ l, Good r) → agree l = 2 * equal l - l.length
  | [], _ => by simp [agree, equal, sum]
  | r :: l, h => by
    have ih := agree_equal l (fun s hs => h s (List.mem_cons_of_mem _ hs))
    have hr := h r List.mem_cons_self
    have : r.b0 * r.b1 = 2 * (if r.b0 = r.b1 then 1 else 0) - 1 := by
      obtain ⟨_, h2, h3⟩ := hr
      rcases h2 with h2 | h2 <;> rcases h3 with h3 | h3 <;> simp [h2, h3]
    simp only [sum, agree, equal, List.length_cons] at *
    omega
/-- S ≤ 2 + 2 (p0 - p1), p_x = equal l_x / N; multiplied by N. So also S ≤ 2 + 2 |p0 - p1|. -/
theorem S_le_p (l0 l1 : List Run) (N : Nat) (h0 : ∀ r ∈ l0, Good r) (h1 : ∀ r ∈ l1, Good r)
    (n0 : l0.length = N) (n1 : l1.length = N) :
    chsh l0 l1 ≤ 2 * N + 2 * (equal l0 - equal l1) := by
  have := S_le l0 l1 N h0 h1 n0 n1
  rw [agree_equal l0 h0, agree_equal l1 h1, n0, n1] at this; omega

/-! ### 2. Two independent pairs: what the comparison of two halves would show.
Independent = every run of one pair goes with every run of the other equally often. -/
def joint (l l' : List Run) : Int := sum (fun r => sum (fun r' => (r.b0 * r.b1) * (r'.b0 * r'.b1)) l') l
theorem sum_mul (c : Int) (f : Run → Int) : ∀ l, sum (fun r => c * f r) l = c * sum f l
  | [] => by simp [sum]
  | r :: l => by simp [sum, sum_mul c f l, Int.mul_add]
theorem joint_eq (l' : List Run) : ∀ l, joint l l' = agree l * agree l'
  | [] => by simp [joint, sum, agree]
  | r :: l => by
    have ih := joint_eq l' l
    simp only [joint, sum, agree] at *
    rw [ih, sum_mul, Int.add_mul]
theorem two_pairs (l0 l1 : List Run) (N : Nat) (h0 : ∀ r ∈ l0, Good r) (h1 : ∀ r ∈ l1, Good r)
    (n0 : l0.length = N) (n1 : l1.length = N)
    (silent0 : joint l0 l0 = joint l0 l1)    -- reference pair at setting 0, other pair at 0 or 1
    (silent1 : joint l1 l0 = joint l1 l1) :  -- reference pair at setting 1
    chsh l0 l1 ≤ 2 * N := by
  rw [joint_eq, joint_eq] at silent0 silent1
  have e : (agree l0 - agree l1) * (agree l0 - agree l1) = 0 := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub]; omega
  have := S_le l0 l1 N h0 h1 n0 n1
  rcases Int.mul_eq_zero.mp e with e | e <;> omega
/-- The two differences together are at least (S-2)², in units of N². -/
theorem message_size (l0 l1 : List Run) :
    (joint l0 l0 - joint l0 l1) + (joint l1 l1 - joint l1 l0) = (agree l0 - agree l1) * (agree l0 - agree l1) := by
  simp only [joint_eq, Int.sub_mul, Int.mul_sub]; omega

/-! ### 3. An inhabitant can make the comparison in #2152 (inside statement).
Three carriers: two halves and a blank for the note. Contacts C12, H1, C12, then C23. -/
structure Three where
  q1 : Bool
  p1 : Bool
  q2 : Bool
  p2 : Bool
  q3 : Bool
  p3 : Bool
def C12 (s : Three) : Three := { s with q2 := s.q2 ^^ s.q1, p1 := s.p1 ^^ s.p2 }
def H1 (s : Three) : Three := { s with q1 := s.p1, p1 := s.q1 }
def C23 (s : Three) : Three := { s with q3 := s.q3 ^^ s.q2, p2 := s.p2 ^^ s.p3 }
def compare (s : Three) : Three := C23 (C12 (H1 (C12 s)))
/-- The mark of carrier 2 and its copy on the blank both are q1+p1+q2+p2, whatever the six bits are
(the blank's own mark is added to the copy; its hidden bit doesn't enter). -/
theorem compare_writes (s : Three) :
    (compare s).q2 = ((s.q1 ^^ s.p1) ^^ (s.q2 ^^ s.p2)) ∧
    (compare s).q3 = (s.q3 ^^ ((s.q1 ^^ s.p1) ^^ (s.q2 ^^ s.p2))) := by
  rcases s with ⟨a, b, c, d, f, g⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases f <;> cases g <;> exact ⟨rfl, rfl⟩
/-- S = 4: half i holds (r_i, r_i + x_i), r_i unknown, x_i = A's setting. B's note is x1 + x2 for certain:
the unknown r_1, r_2 and the blank's hidden bit g drop out. With x1 fixed beforehand B knows x2. -/
theorem message_certain (r1 r2 x1 x2 g : Bool) :
    (compare ⟨r1, r1 ^^ x1, r2, r2 ^^ x2, false, g⟩).q3 = (x1 ^^ x2) := by
  cases r1 <;> cases r2 <;> cases x1 <;> cases x2 <;> cases g <;> rfl

/-! ### 4. Any one-to-one copying contact. f = ±1 value of the mark of carrier 1 after K and J, as a
function of (q1,q2,p1,p2). If every average of f and of f·(-1)^(q1+q2) against a product with
s1 = q1+p1 or s2 = q2+p2 vanishes, then f vanishes at the marks (q1,q2) where it is balanced in p1, p2.
K one-to-one with marks q1, q1+q2 makes f balanced at all marks; but f = ±1. A contradiction. -/
def e (b : Bool) : Int := if b then -1 else 1
def tot (g : Bool → Bool → Bool → Bool → Int) : Int :=
  let t (q1 q2 : Bool) := g q1 q2 false false + g q1 q2 false true + g q1 q2 true false + g q1 q2 true true
  t false false + t false true + t true false + t true true
/-- average against the sign of q1·x + q2·y + p1·z + p2·w -/
def coef (f : Bool → Bool → Bool → Bool → Int) (x y z w : Bool) : Int :=
  tot fun q1 q2 p1 p2 => f q1 q2 p1 p2 * e ((q1 && x) ^^ (q2 && y) ^^ (p1 && z) ^^ (p2 && w))
set_option maxHeartbeats 2000000 in
theorem copying_shows_s (f : Bool → Bool → Bool → Bool → Int)
    (h1 : ∀ y w, coef f true y true w = 0)   -- s1 times anything of carrier 2, in f
    (h2 : ∀ x z, coef f x true z true = 0)   -- s2 times anything of carrier 1, in f
    (h3 : ∀ y w, coef (fun q1 q2 p1 p2 => f q1 q2 p1 p2 * e (q1 ^^ q2)) true y true w = 0)
    (h4 : ∀ x z, coef (fun q1 q2 p1 p2 => f q1 q2 p1 p2 * e (q1 ^^ q2)) x true z true = 0)
    (q1 q2 : Bool) (bal : f q1 q2 false false + f q1 q2 false true + f q1 q2 true false + f q1 q2 true true = 0) :
    f q1 q2 false false = 0 := by
  have a := h1 false false; have b := h1 false true; have c := h1 true false; have d := h1 true true
  have a' := h2 false false; have b' := h2 true false
  have i := h3 false false; have j := h3 false true; have k := h3 true false; have l := h3 true true
  have i' := h4 false false; have j' := h4 true false
  clear h1 h2 h3 h4
  simp only [coef, tot, e, Bool.and_true, Bool.and_false, Bool.false_and, Bool.true_and, Bool.xor_false,
    Bool.false_xor, Bool.true_xor, Bool.xor_true, Bool.not_true, Bool.not_false, ite_true, ite_false,
    Bool.false_eq_true, Int.mul_one, Int.mul_neg] at a b c d a' b' i j k l i' j'
  -- sum over the characters of (q1,q2): what is left at fixed marks
  have z1 : f q1 q2 false false + f q1 q2 false true - f q1 q2 true false - f q1 q2 true true = 0 := by
    clear a' b' i' j' b d j l bal; cases q1 <;> cases q2 <;> omega
  have z2 : f q1 q2 false false - f q1 q2 false true + f q1 q2 true false - f q1 q2 true true = 0 := by
    clear a b c d i j k l bal; cases q1 <;> cases q2 <;> omega
  have z3 : f q1 q2 false false - f q1 q2 false true - f q1 q2 true false + f q1 q2 true true = 0 := by
    clear a' b' i' j' a c i k bal z1 z2; cases q1 <;> cases q2 <;> omega
  omega

/-! ### 5. Undoing. World ω (links, halves, instruments, everything but two plain notes). A question is any
process T that brings the world back after m+1 repetitions, then a plain copy of its mark b. -/
def iter {Ω : Type} (T : Ω → Ω) : Nat → Ω → Ω
  | 0, w => w
  | n + 1, w => iter T n (T w)
def ask0 {Ω : Type} (b : Ω → Int) (s : Ω × Int × Int) : Ω × Int × Int := (s.1, b s.1, s.2.2)
def ask1 {Ω : Type} (b : Ω → Int) (s : Ω × Int × Int) : Ω × Int × Int := (s.1, s.2.1, b s.1)
def run {Ω : Type} (T : Ω → Ω) (s : Ω × Int × Int) : Ω × Int × Int := (T s.1, s.2)
/-- question 0, note, go on to the return, question 1, note, go on to the return -/
theorem both_answers {Ω : Type} (T0 T1 : Ω → Ω) (b0 b1 : Ω → Int) (m0 m1 : Nat)
    (r0 : ∀ w, iter T0 (m0 + 1) w = w) (r1 : ∀ w, iter T1 (m1 + 1) w = w) (w : Ω) (n : Int × Int) :
    run (iter T1 m1) (ask1 b1 (run T1 (run (iter T0 m0) (ask0 b0 (run T0 (w, n))))))
      = (w, b0 (T0 w), b1 (T1 w)) := by
  have a : iter T0 m0 (T0 w) = w := r0 w
  have b : iter T1 m1 (T1 w) = w := r1 w
  simp [run, ask0, ask1, a, b]
/-- so silence of "are the two notes equal?" gives S ≤ 2 -/
theorem undo_bound (l0 l1 : List Run) (N : Nat) (h0 : ∀ r ∈ l0, Good r) (h1 : ∀ r ∈ l1, Good r)
    (n0 : l0.length = N) (n1 : l1.length = N) (silent : equal l0 = equal l1) : chsh l0 l1 ≤ 2 * N := by
  have := S_le_p l0 l1 N h0 h1 n0 n1; omega

/-! ### 6. Lasting notes and order. If far acts may be exchanged in order and B's note lasts, his noted
answer doesn't depend on A's act at all. So S > 2 needs a hidden order of far acts. -/
theorem order_needed {Ω : Type} (A : Ω → Ω) (B : Ω → Ω) (note : Ω → Int)
    (free : ∀ w, B (A w) = A (B w)) (lasting : ∀ w, note (A (B w)) = note (B w)) (w : Ω) :
    note (B (A w)) = note (B w) := by rw [free, lasting]
/-! ### 7. Twin instruments, for carriers with any contents. f0 m, f1 m = mean sign of B's result when his
instrument starts with the unknown content m and A used setting 0 or 1. Two halves are tested with two
instruments of equal unknown content m (twins), and the signs are multiplied. `M` lists the equally likely m.
Silence of the product forces f0 = f1 at every m: not knowing m doesn't protect, if twins exist. -/
def msum {α : Type} (f : α → Int) : List α → Int
  | [] => 0
  | m :: l => f m + msum f l
theorem msum_sq {α : Type} (f0 f1 : α → Int) : ∀ M : List α,
    0 ≤ msum (fun m => (f0 m - f1 m) * (f0 m - f1 m)) M ∧
    msum (fun m => (f0 m - f1 m) * (f0 m - f1 m)) M
      = (msum (fun m => f0 m * f0 m) M - msum (fun m => f0 m * f1 m) M)
      + (msum (fun m => f1 m * f1 m) M - msum (fun m => f1 m * f0 m) M) ∧
    (msum (fun m => (f0 m - f1 m) * (f0 m - f1 m)) M = 0 → ∀ m ∈ M, f0 m = f1 m)
  | [] => by simp [msum]
  | m :: l => by
    obtain ⟨a, b, c⟩ := msum_sq f0 f1 l
    have p : 0 ≤ (f0 m - f1 m) * (f0 m - f1 m) := by
      rcases Int.le_total 0 (f0 m - f1 m) with h | h
      · exact Int.mul_nonneg h h
      · exact Int.mul_nonneg_of_nonpos_of_nonpos h h
    have q : (f0 m - f1 m) * (f0 m - f1 m) = (f0 m * f0 m - f0 m * f1 m) + (f1 m * f1 m - f1 m * f0 m) := by
      simp only [Int.sub_mul, Int.mul_sub]; omega
    simp only [msum]
    refine ⟨by omega, by omega, fun h k hk => ?_⟩
    rcases List.mem_cons.mp hk with e | e
    · subst e
      have z : (f0 k - f1 k) * (f0 k - f1 k) = 0 := by omega
      rcases Int.mul_eq_zero.mp z with z | z <;> omega
    · exact c (by omega) k e
theorem twins {α : Type} (f0 f1 : α → Int) (M : List α)
    (silent0 : msum (fun m => f0 m * f0 m) M = msum (fun m => f0 m * f1 m) M)
    (silent1 : msum (fun m => f1 m * f0 m) M = msum (fun m => f1 m * f1 m) M) :
    ∀ m ∈ M, f0 m = f1 m := by
  obtain ⟨_, b, c⟩ := msum_sq f0 f1 M
  exact c (by omega)
end S
#print axioms S.S_le_p
#print axioms S.two_pairs
#print axioms S.message_size
#print axioms S.compare_writes
#print axioms S.message_certain
#print axioms S.copying_shows_s
#print axioms S.both_answers
#print axioms S.undo_bound
#print axioms S.order_needed
#print axioms S.twins
