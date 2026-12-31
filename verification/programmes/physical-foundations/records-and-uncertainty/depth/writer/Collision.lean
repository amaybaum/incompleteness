import Std

/- A retained test chooses q or p at most once per separate site.
   The Boolean true pole uses H before reading. Rows with multiplicity
   are allowed. Results concern supported records, not their frequency. -/
namespace Collision

variable {I : Type}
abbrev Row (I : Type) := I → Bool × Bool
def read (i : I) (pole : Bool) (x : Row I) : Bool :=
  if pole then (x i).2 else (x i).1

def agrees (L : List (I × Bool)) (x y : Row I) :=
  ∀ h ∈ L, read h.1 h.2 x = read h.1 h.2 y

def known (A : List I) (S : List (Row I)) : Prop :=
  ∃ t ∈ A, ∃ L : List (I × Bool),
    (L.map Prod.fst).Nodup ∧ (∀ h ∈ L, h.1 ∈ A ∧ h.1 ≠ t) ∧
    ∃ x ∈ S, ∀ y ∈ S, agrees L x y → x t = y t

def part (S : List (Row I)) (i : I) (p b : Bool) :=
  S.filter (fun x => read i p x == b)

theorem member {x : Row I} {S : List (Row I)} {i : I} {p b : Bool} :
    x ∈ part S i p b ↔ x ∈ S ∧ read i p x = b := by
  simp [part]

theorem length_parts (S : List (Row I)) (i : I) (p : Bool) :
    (part S i p true).length + (part S i p false).length = S.length := by
  induction S with
  | nil => rfl
  | cons x S ih =>
    unfold part at *
    cases e : read i p x <;> simp [e] at ih ⊢ <;> omega

variable [DecidableEq I]

theorem prepend {A : List I} {S : List (Row I)} {i : I} {p b : Bool}
    (nd : A.Nodup) (mem : i ∈ A) (h : known (A.erase i) (part S i p b)) : known A S := by
  obtain ⟨t,ht,L,nl,ok,x,hx,win⟩ := h
  have ne : i ≠ t := by rintro rfl; exact nd.not_mem_erase ht
  obtain ⟨xs,xb⟩ := member.mp hx
  refine ⟨t,List.mem_of_mem_erase ht,(i,p)::L,?_,?_,x,xs,?_⟩
  · rw [List.map_cons,List.nodup_cons]
    refine ⟨?_,nl⟩
    intro m
    obtain ⟨u,hu,ui⟩ := List.mem_map.mp m
    exact nd.not_mem_erase (ui ▸ (ok u hu).1)
  · intro u hu
    rcases List.mem_cons.mp hu with rfl | hh
    · exact ⟨mem,ne⟩
    · exact ⟨List.mem_of_mem_erase (ok u hh).1,(ok u hh).2⟩
  · intro y ys eq
    have yb := (eq (i,p) (by simp)).symm.trans xb
    exact win y (member.mpr ⟨ys,yb⟩) (fun u hu => eq u (List.mem_cons_of_mem _ hu))

theorem support (n : Nat) (A : List I) (sz : A.length = n) (nd : A.Nodup)
    (S : List (Row I)) (pos : 0 < S.length) (none : ¬known A S) :
    2^n ≤ S.length := by
  induction n generalizing A S with
  | zero => exact pos
  | succ n ih =>
    obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil A (by intro e; rw [e] at sz; simp at sz)
    obtain ⟨x,hx⟩ := List.exists_mem_of_ne_nil S (by intro e; rw [e] at pos; simp at pos)
    have varies : ∃ y ∈ S, x i ≠ y i := by
      apply Classical.byContradiction
      intro h
      exact none ⟨i,hi,[],by simp,by simp,x,hx,fun y hy _ =>
        Classical.byContradiction fun d => h ⟨y,hy,d⟩⟩
    obtain ⟨y,hy,d⟩ := varies
    have split : ∃ p, read i p x ≠ read i p y := by
      by_cases h : (x i).1 = (y i).1
      · exact ⟨true,fun he => d (Prod.ext h he)⟩
      · exact ⟨false,h⟩
    obtain ⟨p,dp⟩ := split
    have big : ∀ b, 2^n ≤ (part S i p b).length := by
      intro b
      apply ih (A.erase i) (by rw [List.length_erase_of_mem hi,sz]; rfl) (nd.erase i)
      · by_cases e : read i p x = b
        · exact List.length_pos_of_mem (member.mpr ⟨hx,e⟩)
        · have f : read i p y = b := by
            revert e dp
            cases b <;> cases read i p x <;> cases read i p y <;> decide
          exact List.length_pos_of_mem (member.mpr ⟨hy,f⟩)
      · exact fun k => none (prepend nd hi k)
    rw [Nat.pow_succ, Nat.mul_two, ← length_parts S i p]
    exact Nat.add_le_add (big true) (big false)

