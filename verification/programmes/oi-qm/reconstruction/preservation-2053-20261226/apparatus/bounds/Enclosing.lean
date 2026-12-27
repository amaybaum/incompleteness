import Mask
/- Verification of the specified enclosing control, not a physical selector. -/
open N1 Mask
namespace Enclosing

def zeroSites : List Site :=
  [I,L,J,D,K,B, ⟨2,0,0⟩,⟨1,1,0⟩,⟨1,-1,0⟩,⟨1,0,1⟩,⟨1,0,-1⟩]
def oneSites : List Site :=
  [I,L,J,D,K,B, ⟨2,0,0⟩,⟨0,2,0⟩,⟨0,0,2⟩,
   ⟨1,1,0⟩,⟨1,-1,0⟩,⟨-1,1,0⟩,⟨-1,-1,0⟩,
   ⟨1,0,1⟩,⟨1,0,-1⟩,⟨-1,0,1⟩,⟨-1,0,-1⟩,
   ⟨0,1,1⟩,⟨0,1,-1⟩,⟨0,-1,1⟩,⟨0,-1,-1⟩]

def inside (p : Site) : Bool :=
  decide (p ≠ origin ∧ -1 ≤ p.x ∧ p.x ≤ 2 ∧ -1 ≤ p.y ∧ p.y ≤ 2 ∧ -1 ≤ p.z ∧ p.z ≤ 2)

theorem footprint : zeroSites.length = 11 ∧ oneSites.length = 21 ∧
    (origin :: zeroSites).Nodup ∧ oneSites.Nodup ∧
    (I :: zeroSites ++ oneSites).all inside = true := by decide

def z (a b : Bool) (p : Site) : Bool :=
  if p = origin then b else if p = I then a else
  decide (p ∈ [L,D,B,J,⟨2,0,0⟩])
def u (p : Site) : Bool := decide (p ∈ [⟨2,0,0⟩,⟨-1,-1,0⟩,⟨-1,0,-1⟩,⟨0,-1,-1⟩])

def EarlyData (s : Start) (a b : Bool) : Prop :=
  (∀ p ∈ zeroSites, history s 1 p = z a false p) ∧
  (∀ p ∈ oneSites, history s 2 p = u p) ∧ s false I = b

def CutData (s : Start) (a b : Bool) : Prop :=
  (∀ p ∈ origin :: zeroSites, history s 1 p = z a b p) ∧
  (∀ p ∈ oneSites, history s 2 p = u p)

theorem shift_origin (s : Start) (a : Bool)
    (h : ∀ p ∈ zeroSites, history s 1 p = z a false p)
    (k : ∀ p ∈ oneSites, history s 2 p = u p) :
    s false I = history s 1 origin := by
  have w := k I (by decide)
  change update (s false I) ((neighbours I).map (history s 1)) = false at w
  have shape : neighbours I =
    [⟨2,0,0⟩,origin,⟨1,1,0⟩,⟨1,-1,0⟩,⟨1,0,1⟩,⟨1,0,-1⟩] := by decide
  rw [shape] at w
  simp only [List.map_cons,List.map_nil] at w
  rw [h ⟨2,0,0⟩ (by decide),h ⟨1,1,0⟩ (by decide),h ⟨1,-1,0⟩ (by decide),
    h ⟨1,0,1⟩ (by decide),h ⟨1,0,-1⟩ (by decide)] at w
  change update (s false I) [true,history s 1 origin,false,false,false,false] = false at w
  revert w
  generalize s false I = b
  generalize history s 1 origin = c
  cases b <;> cases c <;> decide

theorem cut_iff (s : Start) (a b : Bool) : EarlyData s a b ↔ CutData s a b := by
  have off (p : Site) (hp : p ∈ zeroSites) : z a false p = z a b p := by
    have h : p ≠ origin := by rintro rfl; exact (by decide : origin ∉ zeroSites) hp
    simp [z,h]
  constructor
  · rintro ⟨h,k,hb⟩
    refine ⟨?_,k⟩
    intro p hp
    rcases List.mem_cons.mp hp with rfl | hm
    · exact (shift_origin s a h k).symm.trans hb
    · exact (h p hm).trans (off p hm)
  · rintro ⟨h,k⟩
    have m (p : Site) (hp : p ∈ zeroSites) :=
      (h p (List.mem_cons.mpr (Or.inr hp))).trans (off p hp).symm
    exact ⟨m, k, (shift_origin s a m k).trans (h origin (by simp))⟩

def fromCut (c d : Site → Bool) : Start :=
  fun t p => if t then c p else update (d p) ((neighbours p).map c)

theorem fromCut_read (c d : Site → Bool) :
    history (fromCut c d) 1 = c ∧ history (fromCut c d) 2 = d := by
  refine ⟨rfl, ?_⟩
  funext p
  exact invert (d p) ((neighbours p).map c)

theorem nonvacuous (a b : Bool) : ∃ s, EarlyData s a b := by
  refine ⟨fromCut (z a b) u,(cut_iff _ _ _).mpr ?_⟩
  have t := fromCut_read (z a b) u
  unfold CutData
  rw [t.1,t.2]
  exact ⟨fun _ _ => rfl,fun _ _ => rfl⟩

