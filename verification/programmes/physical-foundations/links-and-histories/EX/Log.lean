/-! # A body that carries the log of its own past knows every chance that it will ever show  (E2, core Lean)
Any theory of acts: states `S`, acts `A`; `who a` are the bodies that meet in `a`; `act a` changes the state; `w` is the weight (total chance) of a state.
*Plain* acts are those without a noted answer. An act that isn't plain is "this question was asked and THIS answer was noted"; it lowers the weight.
Two demands only: acts on separate bodies can be exchanged (if one of them is plain), and a plain act keeps the weight.
World of logs: the contents of body `j` are `con h j : Nat → Option A` (at tick t I know of act …). A contact joins the logs of those who meet, and nothing else changes. -/
namespace Logs
variable {A S V : Type}
/-- logs of several bodies joined: the first who knows something about tick t tells it -/
def joined (J : List Nat) (c : Nat → Nat → Option A) (t : Nat) : Option A := J.findSome? (fun k => c k t)
/-- the law of the world of logs: whoever meets gets the joined logs of those who meet, and the act itself. All others stay as they are. -/
def step (who : A → List Nat) (n : Nat) (a : A) (c : Nat → Nat → Option A) : Nat → Nat → Option A :=
  fun j t => if j ∈ who a then (if t = n then some a else joined (who a) c t) else c j t
/-- contents after a history; the LATEST act stands first in the list -/
def con (who : A → List Nat) : List A → Nat → Nat → Option A
  | [] => fun _ _ => none
  | a :: h => step who h.length a (con who h)
def run (act : A → S → S) : List A → S → S | [], s => s | a :: h, s => act a (run act h s)
/-- what a reader of a log computes: the acts he knows of, in the order of the ticks, all others left out -/
def read (act : A → S → S) (L : Nat → Option A) : Nat → S → S
  | 0, s => s
  | n+1, s => match L n with | none => read act L n s | some a => act a (read act L n s)
