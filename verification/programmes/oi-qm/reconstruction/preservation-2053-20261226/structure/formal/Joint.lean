import Std

/-!
# Finite substitution and arbitrary recoupling

A run list gives one ticket to each entry, including repetitions and
failures. Compare nonempty lists of equal length. Permutation is equality
of their complete finite laws. The histories A and B can be subtypes of
admitted alternatives. All cross-pairs must be allowed for the universal
recoupling theorem. The local menu may be empty. Each test returns its
entire transcript, with an arbitrary output type depending on the test.

These are implications about specified laws. Nothing in the development
implements a sampler, joint decoder or intervention.
-/
namespace Joint

variable {A B C X Y Z : Type}

structure Menu (A : Type) where
  Test : Type
  Out : Test → Type
  run : (i : Test) → A → Out i

/-- No pairing of outputs from different settings is assumed. -/
structure Same (M : Menu A) (u v : List A) : Prop where
  pos : 0 < u.length
  len : u.length = v.length
  tests : ∀ i, List.Perm (u.map (M.run i)) (v.map (M.run i))

/-- Determination of a law by a menu does not imply availability of f. -/
def Determines (M : Menu A) (f : A → X) : Prop :=
  ∀ {u v}, Same M u v → List.Perm (u.map f) (v.map f)

theorem Same.of_perm (M : Menu A) {u v : List A} (hu : 0 < u.length) (h : u.Perm v) :
    Same M u v :=
  ⟨hu, h.length_eq, fun i => h.map (M.run i)⟩

theorem Same.append_common {M : Menu A} {u v : List A} (h : Same M u v) (l : List A) :
    Same M (l ++ u) (l ++ v) := by
  refine ⟨?_, by simp [h.len], ?_⟩
  · have := h.pos
    rw [List.length_append]
    omega
  · intro i
    rw [List.map_append, List.map_append]
    exact (h.tests i).append_left _

theorem Determines.test (M : Menu A) (i : M.Test) : Determines M (M.run i) :=
  fun h => h.tests i

theorem Determines.post {M : Menu A} {f : A → X} (h : Determines M f) (g : X → Y) :
    Determines M (fun a => g (f a)) := by
  intro u v e
  simpa only [List.map_map, Function.comp_def] using (h e).map g

