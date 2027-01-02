import Mathlib
/-!
Additive capacity and the half-step (Mathlib).  Preparations and possible records only: no stored answers, no probabilities needed,
no product rule, no sign.  "Possible" = positive frequency.
-/
namespace HD
/-- A world of yes/no questions Q. `om p q = true`: p and q exclude each other.
P = preparations, each with everything done and recorded before. -/
structure World (Q : Type) (om : Q → Q → Bool) where
  P : Type
  poss : P → Q → Bool → Prop
  next : P → Q → Bool → P
  /-- some answer comes -/
  ans : ∀ s q, ∃ a, poss s q a
  /-- repeatable -/
  rep : ∀ s q a b, poss s q a → poss (next s q a) q b → b = a
  /-- asking p leaves every excluded answer open -/
  opn : ∀ s p q a b, om p q = true → poss s p a → poss (next s p a) q b
  /-- compatible questions: the order does not matter -/
  comm : ∀ s p q a b, om p q = false → poss s p a → poss (next s p a) q b →
    poss s q b ∧ poss (next s q b) p a ∧ next (next s p a) q b = next (next s q b) p a
variable {Q : Type} {om : Q → Q → Bool} (W : World Q om)
/-- in preparation s the answer to q is surely a -/
def Sure (s : W.P) (q : Q) (a : Bool) : Prop := ∀ b, W.poss s q b → b = a
/-- the list of answers `as` can come when the list of questions is asked -/
def Run : W.P → List Q → List Bool → Prop
  | _, [], [] => True
  | s, q :: qs, a :: as => W.poss s q a ∧ Run (W.next s q a) qs as
  | _, _, _ => False
/-- the preparations F i are told apart with certainty by ONE test (a list of questions) -/
def Told {I : Type} (qs : List Q) (F : I → W.P) : Prop := ∀ i j as, Run W (F i) qs as → Run W (F j) qs as → i = j
/-- **Capacity**: at most k preparations can be told apart with certainty by one test. -/
def Cap (k : ℕ) : Prop := ∀ (qs : List Q) (I : Type) [Fintype I] (F : I → W.P), Told W qs F → Fintype.card I ≤ k
/-- the three answers add up to K in every preparation in which they are certain -/
def Fixed (p q r : Q) (K : Bool) : Prop := ∀ s a b c, Sure W s p a → Sure W s q b → Sure W s r c → (a ^^ b ^^ c) = K

variable {W}
theorem Sure.poss {s q a} (h : Sure W s q a) : W.poss s q a := by
  obtain ⟨b, hb⟩ := W.ans s q; rw [← h b hb]; exact hb
theorem Sure.uniq {s q a b} (h : Sure W s q a) (k : Sure W s q b) : a = b := k a h.poss
theorem sure_next {s q a} (h : W.poss s q a) : Sure W (W.next s q a) q a := fun b hb => W.rep s q a b h hb
theorem gentle {s p q a b} (o : om p q = false) (h : W.poss s p a) (k : Sure W s q b) : Sure W (W.next s p a) q b :=
  fun c hc => k c (W.comm s p q a c o h hc).1
/-- set the answer of p to the wished value by asking an excluded u and then p; whatever is compatible with both stays -/
theorem set_answer (s : W.P) (u p : Q) (o : om u p = true) (a : Bool) :
    ∃ t, Sure W t p a ∧ ∀ q b, om u q = false → om p q = false → Sure W s q b → Sure W t q b := by
  obtain ⟨x, hx⟩ := W.ans s u
  have h := W.opn s u p x a o hx
  exact ⟨_, sure_next h, fun q b h1 h2 hq => gentle h2 h (gentle h1 hx hq)⟩
theorem run_sure : ∀ (qs : List Q) (s : W.P) (v : Q → Bool) (as : List Bool), (∀ q ∈ qs, Sure W s q (v q)) →
    (∀ p ∈ qs, ∀ q ∈ qs, om p q = false) → Run W s qs as → as = qs.map v
  | [], _, _, [], _, _, _ => rfl
  | [], _, _, _ :: _, _, _, h => by simp [Run] at h
  | _ :: _, _, _, [], _, _, h => by simp [Run] at h
  | q :: qs, s, v, a :: as, hv, hc, h => by
    obtain ⟨h1, h2⟩ := h
    have e := hv q (by simp) a h1
    have := run_sure qs (W.next s q a) v as (fun p hp => gentle (hc q (by simp) p (by simp [hp])) h1 (hv p (by simp [hp])))
      (fun p hp p' hp' => hc p (by simp [hp]) p' (by simp [hp'])) h2
    rw [this, e]; rfl

