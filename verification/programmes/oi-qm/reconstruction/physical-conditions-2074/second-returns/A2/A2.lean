/-- graph argument: if the support {(f u, u)} of the pushed correlated pair is closed under a - b + c (coset), f is affine -/
theorem graph_affine {V W : Type} (tV : V → V → V → V) (tW : W → W → W → W) (f : V → W)
    (coset : ∀ a b c, ∃ u, (f u, u) = (tW (f a) (f b) (f c), tV a b c)) (a b c : V) :
    f (tV a b c) = tW (f a) (f b) (f c) := by
  obtain ⟨u, h⟩ := coset a b c
  have h1 := congrArg Prod.fst h; have h2 := congrArg Prod.snd h
  simp only at h1 h2; rw [← h2, h1]

/- weights on accessible states; a, b, c unnormalised as in A.lean -/
def ab (z : Int) : Int := if 0 ≤ z then z else -z
/-- pointwise bound with accessible state only: relation unseen (p00+p11 = p01+p10) forces |x|+|y| ≤ total -/
theorem accessible_bound (p q r s : Int) (hp : 0 ≤ p) (hq : 0 ≤ q) (hr : 0 ≤ r) (hs : 0 ≤ s) (h : p + s = q + r) :
    ab (p+q-r-s) + ab (p+r-q-s) ≤ p+q+r+s := by
  simp only [ab]; split <;> split <;> omega

/- two four-state cells, bits x p y q packed in n<16; AND law -/
def bit (n k : Nat) : Bool := (n / 2^k) % 2 == 1
def sg (b : Bool) : Int := if b then -1 else 1
def chi (u n : Nat) : Int := sg ((bit u 3 && bit n 3) ^^ (bit u 2 && bit n 2) ^^ (bit u 1 && bit n 1) ^^ (bit u 0 && bit n 0))
def andLaw (n : Nat) : Nat := if bit n 3 && bit n 1 then 8 else 0
def sum16 (g : Nat → Int) : Int := (List.range 16).foldl (fun s n => s + g n) 0
/-- characters readable without interaction: products of {1,x,p}: no cell has both bits set -/
def loc (u : Nat) : Bool := !(bit u 3 && bit u 2) && !(bit u 1 && bit u 0)
set_option maxRecDepth 100000 in
/-- AND law (many-to-one, not affine) sends every local readable function to a combination of local readable ones -/
theorem and_keeps_hidden : ∀ u, u < 16 → loc u = true → ∀ v, v < 16 → loc v = false →
    sum16 (fun n => chi u (andLaw n) * chi v n) = 0 := by decide
theorem and_not_injective : andLaw 0 = andLaw 1 := by decide
#print axioms graph_affine
#print axioms accessible_bound
#print axioms and_keeps_hidden
