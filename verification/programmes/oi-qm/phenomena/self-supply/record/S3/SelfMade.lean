/-! Knowledge made from inside (class d). Rounded rule, q = 2, the whole infinite Z^3. Core Lean 4.37.1. File written by gen.py.
    Six apparatus cells (x = 0,1; y = 0,1,2; z = 0) and one source cell S = (-1,0,0); everything else is 0.
    At tick -5 ten of the twelve apparatus slots are known, two (u and v) are unknown. The apparatus runs alone.
    `ignorance`: at tick 0 EVERY apparatus cell takes each of its four states for exactly one of the four (u,v): no cell is known at all.
    `copies`: then S is loaded with an unknown state (p,c). Seven ticks later S and the cell (-1,2,0) both show, as raw slot values, exactly what an
              undisturbed source would show at that tick (`undisturbed`), for all u, v, p, c.
    `returns`: 60 ticks after loading the whole infinite world is as it was at loading.
    `forever`: so one initial state serves any number of successive unknown sources. -/
set_option linter.deprecated false
namespace SelfMade
abbrev Sl := Int → Int → Int → Bool
def fire (n : Nat) : Bool := decide (2 ≤ n) && decide (n ≤ 4)
def cnt (C : Sl) (x y z : Int) : Nat :=
  (C (x+1) y z).toNat + (C (x-1) y z).toNat + (C x (y+1) z).toNat + (C x (y-1) z).toNat + (C x y (z+1)).toNat + (C x y (z-1)).toNat
def step (P C : Sl) : Sl := fun x y z => xor (P x y z) (fire (cnt C x y z))
/-- (older slice, newer slice) after n ticks -/
def run (P C : Sl) : Nat → Sl × Sl
  | 0 => (P, C)
  | n+1 => ((run P C n).2, step (run P C n).1 (run P C n).2)

/-! ### the 3 x 3 x 1 box -/
def In (x y z : Int) : Prop := -1 ≤ x ∧ x ≤ 1 ∧ 0 ≤ y ∧ y ≤ 2 ∧ z = 0
instance (x y z : Int) : Decidable (In x y z) := by unfold In; infer_instance
def emb (n : Nat) : Sl := fun x y z => if In x y z then n.testBit (3*(x+1)+y).toNat else false
theorem emb_out (n : Nat) {x y z : Int} (h : ¬ In x y z) : emb n x y z = false := if_neg h
theorem toNat_le (b : Bool) : b.toNat ≤ 1 := by cases b <;> decide
/-- a cell outside the box has at most one neighbour in it and never changes -/
theorem confined (n : Nat) {x y z : Int} (h : ¬ In x y z) : fire (cnt (emb n) x y z) = false := by
  have k : cnt (emb n) x y z ≤ 1 := by
    unfold cnt
    have e1 := toNat_le (emb n (x+1) y z); have e2 := toNat_le (emb n (x-1) y z); have e3 := toNat_le (emb n x (y+1) z)
    have e4 := toNat_le (emb n x (y-1) z); have e5 := toNat_le (emb n x y (z+1)); have e6 := toNat_le (emb n x y (z-1))
    have o : ∀ {a b c : Int}, ¬ In a b c → (emb n a b c).toNat = 0 := fun h => by rw [emb_out n h]; rfl
    by_cases h1 : In (x+1) y z
    · rw [o (a := x-1) (by unfold In at *; omega), o (a := x) (b := y+1) (by unfold In at *; omega), o (a := x) (b := y-1) (by unfold In at *; omega),
        o (a := x) (c := z+1) (by unfold In at *; omega), o (a := x) (c := z-1) (by unfold In at *; omega)]; omega
    by_cases h2 : In (x-1) y z
    · rw [o h1, o (a := x) (b := y+1) (by unfold In at *; omega), o (a := x) (b := y-1) (by unfold In at *; omega),
        o (a := x) (c := z+1) (by unfold In at *; omega), o (a := x) (c := z-1) (by unfold In at *; omega)]; omega
    by_cases h3 : In x (y+1) z
    · rw [o h1, o h2, o (a := x) (b := y-1) (by unfold In at *; omega),
        o (a := x) (c := z+1) (by unfold In at *; omega), o (a := x) (c := z-1) (by unfold In at *; omega)]; omega
    by_cases h4 : In x (y-1) z
    · rw [o h1, o h2, o h3, o (a := x) (c := z+1) (by unfold In at *; omega), o (a := x) (c := z-1) (by unfold In at *; omega)]; omega
    by_cases h5 : In x y (z+1)
    · rw [o h1, o h2, o h3, o h4, o (a := x) (c := z-1) (by unfold In at *; omega)]; omega
    rw [o h1, o h2, o h3, o h4, o h5]; omega
  unfold fire; rw [decide_eq_false (by omega)]; rfl
