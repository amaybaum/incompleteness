/-! Copying a complete cell state with an apparatus of which no single cell is known. Rounded rule, q = 2, infinite Z^3. Core Lean.
    The counterexample was proposed by Alex Maybaum; this file proves it for the whole infinite world.
    1. `flip_run`: flipping any of the four classes (parity of the site, older or newer slice) commutes with the dynamics.
    2. `copies`: the device that keeps a cell and makes two exact clones works for each of the 16 flipped preparations and each source state.
    3. `returns`: afterwards the whole world comes back at tick 12, for each of them.
    4. `uniform`: over the 16 preparations every apparatus cell takes each of its four states exactly four times. -/
namespace Corr
abbrev Sl := Int → Int → Int → Bool
def fire (n : Nat) : Bool := decide (2 ≤ n) && decide (n ≤ 4)
def cnt (C : Sl) (x y z : Int) : Nat :=
  (C (x+1) y z).toNat + (C (x-1) y z).toNat + (C x (y+1) z).toNat + (C x (y-1) z).toNat + (C x y (z+1)).toNat + (C x y (z-1)).toNat
def step (P C : Sl) : Sl := fun x y z => xor (P x y z) (fire (cnt C x y z))
def run (P C : Sl) : Nat → Sl × Sl
  | 0 => (P, C)
  | n+1 => ((run P C n).2, step (run P C n).1 (run P C n).2)
/-- a flip pattern: one bit for even sites, one for odd sites -/
def pat (e o : Bool) (x y z : Int) : Bool := if (x+y+z) % 2 = 0 then e else o
def flip (e o : Bool) (S : Sl) : Sl := fun x y z => xor (S x y z) (pat e o x y z)

theorem fire_sym (a b c d e f : Bool) :
    fire ((!a).toNat + (!b).toNat + (!c).toNat + (!d).toNat + (!e).toNat + (!f).toNat) = fire (a.toNat + b.toNat + c.toNat + d.toNat + e.toNat + f.toNat) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl
theorem pat_nb (e o : Bool) (x y z x' y' z' : Int) (h : (x'+y'+z') % 2 ≠ (x+y+z) % 2) : pat e o x' y' z' = pat o e x y z := by
  unfold pat; by_cases k : (x+y+z) % 2 = 0
  · rw [ite_eq_right (by omega), ite_eq_left k]
  · rw [ite_eq_left (by omega), ite_eq_right k]
theorem fire_flip (e o : Bool) (C : Sl) (x y z : Int) : fire (cnt (flip e o C) x y z) = fire (cnt C x y z) := by
  unfold cnt flip
  rw [pat_nb e o x y z (x+1) y z (by omega), pat_nb e o x y z (x-1) y z (by omega), pat_nb e o x y z x (y+1) z (by omega),
    pat_nb e o x y z x (y-1) z (by omega), pat_nb e o x y z x y (z+1) (by omega), pat_nb e o x y z x y (z-1) (by omega)]
  cases pat o e x y z
  · simp
  · simpa using fire_sym _ _ _ _ _ _
theorem step_flip (e o e' o' : Bool) (P C : Sl) : step (flip e o P) (flip e' o' C) = flip e o (step P C) := by
  funext x y z
  show xor (flip e o P x y z) (fire (cnt (flip e' o' C) x y z)) = xor (xor (P x y z) (fire (cnt C x y z))) (pat e o x y z)
  rw [fire_flip]; show xor (xor (P x y z) (pat e o x y z)) _ = _
  cases P x y z <;> cases pat e o x y z <;> cases fire (cnt C x y z) <;> rfl
/-- the four flips commute with the dynamics (stated for even ticks, where the slices are in their original order) -/
theorem flip_run (e o e' o' : Bool) (P C : Sl) (n : Nat) :
    run (flip e o P) (flip e' o' C) (2*n) = (flip e o (run P C (2*n)).1, flip e' o' (run P C (2*n)).2) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [show 2*(n+1) = 2*n+1+1 by omega]; simp only [run, ih, step_flip]

/-- known device: cells (1,2,0) and (-1,2,0) are 1 on both slices, the source holds s, all else 0 -/
def ini (s : Bool) : Sl := fun x y z => if z = 0 then (if x = 0 ∧ y = 0 then s else decide (y = 2 ∧ (x = 1 ∨ x = -1))) else false
/-- the correlated preparation: every apparatus cell of the known device is flipped with its class; the source holds s, chosen independently -/
def prep (s e o : Bool) : Sl := fun x y z => if x = 0 ∧ y = 0 ∧ z = 0 then s else xor (ini false x y z) (pat e o x y z)
theorem prep_eq (s e o : Bool) : prep s e o = flip e o (ini (xor s e)) := by
  funext x y z
  by_cases h : x = 0 ∧ y = 0 ∧ z = 0
  · obtain ⟨rfl, rfl, rfl⟩ := h; simp [prep, flip, ini, pat]
  · rw [prep, ite_eq_right h, flip]; congr 1
    unfold ini; by_cases hz : z = 0
    · rw [ite_eq_left hz, ite_eq_left hz, ite_eq_right (by omega), ite_eq_right (by omega)]
    · rw [ite_eq_right hz, ite_eq_right hz]

