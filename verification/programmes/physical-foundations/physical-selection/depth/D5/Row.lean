/-! What a signal costs in calm surroundings. Core Lean only.
Two-slice laws on Z^3 with two values, written for the deviations from a uniform history:
`new = (φ t (number of deviating neighbours) + old) mod 2`, with `φ t k = 0` for `k ≤ 1` ("silent": one lone neighbour never acts).
`φ t k = (k+1)/3` is the rounded rule in empty space. No other property of `φ` is used. -/
namespace Bound
abbrev Slice := Int → Int → Int → Nat
abbrev Site := Int × Int × Int

def nb (v : Slice) (x y z : Int) : Nat :=
  v (x-1) y z + v (x+1) y z + v x (y-1) z + v x (y+1) z + v x y (z-1) + v x y (z+1)

def next (φ : Nat → Nat) (u v : Slice) : Slice := fun x y z => (φ (nb v x y z) + u x y z) % 2

/-- after `n` ticks: (slice n, slice n+1), if the start is (slice 0, slice 1) -/
def run (φ : Nat → Nat → Nat) : Nat → Slice × Slice → Slice × Slice
  | 0, s => s
  | n+1, s => ((run φ n s).2, next (φ n) (run φ n s).1 (run φ n s).2)

structure Box where
  (x0 x1 y0 y1 z0 z1 : Int)
def Box.mem (B : Box) (x y z : Int) : Prop := B.x0 ≤ x ∧ x ≤ B.x1 ∧ B.y0 ≤ y ∧ y ≤ B.y1 ∧ B.z0 ≤ z ∧ z ≤ B.z1
def Box.ok (B : Box) : Prop := B.x0 ≤ B.x1 ∧ B.y0 ≤ B.y1 ∧ B.z0 ≤ B.z1
def Box.ext (B : Box) : Int := (B.x1 - B.x0) + (B.y1 - B.y0) + (B.z1 - B.z0)
def sub (B C : Box) : Prop := C.x0 ≤ B.x0 ∧ B.x1 ≤ C.x1 ∧ C.y0 ≤ B.y0 ∧ B.y1 ≤ C.y1 ∧ C.z0 ≤ B.z0 ∧ B.z1 ≤ C.z1
def g1 (a b c d : Int) : Int := max 0 (max (c - b) (a - d))
def gap (B C : Box) : Int := g1 B.x0 B.x1 C.x0 C.x1 + g1 B.y0 B.y1 C.y0 C.y1 + g1 B.z0 B.z1 C.z0 C.z1
def far (B C : Box) : Prop := 3 ≤ gap B C
def hull (B C : Box) : Box := ⟨min B.x0 C.x0, max B.x1 C.x1, min B.y0 C.y0, max B.y1 C.y1, min B.z0 C.z0, max B.z1 C.z1⟩
def pt (s : Site) : Box := ⟨s.1, s.1, s.2.1, s.2.1, s.2.2, s.2.2⟩

/-- boxes grown from single sites by joining two boxes at distance at most 2 -/
inductive Sp : Box → List Site → Prop
  | one (s : Site) : Sp (pt s) [s]
  | join {B C T U} : Sp B T → Sp C U → ¬ far B C → Sp (hull B C) (T ++ U)

theorem Sp.ok {B T} (h : Sp B T) : B.ok := by
  induction h with
  | one s => simp [Box.ok, pt]
  | join _ _ _ a b => simp only [Box.ok, hull] at *; omega

theorem g1_hull {a b c d : Int} (h : a ≤ b) (k : c ≤ d) : max b d - min a c ≤ (b - a) + (d - c) + g1 a b c d := by
  unfold g1; omega
theorem g1_mono {a b c d a' b' c' d' : Int} (h1 : a' ≤ a) (h2 : b ≤ b') (h3 : c' ≤ c) (h4 : d ≤ d') :
    g1 a' b' c' d' ≤ g1 a b c d := by unfold g1; omega
theorem g1_pt {a b c d x y : Int} (h1 : a ≤ x) (h2 : x ≤ b) (h3 : c ≤ y) (h4 : y ≤ d) :
    g1 a b c d ≤ max (x-y) (y-x) := by unfold g1; omega
theorem g1_symm (a b c d : Int) : g1 a b c d = g1 c d a b := by unfold g1; omega

theorem Sp.size {B T} (h : Sp B T) : B.ext + 2 ≤ 2 * (T.length : Int) := by
  induction h with
  | one s => simp [Box.ext, pt]
  | join h1 h2 hf a b =>
    have o1 := h1.ok; have o2 := h2.ok
    have x := g1_hull o1.1 o2.1; have y := g1_hull o1.2.1 o2.2.1; have z := g1_hull o1.2.2 o2.2.2
    simp only [far, gap, Box.ext, hull, List.length_append, Int.natCast_add] at a b hf ⊢
    omega

theorem Sp.mem {B T} (h : Sp B T) : ∀ s ∈ T, B.mem s.1 s.2.1 s.2.2 := by
  induction h with
  | one s => intro t ht; simp only [List.mem_singleton] at ht; subst ht; simp [Box.mem, pt]
  | join _ _ _ a b =>
    intro s hs
    rcases List.mem_append.1 hs with h | h
    · have := a s h; simp only [Box.mem, hull] at *; omega
    · have := b s h; simp only [Box.mem, hull] at *; omega