def bt (n i : Nat) : Nat := (n.testBit i).toNat
/-- number of excited neighbours of the nine cells, by number -/
def nbs (n : Nat) : List Nat := [bt n 3 + bt n 1, bt n 4 + bt n 2 + bt n 0, bt n 5 + bt n 1, bt n 6 + bt n 0 + bt n 4, bt n 7 + bt n 1 + bt n 5 + bt n 3,
  bt n 8 + bt n 2 + bt n 4, bt n 3 + bt n 7, bt n 4 + bt n 8 + bt n 6, bt n 5 + bt n 7]
def ok (a b c : Nat) : Bool := (List.range 9).all fun i => c.testBit i == xor (a.testBit i) (fire ((nbs b).getD i 0))
theorem cells {x y z : Int} (h : In x y z) : z = 0 ∧ ((x = -1 ∧ y = 0) ∨ (x = -1 ∧ y = 1) ∨ (x = -1 ∧ y = 2) ∨ (x = 0 ∧ y = 0) ∨ (x = 0 ∧ y = 1) ∨ (x = 0 ∧ y = 2) ∨
    (x = 1 ∧ y = 0) ∨ (x = 1 ∧ y = 1) ∨ (x = 1 ∧ y = 2)) := by unfold In at h; omega
theorem step_emb {a b c : Nat} (h : ok a b c = true) : step (emb a) (emb b) = emb c := by
  funext x y z
  by_cases i : In x y z
  · have g : ∀ j, j < 9 → c.testBit j = xor (a.testBit j) (fire ((nbs b).getD j 0)) := fun j hj => by
      have := List.all_eq_true.1 h j (List.mem_range.2 hj); simpa using this
    obtain ⟨rfl, h⟩ := cells i
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt]) (g 0 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt]) (g 1 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt]) (g 2 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt]) (g 3 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt]) (g 4 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt]) (g 5 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt]) (g 6 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt]) (g 7 (by decide)).symm
    · exact .trans (by simp [step, emb, In, cnt, nbs, bt]) (g 8 (by decide)).symm
  · show xor (emb a x y z) (fire (cnt (emb b) x y z)) = emb c x y z
    rw [confined b i, emb_out a i, emb_out c i]; rfl
/-- a list of box states in which every three neighbours obey the rule -/
def good (L : List Nat) (n : Nat) : Bool := (List.range n).all fun i => ok (L.getD i 0) (L.getD (i+1) 0) (L.getD (i+2) 0)
theorem follow {L : List Nat} {N : Nat} (h : good L N = true) : ∀ n, n ≤ N → run (emb (L.getD 0 0)) (emb (L.getD 1 0)) n = (emb (L.getD n 0), emb (L.getD (n+1) 0))
  | 0, _ => rfl
  | n+1, k => by
    have s := List.all_eq_true.1 h n (List.mem_range.2 (by omega))
    simp only [run, follow h n (by omega), step_emb s]

/-! ### the device -/
/-- older slice at tick -5: known. -/
def startP : Sl := fun x y z => decide (z = 0 ∧ y = 1 ∧ (x = 0 ∨ x = 1))
/-- newer slice at tick -5: the four corners of the apparatus are 1, the two middle cells hold the unknown bits u and v. -/
def startC (u v : Bool) : Sl := fun x y z =>
  if z = 0 ∧ x = 0 ∧ y = 1 then u else if z = 0 ∧ x = 1 ∧ y = 1 then v else decide (z = 0 ∧ (x = 0 ∨ x = 1) ∧ (y = 0 ∨ y = 2))
def load (s : Bool) (A : Sl) : Sl := fun x y z => if x = -1 ∧ y = 0 ∧ z = 0 then s else A x y z
/-- the apparatus as it has made itself at tick 0 -/
def ready (u v : Bool) : Sl × Sl := run startP (startC u v) 5