set_option maxRecDepth 100000 in
theorem keep : ∀ p c : Bool,
    ((run (ini p) (ini c) 4).1 0 0 0 = p ∧ (run (ini p) (ini c) 4).2 0 0 0 = c) ∧
    ((run (ini p) (ini c) 4).1 1 1 0 = p ∧ (run (ini p) (ini c) 4).2 1 1 0 = c) ∧
    ((run (ini p) (ini c) 4).1 (-1) 1 0 = p ∧ (run (ini p) (ini c) 4).2 (-1) 1 0 = c) := by decide

/-- the cell (x,y,z) holds the complete state (p,c) at tick n -/
def Holds (P C : Sl) (n : Nat) (x y z : Int) (p c : Bool) : Prop := (run P C n).1 x y z = p ∧ (run P C n).2 x y z = c
/-- original kept and two exact clones at tick 4, for each source state and each of the 16 preparations -/
theorem copies (p c e o e' o' : Bool) :
    Holds (prep p e o) (prep c e' o') 4 0 0 0 p c ∧ Holds (prep p e o) (prep c e' o') 4 1 1 0 p c ∧
    Holds (prep p e o) (prep c e' o') 4 (-1) 1 0 p c := by
  have k := keep (xor p e) (xor c e')
  unfold Holds; rw [prep_eq, prep_eq, show 4 = 2*2 from rfl, flip_run]
  simp only [show 2*2 = 4 from rfl, flip, k.1.1, k.1.2, k.2.1.1, k.2.1.2, k.2.2.1, k.2.2.2]
  simp [pat]

/-! ### The return: the known device stays in a 3 x 3 patch and comes back after 12 ticks -/
def box : List (Int × Int) := [(-1,0),(0,0),(1,0),(-1,1),(0,1),(1,1),(-1,2),(0,2),(1,2)]
/-- the slice whose 1s are exactly the listed cells of the plane z = 0 -/
def sl (L : List (Int × Int)) : Sl := fun x y z => decide (z = 0) && L.contains (x, y)
def nxt (A B : List (Int × Int)) : List (Int × Int) := box.filter fun r => step (sl A) (sl B) r.1 r.2 0
def tab (p c : Bool) : Nat → List (Int × Int) × List (Int × Int)
  | 0 => (box.filter fun r => ini p r.1 r.2 0, box.filter fun r => ini c r.1 r.2 0)
  | n+1 => ((tab p c n).2, nxt (tab p c n).1 (tab p c n).2)
def InBox (L : List (Int × Int)) : Prop := ∀ x y, L.contains (x, y) = true → -1 ≤ x ∧ x ≤ 1 ∧ 0 ≤ y ∧ y ≤ 2
theorem filter_in (f : Int × Int → Bool) : InBox (box.filter f) := by
  intro x y h
  rw [List.contains_iff_mem, List.mem_filter] at h
  have h1 := h.1
  simp only [box, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at h1
  omega
theorem sl_out {L : List (Int × Int)} (h : InBox L) (x y z : Int) (o : ¬(z = 0 ∧ -1 ≤ x ∧ x ≤ 1 ∧ 0 ≤ y ∧ y ≤ 2)) : sl L x y z = false := by
  unfold sl; by_cases hz : z = 0
  · cases k : L.contains (x, y)
    · simp
    · exact absurd ⟨hz, h x y k⟩ o
  · simp [hz]
theorem le_one (b : Bool) : b.toNat ≤ 1 := by cases b <;> decide
theorem fire_low {n : Nat} (h : n ≤ 1) : fire n = false := by
  have : n = 0 ∨ n = 1 := by omega
  rcases this with rfl | rfl <;> rfl
/-- a cell outside the patch has at most one neighbour in it -/
theorem out_low {L : List (Int × Int)} (h : InBox L) (x y z : Int) (o : ¬(z = 0 ∧ -1 ≤ x ∧ x ≤ 1 ∧ 0 ≤ y ∧ y ≤ 2)) : cnt (sl L) x y z ≤ 1 := by
  have a1 := sl_out h (x+1) y z; have a2 := sl_out h (x-1) y z; have a3 := sl_out h x (y+1) z
  have a4 := sl_out h x (y-1) z; have a5 := sl_out h x y (z+1); have a6 := sl_out h x y (z-1)
  have b1 := le_one (sl L (x+1) y z); have b2 := le_one (sl L (x-1) y z); have b3 := le_one (sl L x (y+1) z)
  have b4 := le_one (sl L x (y-1) z); have b5 := le_one (sl L x y (z+1)); have b6 := le_one (sl L x y (z-1))
  have z0 : ∀ b : Bool, b = false → b.toNat = 0 := by intro b hb; rw [hb]; rfl
  replace a1 := fun k => z0 _ (a1 k); replace a2 := fun k => z0 _ (a2 k); replace a3 := fun k => z0 _ (a3 k)
  replace a4 := fun k => z0 _ (a4 k); replace a5 := fun k => z0 _ (a5 k); replace a6 := fun k => z0 _ (a6 k)
  unfold cnt; omega
theorem step_sl {A B : List (Int × Int)} (hA : InBox A) (hB : InBox B) : step (sl A) (sl B) = sl (nxt A B) := by
  funext x y z
  by_cases o : z = 0 ∧ -1 ≤ x ∧ x ≤ 1 ∧ 0 ≤ y ∧ y ≤ 2
  · obtain ⟨rfl, h⟩ := o
    have m : (x, y) ∈ box := by simp only [box, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false]; omega
    have e : (nxt A B).contains (x, y) = step (sl A) (sl B) x y 0 := by
      rw [Bool.eq_iff_iff, List.contains_iff_mem, nxt, List.mem_filter]; simp [m]
    show _ = (decide ((0:Int) = 0) && (nxt A B).contains (x, y))
    rw [e]; simp
  · rw [sl_out (L := nxt A B) (by unfold nxt; exact filter_in _) x y z o]
    show xor (sl A x y z) (fire (cnt (sl B) x y z)) = false
    rw [sl_out hA x y z o, fire_low (out_low hB x y z o)]; rfl
theorem ini_sl (s : Bool) : ini s = sl (box.filter fun r => ini s r.1 r.2 0) := by
  funext x y z
  by_cases o : z = 0 ∧ -1 ≤ x ∧ x ≤ 1 ∧ 0 ≤ y ∧ y ≤ 2
  · obtain ⟨rfl, h⟩ := o
    have m : (x, y) ∈ box := by simp only [box, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false]; omega
    have e : (box.filter fun r => ini s r.1 r.2 0).contains (x, y) = ini s x y 0 := by
      rw [Bool.eq_iff_iff, List.contains_iff_mem, List.mem_filter]; simp [m]
    show _ = (decide ((0:Int) = 0) && List.contains _ (x, y))
    rw [e]; simp
  · rw [sl_out (filter_in _) x y z o]
    unfold ini; split
    · split
      · omega
      · exact decide_eq_false (by omega)
    · rfl
theorem tab_in (p c : Bool) (n : Nat) : InBox (tab p c n).1 ∧ InBox (tab p c n).2 := by
  induction n with
  | zero => simp only [tab]; exact ⟨filter_in _, filter_in _⟩
  | succ n ih => simp only [tab]; exact ⟨ih.2, by unfold nxt; exact filter_in _⟩
theorem run_tab (p c : Bool) (n : Nat) : run (ini p) (ini c) n = (sl (tab p c n).1, sl (tab p c n).2) := by
  induction n with
  | zero => show (ini p, ini c) = _; rw [ini_sl p, ini_sl c]; rfl
  | succ n ih => rw [run, ih]; simp only []; rw [step_sl (tab_in p c n).1 (tab_in p c n).2]; rfl
theorem tab_back : ∀ p c : Bool, tab p c 12 = tab p c 0 := by decide +kernel
theorem ini_back (p c : Bool) : run (ini p) (ini c) 12 = (ini p, ini c) := by
  rw [run_tab, tab_back]; simp only [tab]; rw [← ini_sl p, ← ini_sl c]
/-- the WHOLE world, source included, is back at tick 12, for each source state and each of the 16 preparations -/
theorem returns (p c e o e' o' : Bool) : run (prep p e o) (prep c e' o') 12 = (prep p e o, prep c e' o') := by
  rw [prep_eq, prep_eq, show 12 = 2*6 from rfl, flip_run]; simp only [show 2*6 = 12 from rfl, ini_back]

/-- over the 16 preparations each apparatus cell takes each of its four states exactly four times -/
def bits : List Bool := [false, true]
def preps : List (Bool × Bool × Bool × Bool) := bits.flatMap fun e => bits.flatMap fun o => bits.flatMap fun e' => bits.map fun o' => (e, o, e', o')
theorem uniform (x y z : Int) (h : ¬(x = 0 ∧ y = 0 ∧ z = 0)) (p c u v : Bool) :
    (preps.filter fun f => prep p f.1 f.2.1 x y z == u && prep c f.2.2.1 f.2.2.2 x y z == v).length = 4 := by
  simp only [prep, ite_eq_right h, pat]
  generalize ini false x y z = w
  by_cases k : (x+y+z) % 2 = 0
  · simp only [ite_eq_left k]; cases w <;> cases u <;> cases v <;> decide
  · simp only [ite_eq_right k]; cases w <;> cases u <;> cases v <;> decide
end Corr
#print axioms Corr.flip_run
#print axioms Corr.copies
#print axioms Corr.returns
#print axioms Corr.uniform
