/- d >= 4: turns are the only visible reversible pair laws (E2). No representation theory: sign flips and squares. -/
section Sums
variable {I : Type}
def S (l : List I) (f : I → Rat) : Rat := l.foldr (fun j r => f j + r) 0
theorem S_zero (l : List I) (f : I → Rat) (h : ∀ j, f j = 0) : S l f = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [S, List.foldr] at *; rw [ih, h a]; grind
theorem S_nonpos (l : List I) (f : I → Rat) (h : ∀ j, f j ≤ 0) : S l f ≤ 0 := by
  induction l with
  | nil => simp [S]
  | cons a l ih => simp only [S, List.foldr] at *; have := h a; grind
theorem S_all_zero (l : List I) (f : I → Rat) (h : ∀ j, f j ≤ 0) (hs : 0 ≤ S l f) :
    ∀ j ∈ l, f j = 0 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have h1 := S_nonpos l f h
    have h2 := h a
    simp only [S, List.foldr] at *
    intro j hj
    rcases List.mem_cons.1 hj with rfl | hj
    · grind
    · exact ih (by grind) j hj
def dl [DecidableEq I] (i j : I) : Rat := if j = i then 1 else 0
theorem S_delta_out [DecidableEq I] (l : List I) (f : I → Rat) (i : I) (h : i ∉ l) :
    S l (fun j => f j * dl i j) = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have h1 : a ≠ i := fun e => h (by simp [e])
    have h2 : i ∉ l := fun e => h (by simp [e])
    have := ih h2
    simp only [S, List.foldr] at *; rw [this]; simp [dl, h1]; try grind
theorem S_delta [DecidableEq I] (l : List I) (hn : l.Nodup) (f : I → Rat) (i : I) (h : i ∈ l) :
    S l (fun j => f j * dl i j) = f i := by
  induction l with
  | nil => simp at h
  | cons a l ih =>
    rw [List.nodup_cons] at hn
    by_cases e : a = i
    · subst e
      have := S_delta_out l f a hn.1
      simp only [S, List.foldr] at *; rw [this]; simp [dl]; try grind
    · have hi : i ∈ l := by rcases List.mem_cons.1 h with h | h; exact absurd h.symm e; exact h
      have := ih hn.2 hi
      simp only [S, List.foldr] at *; rw [this]; simp [dl, e]; try grind
end Sums

/-- entries of a generator. A, C: turns of cell 1, 2. P: turn x turn. Q i j m: turn(ij) x boost(m). R p k l: boost(p) x turn(kl).
    f, g, h: couplings of the readings of cell 1, of cell 2, and of the correlations with the further numbers. D: further numbers among themselves. -/
