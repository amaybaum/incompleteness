import Std

/- Exact deterministic response summaries, with freely composable queries. -/
namespace CausalCapacity

variable {X Q : Type} (read : X → Q → Bool)

def record (qs : List Q) (x : X) : List Bool := qs.map (read x)

def Ceiling (k : Nat) : Prop :=
  ∀ (xs : Fin (k+1) → X) (qs : List Q), qs.length ≤ k →
    ¬ Function.Injective (fun i => record read qs (xs i))

def Summary (k : Nat) : Prop :=
  ∃ (enc : X → Fin k) (out : Fin k → Q → Bool), ∀ x, out (enc x) = read x

theorem separate {k : Nat} (xs : Fin (k+1) → X)
    (h : Function.Injective (fun i => read (xs i))) :
    ∃ qs : List Q, qs.length ≤ k ∧
      Function.Injective (fun i => record read qs (xs i)) := by
  classical
  induction k with
  | zero =>
    refine ⟨[], by simp, ?_⟩
    intro i j _
    exact Fin.ext (by omega)
  | succ k ih =>
    obtain ⟨qs, len, sep⟩ := ih (fun i => xs i.succ)
      (fun _ _ eq => Fin.succ_inj.mp (h eq))
    by_cases col : ∃ i : Fin (k+1),
        record read qs (xs 0) = record read qs (xs i.succ)
    · obtain ⟨i, hi⟩ := col
      have ex : ∃ q, read (xs 0) q ≠ read (xs i.succ) q := by
        apply Classical.byContradiction
        intro hn
        have hh := h (show read (xs 0) = read (xs i.succ) from
          funext fun q => Classical.byContradiction fun ne => hn ⟨q, ne⟩)
        exact Fin.succ_ne_zero i hh.symm
      obtain ⟨q, hq⟩ := ex
      have fresh (j : Fin (k+1)) :
          record read (q :: qs) (xs 0) ≠ record read (q :: qs) (xs j.succ) := by
        intro eq
        have ⟨head, tail⟩ := List.cons.inj eq
        have ij := sep (hi.symm.trans tail)
        subst j
        exact hq head
      refine ⟨q :: qs, by simpa using len, ?_⟩
      intro a b
      induction a using Fin.cases <;> induction b using Fin.cases
      · exact fun _ => rfl
      · exact fun eq => False.elim (fresh _ eq)
      · exact fun eq => False.elim (fresh _ eq.symm)
      · exact fun eq => congrArg Fin.succ (sep (List.cons.inj eq).2)
    · refine ⟨qs, Nat.le_succ_of_le len, ?_⟩
      intro a b
      induction a using Fin.cases <;> induction b using Fin.cases
      · exact fun _ => rfl
      · exact fun eq => False.elim (col ⟨_, eq⟩)
      · exact fun eq => False.elim (col ⟨_, eq.symm⟩)
      · exact fun eq => congrArg Fin.succ (sep eq)

theorem greedy (k : Nat) :
    Summary read k ∨ ∃ xs : Fin (k+1) → X,
      Function.Injective (fun i => read (xs i)) := by
  classical
  induction k with
  | zero =>
    by_cases h : Nonempty X
    · obtain ⟨x⟩ := h
      exact Or.inr ⟨fun _ => x, fun i j _ => Fin.ext (by omega)⟩
    · exact Or.inl ⟨fun x => (h ⟨x⟩).elim, Fin.elim0, fun x => (h ⟨x⟩).elim⟩
  | succ k ih =>
    rcases ih with ⟨enc, out, ok⟩ | ⟨xs, sep⟩
    · exact Or.inl ⟨fun x => (enc x).succ, Fin.cases (fun _ => false) out,
        fun x => by simp [ok]⟩
    · by_cases covered : ∀ x : X, ∃ i, read (xs i) = read x
      · exact Or.inl ⟨fun x => Classical.choose (covered x), fun i => read (xs i),
          fun x => Classical.choose_spec (covered x)⟩
      · obtain ⟨x, hx⟩ := Classical.not_forall.mp covered
        refine Or.inr ⟨Fin.cases x xs, ?_⟩
        intro a b
        induction a using Fin.cases <;> induction b using Fin.cases <;> simp only [Fin.cases_zero, Fin.cases_succ]
        · exact fun _ => True.intro
        · exact fun eq => False.elim (hx ⟨_, eq.symm⟩)
        · exact fun eq => False.elim (hx ⟨_, eq⟩)
        · exact fun eq => congrArg Fin.succ (sep eq)

