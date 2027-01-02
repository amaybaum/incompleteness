/-! q = 2.  Rule X(t+2,r) = (⌊(S+1)/3⌋ − X(t,r)) mod 2, S = sum of X(t+1,·) over the six neighbours of r.
Background: stripes (⌊t/2⌋+x+y) mod 2.  Messages: arbitrary content of the columns x ≡ y ≡ 1 (mod 3).
An outside hand may rewrite any cells at any ticks inside up to k of the 3×3 blocks of columns:
all other copies stay exactly right, at every cell and tick. -/
namespace Copies

def bg (t : Nat) (x y : Int) : Int := (((t/2 : Nat) : Int) + x + y) % 2
def S6 (Y : Int → Int → Int → Int) (x y z : Int) : Int :=
  Y (x-1) y z + Y (x+1) y z + Y x (y-1) z + Y x (y+1) z + Y x y (z-1) + Y x y (z+1)
/-- the rule at one cell, giving slice t+2 -/
def RuleAt (X : Nat → Int → Int → Int → Int) (t : Nat) (x y z : Int) : Prop :=
  X (t+2) x y z = ((S6 (X (t+1)) x y z + 1) / 3 - X t x y z) % 2

theorem bg01 (t x y) : bg t x y = 0 ∨ bg t x y = 1 := by unfold bg; omega
theorem bg2 (t x y) : bg (t+2) x y = 1 - bg t x y := by unfold bg; omega
theorem bxp (t x y) : bg t (x+1) y = 1 - bg t x y := by unfold bg; omega
theorem bxm (t x y) : bg t (x-1) y = 1 - bg t x y := by unfold bg; omega
theorem byp (t x y) : bg t x (y+1) = 1 - bg t x y := by unfold bg; omega
theorem bym (t x y) : bg t x (y-1) = 1 - bg t x y := by unfold bg; omega

def fl (b : Bool) (v : Int) : Int := if b then 1 - v else v
def field (w : Nat → Int → Int → Int → Bool) (t : Nat) (x y z : Int) : Int := fl (w t x y z) (bg t x y)

/-- wrong side neighbours, wrong z-neighbours -/
def kk (a b c d : Bool) : Nat := a.toNat + b.toNat + c.toNat + d.toNat
/-- the law of the marks: n wrong z-neighbours, k wrong side neighbours; change iff n > k or k ≥ n+3 -/
def LawAt (w : Nat → Int → Int → Int → Bool) (t : Nat) (x y z : Int) : Prop :=
  let k := kk (w (t+1) (x-1) y z) (w (t+1) (x+1) y z) (w (t+1) x (y-1) z) (w (t+1) x (y+1) z)
  let n := (w (t+1) x y (z-1)).toNat + (w (t+1) x y (z+1)).toNat
  w (t+2) x y z = xor (w t x y z) (decide (n > k ∨ k ≥ n+3))

theorem loc : ∀ (v o : Fin 2) (e d a b c f l r : Bool),
    (fl e (1 - (o:Int)) = ((fl a (1-(v:Int)) + fl b (1-(v:Int)) + fl c (1-(v:Int)) + fl f (1-(v:Int)) + fl l v + fl r v + 1)/3 - fl d o) % 2)
    ↔ e = xor d (decide (l.toNat + r.toNat > kk a b c f ∨ kk a b c f ≥ l.toNat + r.toNat + 3)) := by
  decide +kernel

theorem fin_of (t x y) : ∃ v : Fin 2, bg t x y = (v:Int) := by
  rcases bg01 t x y with h | h
  · exact ⟨0, by simpa using h⟩
  · exact ⟨1, by simpa using h⟩

/-- the error law, equivalent to the raw rule at every cell -/
theorem law_iff (w t x y z) : RuleAt (field w) t x y z ↔ LawAt w t x y z := by
  obtain ⟨v, hv⟩ := fin_of (t+1) x y
  obtain ⟨o, ho⟩ := fin_of t x y
  unfold RuleAt LawAt S6 field
  simp only [bg2, bxp, bxm, byp, bym, hv, ho]
  exact loc v o _ _ _ _ _ _ _ _

/-- centre columns of the 3×3 blocks -/
def centre (x y : Int) : Prop := x % 3 = 1 ∧ y % 3 = 1

section
variable {D : Int → Int → Prop} {w : Nat → Int → Int → Int → Bool}
  (hw : ∀ t x y z, ¬ D (x/3) (y/3) → LawAt w t x y z)
  (h0 : ∀ s < 2, ∀ x y z, ¬ D (x/3) (y/3) → ¬ centre x y → w s x y z = false)
include hw h0

