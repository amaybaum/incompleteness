import Selector

/-! Shift balance on arbitrary finite lists. Only sums and cancellation are
needed for the equivalence. Exclusion also requires no nontrivial zero sums. -/
namespace Selector

def rot {q : Nat} (r : Fin q) : Fin q :=
  ⟨inc q r.val, Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le _) r.isLt)⟩

theorem rot_val {q : Nat} (r : Fin q) :
    (rot r).val = if r.val + 1 = q then 0 else r.val + 1 := by
  unfold rot inc
  split
  · rename_i he
    simp [he]
  · exact Nat.mod_eq_of_lt (by omega)

theorem rot_inj {q : Nat} (a b : Fin q) : rot a = rot b ↔ a = b := by
  constructor
  · intro h
    have hv := congrArg Fin.val h
    rw [rot_val, rot_val] at hv
    split at hv <;> split at hv <;> omega
  · exact congrArg _

theorem rot_onto {q : Nat} (a : Fin q) : ∃ b, rot b = a := by
  refine ⟨⟨if a.val = 0 then q - 1 else a.val - 1, by split <;> omega⟩, ?_⟩
  apply Fin.ext
  rw [rot_val]
  simp only
  split <;> split <;> omega

theorem cyclic {q : Nat} {W : Type} (f : Fin q → W) (step : ∀ r, f r = f (rot r)) :
    ∀ a b, f a = f b := by
  intro a b
  have climb : ∀ n, ∀ hn : n < q, f ⟨0, by omega⟩ = f ⟨n, hn⟩ := by
    intro n
    induction n with
    | zero => exact fun _ => rfl
    | succ n ih =>
      intro hn
      have h : rot (⟨n, by omega⟩ : Fin q) = ⟨n+1, hn⟩ := by
        apply Fin.ext
        rw [rot_val]
        simp only
        split <;> omega
      exact (ih (by omega)).trans ((step _).trans (congrArg f h))
  exact (climb _ a.isLt).symm.trans (climb _ b.isLt)

variable {W Z H : Type} [Zero W] [Add W]

structure Sums (W : Type) [Zero W] [Add W] : Prop where
  left : ∀ a : W, 0 + a = a
  assoc : ∀ a b c : W, a + (b + c) = a + b + c
  swap : ∀ a b c : W, a + (b + c) = b + (a + c)
  cancel : ∀ a b c : W, a + b = a + c → b = c

def mass (w : Z → W) (test : Z → Bool) : List Z → W
  | [] => 0
  | z::zs => if test z then w z + mass w test zs else mass w test zs

theorem split_mass (s : Sums W) (w : Z → W) (a b c : Z → Bool)
    (cover : ∀ z, a z = (b z || c z)) (disj : ∀ z, b z = true → c z = false)
    (zs : List Z) : mass w a zs = mass w b zs + mass w c zs := by
  induction zs with
  | nil => exact (s.left _).symm
  | cons z zs ih =>
    cases hb : b z with
    | true => simp [mass, cover, hb, disj z hb, ih, s.assoc]
    | false =>
      cases hc : c z with
      | false => simp [mass, cover, hb, hc, ih]
      | true => simp [mass, cover, hb, hc, ih, s.swap (w z) (mass w b zs)]

variable {q : Nat} [DecidableEq H]

def cell (hist : Z → H) (out : Z → Fin q) (h : H) (r : Fin q) (z : Z) : Bool :=
  decide (hist z = h ∧ out z = r)

def moved (live : Z → Bool) (out : Z → Fin q) (z : Z) : Fin q :=
  if live z then rot (out z) else out z

def M (w : Z → W) (zs : List Z) (hist : Z → H) (out : Z → Fin q) (live : Z → Bool)
    (h : H) (r : Fin q) :=
  mass w (fun z => live z && cell hist out h r z) zs

theorem adjacent (s : Sums W) (w : Z → W) (zs : List Z) (hist : Z → H)
    (out : Z → Fin q) (live : Z → Bool) (h : H) (r : Fin q) :
    mass w (cell hist (moved live out) h (rot r)) zs =
    mass w (cell hist out h (rot r)) zs ↔
      M w zs hist out live h r = M w zs hist out live h (rot r) := by
  let closed z := !live z && cell hist out h (rot r) z
  let opens a z := live z && cell hist out h a z
  have disj (a) : ∀ z, closed z = true → opens a z = false := by
    intro z
    cases e : live z <;> simp [closed, opens, e]
  have post := split_mass s w (cell hist (moved live out) h (rot r)) closed (opens r)
    (by intro z; cases e : live z <;> simp [closed, opens, cell, moved, e, rot_inj])
    (disj _) zs
  have pre := split_mass s w (cell hist out h (rot r)) closed (opens (rot r))
    (by intro z; cases e : live z <;> simp [closed, opens, e]) (disj _) zs
  rw [post, pre]
  exact ⟨s.cancel _ _ _, congrArg (mass w closed zs + ·)⟩

