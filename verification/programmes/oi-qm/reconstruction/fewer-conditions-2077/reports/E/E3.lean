import E2
/- d = 3 (imports E2.lean). Characters of the flips, no representation theory. -/
open Ent
variable {E : Type} {κ : Rat × Rat × Rat} {le : List E} {G : Gen (Fin 3) E → Prop}

/-- projection onto ANY sign pattern c: entries with that pattern are kept, all others removed -/
theorem projectc {I : Type} [DecidableEq I] {li : List I} {G : Gen I E → Prop} (hG : Laws κ li le G) (X : Gen I E) (hX : G X)
    (c : Bool × I × I → Rat) (hc : ∀ s, c s = 1 ∨ c s = -1) (L : List (Bool × I × I)) (hL : ∀ s ∈ L, s.2.1 ≠ s.2.2) :
    ∃ Y, G Y ∧ (∀ e, (∀ s ∈ L, ch s e = c s) → Y e = X e) ∧ (∀ e, X e = 0 → Y e = 0) ∧
      ∀ e, ∀ s ∈ L, ch s e ≠ c s → Y e = 0 := by
  induction L with
  | nil => exact ⟨X, hX, fun _ _ => rfl, fun _ h => h, by simp⟩
  | cons s L ih =>
    obtain ⟨Y, h1, h2, h3, h4⟩ := ih (fun t ht => hL t (by simp [ht]))
    have hs := hL s (by simp)
    have hcc : G (fun e => ch s e * Y e) := by
      obtain ⟨b, a, d⟩ := s
      cases b
      · simpa [ch] using hG.flip2 Y a d hs h1
      · simpa [ch] using hG.flip1 Y a d hs h1
    refine ⟨fun e => (1/2) * (Y e + c s * (ch s e * Y e)), hG.scale _ _ (hG.add _ _ h1 (hG.scale _ _ hcc)), ?_, ?_, ?_⟩
    · intro e he
      have a2 := he s (by simp); have a3 := h2 e (fun t ht => he t (by simp [ht]))
      simp only [a2, a3]; rcases hc s with a1 | a1 <;> simp only [a1] <;> grind
    · intro e he; simp only [h3 e he]; grind
    · intro e t ht hne
      rcases List.mem_cons.1 ht with rfl | ht
      · rcases hc t with a1 | a1 <;> rcases ch_sq t e with a2 | a2 <;> simp only [a1, a2] at hne ⊢ <;> grind
      · simp only [h4 e t ht hne]; grind

theorem fl_l {I : Type} [DecidableEq I] (a b : I) : fl a b a = -1 := by simp [fl]
theorem fl_r {I : Type} [DecidableEq I] (a b : I) : fl a b b = -1 := by unfold fl; split <;> simp
theorem fl_o {I : Type} [DecidableEq I] (a b c : I) (h1 : c ≠ a) (h2 : c ≠ b) : fl a b c = 1 := by simp [fl, h1, h2]
theorem third : ∀ q p : Fin 3, ∃ c, c ≠ q ∧ c ≠ p := by decide
theorem cover : ∀ i j p : Fin 3, i ≠ j → i ≠ p → j ≠ p → ∀ a, a = i ∨ a = j ∨ a = p := by decide
/-- in three dimensions the pair (i,j) has the flip signs of the third axis -/
theorem fl3 (i j p : Fin 3) (h1 : i ≠ j) (h2 : i ≠ p) (h3 : j ≠ p) (a b : Fin 3) (h : a ≠ b) :
    fl a b i * fl a b j = fl a b p := by
  rcases cover i j p h1 h2 h3 a with rfl | rfl | rfl <;> rcases cover _ _ _ h1 h2 h3 b with rfl | rfl | rfl <;>
    first
    | exact absurd rfl h
    | (simp only [fl_l, fl_r, fl_o _ _ _ h2.symm h3.symm, fl_o _ _ _ h3.symm h2.symm, fl_o _ _ _ h1 h2, fl_o _ _ _ h2 h1,
        fl_o _ _ _ h1.symm h3, fl_o _ _ _ h3 h1.symm]; grind)
/-- which sums have one surviving term -/
theorem S_one {I : Type} [DecidableEq I] (l : List I) (hn : l.Nodup) (F : I → Rat) (r : I) (h : r ∈ l) (z : ∀ a, a ≠ r → F a = 0) : S l F = F r := by
  have := S_delta l hn F r h
  rw [← this]; congr 1; funext a
  by_cases e : a = r
  · subst e; simp [dl]; try grind
  · simp [dl, e, z a e]