inductive Ent (I E : Type) where
  | A (i j : I) | C (k l : I) | P (i j k l : I) | Q (i j m : I) | R (p k l : I)
  | f (i : I) (e : E) | g (k : I) (e : E) | h (i k : I) (e : E) | D (e e' : E)
open Ent
variable {I E : Type}
abbrev Gen (I E : Type) := Ent I E → Rat
/-- sign of an entry when cell 1 is flipped by s and cell 2 by t. C* = the further numbers don't notice (D, and e in f g h, get no sign). -/
def chi (s t : I → Rat) : Ent I E → Rat
  | A i j => s i * s j | C k l => t k * t l | P i j k l => (s i * s j) * (t k * t l)
  | Q i j m => (s i * s j) * t m | R p k l => s p * (t k * t l)
  | f i _ => s i | g k _ => t k | h i k _ => s i * t k | D _ _ => 1
structure St (I E : Type) where
  n : Rat
  x : I → Rat
  y : I → Rat
  M : I → I → Rat
  e : E → Rat
/-- first-order change of a pair state under Z (li, le: lists of all indices). The couplings from the further numbers back
    are minus the transposed ones, up to positive scales κ (invariant inner product of the compact group of laws). -/
def act (κ : Rat × Rat × Rat) (li : List I) (le : List E) (Z : Gen I E) (u : St I E) : St I E where
  n := 0
  x j := S li (fun j' => Z (A j j') * u.x j') + S li (fun j' => S li fun m => Z (Q j j' m) * u.M j' m) - κ.1 * S le (fun e => Z (f j e) * u.e e)
  y l := S li (fun l' => Z (C l l') * u.y l') + S li (fun m => S li fun l' => Z (R m l l') * u.M m l') - κ.2.1 * S le (fun e => Z (g l e) * u.e e)
  M j l := S li (fun j' => Z (A j j') * u.M j' l) + S li (fun l' => Z (C l l') * u.M j l')
    + S li (fun j' => Z (Q j j' l) * u.x j') + S li (fun l' => Z (R j l l') * u.y l')
    + S li (fun j' => S li fun l' => Z (P j j' l l') * u.M j' l') - κ.2.2 * S le (fun e => Z (h j l e) * u.e e)
  e e := S li (fun j => Z (f j e) * u.x j) + S li (fun l => Z (g l e) * u.y l)
    + S li (fun j => S li fun l => Z (h j l e) * u.M j l) + S le (fun e' => Z (D e e') * u.e e')
variable [DecidableEq I]
/-- product of the pure states e_i and e_k; further numbers 0 -/
def prod (i k : I) : St I E := ⟨1, dl i, dl k, fun j l => dl i j * dl k l, fun _ => 0⟩
/-- joint local reading (1+a e_i)/2 x (1+b e_k)/2, a,b = ±1 -/
def rd (i k : I) (a b : Rat) (u : St I E) : Rat := (u.n + a * u.x i + b * u.y k + a * b * u.M i k) / 4

/-- double flip of the axes a, b: a turn by 180 degrees -/
def fl (a b : I) (c : I) : Rat := if c = a then -1 else if c = b then -1 else 1

/-- the set of generators: closed under sums, halves, sign, and turning either cell by 180 degrees; contains all turns -/
structure Laws (κ : Rat × Rat × Rat) (li : List I) (le : List E) (G : Gen I E → Prop) : Prop where
  scales : 0 < κ.1 ∧ 0 < κ.2.1 ∧ 0 < κ.2.2
  add : ∀ X Y, G X → G Y → G (fun e => X e + Y e)
  scale : ∀ (c : Rat) X, G X → G (fun e => c * X e)
  flip1 : ∀ X a b, a ≠ b → G X → G (fun e => chi (fl a b) (fun _ => 1) e * X e)
  flip2 : ∀ X a b, a ≠ b → G X → G (fun e => chi (fun _ => 1) (fl a b) e * X e)
  turns : ∀ X, G X → G (fun e => match e with | A i j => X (A i j) | C i j => X (C i j) | _ => 0)
  aP1 : ∀ X, G X → ∀ i j k l, X (P j i k l) = - X (P i j k l)
  aP2 : ∀ X, G X → ∀ i j k l, X (P i j l k) = - X (P i j k l)
  aQ : ∀ X, G X → ∀ i j m, X (Q j i m) = - X (Q i j m)
  aR : ∀ X, G X → ∀ p k l, X (R p l k) = - X (R p k l)
  /-- no negative probability at second order, for the three readings that are impossible on the product state -/
  pos : ∀ X, G X → ∀ i k, 0 ≤ rd i k 1 (-1) (act κ li le X (act κ li le X (prod i k))) ∧
      0 ≤ rd i k (-1) 1 (act κ li le X (act κ li le X (prod i k))) ∧
      0 ≤ rd i k (-1) (-1) (act κ li le X (act κ li le X (prod i k)))

def Fourth (I : Type) : Prop := ∀ a b c : I, ∃ d, d ≠ a ∧ d ≠ b ∧ d ≠ c

theorem fl_sq (a b c : I) : fl a b c = 1 ∨ fl a b c = -1 := by unfold fl; grind
/-- V against L2 (or a constant): told apart by a flip -/
theorem one_two (h4 : Fourth I) (p i j : I) : ∃ a b, a ≠ b ∧ fl a b p ≠ fl a b i * fl a b j := by
  obtain ⟨m, h1, h2, h3⟩ := h4 i j p
  by_cases hij : i = j
  · subst hij; refine ⟨p, m, Ne.symm h3, ?_⟩; unfold fl; grind
  by_cases hpi : p = i
  · refine ⟨j, m, Ne.symm h2, ?_⟩; unfold fl; grind
  · refine ⟨i, m, Ne.symm h1, ?_⟩; unfold fl; grind
theorem zero_two (h4 : Fourth I) (i j : I) (hij : i ≠ j) : ∃ a b, a ≠ b ∧ fl a b i * fl a b j ≠ 1 := by
  obtain ⟨m, h1, h2, h3⟩ := h4 i j j
  refine ⟨i, m, Ne.symm h1, ?_⟩; unfold fl; grind
theorem zero_one (h4 : Fourth I) (p : I) : ∃ a b, a ≠ b ∧ fl a b p ≠ 1 := by
  obtain ⟨m, h1, _, _⟩ := h4 p p p
  refine ⟨p, m, Ne.symm h1, ?_⟩; unfold fl; grind
theorem one_one (h4 : Fourth I) (p q : I) (h : p ≠ q) : ∃ a b, a ≠ b ∧ fl a b p ≠ fl a b q := by
  obtain ⟨m, h1, h2, _⟩ := h4 p q q
  refine ⟨p, m, Ne.symm h1, ?_⟩; unfold fl; grind

/-- a flip of cell 1 (true) or cell 2 (false) -/
def ch (s : Bool × I × I) (e : Ent I E) : Rat :=
  if s.1 then chi (fl s.2.1 s.2.2) (fun _ => 1) e else chi (fun _ => 1) (fl s.2.1 s.2.2) e
theorem ch_sq (s : Bool × I × I) (e : Ent I E) : ch s e = 1 ∨ ch s e = -1 := by
  obtain ⟨b, a, c⟩ := s
  have q := fl_sq a c
  cases b <;> cases e <;> simp only [ch, chi] <;> grind

/-- PROJECTION: keep the entries with the same signs as e0, remove those a flip in L tells apart -/
theorem project {κ : Rat × Rat × Rat} {li : List I} {le : List E} {G : Gen I E → Prop} (hG : Laws κ li le G) (X : Gen I E) (hX : G X)
    (e0 : Ent I E) (L : List (Bool × I × I)) (hL : ∀ s ∈ L, s.2.1 ≠ s.2.2) :
    ∃ Y, G Y ∧ Y e0 = X e0 ∧ (∀ e, X e = 0 → Y e = 0) ∧ ∀ e, ∀ s ∈ L, ch s e ≠ ch s e0 → Y e = 0 := by
  induction L with
  | nil => exact ⟨X, hX, rfl, fun _ h => h, by simp⟩
  | cons s L ih =>
    obtain ⟨Y, h1, h2, h3, h4⟩ := ih (fun t ht => hL t (by simp [ht]))
    have hs := hL s (by simp)
    have hc : G (fun e => ch s e * Y e) := by
      obtain ⟨b, a, c⟩ := s
      cases b
      · simpa [ch] using hG.flip2 Y a c hs h1
      · simpa [ch] using hG.flip1 Y a c hs h1
    refine ⟨fun e => (1/2) * (Y e + ch s e0 * (ch s e * Y e)), hG.scale _ _ (hG.add _ _ h1 (hG.scale _ _ hc)), ?_, ?_, ?_⟩
    · have := ch_sq s e0; grind
    · intro e he; simp only [h3 e he]; grind
    · intro e t ht hne
      rcases List.mem_cons.1 ht with rfl | ht
      · have a1 := ch_sq t e0; have a2 := ch_sq t e
        rcases a1 with a1 | a1 <;> rcases a2 with a2 | a2 <;> simp only [a1, a2] at hne ⊢ <;> grind
      · simp only [h4 e t ht hne]; grind

def allFlips (li : List I) : List (Bool × I × I) :=
  li.flatMap fun a => li.flatMap fun b => if a = b then [] else [(true, a, b), (false, a, b)]
theorem mem_all (li : List I) (hc : ∀ i, i ∈ li) (a b : I) (h : a ≠ b) (t : Bool) : (t, a, b) ∈ allFlips li := by
  simp only [allFlips, List.mem_flatMap]
  refine ⟨a, hc a, b, hc b, ?_⟩
  cases t <;> simp [h]
theorem all_ne (li : List I) : ∀ s ∈ allFlips li, s.2.1 ≠ s.2.2 := by
  intro s hs
  simp only [allFlips, List.mem_flatMap] at hs
  obtain ⟨a, _, b, _, h⟩ := hs
  by_cases e : a = b
  · simp [e] at h
  · simp [e] at h; rcases h with rfl | rfl <;> exact e

theorem project_all {κ : Rat × Rat × Rat} {li : List I} {le : List E} {G : Gen I E → Prop} (hG : Laws κ li le G) (hc : ∀ i, i ∈ li)
    (X : Gen I E) (hX : G X) (e0 : Ent I E) :
    ∃ Y, G Y ∧ Y e0 = X e0 ∧ (∀ e, X e = 0 → Y e = 0) ∧
      (∀ e a b, a ≠ b → chi (fl a b) (fun _ => 1) e ≠ chi (fl a b) (fun _ => 1) e0 → Y e = 0) ∧
      (∀ e a b, a ≠ b → chi (fun _ => 1) (fl a b) e ≠ chi (fun _ => 1) (fl a b) e0 → Y e = 0) := by
  obtain ⟨Y, h1, h2, h3, h4⟩ := project hG X hX e0 _ (all_ne li)
  refine ⟨Y, h1, h2, h3, ?_, ?_⟩
  · intro e a b hab hne; exact h4 e _ (mem_all li hc a b hab true) (by simpa [ch] using hne)
  · intro e a b hab hne; exact h4 e _ (mem_all li hc a b hab false) (by simpa [ch] using hne)

section Eval
variable {κ : Rat × Rat × Rat} {li : List I} {le : List E} (hn : li.Nodup) (hc : ∀ i, i ∈ li)
include hn hc
theorem dd (F : I → I → Rat) (i k : I) : S li (fun j => S li fun l => F j l * (dl i j * dl k l)) = F i k := by
  have : (fun j => S li fun l => F j l * (dl i j * dl k l)) = fun j => F j k * dl i j := by
    funext j
    have := S_delta li hn (fun l => F j l * dl i j) k (hc k)
    rw [← this]; congr 1; funext l; grind
  rw [this]; exact S_delta li hn (fun j => F j k) i (hc i)
/-- first step on a product, turns removed -/
theorem step1 (Z : Gen I E) (hA : ∀ i j, Z (A i j) = 0) (hC : ∀ i j, Z (C i j) = 0) (i k : I) :
    act κ li le Z (prod i k) = ⟨0, fun j => Z (Q j i k), fun l => Z (R i l k),
      fun j l => Z (Q j i l) + Z (R j l k) + Z (P j i l k), fun e => Z (f i e) + Z (g k e) + Z (h i k e)⟩ := by
  have z1 : ∀ u : I → Rat, S li (fun j => (0:Rat) * u j) = 0 := fun u => S_zero _ _ (by simp)
  have z2 : ∀ u : E → Rat, S le (fun j => u j * (0:Rat)) = 0 := fun u => S_zero _ _ (by simp)
  unfold act prod
  simp only [hA, hC, z1, z2]
  congr 1
  · funext j; rw [dd hn hc (fun a b => Z (Q j a b))]; grind
  · funext l; rw [dd hn hc (fun a b => Z (R a l b))]; grind
  · funext j l
    rw [dd hn hc (fun a b => Z (P j a l b)), S_delta li hn (fun a => Z (Q j a l)) i (hc i), S_delta li hn (fun a => Z (R j l a)) k (hc k)]
    grind
  · funext e
    rw [dd hn hc (fun a b => Z (h a b e)), S_delta li hn (fun a => Z (f a e)) i (hc i), S_delta li hn (fun a => Z (g a e)) k (hc k)]
    grind
/-- the three readings are 0 on the product state, and so is their first-order rate (so the second order must be >= 0) -/
theorem order01 (Z : Gen I E) (hA : ∀ i j, Z (A i j) = 0) (hC : ∀ i j, Z (C i j) = 0) (i k : I)
    (q : ∀ m, Z (Q i i m) = 0) (r : ∀ p, Z (R p k k) = 0) (p : Z (P i i k k) = 0) (a b : Rat) (h : (1+a)*(1+b) = 0) :
    rd i k a b (prod (E := E) i k) = 0 ∧ rd i k a b (act κ li le Z (prod i k)) = 0 := by
  rw [step1 hn hc Z hA hC]
  constructor
  · simp [rd, prod, dl]; grind
  · simp only [rd, q, r, p]; grind
end Eval

theorem sq_nonpos (a : Rat) : -(a * a) ≤ 0 := by
  have : 0 ≤ a * a := by
    rcases Rat.le_total (a := 0) (b := a) with h | h
    · exact Rat.mul_nonneg h h
    · have := Rat.mul_nonneg (a := -a) (b := -a) (by grind) (by grind); grind
  grind
theorem sq_zero (a : Rat) (h : -(a * a) = 0) : a = 0 := by
  have : a * a = 0 := by grind
  rcases Rat.mul_eq_zero.1 this with h | h <;> exact h

theorem S_sq_zero (l : List E) (u : E → Rat) (hs : S l (fun b => -(u b * u b)) = 0) : ∀ j ∈ l, u j = 0 :=
  fun j hj => sq_zero _ (S_all_zero l _ (fun _ => sq_nonpos _) (by rw [hs]; exact Rat.le_refl) j hj)

theorem pos_cancel (k s : Rat) (hk : 0 < k) (h : 0 ≤ k * s) : 0 ≤ s := by
  rcases Rat.le_total (a := 0) (b := s) with q | q
  · exact q
  · by_cases e : s = 0
    · rw [e]; exact Rat.le_refl
    · have := Rat.mul_pos (a := k) (b := -s) hk (by grind); grind

section Main
variable {κ : Rat × Rat × Rat} {li : List I} {le : List E} {G : Gen I E → Prop}

/-- remove the turns -/
theorem strip (hG : Laws κ li le G) (X : Gen I E) (hX : G X) :
    ∃ Y, G Y ∧ (∀ i j, Y (A i j) = 0) ∧ (∀ i j, Y (C i j) = 0) ∧
      (∀ i j k l, Y (P i j k l) = X (P i j k l)) ∧ (∀ i j m, Y (Q i j m) = X (Q i j m)) ∧ (∀ p k l, Y (R p k l) = X (R p k l)) ∧
      (∀ i e, Y (f i e) = X (f i e)) ∧ (∀ i e, Y (g i e) = X (g i e)) ∧ (∀ i k e, Y (h i k e) = X (h i k e)) := by
  refine ⟨_, hG.add _ _ hX (hG.scale (-1) _ (hG.turns X hX)), ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> grind

variable (hn : li.Nodup) (hc : ∀ i, i ∈ li) (hce : ∀ e, e ∈ le) (h4 : Fourth I) (hG : Laws κ li le G)
include hn hc h4 hG

theorem Q_zero (X : Gen I E) (hX : G X) (i j m : I) : X (Q i j m) = 0 := by
  by_cases hij : i = j
  · subst hij; have := hG.aQ X hX i i m; grind
  obtain ⟨X', hX', a1, a2, _, a4, _⟩ := strip hG X hX
  obtain ⟨Y, hY, y0, yz, y1, y2⟩ := project_all hG hc X' hX' (Q i j m)
  rw [← a4 i j m, ← y0]
  have yA : ∀ i j, Y (A i j) = 0 := fun _ _ => yz _ (a1 _ _)
  have yC : ∀ i j, Y (C i j) = 0 := fun _ _ => yz _ (a2 _ _)
  have yR : ∀ p k l, Y (R p k l) = 0 := by
    intro p k l; obtain ⟨a, b, hab, hne⟩ := one_two h4 p i j
    exact y1 _ a b hab (by simp only [chi]; grind)
  have yP : ∀ p q k l, Y (P p q k l) = 0 := by
    intro p q k l; obtain ⟨a, b, hab, hne⟩ := one_two h4 m k l
    exact y2 _ a b hab (by simp only [chi]; grind)
  have yf : ∀ p e, Y (f p e) = 0 := by
    intro p e; obtain ⟨a, b, hab, hne⟩ := one_two h4 p i j
    exact y1 _ a b hab (by simp only [chi]; grind)
  have yh : ∀ p k e, Y (h p k e) = 0 := by
    intro p k e; obtain ⟨a, b, hab, hne⟩ := one_two h4 p i j
    exact y1 _ a b hab (by simp only [chi]; grind)
  have yg : ∀ p e, Y (g p e) = 0 := by
    intro p e; obtain ⟨a, b, hab, hne⟩ := zero_two h4 i j hij
    exact y1 _ a b hab (by simp only [chi]; grind)
  obtain ⟨k, hk, _, _⟩ := h4 m m m
  have yQ : ∀ p q, Y (Q p q k) = 0 := by
    intro p q; obtain ⟨a, b, hab, hne⟩ := one_one h4 k m hk
    exact y2 _ a b hab (by simp only [chi]; grind)
  have pp := (hG.pos Y hY i k).1
  rw [step1 hn hc Y yA yC] at pp
  simp only [rd, act, yA, yC, yR, yP, yf, yg, yh, yQ, Rat.zero_mul, Rat.mul_zero, Rat.add_zero, Rat.zero_add] at pp
  have z1 : S li (fun _ : I => (0:Rat)) = 0 := S_zero _ _ (by simp)
  have z2 : S le (fun _ : E => (0:Rat)) = 0 := S_zero _ _ (by simp)
  simp only [z1, z2] at pp
  have e1 : (fun j' => S li fun m => Y (Q i j' m) * Y (Q j' i m)) = fun j' => S li fun m => -(Y (Q i j' m) * Y (Q i j' m)) := by
    funext a; congr 1; funext b; rw [hG.aQ Y hY i a b]; grind
  rw [e1] at pp
  have np : ∀ a, S li (fun m => -(Y (Q i a m) * Y (Q i a m))) ≤ 0 := fun a => S_nonpos _ _ (fun _ => sq_nonpos _)
  have b1 := S_all_zero li _ np (by grind) j (hc j)
  exact S_sq_zero li (fun b => Y (Q i j b)) b1 m (hc m)

theorem R_zero (X : Gen I E) (hX : G X) (m i j : I) : X (R m i j) = 0 := by
  by_cases hij : i = j
  · subst hij; have := hG.aR X hX m i i; grind
  obtain ⟨X', hX', a1, a2, _, _, a5, _⟩ := strip hG X hX
  obtain ⟨Y, hY, y0, yz, y1, y2⟩ := project_all hG hc X' hX' (R m i j)
  rw [← a5 m i j, ← y0]
  have yA : ∀ i j, Y (A i j) = 0 := fun _ _ => yz _ (a1 _ _)
  have yC : ∀ i j, Y (C i j) = 0 := fun _ _ => yz _ (a2 _ _)
  have yQ := Q_zero hn hc h4 hG Y hY
  have yP : ∀ p q k l, Y (P p q k l) = 0 := by
    intro p q k l; obtain ⟨a, b, hab, hne⟩ := one_two h4 m p q
    exact y1 _ a b hab (by simp only [chi]; grind)
  have yg : ∀ p e, Y (g p e) = 0 := by
    intro p e; obtain ⟨a, b, hab, hne⟩ := one_two h4 p i j
    exact y2 _ a b hab (by simp only [chi]; grind)
  have yh : ∀ k p e, Y (h k p e) = 0 := by
    intro k p e; obtain ⟨a, b, hab, hne⟩ := one_two h4 p i j
    exact y2 _ a b hab (by simp only [chi]; grind)
  have yf : ∀ p e, Y (f p e) = 0 := by
    intro p e; obtain ⟨a, b, hab, hne⟩ := zero_two h4 i j hij
    exact y2 _ a b hab (by simp only [chi]; grind)
  obtain ⟨k, hk, _, _⟩ := h4 m m m
  have yR : ∀ p q, Y (R k p q) = 0 := by
    intro p q; obtain ⟨a, b, hab, hne⟩ := one_one h4 k m hk
    exact y1 _ a b hab (by simp only [chi]; grind)
  have pp := (hG.pos Y hY k i).2.1
  rw [step1 hn hc Y yA yC] at pp
  simp only [rd, act, yA, yC, yR, yP, yf, yg, yh, yQ, Rat.zero_mul, Rat.mul_zero, Rat.add_zero, Rat.zero_add] at pp
  have z1 : S li (fun _ : I => (0:Rat)) = 0 := S_zero _ _ (by simp)
  have z2 : S le (fun _ : E => (0:Rat)) = 0 := S_zero _ _ (by simp)
  simp only [z1, z2] at pp
  have e1 : (fun a => S li fun b => Y (R a i b) * Y (R a b i)) = fun a => S li fun b => -(Y (R a i b) * Y (R a i b)) := by
    funext a; congr 1; funext b; rw [hG.aR Y hY a i b]; grind
  rw [e1] at pp
  have np : ∀ a, S li (fun b => -(Y (R a i b) * Y (R a i b))) ≤ 0 := fun a => S_nonpos _ _ (fun _ => sq_nonpos _)
  have b1 := S_all_zero li _ np (by grind) m (hc m)
  exact S_sq_zero li (fun b => Y (R m i b)) b1 j (hc j)

include hce
/-- correlations don't feed a further number -/
theorem h_zero (X : Gen I E) (hX : G X) (i k : I) (e0 : E) : X (h i k e0) = 0 := by
  obtain ⟨X', hX', a1, a2, _, _, _, _, _, a8⟩ := strip hG X hX
  obtain ⟨Y, hY, y0, yz, y1, y2⟩ := project_all hG hc X' hX' (h i k e0)
  rw [← a8 i k e0, ← y0]
  have yA : ∀ i j, Y (A i j) = 0 := fun _ _ => yz _ (a1 _ _)
  have yC : ∀ i j, Y (C i j) = 0 := fun _ _ => yz _ (a2 _ _)
  have yQ := Q_zero hn hc h4 hG Y hY
  have yR := R_zero hn hc h4 hG Y hY
  have yP : ∀ p q k l, Y (P p q k l) = 0 := by
    intro p q k l; obtain ⟨a, b, hab, hne⟩ := one_two h4 i p q
    exact y1 _ a b hab (by simp only [chi]; grind)
  have yg : ∀ p e, Y (g p e) = 0 := by
    intro p e; obtain ⟨a, b, hab, hne⟩ := zero_one h4 i
    exact y1 _ a b hab (by simp only [chi]; grind)
  have yf : ∀ p e, Y (f p e) = 0 := by
    intro p e; obtain ⟨a, b, hab, hne⟩ := zero_one h4 k
    exact y2 _ a b hab (by simp only [chi]; grind)
  have pp := (hG.pos Y hY i k).2.2
  rw [step1 hn hc Y yA yC] at pp
  have z1 : S li (fun _ : I => (0:Rat)) = 0 := S_zero _ _ (by simp)
  have z2 : S le (fun _ : E => (0:Rat)) = 0 := S_zero _ _ (by simp)
  simp only [rd, act, yA, yC, yR, yP, yf, yg, yQ, Rat.zero_mul, Rat.mul_zero, Rat.add_zero, Rat.zero_add, z1, z2] at pp
  have q : 0 ≤ S le (fun e => -(Y (h i k e) * Y (h i k e))) := by
    have neg : ∀ l : List E, S l (fun e => -(Y (h i k e) * Y (h i k e))) = - S l (fun e => Y (h i k e) * Y (h i k e)) := by
      intro l; induction l with
      | nil => simp [S]
      | cons a l ih => simp only [S, List.foldr] at *; grind
    rw [neg]; refine pos_cancel κ.2.2 _ hG.scales.2.2 ?_; grind
  exact sq_zero _ (S_all_zero le _ (fun _ => sq_nonpos _) q e0 (hce e0))

/-- single-cell readings don't feed a further number -/
theorem fg_zero (X : Gen I E) (hX : G X) (i : I) (e0 : E) : X (f i e0) = 0 ∧ X (g i e0) = 0 := by
  have z1 : S li (fun _ : I => (0:Rat)) = 0 := S_zero _ _ (by simp)
  have z2 : S le (fun _ : E => (0:Rat)) = 0 := S_zero _ _ (by simp)
  have neg : ∀ (u : E → Rat) (l : List E), S l (fun e => -(u e * u e)) = - S l (fun e => u e * u e) := by
    intro u l; induction l with
    | nil => simp [S]
    | cons a l ih => simp only [S, List.foldr] at *; grind
  obtain ⟨X', hX', a1, a2, _, _, _, a6, a7, _⟩ := strip hG X hX
  constructor
  · obtain ⟨Y, hY, y0, yz, y1, y2⟩ := project_all hG hc X' hX' (f i e0)
    rw [← a6 i e0, ← y0]
    have yA : ∀ i j, Y (A i j) = 0 := fun _ _ => yz _ (a1 _ _)
    have yC : ∀ i j, Y (C i j) = 0 := fun _ _ => yz _ (a2 _ _)
    have yQ := Q_zero hn hc h4 hG Y hY
    have yR := R_zero hn hc h4 hG Y hY
    have yh := h_zero hn hc hce h4 hG Y hY
    have yP : ∀ p q k l, Y (P p q k l) = 0 := by
      intro p q k l; obtain ⟨a, b, hab, hne⟩ := one_two h4 i p q
      exact y1 _ a b hab (by simp only [chi]; grind)
    have yg : ∀ p e, Y (g p e) = 0 := by
      intro p e; obtain ⟨a, b, hab, hne⟩ := zero_one h4 i
      exact y1 _ a b hab (by simp only [chi]; grind)
    have pp := (hG.pos Y hY i i).1
    rw [step1 hn hc Y yA yC] at pp
    simp only [rd, act, yA, yC, yR, yP, yg, yh, yQ, Rat.zero_mul, Rat.mul_zero, Rat.add_zero, Rat.zero_add, z1, z2] at pp
    exact sq_zero _ (S_all_zero le (fun e => -(Y (f i e) * Y (f i e))) (fun _ => sq_nonpos _) (by rw [neg (fun e => Y (f i e))]; refine pos_cancel κ.1 _ hG.scales.1 ?_; grind) e0 (hce e0))
  · obtain ⟨Y, hY, y0, yz, y1, y2⟩ := project_all hG hc X' hX' (g i e0)
    rw [← a7 i e0, ← y0]
    have yA : ∀ i j, Y (A i j) = 0 := fun _ _ => yz _ (a1 _ _)
    have yC : ∀ i j, Y (C i j) = 0 := fun _ _ => yz _ (a2 _ _)
    have yQ := Q_zero hn hc h4 hG Y hY
    have yR := R_zero hn hc h4 hG Y hY
    have yh := h_zero hn hc hce h4 hG Y hY
    have yP : ∀ p q k l, Y (P p q k l) = 0 := by
      intro p q k l; obtain ⟨a, b, hab, hne⟩ := one_two h4 i k l
      exact y2 _ a b hab (by simp only [chi]; grind)
    have yf : ∀ p e, Y (f p e) = 0 := by
      intro p e; obtain ⟨a, b, hab, hne⟩ := zero_one h4 i
      exact y2 _ a b hab (by simp only [chi]; grind)
    have pp := (hG.pos Y hY i i).2.1
    rw [step1 hn hc Y yA yC] at pp
    simp only [rd, act, yA, yC, yR, yP, yf, yh, yQ, Rat.zero_mul, Rat.mul_zero, Rat.add_zero, Rat.zero_add, z1, z2] at pp
    exact sq_zero _ (S_all_zero le (fun e => -(Y (g i e) * Y (g i e))) (fun _ => sq_nonpos _) (by rw [neg (fun e => Y (g i e))]; refine pos_cancel κ.2.1 _ hG.scales.2.1 ?_; grind) e0 (hce e0))

theorem P_zero (X : Gen I E) (hX : G X) (i j k l : I) : X (P i j k l) = 0 := by
  have z1 : S li (fun _ : I => (0:Rat)) = 0 := S_zero _ _ (by simp)
  have z2 : S le (fun _ : E => (0:Rat)) = 0 := S_zero _ _ (by simp)
  obtain ⟨Y, hY, yA, yC, a3, _⟩ := strip hG X hX
  rw [← a3 i j k l]
  have yQ := Q_zero hn hc h4 hG Y hY
  have yR := R_zero hn hc h4 hG Y hY
  have yh := h_zero hn hc hce h4 hG Y hY
  have yf := fun i e => (fg_zero hn hc hce h4 hG Y hY i e).1
  have yg := fun i e => (fg_zero hn hc hce h4 hG Y hY i e).2
  have pp := (hG.pos Y hY i k).1
  rw [step1 hn hc Y yA yC] at pp
  simp only [rd, act, yA, yC, yR, yf, yg, yh, yQ, Rat.zero_mul, Rat.mul_zero, Rat.add_zero, Rat.zero_add, z1, z2] at pp
  have e1 : (fun a => S li fun b => Y (P i a k b) * Y (P a i b k)) = fun a => S li fun b => Y (P i a k b) * Y (P i a k b) := by
    funext a; congr 1; funext b; rw [hG.aP1 Y hY i a b k, hG.aP2 Y hY i a k b]; grind
  rw [e1] at pp
  have neg : ∀ (u : I → Rat) (l : List I), S l (fun e => - u e) = - S l u := by
    intro u l; induction l with
    | nil => simp [S]
    | cons a l ih => simp only [S, List.foldr] at *; grind
  have n2 : S li (fun a => S li fun b => -(Y (P i a k b) * Y (P i a k b))) = - S li (fun a => S li fun b => Y (P i a k b) * Y (P i a k b)) := by
    rw [← neg]; congr 1; funext a; rw [neg]
  have np : ∀ a, S li (fun b => -(Y (P i a k b) * Y (P i a k b))) ≤ 0 := fun a => S_nonpos _ _ (fun _ => sq_nonpos _)
  have b1 := S_all_zero li _ np (by rw [n2]; grind) j (hc j)
  exact S_sq_zero li (fun b => Y (P i j k b)) b1 l (hc l)

/-- MAIN: d >= 4. Every generator is a turn of cell 1 plus a turn of cell 2 (plus motion of further numbers among
    themselves, which no joint local reading ever feels). -/
theorem only_turns (X : Gen I E) (hX : G X) :
    ∀ e, (∀ i j, e ≠ A i j) → (∀ k l, e ≠ C k l) → (∀ a b, e ≠ D a b) → X e = 0 := by
  intro e h1 h2 h3
  cases e with
  | A i j => exact absurd rfl (h1 i j)
  | C i j => exact absurd rfl (h2 i j)
  | D a b => exact absurd rfl (h3 a b)
  | P i j k l => exact P_zero hn hc hce h4 hG X hX i j k l
  | Q i j m => exact Q_zero hn hc h4 hG X hX i j m
  | R m i j => exact R_zero hn hc h4 hG X hX m i j
  | f i e => exact (fg_zero hn hc hce h4 hG X hX i e).1
  | g i e => exact (fg_zero hn hc hce h4 hG X hX i e).2
  | h i k e => exact h_zero hn hc hce h4 hG X hX i k e
end Main

/-- all pairs of turns -/
def Turns (X : Gen I E) : Prop := (∀ i j, X (A i j) = - X (A j i)) ∧ (∀ i j, X (C i j) = - X (C j i)) ∧
      ∀ e, (∀ i j, e ≠ A i j) → (∀ i j, e ≠ C i j) → X e = 0
theorem neg_S {J : Type} (u : J → Rat) (l : List J) : S l (fun e => - u e) = - S l u := by
  induction l with
  | nil => simp [S]
  | cons a l ih => simp only [S, List.foldr] at *; grind
/-- the premises of `only_turns` aren't contradictory: the set of all pairs of turns meets them -/
theorem laws_turns (κ : Rat × Rat × Rat) (hκ : 0 < κ.1 ∧ 0 < κ.2.1 ∧ 0 < κ.2.2) (li : List I) (le : List E) (hn : li.Nodup) (hc : ∀ i, i ∈ li) :
    Laws κ li le (Turns (I := I) (E := E)) := by
  refine ⟨hκ, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro X Y ⟨a, b, c⟩ ⟨a', b', c'⟩
    refine ⟨fun i j => ?_, fun i j => ?_, fun e h1 h2 => ?_⟩
    · simp only; rw [a i j, a' i j]; grind
    · simp only; rw [b i j, b' i j]; grind
    · simp only; rw [c e h1 h2, c' e h1 h2]; grind
  · intro q X ⟨a, b, c⟩
    refine ⟨fun i j => ?_, fun i j => ?_, fun e h1 h2 => ?_⟩
    · simp only; rw [a i j]; grind
    · simp only; rw [b i j]; grind
    · simp only; rw [c e h1 h2]; grind
  · intro X _ _ _ ⟨a, b, c⟩
    refine ⟨fun i j => ?_, fun i j => ?_, fun e h1 h2 => ?_⟩
    · simp only [chi]; rw [a i j]; grind
    · simp only [chi]; rw [b i j]; grind
    · simp only; rw [c e h1 h2]; grind
  · intro X _ _ _ ⟨a, b, c⟩
    refine ⟨fun i j => ?_, fun i j => ?_, fun e h1 h2 => ?_⟩
    · simp only [chi]; rw [a i j]; grind
    · simp only [chi]; rw [b i j]; grind
    · simp only; rw [c e h1 h2]; grind
  · intro X ⟨a, b, c⟩
    refine ⟨fun i j => a i j, fun i j => b i j, fun e h1 h2 => ?_⟩
    cases e with
    | A i j => exact absurd rfl (h1 i j)
    | C i j => exact absurd rfl (h2 i j)
    | _ => rfl
  · intro X ⟨a, b, c⟩ i j k l; rw [c (P j i k l) (by simp) (by simp), c (P i j k l) (by simp) (by simp)]; grind
  · intro X ⟨a, b, c⟩ i j k l; rw [c (P i j l k) (by simp) (by simp), c (P i j k l) (by simp) (by simp)]; grind
  · intro X ⟨a, b, c⟩ i j k; rw [c (Q j i k) (by simp) (by simp), c (Q i j k) (by simp) (by simp)]; grind
  · intro X ⟨a, b, c⟩ i j k; rw [c (R i k j) (by simp) (by simp), c (R i j k) (by simp) (by simp)]; grind
  · intro X ⟨a, b, c⟩ i k
    have cP : ∀ i j k l, X (P i j k l) = 0 := fun _ _ _ _ => c _ (by simp) (by simp)
    have cQ : ∀ i j k, X (Q i j k) = 0 := fun _ _ _ => c _ (by simp) (by simp)
    have cR : ∀ i j k, X (R i j k) = 0 := fun _ _ _ => c _ (by simp) (by simp)
    have cf : ∀ i e, X (f i e) = 0 := fun _ _ => c _ (by simp) (by simp)
    have cg : ∀ i e, X (g i e) = 0 := fun _ _ => c _ (by simp) (by simp)
    have ch' : ∀ i k e, X (h i k e) = 0 := fun _ _ _ => c _ (by simp) (by simp)
    have cD : ∀ i e, X (D i e) = 0 := fun _ _ => c _ (by simp) (by simp)
    have z1 : S li (fun _ : I => (0:Rat)) = 0 := S_zero _ _ (by simp)
    have z2 : S le (fun _ : E => (0:Rat)) = 0 := S_zero _ _ (by simp)
    have w : ∀ (F : I → Rat) (r : I) (t : Rat), S li (fun j => F j * (dl r j * t)) = F r * t := by
      intro F r t
      have := S_delta li hn (fun j => F j * t) r (hc r)
      rw [← this]; congr 1; funext j; grind
    have w' : ∀ (F : I → Rat) (r : I) (t : Rat), S li (fun j => F j * (t * dl r j)) = F r * t := by
      intro F r t; rw [← w F r t]; congr 1; funext j; grind
    have s1 : act κ li le X (prod i k) = ⟨0, fun j => X (A j i), fun l => X (C l k),
        fun j l => X (A j i) * dl k l + X (C l k) * dl i j, fun _ => 0⟩ := by
      unfold act prod
      simp only [cP, cQ, cR, cf, cg, ch', cD, Rat.zero_mul, Rat.mul_zero, z1, z2, w, w']
      have p := fun j => S_delta li hn (fun a => X (A j a)) i (hc i)
      have q := fun j => S_delta li hn (fun a => X (C j a)) k (hc k)
      simp only [p, q]
      congr 1 <;> (first | (funext a b; grind) | (funext a; grind))
    rw [s1]
    have a0 : X (A i i) = 0 := by have := a i i; grind
    have c0 : X (C k k) = 0 := by have := b k k; grind
    have k1 : ∀ r : I, dl r r = (1:Rat) := fun r => by simp [dl]
    have m1 : (fun j => X (A i j) * (X (A j i) * dl k k + X (C k k) * dl i j)) = fun j => -(X (A i j) * X (A i j)) := by
      funext j; rw [a j i, k1, c0]; grind
    have m2 : (fun l => X (C k l) * (X (A i i) * dl k l + X (C l k) * dl i i)) = fun l => -(X (C k l) * X (C k l)) := by
      funext l; rw [b l k, k1, a0]; grind
    have m3 : (fun j => X (A i j) * X (A j i)) = fun j => -(X (A i j) * X (A i j)) := by funext j; rw [a j i]; grind
    have m4 : (fun l => X (C k l) * X (C l k)) = fun l => -(X (C k l) * X (C k l)) := by funext l; rw [b l k]; grind
    have n1 := S_nonpos li (fun j => -(X (A i j) * X (A i j))) (fun _ => sq_nonpos _)
    have n2 := S_nonpos li (fun j => -(X (C k j) * X (C k j))) (fun _ => sq_nonpos _)
    simp only [rd, act, cP, cQ, cR, cf, cg, ch', Rat.zero_mul, Rat.mul_zero, z1, z2, m1, m2, m3, m4]
    refine ⟨?_, ?_, ?_⟩ <;> grind
theorem fourth4 : Fourth (Fin 4) := by unfold Fourth; decide
theorem fourth_fails3 : ¬ Fourth (Fin 3) := by unfold Fourth; decide

#print axioms project
#print axioms one_two
#print axioms order01
#print axioms only_turns
#print axioms laws_turns
#print axioms fourth4
#print axioms fourth_fails3