def pre : Bool → Bool → List Nat
  | false, false => [144, 360, 0, 360, 144, 360, 0]
  | false, true => [144, 488, 320, 360, 464, 448, 336]
  | true, false => [144, 376, 40, 360, 184, 56, 168]
  | true, true => [144, 504, 360, 360, 504, 144, 504]
def tr : Bool → Bool → Bool → Bool → List Nat
  | false, false, false, false => [360, 0, 360, 144, 360, 0, 360, 144, 360, 0, 360, 144, 360, 0, 360, 144, 360, 0, 360, 144, 360, 0, 360, 144, 360, 0, 360, 144, 360, 0, 360, 144, 360, 0, 360, 144, 360, 0, 360, 144, 360, 0, 360, 144, 360, 0, 360, 144, 360, 0, 360, 144, 360, 0, 360, 144, 360, 0, 360, 144, 360, 0]
  | false, false, false, true => [360, 1, 360, 145, 354, 5, 352, 133, 354, 17, 360, 129, 360, 17, 354, 133, 352, 5, 354, 145, 360, 1, 360, 145, 354, 5, 352, 133, 354, 17, 360, 129, 360, 17, 354, 133, 352, 5, 354, 145, 360, 1, 360, 145, 354, 5, 352, 133, 354, 17, 360, 129, 360, 17, 354, 133, 352, 5, 354, 145, 360, 1]
  | false, false, true, false => [361, 0, 361, 152, 313, 34, 301, 16, 301, 34, 313, 152, 361, 0, 361, 152, 313, 34, 301, 16, 301, 34, 313, 152, 361, 0, 361, 152, 313, 34, 301, 16, 301, 34, 313, 152, 361, 0, 361, 152, 313, 34, 301, 16, 301, 34, 313, 152, 361, 0, 361, 152, 313, 34, 301, 16, 301, 34, 313, 152, 361, 0]
  | false, false, true, true => [361, 1, 361, 153, 307, 39, 293, 5, 295, 51, 313, 137, 361, 17, 355, 141, 305, 39, 295, 17, 301, 35, 313, 153, 355, 5, 353, 141, 307, 51, 301, 1, 301, 51, 307, 141, 353, 5, 355, 153, 313, 35, 301, 17, 295, 39, 305, 141, 355, 17, 361, 137, 313, 51, 295, 5, 293, 39, 307, 153, 361, 1]
  | false, true, false, false => [448, 336, 360, 448, 488, 16, 488, 448, 360, 336, 448, 464, 360, 320, 488, 144, 488, 320, 360, 464, 448, 336, 360, 448, 488, 16, 488, 448, 360, 336, 448, 464, 360, 320, 488, 144, 488, 320, 360, 464, 448, 336, 360, 448, 488, 16, 488, 448, 360, 336, 448, 464, 360, 320, 488, 144, 488, 320, 360, 464, 448, 336]
  | false, true, false, true => [448, 337, 362, 452, 458, 277, 352, 405, 458, 324, 362, 465, 448, 337, 362, 452, 458, 277, 352, 405, 458, 324, 362, 465, 448, 337, 362, 452, 458, 277, 352, 405, 458, 324, 362, 465, 448, 337, 362, 452, 458, 277, 352, 405, 458, 324, 362, 465, 448, 337, 362, 452, 458, 277, 352, 405, 458, 324, 362, 465, 448, 337]
  | false, true, true, false => [449, 336, 361, 456, 441, 50, 429, 320, 301, 370, 401, 472, 361, 320, 489, 152, 441, 354, 301, 336, 389, 370, 313, 456, 489, 16, 489, 456, 313, 370, 389, 336, 301, 354, 441, 152, 489, 320, 361, 472, 401, 370, 301, 320, 429, 50, 441, 456, 361, 336, 449, 472, 313, 354, 429, 16, 429, 354, 313, 472, 449, 336]
  | false, true, true, true => [449, 337, 363, 460, 411, 311, 293, 277, 399, 358, 315, 473, 449, 337, 363, 460, 411, 311, 293, 277, 399, 358, 315, 473, 449, 337, 363, 460, 411, 311, 293, 277, 399, 358, 315, 473, 449, 337, 363, 460, 411, 311, 293, 277, 399, 358, 315, 473, 449, 337, 363, 460, 411, 311, 293, 277, 399, 358, 315, 473, 449, 337]
  | true, false, false, false => [56, 168, 360, 56, 376, 128, 376, 56, 360, 168, 56, 184, 360, 40, 376, 144, 376, 40, 360, 184, 56, 168, 360, 56, 376, 128, 376, 56, 360, 168, 56, 184, 360, 40, 376, 144, 376, 40, 360, 184, 56, 168, 360, 56, 376, 128, 376, 56, 360, 168, 56, 184, 360, 40, 376, 144, 376, 40, 360, 184, 56, 168]
  | true, false, false, true => [56, 169, 360, 57, 370, 133, 368, 45, 354, 185, 56, 169, 360, 57, 370, 133, 368, 45, 354, 185, 56, 169, 360, 57, 370, 133, 368, 45, 354, 185, 56, 169, 360, 57, 370, 133, 368, 45, 354, 185, 56, 169, 360, 57, 370, 133, 368, 45, 354, 185, 56, 169, 360, 57, 370, 133, 368, 45, 354, 185, 56, 169]
  | true, false, true, false => [57, 168, 361, 48, 361, 168, 57, 178, 301, 128, 301, 178, 57, 168, 361, 48, 361, 168, 57, 178, 301, 128, 301, 178, 57, 168, 361, 48, 361, 168, 57, 178, 301, 128, 301, 178, 57, 168, 361, 48, 361, 168, 57, 178, 301, 128, 301, 178, 57, 168, 361, 48, 361, 168, 57, 178, 301, 128, 301, 178, 57, 168]
  | true, false, true, true => [57, 169, 361, 49, 355, 173, 49, 167, 295, 145, 301, 163, 57, 185, 355, 37, 353, 173, 51, 179, 301, 129, 301, 179, 51, 173, 353, 37, 355, 185, 57, 163, 301, 145, 295, 167, 49, 173, 355, 49, 361, 169, 57, 179, 295, 133, 293, 167, 51, 185, 361, 33, 361, 185, 51, 167, 293, 133, 295, 179, 57, 169]
  | true, true, false, false => [144, 504, 360, 360, 504, 144, 504, 360, 360, 504, 144, 504, 360, 360, 504, 144, 504, 360, 360, 504, 144, 504, 360, 360, 504, 144, 504, 360, 360, 504, 144, 504, 360, 360, 504, 144, 504, 360, 360, 504, 144, 504, 360, 360, 504, 144, 504, 360, 360, 504, 144, 504, 360, 360, 504, 144, 504, 360, 360, 504, 144, 504]
  | true, true, false, true => [144, 505, 362, 364, 474, 405, 368, 317, 458, 492, 58, 505, 448, 377, 378, 452, 474, 317, 352, 445, 154, 492, 362, 377, 464, 465, 378, 364, 458, 445, 48, 445, 458, 364, 378, 465, 464, 377, 362, 492, 154, 445, 352, 317, 474, 452, 378, 377, 448, 505, 58, 492, 458, 317, 368, 405, 474, 364, 362, 505, 144, 505]
  | true, true, true, false => [145, 504, 361, 352, 489, 184, 185, 482, 301, 464, 389, 498, 57, 488, 489, 48, 489, 488, 57, 498, 389, 464, 301, 482, 185, 184, 489, 352, 361, 504, 145, 498, 301, 448, 429, 178, 185, 488, 361, 368, 449, 504, 57, 482, 429, 144, 429, 482, 57, 504, 449, 368, 361, 488, 185, 178, 429, 448, 301, 498, 145, 504]
  | true, true, true, true => [145, 505, 363, 356, 459, 445, 49, 439, 399, 452, 303, 499, 145, 505, 363, 356, 459, 445, 49, 439, 399, 452, 303, 499, 145, 505, 363, 356, 459, 445, 49, 439, 399, 452, 303, 499, 145, 505, 363, 356, 459, 445, 49, 439, 399, 452, 303, 499, 145, 505, 363, 356, 459, 445, 49, 439, 399, 452, 303, 499, 145, 505]