abbrev T3 : List (Fin 3) := [0,1,2]
theorem nd3 : T3.Nodup := by decide
theorem in3 : ∀ i : Fin 3, i ∈ T3 := by decide
theorem S_two (F : Fin 3 → Fin 3 → Rat) (r s : Fin 3) (z : ∀ a b, ¬ (a = r ∧ b = s) → F a b = 0) :
    S T3 (fun a => S T3 fun b => F a b) = F r s := by
  rw [S_one T3 nd3 _ r (in3 r) (fun a ha => S_zero _ _ fun b => z a b (fun e => ha e.1))]
  exact S_one T3 nd3 _ s (in3 s) (fun b hb => z r b (fun e => hb e.2))

/-- a projected generator: only alpha = Q i j m, beta = R p k l, gamma = P i j k l, eta = h p m are left -/
structure Pat (Y : Gen (Fin 3) E) (p m : Fin 3) : Prop where
  A0 : ∀ a b, Y (A a b) = 0
  C0 : ∀ a b, Y (C a b) = 0
  f0 : ∀ a e, Y (f a e) = 0
  g0 : ∀ a e, Y (g a e) = 0
  Q1 : ∀ a b c, (c ≠ m ∨ a = p ∨ b = p ∨ a = b) → Y (Q a b c) = 0
  R1 : ∀ c a b, (c ≠ p ∨ a = m ∨ b = m ∨ a = b) → Y (R c a b) = 0
  P1 : ∀ a b c d, (a = p ∨ b = p ∨ a = b ∨ c = m ∨ d = m ∨ c = d) → Y (P a b c d) = 0
  h1 : ∀ a b e, (a ≠ p ∨ b ≠ m) → Y (h a b e) = 0

/-- the two rates on e_i x e_k -/
theorem rate_ik (Y : Gen (Fin 3) E) (i j p k l m : Fin 3) (hY : Pat Y p m)
    (h1 : i ≠ j) (h2 : i ≠ p) (h3 : j ≠ p) (g1 : k ≠ l) (g2 : k ≠ m) (g3 : l ≠ m) (a b : Rat) :
    rd i k a b (act κ T3 le Y (act κ T3 le Y (prod i k))) =
      (a * (Y (Q i j m) * Y (Q j i m)) + b * (Y (R p k l) * Y (R p l k)) + a * b * (Y (P i j k l) * Y (P j i l k))) / 4 := by
  rw [step1 nd3 in3 Y hY.A0 hY.C0]
  have z1 : S T3 (fun _ => (0:Rat)) = 0 := S_zero _ _ (by simp)
  have z2 : S le (fun _ : E => (0:Rat)) = 0 := S_zero _ _ (by simp)
  have q0 : ∀ a, Y (Q a i k) = 0 := fun a => hY.Q1 _ _ _ (.inl g2)
  have q0' : ∀ a, Y (Q i a k) = 0 := fun a => hY.Q1 _ _ _ (.inl g2)
  have r0 : ∀ a, Y (R i a k) = 0 := fun a => hY.R1 _ _ _ (.inl h2)
  have r0' : ∀ a, Y (R i k a) = 0 := fun a => hY.R1 _ _ _ (.inl h2)
  have h0 : ∀ e, Y (h i k e) = 0 := fun e => hY.h1 _ _ _ (.inl h2)
  have c1 := cover i j p h1 h2 h3
  have c2 := cover k l m g1 g2 g3
  have e1 := S_two (fun a b => Y (Q i a b) * (Y (Q a i b) + Y (R a b k) + Y (P a i b k))) j m (by
    intro a b hab
    have : Y (Q i a b) = 0 := hY.Q1 _ _ _ (by rcases c1 a with e | e | e <;> grind)
    simp only [this, Rat.zero_mul])
  have e2 := S_two (fun a b => Y (R a k b) * (Y (Q a i b) + Y (R a b k) + Y (P a i b k))) p l (by
    intro a b hab
    have : Y (R a k b) = 0 := hY.R1 _ _ _ (by rcases c2 b with e | e | e <;> grind)
    simp only [this, Rat.zero_mul])
  have e3 := S_two (fun a b => Y (P i a k b) * (Y (Q a i b) + Y (R a b k) + Y (P a i b k))) j l (by
    intro a b hab
    have : Y (P i a k b) = 0 := hY.P1 _ _ _ _ (by rcases c1 a with e | e | e <;> rcases c2 b with e | e | e <;> grind)
    simp only [this, Rat.zero_mul])
  have s1 : Y (R j m k) = 0 := hY.R1 _ _ _ (.inl h3)
  have s2 : Y (P j i m k) = 0 := hY.P1 _ _ _ _ (by simp)
  have s3 : Y (Q p i l) = 0 := hY.Q1 _ _ _ (.inl g3)
  have s4 : Y (P p i l k) = 0 := hY.P1 _ _ _ _ (by simp)
  have s5 : Y (Q j i l) = 0 := hY.Q1 _ _ _ (.inl g3)
  have s6 : Y (R j l k) = 0 := hY.R1 _ _ _ (.inl h3)
  simp only [rd, act, hY.A0, hY.C0, hY.f0, hY.g0, q0, r0, h0, e1, e2, e3, s1, s2, s3, s4, s5, s6,
    Rat.zero_mul, Rat.mul_zero, Rat.add_zero, Rat.zero_add, z1, z2]
  grind

