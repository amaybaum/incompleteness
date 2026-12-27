import Access
open N1 Payload Window Access
namespace Screen

/-- Forward dependency lists contain the reversed, one-slot-shorter list. -/
theorem contain (k : Nat) (p : Site) (a : Key) (ha : a ∈ past k p) :
    (!a.1,a.2) ∈ past (k+1) p := by
  induction k using Nat.strongRecOn generalizing p with
  | ind k ih =>
    match k with
    | 0 =>
      simp only [past,List.mem_singleton] at ha
      subst a
      exact List.mem_singleton.mpr rfl
    | 1 =>
      simp only [past,List.mem_singleton] at ha
      subst a
      rw [past]
      exact List.mem_append_left _ (List.mem_singleton.mpr rfl)
    | k+2 =>
      rw [past] at ha ⊢
      rcases List.mem_append.mp ha with h|h
      · exact List.mem_append_left _ (ih k (by omega) p h)
      · obtain ⟨q,t,b⟩ := List.mem_flatMap.mp h
        exact List.mem_append_right _ (List.mem_flatMap.mpr ⟨q,t,ih (k+1) (by omega) q b⟩)

def swap (s : Start) : Start := fun t => s (!t)
theorem reverse_step (s : Start) (n : Nat) :
    drive (history s (n+2)) (history s (n+1)) = history s n := by
  rw [step s n]
  funext p
  exact invert _ _

theorem back (s : Start) : history (swap (Cut s)) 4 = history s 4 := by
  let t := swap (Cut s)
  have h0 : history t 0 = history s 8 := rfl
  have h1 : history t 1 = history s 7 := rfl
  have h2 : history t 2 = history s 6 := by rw [step t 0,h0,h1,reverse_step s 6]
  have h3 : history t 3 = history s 5 := by rw [step t 1,h1,h2,reverse_step s 5]
  change history t 4 = _
  rw [step t 2,h2,h3,reverse_step s 4]

theorem conflict {s : Start} {a d : Word} (h : cert s a d) :
    history s 4 origin = false := by
  have cov : Agree (past 4 origin) (swap (Cut s)) (swap (input a d)) := by
    intro k hk
    apply h 6 (by decide) I (by decide) (!k.1,k.2)
    rw [past]
    exact List.mem_append_right _
      (List.mem_flatMap.mpr ⟨origin,by decide,contain 4 origin k hk⟩)
  rw [← back, history_congr _ _ 4 origin cov]
  have rev : swap (input a d) = pair a.2 a.1 d.2 d.1 := by
    funext t p
    cases t <;> rfl
  rw [rev,(path a.2 a.1 d.2 d.1).2.2.1]
  rfl

theorem no_mixture (E : Start → Prop)
    (all : ∀ s, E s → ∃ x d, cert s x d) (v : Bool) :
    ¬ ExactSupport origin 2 E v := by
  intro h
  obtain ⟨s,hs,e⟩ := (h (!v) true).mpr (by cases v <;> decide)
  obtain ⟨a,d,c⟩ := all s hs
  have f : history s 4 origin = true := congrArg Prod.snd e
  rw [conflict c] at f
  contradiction

end Screen
