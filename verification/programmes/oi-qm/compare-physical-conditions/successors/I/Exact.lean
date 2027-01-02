import Record
import Geometry

/- The observation interface. S is the normalized single-cell body,
   E the allowed readings, C the family of qualifying recording experiments
   (including the ready state). Every pair of readings occurs in j.
   See REPORT.md for the transport obligations from Main. -/
namespace Four
open Lean.Grind
variable {R S E C : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

structure Model (R S E C : Type) [CommRing R] [LE R] where
  sharp : S → Prop
  read : E → S → R
  ask : S → E
  a : C → S
  b : C → S
  u : C → S
  v : C → S
  pointer : C → E
  j : C → E × E → S → R
  err : C → S → R
  bounds : ∀ e s, 0 ≤ read e s ∧ read e s ≤ 1
  exposed : ∀ c, sharp (a c)
  pOne : ∀ c, read (ask (a c)) (a c) = 1
  pZero : ∀ c, read (ask (a c)) (b c) = 0
  qOne : ∀ c, read (pointer c) (u c) = 1
  qZero : ∀ c, read (pointer c) (v c) = 0
  pin1 : ∀ c x y, read (ask (a c)) x = 1 → read (pointer c) y = 1 →
    x = a c ∧ y = u c
  pin0 : ∀ c x y, read (ask (a c)) x = 0 → read (pointer c) y = 0 →
    x = b c ∧ y = v c
  yes : ∀ c t, j c t (a c) = read t.1 (a c) * read t.2 (u c)
  no : ∀ c t, j c t (b c) = read t.1 (b c) * read t.2 (v c)
  good : ∀ c s, 0 ≤ err c s
  first : ∀ c, err c (a c) = 0
  second : ∀ c, err c (b c) = 0
  opposite : ∀ c s, ∃ y, err c s + err c y = err c (a c) + err c (b c)
  chord : ∀ c s, ∃ x y w, sharp x ∧ sharp y ∧
    read (ask (a c)) s = w * read (ask (a c)) x + (1-w) * read (ask (a c)) y ∧
    ∀ t, j c t s = w * j c t x + (1-w) * j c t y

variable (M : Model R S E C)
def p (c : C) := M.read (M.ask (M.a c))
def diag (c : C) (t : E × E) (l : R × S × S) : RecordCheck.Part R :=
  ⟨l.1, p M c l.2.1, M.read (M.pointer c) l.2.2,
    M.read t.1 l.2.1 * M.read t.2 l.2.2, 0⟩

/-- A single list of weighted products must work for all questions.
    The first marginal and mismatch are redundant entries in the joint table. -/
def Match (c : C) (s : S) : Prop :=
  ∃ xs : List (R × S × S), (∀ l ∈ xs, 0 ≤ l.1) ∧ ∀ t : E × E,
    RecordCheck.total (fun _ => 1) (xs.map (diag M c t)) = 1 ∧
    RecordCheck.total (fun z => z.p) (xs.map (diag M c t)) = p M c s ∧
    RecordCheck.total (fun z => RecordCheck.mismatch z.p z.q) (xs.map (diag M c t)) =
      M.err c s ∧
    RecordCheck.total (fun z => z.u) (xs.map (diag M c t)) = M.j c t s

def R4 : Prop := ∃ c s, M.sharp s ∧ ¬ Match M c s

def Line (c : C) (s : S) : Prop :=
  ∀ t, M.j c t s = M.j c t (M.a c) * p M c s + M.j c t (M.b c) * (1-p M c s)

theorem same (c : C) (s : S) : M.err c s = 0 := by
  obtain ⟨y,h⟩ := M.opposite c s
  exact RecordCheck.midpoint h (M.first c) (M.second c) (M.good c s) (M.good c y)

theorem product_iff (c : C) (s : S) : Match M c s ↔ Line M c s := by
  constructor
  · rintro ⟨xs,hw,h⟩ t
    obtain ⟨hn,hp,he,hj⟩ := h t
    rw [same] at he
    have ok : ∀ z ∈ xs.map (diag M c t),
        RecordCheck.allowed (M.j c t (M.a c)) (M.j c t (M.b c)) z := by
      intro z hz
      obtain ⟨l,hl,rfl⟩ := List.mem_map.mp hz
      refine ⟨hw l hl, (M.bounds _ _).1, (M.bounds _ _).2, (M.bounds _ _).1,
        (M.bounds _ _).2, ?_, ?_⟩
      · intro h₁ h₂
        obtain ⟨hx,hy⟩ := M.pin1 c l.2.1 l.2.2 h₁ h₂
        simp only [diag,hx,hy,M.yes]
      · intro h₁ h₂
        obtain ⟨hx,hy⟩ := M.pin0 c l.2.1 l.2.2 h₁ h₂
        simp only [diag,hx,hy,M.no]
    have hu := RecordCheck.unique _ ok he
    rw [hn,hp,hj] at hu
    exact hu
  · intro h
    have hs := M.bounds (M.ask (M.a c)) s
    have hp : 0 ≤ p M c s ∧ p M c s ≤ 1 := hs
    refine ⟨[(p M c s,M.a c,M.u c),(1-p M c s,M.b c,M.v c)],?_,?_⟩
    · intro l hl
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hl
      rcases hl with rfl|rfl
      · exact hp.1
      · change 0 ≤ 1-p M c s
        grind
    · intro t
      rw [same, h t, M.yes, M.no]
      simp only [List.map,diag,RecordCheck.total,RecordCheck.mismatch,p,M.pOne,
        M.pZero,M.qOne,M.qZero]
      grind

theorem all_line (no : ¬ R4 M) (c : C) (s : S) : Line M c s := by
  have on : ∀ z, M.sharp z → Line M c z := by
    intro z hz
    apply (product_iff M c z).mp
    exact Classical.byContradiction (fun hn => no ⟨c,z,hz,hn⟩)
  obtain ⟨x,y,w,hx,hy,hp,hj⟩ := M.chord c s
  intro t
  change p M c s = w*p M c x + (1-w)*p M c y at hp
  rw [hj t,on x hx t,on y hy t,hp]
  grind

end Four
#print axioms Four.product_iff
#print axioms Four.all_line