/-- the rate of (not e_p, not e_m) on e_p x e_m -/
theorem rate_pm (Y : Gen (Fin 3) E) (p m : Fin 3) (hY : Pat Y p m) :
    rd p m (-1) (-1) (act κ T3 le Y (act κ T3 le Y (prod p m))) = - (κ.2.2 * S le (fun e => Y (h p m e) * Y (h p m e))) / 4 := by
  rw [step1 nd3 in3 Y hY.A0 hY.C0]
  have z1 : S T3 (fun _ => (0:Rat)) = 0 := S_zero _ _ (by simp)
  have z2 : S le (fun _ : E => (0:Rat)) = 0 := S_zero _ _ (by simp)
  have q0 : ∀ a b, Y (Q p a b) = 0 := fun a b => hY.Q1 _ _ _ (by simp)
  have q1 : ∀ a b, Y (Q a p b) = 0 := fun a b => hY.Q1 _ _ _ (by simp)
  have r0 : ∀ a b, Y (R a m b) = 0 := fun a b => hY.R1 _ _ _ (by simp)
  have r1 : ∀ a b, Y (R a b m) = 0 := fun a b => hY.R1 _ _ _ (by simp)
  have p0 : ∀ a b c, Y (P p a b c) = 0 := fun a b c => hY.P1 _ _ _ _ (by simp)
  have p1 : ∀ a b c, Y (P a p b c) = 0 := fun a b c => hY.P1 _ _ _ _ (by simp)
  simp only [rd, act, hY.A0, hY.C0, hY.f0, hY.g0, q1, r1, p1,
    Rat.zero_mul, Rat.mul_zero, Rat.add_zero, Rat.zero_add, z1, z2]
  grind

