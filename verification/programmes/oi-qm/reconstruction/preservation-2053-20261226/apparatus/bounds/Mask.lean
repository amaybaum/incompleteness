import N1
/- Coordinate change on five independent bits for the t=1 one-sided cut.
   Slot k = physical tick k-1. No in-place intervention is used. -/
open N1
namespace Mask

abbrev I : Site := ⟨1,0,0⟩
abbrev L : Site := ⟨-1,0,0⟩
abbrev J : Site := ⟨0,1,0⟩
abbrev D : Site := ⟨0,-1,0⟩
abbrev K : Site := ⟨0,0,1⟩
abbrev B : Site := ⟨0,0,-1⟩
def hidden : List Site := [L,J,D,K,B]
abbrev Five := Bool × Bool × Bool × Bool × Bool
def read (a : Start) : Five :=
  let f := history a 2
  (f L, f J, f D, f K, f B)

def bit (w : Five) (p : Site) : Bool :=
  if p=L then w.1 else if p=J then w.2.1 else if p=D then w.2.2.1
    else if p=K then w.2.2.2.1 else w.2.2.2.2

def field (a : Start) (p : Site) := (neighbours p).map (a true)

def setWord (a : Start) (w : Five) : Start :=
  fun t p => if t then a true p else
    if p ∈ hidden then update (bit w p) (field a p) else a false p

theorem invert (b : Bool) (l : List Bool) : update (update b l) l = b := by
  generalize h : update b l = c
  cases b <;> cases c <;> simp [update] at * <;> omega

theorem tick (a : Start) (p : Site) :
    history a 2 p = update (a false p) (field a p) := by rfl

theorem changed (a : Start) (w : Five) (p : Site) (h : p ∈ hidden) :
    history (setWord a w) 2 p = bit w p := by
  rw [tick, show field (setWord a w) p = field a p from rfl]
  simp only [setWord, Bool.false_eq_true, ↓reduceIte, h, invert]

theorem extracts (a : Start) (w : Five) : read (setWord a w) = w := by
  unfold read
  dsimp only
  rw [changed _ _ _ (by decide), changed _ _ _ (by decide), changed _ _ _ (by decide),
      changed _ _ _ (by decide), changed _ _ _ (by decide)]
  rfl

def Outside (a b : Start) := (∀ p, a true p = b true p) ∧
  (∀ p, p ∉ hidden → a false p = b false p)

theorem outside (a : Start) (w : Five) : Outside (setWord a w) a :=
  ⟨fun _ => rfl, fun p h => by simp [setWord,h]⟩

