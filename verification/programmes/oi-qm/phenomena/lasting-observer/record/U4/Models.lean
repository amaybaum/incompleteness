/-! Finite models.  Each keeps one bit a for ever under faults chosen freely round by round, or shows which exported thing is forced. -/
namespace Models

/-! ## The code: three cells, at most one of them flipped per round -/
abbrev Cw := Bool × Bool × Bool
abbrev Sy := Bool × Bool          -- which cell is odd: (false,false) = none
def code (a : Bool) : Cw := (a, a, a)
/-- the fault e flips cell 1, 2, 3 or nothing -/
def hit : Sy → Cw → Cw
  | (true, false), (x, y, z) => (!x, y, z)
  | (true, true), (x, y, z) => (x, !y, z)
  | (false, true), (x, y, z) => (x, y, !z)
  | (false, false), d => d
def syn : Cw → Sy := fun (x, y, z) => (xor x y, xor y z)
def add : Sy → Sy → Sy := fun (a, b) (c, d) => (xor a c, xor b d)

theorem syn_hit (a : Bool) (e : Sy) : syn (hit e (code a)) = e := by
  rcases e with ⟨x, y⟩; cases a <;> cases x <;> cases y <;> rfl
theorem hit_hit (e : Sy) (d : Cw) : hit e (hit e d) = d := by
  rcases e with ⟨x, y⟩; rcases d with ⟨u, v, w⟩; cases x <;> cases y <;> simp [hit]
theorem add_self (e : Sy) (s : Sy) : add (add s e) e = s := by
  rcases e with ⟨x, y⟩; rcases s with ⟨u, v⟩; cases x <;> cases y <;> cases u <;> cases v <;> rfl

/-! ## M1. Irreversible rule: closed, nothing outside, bit kept for ever -/
def vote : Cw → Cw := fun (x, y, z) => let m := (x && y) || (x && z) || (y && z); (m, m, m)
def voteRun (e : Nat → Sy) (a : Bool) : Nat → Cw
  | 0 => code a
  | n+1 => vote (hit (e n) (voteRun e a n))
/-- the bit is kept, no outside exists, and the faults have left no trace anywhere (the state does not depend on e) -/
theorem vote_keeps (e a n) : voteRun e a n = code a := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [voteRun, ih]; rcases e n with ⟨x, y⟩; cases a <;> cases x <;> cases y <;> rfl

