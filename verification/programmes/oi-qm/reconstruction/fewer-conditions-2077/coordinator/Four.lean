/- "A pair stays a pair" + "a pair is fixed by its joint local readings" => many cells are fixed, for every later joint
   local reading, by their joint local readings now. Abstract: no geometry, no quantum theory.
   S: states of the whole. Loc: joint local readings of all cells. R s l: probability.
   A pair law: how it changes whole states (gS) and pair states (gP). i: joint local readings of the pair; E: readings with
   results on all other cells; join i E: the joint local reading of the whole. -/
def sumL (js : List α) (f : α → Rat) : Rat := (js.map f).foldr (· + ·) 0
theorem sumL_mul (js : List α) (f : α → Rat) (p : Rat) : p * sumL js f = sumL js (fun j => p * f j) := by
  induction js with
  | nil => simp [sumL]
  | cons a t ih => simp only [sumL, List.map, List.foldr] at *; rw [← ih]; grind
theorem sumL_congr (js : List α) (f g : α → Rat) (h : ∀ j, f j = g j) : sumL js f = sumL js g := by
  have : f = g := funext h
  rw [this]

structure PairLaw (S Loc : Type) (R : S → Loc → Rat) where
  I : Type
  E : Type
  PS : Type
  join : I → E → Loc
  split : ∀ l, ∃ i e, join i e = l
  val : I → PS → Rat
  gS : S → S
  gP : PS → PS
  /-- a pair stays a pair: given E the pair is in some pair state r, with probability p for E; the law changes r by gP and leaves p alone -/
  stays : ∀ s e, ∃ (p : Rat) (r : PS), (∀ i, R s (join i e) = p * val i r) ∧ (∀ i, R (gS s) (join i e) = p * val i (gP r))
  /-- the pair is fixed by its joint local readings: each later joint reading is a combination of present ones -/
  js : List I
  c : I → I → Rat
  fixed : ∀ i r, val i (gP r) = sumL js (fun j => c i j * val j r)

theorem one_law {S Loc : Type} {R : S → Loc → Rat} (L : PairLaw S Loc R) (s t : S) (h : ∀ l, R s l = R t l) :
    ∀ l, R (L.gS s) l = R (L.gS t) l := by
  have key : ∀ u i e, R (L.gS u) (L.join i e) = sumL L.js (fun j => L.c i j * R u (L.join j e)) := by
    intro u i e
    obtain ⟨p, r, h1, h2⟩ := L.stays u e
    rw [h2, L.fixed, sumL_mul]
    apply sumL_congr
    intro j
    rw [h1]; grind
  intro l
  obtain ⟨i, e, rfl⟩ := L.split l
  rw [key, key]
  apply sumL_congr
  intro j
  rw [h]

/-- any finite sequence of pair laws, on any pairs -/
theorem many_laws {S Loc : Type} {R : S → Loc → Rat} (Ls : List (PairLaw S Loc R)) :
    ∀ (s t : S), (∀ l, R s l = R t l) →
      ∀ l, R (Ls.foldl (fun u L => L.gS u) s) l = R (Ls.foldl (fun u L => L.gS u) t) l := by
  induction Ls with
  | nil => intro s t h; simpa using h
  | cons L rest ih => intro s t h; exact ih _ _ (one_law L s t h)
#print axioms many_laws