theorem startP_eq : startP = emb 144 := by
  funext x y z
  by_cases i : In x y z
  · obtain ⟨rfl, h⟩ := cells i
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> decide
  · rw [emb_out _ i]; exact decide_eq_false (by unfold In at i; omega)
theorem startC_eq (u v : Bool) : startC u v = emb ((pre u v).getD 1 0) := by
  funext x y z
  by_cases i : In x y z
  · obtain ⟨rfl, h⟩ := cells i
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> revert u v <;> decide
  · rw [emb_out _ i]; unfold startC; unfold In at i; rw [if_neg (by omega), if_neg (by omega)]; exact decide_eq_false (by omega)
theorem ready_eq (u v : Bool) : ready u v = (emb ((pre u v).getD 5 0), emb ((pre u v).getD 6 0)) := by
  have g : good (pre u v) 5 = true := by revert u v; decide
  have h0 : (pre u v).getD 0 0 = 144 := by revert u v; decide
  have := follow g 5 (by decide)
  rwa [h0, ← startP_eq, ← startC_eq] at this
/-- the four states of the pair (older, newer) of the cell (x,y,0) over the four unknown (u,v) -/
def seen (x y : Int) : List (Bool × Bool) :=
  [(false,false),(false,true),(true,false),(true,true)].map fun w => ((ready w.1 w.2).1 x y 0, (ready w.1 w.2).2 x y 0)
