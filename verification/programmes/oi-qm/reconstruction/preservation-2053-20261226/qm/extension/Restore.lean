import Overlap

namespace Restore
open Projective Overlap

variable {A O S T I J W : Type} {M : Machine S A O} {N : Machine T A O}
variable {x : I → S} {y : J → T}

abbrev Probe (A : Type) := List A × A
abbrev Profile (A O : Type) := List A → A → O

def afterWord (M : Machine S A O) (s : S) : List A → S
  | [] => s
  | a :: w => afterWord M (M.next s a) w

def observed (M : Machine S A O) (s : S) : List A → List O
  | [] => []
  | a :: w => M.out s a :: observed M (M.next s a) w

theorem after_append (M : Machine S A O) (s : S) (w u : List A) :
    afterWord M s (w ++ u) = afterWord M (afterWord M s w) u := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih => exact ih (M.next s a)

theorem observed_append (M : Machine S A O) (s : S) (w u : List A) :
    observed M s (w ++ u) = observed M s w ++ observed M (afterWord M s w) u := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih => simp only [List.cons_append, observed, afterWord, ih]

theorem drop_observed (M : Machine S A O) (s : S) (w : List A) (u : List O) :
    (observed M s w ++ u).drop w.length = u := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih => exact ih (M.next s a)

theorem response_after (M : Machine S A O) (s : S) (w : List A) :
    M.out (afterWord M s w) = response M s w := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih => exact ih (M.next s a)

theorem same_observed (s : S) (t : T) (e : response M s = response N t)
    (w : List A) : observed M s w = observed N t w := by
  induction w generalizing s t with
  | nil => rfl
  | cons a w ih =>
    have h : M.out s a = N.out t a := congrFun (congrFun e []) a
    have m : response M (M.next s a) = response N (N.next t a) := by
      funext u
      exact congrFun e (a::u)
    simp only [observed, h, ih _ _ m]

def fixWord (w : List A) : Policy A O := fun h => (w.drop h.length).head?

theorem open_path (M : Machine S A O) (s : S) (w pre : List A) (h : Hist A O)
    (len : pre.length = h.length) :
    (play M (fixWord (pre ++ w)) w.length s h).reverse.map Prod.snd =
      h.reverse.map Prod.snd ++ observed M s w := by
  induction w generalizing s pre h with
  | nil => simp only [play, List.length_nil, run, observed, List.append_nil]
  | cons a w ih =>
    have choose : fixWord (pre ++ a :: w) h = some a := by
      unfold fixWord
      rw [← len, List.drop_left]
      rfl
    have tail := ih (M.next s a) (pre ++ [a]) ((a,M.out s a)::h) (by simp [len])
    simp only [List.append_assoc, List.singleton_append, List.reverse_cons, List.map_append,
      List.map_cons, List.map_nil] at tail
    simp only [play, List.length_cons, run, choose, observed]
    exact tail

-- Return of all future responses on the declared starts is enough.
def Restores (M : Machine S A O) (N : Machine T A O) (x : I → S) (y : J → T) : Prop :=
  ∀ w, ∃ u : List A,
    (∀ i, response M (afterWord M (x i) (w ++ u)) = response M (x i)) ∧
    (∀ j, response N (afterWord N (y j) (w ++ u)) = response N (y j))

def probeBlock (q : Probe A) (u : List A) := (q.1 ++ [q.2]) ++ u

def extract (q : Probe A) (u : List A) (d : List O → List O) (o : List O) :=
  (o.drop q.1.length).take 1 ++ d (o.drop (probeBlock q u).length)

theorem observe_block (M : Machine S A O) (s : S) (q : Probe A) (u w : List A)
    (d : List O → List O)
    (e : response M (afterWord M s (probeBlock q u)) = response M s) :
    extract q u d (observed M s (probeBlock q u ++ w)) =
      response M s q.1 q.2 :: d (observed M s w) := by
  have fst : ((observed M s (probeBlock q u ++ w)).drop q.1.length).take 1 =
      [response M s q.1 q.2] := by
    unfold probeBlock
    rw [List.append_assoc, List.append_assoc, observed_append, drop_observed, ← response_after]
    rfl
  unfold extract
  rw [fst, observed_append, drop_observed, same_observed _ _ e]
  rfl