theorem outside_clean : ∀ t x y z, ¬ D (x/3) (y/3) → ¬ centre x y → w t x y z = false := by
  have key : ∀ t, (∀ x y z, ¬ D (x/3) (y/3) → ¬ centre x y → w t x y z = false) ∧
      (∀ x y z, ¬ D (x/3) (y/3) → ¬ centre x y → w (t+1) x y z = false) := by
    intro t
    induction t with
    | zero => exact ⟨h0 0 (by omega), h0 1 (by omega)⟩
    | succ t ih =>
      refine ⟨ih.2, fun x y z hD hc => ?_⟩
      have l := hw t x y z hD
      unfold LawAt at l
      simp only [ih.1 x y z hD hc, ih.2 x y (z-1) hD hc, ih.2 x y (z+1) hD hc] at l
      rw [show t+1+1 = t+2 by omega, l]
      -- at least two of the four sides are clean members of the same block
      have two : (w (t+1) (x-1) y z = false ∧ w (t+1) (x+1) y z = false) ∨
          (w (t+1) x (y-1) z = false ∧ w (t+1) x (y+1) z = false) ∨
          ((w (t+1) (x-1) y z = false ∨ w (t+1) (x+1) y z = false) ∧
           (w (t+1) x (y-1) z = false ∨ w (t+1) x (y+1) z = false)) := by
        unfold centre at hc
        have hx : x % 3 = 0 ∨ x % 3 = 1 ∨ x % 3 = 2 := by omega
        have hy : y % 3 = 0 ∨ y % 3 = 1 ∨ y % 3 = 2 := by omega
        have L : x % 3 ≠ 0 → y % 3 ≠ 1 ∨ x % 3 ≠ 2 → w (t+1) (x-1) y z = false := fun a b =>
          ih.2 _ _ _ (by rwa [show (x-1)/3 = x/3 by omega]) (by unfold centre; omega)
        have R : x % 3 ≠ 2 → y % 3 ≠ 1 ∨ x % 3 ≠ 0 → w (t+1) (x+1) y z = false := fun a b =>
          ih.2 _ _ _ (by rwa [show (x+1)/3 = x/3 by omega]) (by unfold centre; omega)
        have B : y % 3 ≠ 0 → x % 3 ≠ 1 ∨ y % 3 ≠ 2 → w (t+1) x (y-1) z = false := fun a b =>
          ih.2 _ _ _ (by rwa [show (y-1)/3 = y/3 by omega]) (by unfold centre; omega)
        have T : y % 3 ≠ 2 → x % 3 ≠ 1 ∨ y % 3 ≠ 0 → w (t+1) x (y+1) z = false := fun a b =>
          ih.2 _ _ _ (by rwa [show (y+1)/3 = y/3 by omega]) (by unfold centre; omega)
        rcases hx with hx | hx | hx <;> rcases hy with hy | hy | hy
        · exact .inr (.inr ⟨.inr (R (by omega) (by omega)), .inr (T (by omega) (by omega))⟩)
        · exact .inr (.inl ⟨B (by omega) (by omega), T (by omega) (by omega)⟩)
        · exact .inr (.inr ⟨.inr (R (by omega) (by omega)), .inl (B (by omega) (by omega))⟩)
        · exact .inl ⟨L (by omega) (by omega), R (by omega) (by omega)⟩
        · exact absurd ⟨hx, hy⟩ hc
        · exact .inl ⟨L (by omega) (by omega), R (by omega) (by omega)⟩
        · exact .inr (.inr ⟨.inl (L (by omega) (by omega)), .inr (T (by omega) (by omega))⟩)
        · exact .inr (.inl ⟨B (by omega) (by omega), T (by omega) (by omega)⟩)
        · exact .inr (.inr ⟨.inl (L (by omega) (by omega)), .inl (B (by omega) (by omega))⟩)
      revert two
      generalize w (t+1) (x-1) y z = a, w (t+1) (x+1) y z = b, w (t+1) x (y-1) z = c, w (t+1) x (y+1) z = d
      revert a b c d
      decide
  exact fun t => (key t).1

/-- the centre column of a clean block runs by itself -/
theorem centre_line (t x y z) (hD : ¬ D (x/3) (y/3)) (hc : centre x y) :
    w (t+2) x y z = xor (w t x y z) (w (t+1) x y (z-1) || w (t+1) x y (z+1)) := by
  have o := outside_clean hw h0
  unfold centre at hc
  have a := o (t+1) (x-1) y z (by rwa [show (x-1)/3 = x/3 by omega]) (by unfold centre; omega)
  have b := o (t+1) (x+1) y z (by rwa [show (x+1)/3 = x/3 by omega]) (by unfold centre; omega)
  have c := o (t+1) x (y-1) z (by rwa [show (y-1)/3 = y/3 by omega]) (by unfold centre; omega)
  have d := o (t+1) x (y+1) z (by rwa [show (y+1)/3 = y/3 by omega]) (by unfold centre; omega)
  have l := hw t x y z hD
  unfold LawAt at l
  simp only [a, b, c, d] at l
  rw [l]
  generalize w t x y z = p, w (t+1) x y (z-1) = q, w (t+1) x y (z+1) = r
  revert p q r; decide
