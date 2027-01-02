import Std
/-!
Exact incidence obstruction after trace saturation. A row fixes the low parity
and the high nibble. A column identifies one of eight low words in that parity.
The second reply retains the low word and the high nibble modulo xor 9.
The probabilistic premises giving these incidence hypotheses are paper steps.
-/
namespace ReadLate

abbrev H := Fin 16
abbrev C := Fin 8
abbrev Row := Bool × H
abbrev Out := Bool × H × C

def adj (r s : H) : Bool :=
  [1,3,5,6,8,10,12,15].contains (r.val ^^^ s.val)

def equivalent (r s : H) : Bool :=
  [0,9].contains (r.val ^^^ s.val)

def cls (i : H) : Nat :=
  if [0,3,5,6].contains i.val then 0 else
  if [1,2,4,7].contains i.val then 1 else
  if [8,11,13,14].contains i.val then 2 else 3

def block (r : Row) : Nat := (if r.1 then 4 else 0) + cls r.2

theorem small : ∀ i : H, cls i < 4 := by decide +kernel

theorem different : ∀ i j : H, i ≠ j → cls i = cls j → adj i j = true := by
  decide +kernel

theorem disjoint : ∀ i j : H, adj i j = true → equivalent i j = false := by
  decide +kernel

theorem quotient : ∀ i j : H, equivalent i j = true →
    ∀ r : H, adj r i = adj r j := by
  decide +kernel

theorem inBlock (r : Row) : block r < 8 := by
  have := small r.2
  unfold block
  split <;> omega

theorem near (r s : Row) (h : block r = block s) (ne : r ≠ s) :
    r.1 = s.1 ∧ adj s.2 r.2 = true := by
  have br := small r.2
  have bs := small s.2
  unfold block at h
  split at h <;> split at h <;> try omega
  all_goals
    have eq : r.1 = s.1 := by simp_all
    refine ⟨eq,different _ _ ?_ (by omega)⟩
    intro e
    exact ne (Prod.ext eq e.symm)

def allowed (r : Row) (i : C) (y : Out) : Prop :=
  r.1 = y.1 ∧ (equivalent r.2 y.2.1 = true ∨
    (i = y.2.2 ∧ adj r.2 y.2.1 = true))

def maximal (r : Row) (i : C) (y : Out) : Prop :=
  r.1 = y.1 ∧ i = y.2.2 ∧ adj r.2 y.2.1 = true

structure Seed where
  rows : List Row
  distinct : rows.Nodup
  hit : Row → C → Out → Prop
  total : ∀ r i, ∃ y, hit r i y
  support : ∀ r i y, hit r i y → allowed r i y
  same : ∀ r ∈ rows, ∀ i j y, hit r i y → hit r j y
  forced : ∀ y, (∃ r i, hit r i y) → ∀ s k, maximal s k y → hit s k y

theorem rowHit (f : Seed) (r : Row) (hr : r ∈ f.rows) (i : C)
    (y : Out) (p : f.hit r i y) :
    r.1 = y.1 ∧ equivalent r.2 y.2.1 = true := by
  have a := f.support _ _ _ (f.same _ hr i 0 y p)
  have b := f.support _ _ _ (f.same _ hr i 1 y p)
  refine ⟨a.1, ?_⟩
  rcases a.2 with h|h
  · exact h
  rcases b.2 with g|g
  · exact g
  exact absurd (h.1.trans g.1.symm) (by decide)

theorem injective (f : Seed) (r s : Row) (hr : r ∈ f.rows)
    (hs : s ∈ f.rows) (ne : r ≠ s) : block r ≠ block s := by
  intro h
  obtain ⟨par,adjacent⟩ := near _ _ h ne
  obtain ⟨y,hy⟩ := f.total r 0
  obtain ⟨ep,eq⟩ := rowHit f r hr 0 y hy
  rw [quotient _ _ eq] at adjacent
  have q := f.forced y ⟨r,0,hy⟩ s y.2.2 ⟨par.symm.trans ep,rfl,adjacent⟩
  have g := (rowHit f s hs _ _ q).2
  rw [disjoint _ _ adjacent] at g
  contradiction

theorem atMostEight (f : Seed) : f.rows.length ≤ 8 := by
  have hn : (f.rows.map block).Nodup := by
    rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    exact (List.nodup_iff_pairwise_ne.mp f.distinct).imp_of_mem
      (fun {r s} hr hs ne => injective f r s hr hs ne)
  have sub : f.rows.map block ⊆ List.range 8 := by
    intro i hi
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp hi
    exact List.mem_range.mpr (inBlock x)
  simpa using hn.length_le_of_subset sub

theorem impossible (f : Seed) (spans : 16 ≤ f.rows.length) : False := by
  have := atMostEight f
  omega

end ReadLate
