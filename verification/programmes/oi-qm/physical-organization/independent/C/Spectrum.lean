import Std

/- A weighted counting theorem on actual joint starts. Each start occurs
   once, with its own numerator on a common denominator. No assumption on
   independence, equal weights, complete cubes or realizable decoders. -/

namespace OrgC
variable {A K F : Type}

/-- A duplicate-free list fitting in a list of positions. -/
theorem room (ks slots : List K) (hd : ks.Nodup)
    (hc : ∀ k ∈ ks, k ∈ slots) : ks.length ≤ slots.length := by
  induction ks generalizing slots with
  | nil => simp
  | cons a t ih =>
    obtain ⟨hn, ht⟩ := List.nodup_cons.mp hd
    obtain ⟨s, u, rfl⟩ := List.append_of_mem (hc a List.mem_cons_self)
    have sub : ∀ k ∈ t, k ∈ s ++ u := by
      intro k hk
      have aux := hc k (List.mem_cons_of_mem a hk)
      simp only [List.mem_append, List.mem_cons] at aux
      rcases aux with l | eq | r
      · exact List.mem_append.mpr (.inl l)
      · subst k; exact False.elim (hn hk)
      · exact List.mem_append.mpr (.inr r)
    have b := ih (s ++ u) ht sub
    simp only [List.length_append, List.length_cons] at b ⊢
    omega

/-- Distinct complete outputs, each recoverable from its position, force
    distinct positions. Recovery need only hold on the admitted starts. -/
theorem distinct (xs : List A) (full : A → F) (key : A → K) (undo : K → F)
    (hd : (xs.map full).Nodup) (hr : ∀ a ∈ xs, undo (key a) = full a) :
    (xs.map key).Nodup := by
  have hp : ((xs.map key).map undo).Nodup := by
    rw [List.map_map, List.map_congr_left (f := undo ∘ key) (g := full) hr]
    exact hd
  exact List.Pairwise.of_map undo (fun _ _ h e => h (congrArg undo e)) hp

def total (w : A → Nat) : List A → Nat
  | [] => 0
  | a :: t => w a + total w t

/-- Threshold form of a sorted-mass upper bound. -/
theorem cap (xs : List A) (w : A → Nat) (p : A → Bool) (b : Nat) :
    total w (xs.filter p) ≤ b * (xs.filter p).length + total (fun a => w a - b) xs := by
  induction xs with
  | nil => simp [total]
  | cons a t ih =>
    by_cases h : p a = true
    · rw [List.filter_cons_of_pos h, List.length_cons, Nat.mul_succ, total, total]
      omega
    · rw [List.filter_cons_of_neg h, total]
      omega

/-- Use key=(exterior word, error pattern) and slots=all such positions
    within a radius. The decoder and any source nuisance are fixed. -/
theorem weighted (xs : List A) (full : A → F) (key : A → K) (undo : K → F)
    (hd : (xs.map full).Nodup) (hr : ∀ a ∈ xs, undo (key a) = full a)
    (w : A → Nat) (p : A → Bool) (slots : List K)
    (hc : ∀ a ∈ xs, p a = true → key a ∈ slots) (b : Nat) :
    total w (xs.filter p) ≤ b * slots.length + total (fun a => w a - b) xs := by
  have hsub : ((xs.filter p).map key).Nodup :=
    (distinct xs full key undo hd hr).sublist (List.filter_sublist.map key)
  have fit : ((xs.filter p).map key).length ≤ slots.length := by
    apply room _ _ hsub
    intro k hk
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hk
    exact hc a (List.mem_filter.mp ha).1 (List.mem_filter.mp ha).2
  rw [List.length_map] at fit
  exact Nat.le_trans (cap xs w p b) (Nat.add_le_add_right (Nat.mul_le_mul_left b fit) _)

/-- Observable two-bit corollary, allowing an arbitrary pair of
    counterfactual deterministic decoders at the common cut. -/
abbrev Bits := Bool × Bool

def diff (u v : Bits) : Bits := (u.1 ^^ v.1, u.2 ^^ v.2)