/-! ## The reversible repair step: write the syndrome into two helper cells, then correct -/
def repair : Cw × Sy → Cw × Sy := fun (d, h) => let h' := add h (syn d); (hit h' d, h')
def unrepair : Cw × Sy → Cw × Sy := fun (d, h) => let d' := hit h d; (d', add h (syn d'))
theorem repair_reversible (p) : unrepair (repair p) = p ∧ repair (unrepair p) = p := by
  obtain ⟨d, h⟩ := p
  constructor
  · simp only [repair, unrepair]; rw [hit_hit, add_self]
  · simp only [repair, unrepair]; rw [add_self, hit_hit]
theorem repair_code (a e) : repair (hit e (code a), (false, false)) = (code a, e) := by
  simp only [repair]; rw [syn_hit]
  have : add (false, false) e = e := by rcases e with ⟨x, y⟩; cases x <;> cases y <;> rfl
  rw [this, hit_hit]

/-! ## M2. Reversible rule, no outside; the errors themselves put the two helper cells back to 0 -/
def coolRun (e : Nat → Sy) (a : Bool) : Nat → Cw × Sy
  | 0 => (code a, (false, false))
  | n+1 => let p := repair (hit (e n) (coolRun e a n).1, (coolRun e a n).2); (p.1, (false, false))
theorem cool_keeps (e a n) : coolRun e a n = (code a, (false, false)) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [coolRun]; rw [ih, repair_code]
/-- control: without that reset the same closed device can lose the bit within three rounds -/
def hotRun (e : Nat → Sy) (a : Bool) : Nat → Cw × Sy
  | 0 => (code a, (false, false))
  | n+1 => repair (hit (e n) (hotRun e a n).1, (hotRun e a n).2)
theorem hot_loses : ∃ e e' : Nat → Sy, ∃ n, hotRun e true n = hotRun e' false n := by
  refine ⟨fun n => if n = 2 then (true, true) else (true, false), fun n => if n = 2 then (false, true) else (false, false), 3, ?_⟩
  decide

/-! ## M3. Clean tape: reversible, faults free.  Exported record = fault list; it never depends on a -/
def tapeRun (e : Nat → Sy) (a : Bool) : Nat → Cw × List Sy
  | 0 => (code a, [])
  | n+1 => let p := repair (hit (e n) (tapeRun e a n).1, (false, false)); (p.1, p.2 :: (tapeRun e a n).2)
def record (e : Nat → Sy) : Nat → List Sy
  | 0 => []
  | n+1 => e n :: record e n
theorem tape_keeps (e a n) : tapeRun e a n = (code a, record e n) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [tapeRun]; rw [ih, repair_code]; rfl
/-- the exported record is the complete fault history -/
theorem record_complete (e e' : Nat → Sy) (n) (h : record e n = record e' n) : ∀ i < n, e i = e' i := by
  induction n with
  | zero => intro i hi; omega
  | succ n ih =>
    simp only [record, List.cons.injEq] at h
    intro i hi
    by_cases k : i = n
    · subst k; exact h.1
    · exact ih h.2 i (by omega)
/-- every item can be fetched at any later round -/
theorem fetch (e : Nat → Sy) (a : Bool) (n i) (h : i < n) : (tapeRun e a n).2[n-1-i]? = some (e i) := by
  rw [tape_keeps]; show (record e n)[n-1-i]? = _
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases k : i = n
    · subst k; simp [record]
    · have := ih (by omega)
      rw [show n + 1 - 1 - i = (n - 1 - i) + 1 by omega]; simpa [record] using this
/-- a clockwork timetable (count up to k, then start again up to k+1) that shows every item to the observer again and again -/
def turn : Nat → Nat × Nat
  | 0 => (0, 0)
  | n+1 => if (turn n).2 < (turn n).1 then ((turn n).1, (turn n).2 + 1) else ((turn n).1 + 1, 0)
theorem sweep (k : Nat) (h : ∃ n, k ≤ n ∧ turn n = (k, 0)) : ∀ j, j ≤ k → ∃ n, k + j ≤ n ∧ turn n = (k, j) := by
  intro j; induction j with
  | zero => intro _; exact h
  | succ j ih =>
    intro hj; obtain ⟨n, h1, h2⟩ := ih (by omega)
    exact ⟨n+1, by omega, by simp only [turn, h2]; rw [if_pos (by omega)]⟩
theorem sweeps : ∀ k, ∃ n, k ≤ n ∧ turn n = (k, 0) := by
  intro k; induction k with
  | zero => exact ⟨0, by omega, rfl⟩
  | succ k ih =>
    obtain ⟨n, h1, h2⟩ := sweep k ih k (by omega)
    exact ⟨n+1, by omega, by simp only [turn, h2]; rw [if_neg (by omega)]⟩
/-- item i is due at arbitrarily late rounds, when it is already on the tape -/
theorem due_often (i N : Nat) : ∃ n, N ≤ n ∧ i < n ∧ (turn n).2 = i := by
  obtain ⟨n, h1, h2⟩ := sweep (N+i+1) (sweeps _) i (by omega)
  exact ⟨n, by omega, by omega, by rw [h2]⟩

/-! ## M4. The cause stays known outside: one unprotected cell, outside comes back to its first state -/
def ring (c : Nat → Bool) (k : Nat) (m : Bool) : Nat → Bool × Nat     -- outside: fault list c of period k, and a pointer
  | 0 => (m, 0)
  | n+1 => let p := ring c k m n; let struck := xor p.1 (c p.2); (xor struck (c p.2), (p.2 + 1) % k)
theorem ring_keeps (c k m n) : ring c k m n = (m, n % k) ∨ k = 0 := by
  by_cases h : k = 0
  · exact .inr h
  · left
    induction n with
    | zero => simp [ring]
    | succ n ih => simp only [ring]; rw [ih]; simp

/-! ## M5. Errors that hit both cells together: the bit is a relation.  Nothing outside, nothing repaired -/
def pairRun (e : Nat → Bool) (x y : Bool) : Nat → Bool × Bool
  | 0 => (x, y)
  | n+1 => let p := pairRun e x y n; (xor p.1 (e n), xor p.2 (e n))
theorem pair_keeps (e x y n) : xor (pairRun e x y n).1 (pairRun e x y n).2 = xor x y := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [← ih]; simp only [pairRun]
    generalize (pairRun e x y n).1 = p, (pairRun e x y n).2 = q, e n = r
    cases p <;> cases q <;> cases r <;> rfl
/-- and the fault history is gone from the whole world: only its parity is left -/
theorem pair_forgets : pairRun (fun n => n == 0) true false 2 = pairRun (fun n => n == 1) true false 2 := by decide

/-! ## M6. Exchange with a random outside: content leaves, the amount of disorder outside does not grow -/
def swap (p : Bool × Bool) : Bool × Bool := (p.2, p.1)
theorem swap_exports (m o : Bool) : (swap (m, o)).2 = m := rfl

/-! ## M7. Errors that only push 1 → 0.  Does the syndrome show the bit?  It depends on the code. -/
def down (i : Nat) (l : List Bool) : List Bool := l.set i false
/-- three equal cells: a 1 is hit visibly, a 0 never is -/
def cells3 (a : Bool) : List Bool := [a, a, a]
def syn3 (l : List Bool) : List Bool := [xor l[0]! l[1]!, xor l[1]! l[2]!]
/-- three pairs (a, not a): a hit pair reads 00 -/
def pairs3 (a : Bool) : List Bool := [a, !a, a, !a, a, !a]
def synP (l : List Bool) : List Bool := [l[0]! == l[1]!, l[2]! == l[3]!, l[4]! == l[5]!]
/-- how many of the equally likely places give syndrome s -/
def law3 (a : Bool) (s : List Bool) : Nat := ((List.range 3).filter fun i => syn3 (down i (cells3 a)) == s).length
def lawP (a : Bool) (s : List Bool) : Nat := ((List.range 6).filter fun i => synP (down i (pairs3 a)) == s).length
theorem copies_betray : law3 true [false, false] = 0 ∧ law3 false [false, false] = 3 := by decide
theorem pairs_silent : ∀ s ∈ [[false,false,false],[true,false,false],[false,true,false],[false,false,true],[true,true,false],[true,false,true],[false,true,true],[true,true,true]],
    lawP true s = lawP false s := by decide
/-- and one damaged pair never hides the bit -/
theorem pairs_readable : ∀ i ∈ List.range 6, ∀ a ∈ [true, false],
    let l := down i (pairs3 a); ((l[0]! && !l[1]!) || (l[2]! && !l[3]!) || (l[4]! && !l[5]!)) = a := by decide

/-! ## What is forced -/
/-- **Forgotten content leaves.**  F: everything that happens to observer and outside together (one-to-one).
If two starts end with the observer in the same state, the outside differs.  Hence all contents that have been used and wiped stand outside. -/
theorem wiped_leaves {S M O : Type} (F : S → M × O) (inj : ∀ s s', F s = F s' → s = s') {s s' : S} (ne : s ≠ s')
    (same : (F s).1 = (F s').1) : (F s).2 ≠ (F s').2 := fun h => ne (inj s s' (Prod.ext same h))
end Models
#print axioms Models.vote_keeps
#print axioms Models.repair_reversible
#print axioms Models.cool_keeps
#print axioms Models.hot_loses
#print axioms Models.tape_keeps
#print axioms Models.record_complete
#print axioms Models.fetch
#print axioms Models.due_often
#print axioms Models.ring_keeps
#print axioms Models.pair_keeps
#print axioms Models.pair_forgets
#print axioms Models.copies_betray
#print axioms Models.pairs_silent
#print axioms Models.pairs_readable
#print axioms Models.wiped_leaves
