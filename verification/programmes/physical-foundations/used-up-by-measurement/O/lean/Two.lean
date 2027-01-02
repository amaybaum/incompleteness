import GateRod
/-! Two AND devices on ONE question lane, in space.  Device 1 (height 0) is the device of #2145 and joins lanes a and b.
Device 2 (height h) is its mirror image on the other side of lane a and joins lanes a and m.
Result: for ALL contents of the three lanes that satisfy the two shield conditions the lane programme solves the raw rule at every cell and tick. -/
namespace Two
open Copies Gate

/-- a lane with a wrong contact cell beside it at heights given by f (height 0) and g (height h) -/
def orz (l : Int → Bool) (z : Int) : Nat := (l (z-1)).toNat + (l (z+1)).toNat

/-- the lane programme -/
structure Net (h : Int) where
  a : Nat → Int → Bool
  b : Nat → Int → Bool
  m : Nat → Int → Bool
  f : Nat → Bool
  g : Nat → Bool
  ha : ∀ n z, a (n+2) z = xor (a n z) (decide (orz (a (n+1)) z > (decide (z = 0) && f (n+1)).toNat + (decide (z = h) && g (n+1)).toNat))
  hb : ∀ n z, b (n+2) z = xor (b n z) (decide (orz (b (n+1)) z > (decide (z = 0) && f (n+1)).toNat))
  hm : ∀ n z, m (n+2) z = xor (m n z) (decide (orz (m (n+1)) z > (decide (z = h) && g (n+1)).toNat))
  hf : ∀ n, f (n+2) = xor (f n) (decide ((n+1) % 2 = 0) && (a (n+1) 0 && b (n+1) 0))
  hg : ∀ n, g (n+2) = xor (g n) (decide ((n+1) % 2 = 0) && (a (n+1) h && m (n+1) h))
  sf : ∀ n, f n = true → ∀ z, z = 1 ∨ z = -1 → (a n z || b n z) = true
  sg : ∀ n, g n = true → ∀ z, z = 1 ∨ z = -1 → (a n (h+z) || m n (h+z)) = true

variable {h : Int} (N : Net h)

def sp (x y : Int) : Bool :=
  decide (x = 0 ∧ y = 1) || decide (x = 1 ∧ y = 1) || decide (x = 1 ∧ y = 0) || decide (x = 2 ∧ y = 1) || decide (x = -1 ∧ y = 1) || decide (x = -2 ∧ y = 1) || decide (x = -1 ∧ y = 2) ||
  decide (x = -4 ∧ y = 1) || decide (x = -5 ∧ y = 1) || decide (x = -5 ∧ y = 2) || decide (x = -6 ∧ y = 1) || decide (x = -3 ∧ y = 1) || decide (x = -3 ∧ y = 0)