def score (w : A → Nat) (x y : A → Bits) (a : A) : Nat :=
  (if (x a).1 = (y a).1 then w a else 0) + (if (x a).2 = (y a).2 then w a else 0)

def both (u : Bits) : Bool := !(u.1 || u.2)
def either (u : Bits) : Bool := !(u.1 && u.2)

theorem layers (xs : List A) (w : A → Nat) (x y : A → Bits) :
    total (score w x y) xs =
      total w (xs.filter fun a => both (diff (x a) (y a))) +
      total w (xs.filter fun a => either (diff (x a) (y a))) := by
  induction xs with
  | nil => rfl
  | cons a t ih =>
    rw [total, ih, List.filter_cons, List.filter_cons]
    have c (u v : Bits) :
        ((if u.1 = v.1 then w a else 0) + (if u.2 = v.2 then w a else 0)) =
        ((if both (diff u v) then w a else 0) + (if either (diff u v) then w a else 0)) := by
      rcases u with ⟨r,s⟩
      rcases v with ⟨i,j⟩
      cases r <;> cases s <;> cases i <;> cases j <;> simp [diff, both, either]
    unfold score
    rw [c (x a) (y a)]
    split <;> split <;> (try simp only [total]) <;> omega

theorem twoScores (xs : List A) (x : A → Bits) (z : A → K) (guess : K → Bits)
    (passive : Bits → F)
    (hd : (xs.map fun a => (passive (x a), z a)).Nodup)
    (w : A → Nat) (words : List K) (hz : ∀ a ∈ xs, z a ∈ words) (b c : Nat) :
    total (score w x (guess ∘ z)) xs ≤
      (b * words.length + total (fun a => w a - b) xs) +
      (c * (3 * words.length) + total (fun a => w a - c) xs) := by
  let key := fun a => (z a, diff (x a) (guess (z a)))
  let undo := fun k : K × Bits => (passive (diff k.2 (guess k.1)), k.1)
  have cancel (u v : Bits) : diff (diff u v) v = u := by
    rcases u with ⟨r,s⟩
    rcases v with ⟨i,j⟩
    cases r <;> cases s <;> cases i <;> cases j <;> rfl
  have hr (a : A) (_ : a ∈ xs) : undo (key a) = (passive (x a), z a) := by
    simp only [undo, key, cancel]
  let row := fun e : Bits => words.map fun k => (k,e)
  have member (a : A) (ha : a ∈ xs) (e : Bits) : (z a,e) ∈ row e :=
    List.mem_map_of_mem (f := fun k => (k,e)) (hz a ha)
  let h := weighted xs (fun a => (passive (x a), z a)) key undo hd hr w
  rw [layers]
  apply Nat.add_le_add
  · have h0 := h (fun a => both (diff (x a) ((guess ∘ z) a))) (row (false,false)) (by
      intro a ha hp
      simp only [Function.comp_apply] at hp
      have ok (e : Bits) (he : both e = true) : e = (false,false) := by
        rcases e with ⟨i,j⟩
        cases i <;> cases j <;> simp [both] at he ⊢
      unfold key
      rw [ok _ hp]
      exact member a ha _) b
    simpa only [row, List.length_map] using h0
  · have h1 := h (fun a => either (diff (x a) ((guess ∘ z) a)))
        (row (false,false) ++ row (false,true) ++ row (true,false)) (by
      intro a ha hp
      simp only [Function.comp_apply] at hp
      have ok (e : Bits) (he : either e = true) :
          e = (false,false) ∨ e = (false,true) ∨ e = (true,false) := by
        rcases e with ⟨i,j⟩
        cases i <;> cases j <;> simp [either] at he ⊢
      unfold key
      simp only [List.mem_append]
      rcases ok _ hp with eq | eq | eq
      · rw [eq]; exact .inl (.inl (member a ha _))
      · rw [eq]; exact .inl (.inr (member a ha _))
      · rw [eq]; exact .inr (member a ha _)) c
    simp only [row, List.length_append, List.length_map] at h1
    rw [show 3 * words.length = words.length + words.length + words.length by omega]
    exact h1

#print axioms room
#print axioms distinct
#print axioms cap
#print axioms weighted
#print axioms layers
#print axioms twoScores
end OrgC
