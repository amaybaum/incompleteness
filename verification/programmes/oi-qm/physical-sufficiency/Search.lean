import Std

/-!
Finite reset search. State includes the policy's full transcript and
all pre-sampled coins. A number outside the range is a null query.
-/
namespace Reset
open Std Lean.Grind

structure Trial (S : Type) where
  ask : S → Nat
  ideal : S → S
  alarm : Nat → S → Bool
  next : Nat → S → S
  hide : ∀ h s, ask s ≠ h → alarm h s = false ∧ next h s = ideal s

variable {S : Type}

def detects (p : Trial S) (h : Nat) (s : S) : Nat → Bool
  | 0 => false
  | t+1 => p.alarm h s || detects p h (p.next h s) t

def count (n : Nat) (f : Nat → Bool) : Nat :=
  match n with
  | 0 => 0
  | k+1 => count k f + (if f k then 1 else 0)

theorem query (n : Nat) (h : Nat) :
    count n (fun i => decide (h = i)) = if h < n then 1 else 0 := by
  induction n with
  | zero => simp [count]
  | succ n ih =>
    rw [count, ih]
    simp only [decide_eq_true_eq]
    split <;> split <;> split <;> omega

theorem cover (n : Nat) (f g j : Nat → Bool)
    (h : ∀ i, f i = true → g i = true ∨ j i = true) :
    count n f ≤ count n g + count n j := by
  induction n with
  | zero => simp [count]
  | succ n ih =>
    simp only [count]
    have := h n
    grind

theorem paths (p : Trial S) (t n : Nat) (s : S) :
    count n (fun i => detects p i s t) ≤ t := by
  induction t generalizing s with
  | zero =>
    simp only [detects]
    induction n <;> simp_all [count]
  | succ t ih =>
    have e := cover n (fun i => detects p i s (t+1))
        (fun i => decide (p.ask s = i)) (fun i => detects p i (p.ideal s) t) (by
      intro i hi
      by_cases q : p.ask s = i
      · exact .inl (by simp [q])
      obtain ⟨a,b⟩ := p.hide i s q
      right
      simpa [detects, a, b] using hi)
    rw [query] at e
    have := ih (p.ideal s)
    split at e <;> omega

variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

def times (x : K) : Nat → K
  | 0 => 0
  | k+1 => times x k + x

def total (n : Nat) (f : Nat → K) : K :=
  match n with
  | 0 => 0
  | k+1 => total k f + f k

def mass : List (S × K) → K
  | [] => 0
  | (_,w)::l => mass l + w

def prob (p : Trial S) (t i : Nat) : List (S × K) → K
  | [] => 0
  | (s,w)::l => prob p t i l + (if detects p i s t then w else 0)

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem splitSum (n : Nat) (f : Nat → K) (g : Nat → Bool) (w : K) :
    total n (fun i => f i + (if g i then w else 0)) =
    total n f + times w (count n g) := by
  induction n with
  | zero => simp [count, total, times] <;> grind
  | succ n ih =>
    simp only [total, count, ih]
    cases g n <;> simp [times] <;> grind

theorem mono {w : K} (hw : 0 ≤ w) {a b : Nat} (h : a ≤ b) : times w a ≤ times w b := by
  induction b with
  | zero => have : a = 0 := by omega
            grind
  | succ b ih =>
    by_cases e : a = b+1
    · grind
    rw [times]
    have := ih (by omega)
    grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem timesAdd (x y : K) (t : Nat) :
    times (x+y) t = times x t + times y t := by
  induction t <;> simp only [times] <;> grind

theorem weighted (p : Trial S) (t n : Nat) (l : List (S × K))
    (pos : ∀ e ∈ l, 0 ≤ e.2) :
    total n (fun i => prob p t i l) ≤ times (mass l) t := by
  induction l with
  | nil =>
    suffices total n (fun _ => (0:K)) = 0 ∧ times (0:K) t = 0 by
      simp only [prob, mass, this.1, this.2]
      grind
    constructor
    · induction n <;> simp only [total] <;> grind
    · induction t <;> simp only [times] <;> grind
  | cons e l ih =>
    obtain ⟨s,w⟩ := e
    have hw : 0 ≤ w := pos (s,w) (by simp)
    have hb := ih (fun u hu => pos u (List.mem_cons_of_mem _ hu))
    have h := mono hw (paths p t n s)
    simp only [mass, timesAdd, prob]
    rw [splitSum n (fun i => prob p t i l) (fun i => detects p i s t) w]
    grind

theorem someLow (f : Nat → K) (q : K) (n : Nat) (hn : 0 < n)
    (h : total n f ≤ q) : ∃ i, i < n ∧ times (f i) n ≤ q := by
  suffices ∃ i, i < n ∧ ∀ j, j < n → f i ≤ f j by
    obtain ⟨i,hi,lo⟩ := this
    refine ⟨i,hi,?_⟩
    suffices ∀ m, m ≤ n → times (f i) m ≤ total m f by
      have := this n (by omega)
      grind
    intro m
    induction m with
    | zero => simp [times,total] <;> grind
    | succ m ih =>
      intro hm
      have := lo m (by omega)
      have := ih (by omega)
      simp only [times,total]
      grind
  clear h
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : n = 0
    · exact ⟨0, by omega, by intro j hj; have : j = 0 := (by omega); grind⟩
    obtain ⟨i,hi,hmin⟩ := ih (by omega)
    by_cases cmp : f i ≤ f n
    · exact ⟨i, by omega, by intro j hj; by_cases je : j = n; grind; exact hmin j (by omega)⟩
    refine ⟨n, by omega, ?_⟩
    intro j hj
    by_cases je : j = n
    · grind
    have := hmin j (by omega)
    grind

