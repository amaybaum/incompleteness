import Balanced
namespace Integrated
variable {α S : Type}

/-- The multiplicities of a finite stock after each stocked launch has
been replicated once per possible data and request word. Stock entries
may be different even if their counts are identical. -/
def replication (copies : Nat) (w : List Nat) : List Nat :=
  w.flatMap fun v => List.replicate copies v

def concentration (w : List Nat) := (w.map fun v => v^v).prod

private theorem copies_one (k v : Nat) :
    (List.replicate k v).sum = v*k ∧
    concentration (List.replicate k v) = (v^v)^k := by
  induction k with
  | zero => simp [concentration]
  | succ k ih =>
    simp only [concentration,List.replicate_succ,List.sum_cons,List.map_cons,
      List.prod_cons,Nat.mul_succ,Nat.pow_succ _ k] at *
    rw [ih.1,ih.2]
    exact ⟨Nat.add_comm ..,Nat.mul_comm ..⟩

theorem replicate_profile (k : Nat) (w : List Nat) :
    (replication k w).sum = w.sum*k ∧
    concentration (replication k w) = concentration w ^ k := by
  induction w with
  | nil => simp [replication,concentration]
  | cons v w ih =>
    have eq : replication k (v::w) = List.replicate k v ++ replication k w := by
      simp [replication]
    rw [eq,List.sum_append,(copies_one _ _).1,ih.1,List.sum_cons,Nat.add_mul]
    have h := (copies_one k v).2
    simp only [concentration,List.map_append,List.prod_append,List.map_cons,List.prod_cons] at *
    rw [h,ih.2,Nat.mul_pow]
    exact ⟨True.intro,rfl⟩

/-- Quantities are still integers. N = mass xs c. Taking log base two and
dividing by N will give the real entropy expression for rational data. -/
theorem fresh_normalize (xs : List α) (c : α → Nat) (m gain K q : Nat)
    (w : List Nat) (hq : 0 < q)
    (hprof : xs.map c = replication (2^m*q) w)
    (h : mass xs c ^ mass xs c * gain ≤
      ((2*mass xs c)^m * (K*q))^mass xs c * geom xs c c) :
    w.sum ^ mass xs c * gain ≤
      (mass xs c ^ m * K)^mass xs c * concentration w ^ (2^m*q) := by
  let N := mass xs c
  have sum : N = w.sum*(2^m*q) := by
    unfold N mass
    rw [hprof,(replicate_profile ..).1]
  have co : geom xs c c = concentration w ^ (2^m*q) := by
    change geom xs c c = _
    have eq : geom xs c c = concentration (xs.map c) := by
      simp [geom,concentration,Function.comp_def]
    rw [eq,hprof,(replicate_profile ..).2]
  have f : (2*N)^m*(K*q) = (2^m*q)*(N^m*K) := by
    rw [Nat.mul_pow]; ac_rfl
  have t : N^N = (2^m*q)^N * w.sum^N := by
    rw [← Nat.mul_pow]
    exact congrArg (fun a => a^N) (by rw [Nat.mul_comm]; exact sum)
  have h' : N^N * gain ≤ ((2*N)^m*(K*q))^N * geom xs c c := h
  rw [t, f, Nat.mul_pow (2^m*q) (N^m*K), co, Nat.mul_assoc ((2^m*q)^N),Nat.mul_assoc ((2^m*q)^N)] at h'
  exact Nat.le_of_mul_le_mul_left h' (Nat.pow_pos (Nat.mul_pos (Nat.pow_pos (by decide)) hq))

/-- This normalization uses a launch profile ordered by stock, with a
complete equally weighted block of data and request words for each.
The operational interpretation of that preparation is separate. -/
theorem fresh_scores (xs : List α) (c : α → Nat) (as : List (Stage α S)) (s : α → S)
    (slots : List (S × List Bool)) (w : List Nat) (K q : Nat)
    (hn : xs.Nodup) (hc : ∀ x ∈ xs, 0 < c x)
    (cover : ∀ x ∈ xs, (finalStock as s x, queries as x) ∈ slots)
    (sep : ∀ x ∈ xs, ∀ y ∈ xs, s x = s y → messages as x = messages as y →
      queries as x = queries as y → x = y)
    (hq : 0 < q) (hK : slots.length = K*q)
    (profile : xs.map c = replication (2^(2*as.length)*q) w) :
    w.sum ^ mass xs c * gains xs c (tests as s) ≤
      (mass xs c ^ (2*as.length) * K)^mass xs c * concentration w ^ (2^(2*as.length)*q) := by
  apply fresh_normalize xs c _ _ K q w hq profile
  rw [← hK]
  exact repeated xs c as s slots hn hc cover sep

theorem fresh_balanced (xs : List α) (c : α → Nat) (as : List (Stage α S)) (s : α → S)
    (slots : List (S × List Bool)) (w : List Nat) (K q : Nat)
    (hn : xs.Nodup) (hc : ∀ x ∈ xs, 0 < c x)
    (cover : ∀ x ∈ xs, (finalStock as s x, queries as x) ∈ slots)
    (sep : ∀ x ∈ xs, ∀ y ∈ xs, s x = s y → messages as x = messages as y →
      queries as x = queries as y → x = y)
    (hq : 0 < q) (hK : slots.length = K*q)
    (profile : xs.map c = replication (2^(2*as.length)*q) w)
    (h : Nat) (hb : h ≤ mass xs c)
    (hs : 2*as.length * h ≤ countAcross xs c Test.credit (tests as s)) :
    w.sum ^ mass xs c * factor (mass xs c) h ^ (2*as.length) ≤
      (mass xs c ^ (2*as.length) * K)^mass xs c * concentration w ^ (2^(2*as.length)*q) := by
  apply fresh_normalize xs c _ _ K q w hq profile
  rw [← hK]
  exact repeated_mean xs c as s slots hn hc cover sep h hb hs

#print axioms fresh_scores
#print axioms fresh_balanced
end Integrated
