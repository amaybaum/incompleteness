import Std

/- A finite test for an exact deterministic observation quotient.
   X includes every allowed continuation state. No bound on X or the controls. -/
namespace CausalClosure
variable {X A V : Type} (step : X → A → X) (read : X → V)

def same : Nat → X → X → Prop
  | 0, _, _ => True
  | n+1, x, y => read x = read y ∧ ∀ a, same n (step x a) (step y a)

theorem shorter {x y : X} {n : Nat} (h : same step read (n+1) x y) :
    same step read n x y := by
  induction n generalizing x y with
  | zero => trivial
  | succ n ih => exact ⟨h.1, fun a => ih (h.2 a)⟩

theorem refl (x : X) (n : Nat) : same step read n x x := by
  induction n generalizing x with
  | zero => trivial
  | succ n ih => exact ⟨rfl, fun _ => ih _⟩

theorem common {x y z : X} {n : Nat} (h : same step read n x z)
    (g : same step read n y z) : same step read n x y := by
  induction n generalizing x y z with
  | zero => trivial
  | succ n ih => exact ⟨h.1.trans g.1.symm, fun a => ih (h.2 a) (g.2 a)⟩

def Stable (n : Nat) := ∀ x y, same step read n x y → same step read (n+1) x y

theorem rev {x y : X} {n : Nat} (h : same step read n x y) : same step read n y x :=
  common step read (refl step read y n) h

theorem propagate {n : Nat} (h : Stable step read n) : Stable step read (n+1) :=
  fun _ _ g => ⟨g.1, fun a => h _ _ (g.2 a)⟩

def apart (n : Nat) (xs : List X) := xs.Pairwise (fun x y => ¬same step read n x y)

theorem extend {n : Nat} (h : ¬Stable step read n) {xs : List X} (p : apart step read n xs) :
    ∃ z, apart step read (n+1) (z :: xs) := by
  classical
  unfold Stable at h
  obtain ⟨x,hx⟩ := Classical.not_forall.mp h
  obtain ⟨y,hy⟩ := Classical.not_forall.mp hx
  have he : same step read n x y := Classical.byContradiction fun g => hy fun b => (g b).elim
  have hn : ¬same step read (n+1) x y := fun e => hy fun _ => e
  have pp : apart step read (n+1) xs :=
    List.Pairwise.imp (fun g e => g (shorter step read e)) p
  by_cases a : ∀ z ∈ xs, ¬same step read (n+1) x z
  · exact ⟨x, List.pairwise_cons.mpr ⟨a, pp⟩⟩
  obtain ⟨z,hz⟩ := Classical.not_forall.mp a
  have zm : z ∈ xs := Classical.byContradiction fun g => hz fun b => (g b).elim
  have ez : same step read (n+1) x z := Classical.byContradiction fun k => hz fun _ => k
  refine ⟨y, List.pairwise_cons.mpr ⟨?_, pp⟩⟩
  intro w wm ew
  have wy := shorter step read ew
  have exz := shorter step read ez
  have eyz := common step read (rev step read he) (rev step read exz)
  have ewz := common step read (rev step read wy) (rev step read eyz)
  let R := fun (u v : X) => same step read n u v → u = v
  have hh : ∀ u ∈ xs, R u u := fun _ _ _ => rfl
  have fwd : xs.Pairwise R := List.Pairwise.imp (fun g e => (g e).elim) p
  have bwd : xs.Pairwise (flip R) :=
    List.Pairwise.imp (fun g e => (g (rev step read e)).elim) p
  have zw : w = z := List.Pairwise.forall_of_forall_of_flip hh fwd bwd wm zm ewz
  subst w
  exact hn (common step read ez ew)

theorem growth {n : Nat} (h : ¬Stable step read n) :
    ∃ xs : List X, xs.length = n+1 ∧ apart step read n xs := by
  induction n with
  | zero =>
    obtain ⟨x,_⟩ := Classical.not_forall.mp h
    exact ⟨[x], rfl, by simp [apart]⟩
  | succ n ih =>
    obtain ⟨xs,hl,hp⟩ := ih fun g => h (propagate step read g)
    obtain ⟨z,hz⟩ := extend step read (fun g => h (propagate step read g)) hp
    exact ⟨z::xs, by simp [hl], hz⟩

def Bound (n : Nat) := ∀ xs, apart step read n xs → xs.length ≤ n

theorem closes {n : Nat} (b : Bound step read n) : Stable step read n := by
  apply Classical.byContradiction
  intro h
  obtain ⟨xs, hl, hp⟩ := growth step read h
  have := b xs hp
  omega

theorem forever {n : Nat} (b : Bound step read n) {x y : X} (e : same step read n x y)
    (k : Nat) : same step read k x y := by
  induction k generalizing x y with
  | zero => trivial
  | succ k ih =>
    have h := closes step read b _ _ e
    exact ⟨h.1, fun a => ih (h.2 a)⟩

#print axioms closes
#print axioms forever
end CausalClosure
