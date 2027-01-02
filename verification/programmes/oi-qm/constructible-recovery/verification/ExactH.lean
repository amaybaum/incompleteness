import Std
/-! Verification of the finite support argument in review/D/H24.md.
A grid has eight columns. Within one low parity, an output supplies its
whole row and some other cells in its column. Repeated rows are permitted. -/
set_option maxRecDepth 10000
set_option maxHeartbeats 900000
namespace ExactH

abbrev Row := Fin 16
abbrev Grid := List (List Row)
def vertical (a b : Row) : Bool := [1,3,5,6,8,10,12,15].contains (a.val ^^^ b.val)
def covers (g : Grid) : Prop :=
  ∀ c ∈ g, ∀ r : Row, r ∈ g.flatten ∨ ∃ b ∈ c, vertical b r = true

-- Remove occurrences of one row from the longer list.
theorem fewer (r : Row) (b : List Row) (h : r ∈ b) :
    (b.filter (· != r)).length < b.length := by
  induction b with
  | nil => simp at h
  | cons x l ih =>
    by_cases e : x = r
    · subst x
      simpa [Nat.lt_succ_iff] using List.length_filter_le (fun t => t != r) l
    · have j := ih ((List.mem_cons.mp h).resolve_left (Ne.symm e))
      simpa [List.filter_cons,e] using j

theorem counting (a b : List Row) (n : a.Nodup) (h : ∀ r ∈ a, r ∈ b) :
    a.length ≤ b.length := by
  induction a generalizing b with
  | nil => simp
  | cons x l ih =>
    obtain ⟨no,ll⟩ := List.nodup_cons.mp n
    have small := fewer x b (h x (by simp))
    have le := ih (b.filter (· != x)) ll (by
      intro r hr
      apply List.mem_filter.mpr
      have ne : r ≠ x := by intro hrx; subst r; exact no hr
      exact ⟨h r (List.mem_cons_of_mem x hr),by simp [ne]⟩)
    rw [List.length_cons]
    omega

def outsiders (r : Row) : Bool := r != 0 && r != 9
def core : List Row := [2,4,7,11,13,14]
def forced (b : Row) : List Row :=
  (List.finRange 16).filter (fun r => !vertical 0 r || !vertical b r)

theorem outside_forces : ∀ b : Row, outsiders b = true →
    (forced b).Nodup ∧ 12 ≤ (forced b).length := by decide +kernel

theorem row_test : ∀ r : Row, (r ∈ core → outsiders r = true ∧ vertical 0 r = false) ∧
    (vertical 0 r = true → outsiders r = true ∧ (r :: core).Nodup) := by decide +kernel

theorem two_miss : ∀ a b : Row, outsiders a = true → outsiders b = true →
    vertical 0 a = false → vertical 0 b = false →
    ∃ r : Row, vertical 0 r = true ∧ vertical a r = false ∧ vertical b r = false := by
  decide +kernel