/-- The same prefix is used pointwise for each start. No assumption on
the law apart from the same weights on the same starts. -/
theorem balance (s : Sums W) (w : Z → W) (zs : List Z) (hist : Z → H)
    (out : Z → Fin q) (live : Z → Bool) :
    (∀ h r, mass w (cell hist (moved live out) h r) zs =
      mass w (cell hist out h r) zs) ↔
    (∀ h a b, M w zs hist out live h a = M w zs hist out live h b) := by
  constructor
  · intro eq h
    apply cyclic
    intro r
    exact (adjacent s w zs hist out live h r).mp (eq _ _)
  · intro flat h y
    obtain ⟨r, rfl⟩ := rot_onto y
    exact (adjacent s w zs hist out live h r).mpr (flat h _ _)

theorem zero_mass (s : Sums W) (nz : ∀ a b : W, a + b = 0 → a = 0 ∧ b = 0)
    (w : Z → W) (test : Z → Bool) (zs : List Z) :
    mass w test zs = 0 ↔ ∀ z ∈ zs, test z = true → w z = 0 := by
  induction zs with
  | nil => simp [mass]
  | cons z zs ih =>
    have eq : ∀ a b : W, a + b = 0 ↔ a = 0 ∧ b = 0 := by
      intro a b
      refine ⟨nz a b, ?_⟩
      rintro ⟨rfl,rfl⟩
      exact s.left _
    cases e : test z <;> simp [mass, e, eq, ih]

/-- Prior exclusions may be reused. This works for arbitrary transcript tests
and in particular for two open cells of a flat prefix. -/
theorem delete (s : Sums W) (nz : ∀ a b : W, a + b = 0 → a = 0 ∧ b = 0)
    (w : Z → W) (a b : Z → Bool) (zs : List Z)
    (eq : mass w a zs = mass w b zs)
    (gone : ∀ z ∈ zs, a z = true → w z = 0) :
    ∀ z ∈ zs, b z = true → w z = 0 := by
  rw [← zero_mass s nz, ← eq]
  exact (zero_mass s nz _ _ _).mpr gone


def port {q k : Nat} (hq : 2 ≤ q) (hk : 2 ≤ k) (s : State) : Fin q :=
  ⟨(run q s k).c 0, by
    cases k with
    | zero => omega
    | succ n =>
      simp only [run, tick, update]
      exact Nat.mod_lt _ (by omega)⟩

def logOf (q k : Nat) (s : State) (t : Fin k) : Nat × Nat :=
  ((run q s t.val).p 0, (run q s t.val).c 0)

/-- A transcript may retain the full precommitment port pairs and any
side information shared pointwise across the two choices. -/
theorem port_balance {k : Nat} (hq : 2 ≤ q) (hk : 2 ≤ k)
    (s : Sums W) (w : Z → W) (zs : List Z) (u v : Z → State)
    (record : Z → (Fin k → Nat × Nat) → H)
    (agree : ∀ z, Before (u z) (v z) (-(k : Int)) (2*k))
    (one : ∀ z, (v z).c (2*k) = inc q ((u z).c (2*k))) :
    (∀ h r,
      mass w (cell (fun z => record z (logOf q k (v z))) (fun z => port hq hk (v z)) h r) zs =
      mass w (cell (fun z => record z (logOf q k (u z))) (fun z => port hq hk (u z)) h r) zs) ↔
    let m := M w zs (fun z => record z (logOf q k (u z))) (fun z => port hq hk (u z))
      (fun z => gate q (u z) (2*k) k)
    ∀ h a b, m h a = m h b := by
  have pre : (fun z => record z (logOf q k (v z))) =
      (fun z => record z (logOf q k (u z))) := by
    funext z
    apply congrArg (record z)
    funext t
    obtain ⟨hp,hc⟩ := (first_arrival (agree z) (one z)).1 t t.isLt
    exact Prod.ext hp hc
  have post : (fun z => port hq hk (v z)) =
      moved (fun z => gate q (u z) (2*k) k) (fun z => port hq hk (u z)) := by
    funext z
    apply Fin.ext
    have hz := (first_arrival (agree z) (one z)).2.2
    cases e : gate q (u z) (2*k) k <;>
      simp [moved, rot, pushed, port, e] at hz ⊢ <;> exact hz
  rw [pre, post]
  exact balance s w zs _ _ _

#print axioms port_balance
#print axioms balance
#print axioms delete
end Selector