abbrev Fam := List (Box × List Site)
def Good (F : Fam) : Prop := (∀ X ∈ F, ∀ Y ∈ F, X = Y ∨ far X.1 Y.1) ∧ ∀ X ∈ F, Sp X.1 X.2
def total (F : Fam) : Nat := (F.map (fun X => X.2.length)).sum

theorem far_symm {B C} (h : far B C) : far C B := by
  simp only [far, gap] at *; rw [g1_symm C.x0, g1_symm C.y0, g1_symm C.z0]; exact h

theorem insert (n : Nat) : ∀ (F : Fam) (X : Box × List Site), F.length = n → Good F → Sp X.1 X.2 →
    ∃ G, Good G ∧ total G = total F + X.2.length ∧
      ∀ s, (s ∈ X.2 ∨ ∃ Y ∈ F, s ∈ Y.2) ↔ ∃ Y ∈ G, s ∈ Y.2 := by
  induction n with
  | zero =>
    intro F X hl _ hX
    have : F = [] := List.eq_nil_of_length_eq_zero hl
    subst this
    refine ⟨[X], ⟨by simp, by simpa using hX⟩, by simp [total], by simp⟩
  | succ n ih =>
    intro F X hl hF hX
    by_cases hn : ∃ Y ∈ F, ¬ far X.1 Y.1
    · obtain ⟨Y, hY, hf⟩ := hn
      obtain ⟨l1, l2, rfl⟩ := List.append_of_mem hY
      have hG : Good (l1 ++ l2) := by
        refine ⟨fun A hA B hB => hF.1 A ?_ B ?_, fun A hA => hF.2 A ?_⟩ <;>
          simp only [List.mem_append, List.mem_cons] at * <;> grind
      obtain ⟨G, g1, g2, g3⟩ := ih (l1 ++ l2) (hull X.1 Y.1, X.2 ++ Y.2) (by simp at hl ⊢; omega) hG
        (Sp.join hX (hF.2 Y hY) hf)
      refine ⟨G, g1, ?_, ?_⟩
      · rw [g2]; simp [total]; omega
      · intro s; rw [← g3 s]; simp only [List.mem_append, List.mem_cons]; grind
    · refine ⟨X :: F, ⟨?_, ?_⟩, by simp [total]; omega, by intro s; simp⟩
      · intro A hA B hB
        have key : ∀ Y ∈ F, far X.1 Y.1 := fun Y hY => Classical.byContradiction fun h => hn ⟨Y, hY, h⟩
        rcases List.mem_cons.1 hA with eA | kA <;> rcases List.mem_cons.1 hB with eB | kB
        · exact Or.inl (eA.trans eB.symm)
        · exact Or.inr (eA ▸ key B kB)
        · exact Or.inr (eB ▸ far_symm (key A kA))
        · exact hF.1 A kA B kB
      · intro A hA
        rcases List.mem_cons.1 hA with rfl | hA
        · exact hX
        · exact hF.2 A hA

theorem family (S : List Site) : ∃ F, Good F ∧ total F = S.length ∧ ∀ s, s ∈ S ↔ ∃ Y ∈ F, s ∈ Y.2 := by
  induction S with
  | nil => exact ⟨[], ⟨by simp, by simp⟩, by simp [total], by simp⟩
  | cons s S ih =>
    obtain ⟨F, a, b, c⟩ := ih
    obtain ⟨G, g1, g2, g3⟩ := insert F.length F (pt s, [s]) rfl a (Sp.one s)
    refine ⟨G, g1, by rw [g2, b]; simp, fun t => ?_⟩
    rw [← g3 t, List.mem_cons, c t]; simp

theorem total_le {F : Fam} {X} (h : X ∈ F) : X.2.length ≤ total F := by
  induction F with
  | nil => simp at h
  | cons Y F ih =>
    simp only [total, List.map_cons, List.sum_cons] at *
    rcases List.mem_cons.1 h with rfl | h
    · omega
    · have := ih h; omega

/-- a grown box lies in one member of every separated family that covers its sites -/
theorem inside {F : Fam} (hF : Good F) {B T} (h : Sp B T) :
    (∀ s ∈ T, ∃ Y ∈ F, s ∈ Y.2) → ∃ Y ∈ F, sub B Y.1 := by
  induction h with
  | one s =>
    intro c; obtain ⟨Y, hY, hs⟩ := c s (by simp)
    have := (hF.2 Y hY).mem s hs
    exact ⟨Y, hY, by simp only [sub, pt, Box.mem] at *; omega⟩
  | @join B C T U h1 h2 hf a b =>
    intro c
    obtain ⟨X, hX, sX⟩ := a fun s hs => c s (by simp [hs])
    obtain ⟨Y, hY, sY⟩ := b fun s hs => c s (by simp [hs])
    have o1 := h1.ok; have o2 := h2.ok
    rcases hF.1 X hX Y hY with rfl | hfar
    · exact ⟨X, hX, by simp only [sub, hull] at *; omega⟩
    · exact absurd (show far B C by
        have x := g1_mono sX.1 sX.2.1 sY.1 sY.2.1
        have y := g1_mono sX.2.2.1 sX.2.2.2.1 sY.2.2.1 sY.2.2.2.1
        have z := g1_mono sX.2.2.2.2.1 sX.2.2.2.2.2 sY.2.2.2.2.1 sY.2.2.2.2.2
        simp only [far, gap] at *; omega) hf

