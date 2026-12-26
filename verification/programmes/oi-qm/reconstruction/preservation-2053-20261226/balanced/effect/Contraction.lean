import Interface
/-! A contraction on one tensor factor, with the other index type left arbitrary. -/
open Lean.Grind Std Quantum Scope
namespace Contraction
variable {R I J D : Type} [Field R]

structure Good (F : Mat R I → Mat R J) : Prop where
  mapsPlus : ∀ M N, F (plus M N) = plus (F M) (F N)
  mapsScale : ∀ c M, F (scale c M) = scale c (F M)
  mapsGram : ∀ M, Gram M → Gram (F M)

def pullback (p : J → I) (M : Mat R I) : Mat R J := fun i j => M (p i) (p j)

theorem pullback_good (p : J → I) : Good (pullback (R:=R) p) := by
  refine ⟨fun _ _ => rfl, fun _ _ => rfl, ?_⟩
  intro M h
  induction h with
  | rank v => exact Gram.rank (fun i => v (p i))
  | sum _ _ ih jh => exact Gram.sum ih jh

theorem Good.comp {F : Mat R I → Mat R J} {G : Mat R J → Mat R D}
    (g : Good G) (f : Good F) : Good (fun M => G (F M)) := by
  refine ⟨?_, ?_, fun M h => g.mapsGram _ (f.mapsGram M h)⟩
  · intro M N
    rw [f.mapsPlus,g.mapsPlus]
  · intro c M
    rw [f.mapsScale,g.mapsScale]

theorem Good.sum {F G : Mat R I → Mat R J} (f : Good F) (g : Good G) :
    Good (fun M => plus (F M) (G M)) := by
  refine ⟨?_, ?_, fun M h => .sum (f.mapsGram M h) (g.mapsGram M h)⟩
  · intro M N
    rw [f.mapsPlus,g.mapsPlus]
    funext i j
    simp only [plus,add]
    congr 1 <;> grind
  · intro c M
    rw [f.mapsScale,g.mapsScale]
    funext i j
    simp only [plus,scale,add]
    congr 1 <;> grind

def realMul (c : R) (v : C R) : C R := (c*v.1,c*v.2)

theorem sReal (l : List I) (c : R) (f : I → C R) :
    s l (fun i => realMul c (f i)) = realMul c (s l f) := by
  induction l with
  | nil => simp only [s,realMul]; congr 1 <;> grind
  | cons _ _ ih => simp only [s,ih]; simp only [add,realMul]; congr 1 <;> grind

def term (a b z : C R) := mul (mul a z) (star b)

def contract (l : List I) (K : I → C R) (M : Mat R (I × J)) : Mat R J :=
  fun i j => s l fun x => s l fun y => term (K x) (K y) (M (x,i) (y,j))

def value (l : List I) (K : I → C R) (A : Mat R I) : C R :=
  s l fun x => s l fun y => term (K x) (K y) (A x y)

theorem contract_good (l : List I) (K : I → C R) : Good (contract (J:=J) l K) := by
  have plusC (M N : Mat R (I × J)) :
      contract l K (plus M N) = plus (contract l K M) (contract l K N) := by
    have e (a b z t : C R) : term a b (add z t) = add (term a b z) (term a b t) := by
      simp only [term,add,mul,star]; congr 1 <;> grind
    funext i j
    simp only [contract,plus,e,sAdd]
  refine ⟨plusC, ?_, ?_⟩
  · intro c M
    have e (a b z : C R) : term a b (c*z.1,c*z.2) = realMul c (term a b z) := by
      simp only [term,realMul,mul,star]; congr 1 <;> grind
    funext i j
    simp only [contract,scale,e,sReal]
    rfl
  · intro M h
    induction h with
    | rank v =>
      let w := fun j => s l fun x => mul (K x) (v (x,j))
      have eq : contract l K (pureM v) = pureM w := by
        have e (a b z t : C R) :
            term a b (mul z (star t)) = mul (mul a z) (star (mul b t)) := by
          simp only [term,mul,star]; congr 1 <;> grind
        funext i j
        simp only [contract,pureM,e,sStar,sMul]
        rfl
      rw [eq]
      exact .rank _
    | sum _ _ ih jh =>
      rw [plusC]
      exact .sum ih jh

theorem contract_tens (l : List I) (K : I → C R) (A : Mat R I) (B : Mat R J)
    (i j : J) :
    contract l K (tens A B) i j = mul (value l K A) (B i j) := by
  have e (a b z t : C R) : term a b (mul z t) = mul (term a b z) t := by
    simp only [term,mul,star]; congr 1 <;> grind
  simp only [contract,tens,e,sMul,value]

theorem assoc (A : Mat R I) (B : Mat R J) (M : Mat R D) :
    pullback (fun p : I × J × D => ((p.1,p.2.1),p.2.2)) (tens (tens A B) M) =
      tens A (tens B M) := by
  funext i j
  simp only [pullback,tens,mul]
  congr 1 <;> grind

end Contraction