def answers (r : Profile A O) (qs : List (Probe A)) := qs.map (fun q => r q.1 q.2)

theorem simultaneous (R : Restores M N x y) (qs : List (Probe A)) :
    ∃ (w : List A) (d : List O → List O),
      (∀ i, d (observed M (x i) w) = answers (response M (x i)) qs) ∧
      (∀ j, d (observed N (y j) w) = answers (response N (y j)) qs) := by
  induction qs with
  | nil => exact ⟨[],fun _ => [],fun _ => rfl,fun _ => rfl⟩
  | cons q qs ih =>
    obtain ⟨w,d,H,K⟩ := ih
    obtain ⟨u,L,G⟩ := R (q.1 ++ [q.2])
    refine ⟨probeBlock q u ++ w,extract q u d,?_,?_⟩
    · intro i
      rw [observe_block M (x i) q u w d (L i), H]
      rfl
    · intro j
      rw [observe_block N (y j) q u w d (G j), K]
      rfl

def Agrees (qs : List (Probe A)) (r t : Profile A O) : Prop :=
  ∀ q ∈ qs, r q.1 q.2 = t q.1 q.2

theorem agrees_of_answers {qs : List (Probe A)} {r t : Profile A O}
    (e : answers r qs = answers t qs) : Agrees qs r t := by
  exact List.map_inj_left.mp e

theorem distinguish_row (r : Profile A O) (L : List (Profile A O)) :
    ∃ qs : List (Probe A), ∀ t ∈ L, Agrees qs r t → r = t := by
  induction L with
  | nil => exact ⟨[],fun _ h => False.elim (List.not_mem_nil h)⟩
  | cons t L ih =>
    obtain ⟨qs,H⟩ := ih
    by_cases same : r = t
    · refine ⟨qs,?_⟩
      intro v mem e
      rcases List.mem_cons.mp mem with eq | sub
      · exact same.trans eq.symm
      · exact H v sub e
    · have ex : ∃ q : Probe A, r q.1 q.2 ≠ t q.1 q.2 := by
        apply Classical.byContradiction
        intro no
        apply same
        funext w a
        apply Classical.byContradiction
        intro neq
        exact no ⟨(w,a),neq⟩
      obtain ⟨q,diff⟩ := ex
      refine ⟨q :: qs,?_⟩
      intro v mem e
      rcases List.mem_cons.mp mem with eq | sub
      · subst v
        exact False.elim (diff (e q List.mem_cons_self))
      · exact H v sub (fun p hp => e p (List.mem_cons_of_mem q hp))

theorem distinguish (L B : List (Profile A O)) :
    ∃ qs : List (Probe A), ∀ r ∈ L, ∀ t ∈ B, Agrees qs r t → r = t := by
  induction L with
  | nil => exact ⟨[],fun _ h => False.elim (List.not_mem_nil h)⟩
  | cons r L ih =>
    obtain ⟨qs,H⟩ := distinguish_row r B
    obtain ⟨ps,K⟩ := ih
    refine ⟨qs ++ ps,?_⟩
    intro v mem t sub e
    rcases List.mem_cons.mp mem with eq | ins
    · subst v
      exact H t sub (fun p hp => e p (List.mem_append.mpr (Or.inl hp)))
    · exact K v ins t sub (fun p hp => e p (List.mem_append.mpr (Or.inr hp)))

-- One fixed experiment recovers all events of the initial response function.
theorem recover (R : Restores M N x y) (L : List (Profile A O))
    (X : ∀ i, response M (x i) ∈ L) (Y : ∀ j, response N (y j) ∈ L) :
    ∃ w : List A, ∀ E : Profile A O → Prop, ∃ F : List O → Prop,
      (∀ i, E (response M (x i)) = F (observed M (x i) w)) ∧
      (∀ j, E (response N (y j)) = F (observed N (y j) w)) := by
  obtain ⟨qs,H⟩ := distinguish L L
  obtain ⟨w,d,U,V⟩ := simultaneous R qs
  refine ⟨w,?_⟩
  intro E
  let F := fun o => ∃ r ∈ L, answers r qs = d o ∧ E r
  have eq : ∀ r ∈ L, ∀ o, d o = answers r qs → E r = F o := by
    intro r mem o h
    apply propext
    constructor
    · exact fun e => ⟨r,mem,h.symm,e⟩
    · rintro ⟨t,sub,k,e⟩
      have same := H t sub r mem (agrees_of_answers (k.trans h))
      exact same ▸ e
  exact ⟨F, fun i => eq _ (X i) _ (U i), fun j => eq _ (Y j) _ (V j)⟩