/-- own contents: the contents of j after a contact depend only on the contents of those who met; a bystander keeps his -/
theorem own (who : A → List Nat) (n : Nat) (a : A) (c c' : Nat → Nat → Option A) (j : Nat) :
    (j ∉ who a → step who n a c j = c j) ∧ (j ∈ who a → (∀ k ∈ who a, c k = c' k) → step who n a c j = step who n a c' j) := by
  constructor
  · intro h; funext t; simp [step, h]
  · intro h e; funext t; simp only [step, h, ite_true]; split
    · rfl
    · unfold joined; revert e; generalize who a = l; intro e; induction l with
      | nil => rfl
      | cons k l ih => simp only [List.findSome?_cons, e k (by simp)]; rw [ih (fun k hk => e k (by simp [hk]))]

theorem joined_none {J : List Nat} {c : Nat → Nat → Option A} {t} : joined J c t = none ↔ ∀ k ∈ J, c k t = none := by simp [joined]
theorem joined_some {J : List Nat} {c : Nat → Nat → Option A} {t a} (h : joined J c t = some a) : ∃ k ∈ J, c k t = some a := List.exists_of_findSome?_eq_some h
/-- what a log says about tick t is true: it is the act of tick t -/
def at_ : List A → Nat → Option A | [], _ => none | a :: h, t => if t = h.length then some a else at_ h t
theorem con_true (who : A → List Nat) : ∀ (h : List A) j t a, con who h j t = some a → at_ h t = some a ∧ t < h.length := by
  intro h; induction h with
  | nil => intro j t a e; simp [con] at e
  | cons b h ih =>
    intro j t a e
    have up : ∀ j, con who h j t = some a → at_ (b :: h) t = some a ∧ t < (b :: h).length := by
      intro j e; have ⟨x, y⟩ := ih j t a e
      exact ⟨by simp only [at_]; rw [ite_eq_right (by omega)]; exact x, by simp; omega⟩
    simp only [con, step] at e; split at e
    · split at e
      · rename_i q; subst q; exact ⟨by simp [at_]; simpa using e, by simp⟩
      · have ⟨k, _, e'⟩ := joined_some e; exact up k e'
    · exact up j e
/-- who joins: only WHAT is known matters, not who tells it -/
theorem joined_eq (who : A → List Nat) (h : List A) (J J' : List Nat) (t : Nat)
    (e : (∀ k ∈ J, con who h k t = none) ↔ (∀ k ∈ J', con who h k t = none)) : joined J (con who h) t = joined J' (con who h) t := by
  cases u : joined J (con who h) t with
  | none => exact ((joined_none.2 (e.1 (joined_none.1 u)))).symm
  | some a => cases v : joined J' (con who h) t with
    | none => rw [joined_none.2 (e.2 (joined_none.1 v))] at u; exact u.symm ▸ rfl
    | some b =>
      have ⟨k, _, x⟩ := joined_some u; have ⟨l, _, y⟩ := joined_some v
      exact ((con_true who h k t a x).1.symm.trans (con_true who h l t b y).1)
theorem read_congr (act : A → S → S) (L L' : Nat → Option A) (s : S) : ∀ n, (∀ t, t < n → L t = L' t) → read act L n s = read act L' n s := by
  intro n; induction n with
  | zero => intro _; rfl
  | succ n ih => intro e; simp only [read, e n (by omega), ih (fun t ht => e t (by omega))]

/-- MAIN STEP. `f` is anything that plain acts away from the bodies J don't change. If every noted answer is in a log of J, f is computed from the logs of J alone. -/
theorem from_logs (who : A → List Nat) (act : A → S → S) (plain : A → Prop)
    (swap : ∀ a b, plain b → (∀ k ∈ who a, k ∉ who b) → ∀ s, act a (act b s) = act b (act a s)) (s₀ : S) :
    ∀ (h : List A) (J : List Nat) (f : S → V), (∀ b, plain b → (∀ k ∈ J, k ∉ who b) → ∀ s, f (act b s) = f s) →
      (∀ t a, at_ h t = some a → ¬ plain a → ∃ k ∈ J, con who h k t ≠ none) → f (run act h s₀) = f (read act (joined J (con who h)) h.length s₀) := by
  intro h; induction h with
  | nil => intros; rfl
  | cons a h ih =>
    intro J f hf hn
    have old : ∀ t b, at_ h t = some b → ¬ plain b → t < h.length → ∃ k ∈ J, con who (a :: h) k t ≠ none := by
      intro t b e pb lt; exact hn t b (by simp only [at_]; rw [ite_eq_right (by omega)]; exact e) pb
    have lt_of : ∀ (h : List A) t b, at_ h t = some b → t < h.length := by
      intro h; induction h with
      | nil => intro t b e; simp [at_] at e
      | cons c h ih => intro t b e; simp only [at_] at e; split at e
                       · simp; omega
                       · have := ih t b e; simp; omega
    by_cases m : ∃ k ∈ J, k ∈ who a
    · obtain ⟨k, kJ, ka⟩ := m
      have top : joined J (con who (a :: h)) h.length = some a := by
        cases u : joined J (con who (a :: h)) h.length with
        | none => have := joined_none.1 u k kJ; simp [con, step, ka] at this
        | some b => have ⟨l, _, x⟩ := joined_some u; have := (con_true who (a :: h) l _ b x).1; simp [at_] at this; simp [this]
      have mem : ∀ t, t < h.length → ((∀ l ∈ J, con who (a :: h) l t = none) ↔ ∀ l ∈ J ++ who a, con who h l t = none) := by
        intro t lt; have nt : t ≠ h.length := by omega
        constructor
        · intro e; have e1 := e k kJ; simp only [con, step, ka, ite_true, ite_eq_right nt] at e1; have e1 := joined_none.1 e1
          intro l hl; rcases List.mem_append.1 hl with q | q
          · by_cases la : l ∈ who a
            · exact e1 l la
            · have := e l q; simpa [con, step, la] using this
          · exact e1 l q
        · intro e l hl; simp only [con, step, ite_eq_right nt]; split
          · exact joined_none.2 (fun k hk => e k (List.mem_append.2 (Or.inr hk)))
          · exact e l (List.mem_append.2 (Or.inl hl))
      have same : ∀ t, t < h.length → joined J (con who (a :: h)) t = joined (J ++ who a) (con who h) t := by
        intro t lt
        cases u : joined J (con who (a :: h)) t with
        | none => exact (joined_none.2 ((mem t lt).1 (joined_none.1 u))).symm
        | some b => cases v : joined (J ++ who a) (con who h) t with
          | none => rw [joined_none.2 ((mem t lt).2 (joined_none.1 v))] at u; exact absurd u (by simp)
          | some c =>
            have ⟨l, _, x⟩ := joined_some u; have ⟨l', _, y⟩ := joined_some v
            have x := (con_true who (a :: h) l t b x).1; simp only [at_] at x; rw [ite_eq_right (by omega)] at x
            exact x.symm.trans (con_true who h l' t c y).1
      have key := ih (J ++ who a) (fun s => f (act a s)) (by
        intro b pb d s
        show f (act a (act b s)) = f (act a s)
        rw [swap a b pb (fun k hk => d k (List.mem_append.2 (Or.inr hk)))]
        exact hf b pb (fun k hk => d k (List.mem_append.2 (Or.inl hk))) _) (by
        intro t b e pb; have lt := lt_of h t b e
        have ⟨l, hl, x⟩ := old t b e pb lt
        apply Classical.byContradiction; intro no
        exact x ((mem t lt).2 (fun l hl => Classical.byContradiction (fun z => no ⟨l, hl, z⟩)) l hl))
      show f (act a (run act h s₀)) = _
      simp only [List.length_cons, read, top]
      rw [read_congr act _ _ s₀ h.length same]; exact key
    · have out : ∀ k ∈ J, k ∉ who a := fun k hk x => m ⟨k, hk, x⟩
      have keep : ∀ k ∈ J, con who (a :: h) k = con who h k := by intro k hk; funext t; simp [con, step, out k hk]
      have pa : plain a := by
        apply Classical.byContradiction; intro np
        have ⟨k, hk, x⟩ := hn h.length a (by simp [at_]) np
        rw [keep k hk] at x
        cases u : con who h k h.length with
        | none => exact x u
        | some b => exact absurd (con_true who h k _ b u).2 (by omega)
      have same : ∀ t, joined J (con who (a :: h)) t = joined J (con who h) t := by
        intro t; unfold joined; clear hn old ih hf m; revert keep out; induction J with
        | nil => intros; rfl
        | cons k J ih => intro o e; simp only [List.findSome?_cons, e k (by simp)]; rw [ih (fun k hk => o k (by simp [hk])) (fun k hk => e k (by simp [hk]))]
      have top : joined J (con who (a :: h)) h.length = none := by
        rw [same]; refine joined_none.2 (fun k _ => ?_)
        cases u : con who h k h.length with
        | none => rfl
        | some b => exact absurd (con_true who h k _ b u).2 (by omega)
      have key := ih J f hf (by intro t b e pb; have ⟨l, hl, x⟩ := old t b e pb (lt_of h t b e); exact ⟨l, hl, by rwa [keep l hl] at x⟩)
      show f (act a (run act h s₀)) = _
      simp only [List.length_cons, read, top]
      rw [hf a pa out, read_congr act _ _ s₀ h.length (fun t _ => same t)]; exact key

/-- **One holder.** If every noted answer is known to ONE body i (because i asked, or met somebody who knew), the joint weight of all noted answers
is a function of the own contents of i alone. -/
theorem one_holder (who : A → List Nat) (act : A → S → S) (plain : A → Prop) (w : S → V)
    (swap : ∀ a b, plain b → (∀ k ∈ who a, k ∉ who b) → ∀ s, act a (act b s) = act b (act a s))
    (keeps : ∀ b, plain b → ∀ s, w (act b s) = w s) (s₀ : S) (h : List A) (i : Nat)
    (known : ∀ t a, at_ h t = some a → ¬ plain a → con who h i t ≠ none) :
    w (run act h s₀) = w (read act (con who h i) h.length s₀) := by
  have e : joined [i] (con who h) = con who h i := by funext t; simp [joined]
  have := from_logs who act plain swap s₀ h [i] w (fun b pb _ s => keeps b pb s) (fun t a x y => ⟨i, by simp, known t a x y⟩)
  rw [e] at this; exact this
/-- whoever takes part in an act knows it for ever -/
theorem knows (who : A → List Nat) (i : Nat) : ∀ (h : List A) t a, at_ h t = some a → i ∈ who a → con who h i t ≠ none := by
  intro h; induction h with
  | nil => intro t a e; simp [at_] at e
  | cons b h ih =>
    intro t a e ia; simp only [at_] at e; simp only [con, step]
    by_cases q : t = h.length
    · rw [ite_eq_left q] at e; cases e; simp [ia, q]
    · rw [ite_eq_right q] at e; simp only [ite_eq_right q]; split
      · rename_i ib; intro z; exact ih t a e ia (joined_none.1 z i ib)
      · exact ih t a e ia
/-- **One observer.** Whatever one observer asks, one thing after the other, with any acts in between: own contents give him all joint counts of the theory. -/
theorem one_observer (who : A → List Nat) (act : A → S → S) (plain : A → Prop) (w : S → V)
    (swap : ∀ a b, plain b → (∀ k ∈ who a, k ∉ who b) → ∀ s, act a (act b s) = act b (act a s))
    (keeps : ∀ b, plain b → ∀ s, w (act b s) = w s) (s₀ : S) (h : List A) (i : Nat) (asks : ∀ a ∈ h, ¬ plain a → i ∈ who a) :
    w (run act h s₀) = w (read act (con who h i) h.length s₀) := by
  have mem : ∀ (h : List A) t a, at_ h t = some a → a ∈ h := by
    intro h; induction h with
    | nil => intro t a e; simp [at_] at e
    | cons b h ih => intro t a e; simp only [at_] at e; split at e
                     · cases e; simp
                     · exact List.mem_cons_of_mem _ (ih t a e)
  exact one_holder who act plain w swap keeps s₀ h i (fun t a e pa => knows who i h t a e (asks a (mem h t a e) pa))
end Logs

/-! ## A model that meets the demands: the common experiment with body A (0), device B (1), copy M (2), observer O (3)
`u a b m`: a = A's way (answer along 60: false = yes), b, m = pointers. The quantum amplitude is u·√3 for a = yes and u·1 for a = no, so that all numbers are whole.
Every question is written four times too large: each noted answer multiplies the weight by 16. -/
namespace Model
open Logs
abbrev St := Bool → Bool → Bool → Int
inductive Act | C | K | P | int (no : Bool) | way (no : Bool) | look (no : Bool) | right (no : Bool)
  deriving DecidableEq
/-- C: contact of A and B (its own reverse). K: B is copied on M. P: B is turned by 180°. int/way: O asks A along 0°/60°. look/right: O asks M for its pointer / at right angles to it. -/
def who : Act → List Nat | .C => [0,1] | .K => [1,2] | .P => [1] | .int _ => [0,3] | .way _ => [0,3] | .look _ => [2,3] | .right _ => [2,3]
def act : Act → St → St
  | .C, u => fun a b m => u a (xor b a) m
  | .K, u => fun a b m => u a b (xor m b)
  | .P, u => fun a b m => if b then - u a b m else u a b m
  | .int false, u => fun _ b m => 3 * u false b m + u true b m
  | .int true, u => fun a b m => 4 * u a b m - (3 * u false b m + u true b m)
  | .way x, u => fun a b m => if a = x then 4 * u a b m else 0
  | .look x, u => fun a b m => if m = x then 4 * u a b m else 0
  | .right false, u => fun a b _ => 2 * (u a b false + u a b true)
  | .right true, u => fun a b m => if m then 2 * (u a b true - u a b false) else 2 * (u a b false - u a b true)
def plain : Act → Prop | .C | .K | .P => True | _ => False
/-- weight of a state -/
def w (u : St) : Int :=
  3 * (u false false false * u false false false + u false false true * u false false true + u false true false * u false true false + u false true true * u false true true)
  + (u true false false * u true false false + u true false true * u true false true + u true true false * u true true false + u true true true * u true true true)
/-- A yes along 0°, B and M blank; weight 4 -/
def s₀ : St := fun _ b m => if b || m then 0 else 1
theorem swap : ∀ a b, plain b → (∀ k ∈ who a, k ∉ who b) → ∀ s, act a (act b s) = act b (act a s) := by
  intro a b pb d s
  cases b <;> simp only [plain] at pb <;> cases a <;> simp [who] at d <;> funext x y z <;>
    (rename_i no; cases no) <;> cases x <;> cases y <;> cases z <;> simp [act] <;> omega
theorem keeps : ∀ b, plain b → ∀ s, w (act b s) = w s := by
  intro b pb s; cases b <;> simp only [plain] at pb <;> simp [act, w] <;> grind
/-- **Every run of the experiment, whatever one observer asks: his own contents give all joint counts.** -/
theorem observer (h : List Act) : w (run act h s₀) = w (read act (con who h 3) h.length s₀) :=
  one_observer who act plain w swap keeps s₀ h 3 (by intro a _ pa; cases a <;> simp [plain, who] at pa ⊢)
/-- the counts, in 64ths (latest act first): unmarked 1, marked ⅝, run back 1, copied and run back ⅝, turned by 180° and run back ¼, copy handed back first 1 -/
theorem counts : w (run act [.int false] s₀) = 64 ∧ w (run act [.int false, .C] s₀) = 40 ∧ w (run act [.int false, .C, .C] s₀) = 64 ∧
    w (run act [.int false, .C, .K, .C] s₀) = 40 ∧ w (run act [.int false, .C, .P, .C] s₀) = 16 ∧ w (run act [.int false, .C, .K, .K, .C] s₀) = 64 := by decide
/-- average of a product of two noted answers, times 4·16·16 = 1024; `f`, `g` two questions, acts h before -/
def av (f g : Bool → Act) (h : List Act) : Int :=
  w (run act (f false :: g false :: h) s₀) + w (run act (f true :: g true :: h) s₀) - w (run act (f false :: g true :: h) s₀) - w (run act (f true :: g false :: h) s₀)
/-- device run back, copy kept: way·look = 1, int·look = ½, int·right = ¾, way·right = 0; together 9/4 -/
theorem eraser : av .way .look [.C, .K, .C] = 1024 ∧ av .int .look [.C, .K, .C] = 512 ∧ av .int .right [.C, .K, .C] = 768 ∧ av .way .right [.C, .K, .C] = 0 := by decide
/-- sorted by the copy's answer at right angles: share ½ each, yes in 1 and in ¼; added up again ⅝ = 640/1024 -/
theorem sorted : w (run act [.int false, .right false, .C, .K, .C] s₀) = 512 ∧ w (run act [.right false, .C, .K, .C] s₀) = 32 ∧
    w (run act [.int false, .right true, .C, .K, .C] s₀) = 128 ∧ w (run act [.right true, .C, .K, .C] s₀) = 32 ∧ (512:Int) + 128 = 640 := by decide
/-! ### A full copy that nobody touches again makes an exact division -/
/-- the copy's holder, M, lies apart from the act -/
def free (h : List Act) : Prop := ∀ a ∈ h, 2 ∉ who a
def flip (x : Bool) (u : St) : St := fun a b m => u a b (xor m x)
theorem flip_past (x : Bool) : ∀ h, free h → ∀ u, run act h (flip x u) = flip x (run act h u) := by
  intro h; induction h with
  | nil => intros; rfl
  | cons a h ih =>
    intro f u; simp only [run]; rw [ih (fun b hb => f b (List.mem_cons_of_mem _ hb))]
    have := f a (by simp); generalize run act h u = v
    cases a <;> simp [who] at this <;> funext p q r <;> (try (rename_i no; cases no)) <;> simp [act, flip]
theorem look_past (x : Bool) : ∀ h, free h → ∀ u, run act h (act (.look x) u) = act (.look x) (run act h u) := by
  intro h; induction h with
  | nil => intros; rfl
  | cons a h ih =>
    intro f u; simp only [run]; rw [ih (fun b hb => f b (List.mem_cons_of_mem _ hb))]
    have := f a (by simp); generalize run act h u = v
    cases a <;> simp [who] at this <;> funext p q r <;> (try (rename_i no; cases no)) <;> cases x <;> cases r <;> simp [act] <;> (try split) <;> omega
theorem split (u : St) : 16 * w u = w (act (.look false) u) + w (act (.look true) u) := by simp [act, w]; grind
theorem flip_w (x : Bool) (u : St) : w (flip x u) = w u := by cases x <;> simp [flip, w] <;> grind
/-- **Record ⇒ division.** After contact and copy, let ANY acts and questions h follow that leave M alone (B may be run back, turned, used again).
All later counts are the same as if the way had been asked at the middle time, noted, and both answers added up. -/
theorem copy_divides (h : List Act) (f : free h) :
    16 * w (run act h (run act [.K, .C] s₀)) = w (run act h (act (.way false) (run act [.C] s₀))) + w (run act h (act (.way true) (run act [.C] s₀))) := by
  rw [split, ← look_past _ h f, ← look_past _ h f]
  have e : ∀ x, act (.look x) (run act [.K, .C] s₀) = flip x (act (.way x) (run act [.C] s₀)) := by
    intro x; funext a b m; cases x <;> cases a <;> cases b <;> cases m <;> rfl
  rw [e, e, flip_past _ h f, flip_past _ h f, flip_w, flip_w]
/-- the same copy, touched again: handed back, device run back. The old answer is sure (64), asking the way would give ⅝ (640/16 = 40). So the division isn't a fact of the middle time. -/
theorem undone : w (run act [.int false, .C, .K] (run act [.K, .C] s₀)) = 64 ∧
    w (run act [.int false, .C] (act (.way false) (run act [.C] s₀))) + w (run act [.int false, .C] (act (.way true) (run act [.C] s₀))) = 640 := by decide
end Model

/-! ## The border: two answers that are both settled before their holders meet -/
namespace Settled
def sg (x : Bool) : Int := if x then -1 else 1
def sum {B D : Type} (F : B → D → Int) : List (Nat × B × D) → Int | [] => 0 | (n, b, d) :: l => n * F b d + sum F l
/-- own contents b of A and d of the copy, linked in any way (list with multiplicities), each side answering from its own contents: at most 2 -/
theorem bound {B D : Type} (way int : B → Bool) (look right : D → Bool) (l : List (Nat × B × D)) :
    sum (fun b d => sg (way b) * sg (look d)) l + sum (fun b d => sg (int b) * sg (look d)) l + sum (fun b d => sg (int b) * sg (right d)) l
      - sum (fun b d => sg (way b) * sg (right d)) l ≤ 2 * sum (fun _ _ => 1) l := by
  induction l with
  | nil => simp [sum]
  | cons x l ih =>
    obtain ⟨n, b, d⟩ := x; simp only [sum]
    cases way b <;> cases int b <;> cases look d <;> cases right d <;> simp [sg] at ih ⊢ <;> omega
/-- so the four averages 1, ½, ¾, 0 of the model can't be had, in any number of runs above 0 -/
theorem not_settled {B D : Type} (way int : B → Bool) (look right : D → Bool) (l : List (Nat × B × D)) (N : Int) (pos : 0 < N)
    (tot : sum (fun _ _ => 1) l = 4 * N) : ¬ (sum (fun b d => sg (way b) * sg (look d)) l = 4 * N ∧ sum (fun b d => sg (int b) * sg (look d)) l = 2 * N ∧
      sum (fun b d => sg (int b) * sg (right d)) l = 3 * N ∧ sum (fun b d => sg (way b) * sg (right d)) l = 0) := by
  intro ⟨a, b, c, d⟩; have := bound way int look right l; omega
end Settled
#print axioms Logs.own
#print axioms Logs.one_holder
#print axioms Logs.one_observer
#print axioms Model.observer
#print axioms Model.counts
#print axioms Model.eraser
#print axioms Model.sorted
#print axioms Model.copy_divides
#print axioms Model.undone
#print axioms Settled.not_settled