/-- projection onto the pattern (p, m) exists -/
theorem to_pat (hG : Laws κ T3 le G) (X : Gen (Fin 3) E) (hX : G X) (i j p k l m : Fin 3)
    (h1 : i ≠ j) (h2 : i ≠ p) (h3 : j ≠ p) (g1 : k ≠ l) (g2 : k ≠ m) (g3 : l ≠ m) :
    ∃ Y, G Y ∧ Pat Y p m ∧ Y (P i j k l) = X (P i j k l) ∧ Y (Q i j m) = X (Q i j m) ∧ Y (R p k l) = X (R p k l) ∧
      ∀ e, Y (h p m e) = X (h p m e) := by
  obtain ⟨X', hX', a1, a2, a3, a4, a5, _, _, a8⟩ := strip hG X hX
  obtain ⟨Y, hY, y0, yz, yy⟩ := projectc hG X' hX' (fun s => if s.1 then fl s.2.1 s.2.2 p else fl s.2.1 s.2.2 m)
    (by intro s; split <;> exact fl_sq _ _ _) _ (all_ne T3)
  have y1 : ∀ e a b, a ≠ b → chi (fl a b) (fun _ => 1) e ≠ fl a b p → Y e = 0 := by
    intro e a b hab hne; exact yy e _ (mem_all _ in3 a b hab true) (by simpa [ch] using hne)
  have y2 : ∀ e a b, a ≠ b → chi (fun _ => 1) (fl a b) e ≠ fl a b m → Y e = 0 := by
    intro e a b hab hne; exact yy e _ (mem_all _ in3 a b hab false) (by simpa [ch] using hne)
  have keep : ∀ e, (∀ a b, a ≠ b → chi (fl a b) (fun _ => 1) e = fl a b p) →
      (∀ a b, a ≠ b → chi (fun _ => 1) (fl a b) e = fl a b m) → Y e = X' e := by
    intro e q1 q2; apply y0
    intro s hs
    have hs' := all_ne _ s hs
    obtain ⟨t, a, b⟩ := s
    cases t
    · simpa [ch] using q2 a b hs'
    · simpa [ch] using q1 a b hs'
  have F1 := fl3 i j p h1 h2 h3
  have F2 := fl3 k l m g1 g2 g3
  -- one index different from the target axis
  have dif : ∀ q r : Fin 3, q ≠ r → ∃ u v, u ≠ v ∧ fl u v q = -1 ∧ fl u v r = 1 := by
    intro q r h; obtain ⟨c, c1, c2⟩ := third q r
    exact ⟨q, c, c1.symm, fl_l _ _, fl_o _ _ _ h.symm c2.symm⟩
  have one : ∀ r : Fin 3, ∃ u v, u ≠ v ∧ fl u v r = -1 := by
    intro r; obtain ⟨c, c1, _⟩ := third r r; exact ⟨r, c, c1.symm, fl_l _ _⟩
  -- a pair containing the target axis: flip exactly that pair
  have pr : ∀ a b r : Fin 3, (a = r ∨ b = r) → fl a b a * fl a b b = 1 ∧ fl a b r = -1 := by
    intro a b r h; rw [fl_l, fl_r]; refine ⟨by grind, ?_⟩
    rcases h with rfl | rfl
    · exact fl_l _ _
    · exact fl_r _ _
  refine ⟨Y, hY, ⟨fun _ _ => yz _ (a1 _ _), fun _ _ => yz _ (a2 _ _), ?_, ?_, ?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · intro a e; obtain ⟨u, v, h, q⟩ := one m; exact y2 _ u v h (by simp only [chi, q]; grind)
  · intro a e; obtain ⟨u, v, h, q⟩ := one p; exact y1 _ u v h (by simp only [chi, q]; grind)
  · intro a b c hh
    by_cases ab : a = b
    · subst ab; have := hG.aQ Y hY a a c; grind
    by_cases cm : c = m
    · have w := pr a b p (by grind)
      exact y1 _ a b ab (by simp only [chi, w.1, w.2]; grind)
    · obtain ⟨u, v, h, q, q'⟩ := dif c m cm; exact y2 _ u v h (by simp only [chi, q, q']; grind)
  · intro c a b hh
    by_cases ab : a = b
    · subst ab; have := hG.aR Y hY c a a; grind
    by_cases cp : c = p
    · have w := pr a b m (by grind)
      exact y2 _ a b ab (by simp only [chi, w.1, w.2]; grind)
    · obtain ⟨u, v, h, q, q'⟩ := dif c p cp; exact y1 _ u v h (by simp only [chi, q, q']; grind)
  · intro a b c d hh
    by_cases ab : a = b
    · subst ab; have := hG.aP1 Y hY a a c d; grind
    by_cases cd : c = d
    · subst cd; have := hG.aP2 Y hY a b c c; grind
    by_cases s : a = p ∨ b = p
    · have w := pr a b p s
      exact y1 _ a b ab (by simp only [chi, w.1, w.2]; grind)
    · have w := pr c d m (by grind)
      exact y2 _ c d cd (by simp only [chi, w.1, w.2]; grind)
  · intro a b e hh
    by_cases ap : a = p
    · obtain ⟨u, v, h, q, q'⟩ := dif b m (by grind); exact y2 _ u v h (by simp only [chi, q, q']; grind)
    · obtain ⟨u, v, h, q, q'⟩ := dif a p ap; exact y1 _ u v h (by simp only [chi, q, q']; grind)
  · rw [← a3]; exact keep _ (fun a b h => by simp only [chi, F1 a b h, Rat.mul_one]) (fun a b h => by simp only [chi, F2 a b h, Rat.mul_one, Rat.one_mul])
  · rw [← a4]; exact keep _ (fun a b h => by simp only [chi, F1 a b h, Rat.mul_one]) (fun a b h => by simp only [chi, Rat.mul_one, Rat.one_mul])
  · rw [← a5]; exact keep _ (fun a b h => by simp only [chi, Rat.mul_one]) (fun a b h => by simp only [chi, F2 a b h, Rat.mul_one, Rat.one_mul])
  · intro e; rw [← a8]; exact keep _ (fun a b h => by simp only [chi, Rat.mul_one]) (fun a b h => by simp only [chi, Rat.one_mul])