/-- The deterministic special case includes the entire local background. -/
theorem Determines.fixed {M : Menu A} {f : A → X} (h : Determines M f)
    {a a' : A} (e : ∀ i, M.run i a = M.run i a') : f a = f a' := by
  have he : Same M [a] [a'] := ⟨by simp, rfl, fun i => by simp [e i]⟩
  exact List.singleton_perm_singleton.mp (h he)

def Sections (M : Menu A) (T : A × B → Z) : Prop :=
  ∀ b, Determines M (fun a => T (a,b))

theorem sections_of_leg {M : Menu A} {f : A → X}
    (hf : Determines M f) (g : B → Y) (q : X → Y → Z) :
    Sections M (fun p => q (f p.1) (g p.2)) :=
  fun b => hf.post (fun x => q x (g b))

/-- Conditional comparison. Each stratum has the same number of tickets
on both sides and a fixed companion. A stratum of zero weight can be
omitted. Dependence of the local distribution on the companion is allowed. -/
theorem conditional {M : Menu A} {T : A × B → Z} (h : Sections M T)
    (bs : List B) (u v : B → List A) (e : ∀ b ∈ bs, Same M (u b) (v b)) :
    List.Perm (bs.flatMap fun b => (u b).map fun a => T (a,b))
      (bs.flatMap fun b => (v b).map fun a => T (a,b)) := by
  induction bs with
  | nil => exact .rfl
  | cons b bs ih =>
    simp only [List.flatMap_cons]
    exact (h b (e b (by simp))).append (ih fun c hc => e c (List.mem_cons_of_mem _ hc))

/-- Closure for independent products is equivalent to the fixed-companion
test, provided every constant companion can be tested. -/
theorem independent_iff (M : Menu A) (T : A × B → Z) :
    (∀ (bs : List B), 0 < bs.length → ∀ {u v}, Same M u v →
      List.Perm (bs.flatMap fun b => u.map fun a => T (a,b))
        (bs.flatMap fun b => v.map fun a => T (a,b))) ↔ Sections M T := by
  constructor
  · intro h b u v e
    simpa using h [b] (by simp) e
  · intro h bs _ u v e
    exact conditional h bs (fun _ => u) (fun _ => v) (fun _ _ => e)

/-- A stronger condition, testing all possible pairings of the histories.
It does not describe substitution at a fixed companion. -/
def Robust (L : Menu A) (R : Menu B) (T : A × B → Z) : Prop :=
  ∀ {u v : List (A × B)},
    Same L (u.map Prod.fst) (v.map Prod.fst) →
    Same R (u.map Prod.snd) (v.map Prod.snd) →
    List.Perm (u.map T) (v.map T)

theorem Robust.swap {L : Menu A} {R : Menu B} {T : A × B → Z} (h : Robust L R T) :
    Robust R L (fun p => T p.swap) := by
  intro u v e d
  have k := h (u := u.map Prod.swap) (v := v.map Prod.swap)
    (by simpa only [List.map_map, Function.comp_def, Prod.swap] using d)
    (by simpa only [List.map_map, Function.comp_def, Prod.swap] using e)
  simpa only [List.map_map, Function.comp_def] using k

theorem Robust.sections {L : Menu A} {R : Menu B} {T : A × B → Z} (h : Robust L R T) :
    Sections L T := by
  intro b u v e
  let k (a : A) := (a,b)
  have a : Same L ((u.map k).map Prod.fst) ((v.map k).map Prod.fst) := by
    simpa [k, Function.comp_def] using e
  have d : Same R ((u.map k).map Prod.snd) ((v.map k).map Prod.snd) := by
    apply Same.of_perm R (by simpa using e.pos)
    apply List.Perm.of_eq
    simp [k, Function.comp_def, List.map_const', e.len]
  simpa only [List.map_map, Function.comp_def, k] using h a d

/-- A two-ticket exchange keeps the two complete marginal laws. -/
def Exchange (T : A × B → Z) : Prop :=
  ∀ a a' b b', List.Perm [T (a,b), T (a',b')] [T (a,b'), T (a',b)]

theorem Robust.exchange {L : Menu A} {R : Menu B} {T : A × B → Z} (h : Robust L R T) :
    Exchange T := by
  intro a a' b b'
  exact h (u := [(a,b),(a',b')]) (v := [(a,b'),(a',b)])
    (Same.of_perm L (by simp) .rfl) (Same.of_perm R (by simp) (.swap _ _ []))

/-- No finiteness, numerical encoding or decidable equality on outcomes.
Variation across a single row forces every row to equal that row. -/
theorem exchange_dichotomy {T : A × B → Z} (h : Exchange T) :
    (∀ a b d, T (a,b) = T (a,d)) ∨ (∀ a x b, T (a,b) = T (x,b)) := by
  by_cases e : ∀ a b d, T (a,b) = T (a,d)
  · exact Or.inl e
  right
  simp only [Classical.not_forall] at e
  obtain ⟨r,b,d,ne⟩ := e
  have row (x : A) (z : B) : T (r,z) = T (x,z) := by
    have force (w : B) (hw : T (r,z) ≠ T (r,w)) : T (r,z) = T (x,z) := by
      have m : T (r,z) ∈ [T (r,w), T (x,z)] := (h r x z w).mem_iff.mp (by simp)
      simpa [hw] using m
    by_cases hz : T (r,z) = T (r,b)
    · exact force d (fun he => ne (hz.symm.trans he))
    · exact force b hz
  exact fun a x z => (row a z).symm.trans (row x z)

/-- Sharp substitution criterion for every nonempty supported rectangle
and every deterministic transcript T. The menus need not be complete. -/
theorem robust_iff (L : Menu A) (R : Menu B) (T : A × B → Z) (a₀ : A) (b₀ : B) :
    Robust L R T ↔
      (∃ f : A → Z, Determines L f ∧ ∀ p, T p = f p.1) ∨
      (∃ g : B → Z, Determines R g ∧ ∀ p, T p = g p.2) := by
  constructor
  · intro h
    rcases exchange_dichotomy h.exchange with left | right
    · exact .inl ⟨_, h.sections b₀, fun p => left p.1 p.2 b₀⟩
    · exact .inr ⟨_, Robust.sections (Robust.swap h) a₀, fun p => right p.1 a₀ p.2⟩
  · intro h u v e d
    rcases h with ⟨f, hf, eq⟩ | ⟨g, hg, eq⟩
    · rw [funext eq]
      simpa only [List.map_map, Function.comp_def] using hf e
    · rw [funext eq]
      simpa only [List.map_map, Function.comp_def] using hg d

def Full (l : List X) : Prop := ∀ x, x ∈ l

/-- On finite rectangles the universal criterion does not change even if
both laws are required to put positive weight on *every* pair. -/
theorem full_support_iff (L : Menu A) (R : Menu B) (T : A × B → Z)
    (pad : List (A × B)) (hp : Full pad) :
    (∀ u v : List (A × B), Full u → Full v →
      Same L (u.map Prod.fst) (v.map Prod.fst) →
      Same R (u.map Prod.snd) (v.map Prod.snd) → List.Perm (u.map T) (v.map T)) ↔
      Robust L R T := by
  constructor
  · intro h u v e d
    have plus (l : List (A × B)) : Full (pad ++ l) :=
      fun x => List.mem_append.mpr (.inl (hp x))
    have k := h (pad ++ u) (pad ++ v) (plus _) (plus _)
      (by simpa only [List.map_append] using e.append_common (pad.map Prod.fst))
      (by simpa only [List.map_append] using d.append_common (pad.map Prod.snd))
    rw [List.map_append, List.map_append] at k
    exact (List.perm_append_left_iff _).mp k
  · exact fun h _ _ _ _ e d => h e d

end Joint
