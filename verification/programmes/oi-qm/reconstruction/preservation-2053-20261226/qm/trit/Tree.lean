import Records
/-! Wire layouts for arbitrary-width split records. -/
open Lean.Grind Std Join Distill Records
namespace T9
inductive Layout where
 | empty
 | single
 | fork (l r : Layout)

def Layout.width : Layout → Nat
 | .empty => 0
 | .single => 1
 | .fork l r => l.width + r.width

abbrev Vec : Layout → Type
 | .empty => Unit
 | .single => Z
 | .fork l r => Vec l × Vec r

def dot : (a : Layout) → Vec a → Vec a → Z
 | .empty, _, _ => 0
 | .single, x, y => x*y
 | .fork l r, x, y => dot l x.1 y.1 + dot r x.2 y.2

structure Split (a b : Layout) where
 width : a.width = b.width
 g : Vec a → Vec b
 h : Vec a → Vec b
 gi : Vec b → Vec a
 hi : Vec b → Vec a
 gl : ∀ x, gi (g x) = x
 hl : ∀ x, hi (h x) = x
 gr : ∀ x, g (gi x) = x
 hr : ∀ x, h (hi x) = x
 dual : ∀ x y, dot b (g x) (h y) = dot a x y

theorem dualT (a b c d e f : Z) :
    (a-b)*(e-d) + ((a+b+c)*(0-d-e) + c*(d+e+f)) = a*d+(b*e+c*f) := by
  grind

theorem dualD (a b d e : Z) :
    (a-b)*(e-d) + (0-a-b)*(d+e) = a*d + b*e := by
  grind

def Split.par {a b c d} (p : Split a b) (q : Split c d) :
    Split (.fork a c) (.fork b d) where
  width := by simp only [Layout.width,p.width,q.width]
  g x := (p.g x.1, q.g x.2)
  h x := (p.h x.1, q.h x.2)
  gi x := (p.gi x.1, q.gi x.2)
  hi x := (p.hi x.1, q.hi x.2)
  gl x := by simp [p.gl, q.gl] <;> rfl
  hl x := by simp [p.hl, q.hl] <;> rfl
  gr x := by simp [p.gr, q.gr] <;> rfl
  hr x := by simp [p.hr, q.hr] <;> rfl
  dual x y := by simp only [dot, p.dual, q.dual]

abbrev Ix : Layout → Type
 | .empty => Empty
 | .single => Unit
 | .fork a b => Sum (Ix a) (Ix b)

def get : (a : Layout) → Vec a → Ix a → Z
 | .empty, _, i => nomatch i
 | .single, v, _ => v
 | .fork a _b, v, .inl i => get a v.1 i
 | .fork _a b, v, .inr i => get b v.2 i

def pack : (a : Layout) → (Ix a → Z) → Vec a
 | .empty, _ => ()
 | .single, f => f ()
 | .fork a b, f => (pack a (fun i => f (.inl i)), pack b (fun i => f (.inr i)))

theorem pack_get (a : Layout) (x : Vec a) : pack a (get a x) = x := by
  induction a with
  | empty => rfl
  | single => rfl
  | fork a b ih jh => simp only [pack,get,ih,jh] <;> rfl

def zvec : (a : Layout) → Vec a
 | .empty => ()
 | .single => 0
 | .fork a b => (zvec a, zvec b)

def basis : (a : Layout) → Ix a → Vec a
 | .empty, i => nomatch i
 | .single, _ => 1
 | .fork a b, .inl i => (basis a i, zvec b)
 | .fork a b, .inr j => (zvec a, basis b j)

theorem dot_swap (a : Layout) (x y : Vec a) : dot a x y = dot a y x := by
  induction a with
  | empty => rfl
  | single => change (x : Z)*y = (y : Z)*x; grind
  | fork a b ih jh => simp only [dot]; rw [ih,jh]

theorem dot_zero (a : Layout) (x : Vec a) : dot a x (zvec a) = 0 := by
  induction a with
  | empty => rfl
  | single => change (x : Z)*0 = 0; grind
  | fork a b ih jh => simp only [dot,zvec,ih,jh]; rfl

theorem dot_basis (a : Layout) (x : Vec a) (i : Ix a) : dot a x (basis a i) = get a x i := by
  induction a with
  | empty => cases i
  | single => change (x : Z)*1 = x; grind
  | fork a b ih jh =>
    cases i <;> simp only [dot,basis,ih,jh,dot_zero,get] <;> grind

abbrev Mat (a b : Layout) := Ix b → Ix a → Z

def act (a b : Layout) (m : Mat a b) (x : Vec a) (i : Ix b) : Z :=
  dot a (pack a (m i)) x

def Split.G {a b : Layout} (p : Split a b) : Mat a b :=
  fun i => get a (p.hi (basis b i))

theorem Split.action {a b : Layout} (p : Split a b) (x : Vec a) (i : Ix b) :
    act a b p.G x i = get b (p.g x) i := by
  unfold act Split.G
  rw [pack_get,dot_swap,← p.dual,p.hr,dot_basis]


theorem get_pack (a : Layout) (f : Ix a → Z) (i : Ix a) : get a (pack a f) i = f i := by
  induction a with
  | empty => cases i
  | single => rfl
  | fork a b ih jh => cases i <;> simp only [pack,get,ih,jh]

