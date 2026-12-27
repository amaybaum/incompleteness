import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.Basic

/-!
# One calibration for every fresh lossless cut

Each vertex is a local inventory. Use q = g₀ at the left and q = E − g₁
at the right. A threshold bit means left writes or right stays silent.
Only the left bit includes equality. The numeric order is local to a
site. Reachability adds both arrows for every pair in the tested support.
Rank bounds may additionally request bits at one distinguished cut.
-/

namespace JointGaps
set_option autoImplicit false

structure Grid (V Q : Type) [LinearOrder Q] where
  size : Nat
  cut : Nat → Q
  rise : ∀ i j, i < j → j < size → cut i < cut j
  left : V → Bool
  rank : V → Q → Nat
  bounded : ∀ i x, rank i x ≤ size
  bit : ∀ i x k, k < size →
    (rank i x ≤ k ↔ x < cut k ∨ (x = cut k ∧ left i = true))
  prior : V → V → Prop
  self : ∀ i, prior i i
  chain : ∀ i j k, prior i j → prior j k → prior i k
  side : ∀ i j, prior i j → left i = left j
  reach : V → V → Prop
  includePrior : ∀ i j, prior i j → reach i j
  path : ∀ i j k, reach i j → reach j k → reach i k
  lo : V → Q
  hi : V → Q
  valid : ∀ i, lo i ≤ hi i
  tightened : ∀ i j, prior i j → hi i ≤ hi j
  balance : Nat
  inside : balance < size
  a : V → Nat
  b : V → Nat
  lower : ∀ i, rank i (lo i) ≤ a i
  upper : ∀ i, b i ≤ rank i (hi i)
  pinLower : ∀ i, a i = rank i (lo i) ∨ a i = balance + 1
  pinUpper : ∀ i, b i = rank i (hi i) ∨ b i = balance

variable {V Q : Type} [LinearOrder Q] (d : Grid V Q)

def localLaw (q : V → Q) : Prop :=
  (∀ i, d.lo i ≤ q i ∧ q i ≤ d.hi i) ∧
  (∀ i j, d.prior i j → q i ≤ q j)

def pins (q : V → Q) : Prop :=
  ∀ i, d.a i ≤ d.rank i (q i) ∧ d.rank i (q i) ≤ d.b i

def shared (q : V → Q) : Prop :=
  localLaw d q ∧ pins d q ∧
  ∀ i j, d.reach i j → d.rank i (q i) ≤ d.rank j (q j)

def single (k : Nat) (q : V → Q) : Prop :=
  localLaw d q ∧ (k = d.balance → pins d q) ∧
  ∀ i j, d.reach i j → d.rank j (q j) ≤ k → d.rank i (q i) ≤ k

theorem rank_le {i j : V} {x y : Q} (s : d.left i = d.left j) (h : x ≤ y) :
    d.rank i x ≤ d.rank j y := by
  by_contra bad
  have hk := lt_of_lt_of_le (lt_of_not_ge bad) (d.bounded i x)
  apply bad
  apply (d.bit i x _ hk).mpr
  rcases (d.bit j y _ hk).mp le_rfl with a | ⟨a, b⟩
  · exact Or.inl (lt_of_le_of_lt h a)
  · rcases lt_or_eq_of_le h with e | e
    · exact Or.inl (e.trans_eq a)
    · exact Or.inr ⟨e.trans a, s.trans b⟩

/-- The two tie rules each admit every intermediate rank in a closed interval. -/
theorem realize [DenselyOrdered Q] (i : V) (n : Nat)
    (a : d.a i ≤ n) (b : n ≤ d.b i) :
    ∃ x, (d.lo i ≤ x ∧ x ≤ d.hi i) ∧ d.rank i x = n := by
  rcases lt_or_eq_of_le ((d.lower i).trans a) with l | l
  · rcases lt_or_eq_of_le (b.trans (d.upper i)) with u | u
    · cases n with
      | zero => exact (Nat.not_lt_zero _ l).elim
      | succ k =>
        have h := lt_of_lt_of_le u (d.bounded i (d.hi i))
        have hk := Nat.lt_succ_self k
        obtain ⟨x, hx, hy⟩ := exists_between (d.rise k (k+1) hk h)
        have r : d.rank i x = k+1 := by
          refine le_antisymm ((d.bit i x _ h).mpr (Or.inl hy)) ?_
          apply Nat.succ_le_of_lt
          apply lt_of_not_ge
          intro e
          rcases (d.bit i x k (hk.trans h)).mp e with z | ⟨z, _⟩
          · exact (not_lt_of_ge hx.le) z
          · exact hx.ne z.symm
        refine ⟨x, ⟨?_, ?_⟩, r⟩
        · apply le_of_not_gt
          intro e
          exact (not_le_of_gt l) (r.ge.trans (rank_le d (i := i) (j := i) rfl e.le))
        · apply le_of_not_gt
          intro e
          exact (not_le_of_gt u) ((rank_le d (i := i) (j := i) rfl e.le).trans r.le)
    · exact ⟨d.hi i, ⟨d.valid i, le_rfl⟩, u.symm⟩
  · exact ⟨d.lo i, ⟨le_rfl, d.valid i⟩, l⟩

