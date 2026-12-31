import Amnesia
/-! W4.  The endless reader of the rounded rule meets its own past again and again, and cannot tell it from new signals.  Core Lean. -/
namespace Reread
open Word Endless Classical Amnesia

/-- The word "new bit, then the stream itself at half speed":  w(2t) = a t,  w(2t+1) = w t. -/
def echo (a : Nat → Bool) (n : Nat) : Bool := if n % 2 = 0 then a (n/2) else echo a (n/2)
termination_by n
decreasing_by omega

theorem even (a : Nat → Bool) (t : Nat) : echo a (2*t) = a t := by
  rw [echo, if_pos (by omega)]; congr 1; omega
theorem odd (a : Nat → Bool) (t : Nat) : echo a (2*t+1) = echo a t := by
  rw [echo, if_neg (by omega)]; congr 1; omega
/-- bit i stands at every place 2^k(2i+1) - 1 -/
theorem again (a : Nat → Bool) (i : Nat) : ∀ k, echo a (2^k*(2*i+1)-1) = a i
  | 0 => by simp [even]
  | k+1 => by
    have h : 0 < 2^k*(2*i+1) := Nat.mul_pos (Nat.two_pow_pos k) (by omega)
    rw [show 2^(k+1)*(2*i+1)-1 = 2*(2^k*(2*i+1)-1)+1 by rw [Nat.pow_succ, Nat.mul_right_comm]; omega, odd, again a i k]
/-- no place is wasted: each place carries exactly one bit, new (k = 0) or old (k > 0) -/
theorem places (n : Nat) : ∃ k i, n + 1 = 2^k*(2*i+1) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    rcases Nat.mod_two_eq_zero_or_one n with h | h
    · exact ⟨0, n/2, by omega⟩
    · obtain ⟨k, i, e⟩ := ih (n/2) (by omega)
      exact ⟨k+1, i, by rw [Nat.pow_succ, Nat.mul_right_comm, ← e]; omega⟩
/-- every bit that was new at one of the first n places comes again between place n and place 2n -/
theorem soon (i n : Nat) (h : 2*i+1 ≤ n) : ∃ k, n < 2^k*(2*i+1) ∧ 2^k*(2*i+1) ≤ 2*n := by
  have key : ∀ d m, 0 < m → m ≤ n → n - m ≤ d → ∃ k, n < 2^k*m ∧ 2^k*m ≤ 2*n := by
    intro d
    induction d with
    | zero => intro m hm h1 h2; exact ⟨1, by omega, by omega⟩
    | succ d ih =>
      intro m hm h1 h2
      by_cases c : n < 2*m
      · exact ⟨1, by omega, by omega⟩
      · obtain ⟨k, e1, e2⟩ := ih (2*m) (by omega) (by omega) (by omega)
        refine ⟨k+1, ?_⟩
        rw [Nat.pow_succ, Nat.mul_assoc]; exact ⟨e1, e2⟩
  exact key n _ (by omega) h (by omega)

variable {p q : Int} (hq : 2 ≤ q) (hp : 1 ≤ p) (a : Nat → Bool)
include hq hp
/-- **Every past bit is read again without end (rounded rule, exact).**  For every endless message a there is a start of the surroundings such that the
endless reader reads a as every second bit of its stream, and reads each bit a i again at all places 2^k(2i+1) - 1, k = 0, 1, 2, ... -/
theorem reads_past_for_ever :
    (∀ n x y z, Copies.RuleAt (Copies.field (Eternal.M (st0 p q (echo a)) (st1 p q (echo a)))) n x y z) ∧
    ∀ (i k n : Nat), (n:Int) = 2 * (tick p q (2^k*(2*i+1)-1) + cnt (echo a) (2^k*(2*i+1)-1)) →
      Eternal.M (st0 p q (echo a)) (st1 p q (echo a)) (n+1) 1 2 0 = a i := by
  obtain ⟨h1, -, -, h4⟩ := Reader.read_all_words hq hp (echo a)
  exact ⟨h1, fun i k n hn => by rw [(h4 _ n hn).1, again]⟩

/-- past u for J bits, then the word r -/
def after (J : Nat) (u r : Nat → Bool) (i : Nat) : Bool := if i < J then u i else r (i-J)
omit hq hp in
theorem cnt_after (J : Nat) (u r : Nat → Bool) : ∀ j, j ≤ J → cnt (after J u r) j = cnt u j
  | 0, _ => rfl
  | j+1, h => by
    simp only [cnt]; rw [cnt_after J u r j (by omega)]
    have h' : after J u r j = u j := by unfold after; exact if_pos (by omega)
    have : bi (after J u r) j = bi u j := by unfold bi; rw [h']
    omega

/-- **The reader cannot tell its own past from a foreign word.**  Two pasts u, u' of J bits with equally many ones, the same later word r.
From slice 2E+3R-1 on every window is the same for ever.  Take r = u: in one world the device now reads its own past, in the other it does not. -/
theorem cannot_tell (J : Nat) (u u' r : Nat → Bool) (ones : cnt u J = cnt u' J) {R : Int} (r0 : 1 ≤ R)
    {n : Nat} (hn : 2 * E p q u J + 3 * R - 1 ≤ n) (x y : Int) {z : Int} (r1 : z ≤ R) (r2 : -R ≤ z) :
    World p q (after J u r) n x y z = World p q (after J u' r) n x y z := by
  have e1 := cnt_after J u r J (Nat.le_refl _)
  have e2 := cnt_after J u' r J (Nat.le_refl _)
  refine amnesia hq hp (after J u r) (after J u' r) J J (fun i => ?_) (by simp only [E]; omega) r0 (by simp only [E] at *; omega) x y r1 r2
  simp only [after]; rw [ite_eq_right (by omega), ite_eq_right (by omega), show J+i-J = i by omega]
end Reread
#print axioms Reread.again
#print axioms Reread.places
#print axioms Reread.soon
#print axioms Reread.reads_past_for_ever
#print axioms Reread.cannot_tell