end

def Bin (X : Nat → Int → Int → Int → Int) : Prop := ∀ t x y z, X t x y z = 0 ∨ X t x y z = 1

/-- **Clean blocks never notice.** `Y` is the undisturbed run: stripes with any messages in the centre columns.
`X` starts like `Y` in the clean blocks and obeys the rule there; in the blocks `D` anything may happen at any tick.
Then `X = Y` in every clean block, at every cell and tick. -/
theorem clean_blocks {D : Int → Int → Prop} {X Y : Nat → Int → Int → Int → Int} (bX : Bin X) (bY : Bin Y)
    (hY : ∀ t x y z, RuleAt Y t x y z)
    (msg : ∀ s < 2, ∀ x y z, ¬ centre x y → Y s x y z = bg s x y)
    (hX : ∀ t x y z, ¬ D (x/3) (y/3) → RuleAt X t x y z)
    (same : ∀ s < 2, ∀ x y z, ¬ D (x/3) (y/3) → X s x y z = Y s x y z) :
    ∀ t x y z, ¬ D (x/3) (y/3) → X t x y z = Y t x y z := by
  have rep : ∀ {Z}, Bin Z → Z = field (fun t x y z => decide (Z t x y z ≠ bg t x y)) := by
    intro Z bZ; funext t x y z
    have a := bZ t x y z; have b := bg01 t x y
    by_cases q : Z t x y z = bg t x y
    · simp [field, fl, q]
    · simp only [field, fl, q, ne_eq, not_false_eq_true, decide_true, ite_true]; omega
  generalize hu : (fun t x y z => decide (X t x y z ≠ bg t x y)) = u
  generalize hv : (fun t x y z => decide (Y t x y z ≠ bg t x y)) = v
  have eX : X = field u := hu ▸ rep bX
  have eY : Y = field v := hv ▸ rep bY
  have lu : ∀ t x y z, ¬ D (x/3) (y/3) → LawAt u t x y z := fun t x y z h => (law_iff ..).1 (eX ▸ hX t x y z h)
  have lv : ∀ t x y z, ¬ False → LawAt v t x y z := fun t x y z _ => (law_iff ..).1 (eY ▸ hY t x y z)
  have sv : ∀ s < 2, ∀ x y z, ¬ centre x y → v s x y z = false := fun s hs x y z hc => by
    rw [← hv]; simp [msg s hs x y z hc]
  have suv : ∀ s < 2, ∀ x y z, ¬ D (x/3) (y/3) → u s x y z = v s x y z := fun s hs x y z hD => by
    rw [← hv, ← hu]; simp [same s hs x y z hD]
  have su : ∀ s < 2, ∀ x y z, ¬ D (x/3) (y/3) → ¬ centre x y → u s x y z = false :=
    fun s hs x y z hD hc => (suv s hs x y z hD).trans (sv s hs x y z hc)
  have key : ∀ t, (∀ x y z, ¬ D (x/3) (y/3) → u t x y z = v t x y z) ∧
      (∀ x y z, ¬ D (x/3) (y/3) → u (t+1) x y z = v (t+1) x y z) := by
    intro t
    induction t with
    | zero => exact ⟨suv 0 (by omega), suv 1 (by omega)⟩
    | succ t ih =>
      refine ⟨ih.2, fun x y z hD => ?_⟩
      by_cases hc : centre x y
      · rw [show t+1+1 = t+2 by omega, centre_line lu su t x y z hD hc,
          centre_line (D := fun _ _ => False) lv (fun s hs x y z _ h => sv s hs x y z h) t x y z id hc,
          ih.1 x y z hD, ih.2 x y _ hD, ih.2 x y _ hD]
      · rw [outside_clean lu su _ x y z hD hc,
          outside_clean (D := fun _ _ => False) lv (fun s hs x y z _ h => sv s hs x y z h) _ x y z id hc]
  intro t x y z hD
  rw [eX, eY]; unfold field; rw [(key t).1 x y z hD]