/-- at tick 0 no apparatus cell is known: each takes each of its four states exactly once -/
theorem ignorance (x y : Int) (hx : x = 0 ∨ x = 1) (hy : y = 0 ∨ y = 1 ∨ y = 2) (older newer : Bool) : (seen x y).count (older, newer) = 1 := by
  simp only [seen, ready_eq]
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl | rfl <;> revert older newer <;> decide
/-- everything else, the source cell included, is 0 at tick 0 -/
theorem quiet (u v : Bool) (x y z : Int) (h : ¬ (0 ≤ x ∧ x ≤ 1 ∧ 0 ≤ y ∧ y ≤ 2 ∧ z = 0)) : (ready u v).1 x y z = false ∧ (ready u v).2 x y z = false := by
  rw [ready_eq]
  by_cases i : In x y z
  · obtain ⟨rfl, k⟩ := cells i
    have : x = -1 := by omega
    subst this
    rcases k with ⟨_, rfl⟩ | ⟨_, rfl⟩ | ⟨_, rfl⟩ | k | k | k | k | k | k <;> first | (exact absurd k.1 (by decide)) | (revert u v; decide)
  · exact ⟨emb_out _ i, emb_out _ i⟩
theorem load_eq (s : Bool) (n m : Nat) (h0 : m.testBit 0 = s) (h : ∀ j, j < 9 → j ≠ 0 → m.testBit j = n.testBit j) : load s (emb n) = emb m := by
  funext x y z; unfold load
  by_cases k : x = -1 ∧ y = 0 ∧ z = 0
  · obtain ⟨rfl, rfl, rfl⟩ := k; rw [if_pos (by simp)]; simpa [emb, In] using h0.symm
  · rw [if_neg k]; unfold emb
    by_cases i : In x y z
    · rw [if_pos i, if_pos i]; exact (h _ (by unfold In at i; omega) (by unfold In at i; omega)).symm
    · rw [if_neg i, if_neg i]
theorem loaded (u v p c : Bool) : load p (ready u v).1 = emb ((tr u v p c).getD 0 0) ∧ load c (ready u v).2 = emb ((tr u v p c).getD 1 0) := by
  rw [ready_eq]
  exact ⟨load_eq _ _ _ (by revert u v p c; decide) (by revert u v p c; decide), load_eq _ _ _ (by revert u v p c; decide) (by revert u v p c; decide)⟩
set_option maxRecDepth 100000 in
theorem tr_good : ∀ u v p c, good (tr u v p c) 60 = true := by decide +kernel
theorem run_eq (u v p c : Bool) (n : Nat) (h : n ≤ 60) :
    run (load p (ready u v).1) (load c (ready u v).2) n = (emb ((tr u v p c).getD n 0), emb ((tr u v p c).getD (n+1) 0)) := by
  rw [(loaded u v p c).1, (loaded u v p c).2]; exact follow (tr_good u v p c) n h
theorem run_head (P C : Sl) : ∀ n, run P C (n+1) = run C (step P C) n
  | 0 => rfl
  | n+1 => by rw [run, run_head P C n]; rfl
theorem step_back (P C : Sl) : step (step P C) C = P := by
  funext x y z; simp [step, Bool.xor_assoc]
