/-! W3.  Out of reach: the speed limit against every machine.
Any second-order rule  X(n+2,c) = F n c (X n c) (X (n+1) at the neighbours of c)  on any cells C, any values V.  No reversibility, no finiteness, no background, no regular lattice.
The machine acts on a region U n that may move, grow, change shape or be infinite.  On U anything may happen, errors, new material and random choices included. -/
namespace Reach
variable {C V : Type} (nb : C → C → Prop) (F : Nat → C → V → (C → V) → V)
/-- the new value of c depends on its old value and on its neighbours only -/
def Local : Prop := ∀ n c o f g, (∀ d, nb c d → f d = g d) → F n c o f = F n c o g
/-- the rule holds at every written cell outside U -/
def Obeys (U : Nat → C → Prop) (X : Nat → C → V) : Prop := ∀ n c, ¬ U (n+2) c → X (n+2) c = F n c (X n c) (X (n+1))
/-- I contains U and everything U can influence -/
structure Cone (U I : Nat → C → Prop) : Prop where
  sub : ∀ n c, U n c → I n c
  own : ∀ n c, I n c → I (n+2) c
  side : ∀ n c d, nb c d → I (n+1) d → I (n+2) c
/-- the cells whose values the influenced region can meet -/
def Seen (I : Nat → C → Prop) (n : Nat) (c : C) : Prop := I n c ∨ I (n+2) c ∨ ∃ m d, n = m+1 ∧ nb d c ∧ I (m+2) d

variable {nb F}
/-- outside its cone a machine changes nothing -/
theorem untouched (loc : Local nb F) {U I : Nat → C → Prop} (h : Cone nb U I) {X Y : Nat → C → V} (rX : Obeys F U X) (rY : Obeys F U Y)
    (s : ∀ n c, n ≤ 1 → ¬ U n c → Y n c = X n c) : ∀ n c, ¬ I n c → Y n c = X n c := by
  intro n; induction n using Nat.strongRecOn with
  | _ n ih =>
    intro c hc
    match n, ih, hc with
    | 0, _, hc => exact s 0 c (by omega) fun u => hc (h.sub _ _ u)
    | 1, _, hc => exact s 1 c (by omega) fun u => hc (h.sub _ _ u)
    | n+2, ih, hc =>
      have u : ¬ U (n+2) c := fun u => hc (h.sub _ _ u)
      rw [rX n c u, rY n c u, ih n (by omega) c fun i => hc (h.own _ _ i)]
      exact loc _ _ _ _ _ fun d hd => ih (n+1) (by omega) d fun i => hc (h.side _ _ _ hd i)