/-- **Protected copies cannot talk.** Two undisturbed runs whose messages agree in block (i,j) agree there for ever,
whatever the other copies say.  So no vote among such copies can be taken by the world. -/
theorem no_exchange {X Y : Nat → Int → Int → Int → Int} (bX : Bin X) (bY : Bin Y)
    (hX : ∀ t x y z, RuleAt X t x y z) (hY : ∀ t x y z, RuleAt Y t x y z)
    (msg : ∀ s < 2, ∀ x y z, ¬ centre x y → Y s x y z = bg s x y) (i j : Int)
    (same : ∀ s < 2, ∀ x y z, x/3 = i → y/3 = j → X s x y z = Y s x y z) :
    ∀ t x y z, x/3 = i → y/3 = j → X t x y z = Y t x y z := by
  intro t x y z hi hj
  exact clean_blocks (D := fun a b => ¬ (a = i ∧ b = j)) bX bY hY msg (fun t x y z _ => hX t x y z)
    (fun s hs x y z h => by
      have h := Classical.not_not.1 h
      exact same s hs x y z h.1 h.2) t x y z (fun h => h ⟨hi, hj⟩)

/-- a list without repetitions whose members all lie in `m` is no longer than `m` -/
theorem pigeon {α} [DecidableEq α] : ∀ (l m : List α), l.Nodup → (∀ a ∈ l, a ∈ m) → l.length ≤ m.length
  | [], _, _, _ => Nat.zero_le _
  | a :: l, m, hn, h => by
    have ha : a ∈ m := h a (by simp)
    have hn' := List.nodup_cons.1 hn
    have := pigeon l (m.erase a) hn'.2 (fun b hb => (List.mem_erase_of_ne (by
      intro e; subst e; exact hn'.1 hb)).2 (h b (by simp [hb])))
    have e := List.length_erase_of_mem ha
    have p : 0 < m.length := List.length_pos_of_mem ha
    simp only [List.length_cons]; omega

theorem split_len {α} (p : α → Bool) (l : List α) :
    (l.filter p).length + (l.filter (fun a => !p a)).length = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => cases h : p a <;> simp [h] <;> omega

/-- **2k+1 copies.** `E` lists at most k cell errors (tick, x, y, z), in any places and at any ticks, also in cells
between the copies: at these cells `X` may take any value; everywhere else it obeys the rule (slices 0, 1: equals `Y`).
The 2k+1 copies `l` lie in different blocks. At least k+1 of them are exactly right at every height and tick. -/
theorem majority_right {X Y : Nat → Int → Int → Int → Int} (bX : Bin X) (bY : Bin Y) (hY : ∀ t x y z, RuleAt Y t x y z)
    (msg : ∀ s < 2, ∀ x y z, ¬ centre x y → Y s x y z = bg s x y)
    (k : Nat) (E : List (Nat × Int × Int × Int)) (hE : E.length ≤ k)
    (hX : ∀ t x y z, (t+2, x, y, z) ∉ E → RuleAt X t x y z)
    (same : ∀ s < 2, ∀ x y z, (s, x, y, z) ∉ E → X s x y z = Y s x y z)
    (l : List (Int × Int)) (hl : l.Nodup) (len : l.length = 2*k+1) :
    ∃ G : List (Int × Int), k + 1 ≤ G.length ∧ G.Nodup ∧ (∀ b ∈ G, b ∈ l) ∧
      ∀ b ∈ G, ∀ t z, X t (3*b.1+1) (3*b.2+1) z = Y t (3*b.1+1) (3*b.2+1) z := by
  let B := E.map fun e => (e.2.1/3, e.2.2.1/3)
  have hB : B.length ≤ k := by simpa [B] using hE
  refine ⟨l.filter fun b => !decide (b ∈ B), ?_, hl.sublist List.filter_sublist, ?_, ?_⟩
  · have h1 := pigeon (l.filter fun b => decide (b ∈ B)) B (hl.sublist List.filter_sublist)
      (fun b hb => by simpa using (List.mem_filter.1 hb).2)
    have h2 := split_len (fun b => decide (b ∈ B)) l
    omega
  · exact fun b hb => (List.mem_filter.1 hb).1
  · intro b hb t z
    have hb : b ∉ B := by simpa using (List.mem_filter.1 hb).2
    have notin : ∀ t x y z, ¬ ((x/3, y/3) ∈ B) → (t, x, y, z) ∉ E := fun t x y z h he =>
      h (List.mem_map.2 ⟨_, he, rfl⟩)
    refine clean_blocks (D := fun a b => (a, b) ∈ B) bX bY hY msg
      (fun t x y z h => hX t x y z (notin _ _ _ _ h)) (fun s hs x y z h => same s hs x y z (notin _ _ _ _ h)) t _ _ z ?_
    have e1 : (3*b.1+1)/3 = b.1 := by omega
    have e2 : (3*b.2+1)/3 = b.2 := by omega
    rw [e1, e2]; exact hb

end Copies
#print axioms Copies.law_iff
#print axioms Copies.clean_blocks
#print axioms Copies.majority_right
#print axioms Copies.no_exchange