theorem small_columns (g : Grid) (short : g.flatten.length ≤ 11)
    (h : covers g) (s : [0] ∈ g) :
    [] ∉ g ∧ ∀ b : Row, [b] ∈ g → outsiders b = false := by
  have forced_mem : ∀ b, [b] ∈ g → ∀ r, vertical b r = false → r ∈ g.flatten := by
    intro b hb r e
    rcases h _ hb r with yes|⟨z,hz,hv⟩
    · exact yes
    · simp at hz
      subst z
      simp [e] at hv
  constructor
  · intro nil
    have k := counting (List.finRange 16) g.flatten (by decide +kernel) (by
      intro r _
      simpa using h [] nil r)
    change 16 ≤ _ at k
    omega
  intro b hb
  cases e : outsiders b with
  | false => rfl
  | true =>
    obtain ⟨nodup,sz⟩ := outside_forces b e
    have l := counting (forced b) g.flatten nodup (by
      intro r hr
      have hh := (List.mem_filter.mp hr).2
      simp only [Bool.or_eq_true,Bool.not_eq_true'] at hh
      rcases hh with q|q
      · exact forced_mem 0 s r q
      · exact forced_mem b hb r q)
    omega

theorem sum_columns (g : Grid) (mul fee : Nat)
    (h : ∀ c ∈ g, mul * (c.filter outsiders).length + fee ≤ fee * c.length) :
    mul * (g.flatten.filter outsiders).length + fee * g.length ≤ fee * g.flatten.length := by
  induction g with
  | nil => simp
  | cons c t ih =>
    have u := h c (by simp)
    have v := ih (fun d hd => h d (List.mem_cons_of_mem _ hd))
    simp only [List.flatten_cons,List.filter_append,List.length_append,List.length_cons,
      Nat.mul_add,Nat.mul_one]
    omega

theorem normalized (g : Grid) (eight : g.length = 8)
    (s : [0] ∈ g) (h : covers g) : 12 ≤ g.flatten.length := by
  by_cases big : 12 ≤ g.flatten.length
  · exact big
  obtain ⟨nonempty,one⟩ := small_columns g (by omega) h s
  have fixed : ∀ r ∈ core, r ∈ g.flatten.filter outsiders := by
    intro r hr
    obtain ⟨ho,hf⟩ := (row_test r).1 hr
    refine List.mem_filter.mpr ⟨?_,ho⟩
    simpa [hf] using h _ s r
  have six := counting core _ (by decide) fixed
  change 6 ≤ _ at six
  have weak := sum_columns g 1 2 (by
    intro c hc
    match c with
    | [] => exact False.elim (nonempty hc)
    | [a] => simp [one a hc]
    | a::b::l =>
      have f := List.length_filter_le outsiders (a::b::l)
      simp only [List.length_cons] at *
      omega)
  have clear : ∀ r, vertical 0 r = true → r ∉ g.flatten := by
    intro r hr mem
    obtain ⟨ho,nd⟩ := (row_test r).2 hr
    have sev := counting (r::core) (g.flatten.filter outsiders) nd (by
      intro x hx
      rcases List.mem_cons.mp hx with e|m
      · subst x; exact List.mem_filter.mpr ⟨mem,ho⟩
      exact fixed x m)
    change 7 ≤ _ at sev
    omega
  have strict := sum_columns g 2 3 (by
    intro c hc
    match c with
    | [] => exact False.elim (nonempty hc)
    | [a] => simp [one a hc]
    | [a,b] =>
      cases ea : outsiders a <;> cases eb : outsiders b <;> simp [ea,eb]
      have cold : ∀ z ∈ [a,b], vertical 0 z = false := by
        intro z hz
        cases h0 : vertical 0 z with
        | false => rfl
        | true => exact False.elim (clear z h0 (List.mem_flatten.mpr ⟨_,hc,hz⟩))
      obtain ⟨r,hr,ha,hb⟩ := two_miss a b ea eb (cold a (by simp)) (cold b (by simp))
      simpa [clear r hr,ha,hb] using h [a,b] hc r
    | a::b::c::l =>
      have f := List.length_filter_le outsiders (a::b::c::l)
      simp only [List.length_cons] at *
      omega)
  omega


def shift (t r : Row) := t ^^^ r
theorem symmetric : ∀ t r : Row, shift t (shift t r) = r ∧ shift t t = 0 ∧
    ∀ s : Row, vertical (shift t s) r = vertical s (shift t r) := by decide +kernel

def move (g : Grid) (t : Row) := g.map (List.map (shift t))
theorem num (g : Grid) (t : Row) : (move g t).flatten.length = g.flatten.length := by
  induction g with
  | nil => rfl
  | cons c u ih =>
    change ((c.map (shift t)) ++ (move u t).flatten).length = (c ++ u.flatten).length
    rw [List.length_append,List.length_append,List.length_map,ih]

theorem carries (g : Grid) (t : Row) (h : covers g) : covers (move g t) := by
  intro l hl r
  obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hl
  rcases h c hc (shift t r) with m|⟨z,hz,hv⟩
  · left
    obtain ⟨u,hu,hx⟩ := List.mem_flatten.mp m
    exact List.mem_flatten.mpr ⟨_,List.mem_map.mpr ⟨u,hu,rfl⟩,
      List.mem_map.mpr ⟨_,hx,(symmetric t r).1⟩⟩
  · right
    exact ⟨_,List.mem_map.mpr ⟨z,hz,rfl⟩,((symmetric t r).2.2 z).trans hv⟩

theorem grid (g : Grid) (eight : g.length = 8) (h : covers g) : 12 ≤ g.flatten.length := by
  by_cases empty : [] ∈ g
  · have k := counting (List.finRange 16) g.flatten (by decide +kernel) (by
      intro r _
      simpa using h [] empty r)
    change 16 ≤ _ at k
    omega
  by_cases found : ∃ x : Row, [x] ∈ g
  · obtain ⟨t,ht⟩ := found
    have m : [0] ∈ move g t := by
      exact List.mem_map.mpr ⟨[t],ht,by simp [(symmetric t t).2.1]⟩
    have k := normalized _ (by simp [move,eight]) m (carries g t h)
    rw [num] at k
    exact k
  have many : ∀ l : Grid, (∀ c ∈ l, 2 ≤ c.length) → 2*l.length ≤ l.flatten.length := by
    intro l
    induction l with
    | nil => simp
    | cons c u ih =>
      intro q
      have d := q c (by simp)
      have e := ih (fun a ha => q a (List.mem_cons_of_mem _ ha))
      rw [List.length_cons,List.flatten_cons,List.length_append]
      omega
  have k := many g (by
    intro c hc
    match c with
    | [] => exact False.elim (empty hc)
    | [a] => exact False.elim (found ⟨a,hc⟩)
    | a::b::u => simp)
  omega

theorem two_grids (g h : Grid) (ng : g.length = 8) (nh : h.length = 8)
    (cg : covers g) (ch : covers h) : 24 ≤ g.flatten.length + h.flatten.length :=
  Nat.add_le_add (grid g ng cg) (grid h nh ch)

end ExactH