/-! ### Dynamics -/
def Bin (v : Slice) : Prop := ∀ x y z, v x y z ≤ 1
def Out (F : Fam) (v : Slice) : Prop := ∀ x y z, (∀ X ∈ F, ¬ X.1.mem x y z) → v x y z = 0

theorem near {F : Fam} (hF : Good F) {X Y : Box × List Site} (hX : X ∈ F) (hY : Y ∈ F) {x y z x' y' z' : Int}
    (a : X.1.mem x y z) (b : Y.1.mem x' y' z')
    (d : max (x-x') (x'-x) + max (y-y') (y'-y) + max (z-z') (z'-z) ≤ 2) : X = Y := by
  rcases hF.1 X hX Y hY with h | h
  · exact h
  · have h1 := g1_pt a.1 a.2.1 b.1 b.2.1
    have h2 := g1_pt a.2.2.1 a.2.2.2.1 b.2.2.1 b.2.2.2.1
    have h3 := g1_pt a.2.2.2.2.1 a.2.2.2.2.2 b.2.2.2.2.1 b.2.2.2.2.2
    simp only [far, gap] at h; omega

/-- a cell just beside a member, seen from inside, is outside all members -/
theorem beside {F : Fam} (hF : Good F) {v} (o : Out F v) {X} (hX : X ∈ F) {x y z x' y' z' : Int}
    (a : X.1.mem x y z) (n : ¬ X.1.mem x' y' z')
    (d : max (x-x') (x'-x) + max (y-y') (y'-y) + max (z-z') (z'-z) ≤ 2) : v x' y' z' = 0 := by
  apply o; intro Y hY hm
  have := near hF hX hY a hm d
  subst this; exact n hm

theorem two {F : Fam} (hF : Good F) {v} (o : Out F v) {x y z : Int} (hr : ∀ X ∈ F, ¬ X.1.mem x y z)
    (a b c a' b' c' : Int) (d : max (a-a') (a'-a) + max (b-b') (b'-b) + max (c-c') (c'-c) ≤ 2)
    (cv : ∀ B : Box, B.mem a b c → B.mem a' b' c' → B.mem x y z) : v a b c = 0 ∨ v a' b' c' = 0 := by
  by_cases h1 : ∃ X ∈ F, X.1.mem a b c
  · by_cases h2 : ∃ X ∈ F, X.1.mem a' b' c'
    · obtain ⟨X, hX, m1⟩ := h1; obtain ⟨Y, hY, m2⟩ := h2
      have := near hF hX hY m1 m2 d; subst this
      exact absurd (cv _ m1 m2) (hr X hX)
    · right; exact o _ _ _ fun X hX hm => h2 ⟨X, hX, hm⟩
  · left; exact o _ _ _ fun X hX hm => h1 ⟨X, hX, hm⟩

theorem lone {F : Fam} (hF : Good F) {v} (hb : Bin v) (o : Out F v) {x y z : Int}
    (hr : ∀ X ∈ F, ¬ X.1.mem x y z) : nb v x y z ≤ 1 := by
  have t := fun a b c a' b' c' d cv => two hF o hr a b c a' b' c' d cv
  have h12 := t (x-1) y z (x+1) y z (by omega) (by intro B; simp only [Box.mem]; omega)
  have h13 := t (x-1) y z x (y-1) z (by omega) (by intro B; simp only [Box.mem]; omega)
  have h14 := t (x-1) y z x (y+1) z (by omega) (by intro B; simp only [Box.mem]; omega)
  have h15 := t (x-1) y z x y (z-1) (by omega) (by intro B; simp only [Box.mem]; omega)
  have h16 := t (x-1) y z x y (z+1) (by omega) (by intro B; simp only [Box.mem]; omega)
  have h23 := t (x+1) y z x (y-1) z (by omega) (by intro B; simp only [Box.mem]; omega)
  have h24 := t (x+1) y z x (y+1) z (by omega) (by intro B; simp only [Box.mem]; omega)
  have h25 := t (x+1) y z x y (z-1) (by omega) (by intro B; simp only [Box.mem]; omega)
  have h26 := t (x+1) y z x y (z+1) (by omega) (by intro B; simp only [Box.mem]; omega)
  have h34 := t x (y-1) z x (y+1) z (by omega) (by intro B; simp only [Box.mem]; omega)
  have h35 := t x (y-1) z x y (z-1) (by omega) (by intro B; simp only [Box.mem]; omega)
  have h36 := t x (y-1) z x y (z+1) (by omega) (by intro B; simp only [Box.mem]; omega)
  have h45 := t x (y+1) z x y (z-1) (by omega) (by intro B; simp only [Box.mem]; omega)
  have h46 := t x (y+1) z x y (z+1) (by omega) (by intro B; simp only [Box.mem]; omega)
  have h56 := t x y (z-1) x y (z+1) (by omega) (by intro B; simp only [Box.mem]; omega)
  have b1 := hb (x-1) y z; have b2 := hb (x+1) y z; have b3 := hb x (y-1) z
  have b4 := hb x (y+1) z; have b5 := hb x y (z-1); have b6 := hb x y (z+1)
  unfold nb; omega

variable {φ : Nat → Nat → Nat}

theorem run_bin {u v} (hu : Bin u) (hv : Bin v) (n) : Bin (run φ n (u,v)).1 ∧ Bin (run φ n (u,v)).2 := by
  induction n with
  | zero => exact ⟨hu, hv⟩
  | succ n ih => exact ⟨ih.2, fun x y z => by simp only [run, next]; omega⟩

/-- nothing ever leaves the boxes -/
theorem run_out (hφ : ∀ t k, k ≤ 1 → φ t k = 0) {F : Fam} (hF : Good F) {u v} (hu : Bin u) (hv : Bin v)
    (ou : Out F u) (ov : Out F v) (n) : Out F (run φ n (u,v)).1 ∧ Out F (run φ n (u,v)).2 := by
  induction n with
  | zero => exact ⟨ou, ov⟩
  | succ n ih =>
    refine ⟨ih.2, fun x y z hr => ?_⟩
    have b := run_bin (φ := φ) hu hv n
    simp only [run, next, hφ _ _ (lone hF b.2 ih.2 hr), ih.1 x y z hr]

/-- list of the occupied sites of a start -/
def Occ (u v : Slice) (S : List Site) : Prop := ∀ s : Site, s ∈ S ↔ (u s.1 s.2.1 s.2.2 ≠ 0 ∨ v s.1 s.2.1 s.2.2 ≠ 0)

theorem occ_out {u v S F} (o : Occ u v S) (hF : Good F) (c : ∀ s, s ∈ S ↔ ∃ Y ∈ F, s ∈ Y.2) : Out F u ∧ Out F v := by
  constructor <;> intro x y z hr <;> apply Classical.byContradiction <;> intro h
  · obtain ⟨Y, hY, hs⟩ := (c (x,y,z)).1 ((o (x,y,z)).2 (Or.inl h)); exact hr Y hY ((hF.2 Y hY).mem _ hs)
  · obtain ⟨Y, hY, hs⟩ := (c (x,y,z)).1 ((o (x,y,z)).2 (Or.inr h)); exact hr Y hY ((hF.2 Y hY).mem _ hs)

/-- a cell with two occupied neighbours in a box that also meets `x ≤ 0` -/
theorem reach {B : Box} {v : Slice} (hb : Bin v) {x y z a b c : Int} (ha : a ≤ 0)
    (m : B.mem x y z) (m' : B.mem a b c)
    (o : ∀ x' y' z', ¬ B.mem x' y' z' → max (x-x') (x'-x) + max (y-y') (y'-y) + max (z-z') (z'-z) ≤ 2 → v x' y' z' = 0)
    (h2 : 2 ≤ nb v x y z) : x + 1 ≤ B.ext := by
  apply Classical.byContradiction; intro hlt
  have e2 := o (x+1) y z (by simp only [Box.mem, Box.ext] at *; omega) (by omega)
  have e3 := o x (y-1) z (by simp only [Box.mem, Box.ext] at *; omega) (by omega)
  have e4 := o x (y+1) z (by simp only [Box.mem, Box.ext] at *; omega) (by omega)
  have e5 := o x y (z-1) (by simp only [Box.mem, Box.ext] at *; omega) (by omega)
  have e6 := o x y (z+1) (by simp only [Box.mem, Box.ext] at *; omega) (by omega)
  have := hb (x-1) y z
  unfold nb at h2; omega

section
variable (hφ : ∀ t k, k ≤ 1 → φ t k = 0) {u v u' v' : Slice} (hu : Bin u) (hv : Bin v) (hu' : Bin u') (hv' : Bin v')
  {S S' : List Site} (o : Occ u v S) (o' : Occ u' v' S')
  (sender : ∀ x y z, 0 < x → u x y z = u' x y z ∧ v x y z = v' x y z)
include hφ hu hv hu' hv' o o' sender

/-- one side: if the receiver ever sees two occupied neighbours in the first history, the bound holds or the histories agree there -/
theorem side {x y z : Int} {t} (h2 : 2 ≤ nb (run φ t (u,v)).2 x y z) :
    (x + 3 ≤ 2 * (S.length : Int) ∨ x + 3 ≤ 2 * (S'.length : Int)) ∨
    ∀ n, (run φ n (u,v)).1 x y z = (run φ n (u',v')).1 x y z := by
  obtain ⟨F, gF, tF, cF⟩ := family S
  obtain ⟨F', gF', tF', cF'⟩ := family S'
  have out := occ_out o gF cF; have out' := occ_out o' gF' cF'
  have O := run_out hφ gF hu hv out.1 out.2; have O' := run_out hφ gF' hu' hv' out'.1 out'.2
  have b := run_bin (φ := φ) hu hv
  have hin : ∃ X ∈ F, X.1.mem x y z := Classical.byContradiction fun h => by
    have := lone gF (b t).2 (O t).2 (x := x) (y := y) (z := z) fun X hX hm => h ⟨X, hX, hm⟩
    omega
  obtain ⟨X, hX, mX⟩ := hin
  have zX : ∀ x' y' z', ¬ X.1.mem x' y' z' → max (x-x') (x'-x) + max (y-y') (y'-y) + max (z-z') (z'-z) ≤ 2 →
      (run φ t (u,v)).2 x' y' z' = 0 := fun x' y' z' n d => beside gF (O t).2 hX mX n d
  by_cases cX : ∃ a b c, a ≤ 0 ∧ X.1.mem a b c
  · obtain ⟨a, b', c, ha, m'⟩ := cX
    have r := reach (b t).2 ha mX m' zX h2
    have s := (gF.2 X hX).size; have l := total_le hX
    left; left; omega
  have TS : ∀ s ∈ X.2, ∃ Y ∈ F', s ∈ Y.2 := by
    intro s hs
    have ms := (gF.2 X hX).mem s hs
    have pos : 0 < s.1 := Classical.byContradiction fun h => cX ⟨_, _, _, by omega, ms⟩
    have e := sender s.1 s.2.1 s.2.2 pos
    apply (cF' s).1; apply (o' s).2; rw [← e.1, ← e.2]; exact (o s).1 ((cF s).2 ⟨X, hX, hs⟩)
  obtain ⟨Y, hY, XY⟩ := inside gF' (gF.2 X hX) TS
  have mY : Y.1.mem x y z := by simp only [sub, Box.mem] at *; omega
  by_cases cY : ∃ a b c, a ≤ 0 ∧ Y.1.mem a b c
  · obtain ⟨a, b', c, ha, m'⟩ := cY
    have r := reach (b t).2 ha mY m' (fun x' y' z' n d => zX x' y' z' (fun h => n (by simp only [sub, Box.mem] at *; omega)) d) h2
    have s := (gF'.2 Y hY).size; have l := total_le hY
    left; right; omega
  right
  have TS' : ∀ s ∈ Y.2, ∃ Z ∈ F, s ∈ Z.2 := by
    intro s hs
    have ms := (gF'.2 Y hY).mem s hs
    have pos : 0 < s.1 := Classical.byContradiction fun h => cY ⟨_, _, _, by omega, ms⟩
    have e := sender s.1 s.2.1 s.2.2 pos
    apply (cF s).1; apply (o s).2; rw [e.1, e.2]; exact (o' s).1 ((cF' s).2 ⟨Y, hY, hs⟩)
  obtain ⟨Z, hZ, YZ⟩ := inside gF (gF'.2 Y hY) TS'
  have : X = Z := near gF hX hZ mX (x' := x) (y' := y) (z' := z) (by simp only [sub, Box.mem] at *; omega) (by omega)
  subst this
  have YX : ∀ a b c, Y.1.mem a b c → X.1.mem a b c := by intro a b c; simp only [sub, Box.mem] at *; omega
  have XY' : ∀ a b c, X.1.mem a b c → Y.1.mem a b c := by intro a b c; simp only [sub, Box.mem] at *; omega
  have agree : ∀ n, ∀ a b c, X.1.mem a b c →
      (run φ n (u,v)).1 a b c = (run φ n (u',v')).1 a b c ∧ (run φ n (u,v)).2 a b c = (run φ n (u',v')).2 a b c := by
    intro n; induction n with
    | zero =>
      intro a b c m
      exact sender a b c (Classical.byContradiction fun h => cX ⟨a, b, c, by omega, m⟩)
    | succ n ih =>
      intro a b c m
      refine ⟨(ih a b c m).2, ?_⟩
      have e : ∀ a' b' c', max (a-a') (a'-a) + max (b-b') (b'-b) + max (c-c') (c'-c) ≤ 2 →
          (run φ n (u,v)).2 a' b' c' = (run φ n (u',v')).2 a' b' c' := by
        intro a' b' c' d
        by_cases m' : X.1.mem a' b' c'
        · exact (ih a' b' c' m').2
        · rw [beside gF (O n).2 hX m m' d, beside gF' (O' n).2 hY (XY' _ _ _ m) (fun h => m' (YX _ _ _ h)) d]
      simp only [run, next, nb]
      rw [(ih a b c m).1, e (a-1) b c (by omega), e (a+1) b c (by omega), e a (b-1) c (by omega), e a (b+1) c (by omega),
        e a b (c-1) (by omega), e a b (c+1) (by omega)]
  exact fun n => (agree n x y z mX).1
end

theorem still (hφ : ∀ t k, k ≤ 1 → φ t k = 0) {u v} (hu : Bin u) (hv : Bin v) {x y z : Int}
    (h : ∀ t, nb (run φ t (u,v)).2 x y z ≤ 1) (n) :
    (run φ (2*n) (u,v)).1 x y z = u x y z ∧ (run φ (2*n) (u,v)).2 x y z = v x y z := by
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ n ih =>
    have b := run_bin (φ := φ) hu hv (2*n)
    have b1 := b.1 x y z; have b2 := b.2 x y z
    have h1 := hφ (2*n) _ (h (2*n)); have h2 := hφ (2*n+1) _ (h (2*n+1))
    have e1 : (run φ (2*n+1) (u,v)).2 x y z = u x y z := by
      show next _ _ _ x y z = _
      rw [next, h1, ih.1]; have := hu x y z; omega
    refine ⟨e1, ?_⟩
    have e2 : (run φ (2*n+1+1) (u,v)).2 x y z = v x y z := by
      show next _ _ _ x y z = _
      rw [next, h2]
      show (0 + (run φ (2*n) (u,v)).2 x y z) % 2 = _
      rw [ih.2]; have := hv x y z; omega
    exact e2

/-- **Cost of a signal, all silent laws.** Two starts agree on `x > 0`. If their histories ever differ at a cell with
`x = D ≥ 1`, then at least one of the two starts has `N` occupied sites with `D + 3 ≤ 2 N`. -/
theorem cost_silent (hφ : ∀ t k, k ≤ 1 → φ t k = 0) {u v u' v' : Slice} (hu : Bin u) (hv : Bin v) (hu' : Bin u') (hv' : Bin v')
    {S S' : List Site} (o : Occ u v S) (o' : Occ u' v' S')
    (sender : ∀ x y z, 0 < x → u x y z = u' x y z ∧ v x y z = v' x y z) {D y z : Int} (hD : 1 ≤ D) {n : Nat}
    (differ : (run φ n (u,v)).1 D y z ≠ (run φ n (u',v')).1 D y z) :
    D + 3 ≤ 2 * (max S.length S'.length : Nat) := by
  by_cases h1 : ∃ t, 2 ≤ nb (run φ t (u,v)).2 D y z
  · obtain ⟨t, h⟩ := h1
    rcases side hφ hu hv hu' hv' o o' sender h with (h | h) | h
    · omega
    · omega
    · exact absurd (h n) differ
  by_cases h2 : ∃ t, 2 ≤ nb (run φ t (u',v')).2 D y z
  · obtain ⟨t, h⟩ := h2
    rcases side hφ hu' hv' hu hv o' o (fun x y z hx => ⟨(sender x y z hx).1.symm, (sender x y z hx).2.symm⟩) h with (h | h) | h
    · omega
    · omega
    · exact absurd (h n).symm differ
  exfalso
  have k1 : ∀ t, nb (run φ t (u,v)).2 D y z ≤ 1 := fun t => by
    have : ¬ 2 ≤ nb (run φ t (u,v)).2 D y z := fun h => h1 ⟨t, h⟩
    omega
  have k2 : ∀ t, nb (run φ t (u',v')).2 D y z ≤ 1 := fun t => by
    have : ¬ 2 ≤ nb (run φ t (u',v')).2 D y z := fun h => h2 ⟨t, h⟩
    omega
  have e := sender D y z (by omega)
  have q1 := still hφ hu hv k1 (n/2); have q2 := still hφ hu' hv' k2 (n/2)
  rcases Nat.mod_two_eq_zero_or_one n with hn | hn
  · have : 2 * (n/2) = n := by omega
    rw [this] at q1 q2; exact differ (by rw [q1.1, q2.1, e.1])
  · have : n = 2 * (n/2) + 1 := by omega
    rw [this] at differ
    exact differ (by show (run φ (2*(n/2)) (u,v)).2 D y z = (run φ (2*(n/2)) (u',v')).2 D y z; rw [q1.2, q2.2, e.2])

/-! ### The raw rounded rule -/
def rnext (u v : Slice) : Slice := fun x y z => ((nb v x y z + 1) / 3 + u x y z) % 2
def rrun : Nat → Slice × Slice → Slice × Slice
  | 0, s => s
  | n+1, s => ((rrun n s).2, rnext (rrun n s).1 (rrun n s).2)

/-- **Rounded rule, q = 2, empty Z^3: `N ≥ ⌊D/2⌋ + 2`,** for all finite starts, all times and all `D ≥ 1`. -/
theorem cost {u v u' v' : Slice} (hu : Bin u) (hv : Bin v) (hu' : Bin u') (hv' : Bin v')
    {S S' : List Site} (o : Occ u v S) (o' : Occ u' v' S')
    (sender : ∀ x y z, 0 < x → u x y z = u' x y z ∧ v x y z = v' x y z) {D y z : Int} (hD : 1 ≤ D) {n : Nat}
    (differ : (rrun n (u,v)).1 D y z ≠ (rrun n (u',v')).1 D y z) :
    D / 2 + 2 ≤ (max S.length S'.length : Nat) := by
  have e : ∀ n s, rrun n s = run (fun _ k => (k+1)/3) n s := by
    intro n s; induction n with
    | zero => rfl
    | succ n ih => simp only [rrun, run, ih]; rfl
  rw [e, e] at differ
  have := cost_silent (φ := fun _ k => (k+1)/3) (by intro t k hk; show (k+1)/3 = 0; omega) hu hv hu' hv' o o' sender hD differ
  omega
end Bound

/-! ### A row that attains the bound: sites {0,2,3,5,7,…,2m+1} against the same row without 0 -/
namespace Bound
def L (f : Int → Nat) : Slice := fun x y z => if y = 0 ∧ z = 0 then f x else 0

theorem st {f g h : Int → Nat} (hf : ∀ x, f x ≤ 1) (hg : ∀ x, g x ≤ 1) (H : ∀ x, ((g (x-1) + g (x+1) + 1)/3 + f x) % 2 = h x) :
    rnext (L f) (L g) = L h := by
  funext x y z
  have a := hg x; have b := hg (x-1); have c := hg (x+1); have d := hf x; have H := H x
  simp only [rnext, nb, L]
  by_cases hy : y = 0 <;> by_cases hz : z = 0
  · subst hy; subst hz; simpa using H
  · subst hy; simp only [hz, and_false, ite_false, true_and, false_and]
    split <;> split <;> omega
  · subst hz; simp only [hy, and_true, ite_false, false_and]
    split <;> split <;> omega
  · simp only [hy, hz, and_false, ite_false, false_and, Nat.add_zero]

def a0 (m k : Int) (x : Int) : Nat := if x % 2 = 1 ∧ 2*k+3 ≤ x ∧ x ≤ 2*m+1 then 1 else 0
def a1 (_ k : Int) (x : Int) : Nat := if x % 2 = 0 ∧ 0 ≤ x ∧ x ≤ 2*k+2 then 1 else 0
def a2 (m _ : Int) (x : Int) : Nat := if x % 2 = 1 ∧ 1 ≤ x ∧ x ≤ 2*m+1 then 1 else 0
def a3 (m k : Int) (x : Int) : Nat := if x % 2 = 0 ∧ (x = 0 ∨ 2*k+4 ≤ x ∧ x ≤ 2*m) then 1 else 0
def a4 (m k : Int) (x : Int) : Nat := if x % 2 = 1 ∧ (1 ≤ x ∧ x ≤ 2*k+3 ∨ x = 2*m+1) then 1 else 0
def a5 (m : Int) (x : Int) : Nat := if x % 2 = 0 ∧ 0 ≤ x ∧ x ≤ 2*m then 1 else 0
def e5 (m : Int) (x : Int) : Nat := if x % 2 = 0 ∧ 0 ≤ x ∧ x ≤ 2*m-2 then 1 else 0
def b0 (m : Int) (x : Int) : Nat := if x % 2 = 1 ∧ 3 ≤ x ∧ x ≤ 2*m+1 then 1 else 0
def b1 (x : Int) : Nat := if x = 2 then 1 else 0
def b3 (m : Int) (x : Int) : Nat := if x % 2 = 0 ∧ 2 ≤ x ∧ x ≤ 2*m then 1 else 0
def b4 (m : Int) (x : Int) : Nat := if x = 2*m+1 then 1 else 0

macro "row" : tactic => `(tactic| (
  apply st
  · intro x; simp only [a0,a1,a2,a3,a4,a5,b0,b1,b3,b4]; split <;> omega
  · intro x; simp only [a0,a1,a2,a3,a4,a5,b0,b1,b3,b4]; split <;> omega
  · intro x; simp only [a0,a1,a2,a3,a4,a5,e5,b0,b1,b3,b4]
    (repeat' split) <;> omega))

theorem A2 {m k : Int} (hk : 0 ≤ k) (hm : k + 2 ≤ m) : rnext (L (a0 m k)) (L (a1 m k)) = L (a2 m k) := by row
theorem A3 {m k : Int} (hk : 0 ≤ k) (hm : k + 2 ≤ m) : rnext (L (a1 m k)) (L (a2 m k)) = L (a3 m k) := by row
theorem A4 {m k : Int} (hk : 0 ≤ k) (hm : k + 2 ≤ m) : rnext (L (a2 m k)) (L (a3 m k)) = L (a4 m k) := by row
theorem A5 {m k : Int} (hk : 0 ≤ k) (hm : k + 3 ≤ m) : rnext (L (a3 m k)) (L (a4 m k)) = L (a5 m) := by row
theorem A6 {m k : Int} (hk : 0 ≤ k) (hm : k + 3 ≤ m) : rnext (L (a4 m k)) (L (a5 m)) = L (a0 m (k+1)) := by row
theorem A7 {m k : Int} (hk : 0 ≤ k) (hm : k + 3 ≤ m) : rnext (L (a5 m)) (L (a0 m (k+1))) = L (a1 m (k+1)) := by row
/-- at the end of the row the front changes the cell `2m` -/
theorem AE {m k : Int} (hk : 0 ≤ k) (hm : k + 2 = m) : rnext (L (a3 m k)) (L (a4 m k)) = L (e5 m) := by row
theorem B2 {m : Int} (hm : 2 ≤ m) : rnext (L (b0 m)) (L b1) = L (b0 m) := by row
theorem B3 {m : Int} (hm : 2 ≤ m) : rnext (L b1) (L (b0 m)) = L (b3 m) := by row
theorem B4 {m : Int} (hm : 2 ≤ m) : rnext (L (b0 m)) (L (b3 m)) = L (b4 m) := by row
theorem B5 {m : Int} (hm : 2 ≤ m) : rnext (L (b3 m)) (L (b4 m)) = L (b3 m) := by row
theorem B6 {m : Int} (hm : 2 ≤ m) : rnext (L (b4 m)) (L (b3 m)) = L (b0 m) := by row
theorem B7 {m : Int} (hm : 2 ≤ m) : rnext (L (b3 m)) (L (b0 m)) = L b1 := by row

theorem rowA (m : Int) (k : Nat) (h : (k : Int) + 2 ≤ m) : rrun (6*k) (L (a0 m 0), L (a1 m 0)) = (L (a0 m k), L (a1 m k)) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have ih := ih (by omega)
    show rrun (6*k+1+1+1+1+1+1) _ = _
    simp only [rrun, ih]
    rw [A2 (by omega) (by omega), A3 (by omega) (by omega), A4 (by omega) (by omega), A5 (by omega) (by omega),
      A6 (by omega) (by omega), A7 (by omega) (by omega)]
    rfl

theorem rowB (m : Int) (k : Nat) (h : 2 ≤ m) : rrun (6*k) (L (b0 m), L b1) = (L (b0 m), L b1) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    show rrun (6*k+1+1+1+1+1+1) _ = _
    simp only [rrun, ih]; rw [B2 h, B3 h, B4 h, B5 h, B6 h, B7 h]

/-- the occupied sites of the longer row: 0, 2 and the odd numbers 3 … 2m+1 -/
def sitesA (m : Nat) : List Site := (0,0,0) :: (2,0,0) :: (List.range m).map (fun i : Nat => ((2*(i:Int)+3, 0, 0) : Site))

/-- **The bound is attained for every even `D = 2m ≥ 4`** by two starts that differ at one cell, `x = 0`. -/
theorem attained (m : Nat) (h : 2 ≤ m) : ∃ (u v u' v' : Slice) (S : List Site) (n : Nat),
    Bin u ∧ Bin v ∧ Bin u' ∧ Bin v' ∧ Occ u v S ∧ S.length = m + 2 ∧ u = u' ∧
    (∀ x y z, (x,y,z) ≠ ((0:Int),(0:Int),(0:Int)) → v x y z = v' x y z) ∧
    (∀ x y z, u' x y z ≤ u x y z ∧ v' x y z ≤ v x y z) ∧
    (rrun n (u,v)).1 (2*m) 0 0 = 0 ∧ (rrun n (u',v')).1 (2*m) 0 0 = 1 := by
  have bl : ∀ f : Int → Nat, (∀ x, f x ≤ 1) → Bin (L f) := by
    intro f hf x y z; simp only [L]; split
    · exact hf x
    · omega
  have ab : a0 m 0 = b0 m := by funext x; simp [a0, b0]
  refine ⟨L (a0 m 0), L (a1 m 0), L (b0 m), L b1, sitesA m, 6*(m-2)+5, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · apply bl; intro x; simp only [a0]; split <;> omega
  · apply bl; intro x; simp only [a1]; split <;> omega
  · apply bl; intro x; simp only [b0]; split <;> omega
  · apply bl; intro x; simp only [b1]; split <;> omega
  · rintro ⟨x, y, z⟩
    simp only [sitesA, List.mem_cons, List.mem_map, List.mem_range, Prod.mk.injEq, L, a0, a1]
    constructor
    · rintro (⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨i, hi, rfl, rfl, rfl⟩)
      · right; simp
      · right; simp
      · left; simp only [and_self, ite_true]; rw [ite_eq_left (by omega)]; omega
    · by_cases hy : y = 0 ∧ z = 0
      · obtain ⟨rfl, rfl⟩ := hy
        simp only [and_self, ite_true, and_true]
        rintro (h' | h')
        · split at h'
          · right; right; exact ⟨((x-3)/2).toNat, by omega, by omega⟩
          · exact absurd rfl h'
        · split at h'
          · omega
          · exact absurd rfl h'
      · simp only [hy, ite_false]; intro h'; simp at h'
  · simp [sitesA]
  · rw [ab]
  · intro x y z hne
    simp only [L]; split
    · rename_i hyz; obtain ⟨rfl, rfl⟩ := hyz
      have : x ≠ 0 := fun h => hne (by rw [h])
      simp only [a1, b1]; split <;> split <;> omega
    · rfl
  · intro x y z; rw [ab]; refine ⟨Nat.le_refl _, ?_⟩
    simp only [L]; split
    · simp only [a1, b1]; split <;> split <;> omega
    · omega
  · have A := rowA m (m-2) (by omega)
    have e : (((m-2 : Nat)) : Int) + 2 = m := by omega
    show (rrun (6*(m-2)+1+1+1+1+1) _).1 _ _ _ = _
    simp only [rrun, A]
    rw [A2 (by omega) (by omega), A3 (by omega) (by omega), A4 (by omega) (by omega), AE (by omega) e]
    simp only [L, e5]; simp; omega
  · have B := rowB m (m-2) (by omega)
    show (rrun (6*(m-2)+1+1+1+1+1) _).1 _ _ _ = _
    simp only [rrun, B]
    rw [B2 (by omega), B3 (by omega), B4 (by omega), B5 (by omega)]
    simp only [L, b3]; simp; omega
end Bound
#print axioms Bound.cost_silent
#print axioms Bound.cost
#print axioms Bound.attained