theorem small (A : List I) (nd : A.Nodup) (S : List (Row I))
    (pos : 0 < S.length) (sm : S.length < 2^A.length) : known A S :=
  Classical.byContradiction fun h => (Nat.not_le_of_lt sm) (support _ A rfl nd S pos h)

/- Adding a duplicate modulo the tested sites cannot destroy a witness. -/
omit [DecidableEq I] in
theorem duplicate (A : List I) (S T : List (Row I)) (st : S ⊆ T)
    (each : ∀ y ∈ T, ∃ z ∈ S, ∀ j ∈ A, y j = z j)
    (h : known A S) : known A T := by
  obtain ⟨t,ht,L,nl,ok,x,hx,win⟩ := h
  refine ⟨t,ht,L,nl,ok,x,st hx,?_⟩
  intro y hy eq
  obtain ⟨z,hz,e⟩ := each y hy
  have same : agrees L x z := by
    intro u hu
    rw [eq u hu]
    unfold read
    rw [e u.1 (ok u hu).1]
  exact (win z hz same).trans (e t ht).symm

/-- The first site i is read at q. Rows x and y collide on q_i and
    every other site, and q_i is not constant. Choose S to contain all
    rows except x. The proof uses another site for its final witness. -/
theorem collision (A : List I) (nd : A.Nodup) (i : I) (hi : i ∈ A)
    (S : List (Row I)) (x y z : Row I) (hy : y ∈ S) (hz : z ∈ S)
    (eq : read i false x = read i false y)
    (same : ∀ j ∈ A.erase i, x j = y j)
    (varies : read i false y ≠ read i false z)
    (card : S.length + 1 ≤ 2^A.length) : known A (x::S) := by
  apply Classical.byContradiction
  intro no
  have large : ∀ b, 2^(A.erase i).length ≤ (part S i false b).length := by
    intro b
    apply support _ _ rfl (nd.erase i)
    · by_cases e : read i false y = b
      · exact List.length_pos_of_mem (member.mpr ⟨hy,e⟩)
      · have f : read i false z = b := by
          revert e varies
          cases b <;> cases read i false y <;> cases read i false z <;> decide
        exact List.length_pos_of_mem (member.mpr ⟨hz,f⟩)
    · intro k
      apply no
      apply prepend (p:=false) (b:=b) nd hi
      refine duplicate _ _ _ ?_ ?_ k
      · intro u hu
        exact member.mpr ⟨List.mem_cons_of_mem _ (member.mp hu).1,(member.mp hu).2⟩
      · intro u hu
        obtain ⟨um,ub⟩ := member.mp hu
        rcases List.mem_cons.mp um with rfl | uh
        · exact ⟨y,member.mpr ⟨hy,eq.symm.trans ub⟩,same⟩
        · exact ⟨u,member.mpr ⟨uh,ub⟩,fun _ _ => rfl⟩
  have len : A.length = (A.erase i).length + 1 := by
    rw [List.length_erase_of_mem hi]
    have := List.length_pos_of_mem hi
    omega
  rw [len,Nat.pow_succ] at card
  have tot := length_parts S i false
  have := large true
  have := large false
  omega

#print axioms small
#print axioms collision
end Collision
