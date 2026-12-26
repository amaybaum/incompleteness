import Window
open N1 Payload Window
namespace Access

abbrev Word := Bool × Bool
def result (a d : Word) : Word := (a.1 && d.1, a.2 && d.2)
def delivered (s : Start) : Word := target I 9 s
def input (a d : Word) := pair a.1 a.2 d.1 d.2

/-- A finite cylinder, no in-run edits. Includes the initial and final windows. -/
def sites : List Site := [I,R,D,S]
def slots : List Nat := [0,1,2,3,4,5,6]
def Cut (s : Start) := start (history s 7) (history s 8)
def cert (s : Start) (a d : Word) : Prop :=
  ∀ k ∈ slots, ∀ p ∈ sites, Agree (past k p) (Cut s) (input a d)

theorem real (a d : Word) : ∃ s, cert s a d := by
  obtain ⟨s,h,k⟩ := possible 7 (input a d false) (input a d true)
  refine ⟨s, ?_⟩
  have eq : Cut s = input a d := by
    unfold Cut
    rw [h,k]
    funext t p
    cases t <;> rfl
  rw [cert,eq]
  exact fun _ _ _ _ _ _ => rfl

theorem agree {s : Start} {a d : Word} (h : cert s a d) (k : Nat) (hk : k ∈ slots)
    (p : Site) (hp : p ∈ sites) :
    history s (7+k) p = history (input a d) k p := by
  rw [← rebase]
  exact history_congr _ _ k p (h k hk p hp)

theorem physical {s : Start} {a d : Word} (h : cert s a d) :
    target R 6 s = a ∧ target D 6 s = d ∧
    delivered s = result a d ∧ target S 9 s = result a d ∧
    target R 11 s = (a.2,a.1) ∧ target D 11 s = (d.2,d.1) := by
  obtain ⟨_,f,g,l,m⟩ := path a.1 a.2 d.1 d.2
  have vals := agree h
  have p (t : Nat) (ht : t ∈ slots) (p : Site) (hp : p ∈ sites) :
      history s (7+t) p = history (pair a.1 a.2 d.1 d.2) t p := vals t ht p hp
  unfold delivered target
  rw [p 0 (by decide) R (by decide),p 1 (by decide) R (by decide),
      p 0 (by decide) D (by decide),p 1 (by decide) D (by decide),
      p 3 (by decide) I (by decide),p 4 (by decide) I (by decide),
      p 3 (by decide) S (by decide),p 4 (by decide) S (by decide),
      p 5 (by decide) R (by decide),p 6 (by decide) R (by decide),
      p 5 (by decide) D (by decide),p 6 (by decide) D (by decide),f,g,l,m]
  exact ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩

/-- Characteristic of what can reach the two slots, without assuming a reader. -/
def Reach (a z : Word) := ∃ d s, cert s a d ∧ delivered s = z

theorem reach_iff (a z : Word) :
    Reach a z ↔ (z.1 = true → a.1 = true) ∧ (z.2 = true → a.2 = true) := by
  constructor
  · rintro ⟨d,s,h,e⟩
    rw [← e, (physical h).2.2.1]
    simp [result]
    exact ⟨fun ha _ => ha, fun ha _ => ha⟩
  · intro k
    obtain ⟨s,h⟩ := real a z
    refine ⟨z,s,h,?_⟩
    rw [(physical h).2.2.1]
    rcases a with ⟨x,y⟩
    rcases z with ⟨u,v⟩
    cases x <;> cases y <;> cases u <;> cases v <;> first | rfl | simp at k

theorem full_iff (a : Word) : (∀ z, Reach a z) ↔ a = (true,true) := by
  constructor
  · intro h
    have c := (reach_iff a (true,true)).mp (h _)
    exact Prod.ext (c.1 rfl) (c.2 rfl)
  · rintro rfl z
    exact (reach_iff _ _).mpr ⟨fun _ => rfl, fun _ => rfl⟩

end Access