def OpenAgreement (M : Machine S A O) (N : Machine T A O) (x : I → S) (y : J → T)
    (μ : Law I W) (ν : Law J W) : Prop :=
  ∀ w (E : List O → Prop), μ (fun i => E (observed M (x i) w)) =
    ν (fun j => E (observed N (y j) w))

theorem open_of_adaptive {μ : Law I W} {ν : Law J W}
    (H : ∀ (p : Policy A O) k (E : Hist A O → Prop),
      μ (fun i => E (play M p k (x i) [])) = ν (fun j => E (play N p k (y j) []))) :
    OpenAgreement M N x y μ ν := by
  intro w E
  have left : ∀ i, (play M (fixWord w) w.length (x i) []).reverse.map Prod.snd =
      observed M (x i) w := fun i => open_path M (x i) w [] [] rfl
  have right : ∀ j, (play N (fixWord w) w.length (y j) []).reverse.map Prod.snd =
      observed N (y j) w := fun j => open_path N (y j) w [] [] rfl
  simpa only [left, right] using
    H (fixWord w) w.length (fun h => E (h.reverse.map Prod.snd))

theorem response_laws (R : Restores M N x y) (L : List (Profile A O))
    (X : ∀ i, response M (x i) ∈ L) (Y : ∀ j, response N (y j) ∈ L)
    {μ : Law I W} {ν : Law J W} (H : OpenAgreement M N x y μ ν) (E : Profile A O → Prop) :
    μ (fun i => E (response M (x i))) = ν (fun j => E (response N (y j))) := by
  obtain ⟨w,K⟩ := recover R L X Y
  obtain ⟨F,U,V⟩ := K E
  simp only [U, V]
  exact H w F

theorem positive_match (R : Restores M N x y) (L : List (Profile A O))
    (X : ∀ i, response M (x i) ∈ L) (Y : ∀ j, response N (y j) ∈ L)
    {μ : Law I W} {ν : Law J W} (H : OpenAgreement M N x y μ ν) (s : S)
    (positive : μ (fun i => response M (x i) = response M s) ≠ ν (fun _ => False)) :
    ∃ j, response N (y j) = response M s := by
  apply Classical.byContradiction
  intro no
  apply positive
  rw [response_laws R L X Y H (fun p => p = response M s)]
  apply congrArg ν
  funext j
  exact propext ⟨fun h => no ⟨j,h⟩, False.elim⟩

-- The same inverse words can act on quotients of the two hidden systems.
def undo (rev : A → List A) : List A → List A
  | [] => []
  | a :: w => undo rev w ++ rev a

theorem returns (M : Machine S A O) (rev : A → List A)
    (H : ∀ s a, afterWord M s (a :: rev a) = s) (s : S) (w : List A) :
    afterWord M s (w ++ undo rev w) = s := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih =>
    simp only [undo, List.cons_append, afterWord, ← List.append_assoc]
    rw [after_append, ih]
    exact H s a

theorem common_inverse_words (M : Machine S A O) (N : Machine T A O)
    (x : I → S) (y : J → T) (rev : A → List A)
    (F : ∀ s a, afterWord M s (a :: rev a) = s)
    (G : ∀ t a, afterWord N t (a :: rev a) = t) : Restores M N x y := by
  intro w
  exact ⟨undo rev w, fun i => congrArg (response M) (returns M rev F (x i) w),
    fun j => congrArg (response N) (returns N rev G (y j) w)⟩

theorem after_factor {B : Machine T A O} {f : S → T} (F : Factors M B f)
    (s : S) (w : List A) : f (afterWord M s w) = afterWord B (f s) w := by
  induction w generalizing s with
  | nil => rfl
  | cons a w ih => simp only [afterWord, ih, F.move]

