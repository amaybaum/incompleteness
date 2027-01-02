/- Opponent of line B: "every plan equals a shorter plan without undoing", for any number of balls and contacts.  Core Lean.
   A contact g has a device `dev` (whose NAME nobody else has) and touches the other balls `oth`.  History: surviving contacts, latest first. -/
namespace Locks
variable {β τ S : Type} [DecidableEq β] [DecidableEq τ]
structure Con (β τ : Type) where
  dev : β
  oth : List β
  tag : τ
deriving DecidableEq
/-- the key a ball carries: none if it last served as device (or was never touched), otherwise the name of its last device -/
def key : List (Con β τ) → β → Option β
  | [], _ => none
  | g :: L, b => if b = g.dev then none else if b ∈ g.oth then some g.dev else key L b
def Apart (h g : Con β τ) : Prop := h.dev ≠ g.dev ∧ h.dev ∉ g.oth ∧ g.dev ∉ h.oth ∧ ∀ b ∈ h.oth, b ∉ g.oth
/-- **Locks are honest.**  If every device name occurs once, and the keys of all partners of g stand as g left them, then no later surviving contact touched any of them. -/
theorem untouched (g : Con β τ) : ∀ L : List (Con β τ), (L.map Con.dev).Nodup → g ∈ L → key L g.dev = none → (∀ b ∈ g.oth, key L b = some g.dev) →
    ∃ L1 L2, L = L1 ++ g :: L2 ∧ ∀ h ∈ L1, Apart h g := by
  intro L; induction L with
  | nil => intro _ h; cases h
  | cons h L ih =>
    intro nd m kd ko
    rw [List.map_cons, List.nodup_cons] at nd
    by_cases e : h = g
    · subst e; exact ⟨[], L, rfl, by simp⟩
    · have m' : g ∈ L := by rcases List.mem_cons.1 m with q | q; exact absurd q.symm e; exact q
      have ne : h.dev ≠ g.dev := fun q => nd.1 (q ▸ List.mem_map_of_mem m')
      have a1 : h.dev ∉ g.oth := by intro q; have := ko _ q; simp [key] at this
      have a2 : g.dev ∉ h.oth := by intro q; simp [key, Ne.symm ne, q] at kd
      have a3 : ∀ b ∈ h.oth, b ∉ g.oth := by
        intro b hb hg; have := ko b hg
        by_cases z : b = h.dev
        · exact a1 (z ▸ hg)
        · simp [key, z, hb] at this; exact ne this
      have kd' : key L g.dev = none := by simpa [key, Ne.symm ne, a2] using kd
      have ko' : ∀ b ∈ g.oth, key L b = some g.dev := by
        intro b hb; have := ko b hb
        have z : b ≠ h.dev := fun q => a1 (q ▸ hb)
        have z' : b ∉ h.oth := fun q => a3 b q hb
        simpa [key, z, z'] using this
      obtain ⟨L1, L2, r, t⟩ := ih nd.2 m' kd' ko'
      refine ⟨h :: L1, L2, by rw [r]; rfl, ?_⟩
      intro k hk; rcases List.mem_cons.1 hk with q | q
      · subst q; exact ⟨ne, a1, a2, a3⟩
      · exact t k q
/-- contents after a history -/
def run (act : Con β τ → S → S) (s : S) : List (Con β τ) → S
  | [] => s
  | g :: L => act g (run act s L)
theorem pull (act : Con β τ → S → S) (com : ∀ h g, Apart h g → ∀ s, act h (act g s) = act g (act h s)) (s : S) (g : Con β τ) (L2 : List (Con β τ)) :
    ∀ L1 : List (Con β τ), (∀ h ∈ L1, Apart h g) → run act s (L1 ++ g :: L2) = act g (run act s (L1 ++ L2)) := by
  intro L1; induction L1 with
  | nil => intro _; rfl
  | cons h L1 ih =>
    intro t; show act h (run act s (L1 ++ g :: L2)) = act g (act h (run act s (L1 ++ L2)))
    rw [ih fun k hk => t k (List.mem_cons_of_mem _ hk), com h g (t h List.mem_cons_self)]
/-- **Every plan equals a shorter plan without undoing.**  `law`: what a contact really does to contents.  Hypothesis `reads`: on contents that come from a history L with different device names,
the law acts forward only with an unused name, undoes only if g is in L and the keys stand as g left them, and otherwise does nothing. -/
theorem shorter (act undo law : Con β τ → S → S) (inv : ∀ g s, undo g (act g s) = s) (com : ∀ h g, Apart h g → ∀ s, act h (act g s) = act g (act h s)) (s : S)
    (reads : ∀ (L : List (Con β τ)) (g : Con β τ), (L.map Con.dev).Nodup →
      (law g (run act s L) = act g (run act s L) ∧ g.dev ∉ L.map Con.dev) ∨
      (law g (run act s L) = undo g (run act s L) ∧ g ∈ L ∧ key L g.dev = none ∧ ∀ b ∈ g.oth, key L b = some g.dev) ∨
      law g (run act s L) = run act s L) :
    ∀ plan : List (Con β τ), ∃ L, (L.map Con.dev).Nodup ∧ L.length ≤ plan.length ∧ run law s plan = run act s L := by
  intro plan; induction plan with
  | nil => exact ⟨[], by simp, by simp, rfl⟩
  | cons g P ih =>
    obtain ⟨L, nd, len, e⟩ := ih
    show ∃ L', (L'.map Con.dev).Nodup ∧ L'.length ≤ (g :: P).length ∧ law g (run law s P) = run act s L'
    rw [e]
    rcases reads L g nd with ⟨a, n⟩ | ⟨a, m, kd, ko⟩ | a
    · exact ⟨g :: L, by rw [List.map_cons, List.nodup_cons]; exact ⟨n, nd⟩, by simp; omega, a⟩
    · obtain ⟨L1, L2, r, t⟩ := untouched g L nd m kd ko
      refine ⟨L1 ++ L2, ?_, ?_, ?_⟩
      · rw [r] at nd; refine nd.sublist ?_
        rw [List.map_append, List.map_append, List.map_cons]; exact (List.Sublist.refl _).append (List.sublist_cons_self _ _)
      · rw [r] at len; simp at len ⊢; omega
      · rw [a, r, pull act com s g L2 L1 t, inv]
    · exact ⟨L, nd, by simp; omega, a⟩
#print axioms untouched
#print axioms shorter
end Locks