theorem control (s : Start) (a b : Bool) (event : EarlyData s a b) :
    target origin 2 s = (b,a) := by
  obtain ⟨h,k⟩ := (cut_iff _ _ _).mp event
  have nb : neighbours origin = [I,L,J,D,K,B] := by decide
  have o : history s 3 origin = b := by
    rw [history, nb]
    simp only [List.map_cons, List.map_nil]
    rw [h origin (by decide),k I (by decide), k L (by decide), k J (by decide), k D (by decide), k K (by decide), k B (by decide)]
    change update b [false,false,false,false,false,false] = b
    cases b <;> decide
  have yI : history s 3 I = (a != history s 2 origin) := by
    have shape : neighbours I = [⟨2,0,0⟩,origin,⟨1,1,0⟩,⟨1,-1,0⟩,⟨1,0,1⟩,⟨1,0,-1⟩] := by decide
    rw [history, shape]
    simp only [List.map_cons, List.map_nil]
    rw [h I (by decide),k ⟨2,0,0⟩ (by decide),k ⟨1,1,0⟩ (by decide),k ⟨1,-1,0⟩ (by decide),k ⟨1,0,1⟩ (by decide),k ⟨1,0,-1⟩ (by decide)]
    change update a [true,history s 2 origin,false,false,false,false] = (a != history s 2 origin)
    generalize history s 2 origin = v
    cases v <;> cases a <;> decide
  have yL : history s 3 L = false := by
    have shape : neighbours L = [origin,⟨-2,0,0⟩,⟨-1,1,0⟩,⟨-1,-1,0⟩,⟨-1,0,1⟩,⟨-1,0,-1⟩] := by decide
    rw [history, shape]
    simp only [List.map_cons, List.map_nil]
    rw [h L (by decide),k ⟨-1,1,0⟩ (by decide),k ⟨-1,-1,0⟩ (by decide),k ⟨-1,0,1⟩ (by decide),k ⟨-1,0,-1⟩ (by decide)]
    change update true [history s 2 origin,history s 2 ⟨-2,0,0⟩,false,true,false,true] = false
    generalize history s 2 origin = v
    generalize history s 2 ⟨-2,0,0⟩ = r
    cases v <;> cases r <;> decide
  have yJ : history s 3 J = true := by
    have shape : neighbours J = [⟨1,1,0⟩,⟨-1,1,0⟩,⟨0,2,0⟩,origin,⟨0,1,1⟩,⟨0,1,-1⟩] := by decide
    rw [history, shape]
    simp only [List.map_cons, List.map_nil]
    rw [h J (by decide),k ⟨1,1,0⟩ (by decide),k ⟨-1,1,0⟩ (by decide),k ⟨0,2,0⟩ (by decide),k ⟨0,1,1⟩ (by decide),k ⟨0,1,-1⟩ (by decide)]
    change update true [false,false,false,history s 2 origin,false,false] = true
    generalize history s 2 origin = v
    cases v <;> decide
  have yD : history s 3 D = false := by
    have shape : neighbours D = [⟨1,-1,0⟩,⟨-1,-1,0⟩,origin,⟨0,-2,0⟩,⟨0,-1,1⟩,⟨0,-1,-1⟩] := by decide
    rw [history, shape]
    simp only [List.map_cons, List.map_nil]
    rw [h D (by decide),k ⟨1,-1,0⟩ (by decide),k ⟨-1,-1,0⟩ (by decide),k ⟨0,-1,1⟩ (by decide),k ⟨0,-1,-1⟩ (by decide)]
    change update true [false,true,history s 2 origin,history s 2 ⟨0,-2,0⟩,false,true] = false
    generalize history s 2 origin = v
    generalize history s 2 ⟨0,-2,0⟩ = r
    cases v <;> cases r <;> decide
  have yK : history s 3 K = false := by
    have shape : neighbours K = [⟨1,0,1⟩,⟨-1,0,1⟩,⟨0,1,1⟩,⟨0,-1,1⟩,⟨0,0,2⟩,origin] := by decide
    rw [history, shape]
    simp only [List.map_cons, List.map_nil]
    rw [h K (by decide),k ⟨1,0,1⟩ (by decide),k ⟨-1,0,1⟩ (by decide),k ⟨0,1,1⟩ (by decide),k ⟨0,-1,1⟩ (by decide),k ⟨0,0,2⟩ (by decide)]
    change update false [false,false,false,false,false,history s 2 origin] = false
    generalize history s 2 origin = v
    cases v <;> decide
  have yB : history s 3 B = false := by
    have shape : neighbours B = [⟨1,0,-1⟩,⟨-1,0,-1⟩,⟨0,1,-1⟩,⟨0,-1,-1⟩,origin,⟨0,0,-2⟩] := by decide
    rw [history, shape]
    simp only [List.map_cons, List.map_nil]
    rw [h B (by decide),k ⟨1,0,-1⟩ (by decide),k ⟨-1,0,-1⟩ (by decide),k ⟨0,1,-1⟩ (by decide),k ⟨0,-1,-1⟩ (by decide)]
    change update true [false,true,false,true,history s 2 origin,history s 2 ⟨0,0,-2⟩] = false
    generalize history s 2 origin = v
    generalize history s 2 ⟨0,0,-2⟩ = r
    cases v <;> cases r <;> decide
  have q : history s 4 origin = a := by
    rw [history, nb]
    simp only [List.map_cons, List.map_nil]
    rw [yI,yL,yJ,yD,yK,yB]
    generalize history s 2 origin = v
    cases v <;> cases a <;> decide
  exact Prod.ext o q

theorem every_word (a b : Bool) :
    ∃ s, EarlyData s a b ∧ target origin 2 s = (b,a) := by
  obtain ⟨s,e⟩ := nonvacuous a b
  exact ⟨s,e,control s a b e⟩

end Enclosing