theorem retrieves (a : Start) (p : Site) (h : p ∈ hidden) :
    bit (read a) p = history a 2 p := by
  simp only [hidden, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl <;> rfl

theorem recovers (a b : Start) (h : Outside b a) : setWord a (read b) = b := by
  have same : b true = a true := funext h.1
  funext t p
  cases t
  · by_cases m : p ∈ hidden
    · have eq : field b p = field a p := by simp only [field, same]
      simp only [setWord, Bool.false_eq_true, ↓reduceIte, m, retrieves b p m, tick, eq, invert]
    · simp [setWord, m, h.2 p m]
  · exact (h.1 p).symm

theorem isFree (a b : Start) :
    Outside b a ↔ ∃ w, setWord a w = b ∧ ∀ v, setWord a v = b → v = w := by
  constructor
  · intro h
    refine ⟨read b, recovers _ _ h, ?_⟩
    intro w hw
    rw [← hw, extracts]
  · rintro ⟨w, rfl, _⟩
    exact outside a w

def Early (a b : Start) : Prop :=
  ∀ n : Nat, n ≤ 2 → ∀ p : Site, 0 < p.x → history a n p = history b n p

theorem unseen (a : Start) (w : Five) : Early (setWord a w) a := by
  intro n hn p hp
  have h : p ∉ hidden := by
    intro l
    simp only [hidden, List.mem_cons, List.not_mem_nil, or_false] at l
    rcases l with rfl|rfl|rfl|rfl|rfl <;> revert hp <;> decide
  have H := (outside a w).2 p h
  have u : n=0 ∨ n=1 ∨ n=2 := by omega
  rcases u with rfl|rfl|rfl
  · exact H
  · rfl
  · rw [tick, tick,H]
    rfl

theorem late (a : Start) (w : Five) :
    history (setWord a w) 4 origin = history a 4 origin := by
  apply history_sector
  rintro ⟨t,p⟩ h
  cases t
  · apply (outside a w).2
    intro m
    simp only [hidden, List.mem_cons, List.not_mem_nil, or_false] at m
    rcases m with rfl|rfl|rfl|rfl|rfl <;> revert h <;> decide
  · rfl

def val (o i : Bool) (w : Five) :=
  update o [i,w.1,w.2.1,w.2.2.1,w.2.2.2.1,w.2.2.2.2]

theorem first (a : Start) (w : Five) :
    history (setWord a w) 3 origin = val (a true origin) (history a 2 I) w := by
  have nb : neighbours origin = [I,L,J,D,K,B] := by decide
  rw [history, nb]
  simp only [List.map_cons, List.map_nil]
  rw [unseen a w 2 (by decide) I (by decide), changed _ _ L (by decide),
    changed _ _ J (by decide), changed _ _ D (by decide), changed _ _ K (by decide),
    changed _ _ B (by decide)]
  rfl
/-- Each exterior leaves five fair bits. Sum over a binary product by recursion. -/
def two (f : Bool → Nat) := f false + f true

def count (f : Five → Nat) :=
  two fun a => two fun b => two fun c => two fun d => two fun e => f (a,b,c,d,e)

theorem cardinal : count (fun _ => 1) = 32 := by decide

def miss (x y g : Bool) : Nat := if (x != y) = g then 0 else 1

set_option maxRecDepth 4096 in
set_option maxHeartbeats 500000 in
theorem localCount (o i y g : Bool) :
    count (fun w => miss (val o i w) y g) = if (o != y) = g then 25 else 7 := by
  cases o <;> cases i <;> cases y <;> cases g <;> decide

def Visible {Z : Type} (f : Start → Z) : Prop :=
  ∀ a b, Early a b → f a = f b

def errors (a : Start) (g : Start → Bool) :=
  count (fun w => let b := setWord a w
                  miss (history b 3 origin) (history b 4 origin) (g b))

theorem exactErrors (a : Start) (g : Start → Bool) (hg : Visible g) :
    errors a g = if (a true origin != history a 4 origin) = g a then 25 else 7 := by
  unfold errors
  rw [← localCount (a true origin) (history a 2 I) (history a 4 origin) (g a)]
  apply congrArg count
  funext w
  dsimp only
  rw [hg _ _ (unseen a w), first, late]

def selected (a : Start) (s : Start → Bool) :=
  count fun w => (s (setWord a w)).toNat

def mistakes (a : Start) (s g : Start → Bool) :=
  count fun w => let b := setWord a w
                 (s b).toNat * miss (history b 3 origin) (history b 4 origin) (g b)

/-- A trigger can abstain. It cannot favour the correct members of a fibre. -/
theorem fibre (a : Start) (s g : Start → Bool) (hs : Visible s) (hg : Visible g) :
    (selected a s = 0 ∧ mistakes a s g = 0) ∨
    (selected a s = 32 ∧ (mistakes a s g = 7 ∨ mistakes a s g = 25)) := by
  have eq (w : Five) : s (setWord a w) = s a := hs _ _ (unseen a w)
  cases h : s a
  · left
    simp only [selected, mistakes, eq, h, Bool.toNat_false, Nat.zero_mul]
    exact ⟨by decide, by decide⟩
  · right
    simp only [selected, mistakes, eq, h, Bool.toNat_true, Nat.one_mul]
    refine ⟨cardinal, ?_⟩
    change errors a g = 7 ∨ errors a g = 25
    rw [exactErrors a g hg]
    split <;> simp

/-- Arbitrary finite list of exterior assignments, including multiplicities. -/
theorem one_sided (xs : List Start) (s g : Start → Bool)
    (hs : Visible s) (hg : Visible g) :
    7 * (xs.map (fun a => selected a s)).sum ≤
    32 * (xs.map (fun a => mistakes a s g)).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have r := fibre a s g hs hg
    simp only [List.map_cons, List.sum_cons]
    omega

theorem visible_const (b : Bool) : Visible (fun _ => b) := by
  intro a c h
  rfl

theorem nonempty (a : Start) : selected a (fun _ => true) = 32 := cardinal

/-- Every accepted exterior has an actual error. -/
theorem failure (a : Start) (s g : Start → Bool) (hs : Visible s) (hg : Visible g)
    (ha : s a = true) :
    ∃ b, Early b a ∧ s b = true ∧ (history b 3 origin != history b 4 origin) ≠ g b := by
  apply Classical.byContradiction
  intro none
  have zero (w : Five) :
      miss (history (setWord a w) 3 origin) (history (setWord a w) 4 origin)
        (g (setWord a w)) = 0 := by
    unfold miss
    split
    · rfl
    · rename_i t
      exact False.elim (none ⟨_, unseen a w, (hs _ _ (unseen a w)).trans ha, t⟩)
  have e : errors a g = 0 := by
    unfold errors
    simp only [zero]
    rfl
  rw [exactErrors a g hg] at e
  split at e <;> contradiction

end Mask