/-- all wrong cells -/
def M (n : Nat) (x y z : Int) : Bool :=
  if x = 0 ∧ y = 1 then decide (H n z)
  else if x = 1 ∧ y = 1 then decide (C n z)
  else if x = 1 ∧ y = 0 then decide (D n z)
  else if x = 2 ∧ y = 1 then decide (D' n z)
  else if x = -1 ∧ y = 1 then decide (z = 0) && N.f n
  else if x = -2 ∧ y = 1 then N.a n z
  else if x = -1 ∧ y = 2 then N.b n z
  else if x = -4 ∧ y = 1 then decide (H n (z-h))
  else if x = -5 ∧ y = 1 then decide (C n (z-h))
  else if x = -5 ∧ y = 2 then decide (D n (z-h))
  else if x = -6 ∧ y = 1 then decide (D' n (z-h))
  else if x = -3 ∧ y = 1 then decide (z = h) && N.g n
  else if x = -3 ∧ y = 0 then N.m n z
  else false

theorem far (n x y z) (k : sp x y = false) : M N n x y z = false := by
  simp only [sp, Bool.or_eq_false_iff, decide_eq_false_iff_not] at k
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨k1, k2⟩, k3⟩, k4⟩, k5⟩, k6⟩, k7⟩, k8⟩, k9⟩, k10⟩, k11⟩, k12⟩, k13⟩ := k
  unfold M
  rw [ite_eq_right k1, ite_eq_right k2, ite_eq_right k3, ite_eq_right k4, ite_eq_right k5, ite_eq_right k6, ite_eq_right k7, ite_eq_right k8,
    ite_eq_right k9, ite_eq_right k10, ite_eq_right k11, ite_eq_right k12, ite_eq_right k13]

/-- what a cell does with n wrong neighbours above/below and k wrong side neighbours -/
def tog (n k : Nat) : Bool := decide (n > k ∨ k ≥ n+3)
theorem law_of (w : Nat → Int → Int → Int → Bool) (n x y z) (k : Nat)
    (hk : (w (n+1) (x-1) y z).toNat + (w (n+1) (x+1) y z).toNat + (w (n+1) x (y-1) z).toNat + (w (n+1) x (y+1) z).toNat = k)
    (e : w (n+2) x y z = xor (w n x y z) (tog ((w (n+1) x y (z-1)).toNat + (w (n+1) x y (z+1)).toNat) k)) : LawAt w n x y z := by
  subst hk; exact e

-- the columns of the source, taken from the proof of #2145 with empty lanes
abbrev E0 : Int → Bool := fun _ => false
theorem shE : Shield E0 E0 E0 E0 := by
  have : ∀ n, (run E0 E0 E0 E0 n).a = E0 ∧ (run E0 E0 E0 E0 n).f = false ∧ (run E0 E0 E0 E0 (n+1)).a = E0 ∧ (run E0 E0 E0 E0 (n+1)).f = false := by
    intro n
    induction n with
    | zero => exact ⟨rfl, rfl, rfl, rfl⟩
    | succ n ih =>
      refine ⟨ih.2.2.1, ih.2.2.2, ?_, ?_⟩
      · funext z; rw [show n+1+1 = n+2 from rfl, a_step, ih.1, ih.2.2.1]; simp [E0]
      · rw [show n+1+1 = n+2 from rfl, f_step, ih.2.1, ih.2.2.1]; simp [E0]
  intro n hf; rw [(this n).2.1] at hf; exact absurd hf (by decide)

theorem cD (n z) : decide (D (n+2) z) = xor (decide (D n z)) (tog ((decide (D (n+1) (z-1))).toNat + (decide (D (n+1) (z+1))).toNat) (decide (C (n+1) z)).toNat) := by
  have := lD E0 E0 E0 E0 n z
  unfold LawAt kk at this; dsimp only at this
  rw [show (1:Int)+1 = 2 by omega, show (1:Int)-1 = 0 by omega, show (0:Int)+1 = 1 by omega,
    Gate.far _ _ _ _ _ 0 0 _ (by unfold Sp; omega), Gate.far _ _ _ _ _ 2 0 _ (by unfold Sp; omega), Gate.far _ _ _ _ _ 1 (0-1) _ (by unfold Sp; omega)] at this
  simpa only [Gate.cD, Gate.cC, tog, Bool.toNat_false, Nat.zero_add] using this
theorem cD' (n z) : decide (D' (n+2) z) = xor (decide (D' n z)) (tog ((decide (D' (n+1) (z-1))).toNat + (decide (D' (n+1) (z+1))).toNat) (decide (C (n+1) z)).toNat) := by
  have := lD' E0 E0 E0 E0 n z
  unfold LawAt kk at this; dsimp only at this
  rw [show (2:Int)+1 = 3 by omega, show (2:Int)-1 = 1 by omega, show (1:Int)+1 = 2 by omega, show (1:Int)-1 = 0 by omega,
    Gate.far _ _ _ _ _ 3 1 _ (by unfold Sp; omega), Gate.far _ _ _ _ _ 2 0 _ (by unfold Sp; omega), Gate.far _ _ _ _ _ 2 2 _ (by unfold Sp; omega)] at this
  simpa only [Gate.cD', Gate.cC, tog, Bool.toNat_false, Nat.zero_add, Nat.add_zero] using this
theorem cC (n z) : decide (C (n+2) z) = xor (decide (C n z)) (tog ((decide (C (n+1) (z-1))).toNat + (decide (C (n+1) (z+1))).toNat)
    ((decide (H (n+1) z)).toNat + (decide (D' (n+1) z)).toNat + (decide (D (n+1) z)).toNat)) := by
  have := lC E0 E0 E0 E0 n z
  unfold LawAt kk at this; dsimp only at this
  rw [show (1:Int)+1 = 2 by omega, show (1:Int)-1 = 0 by omega, Gate.far _ _ _ _ _ 1 2 _ (by unfold Sp; omega)] at this
  simpa only [Gate.cD', Gate.cC, Gate.cD, Gate.cH, tog, Bool.toNat_false, Nat.add_zero] using this
set_option maxHeartbeats 4000000 in
theorem cH (n z) (f : Bool) : decide (H (n+2) z) = xor (decide (H n z)) (tog ((decide (H (n+1) (z-1))).toNat + (decide (H (n+1) (z+1))).toNat)
    ((decide (z = 0) && f).toNat + (decide (C (n+1) z)).toNat)) := by
  unfold tog
  rcases zcases z with h | h | h | h | h | h | h <;> (try subst h) <;> col <;> cases f <;> go

theorem lane1 : ∀ a b c d : Bool, decide (a.toNat + b.toNat > c.toNat + d.toNat) = tog (a.toNat + b.toNat) (c.toNat + d.toNat) := by decide
theorem lane2 : ∀ a b c : Bool, decide (a.toNat + b.toNat > c.toNat) = tog (a.toNat + b.toNat) c.toNat := by decide
theorem con0 : ∀ a b c : Bool, (c && (a && b)) = tog (false.toNat + false.toNat) (a.toNat + c.toNat + b.toNat) := by decide
theorem con1 : ∀ a b c : Bool, (c = true → (a || b) = true) → false = tog (c.toNat + false.toNat) (a.toNat + b.toNat) ∧ false = tog (false.toNat + c.toNat) (a.toNat + b.toNat) := by decide
theorem con2 : ∀ a b : Bool, false = tog (false.toNat + false.toNat) (a.toNat + b.toNat) := by decide

section
theorem v (n z) : M N n 0 1 z = decide (H n z) := by simp [M]
theorem v2 (n z) : M N n 1 1 z = decide (C n z) := by simp [M]
theorem v3 (n z) : M N n 1 0 z = decide (D n z) := by simp [M]
theorem v4 (n z) : M N n 2 1 z = decide (D' n z) := by simp [M]
theorem v5 (n z) : M N n (-1) 1 z = (decide (z = 0) && N.f n) := by simp [M]
theorem v6 (n z) : M N n (-2) 1 z = N.a n z := by simp [M]
theorem v7 (n z) : M N n (-1) 2 z = N.b n z := by simp [M]
theorem v8 (n z) : M N n (-4) 1 z = decide (H n (z-h)) := by simp [M]
theorem v9 (n z) : M N n (-5) 1 z = decide (C n (z-h)) := by simp [M]
theorem v10 (n z) : M N n (-5) 2 z = decide (D n (z-h)) := by simp [M]
theorem v11 (n z) : M N n (-6) 1 z = decide (D' n (z-h)) := by simp [M]
theorem v12 (n z) : M N n (-3) 1 z = (decide (z = h) && N.g n) := by simp [M]
theorem v13 (n z) : M N n (-3) 0 z = N.m n z := by simp [M]
theorem o (n z) : ∀ p ∈ ([(0,0),(2,0),(1,-1),(3,1),(2,2),(1,2),(0,2),(-1,0),(-2,0),(-2,2),(0,2),(-1,3),(-4,0),(-4,2),(-5,0),(-5,3),(-6,2),(-7,1),(-6,0),(-3,2),(-3,-1)] : List (Int × Int)), M N n p.1 p.2 z = false := by
  intro p hp; apply far; revert hp; revert p; decide
end

/-- contact cell: general form for both devices; s = height above the contact -/
theorem contact (n : Nat) (s : Int) (A B : Int → Bool) (F : Nat → Bool) (A0 : A 0 = A 0)
    (hF : F (n+2) = xor (F n) (decide ((n+1) % 2 = 0) && (A 0 && B 0)))
    (sh : F (n+1) = true → ∀ z, z = 1 ∨ z = -1 → (A z || B z) = true) :
    (decide (s = 0) && F (n+2)) = xor (decide (s = 0) && F n) (tog ((decide (s-1 = 0) && F (n+1)).toNat + (decide (s+1 = 0) && F (n+1)).toNat)
      ((A s).toNat + (decide (H (n+1) s)).toNat + (B s).toNat)) := by
  by_cases z0 : s = 0
  · subst z0
    have e : decide (H (n+1) 0) = decide ((n+1) % 2 = 0) := by simp [H]
    simp only [e, decide_true, Bool.true_and, show ¬ (0:Int)-1 = 0 by omega, show ¬ (0:Int)+1 = 0 by omega, decide_false, Bool.false_and]
    rw [hF, con0]
  · have e : decide (H (n+1) s) = false := by simp [H, z0]
    simp only [z0, e, decide_false, Bool.false_and, Bool.toNat_false, Nat.add_zero, Bool.false_bne]
    by_cases z1 : s = 1 ∨ s = -1
    · have k := con1 (A s) (B s) (F (n+1)) (fun w => sh w s z1)
      rcases z1 with rfl | rfl
      · simpa using k.1
      · simpa using k.2
    · rw [show decide (s-1 = 0) = false by simp; omega, show decide (s+1 = 0) = false by simp; omega]
      simpa using con2 (A s) (B s)

theorem count : ∀ i : Fin 15, ∀ j : Fin 9, sp ((i:Int)-9) ((j:Int)-3) = true ∨
    (sp ((i:Int)-9-1) ((j:Int)-3)).toNat + (sp ((i:Int)-9+1) ((j:Int)-3)).toNat + (sp ((i:Int)-9) ((j:Int)-3-1)).toNat + (sp ((i:Int)-9) ((j:Int)-3+1)).toNat ≤ 2 := by decide +kernel
theorem outside (x y : Int) (k : x < -6 ∨ 2 < x ∨ y < 0 ∨ 2 < y) : sp x y = false := by
  simp only [sp, Bool.or_eq_false_iff, decide_eq_false_iff_not]; omega
theorem le_sp (n x y z) : (M N n x y z).toNat ≤ (sp x y).toNat := by
  cases k : sp x y
  · rw [far N n x y z k]; decide
  · cases M N n x y z <;> decide

/-- **The lane programme solves the raw rule for both devices in one world**, at every cell and tick, for all lane contents. -/
theorem exact : ∀ n x y z, RuleAt (field (M N)) n x y z := by
  intro n x y z
  refine (law_iff ..).2 ?_
  have O := o N (n+1) z
  by_cases k : sp x y = true
  · simp only [sp, Bool.or_eq_true, decide_eq_true_eq] at k
    rcases k with (((((((((((⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) | ⟨rfl, rfl⟩) | ⟨rfl, rfl⟩) | ⟨rfl, rfl⟩) | ⟨rfl, rfl⟩) | ⟨rfl, rfl⟩) | ⟨rfl, rfl⟩) | ⟨rfl, rfl⟩) | ⟨rfl, rfl⟩) | ⟨rfl, rfl⟩) | ⟨rfl, rfl⟩) | ⟨rfl, rfl⟩
    · refine law_of _ _ _ _ _ ((decide (z = 0) && N.f (n+1)).toNat + (decide (C (n+1) z)).toNat) ?_ ?_
      · rw [O (0,1-1) (by simp), O (0,1+1) (by simp), show (0:Int)-1 = -1 by omega, show (0:Int)+1 = 1 by omega, v5, v2]; simp
      · simp only [v]; exact cH n z _
    · refine law_of _ _ _ _ _ ((decide (H (n+1) z)).toNat + (decide (D' (n+1) z)).toNat + (decide (D (n+1) z)).toNat) ?_ ?_
      · rw [O (1,1+1) (by simp), show (1:Int)-1 = 0 by omega, show (1:Int)+1 = 2 by omega, v, v4, v3]; simp
      · simp only [v2]; exact cC n z
    · refine law_of _ _ _ _ _ ((decide (C (n+1) z)).toNat) ?_ ?_
      · rw [O (1-1,0) (by simp), O (1+1,0) (by simp), O (1,0-1) (by simp), show (0:Int)+1 = 1 by omega, v2]; simp
      · simp only [v3]; exact cD n z
    · refine law_of _ _ _ _ _ ((decide (C (n+1) z)).toNat) ?_ ?_
      · rw [O (2+1,1) (by simp), O (2,1-1) (by simp), O (2,1+1) (by simp), show (2:Int)-1 = 1 by omega, v2]; simp
      · simp only [v4]; exact cD' n z
    · refine law_of _ _ _ _ _ ((N.a (n+1) z).toNat + (decide (H (n+1) z)).toNat + (N.b (n+1) z).toNat) ?_ ?_
      · rw [O (-1,1-1) (by simp), show (-1:Int)-1 = -2 by omega, show (-1:Int)+1 = 0 by omega, show (1:Int)+1 = 2 by omega, v6, v, v7]; simp
      · simp only [v5]; exact contact n z _ _ N.f rfl (N.hf n) (N.sf (n+1))
    · refine law_of _ _ _ _ _ ((decide (z = 0) && N.f (n+1)).toNat + (decide (z = h) && N.g (n+1)).toNat) ?_ ?_
      · rw [O (-2,1-1) (by simp), O (-2,1+1) (by simp), show (-2:Int)-1 = -3 by omega, show (-2:Int)+1 = -1 by omega, v12, v5]; simp; omega
      · simp only [v6]; rw [N.ha, orz, lane1]
    · refine law_of _ _ _ _ _ ((decide (z = 0) && N.f (n+1)).toNat) ?_ ?_
      · rw [O (-1-1,2) (by simp), O (-1+1,2) (by simp), O (-1,2+1) (by simp), show (2:Int)-1 = 1 by omega, v5]; simp
      · simp only [v7]; rw [N.hb, orz, lane2]
    · refine law_of _ _ _ _ _ ((decide (z-h = 0) && N.g (n+1)).toNat + (decide (C (n+1) (z-h))).toNat) ?_ ?_
      · rw [O (-4,1-1) (by simp), O (-4,1+1) (by simp), show (-4:Int)-1 = -5 by omega, show (-4:Int)+1 = -3 by omega, v12, v9,
          show decide (z-h = 0) = decide (z = h) from decide_eq_decide.2 (by omega)]; simp; omega
      · simp only [v8]; rw [show z-1-h = z-h-1 by omega, show z+1-h = z-h+1 by omega]; exact cH n (z-h) _
    · refine law_of _ _ _ _ _ ((decide (H (n+1) (z-h))).toNat + (decide (D' (n+1) (z-h))).toNat + (decide (D (n+1) (z-h))).toNat) ?_ ?_
      · rw [O (-5,1-1) (by simp), show (-5:Int)-1 = -6 by omega, show (-5:Int)+1 = -4 by omega, show (1:Int)+1 = 2 by omega, v11, v8, v10]; simp; omega
      · simp only [v9]; rw [show z-1-h = z-h-1 by omega, show z+1-h = z-h+1 by omega]; exact cC n (z-h)
    · refine law_of _ _ _ _ _ ((decide (C (n+1) (z-h))).toNat) ?_ ?_
      · rw [O (-5-1,2) (by simp), O (-5+1,2) (by simp), O (-5,2+1) (by simp), show (2:Int)-1 = 1 by omega, v9]; simp
      · simp only [v10]; rw [show z-1-h = z-h-1 by omega, show z+1-h = z-h+1 by omega]; exact cD n (z-h)
    · refine law_of _ _ _ _ _ ((decide (C (n+1) (z-h))).toNat) ?_ ?_
      · rw [O (-6-1,1) (by simp), O (-6,1-1) (by simp), O (-6,1+1) (by simp), show (-6:Int)+1 = -5 by omega, v9]; simp
      · simp only [v11]; rw [show z-1-h = z-h-1 by omega, show z+1-h = z-h+1 by omega]; exact cD' n (z-h)
    · refine law_of _ _ _ _ _ ((N.a (n+1) (h+(z-h))).toNat + (decide (H (n+1) (z-h))).toNat + (N.m (n+1) (h+(z-h))).toNat) ?_ ?_
      · rw [O (-3,1+1) (by simp), show (-3:Int)-1 = -4 by omega, show (-3:Int)+1 = -2 by omega, show (1:Int)-1 = 0 by omega, v6, v8, v13, show h+(z-h) = z by omega]; simp; omega
      · simp only [v12]
        rw [show decide (z = h) = decide (z-h = 0) from decide_eq_decide.2 (by omega), show decide (z-1 = h) = decide (z-h-1 = 0) from decide_eq_decide.2 (by omega),
          show decide (z+1 = h) = decide (z-h+1 = 0) from decide_eq_decide.2 (by omega)]
        refine contact n (z-h) (fun s => N.a (n+1) (h+s)) (fun s => N.m (n+1) (h+s)) N.g rfl ?_ (N.sg (n+1))
        simpa using N.hg n
    · refine law_of _ _ _ _ _ ((decide (z = h) && N.g (n+1)).toNat) ?_ ?_
      · rw [O (-3-1,0) (by simp), O (-3+1,0) (by simp), O (-3,0-1) (by simp), show (0:Int)+1 = 1 by omega, v12]; simp
      · simp only [v13]; rw [N.hm, orz, lane2]
  · have k' : sp x y = false := by simpa using k
    refine law_of _ _ _ _ _ _ rfl ?_
    rw [far N _ _ _ _ k', far N _ _ _ _ k', far N _ _ _ _ k', far N _ _ _ _ k']
    have c : (sp (x-1) y).toNat + (sp (x+1) y).toNat + (sp x (y-1)).toNat + (sp x (y+1)).toNat ≤ 2 := by
      by_cases box : -9 ≤ x ∧ x ≤ 5 ∧ -3 ≤ y ∧ y ≤ 5
      · have := count ⟨(x+9).toNat, by omega⟩ ⟨(y+3).toNat, by omega⟩
        have e1 : (((⟨(x+9).toNat, by omega⟩ : Fin 15) : Nat) : Int) - 9 = x := by simp only []; omega
        have e2 : (((⟨(y+3).toNat, by omega⟩ : Fin 9) : Nat) : Int) - 3 = y := by simp only []; omega
        rw [e1, e2, k'] at this
        simpa using this
      · rw [outside (x-1) y (by omega), outside (x+1) y (by omega), outside x (y-1) (by omega), outside x (y+1) (by omega)]; decide
    have l1 := le_sp N (n+1) (x-1) y z; have l2 := le_sp N (n+1) (x+1) y z; have l3 := le_sp N (n+1) x (y-1) z; have l4 := le_sp N (n+1) x (y+1) z
    symm; unfold tog
    have : ¬ ((0:Nat) > (M N (n+1) (x-1) y z).toNat + (M N (n+1) (x+1) y z).toNat + (M N (n+1) x (y-1) z).toNat + (M N (n+1) x (y+1) z).toNat ∨
        (M N (n+1) (x-1) y z).toNat + (M N (n+1) (x+1) y z).toNat + (M N (n+1) x (y-1) z).toNat + (M N (n+1) x (y+1) z).toNat ≥ 0+3) := by omega
    simpa using this
end Two
#print axioms Two.exact
