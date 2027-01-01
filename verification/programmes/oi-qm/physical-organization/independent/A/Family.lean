import Std

/- Finite counting with no dependency on a specific dynamics. The readout sees
   only acquisition and the later query. The continuation sees that same
   acquisition and query, with no further external data-dependent control. -/
namespace Formation
abbrev Datum := Bool × Bool

structure Machine (S : Type) where
  take : Datum → S → S
  keep : Bool → S → S
  read : Bool → S → Option Bool
  takeInj : ∀ d s t, take d s = take d t → s = t
  keepInj : ∀ r s t, keep r s = keep r t → s = t

variable {S : Type} (M : Machine S)

def Good : Nat → S → Prop
  | 0, _ => True
  | n+1, s => ∀ d, M.read false (M.take d s) = some d.1 ∧
                    M.read true (M.take d s) = some d.2 ∧
                    ∀ r, Good n (M.keep r (M.take d s))

def advance (r : Bool) (w : Datum × S) := M.keep r (M.take w.1 w.2)

theorem recover {n : Nat} (r : Bool) (u v : Datum × S)
    (hu : Good M (n+1) u.2) (hv : Good M (n+1) v.2)
    (h : advance M r u = advance M r v) : u = v := by
  rcases u with ⟨d,s⟩
  rcases v with ⟨e,t⟩
  change Good M (n+1) s at hu
  change Good M (n+1) t at hv
  simp only [Good] at hu hv
  have he : M.take d s = M.take e t := M.keepInj r _ _ h
  have hd : d = e := by
    apply Prod.ext
    · apply Option.some.inj
      rw [← (hu d).1, ← (hv e).1, he]
    · apply Option.some.inj
      rw [← (hu d).2.1, ← (hv e).2.1, he]
  subst e
  rw [M.takeInj d s t he]

def expand : List S → List (Datum × S)
  | [] => []
  | s :: ss => [((false,false),s), ((false,true),s),
                 ((true,false),s), ((true,true),s)] ++ expand ss

theorem expand_mem (ss : List S) (w : Datum × S) (h : w ∈ expand ss) : w.2 ∈ ss := by
  induction ss with
  | nil => simp [expand] at h
  | cons s ss ih =>
    rw [expand, List.mem_append] at h
    rcases h with h|h
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at h
      rcases h with h|h|h|h <;> subst w <;> simp
    · exact List.mem_cons_of_mem _ (ih h)

theorem expand_length (ss : List S) : (expand ss).length = 4 * ss.length := by
  induction ss with
  | nil => rfl
  | cons s ss ih =>
    simp only [expand, List.length_append, List.length_cons, List.length_nil, ih]
    omega

theorem expand_nd (ss : List S) (h : ss.Nodup) : (expand ss).Nodup := by
  induction ss with
  | nil => simp [expand]
  | cons s ss ih =>
    obtain ⟨hn,hss⟩ := List.nodup_cons.mp h
    rw [expand, List.nodup_append]
    refine ⟨?_,ih hss,?_⟩
    · simp
    · intro a ha b hb he
      subst b
      have hmem := expand_mem ss a hb
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
      rcases ha with ha|ha|ha|ha <;> subst a <;> exact hn hmem

theorem nd_image {A B : Type} (f : A → B) (l : List A) (hl : l.Nodup)
    (fi : ∀ u ∈ l, ∀ v ∈ l, f u = f v → u = v) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons u l ih =>
    obtain ⟨hn,hl⟩ := List.nodup_cons.mp hl
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro h
      obtain ⟨v,hv,hvu⟩ := List.mem_map.mp h
      exact hn ((fi v (by simp [hv]) u (by simp) hvu) ▸ hv)
    · apply ih hl
      exact fun v hv w hw => fi v (List.mem_cons_of_mem _ hv) w (List.mem_cons_of_mem _ hw)

/-- Extend any working family for n+k shots by all k data histories under
    one common query, retaining distinct stocks good for the last n. -/
theorem pack (n k : Nat) (ss : List S) (hl : ss.Nodup)
    (hg : ∀ s ∈ ss, Good M (n+k) s) :
    ∃ l : List S, l.Nodup ∧ (∀ u ∈ l, Good M n u) ∧ l.length = 4^k * ss.length := by
  induction k generalizing ss with
  | zero => exact ⟨ss,hl,hg,by simp⟩
  | succ k ih =>
    let a := advance M false
    have h0 (w : Datum × S) (hw : w ∈ expand ss) :
        Good M ((n+k)+1) w.2 := hg _ (expand_mem ss w hw)
    have hd := nd_image a (expand ss) (expand_nd ss hl)
      (fun u hu v hv => recover M false u v (h0 u hu) (h0 v hv))
    have hn : ∀ t ∈ (expand ss).map a, Good M (n+k) t := by
      intro t ht
      obtain ⟨w,hw,rfl⟩ := List.mem_map.mp ht
      exact ((h0 w hw w.1).2.2 false)
    obtain ⟨l,hl',hg',he⟩ := ih _ hd hn
    exact ⟨l,hl',hg',by rw [he,List.length_map,expand_length,Nat.pow_succ,Nat.mul_assoc]⟩

theorem family_cost (n k : Nat) (ss cover : List S)
    (hl : ss.Nodup) (hg : ∀ s ∈ ss, Good M (n+k) s)
    (hc : ∀ s, Good M n s → s ∈ cover) :
    4^k * ss.length ≤ cover.length := by
  obtain ⟨l,hnd,hgood,he⟩ := pack M n k ss hl hg
  rw [← he]
  exact hnd.length_le_of_subset (fun {x} hx => hc x (hgood x hx))

#print axioms recover
#print axioms pack
#print axioms family_cost
end Formation