def address : (a : Layout) → Ix a → Nat
 | .empty, i => nomatch i
 | .single, _ => 0
 | .fork a _b, .inl i => address a i
 | .fork a b, .inr i => a.width + address b i

theorem address_lt (a : Layout) (i : Ix a) : address a i < a.width := by
  induction a with
  | empty => cases i
  | single => exact Nat.zero_lt_one
  | fork a b ih jh =>
    cases i with
    | inl i => have h := ih i; simp only [Layout.width,address]; omega
    | inr i => have h := jh i; simp only [Layout.width,address]; omega

theorem address_inj (a : Layout) (i j : Ix a) : address a i = address a j → i = j := by
  induction a with
  | empty => cases i
  | single => intro; rfl
  | fork a b ih jh =>
    cases i with
    | inl i =>
      cases j with
      | inl j => intro h; exact congrArg Sum.inl (ih i j h)
      | inr j => have h := address_lt a i; simp only [address]; omega
    | inr i =>
      cases j with
      | inl j => have h := address_lt a j; simp only [address]; omega
      | inr j => simp only [address]; intro h; exact congrArg Sum.inr (jh i j (by omega))

theorem address_onto (a : Layout) (n : Nat) (h : n < a.width) :
    ∃ i : Ix a, address a i = n := by
  induction a generalizing n with
  | empty => exact False.elim (Nat.not_lt_zero n h)
  | single => exact ⟨(),(Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ h)).symm⟩
  | fork a b ih jh =>
    by_cases left : n < a.width
    · obtain ⟨i,hi⟩ := ih n left
      exact ⟨.inl i,hi⟩
    · simp only [Layout.width] at h
      obtain ⟨i,hi⟩ := jh (n-a.width) (by omega)
      exact ⟨.inr i,by simp only [address,hi]; omega⟩

theorem get_zero (a : Layout) (i : Ix a) : get a (zvec a) i = 0 := by
  induction a with
  | empty => cases i
  | single => rfl
  | fork a b ih jh => cases i <;> simp only [zvec,get,ih,jh]

def kron (a : Layout) (i j : Ix a) : Z := get a (basis a i) j

theorem kron_self (a : Layout) (i : Ix a) : kron a i i = 1 := by
  unfold kron
  induction a with
  | empty => cases i
  | single => rfl
  | fork a b ih jh => cases i <;> simp only [basis,get,ih,jh]

theorem kron_ne (a : Layout) (i j : Ix a) (h : i ≠ j) : kron a i j = 0 := by
  unfold kron
  induction a with
  | empty => cases i
  | single => exact False.elim (h rfl)
  | fork a b ih jh =>
    cases i <;> cases j <;> simp only [basis,get,get_zero]
    · exact ih _ _ (fun e => h (congrArg Sum.inl e))
    · exact jh _ _ (fun e => h (congrArg Sum.inr e))

def Split.H {a b : Layout} (p : Split a b) : Mat a b :=
  fun i => get a (p.gi (basis b i))

theorem Split.actionH {a b : Layout} (p : Split a b) (x : Vec a) (i : Ix b) :
    act a b p.H x i = get b (p.h x) i := by
  unfold act Split.H
  rw [pack_get,← p.dual,p.gr,dot_swap,dot_basis]

def applyMat (a b : Layout) (m : Mat a b) (x : Vec a) : Vec b := pack b (act a b m x)

theorem Split.applyG {a b : Layout} (p : Split a b) (x : Vec a) :
    applyMat a b p.G x = p.g x := by
  unfold applyMat
  rw [funext (p.action x),pack_get]

theorem Split.applyH {a b : Layout} (p : Split a b) (x : Vec a) :
    applyMat a b p.H x = p.h x := by
  unfold applyMat
  rw [funext (p.actionH x),pack_get]

theorem Split.GHT {a b : Layout} (p : Split a b) (i j : Ix b) :
    dot a (pack a (p.G i)) (pack a (p.H j)) = kron b i j := by
  unfold Split.G Split.H kron
  rw [pack_get,pack_get,dot_swap,← p.dual,p.gr,p.hr,dot_swap,dot_basis]

theorem column {a b : Layout} (m : Mat a b) (i : Ix a) :
    pack b (fun j => m j i) = applyMat a b m (basis a i) := by
  unfold applyMat
  apply congrArg (pack b)
  funext j
  simp only [act,dot_basis,get_pack]

theorem Split.HTG {a b : Layout} (p : Split a b) (i j : Ix a) :
    dot b (pack b (fun k => p.H k i)) (pack b (fun k => p.G k j)) = kron a i j := by
  rw [column,column,p.applyH,p.applyG,dot_swap,p.dual,dot_swap,dot_basis]
  rfl

def InverseTranspose (a b : Layout) (g h : Mat a b) : Prop :=
  a.width = b.width ∧
  (∀ i j, dot a (pack a (g i)) (pack a (h j)) = kron b i j) ∧
  (∀ i j, dot b (pack b (fun k => h k i)) (pack b (fun k => g k j)) = kron a i j)

theorem Split.valid {a b : Layout} (p : Split a b) : InverseTranspose a b p.G p.H :=
  ⟨p.width,p.GHT,p.HTG⟩

end T9