theorem fin_le {m n : Nat} (f : Fin m → Fin n) (h : Function.Injective f) : m ≤ n := by
  have nd (l : List (Fin m)) (hl : l.Nodup) : (l.map f).Nodup := by
    induction l with
    | nil => simp
    | cons x l ih =>
      obtain ⟨hn, ht⟩ := List.nodup_cons.mp hl
      refine List.nodup_cons.mpr ⟨?_, ih ht⟩
      intro eq
      obtain ⟨y, hy, e⟩ := List.mem_map.mp eq
      exact hn ((h e) ▸ hy)
  have sz := (nd _ (List.nodup_finRange m)).length_le_of_subset
    (l₂ := List.finRange n) (fun _ _ => List.mem_finRange _)
  simpa using sz

theorem criterion (k : Nat) : Ceiling read k ↔ Summary read k := by
  constructor
  · intro ceiling
    rcases greedy read k with yes | ⟨xs, h⟩
    · exact yes
    obtain ⟨qs, len, sep⟩ := separate read xs h
    exact (ceiling xs qs len sep).elim
  · rintro ⟨enc, out, ok⟩ xs qs _ sep
    have inj : Function.Injective (fun i => enc (xs i)) := by
      intro i j eq
      apply sep
      have e := (ok (xs i)).symm.trans ((congrArg out eq).trans (ok (xs j)))
      exact congrArg (fun r => qs.map r) e
    have := fin_le _ inj
    omega

#print axioms separate
#print axioms criterion

/-- Preparation n answers yes at n alone. Its pre-query code cannot be finite. -/
def single (n q : Nat) : Bool := decide (n = q)

theorem unbounded (k : Nat) : ¬ Summary single k := by
  rintro ⟨enc, out, ok⟩
  have inj : Function.Injective (fun i : Fin (k+1) => enc i.val) := by
    intro i j eq
    have e := (ok i.val).symm.trans ((congrArg out eq).trans (ok j.val))
    have v := congrFun e j.val
    exact Fin.ext (by simpa [single] using v)
  have := fin_le _ inj
  omega

/-- A fixed finite decision tree. Each new setting depends on earlier answers. -/
inductive Tree (Q : Type) where
  | stop
  | ask (q : Q) (next : Bool → Tree Q)

def transcript (r : Q → Bool) : Tree Q → List Bool
  | .stop => []
  | .ask q next => r q :: transcript r (next (r q))

def zeroPath : Tree Q → List Q
  | .stop => []
  | .ask q next => q :: zeroPath (next false)

theorem missed (t : Tree Q) (r : Q → Bool)
    (h : ∀ q ∈ zeroPath t, r q = false) :
    transcript r t = transcript (fun _ => false) t := by
  induction t with
  | stop => rfl
  | ask q next ih =>
    have hq : r q = false := h q (by simp [zeroPath])
    simp only [transcript, hq]
    exact congrArg (List.cons false) (ih false (fun a ha => h a (by simp [zeroPath, ha])))

/-- Adaptive separation of zero from all singletons forces k probes on zero. -/
theorem sharp {k : Nat} (t : Tree (Fin k))
    (ok : ∀ i : Fin k, transcript (fun q => decide (q = i)) t ≠
        transcript (fun _ => false) t) : k ≤ (zeroPath t).length := by
  have sub : List.finRange k ⊆ zeroPath t := by
    intro i _
    apply Classical.byContradiction
    intro hn
    apply ok i
    apply missed
    intro q hq
    have ne : q ≠ i := fun eq => hn (eq ▸ hq)
    simp [ne]
  simpa using (List.nodup_finRange k).length_le_of_subset sub

#print axioms unbounded
#print axioms sharp
end CausalCapacity
