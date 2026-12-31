import Std

/-! Outgoing solutions and interventions on a growing half-space. -/
namespace Outgoing

abbrev Site := Int × Int × Int
abbrev Pair := Site → Bool × Bool

def mix (p a b c d e f : Bool) : Bool := p ^^ a ^^ b ^^ c ^^ d ^^ e ^^ f

def tick (s : Pair) : Pair
  | (i,j,k) => ((s (i,j,k)).2, mix (s (i,j,k)).1
    (s (i+1,j,k)).2 (s (i-1,j,k)).2 (s (i,j+1,k)).2
    (s (i,j-1,k)).2 (s (i,j,k+1)).2 (s (i,j,k-1)).2)

def diff (s u : Pair) : Pair :=
  fun v => ((s v).1 ^^ (u v).1, (s v).2 ^^ (u v).2)

def plane (b : Int → Bool) (t : Nat) : Pair
  | (i,_,_) => (b (i - t + 1), b (i - t))

private theorem shuffle (a b c d : Bool) :
    ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem linear (s u : Pair) : diff (tick s) (tick u) = tick (diff s u) := by
  funext ⟨i,j,k⟩
  simp only [tick, diff, mix]
  apply Prod.ext
  · rfl
  · dsimp
    conv => lhs; rw [shuffle]
    conv => lhs; lhs; rw [shuffle]
    conv => lhs; lhs; lhs; rw [shuffle]
    conv => lhs; lhs; lhs; lhs; rw [shuffle]
    conv => lhs; lhs; lhs; lhs; lhs; rw [shuffle]
    conv => lhs; lhs; lhs; lhs; lhs; lhs; rw [shuffle]

theorem solution (b : Int → Bool) (t : Nat) :
    tick (plane b t) = plane b (t+1) := by
  have cancel (p a c : Bool) : mix p p a c c c c = a := by
    cases p <;> cases a <;> cases c <;> rfl
  funext ⟨i,j,k⟩
  simp only [tick, plane, show i+1-t = i-t+1 by omega,
    show i-1-t+1 = i-t by omega,
    show i-(↑(t+1 : Nat) : Int) = i-1-t by omega, cancel]

def Agree (R : Int) (t : Nat) (s u : Pair) : Prop :=
  ∀ v : Site, v.1 ≤ R+t → s v = u v

theorem invisible {b : Int → Bool} {R : Int}
    (gap : ∀ i, i ≤ R+1 → b i = false)
    {s u : Pair} {t : Nat} (h : diff s u = plane b t) : Agree R t s u := by
  intro v hv
  have p := congrFun h v
  have xor0 {a b : Bool} (e : (a ^^ b) = false) : a = b := by
    cases a <;> cases b <;> simp_all
  rcases v with ⟨i,j,k⟩
  dsimp at hv
  simp only [diff, plane, gap (i-t+1) (by omega), gap (i-t) (by omega),
    Prod.mk.injEq] at p
  exact Prod.ext (xor0 p.1) (xor0 p.2)

/-- Snapshots are taken just before a possible edit. Inside the region,
matched histories give equal post-edit values. Outside, the update is
native. The premise is relational, without any computability demand. -/
structure Coupled (R : Int) (s u a c : Nat → Pair) : Prop where
  left : ∀ t, s (t+1) = tick (a t)
  right : ∀ t, u (t+1) = tick (c t)
  matchEdits : ∀ t, (∀ n, n ≤ t → Agree R n (s n) (u n)) → Agree R t (a t) (c t)
  outside : ∀ (t : Nat) (v : Site), R+t < v.1 → a t v = s t v ∧ c t v = u t v

theorem protectedHistory {R : Int} {s u a c : Nat → Pair} {b : Int → Bool}
    (run : Coupled R s u a c) (gap : ∀ i, i ≤ R+1 → b i = false)
    (init : diff (s 0) (u 0) = plane b 0) (t : Nat) :
    diff (s t) (u t) = plane b t ∧ Agree R t (s t) (u t) := by
  suffices main : ∀ m, diff (s m) (u m) = plane b m by
    exact ⟨main t, invisible gap (main t)⟩
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    cases m with
    | zero => exact init
    | succ m =>
      have edits := run.matchEdits m (fun n hn => invisible gap (ih n (by omega)))
      have before : diff (a m) (c m) = diff (s m) (u m) := by
        funext v
        by_cases h : v.1 ≤ R+m
        · have old := invisible gap (ih m (by omega)) v h
          simp only [diff, edits v h, old, Bool.xor_self]
        · obtain ⟨left,right⟩ := run.outside m v (by omega)
          simp only [diff, left, right]
      rw [run.left, run.right, linear, before, ih m (by omega), solution]

#print axioms linear
#print axioms solution
#print axioms invisible
#print axioms protectedHistory

end Outgoing