theorem minimaxUpper (p : Trial S) (t n : Nat) (hn : 0 < n) (l : List (S × K))
    (pos : ∀ e ∈ l, 0 ≤ e.2) (un : mass l = 1) :
    ∃ i, i < n ∧ times (prob p t i l) n ≤ times (1:K) t :=
  someLow (fun i => prob p t i l) _ n hn (by rw [←un]; exact weighted p t n l pos)

def wheel (n : Nat) : Trial Nat where
  ask s := s
  ideal s := if s+1 < n then s+1 else 0
  next _ s := if s+1 < n then s+1 else 0
  alarm h s := decide (s = h)
  hide _ _ h := ⟨by simp [h], rfl⟩

def dist (n h s : Nat) := if s ≤ h then h - s else n + h - s

theorem travel (n h t s : Nat) (hh : h < n) (hs : s < n) :
    detects (wheel n) h s t = true ↔ dist n h s < t := by
  induction t generalizing s with
  | zero => simp [detects]
  | succ t ih =>
    simp only [detects, Bool.or_eq_true]
    have e := ih (if s+1 < n then s+1 else 0) (by split <;> omega)
    rw [show (wheel n).next h s = (if s+1 < n then s+1 else 0) from rfl, e]
    simp only [wheel, decide_eq_true_eq, dist]
    grind

theorem step (n a : Nat) (f g : Nat → Bool)
    (h : ∀ i, i < n → ((f i = true ↔ g i = true ∨ a = i) ∧ (g i = true → a ≠ i))) :
    count n f = count n g + count n (fun i => decide (a = i)) := by
  induction n with
  | zero => simp [count]
  | succ n ih =>
    have k := h n (by omega)
    simp only [count, ih (by intro i hi; exact h i (by omega)), decide_eq_true_eq]
    grind

theorem starts (n h t : Nat) (hh : h < n) :
    count n (fun i => detects (wheel n) h i t) = min t n := by
  induction t with
  | zero =>
    have := paths (wheel n) 0 n 0
    simp only [detects] at *
    omega
  | succ t ih =>
    let a := if t < n then (if t ≤ h then h-t else n+h-t) else n
    have e := step n a (fun i => detects (wheel n) h i (t+1))
        (fun i => detects (wheel n) h i t) (by
      intro i hi
      simp only [travel n h _ i hh hi, dist, a]
      grind)
    rw [e, ih, query]
    unfold a
    grind

def uniform (w : K) : Nat → List (Nat × K)
  | 0 => []
  | n+1 => (n,w)::uniform w n

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem sums (w : K) (n : Nat) : mass (uniform w n) = times w n := by
  induction n <;> simp_all [mass, uniform, times]

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem nonneg (w : K) (hw : 0 ≤ w) (n : Nat) :
    ∀ e ∈ uniform w n, 0 ≤ e.2 := by
  induction n <;> simp_all [uniform] <;> assumption

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem weightedStarts (w : K) (n h t j : Nat) :
    prob (wheel n) t h (uniform w j) =
      times w (count j (fun i => detects (wheel n) h i t)) := by
  induction j with
  | zero => simp [prob,uniform,times,count]
  | succ j ih =>
    simp only [uniform, prob, count, ih]
    split <;> simp [times] <;> grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem interlace (w : K) (n t : Nat) :
    times (times w t) n = times (times w n) t := by
  induction t with
  | zero =>
    simp only [times]
    induction n <;> simp [times] <;> grind
  | succ t ih =>
    simp only [times, timesAdd, ih]

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem sharp (w : K) (hw : 0 ≤ w) (n t : Nat) (un : times w n = 1) :
    ∃ l : List (Nat × K), (∀ e ∈ l, 0 ≤ e.2) ∧ mass l = 1 ∧
      ∀ h, h < n → times (prob (wheel n) t h l) n = times (1:K) (min t n) := by
  refine ⟨uniform w n, nonneg w hw n, (sums w n).trans un, ?_⟩
  intro h hh
  rw [weightedStarts, starts n h t hh, interlace, un]

theorem cap (p : Trial S) (t n : Nat) (hn : 0 < n) (l : List (S × K))
    (pos : ∀ e ∈ l, 0 ≤ e.2) (un : mass l = 1) :
    ∃ i, i < n ∧ times (prob p t i l) n ≤ times (1:K) (min t n) := by
  obtain ⟨i,hi,low⟩ := minimaxUpper p t n hn l pos un
  refine ⟨i,hi,?_⟩
  by_cases e : t ≤ n
  · rwa [show min t n = t by omega]
  rw [show min t n = n by omega]
  have b : prob p t i l ≤ mass l := by
    clear un low
    induction l with
    | nil => simp [prob,mass] <;> grind
    | cons u l ih =>
      obtain ⟨s,w⟩ := u
      have hw : 0 ≤ w := pos (s,w) (by simp)
      have := ih (fun q h => pos q (List.mem_cons_of_mem _ h))
      simp only [prob,mass]
      split <;> grind
  rw [un] at b
  clear low hn hi e
  induction n <;> simp only [times] <;> grind

#print axioms cap
#print axioms paths
#print axioms weighted
#print axioms minimaxUpper
#print axioms travel
#print axioms starts
#print axioms sharp
end Reset