/-- **Out of reach.**  X, X' : two pasts, left to themselves.  Y, Y' : the same two with a machine acting on U from tick 0 on.
`act`: what the machine does at tick n is the same whenever everything it can have met before is the same (it may adapt to all it has met).
If the free worlds differ nowhere where the machine's influence can meet it, no machine ever meets a difference. -/
theorem out_of_reach (loc : Local nb F) {U I : Nat → C → Prop} (h : Cone nb U I) {X X' Y Y' : Nat → C → V}
    (rX : Obeys F U X) (rX' : Obeys F U X') (rY : Obeys F U Y) (rY' : Obeys F U Y')
    (s : ∀ n c, n ≤ 1 → ¬ U n c → Y n c = X n c ∧ Y' n c = X' n c)
    (ahead : ∀ n c, Seen nb I n c → X n c = X' n c)
    (act : ∀ n, (∀ m c, m < n → Seen nb I m c → Y m c = Y' m c) → ∀ c, U n c → Y n c = Y' n c) :
    ∀ n c, Seen nb I n c → Y n c = Y' n c := by
  have c1 := untouched loc h rX rY fun n c a b => (s n c a b).1
  have c2 := untouched loc h rX' rY' fun n c a b => (s n c a b).2
  intro n; induction n using Nat.strongRecOn with
  | _ n ih =>
    intro c hc
    by_cases i : I n c
    · by_cases u : U n c
      · exact act n (fun m c hm hs => ih m hm c hs) c u
      match n, ih, hc, i, u with
      | 0, _, hc, i, u => rw [(s 0 c (by omega) u).1, (s 0 c (by omega) u).2]; exact ahead _ _ hc
      | 1, _, hc, i, u => rw [(s 1 c (by omega) u).1, (s 1 c (by omega) u).2]; exact ahead _ _ hc
      | n+2, ih, hc, i, u =>
        rw [rY n c u, rY' n c u, ih n (by omega) c (Or.inr (Or.inl i))]
        exact loc _ _ _ _ _ fun d hd => ih (n+1) (by omega) d (Or.inr (Or.inr ⟨n, c, rfl, hd, i⟩))
    · rw [c1 n c i, c2 n c i]; exact ahead _ _ hc

/-- **A return needs something ahead.**  Z, Z' : both pasts in changed surroundings (law everywhere).  The change is made at ticks 0, 1, the same for both pasts on U.
If the two ever differ where U's influence can meet it, then the surroundings were already different from the free ones outside U at tick 0 or 1. -/
theorem return_needs_preparation (loc : Local nb F) {U I : Nat → C → Prop} (h : Cone nb U I) {X X' Z Z' : Nat → C → V}
    (rX : ∀ n c, X (n+2) c = F n c (X n c) (X (n+1))) (rX' : ∀ n c, X' (n+2) c = F n c (X' n c) (X' (n+1)))
    (rZ : ∀ n c, Z (n+2) c = F n c (Z n c) (Z (n+1))) (rZ' : ∀ n c, Z' (n+2) c = F n c (Z' n c) (Z' (n+1)))
    (ahead : ∀ n c, Seen nb I n c → X n c = X' n c) (same : ∀ n c, n ≤ 1 → I n c → Z n c = Z' n c)
    {n : Nat} {c : C} (hc : Seen nb I n c) (ret : Z n c ≠ Z' n c) :
    ∃ k d, k ≤ 1 ∧ ¬ U k d ∧ (Z k d ≠ X k d ∨ Z' k d ≠ X' k d) := by
  apply Classical.byContradiction
  intro no
  have s : ∀ n c, n ≤ 1 → ¬ U n c → Z n c = X n c ∧ Z' n c = X' n c := fun n c a b =>
    ⟨Classical.byContradiction fun e => no ⟨n, c, a, b, Or.inl e⟩, Classical.byContradiction fun e => no ⟨n, c, a, b, Or.inr e⟩⟩
  have key : ∀ n c, Seen nb I n c → Z n c = Z' n c := by
    have c1 := untouched (U := U) loc h (fun n c _ => rX n c) (fun n c _ => rZ n c) fun n c a b => (s n c a b).1
    have c2 := untouched (U := U) loc h (fun n c _ => rX' n c) (fun n c _ => rZ' n c) fun n c a b => (s n c a b).2
    intro n; induction n using Nat.strongRecOn with
    | _ n ih =>
      intro c hc
      by_cases i : I n c
      · match n, ih, hc, i with
        | 0, _, hc, i => exact same 0 c (by omega) i
        | 1, _, hc, i => exact same 1 c (by omega) i
        | n+2, ih, hc, i =>
          rw [rZ, rZ', ih n (by omega) c (Or.inr (Or.inl i))]
          exact loc _ _ _ _ _ fun d hd => ih (n+1) (by omega) d (Or.inr (Or.inr ⟨n, c, rfl, hd, i⟩))
      · rw [c1 n c i, c2 n c i]; exact ahead _ _ hc
  exact ret (key n c hc)
/-- In *known* surroundings a returning difference is already a decoded bit: the cell where the two pasts differ shows the bit or its opposite at that tick. -/
theorem difference_is_decoded (X : Bool → Nat → C → Bool) {n : Nat} {c : C} (h : X true n c ≠ X false n c) : ∃ k, ∀ b, X b n c = xor b k := by
  refine ⟨X false n c, fun b => ?_⟩
  cases b
  · simp
  · revert h; cases X true n c <;> cases X false n c <;> simp
end Reach
#print axioms Reach.out_of_reach
#print axioms Reach.return_needs_preparation
#print axioms Reach.difference_is_decoded