/-- d = 3: no turn x turn, no coupling of correlations to further numbers, and action = reaction in size -/
theorem three (hce : ∀ e, e ∈ le) (hG : Laws κ T3 le G) (X : Gen (Fin 3) E) (hX : G X) (i j p k l m : Fin 3)
    (h1 : i ≠ j) (h2 : i ≠ p) (h3 : j ≠ p) (g1 : k ≠ l) (g2 : k ≠ m) (g3 : l ≠ m) :
    X (P i j k l) = 0 ∧ X (Q i j m) * X (Q i j m) = X (R p k l) * X (R p k l) ∧ ∀ e, X (h p m e) = 0 := by
  obtain ⟨Y, hY, pat, kP, kQ, kR, kh⟩ := to_pat hG X hX i j p k l m h1 h2 h3 g1 g2 g3
  have pa := hG.pos Y hY i k
  have pb := (hG.pos Y hY p m).2.2
  rw [rate_ik Y i j p k l m pat h1 h2 h3 g1 g2 g3, rate_ik Y i j p k l m pat h1 h2 h3 g1 g2 g3, hG.aQ Y hY i j m, hG.aR Y hY p k l,
    hG.aP1 Y hY i j l k, hG.aP2 Y hY i j k l, kP, kQ, kR] at pa
  rw [rate_pm Y p m pat] at pb
  have n := sq_nonpos (X (P i j k l))
  obtain ⟨u, v, _⟩ := pa
  refine ⟨sq_zero _ ?_, ?_, ?_⟩
  · clear pb hG hY pat; grind
  · clear pb hG hY pat; grind
  · intro e; rw [← kh]
    have t : 0 ≤ S le (fun e => -(Y (h p m e) * Y (h p m e))) := by
      rw [neg_S (fun e => Y (h p m e) * Y (h p m e))]; refine pos_cancel κ.2.2 _ hG.scales.2.2 ?_
      clear u v n hG hY pat; grind
    exact sq_zero _ (S_all_zero le _ (fun _ => sq_nonpos _) t e (hce e))

