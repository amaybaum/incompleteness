import Std

/-!
Local obstructions. Compute with integers and reduce before using a
finite table. The last two rows of a putative eraser can carry any
fixed additions. No restriction on the remaining field is needed.
-/
namespace PulseLimit

abbrev Six := Int × Int × Int × Int × Int × Int

def total (x : Six) : Int :=
  x.1 + x.2.1 + x.2.2.1 + x.2.2.2.1 + x.2.2.2.2.1 + x.2.2.2.2.2

def plus (x d : Six) : Six :=
  ((x.1 + d.1)%8, (x.2.1 + d.2.1)%8, (x.2.2.1 + d.2.2.1)%8,
   (x.2.2.2.1 + d.2.2.2.1)%8, (x.2.2.2.2.1 + d.2.2.2.2.1)%8,
   (x.2.2.2.2.2 + d.2.2.2.2.2)%8)

def offset (old : Int) (x : Six) := 1 + total x - 3*old

def raw (old : Int) (x : Six) (d : Int) :=
  ((1 + total x)/3 - old + d)%8

theorem translate (old : Int) (x d : Six) :
    (offset old (plus x d) - offset old x - total d)%8 = 0 := by
  unfold offset total plus
  dsimp
  omega

theorem cannot_blank (a b : Int) (x y d : Six) (e : Int)
    (gap : (offset a x - offset b y)%8 = 4) :
    raw a (plus x d) e ≠ raw b (plus y d) e := by
  have h := translate a x d
  have k := translate b y d
  unfold raw
  unfold offset at *
  omega

/-- In the parity row of the long-delay detector, raw memory in
0,1,4 means contact 3. Digits 3,5 mean contact 4. -/
def transfer (s h m : Nat) := (((m+s)%8+h)/3)%8

def separate (s h k : Nat) : Prop :=
  ∀ m : Fin 8, m.val=0 ∨ m.val=1 ∨ m.val=4 →
    ∀ n : Fin 8, n.val=3 ∨ n.val=5 →
      transfer s h m.val ≠ transfer s k n.val

theorem narrow : ∀ s : Fin 8, ∀ h : Fin 24,
    separate s.val h.val h.val → s.val=4 ∧ h.val%3=2 := by
  unfold separate transfer
  decide +kernel

theorem conflict : ∀ h k : Fin 24,
    h.val%3=2 → k.val%3=2 → h.val%2≠k.val%2 →
    separate 4 h.val k.val → separate 4 k.val h.val → False := by
  unfold separate transfer
  decide +kernel

theorem no_reader (s : Fin 8) (h k : Fin 24) (D : Nat → Bool)
    (gap : h.val%2≠k.val%2)
    (pos : ∀ q, q=h.val ∨ q=k.val → ∀ m, m=0 ∨ m=1 ∨ m=4 →
      D (transfer s.val q m) = true)
    (neg : ∀ q, q=h.val ∨ q=k.val → ∀ m, m=3 ∨ m=5 →
      D (transfer s.val q m) = false) : False := by
  have ok : ∀ a b, (a=h.val ∨ a=k.val) → (b=h.val ∨ b=k.val) →
      separate s.val a b := by
    intro a b ha hb m hm n hn e
    have h₁ := pos a ha _ hm
    rw [e,neg b hb _ hn] at h₁
    contradiction
  have ⟨hs,hh⟩ := narrow s h (ok _ _ (.inl rfl) (.inl rfl))
  have hk := (narrow s k (ok _ _ (.inr rfl) (.inr rfl))).2
  rw [hs] at ok
  exact conflict h k hh hk gap (ok _ _ (.inl rfl) (.inr rfl))
    (ok _ _ (.inr rfl) (.inl rfl))

end PulseLimit
#print axioms PulseLimit.translate
#print axioms PulseLimit.cannot_blank
#print axioms PulseLimit.narrow
#print axioms PulseLimit.conflict
#print axioms PulseLimit.no_reader