/-- the rule runs backwards when the two slices are exchanged -/
theorem reversed (P C : Sl) : ∀ n, run (run P C n).2 (run P C n).1 n = (C, P)
  | 0 => rfl
  | n+1 => by rw [run_head]; simp only [run]; rw [step_back]; exact reversed P C n
/-- **Known cells from correlations.** Exchange the two slices of the tick-0 apparatus: still no single cell is known (`ignorance`). After 5 ticks of
its own running ten of its twelve slots hold known values, the older slice being `startC u v`, the newer one `startP`. -/
theorem distil (u v : Bool) : run (ready u v).2 (ready u v).1 5 = (startC u v, startP) := reversed _ _ 5
/-- a source that nobody touches shows (c,p) at tick 7 -/
theorem undisturbed (p c : Bool) : (run (load p (emb 0)) (load c (emb 0)) 7).1 (-1) 0 0 = c ∧ (run (load p (emb 0)) (load c (emb 0)) 7).2 (-1) 0 0 = p := by
  have e : ∀ s, load s (emb 0) = emb s.toNat := fun s => load_eq s 0 _ (by cases s <;> rfl) (by cases s <;> decide)
  have := follow (L := [p.toNat, c.toNat, p.toNat, c.toNat, p.toNat, c.toNat, p.toNat, c.toNat, p.toNat]) (N := 7) (by cases p <;> cases c <;> decide) 7 (by decide)
  rw [e, e]; simp only [List.getD_cons_zero, List.getD_cons_succ] at this; rw [this]; cases p <;> cases c <;> decide
/-- **Copy.** The original and the cell (-1,2,0) both hold the complete state at tick 7, whatever u and v are. -/
theorem copies (u v p c : Bool) :
    let W := run (load p (ready u v).1) (load c (ready u v).2) 7
    (W.1 (-1) 0 0 = c ∧ W.2 (-1) 0 0 = p) ∧ (W.1 (-1) 2 0 = c ∧ W.2 (-1) 2 0 = p) := by
  simp only [run_eq u v p c 7 (by decide)]; revert u v p c; decide
/-- **Exact return** of the whole infinite world. -/
theorem returns (u v p c : Bool) : run (load p (ready u v).1) (load c (ready u v).2) 60 = (load p (ready u v).1, load c (ready u v).2) := by
  rw [run_eq u v p c 60 (by decide), (loaded u v p c).1, (loaded u v p c).2]
  have : (tr u v p c).getD 60 0 = (tr u v p c).getD 0 0 ∧ (tr u v p c).getD 61 0 = (tr u v p c).getD 1 0 := by revert u v p c; decide
  rw [this.1, this.2]
/-- world at the start of use k: every 60 ticks the source cell receives a new state, nothing else is ever touched -/
def world (u v : Bool) (src : Nat → Bool × Bool) : Nat → Sl × Sl
  | 0 => (load (src 0).1 (ready u v).1, load (src 0).2 (ready u v).2)
  | k+1 => let W := run (world u v src k).1 (world u v src k).2 60; (load (src (k+1)).1 W.1, load (src (k+1)).2 W.2)
theorem load_load (s t : Bool) (A : Sl) : load s (load t A) = load s A := by
  funext x y z; unfold load; by_cases k : x = -1 ∧ y = 0 ∧ z = 0 <;> simp [k]
theorem world_eq (u v : Bool) (src : Nat → Bool × Bool) : ∀ k, world u v src k = (load (src k).1 (ready u v).1, load (src k).2 (ready u v).2)
  | 0 => rfl
  | k+1 => by simp only [world, world_eq u v src k, returns, load_load]
/-- **Indefinite operation**: the same initial preparation copies every one of infinitely many successive unknown sources. -/
theorem forever (u v : Bool) (src : Nat → Bool × Bool) (k : Nat) :
    let W := run (world u v src k).1 (world u v src k).2 7
    (W.1 (-1) 0 0 = (src k).2 ∧ W.2 (-1) 0 0 = (src k).1) ∧ (W.1 (-1) 2 0 = (src k).2 ∧ W.2 (-1) 2 0 = (src k).1) := by
  simp only [world_eq]; exact copies u v (src k).1 (src k).2
end SelfMade
#print axioms SelfMade.ignorance
#print axioms SelfMade.quiet
#print axioms SelfMade.undisturbed
#print axioms SelfMade.distil
#print axioms SelfMade.copies
#print axioms SelfMade.returns
#print axioms SelfMade.forever
