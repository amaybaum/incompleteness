import Std

/-!
Affine factorization on any family of physical preparations closed under mixing.
No assumption that the family contains all point masses or is finite.
-/
namespace Retain
open Lean.Grind Std

variable {P K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

def Agrees (fs : List (P → K)) (p q : P) := ∀ f ∈ fs, f p = f q

def Keeps (fs : List (P → K)) (g : P → K) :=
  ∀ p q, Agrees fs p q → g p = g q

def span : List (P → K) → (P → K) → Prop
  | [], g => ∃ b, ∀ p, g p = b
  | f :: fs, g => ∃ c, span fs (fun p => g p - c * f p)

def linearOn (mix : P → P → K → P) (f : P → K) :=
  ∀ p q r, 0 ≤ r → r ≤ 1 → f (mix p q r) = r * f p + (1-r) * f q

def Division (K : Type) [CommRing K] [LE K] [LT K] :=
  ∀ x : K, 0 < x → ∃ y, 0 < y ∧ y*x = 1

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem sufficient (fs : List (P → K)) (g : P → K)
    (h : span fs g) : Keeps fs g := by
  induction fs generalizing g with
  | nil =>
    obtain ⟨b,hb⟩ := h
    intro p q _
    rw [hb,hb]
  | cons f fs ih =>
    obtain ⟨c,hc⟩ := h
    intro p q e
    have hf := e f (by simp)
    have hr := ih _ hc p q (fun u hu => e u (List.mem_cons_of_mem f hu))
    grind

theorem calibrate (div : Division K) (mix : P → P → K → P)
    (fs : List (P → K)) (f g : P → K)
    (hf : linearOn mix f) (hg : linearOn mix g)
    (hs : ∀ z ∈ fs, linearOn mix z) (hk : Keeps (f::fs) g)
    (u v : P) (hu : Agrees fs u v) (d : f v < f u)
    (p q : P) (hp : Agrees fs p q) (a : f q < f p) :
    (g p - g q)*(f u - f v) = (f p - f q)*(g u - g v) := by
  let A := f u - f v
  let B := f p - f q
  have hA : 0 < A := by unfold A; grind
  have hB : 0 < B := by unfold B; grind
  obtain ⟨w,hw,iw⟩ := div (A+B) (by grind)
  let r := w*A
  have hr : 0 ≤ r := by
    unfold r
    have := OrderedRing.mul_le_mul_of_nonneg_left (show 0 ≤ A by grind) (show 0 ≤ w by grind)
    grind
  have hr' : r ≤ 1 := by
    have := OrderedRing.mul_le_mul_of_nonneg_left (show 0 ≤ B by grind) (show 0 ≤ w by grind)
    unfold r
    grind
  have eq : r*B = (1-r)*A := by
    have h : w*(A+B)*A = A := by rw [iw]; grind
    unfold r
    grind
  have he : Agrees (f::fs) (mix p v r) (mix q u r) := by
    intro z hz
    rw [List.mem_cons] at hz
    rcases hz with e | e
    · subst z
      rw [hf p v r hr hr',hf q u r hr hr']
      unfold A B at eq
      grind
    · rw [hs z e p v r hr hr',hs z e q u r hr hr',hp z e,hu z e]
  have hz := hk _ _ he
  rw [hg p v r hr hr',hg q u r hr hr'] at hz
  have hz' := congrArg (fun x => x*(A+B)) hz
  have ha : r*(A+B) = A := by
    have := congrArg (fun x => x*A) iw
    unfold r
    grind
  change (g p - g q)*A = B*(g u - g v)
  have k1 := congrArg (fun x => x*(g p - g q - g v + g u)) ha
  grind

theorem exactSpan (div : Division K) (mix : P → P → K → P)
    (fs : List (P → K)) (g : P → K)
    (hs : ∀ z ∈ fs, linearOn mix z) (hg : linearOn mix g) :
    Keeps fs g ↔ span fs g := by
  refine ⟨?_, sufficient fs g⟩
  induction fs generalizing g with
  | nil =>
    intro hk
    by_cases he : ∃ p : P, True
    · obtain ⟨p,_⟩ := he
      exact ⟨g p, fun q => hk q p (by simp [Agrees])⟩
    · exact ⟨0, fun p => False.elim (he ⟨p, trivial⟩)⟩
  | cons f fs ih =>
    intro hk
    have hf := hs f (by simp)
    have ht : ∀ z ∈ fs, linearOn mix z :=
      fun z h => hs z (List.mem_cons_of_mem f h)
    by_cases ex : ∃ u v, Agrees fs u v ∧ f v < f u
    · obtain ⟨u,v,hu,hd⟩ := ex
      obtain ⟨w,_,hw⟩ := div (f u - f v) (by grind)
      let c := w*(g u - g v)
      refine ⟨c, ih _ ht ?_ ?_⟩
      · intro p q r h1 h2
        simp only [hg p q r h1 h2, hf p q r h1 h2]
        grind
      · intro p q h
        have cond : (g p - g q)*(f u - f v) = (f p - f q)*(g u - g v) := by
          by_cases h1 : f q < f p
          · exact calibrate div mix fs f g hf hg ht hk u v hu hd p q h h1
          by_cases h2 : f p < f q
          · have eq := calibrate div mix fs f g hf hg ht hk u v hu hd q p
                (fun z hz => (h z hz).symm) h2
            grind
          have eq := hk p q (by
            intro z hz
            rcases List.mem_cons.mp hz with e|e
            · subst z
              grind
            · exact h _ e)
          grind
        have t0 := congrArg (fun x => w*x) cond
        have t1 := congrArg (fun x => x*(g p-g q)) hw
        unfold c
        grind
    · have sf : Keeps fs f := by
        intro p q h
        have e : ¬ f q < f p := fun he => ex ⟨p,q,h,he⟩
        have d : ¬ f p < f q := fun he => ex ⟨q,p,fun z hz => (h z hz).symm,he⟩
        grind
      refine ⟨0, ih _ ht ?_ ?_⟩
      · intro p q r h1 h2
        simp only [hg p q r h1 h2]
        grind
      · intro p q h
        have := hk p q (by
          intro z hz
          rcases List.mem_cons.mp hz with e|e
          · subst z
            exact sf p q h
          · exact h _ e)
        grind

#print axioms calibrate
#print axioms sufficient
#print axioms exactSpan
end Retain