/-- one sign for each component: two generators can't have action = +reaction and action = -reaction -/
theorem one_sign (hce : ∀ e, e ∈ le) (hG : Laws κ T3 le G) (X X' : Gen (Fin 3) E) (hX : G X) (hX' : G X') (i j p k l m : Fin 3)
    (h1 : i ≠ j) (h2 : i ≠ p) (h3 : j ≠ p) (g1 : k ≠ l) (g2 : k ≠ m) (g3 : l ≠ m) :
    X (Q i j m) * X' (Q i j m) = X (R p k l) * X' (R p k l) := by
  have a := (three hce hG X hX i j p k l m h1 h2 h3 g1 g2 g3).2.1
  have b := (three hce hG X' hX' i j p k l m h1 h2 h3 g1 g2 g3).2.1
  have c := (three hce hG _ (hG.add _ _ hX hX') i j p k l m h1 h2 h3 g1 g2 g3).2.1
  clear hG; grind

/-- one-cell readings don't feed further numbers (d = 3) -/
theorem fg3 (hce : ∀ e, e ∈ le) (hG : Laws κ T3 le G) (X : Gen (Fin 3) E) (hX : G X) (i : Fin 3) (e0 : E) :
    X (f i e0) = 0 ∧ X (g i e0) = 0 := by
  have one : ∀ r : Fin 3, ∃ u v, u ≠ v ∧ fl u v r = -1 := by
    intro r; obtain ⟨c, c1, _⟩ := third r r; exact ⟨r, c, c1.symm, fl_l _ _⟩
  have two : ∀ a b : Fin 3, a ≠ b → ∃ u v, u ≠ v ∧ fl u v a = -1 ∧ fl u v b = 1 := by
    intro a b h; obtain ⟨c, c1, c2⟩ := third a b
    exact ⟨a, c, c1.symm, fl_l _ _, fl_o _ _ _ h.symm c2.symm⟩
  have z1 : S T3 (fun _ => (0:Rat)) = 0 := S_zero _ _ (by simp)
  have z2 : S le (fun _ : E => (0:Rat)) = 0 := S_zero _ _ (by simp)
  obtain ⟨X', hX', a1, a2, _, _, _, a6, a7, _⟩ := strip hG X hX
  constructor
  · obtain ⟨Y, hY, y0, yz, y1, y2⟩ := project_all hG in3 X' hX' (f i e0)
    rw [← a6 i e0, ← y0]
    have yA : ∀ i j, Y (A i j) = 0 := fun _ _ => yz _ (a1 _ _)
    have yC : ∀ i j, Y (C i j) = 0 := fun _ _ => yz _ (a2 _ _)
    have yQ : ∀ a b c, Y (Q a b c) = 0 := by
      intro a b c; obtain ⟨u, v, h, q⟩ := one c; exact y2 _ u v h (by simp only [chi, q]; grind)
    have yh : ∀ a c e, Y (h a c e) = 0 := by
      intro a c e; obtain ⟨u, v, h, q⟩ := one c; exact y2 _ u v h (by simp only [chi, q]; grind)
    have yR : ∀ c a b, Y (R c a b) = 0 := by
      intro c a b
      by_cases ab : a = b
      · subst ab; have := hG.aR Y hY c a a; grind
      · obtain ⟨u, v, h, q, q'⟩ := two a b ab; exact y2 _ u v h (by simp only [chi, q, q']; grind)
    have yP : ∀ c d a b, Y (P c d a b) = 0 := by
      intro c d a b
      by_cases ab : a = b
      · subst ab; have := hG.aP2 Y hY c d a a; grind
      · obtain ⟨u, v, h, q, q'⟩ := two a b ab; exact y2 _ u v h (by simp only [chi, q, q']; grind)
    have yg : ∀ a e, Y (g a e) = 0 := by
      intro a e; obtain ⟨u, v, h, q⟩ := one a; exact y2 _ u v h (by simp only [chi, q]; grind)
    have pp := (hG.pos Y hY i i).1
    rw [step1 nd3 in3 Y yA yC] at pp
    simp only [rd, act, yA, yC, yR, yP, yg, yh, yQ, Rat.zero_mul, Rat.mul_zero, Rat.add_zero, Rat.zero_add, z1, z2] at pp
    exact sq_zero _ (S_all_zero le (fun e => -(Y (f i e) * Y (f i e))) (fun _ => sq_nonpos _)
      (by rw [neg_S (fun e => Y (f i e) * Y (f i e))]; refine pos_cancel κ.1 _ hG.scales.1 ?_; clear hG; grind) e0 (hce e0))
  · obtain ⟨Y, hY, y0, yz, y1, y2⟩ := project_all hG in3 X' hX' (g i e0)
    rw [← a7 i e0, ← y0]
    have yA : ∀ i j, Y (A i j) = 0 := fun _ _ => yz _ (a1 _ _)
    have yC : ∀ i j, Y (C i j) = 0 := fun _ _ => yz _ (a2 _ _)
    have yR : ∀ c a b, Y (R c a b) = 0 := by
      intro c a b; obtain ⟨u, v, h, q⟩ := one c; exact y1 _ u v h (by simp only [chi, q]; grind)
    have yh : ∀ c a e, Y (h c a e) = 0 := by
      intro c a e; obtain ⟨u, v, h, q⟩ := one c; exact y1 _ u v h (by simp only [chi, q]; grind)
    have yQ : ∀ a b c, Y (Q a b c) = 0 := by
      intro a b c
      by_cases ab : a = b
      · subst ab; have := hG.aQ Y hY a a c; grind
      · obtain ⟨u, v, h, q, q'⟩ := two a b ab; exact y1 _ u v h (by simp only [chi, q, q']; grind)
    have yP : ∀ a b c d, Y (P a b c d) = 0 := by
      intro a b c d
      by_cases ab : a = b
      · subst ab; have := hG.aP1 Y hY a a c d; grind
      · obtain ⟨u, v, h, q, q'⟩ := two a b ab; exact y1 _ u v h (by simp only [chi, q, q']; grind)
    have yf : ∀ a e, Y (f a e) = 0 := by
      intro a e; obtain ⟨u, v, h, q⟩ := one a; exact y1 _ u v h (by simp only [chi, q]; grind)
    have pp := (hG.pos Y hY i i).2.1
    rw [step1 nd3 in3 Y yA yC] at pp
    simp only [rd, act, yA, yC, yR, yP, yf, yh, yQ, Rat.zero_mul, Rat.mul_zero, Rat.add_zero, Rat.zero_add, z1, z2] at pp
    exact sq_zero _ (S_all_zero le (fun e => -(Y (g i e) * Y (g i e))) (fun _ => sq_nonpos _)
      (by rw [neg_S (fun e => Y (g i e) * Y (g i e))]; refine pos_cancel κ.2.1 _ hG.scales.2.1 ?_; clear hG; grind) e0 (hce e0))
#print axioms projectc
#print axioms three
#print axioms one_sign
#print axioms fg3