/-- **Two answers fix the third.**  p, q, r and d₁…d_m are questions that go together; u turns p open and leaves q; v turns q open
and leaves p; both leave r open; each e_i turns only d_i open.  If at most 2^(m+2) preparations can be told apart by one test
(m+2 carriers with one yes/no each), then the answers of p, q, r add up to one constant, the same for ALL preparations and pasts. -/
theorem third_fixed [DecidableEq Q] {m : ℕ} (cap : Cap W (2 ^ (m + 2))) (p q r u v : Q) (d e : Fin m → Q)
    (pq : om p q = false) (pr : om p r = false) (qr : om q r = false) (qp : om q p = false) (rp : om r p = false) (rq : om r q = false)
    (pp : om p p = false) (qq : om q q = false) (rr : om r r = false)
    (dp : ∀ i, om p (d i) = false ∧ om q (d i) = false ∧ om r (d i) = false ∧ om (d i) p = false ∧ om (d i) q = false ∧ om (d i) r = false)
    (dd : ∀ i j, om (d i) (d j) = false)
    (up : om u p = true) (uq : om u q = false) (ur : om u r = true)
    (vp : om v p = false) (vq : om v q = true) (vr : om v r = true)
    (ed : ∀ i, om (e i) (d i) = true) (ed' : ∀ i j, i ≠ j → om (e i) (d j) = false)
    (ep : ∀ i, om (e i) p = false) (eq : ∀ i, om (e i) q = false) (er : ∀ i, om (e i) r = false) :
    ∃ K, Fixed W p q r K := by
  classical
  rcases isEmpty_or_nonempty W.P with he | ⟨⟨s00⟩⟩
  · exact ⟨false, fun s => (he.false s).elim⟩
  -- all d's can be set, p, q, r stay
  have adj : ∀ (s : W.P) (w : Fin m → Bool), ∃ t, (∀ i, Sure W t (d i) (w i)) ∧
      (∀ a, Sure W s p a → Sure W t p a) ∧ (∀ a, Sure W s q a → Sure W t q a) ∧ (∀ a, Sure W s r a → Sure W t r a) := by
    intro s w
    have : ∀ T : Finset (Fin m), ∃ t, (∀ i ∈ T, Sure W t (d i) (w i)) ∧
      (∀ a, Sure W s p a → Sure W t p a) ∧ (∀ a, Sure W s q a → Sure W t q a) ∧ (∀ a, Sure W s r a → Sure W t r a) := by
      intro T; induction T using Finset.induction_on with
      | empty => exact ⟨s, by simp, fun _ h => h, fun _ h => h, fun _ h => h⟩
      | insert i T hi ih =>
        obtain ⟨t, h1, h2, h3, h4⟩ := ih
        obtain ⟨t', k1, k2⟩ := set_answer t (e i) (d i) (ed i) (w i)
        refine ⟨t', ?_, fun a h => k2 _ _ (ep i) (dp i).2.2.2.1 (h2 a h), fun a h => k2 _ _ (eq i) (dp i).2.2.2.2.1 (h3 a h),
          fun a h => k2 _ _ (er i) (dp i).2.2.2.2.2 (h4 a h)⟩
        intro j hj; rcases Finset.mem_insert.mp hj with rfl | hj
        · exact k1
        · exact k2 _ _ (ed' i j (fun h => hi (h ▸ hj))) (dd i j) (h1 j hj)
    obtain ⟨t, h⟩ := this Finset.univ; exact ⟨t, fun i => h.1 i (Finset.mem_univ i), h.2⟩
  have ask : ∀ (s : W.P) (x : Q), ∃ t c, Sure W t x c ∧ ∀ y b, om x y = false → Sure W s y b → Sure W t y b := by
    intro s x; obtain ⟨c, hc⟩ := W.ans s x
    exact ⟨_, c, sure_next hc, fun y b h k => gentle h hc k⟩
  -- any pair of answers for p and q can be set
  have two : ∀ a b, ∃ t, Sure W t p a ∧ Sure W t q b := by
    intro a b
    obtain ⟨t, h1, _⟩ := set_answer s00 u p up a
    obtain ⟨t', k1, k2⟩ := set_answer t v q vq b
    exact ⟨t', k2 _ _ vp qp h1, k1⟩
  -- r is a function of the answers of p and q
  have det : ∀ s s' a b c c', Sure W s p a → Sure W s q b → Sure W s r c → Sure W s' p a → Sure W s' q b → Sure W s' r c' → c = c' := by
    intro s s' a b c c' h1 h2 h3 k1 k2 k3
    by_contra ne
    -- a base preparation for each pair of answers; at (a,b) it is s
    have base : ∀ x y, ∃ t z, Sure W t p x ∧ Sure W t q y ∧ Sure W t r z ∧ ((x = a ∧ y = b) → z = c) := by
      intro x y
      by_cases hh : x = a ∧ y = b
      · obtain ⟨rfl, rfl⟩ := hh; exact ⟨s, c, h1, h2, h3, fun _ => rfl⟩
      · obtain ⟨t, t1, t2⟩ := two x y
        obtain ⟨t', z, g1, g2⟩ := ask t r
        exact ⟨t', z, g2 _ _ rp t1, g2 _ _ rq t2, g1, fun h => absurd h hh⟩
    choose B Z hB1 hB2 hB3 hB4 using base
    choose A hA1 hA2 hA3 hA4 using adj
    let F : Option (Bool × Bool × (Fin m → Bool)) → W.P
      | none => A s' (fun _ => false)
      | some x => A (B x.1 x.2.1) x.2.2
    let qs : List Q := p :: q :: r :: List.ofFn d
    have mem : ∀ x ∈ qs, x = p ∨ x = q ∨ x = r ∨ ∃ i, x = d i := by
      intro x hx; simp only [qs, List.mem_cons, List.mem_ofFn] at hx
      rcases hx with h | h | h | ⟨i, h⟩
      · exact .inl h
      · exact .inr (.inl h)
      · exact .inr (.inr (.inl h))
      · exact .inr (.inr (.inr ⟨i, h.symm⟩))
    have cc : ∀ x ∈ qs, ∀ y ∈ qs, om x y = false := by
      intro x hx y hy
      rcases mem x hx with rfl | rfl | rfl | ⟨i, rfl⟩ <;> rcases mem y hy with rfl | rfl | rfl | ⟨j, rfl⟩ <;>
        first | assumption | exact (dp _).1 | exact (dp _).2.1 | exact (dp _).2.2.1 | exact (dp _).2.2.2.1 | exact (dp _).2.2.2.2.1 | exact (dp _).2.2.2.2.2 | exact dd _ _
    -- every F i has all answers certain
    let vP : Option (Bool × Bool × (Fin m → Bool)) → Bool | none => a | some x => x.1
    let vQ : Option (Bool × Bool × (Fin m → Bool)) → Bool | none => b | some x => x.2.1
    let vR : Option (Bool × Bool × (Fin m → Bool)) → Bool | none => c' | some x => Z x.1 x.2.1
    let vD : Option (Bool × Bool × (Fin m → Bool)) → Fin m → Bool | none => fun _ => false | some x => x.2.2
    have sP : ∀ o, Sure W (F o) p (vP o) := by rintro (_ | x); exacts [hA2 _ _ _ k1, hA2 _ _ _ (hB1 _ _)]
    have sQ : ∀ o, Sure W (F o) q (vQ o) := by rintro (_ | x); exacts [hA3 _ _ _ k2, hA3 _ _ _ (hB2 _ _)]
    have sR : ∀ o, Sure W (F o) r (vR o) := by rintro (_ | x); exacts [hA4 _ _ _ k3, hA4 _ _ _ (hB3 _ _)]
    have sD : ∀ o i, Sure W (F o) (d i) (vD o i) := by rintro (_ | x) i <;> exact hA1 _ _ i
    have sure : ∀ o, ∀ x ∈ qs, ∃ y, Sure W (F o) x y := by
      intro o x hx; rcases mem x hx with rfl | rfl | rfl | ⟨i, rfl⟩
      exacts [⟨_, sP o⟩, ⟨_, sQ o⟩, ⟨_, sR o⟩, ⟨_, sD o i⟩]
    have val : ∀ o, ∃ w : Q → Bool, ∀ x ∈ qs, Sure W (F o) x (w x) := by
      intro o; refine ⟨fun x => if h : x ∈ qs then (sure o x h).choose else false, fun x hx => ?_⟩
      simp only [hx, dif_pos]; exact (sure o x hx).choose_spec
    have told : Told W qs F := by
      intro i j as hi hj
      obtain ⟨wi, hwi⟩ := val i; obtain ⟨wj, hwj⟩ := val j
      have e := (run_sure qs _ wi as hwi cc hi).symm.trans (run_sure qs _ wj as hwj cc hj)
      have ev : ∀ x ∈ qs, wi x = wj x := List.map_inj_left.mp e
      have mp : p ∈ qs := by simp [qs]
      have mq : q ∈ qs := by simp [qs]
      have mr : r ∈ qs := by simp [qs]
      have md : ∀ l, d l ∈ qs := fun l => by simp [qs, List.mem_ofFn]
      have e1 : vP i = vP j := by rw [(sP i).uniq (hwi p mp), (sP j).uniq (hwj p mp), ev p mp]
      have e2 : vQ i = vQ j := by rw [(sQ i).uniq (hwi q mq), (sQ j).uniq (hwj q mq), ev q mq]
      have e3 : vR i = vR j := by rw [(sR i).uniq (hwi r mr), (sR j).uniq (hwj r mr), ev r mr]
      have e4 : vD i = vD j := funext fun l => by rw [(sD i l).uniq (hwi _ (md l)), (sD j l).uniq (hwj _ (md l)), ev _ (md l)]
      rcases i with _ | ⟨x, y, z⟩ <;> rcases j with _ | ⟨x', y', z'⟩
      · rfl
      · exact (ne ((hB4 x' y' ⟨e1.symm, e2.symm⟩).symm.trans e3.symm)).elim
      · exact (ne ((hB4 x y ⟨e1, e2⟩).symm.trans e3)).elim
      · simp only [vP, vQ, vD] at e1 e2 e4; subst e1 e2 e4; rfl
    have := cap qs _ F told
    simp [Fintype.card_option, Fintype.card_prod, pow_add] at this
    omega
  -- u opens p and r and keeps q, so r changes with p; likewise with q
  have flipP : ∀ s a b c, Sure W s p a → Sure W s q b → Sure W s r c → ∃ t, Sure W t p (!a) ∧ Sure W t q b ∧ Sure W t r (!c) := by
    intro s a b c h1 h2 h3
    obtain ⟨t, k1, k2⟩ := set_answer s u r ur (!c)
    have hq := k2 _ _ uq rq h2
    obtain ⟨t', x, g1, g2⟩ := ask t p
    have g3 := g2 _ _ pq hq; have g4 := g2 _ _ pr k1
    have : x ≠ a := by
      rintro rfl; have := det _ _ _ _ _ _ h1 h2 h3 g1 g3 g4; cases c <;> simp at this
    have : x = !a := by cases x <;> cases a <;> simp_all
    exact ⟨t', this ▸ g1, g3, g4⟩
  have flipQ : ∀ s a b c, Sure W s p a → Sure W s q b → Sure W s r c → ∃ t, Sure W t p a ∧ Sure W t q (!b) ∧ Sure W t r (!c) := by
    intro s a b c h1 h2 h3
    obtain ⟨t, k1, k2⟩ := set_answer s v r vr (!c)
    have hp := k2 _ _ vp rp h1
    obtain ⟨t', x, g1, g2⟩ := ask t q
    have g3 := g2 _ _ qp hp; have g4 := g2 _ _ qr k1
    have : x ≠ b := by
      rintro rfl; have := det _ _ _ _ _ _ h1 h2 h3 g3 g1 g4; cases c <;> simp at this
    have : x = !b := by cases x <;> cases b <;> simp_all
    exact ⟨t', g3, this ▸ g1, g4⟩
  obtain ⟨t0, i1, i2⟩ := two false false
  obtain ⟨t1, k, i3, i4⟩ := ask t0 r
  have b1 := i4 _ _ rp i1; have b2 := i4 _ _ rq i2
  refine ⟨k, fun s a b c h1 h2 h3 => ?_⟩
  obtain ⟨tq, q1, q2, q3⟩ := flipQ _ _ _ _ b1 b2 i3
  obtain ⟨tp, p1, p2, p3⟩ := flipP _ _ _ _ b1 b2 i3
  obtain ⟨tr, r1, r2, r3⟩ := flipP _ _ _ _ q1 q2 q3
  cases a <;> cases b
  · have := det _ _ _ _ _ _ h1 h2 h3 b1 b2 i3; simpa using this
  · have := det _ _ _ _ _ _ h1 h2 h3 q1 q2 q3; simp [this]
  · have := det _ _ _ _ _ _ h1 h2 h3 p1 p2 p3; simp [this]
  · have := det _ _ _ _ _ _ h1 h2 h3 r1 r2 r3; simp [this]

/-! ### Two carriers.  Letters 0 = not asked, 1 = X, 2 = Z, 3 = Y -/
def cl (a b : Fin 4) : Bool := a != 0 && b != 0 && a != b
/-- i a b = "letter a on carrier 1, letter b on carrier 2"; two questions exclude each other iff they clash on an odd number of carriers -/
def PairIn (om : Q → Q → Bool) (i : Fin 4 → Fin 4 → Q) : Prop := ∀ a b a' b', om (i a b) (i a' b') = (cl a a' ^^ cl b b')
/-- the six lines of the square, each with one constant -/
structure Lines (W : World Q om) (i : Fin 4 → Fin 4 → Q) (K : Fin 6 → Bool) : Prop where
  l0 : Fixed W (i 1 0) (i 0 1) (i 1 1) (K 0)
  l1 : Fixed W (i 2 0) (i 0 2) (i 2 2) (K 1)
  l2 : Fixed W (i 1 0) (i 0 2) (i 1 2) (K 2)
  l3 : Fixed W (i 2 0) (i 0 1) (i 2 1) (K 3)
  l4 : Fixed W (i 1 1) (i 2 2) (i 3 3) (K 4)
  l5 : Fixed W (i 2 1) (i 1 2) (i 3 3) (K 5)
  l6 : ∃ k, Fixed W (i 3 0) (i 0 3) (i 3 3) k
def om2 (p q : Fin 4 × Fin 4) : Bool := cl p.1 q.1 ^^ cl p.2 q.2
theorem line2 {W : World (Fin 4 × Fin 4) om2} (cap : Cap W 4) (p q r u v : Fin 4 × Fin 4)
    (h : om2 p q = false ∧ om2 p r = false ∧ om2 q r = false ∧ om2 u p = true ∧ om2 u q = false ∧ om2 u r = true ∧ om2 v p = false ∧
      om2 v q = true ∧ om2 v r = true) :
    ∃ K, Fixed W p q r K := by
  have sy : ∀ a b, om2 a b = om2 b a := by decide
  have rf : ∀ a, om2 a a = false := by decide
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := h
  exact third_fixed (m := 0) (by simpa using cap) p q r u v Fin.elim0 Fin.elim0 h1 h2 h3 (by rw [sy, h1]) (by rw [sy, h2]) (by rw [sy, h3])
    (rf _) (rf _) (rf _) (fun i => i.elim0) (fun i => i.elim0) h4 h5 h6 h7 h8 h9 (fun i => i.elim0) (fun i => i.elim0)
    (fun i => i.elim0) (fun i => i.elim0) (fun i => i.elim0)
/-- **Additive capacity gives the second demand**: two carriers with at most 4 = 2·2 preparations told apart by one test. -/
theorem capacity_lines {W : World (Fin 4 × Fin 4) om2} (cap : Cap W 4) : ∃ K, Lines W Prod.mk K := by
  obtain ⟨k0, h0⟩ := line2 cap (1,0) (0,1) (1,1) (2,0) (0,2) (by decide)
  obtain ⟨k1, h1⟩ := line2 cap (2,0) (0,2) (2,2) (1,0) (0,1) (by decide)
  obtain ⟨k2, h2⟩ := line2 cap (1,0) (0,2) (1,2) (2,0) (0,1) (by decide)
  obtain ⟨k3, h3⟩ := line2 cap (2,0) (0,1) (2,1) (1,0) (0,2) (by decide)
  obtain ⟨k4, h4⟩ := line2 cap (1,1) (2,2) (3,3) (2,0) (1,0) (by decide)
  obtain ⟨k5, h5⟩ := line2 cap (2,1) (1,2) (3,3) (1,0) (2,0) (by decide)
  have h6 := line2 cap (3,0) (0,3) (3,3) (1,0) (0,1) (by decide)
  exact ⟨![k0, k1, k2, k3, k4, k5], h0, h1, h2, h3, h4, h5, h6⟩
theorem pairIn2 : PairIn om2 Prod.mk := fun _ _ _ _ => rfl

/-- An act on carrier 1 alone: X-answers become Z-answers turned by sX, Z-answers become X-answers turned by sZ, Y-answers stay.
It is described by questions on carrier 1 ALONE; and it does not matter whether carrier 2 is asked before or after it. -/
structure Exchange (W : World Q om) (i : Fin 4 → Fin 4 → Q) (H : W.P → W.P) (sX sZ : Bool) : Prop where
  x : ∀ s a, Sure W s (i 1 0) a → Sure W (H s) (i 2 0) (a ^^ sX)
  z : ∀ s a, Sure W s (i 2 0) a → Sure W (H s) (i 1 0) (a ^^ sZ)
  y : ∀ s a, Sure W s (i 3 0) a → Sure W (H s) (i 3 0) a
  apart : ∀ s q b, q ≠ 0 → W.poss (H s) (i 0 q) b → W.poss s (i 0 q) b ∧ W.next (H s) (i 0 q) b = H (W.next s (i 0 q) b)
/-- a joint answer that is certain makes one single answer certain once the other is known -/
theorem split {i} (pi : PairIn om i) {a q K} (f : Fixed W (i a 0) (i 0 q) (i a q) K) {s c x} (h : Sure W s (i a q) c) (hx : Sure W s (i 0 q) x) :
    Sure W s (i a 0) (x ^^ c ^^ K) := by
  have r : ∀ a, cl a a = false := by decide
  have z : ∀ a, cl a 0 = false ∧ cl 0 a = false := by decide
  intro b hb
  have := f _ _ _ _ (sure_next hb) (gentle (by rw [pi, (z _).1, (z _).2]; rfl) hb hx) (gentle (by rw [pi, r, (z _).2]; rfl) hb h)
  rw [← this]; cases b <;> cases x <;> cases c <;> rfl
/-- the effect of the act on joint questions is DERIVED from its effect on carrier 1 alone -/
theorem joint {i} (pi : PairIn om i) {H : W.P → W.P} {a a' q K K' t}
    (one : ∀ s c, Sure W s (i a 0) c → Sure W (H s) (i a' 0) (c ^^ t))
    (ap : ∀ s b, W.poss (H s) (i 0 q) b → W.poss s (i 0 q) b ∧ W.next (H s) (i 0 q) b = H (W.next s (i 0 q) b))
    (f : Fixed W (i a 0) (i 0 q) (i a q) K) (f' : Fixed W (i a' 0) (i 0 q) (i a' q) K') {s c} (h : Sure W s (i a q) c) :
    Sure W (H s) (i a' q) (c ^^ t ^^ K ^^ K') := by
  have r : ∀ a, cl a a = false := by decide
  have z : ∀ a, cl a 0 = false ∧ cl 0 a = false := by decide
  intro b hb
  obtain ⟨x, hx⟩ := W.ans (W.next (H s) (i a' q) b) (i 0 q)
  obtain ⟨g1, g2, -⟩ := W.comm _ _ _ _ _ (by rw [pi, r, (z _).1]; rfl) hb hx
  obtain ⟨e1, e2⟩ := ap s x g1
  have s1 : Sure W (W.next s (i 0 q) x) (i a 0) (x ^^ c ^^ K) :=
    split pi f (gentle (by rw [pi, r, (z _).2]; rfl) e1 h) (sure_next e1)
  have s2 := one _ _ s1
  rw [← e2] at s2
  have w := f' _ _ _ _ (gentle (by rw [pi, r, (z _).1]; rfl) g2 s2)
    (gentle (by rw [pi, r, (z _).1]; rfl) g2 (sure_next g1)) (sure_next g2)
  rw [← w]; cases b <;> cases x <;> cases c <;> cases K <;> cases t <;> rfl
/-- **An exchange on ONE carrier reads the square.**  The six constants add up to sX + sZ: 1 for a half-step, 0 for the silent mirror. -/
theorem exchange_reads_square [Nonempty W.P] {i} (pi : PairIn om i) {K} (L : Lines W i K) {H sX sZ} (h : Exchange W i H sX sZ) :
    (K 0 ^^ K 1 ^^ K 2 ^^ K 3 ^^ K 4 ^^ K 5) = (sX ^^ sZ) := by
  obtain ⟨s0⟩ := ‹Nonempty W.P›
  obtain ⟨a, ha⟩ := W.ans s0 (i 1 1)
  obtain ⟨b, hb⟩ := W.ans (W.next s0 (i 1 1) a) (i 2 2)
  obtain ⟨c, hc⟩ := W.ans (W.next (W.next s0 (i 1 1) a) (i 2 2) b) (i 3 3)
  have A := gentle (by rw [pi]; decide) hc (gentle (q := i 1 1) (by rw [pi]; decide) hb (sure_next ha))
  have B := gentle (q := i 2 2) (by rw [pi]; decide) hc (sure_next hb)
  have C := sure_next hc
  obtain ⟨k, l6⟩ := L.l6
  have e4 := L.l4 _ _ _ _ A B C
  have A' := joint pi h.x (fun s b => h.apart s 1 b (by decide)) L.l0 L.l3 A
  have B' := joint pi h.z (fun s b => h.apart s 2 b (by decide)) L.l1 L.l2 B
  have C' := joint (t := false) pi (fun s c hc => by simpa using h.y s c hc) (fun s b => h.apart s 3 b (by decide)) l6 l6 C
  have e5 := L.l5 _ _ _ _ A' B' C'
  rw [← e4, ← e5]
  generalize K 0 = k0; generalize K 1 = k1; generalize K 2 = k2; generalize K 3 = k3
  cases a <;> cases b <;> cases c <;> cases sX <;> cases sZ <;> cases k0 <;> cases k1 <;> cases k2 <;> cases k3 <;> cases k <;> rfl
/-- **No stored answers.** If the six constants add up to 1, no list of nine answers obeys the six lines. -/
theorem no_list (K : Fin 6 → Bool) (h : (K 0 ^^ K 1 ^^ K 2 ^^ K 3 ^^ K 4 ^^ K 5) = true) (v : Fin 4 → Fin 4 → Bool) :
    ¬ ((v 1 0 ^^ v 0 1 ^^ v 1 1) = K 0 ∧ (v 2 0 ^^ v 0 2 ^^ v 2 2) = K 1 ∧ (v 1 0 ^^ v 0 2 ^^ v 1 2) = K 2 ∧
       (v 2 0 ^^ v 0 1 ^^ v 2 1) = K 3 ∧ (v 1 1 ^^ v 2 2 ^^ v 3 3) = K 4 ∧ (v 2 1 ^^ v 1 2 ^^ v 3 3) = K 5) := by
  rintro ⟨h0, h1, h2, h3, h4, h5⟩
  rw [← h0, ← h1, ← h2, ← h3, ← h4, ← h5] at h; clear h0 h1 h2 h3 h4 h5
  revert h
  generalize v 1 0 = a; generalize v 0 1 = b; generalize v 1 1 = c; generalize v 2 0 = d; generalize v 0 2 = e
  generalize v 2 2 = f; generalize v 1 2 = g; generalize v 2 1 = i; generalize v 3 3 = j
  revert a b c d e f g i j; decide
/-- **Main statement for two carriers.** Capacity 4 and a half-step on one carrier: the lines (XX,ZZ,YY) and (ZX,XZ,YY) have constants whose
difference, after naming joint answers by the single ones, is 1; no list of stored answers obeys the lines. -/
theorem capacity_and_half_step {W : World (Fin 4 × Fin 4) om2} [Nonempty W.P] (cap : Cap W 4) {H sX sZ} (h : Exchange W Prod.mk H sX sZ)
    (half : (sX ^^ sZ) = true) : ∃ K, Lines W Prod.mk K ∧ (K 0 ^^ K 1 ^^ K 2 ^^ K 3 ^^ K 4 ^^ K 5) = true := by
  obtain ⟨K, L⟩ := capacity_lines cap
  exact ⟨K, L, (exchange_reads_square pairIn2 L h).trans half⟩

/-! ### Three parted carriers -/
/-- g is a preparation of three carriers in which X₁+X₂+Z₃-type sums are certain.  `t` = questions on carrier 3 (1 = X, 2 = Z).
Then the answers of X₃, X₁, X₂ add up to a+b+c+1. -/
theorem parted_sum {i} (pi : PairIn om i) {K} (L : Lines W i K) (odd : (K 0 ^^ K 1 ^^ K 2 ^^ K 3 ^^ K 4 ^^ K 5) = true)
    (t : Fin 4 → Q) (tc : ∀ l a b, om (t l) (i a b) = false ∧ om (i a b) (t l) = false) (g : W.P) (a b c : Bool)
    -- letters X, Z play the parts of "Y" and "X" in the usual GHZ wording
    (ha : ∀ z3 x1 z2, Run W g [t 2, i 1 0, i 0 2] [z3, x1, z2] → (x1 ^^ z2 ^^ z3) = a)
    (hb : ∀ z3 z1 x2, Run W g [t 2, i 2 0, i 0 1] [z3, z1, x2] → (z1 ^^ x2 ^^ z3) = b)
    (hc : ∀ x3 z1 z2, Run W g [t 1, i 2 0, i 0 2] [x3, z1, z2] → (z1 ^^ z2 ^^ x3) = c)
    (x3 x1 x2 : Bool) (hr : Run W g [t 1, i 1 0, i 0 1] [x3, x1, x2]) : (x1 ^^ x2 ^^ x3) = !(a ^^ b ^^ c) := by
  have r : ∀ a, cl a a = false := by decide
  have z : ∀ a, cl a 0 = false ∧ cl 0 a = false := by decide
  -- a certain sum of single answers makes the joint answer certain
  have up : ∀ {s : W.P} {p q k v}, Fixed W (i p 0) (i 0 q) (i p q) k → (∀ x y, Run W s [i p 0, i 0 q] [x, y] → (x ^^ y) = v) →
      Sure W s (i p q) (v ^^ k) := by
    intro s p q k v f h d hd
    obtain ⟨x, hx⟩ := W.ans _ (i p 0)
    obtain ⟨y, hy⟩ := W.ans (W.next (W.next s (i p q) d) (i p 0) x) (i 0 q)
    have o1 : om (i p q) (i p 0) = false := by rw [pi, r, (z _).1]; rfl
    have o2 : om (i p q) (i 0 q) = false := by rw [pi, r, (z _).1]; rfl
    have o3 : om (i p 0) (i 0 q) = false := by rw [pi, (z _).1, (z _).2]; rfl
    obtain ⟨g1, g2, g3⟩ := W.comm _ _ _ _ _ o1 hd hx
    have hy' := hy; rw [g3] at hy'
    obtain ⟨g4, g5, g6⟩ := W.comm _ _ _ _ _ o2 g2 hy'
    have e := h x y ⟨g1, g4, trivial⟩
    have w := f _ _ _ _ (gentle (by rw [pi, r, (z _).1]; rfl) g5 (gentle (by rw [pi, (z _).1, (z _).2]; rfl) g4 (sure_next g1)))
      (gentle o2 g5 (sure_next g4)) (sure_next g5)
    rw [← w, ← e]; cases x <;> cases y <;> cases d <;> rfl
  obtain ⟨k, l6⟩ := L.l6
  -- YY is certain in g, whatever carrier 3 answers
  have y3 : ∀ s, (∃ z3, W.poss g (t 2) z3 ∧ s = W.next g (t 2) z3) → Sure W s (i 3 3) (a ^^ b ^^ K 2 ^^ K 3 ^^ K 5) := by
    rintro s ⟨z3, h3, rfl⟩ d hd
    have XZ := up (v := a ^^ z3) L.l2 (fun x y h => by rw [← ha z3 x y ⟨h3, h⟩]; cases x <;> cases y <;> cases z3 <;> rfl)
    have ZX := up (v := b ^^ z3) L.l3 (fun x y h => by rw [← hb z3 x y ⟨h3, h⟩]; cases x <;> cases y <;> cases z3 <;> rfl)
    have w := L.l5 _ _ _ _ (gentle (by rw [pi]; decide) hd ZX) (gentle (by rw [pi]; decide) hd XZ) (sure_next hd)
    rw [← w]; cases a <;> cases b <;> cases z3 <;> cases d <;> cases K 2 <;> cases K 3 <;> rfl
  have yy : Sure W g (i 3 3) (a ^^ b ^^ K 2 ^^ K 3 ^^ K 5) := by
    intro d hd
    obtain ⟨z3, h3⟩ := W.ans (W.next g (i 3 3) d) (t 2)
    obtain ⟨g1, g2, -⟩ := W.comm _ _ _ _ _ (tc 2 3 3).2 hd h3
    exact y3 _ ⟨z3, g1, rfl⟩ d g2
  obtain ⟨h3, h1, h2, -⟩ := hr
  have YY := gentle (tc 1 3 3).1 h3 yy
  have ZZ := up (s := W.next g (t 1) x3) (v := c ^^ x3) L.l1 (fun x y h => by rw [← hc x3 x y ⟨h3, h⟩]; cases x <;> cases y <;> cases x3 <;> rfl)
  obtain ⟨d, hd⟩ := W.ans (W.next (W.next (W.next g (t 1) x3) (i 1 0) x1) (i 0 1) x2) (i 1 1)
  have w0 := L.l0 _ _ _ _ (gentle (by rw [pi]; decide) hd (gentle (by rw [pi]; decide) h2 (sure_next h1)))
    (gentle (by rw [pi]; decide) hd (sure_next h2)) (sure_next hd)
  -- XX has the same certain value before the single questions
  have XX : Sure W (W.next g (t 1) x3) (i 1 1) ((a ^^ b ^^ K 2 ^^ K 3 ^^ K 5) ^^ (c ^^ x3 ^^ K 1) ^^ K 4) := by
    intro d hd
    have w := L.l4 _ _ _ _ (sure_next hd) (gentle (by rw [pi]; decide) hd ZZ) (gentle (by rw [pi]; decide) hd YY)
    rw [← w]; generalize K 1 = k1; generalize K 2 = k2; generalize K 3 = k3; generalize K 5 = k5
    cases a <;> cases b <;> cases c <;> cases x3 <;> cases d <;> cases k1 <;> cases k2 <;> cases k3 <;> cases k5 <;> rfl
  have dd := gentle (by rw [pi]; decide) h2 (gentle (by rw [pi]; decide) h1 XX) d hd
  rw [dd] at w0; rw [← w0] at odd
  clear w0 dd hd XX ZZ YY yy y3 l6 up L ha hb hc h1 h2 h3
  revert odd; generalize K 1 = k1; generalize K 2 = k2; generalize K 3 = k3; generalize K 4 = k4; generalize K 5 = k5
  cases a <;> cases b <;> cases c <;> cases x1 <;> cases x2 <;> cases x3 <;> cases k1 <;> cases k2 <;> cases k3 <;> cases k4 <;> cases k5 <;> decide
/-- **No fixed reach.** A run of g is governed by a hidden state l; each of the three parted carriers answers from l and its OWN question
(function `out n l letter`).  Then the world above is impossible. -/
theorem parted_contradiction {i} (pi : PairIn om i) {K} (L : Lines W i K) (odd : (K 0 ^^ K 1 ^^ K 2 ^^ K 3 ^^ K 4 ^^ K 5) = true)
    (t : Fin 4 → Q) (tc : ∀ l a b, om (t l) (i a b) = false ∧ om (i a b) (t l) = false) (g : W.P) (a b c : Bool)
    (ha : ∀ z3 x1 z2, Run W g [t 2, i 1 0, i 0 2] [z3, x1, z2] → (x1 ^^ z2 ^^ z3) = a)
    (hb : ∀ z3 z1 x2, Run W g [t 2, i 2 0, i 0 1] [z3, z1, x2] → (z1 ^^ x2 ^^ z3) = b)
    (hc : ∀ x3 z1 z2, Run W g [t 1, i 2 0, i 0 2] [x3, z1, z2] → (z1 ^^ z2 ^^ x3) = c)
    {Λ : Type} (l : Λ) (out : Fin 3 → Λ → Fin 4 → Bool)
    (own : ∀ p q u, p ∈ [1, 2] → q ∈ [1, 2] → u ∈ [1, 2] → Run W g [t u, i p 0, i 0 q] [out 2 l u, out 0 l p, out 1 l q]) : False := by
  have h1 := ha _ _ _ (own 1 2 2 (by decide) (by decide) (by decide))
  have h2 := hb _ _ _ (own 2 1 2 (by decide) (by decide) (by decide))
  have h3 := hc _ _ _ (own 2 2 1 (by decide) (by decide) (by decide))
  have h4 := parted_sum pi L odd t tc g a b c ha hb hc _ _ _ (own 1 1 1 (by decide) (by decide) (by decide))
  rw [← h1, ← h2, ← h3] at h4; revert h4
  generalize out 2 l 2 = p; generalize out 2 l 1 = q; generalize out 0 l 1 = r; generalize out 0 l 2 = s; generalize out 1 l 1 = u; generalize out 1 l 2 = v
  revert p q r s u v; decide

/-! ### The half-step from "the exchange can be done in two equal halves" -/
/-- A carrier described by the three frequencies of X, Z, Y.  The exchange X → ±Z, Z → ±X, Y kept (signs p, q = ±1) as a 3×3 table. -/
def exch (p q : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![0, p, 0; q, 0, 0; 0, 0, 1]
/-- **Two equal halves.** If the exchange is some act N done twice (N any linear act on the three frequencies; it may mix, forget and turn Y),
it is no silent mirror: exactly one of the two answers is turned. -/
theorem halved_exchange (p q : ℝ) (hp : p = 1 ∨ p = -1) (hq : q = 1 ∨ q = -1) (N : Matrix (Fin 3) (Fin 3) ℝ) (h : N * N = exch p q) : p * q = -1 := by
  have d := congrArg Matrix.det h
  rw [Matrix.det_mul] at d
  have e : (exch p q).det = -(p * q) := by simp [exch, Matrix.det_fin_three]
  rw [e] at d
  have := mul_self_nonneg N.det
  rcases hp with rfl | rfl <;> rcases hq with rfl | rfl <;> norm_num at * <;> linarith
/-- and any chain of acts each done twice, or any product of acts with positive determinant, has the same property -/
theorem positive_exchange (p q : ℝ) (hp : p = 1 ∨ p = -1) (hq : q = 1 ∨ q = -1) (h : 0 < (exch p q).det) : p * q = -1 := by
  have e : (exch p q).det = -(p * q) := by simp [exch, Matrix.det_fin_three]
  rw [e] at h
  rcases hp with rfl | rfl <;> rcases hq with rfl | rfl <;> norm_num at *
#print axioms third_fixed
#print axioms capacity_lines
#print axioms exchange_reads_square
#print axioms no_list
#print axioms capacity_and_half_step
#print axioms parted_sum
#print axioms parted_contradiction
#print axioms halved_exchange
#print axioms positive_exchange
end HD