theorem peak [Fintype V] (p : V → V → Prop) (hp : ∀ i, p i i)
    (f : V → Q) (i : V) : ∃ j, p j i ∧ ∀ t, p t i → f t ≤ f j := by
  classical
  let s := Finset.univ.filter (fun j => p j i)
  have mem (t : V) : t ∈ s ↔ p t i := by simp [s]
  obtain ⟨j, hj, h⟩ := Finset.exists_max_image s f ⟨i, (mem i).mpr (hp i)⟩
  exact ⟨j, (mem j).mp hj, fun t ht => h t ((mem t).mpr ht)⟩

variable [Fintype V] [DenselyOrdered Q]

/-- First propagate minimum ranks along every path. Then take maxima
only in the numeric order at the same site to enforce monotonicity. -/
theorem sharp : (∃ q, shared d q) ↔
    ∀ i j, d.reach i j → d.a i ≤ d.b j := by
  constructor
  · rintro ⟨q, _, bounds, ord⟩ i j e
    exact (bounds i).1.trans ((ord i j e).trans (bounds j).2)
  intro pass
  have refl (i : V) := d.includePrior i i (d.self i)
  obtain ⟨u, hu⟩ := Classical.axiomOfChoice (peak d.reach refl d.a)
  let r (i : V) := d.a (u i)
  have ra (i : V) : d.a i ≤ r i := (hu i).2 i (refl i)
  have rb (i : V) : r i ≤ d.b i := pass _ i (hu i).1
  have ord (i j : V) (e : d.reach i j) : r i ≤ r j :=
    (hu j).2 (u i) (d.path _ i j (hu i).1 e)
  obtain ⟨x, hx⟩ := Classical.axiomOfChoice (fun i => realize d i (r i) (ra i) (rb i))
  obtain ⟨v, hv⟩ := Classical.axiomOfChoice (peak d.prior d.self x)
  let q (i : V) := x (v i)
  have up (i : V) : x i ≤ q i := (hv i).2 i (d.self i)
  have eq (i : V) : d.rank i (q i) = r i := by
    have h := (hv i).1
    apply le_antisymm
    · exact (rank_le d (d.side _ _ h).symm (le_refl (x (v i)))).trans
        ((hx (v i)).2.le.trans (ord _ _ (d.includePrior _ _ h)))
    · exact (hx i).2.ge.trans (rank_le d (i := i) (j := i) rfl (up i))
  refine ⟨q, ⟨?_, ?_⟩, ?_, ?_⟩
  · intro i
    exact ⟨(hx i).1.1.trans (up i), (hx (v i)).1.2.trans (d.tightened _ _ (hv i).1)⟩
  · intro i j e
    exact (hv j).2 (v i) (d.chain _ _ _ (hv i).1 e)
  · intro i
    rw [eq i]
    exact ⟨ra i, rb i⟩
  · intro i j e
    rw [eq i, eq j]
    exact ord i j e

/-- Different numeric witnesses at the separate cuts suffice in this class.
Only the balanced cut has to include the requested orientations. -/
theorem separate : (∃ q, shared d q) ↔
    ∀ k, k < d.size → ∃ q, single d k q := by
  constructor
  · rintro ⟨q, law, bounds, ord⟩ k _
    exact ⟨q, law, fun _ => bounds, fun i j h u => (ord i j h).trans u⟩
  intro each
  apply (sharp d).mpr
  intro i j e
  obtain ⟨q, _, pin, step⟩ := each _ d.inside
  have p := pin rfl
  have base (h : d.b j ≤ d.balance) : d.a i ≤ d.balance :=
    (p i).1.trans (step i j e ((p j).2.trans h))
  rcases d.pinUpper j with bj | bj
  · rcases d.pinLower i with ai | ai
    · rcases lt_or_eq_of_le ((d.upper j).trans (d.bounded j _)) with lt | eq
      · obtain ⟨z, law, _, atK⟩ := each _ lt
        rw [ai]
        have l := rank_le d (i := i) (j := i) rfl (law.1 i).1
        have u := rank_le d (i := j) (j := j) rfl (law.1 j).2
        exact l.trans (atK i j e (u.trans bj.ge))
      · exact ai.le.trans ((d.bounded i _).trans eq.ge)
    · apply le_of_not_gt
      intro bad
      have h := Nat.le_of_lt_succ (lt_of_lt_of_eq bad ai)
      exact (Nat.not_succ_le_self _) (ai.ge.trans (base h))
  · exact (base bj.le).trans bj.ge

#print axioms rank_le
#print axioms realize
#print axioms peak
#print axioms sharp
#print axioms separate

end JointGaps