theorem undo_responses {B : Machine T A O} {f : S → T} (F : Factors M B f)
    (rev : A → List A) (H : ∀ t a, afterWord B t (a :: rev a) = t) (s : S) (w : List A) :
    response M (afterWord M s (w ++ undo rev w)) = response M s := by
  rw [factor_response F, after_factor F, returns B rev H, ← factor_response F]

def toggle : Machine Bool Bool Bool where
  out b _ := b
  next b a := if a then !b else b

def erase : Machine (Bool × Bool) Bool Bool where
  out s := toggle.out s.1
  next s a := (toggle.next s.1 a,false)

theorem irreversible_restore :
    Restores erase toggle id id ∧
    erase.next (true,false) true = erase.next (true,true) true ∧
    (true,false) ≠ (true,true) := by
  have F : Factors erase toggle Prod.fst := ⟨fun _ _ => rfl,fun _ _ => rfl⟩
  let rev : Bool → List Bool := fun a => [a]
  have H : ∀ b a, afterWord toggle b (a :: rev a) = b := by
    intro b a
    cases b <;> cases a <;> rfl
  refine ⟨?_,rfl,by decide⟩
  intro w
  refine ⟨undo rev w,fun s => undo_responses F rev H s w,?_⟩
  exact fun b => congrArg (response toggle) (returns toggle rev H b w)

-- A permutation on an infinite carrier without an available return.
def clock (invert : Bool) : Machine (Int × Bool) Bool Bool where
  out s a := if s.1 = 0 then (consume invert).out (some s.2) a else false
  next s _ := (s.1 + 1, s.2)

def back (s : Int × Bool) : Int × Bool := (s.1 - 1,s.2)

theorem clock_inverse (d a : Bool) (s : Int × Bool) :
    back ((clock d).next s a) = s ∧ (clock d).next (back s) a = s := by
  simp [clock, back]

def start (b : Bool) : Int × Bool := (0,b)

def embed (s : Nat × Bool) : Int × Bool := (Int.ofNat s.1,s.2)

def live (s : Nat × Bool) : Option Bool := if s.1 = 0 then some s.2 else none

def forward (d : Bool) : Machine (Nat × Bool) Bool Bool where
  out s := (clock d).out (embed s)
  next s _ := (s.1 + 1,s.2)

theorem clock_play (d : Bool) (p : Policy Bool Bool) (k : Nat) (b : Bool)
    (h : Hist Bool Bool) :
    play (clock d) p k (start b) h = play (consume d) p k (some b) h := by
  have F : Factors (forward d) (clock d) embed :=
    ⟨fun _ _ => rfl, fun _ _ => rfl⟩
  have G : Factors (forward d) (consume d) live := by
    constructor
    · rintro ⟨n,b⟩ a
      cases n <;> rfl
    · intro s a
      rfl
  exact (play_factor F p k (0,b) h).symm.trans (play_factor G p k (0,b) h)

theorem clock_events (p : Policy Bool Bool) (k : Nat) (E : Hist Bool Bool → Prop) :
    count false true (fun b => E (play (clock false) p k (start b) [])) =
    count false true (fun b => E (play (clock true) p k (start b) [])) := by
  have H := consume_all_events p k [] E
  simp only [clock_play]
  exact H

theorem clock_mismatch (s : Int × Bool) (b : Bool) :
    response (clock false) s ≠ response (clock true) (start b) := by
  intro h
  have same : response (clock false) s [] false = response (clock false) s [] true := by
    rfl
  rw [h] at same
  cases b <;> contradiction

theorem no_clock_restore : ¬ Restores (clock false) (clock true) start start := by
  intro R
  let L := [response (clock false) (start false),response (clock false) (start true),
            response (clock true) (start false),response (clock true) (start true)]
  have X : ∀ i, response (clock false) (start i) ∈ L := by
    intro i
    cases i <;> simp [L]
  have Y : ∀ j, response (clock true) (start j) ∈ L := by
    intro j
    cases j <;> simp [L]
  have H : OpenAgreement (clock false) (clock true) start start
      (count false true) (count false true) := open_of_adaptive clock_events
  have pos : count false true
      (fun i => response (clock false) (start i) = response (clock false) (start false)) ≠
      count false true (fun _ => False) := by
    simp [count]
  obtain ⟨j,eq⟩ := positive_match R L X Y H (start false) pos
  exact clock_mismatch (start false) j eq.symm

end Restore
