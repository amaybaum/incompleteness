/-
LA2_RecordsPrice. What a small entropy per boundary cell costs (A2 findings 1, 2; support form: numbers of states, no logarithms).
Model: joint states are pairs (boundary, rest) in Fin b x Fin x. E = the allowed states, a list without repeats.
bd E = the boundary states that occur in E. For N cells with q values: b = q^N.
 price            |E| <= |bd E| * x
 price_event      if E is a fraction at least 1/K of all states, then b <= |bd E| * K:  records of weight 1/K can remove
                  at most a factor K of boundary states
 price_run        the same after any one-to-one change of the joint states (dynamics): it can't lower the price
 sigma_bound      in numbers: N*L <= S + R (L = ln q, S = boundary entropy, R = record weight); R <= S gives N*L <= 2*S
 attained         equality occurs: E = B0 x everything
 not_biased       for every N >= 1: the two constant configurations. Two states in all, so the entropy per cell is
                  ln2/N, as small as wanted, and yet every cell takes both values equally often
 no_price         nearest failure: without a bound on the record weight one allowed state gives entropy zero
Does NOT say: that records obey R <= S (an assumption), anything on the Shannon form for laws that aren't uniform on a set
(proved on paper only), which variable sigma refers to, or how large sigma is in nature.
-/
namespace LA2
/-- a list without repeats inside another list is not longer -/
theorem len_le {α : Type} [DecidableEq α] : ∀ {l m : List α}, l.Nodup → (∀ a ∈ l, a ∈ m) → l.length ≤ m.length
  | [], _, _, _ => by simp
  | a :: l, m, hl, h => by
    have ⟨ha, hl'⟩ := List.nodup_cons.1 hl
    have hm : a ∈ m := h a (by simp)
    have := len_le (m := m.erase a) hl' fun b hb =>
      (List.mem_erase_of_ne (fun e => ha (by rw [← e]; exact hb))).2 (h b (by simp [hb]))
    rw [List.length_erase_of_mem hm] at this
    have := List.length_pos_of_mem hm
    simp only [List.length_cons]; omega
variable {b x : Nat}
/-- boundary states that occur -/
def bd (E : List (Fin b × Fin x)) : List (Fin b) := (E.map Prod.fst).eraseDups
theorem mem_bd {E : List (Fin b × Fin x)} {i : Fin b} : i ∈ bd E ↔ ∃ j, (i, j) ∈ E := by
  simp [bd, List.mem_eraseDups]
theorem price (E : List (Fin b × Fin x)) (h : E.Nodup) : E.length ≤ (bd E).length * x := by
  have := len_le (m := (bd E).flatMap fun i => (List.finRange x).map fun j => (i, j)) h fun a ha => by
    simp only [List.mem_flatMap, List.mem_map, List.mem_finRange, true_and]
    exact ⟨a.1, mem_bd.2 ⟨a.2, ha⟩, a.2, rfl⟩
  have l : ∀ P : List (Fin b), (P.flatMap fun i => (List.finRange x).map fun j => (i, j)).length = P.length * x := by
    intro P; induction P with
    | nil => simp
    | cons a P ih => simp only [List.flatMap_cons, List.length_append, ih, List.length_map, List.length_finRange, List.length_cons, Nat.succ_mul]; omega
  rwa [l] at this
theorem price_event (E : List (Fin b × Fin x)) (h : E.Nodup) (K : Nat) (hx : 0 < x) (hK : b * x ≤ E.length * K) :
    b ≤ (bd E).length * K := by
  refine Nat.le_of_mul_le_mul_right ?_ hx
  calc b * x ≤ E.length * K := hK
    _ ≤ (bd E).length * x * K := Nat.mul_le_mul_right K (price E h)
    _ = (bd E).length * K * x := by simp only [Nat.mul_assoc, Nat.mul_comm x K]
theorem price_run (E : List (Fin b × Fin x)) (h : E.Nodup) (K : Nat) (hx : 0 < x) (hK : b * x ≤ E.length * K)
    (f : Fin b × Fin x → Fin b × Fin x) (hf : ∀ s t, f s = f t → s = t) : b ≤ (bd (E.map f)).length * K :=
  price_event (E.map f) (List.Pairwise.map f (fun s t (n : s ≠ t) e => n (hf s t e)) h) K hx (by simpa using hK)
/-- multiplied out: sigma = S/N >= L * S/(S+R) -/
theorem sigma_bound (N L S R : Nat) (h : N*L ≤ S + R) : S*(N*L) ≤ S*(S+R) ∧ (R ≤ S → N*L ≤ 2*S) :=
  ⟨Nat.mul_le_mul_left S h, fun r => by omega⟩
/-- b = 4 = 2^2 boundary states, x = 2: allowed boundary states 0 and 3 (two cells that agree); weight 1/2; equality -/
theorem attained : ∃ E : List (Fin 4 × Fin 2), E.Nodup ∧ E.length = (bd E).length * 2 ∧ 4*2 = E.length * 2 ∧ 4 = (bd E).length * 2 :=
  ⟨[(0,0),(0,1),(3,0),(3,1)], by decide, by decide, by decide, by decide⟩
theorem no_price : ∃ E : List (Fin 4 × Fin 2), E.Nodup ∧ (bd E).length = 1 ∧ ¬ 4 ≤ (bd E).length * 2 :=
  ⟨[(0,0)], by decide, by decide, by decide⟩
/-- the two constant configurations of N cells with values 0, 1 -/
def consts (N : Nat) : List (Fin N → Bool) := [fun _ => false, fun _ => true]
theorem not_biased (N : Nat) (hN : 0 < N) : (consts N).length = 2 ∧ (consts N)[0]? ≠ (consts N)[1]? ∧
    ∀ i : Fin N, ((consts N).filter fun c => c i).length = 1 ∧ ((consts N).filter fun c => !c i).length = 1 := by
  refine ⟨rfl, fun h => ?_, fun i => by simp [consts]⟩
  have := congrFun (Option.some.inj h) ⟨0, hN⟩
  exact Bool.noConfusion this
/-- the requested case q = 2, N = 4 as numbers 0..15 -/
theorem four_cells : ([0, 15] : List Nat).length = 2^1 ∧
    ∀ i < 4, (([0, 15] : List Nat).filter fun c => c.testBit i).length = 1 := by decide
end LA2
#print axioms LA2.price
#print axioms LA2.price_event
#print axioms LA2.price_run
#print axioms LA2.sigma_bound
#print axioms LA2.attained
#print axioms LA2.no_price
#print axioms LA2.not_biased
#print axioms LA2.four_cells
